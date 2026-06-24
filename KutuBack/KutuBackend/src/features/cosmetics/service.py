import logging
from datetime import date
import random
from typing import Iterable, List, Sequence
from sqlalchemy.ext.asyncio import AsyncSession
from fastapi import HTTPException

logger = logging.getLogger(__name__)

from src.core.i18n import Language, localize_obj
from src.ML.ml_engine import get_recommendations_for_user, get_similar_items
from src.features.analyses.repository import get_user_skin_types
from src.features.cosmetics.model import (
    SkinTypesModel,
    BrandModel,
    BrandDetailModel,
    ProductModel,
    CategoryModel,
    TypeModel,
    FilterParams,
)
from src.features.cosmetics.repository import (
    get_skin_types,
    get_brands,
    get_brand_by_id_repo,
    get_products_by_brand_id_repo,
    get_cosmetics_by_users_repo,
    get_product_by_id,
    get_categories,
    get_types,
    filter_cosmetics_repo,
    get_top_popular_products_repo,
    get_products_by_ids_repo,
    get_today_recommendations_repo,
    get_shops_by_cosmetic_id,
    get_user_best_products_repo,
)
from src.features.recommendations.repository import save_recommendation_to_db
from src.features.users.repository import get_weighted_user_history_repo


_COSMETIC_FIELDS = (
    "product_name",
    "composition",
    "description",
    "usage",
    "purpose",
)
_BRAND_FIELDS = ("country", "address", "description")
_CATEGORY_FIELDS = ("category_name", "description")
_TYPE_FIELDS = ("type_name",)
_SKIN_FIELDS = ("skin_name",)


async def _localize_cosmetics(
    db: AsyncSession,
    cosmetics: Sequence,
    lang: Language,
) -> None:
    """Translate (and persist) every translatable field on a list of cosmetics
    plus their related brand / category / type rows. De-duplicates relations so
    each unique brand / category / type is translated once per request."""
    if lang == Language.RU or not cosmetics:
        return

    seen_brands: dict[int, object] = {}
    seen_categories: dict[int, object] = {}
    seen_types: dict[int, object] = {}
    for c in cosmetics:
        if c.brand and c.brand_id not in seen_brands:
            seen_brands[c.brand_id] = c.brand
        if c.category is not None and c.category_id not in seen_categories:
            seen_categories[c.category_id] = c.category
        if c.type is not None and c.type_id not in seen_types:
            seen_types[c.type_id] = c.type

    for brand in seen_brands.values():
        await localize_obj(db, brand, _BRAND_FIELDS, lang)
    for category in seen_categories.values():
        await localize_obj(db, category, _CATEGORY_FIELDS, lang)
    for product_type in seen_types.values():
        await localize_obj(db, product_type, _TYPE_FIELDS, lang)
    for c in cosmetics:
        await localize_obj(db, c, _COSMETIC_FIELDS, lang)


async def _to_product_models(
    db: AsyncSession,
    cosmetics: Sequence,
    lang: Language,
) -> List[ProductModel]:
    await _localize_cosmetics(db, cosmetics, lang)
    return [ProductModel.model_validate(c) for c in cosmetics]


async def get_all_skin_types(
    db: AsyncSession, lang: Language = Language.RU
) -> List[SkinTypesModel]:
    logger.debug("Fetching all skin types (lang=%s)", lang.value)
    try:
        skin_types = await get_skin_types(db)
        if lang != Language.RU:
            for st in skin_types:
                await localize_obj(db, st, _SKIN_FIELDS, lang)
        result = [
            SkinTypesModel(skin_id=st.skin_id, skin_name=st.skin_name)
            for st in skin_types
        ]
        logger.info("Fetched %d skin types", len(result))
        return result
    except HTTPException:
        raise
    except Exception as e:
        logger.error("Error fetching skin types: %s", str(e))
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Error selecting skin types: {str(e)}"
        )


async def get_all_brands(
    db: AsyncSession, lang: Language = Language.RU
) -> List[BrandModel]:
    """Brand list endpoint returns only id + name; brand_name is a proper
    noun and not translated, so the language has no effect here."""
    logger.debug("Fetching all brands")
    try:
        brands = await get_brands(db)
        result = [
            BrandModel(brand_id=b.brand_id, brand_name=b.brand_name) for b in brands
        ]
        logger.info("Fetched %d brands", len(result))
        return result
    except HTTPException:
        raise
    except Exception as e:
        logger.error("Error fetching brands: %s", str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Error selecting brands: {str(e)}")


async def get_brand_details(
    db: AsyncSession, brand_id: int, lang: Language = Language.RU
) -> BrandDetailModel:
    logger.debug("Fetching brand details for brand_id=%s (lang=%s)", brand_id, lang.value)
    try:
        brand = await get_brand_by_id_repo(db, brand_id)
        await localize_obj(db, brand, _BRAND_FIELDS, lang)
        return BrandDetailModel.model_validate(brand)
    except HTTPException:
        raise
    except Exception as e:
        logger.error("Error fetching brand details for brand_id=%s: %s", brand_id, str(e))
        raise HTTPException(
            status_code=500, detail=f"Error fetching brand details: {str(e)}"
        )


async def get_brand_products(
    db: AsyncSession, brand_id: int, lang: Language = Language.RU
) -> List[ProductModel]:
    logger.debug("Fetching products for brand_id=%s (lang=%s)", brand_id, lang.value)
    try:
        products = await get_products_by_brand_id_repo(db, brand_id)
        result = await _to_product_models(db, products, lang)
        logger.info("Fetched %d products for brand_id=%s", len(result), brand_id)
        return result
    except HTTPException:
        raise
    except Exception as e:
        logger.error("Error fetching products for brand_id=%s: %s", brand_id, str(e))
        raise HTTPException(
            status_code=500, detail=f"Error fetching brand products: {str(e)}"
        )


async def get_cosmetics_by_users(
    db: AsyncSession, lang: Language = Language.RU
) -> List[ProductModel]:
    logger.debug("Fetching cosmetics ordered by user activity (lang=%s)", lang.value)
    try:
        cosmetics = await get_cosmetics_by_users_repo(db)
        result = await _to_product_models(db, cosmetics, lang)
        logger.info("Fetched %d cosmetics ordered by user activity", len(result))
        return result
    except HTTPException:
        raise
    except Exception as e:
        logger.error("Error fetching cosmetics by users: %s", str(e))
        raise HTTPException(
            status_code=500, detail=f"Error getting popular products: {str(e)}"
        )


async def get_cosmetic_by_id(
    db: AsyncSession, cosmetic_id: int, lang: Language = Language.RU
) -> ProductModel:
    logger.debug("Fetching cosmetic by cosmetic_id=%s (lang=%s)", cosmetic_id, lang.value)
    try:
        db_product = await get_product_by_id(db, cosmetic_id)
        await _localize_cosmetics(db, [db_product], lang)
        return ProductModel.model_validate(db_product)
    except HTTPException:
        raise
    except Exception as e:
        logger.error("Unexpected error fetching cosmetic_id=%s: %s", cosmetic_id, str(e))
        raise HTTPException(
            status_code=500, detail=f"Unexpected error while fetching product: {str(e)}"
        )


async def get_all_categories(
    db: AsyncSession, lang: Language = Language.RU
) -> List[CategoryModel]:
    logger.debug("Fetching all product categories (lang=%s)", lang.value)
    try:
        categories = await get_categories(db)
        if lang != Language.RU:
            for c in categories:
                await localize_obj(db, c, _CATEGORY_FIELDS, lang)
        result = [
            CategoryModel(category_id=c.category_id, category_name=c.category_name)
            for c in categories
        ]
        logger.info("Fetched %d product categories", len(result))
        return result
    except Exception as e:
        logger.error("Error fetching categories: %s", str(e))
        raise HTTPException(status_code=500, detail=f"Error: {str(e)}")


async def get_all_product_types(
    db: AsyncSession, lang: Language = Language.RU
) -> List[TypeModel]:
    logger.debug("Fetching all product types (lang=%s)", lang.value)
    try:
        types = await get_types(db)
        if lang != Language.RU:
            for t in types:
                await localize_obj(db, t, _TYPE_FIELDS, lang)
        result = [TypeModel(type_id=t.type_id, type_name=t.type_name) for t in types]
        logger.info("Fetched %d product types", len(result))
        return result
    except Exception as e:
        logger.error("Error fetching product types: %s", str(e))
        raise HTTPException(status_code=500, detail=f"Error: {str(e)}")


async def filter_products(
    db: AsyncSession, filters: FilterParams, lang: Language = Language.RU
) -> List[ProductModel]:
    logger.debug("Filtering products with params: %s", filters)
    try:
        results = await filter_cosmetics_repo(db, filters)

        cosmetics = []
        for product_entity, rating_val in results:
            setattr(product_entity, "rating", rating_val)
            cosmetics.append(product_entity)

        response_list = await _to_product_models(db, cosmetics, lang)
        logger.info("Product filter returned %d results", len(response_list))
        return response_list
    except HTTPException:
        raise
    except Exception as e:
        logger.error("Error filtering products: %s", str(e))
        raise HTTPException(
            status_code=500, detail=f"Error filtering products: {str(e)}"
        )


async def get_top_products(
    db: AsyncSession, lang: Language = Language.RU
) -> List[ProductModel]:
    logger.debug("Fetching top popular products (lang=%s)", lang.value)
    top_cosmetics = await get_top_popular_products_repo(db, limit=10)

    cosmetics = []
    for product_entity, rating_val in top_cosmetics:
        setattr(product_entity, "rating", rating_val)
        cosmetics.append(product_entity)

    response_list = await _to_product_models(db, cosmetics, lang)
    logger.info("Fetched %d top popular products", len(response_list))
    return response_list


async def get_similar_products_service(
    db: AsyncSession, cosmetic_id: int, lang: Language = Language.RU
) -> List[ProductModel]:
    logger.debug("Fetching similar products for cosmetic_id=%s (lang=%s)", cosmetic_id, lang.value)
    try:
        similar_ids = get_similar_items(cosmetic_id=cosmetic_id, top_n=10)

        if not similar_ids:
            logger.info("No similar products found for cosmetic_id=%s", cosmetic_id)
            return []

        db_products = await get_products_by_ids_repo(db, similar_ids)
        db_products.sort(key=lambda x: similar_ids.index(x.cosmetic_id))

        result = await _to_product_models(db, db_products, lang)
        logger.info("Found %d similar products for cosmetic_id=%s", len(result), cosmetic_id)
        return result
    except Exception as e:
        logger.error("Error fetching similar products for cosmetic_id=%s: %s", cosmetic_id, str(e))
        raise HTTPException(
            status_code=500, detail=f"Error getting similar products: {str(e)}"
        )


async def get_for_you_products_service(
    db: AsyncSession, user_id: int, lang: Language = Language.RU
) -> List[ProductModel]:
    logger.debug("Fetching personalized recommendations for user_id=%s (lang=%s)", user_id, lang.value)
    try:
        today_recs = await get_today_recommendations_repo(db, user_id)
        if today_recs:
            logger.info(
                "Returning cached daily recommendations for user_id=%s: %d items",
                user_id, len(today_recs),
            )
            return await _to_product_models(db, list(today_recs), lang)

        history_weights = await get_weighted_user_history_repo(db, user_id)
        user_skin_types = await get_user_skin_types(db, user_id)

        if not history_weights:
            logger.info("No user history for user_id=%s, applying cold-start strategy", user_id)
            if user_skin_types:
                filters = FilterParams(
                    skin_types=[str(st) for st in user_skin_types], is_popular=True
                )
                cold_start_products = await filter_cosmetics_repo(db, filters)
                cosmetics = [p for p, _ in cold_start_products[:10]]
                result = await _to_product_models(db, cosmetics, lang)
                logger.info(
                    "Cold-start by skin types for user_id=%s: returned %d products",
                    user_id, len(result),
                )
                return result

            top_products = await get_top_popular_products_repo(db)
            cosmetics = [p for p, _ in top_products]
            result = await _to_product_models(db, cosmetics, lang)
            logger.info(
                "Cold-start fallback to top products for user_id=%s: %d items",
                user_id, len(result),
            )
            return result

        recommended_ids = get_recommendations_for_user(
            user_history_weights=history_weights,
            user_skin_type_ids=user_skin_types,
            top_n=30,
        )
        logger.debug(
            "ML engine returned %d candidate recommendations for user_id=%s",
            len(recommended_ids) if recommended_ids else 0, user_id,
        )

        if not recommended_ids:
            logger.info("ML engine returned no recommendations for user_id=%s, falling back to top products", user_id)
            top_products = await get_top_popular_products_repo(db)
            cosmetics = [p for p, _ in top_products]
            return await _to_product_models(db, cosmetics, lang)

        daily_seed = int(date.today().strftime("%Y%m%d")) + user_id
        random.Random(daily_seed).shuffle(recommended_ids)

        daily_top_10_ids = recommended_ids[:10]

        await save_recommendation_to_db(db, user_id, daily_top_10_ids)
        db_products = await get_products_by_ids_repo(db, daily_top_10_ids)
        db_products.sort(
            key=lambda x: (
                daily_top_10_ids.index(x.cosmetic_id)
                if x.cosmetic_id in daily_top_10_ids
                else 999
            )
        )
        result = await _to_product_models(db, db_products, lang)
        logger.info(
            "Generated and saved %d daily recommendations for user_id=%s",
            len(result), user_id,
        )
        return result

    except Exception as e:
        logger.error("Error building For You products for user_id=%s: %s", user_id, str(e))
        raise HTTPException(
            status_code=500, detail=f"Error getting For You products: {str(e)}"
        )


async def get_shops(db: AsyncSession, cosmetic_id: int):
    logger.debug("Fetching shops for cosmetic_id=%s", cosmetic_id)
    return await get_shops_by_cosmetic_id(db, cosmetic_id)


async def get_user_best_products_service(
    db: AsyncSession, user_id: int, lang: Language = Language.RU
) -> List[ProductModel]:
    logger.debug("Fetching best products for user_id=%s (lang=%s)", user_id, lang.value)
    try:
        best_products_data = await get_user_best_products_repo(db, user_id)
        cosmetics = [c for c, _ in best_products_data]
        response_list = await _to_product_models(db, cosmetics, lang)
        logger.info("Fetched %d best products for user_id=%s", len(response_list), user_id)
        return response_list
    except Exception as e:
        logger.error("Error calculating best products for user_id=%s: %s", user_id, str(e))
        raise HTTPException(
            status_code=500, detail=f"Error calculating user best products: {str(e)}"
        )
