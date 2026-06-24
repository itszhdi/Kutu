import logging

from fastapi import HTTPException, status
from sqlalchemy.ext.asyncio import AsyncSession
from typing import List, Optional

logger = logging.getLogger(__name__)

from src.features.analyses.repository import get_user_analyse
from src.features.users.repository import get_user_by_id
from src.features.cosmetics.model import ProductModel
from src.features.cosmetics.service import _localize_cosmetics
from src.features.recommendations.repository import (
    get_all_cosmetics_for_recs,
    save_recommendation_to_db,
    get_user_recommended_cosmetics,
    get_recommended_countries,
)
from src.features.recommendations.engine import RecommendationEngine, CATEGORIES_STEPS
from src.features.recommendations.model import (
    RecommendationResponse,
    CategoryRecommendation,
)
from src.core.i18n import Language


async def generate_and_save_recommendations(
    user_id: int, db: AsyncSession
) -> RecommendationResponse:
    logger.debug("Generating routine recommendations for user_id=%s", user_id)
    try:
        user = await get_user_by_id(db, user_id)
        user_analyse = await get_user_analyse(db, user_id)
        if not user_analyse:
            logger.info(
                "Recommendation generation failed: no skin analysis found for user_id=%s",
                user_id,
            )
            raise HTTPException(
                status_code=404,
                detail="User analysis not found. Please complete skin scan first.",
            )
        await db.refresh(user_analyse, attribute_names=["skin_conditions"])

        all_cosmetics = await get_all_cosmetics_for_recs(db)
        logger.debug(
            "Loaded %d cosmetics for recommendation engine, user_id=%s",
            len(all_cosmetics), user_id,
        )

        engine = RecommendationEngine(
            user=user, user_analyse=user_analyse, all_cosmetics=all_cosmetics
        )
        recommended_ids = engine.generate_routine()

        if not recommended_ids:
            logger.info(
                "Recommendation engine returned no results for user_id=%s", user_id
            )
            raise HTTPException(
                status_code=404,
                detail="Could not find suitable cosmetics for your profile.",
            )

        await save_recommendation_to_db(db, user_id, recommended_ids)

        logger.info(
            "Recommendations generated and saved for user_id=%s: %d items",
            user_id, len(recommended_ids),
        )
        return RecommendationResponse(
            status="success",
            message="Recommendations successfully generated and saved.",
        )

    except HTTPException:
        raise
    except Exception as e:
        logger.error(
            "Recommendation generation failed for user_id=%s: %s", user_id, str(e)
        )
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Recommendation generation failed: {str(e)}"
        )


async def get_formatted_user_recommendations(
    user_id: int,
    db: AsyncSession,
    brand_country: Optional[str] = None,
    sort_by: Optional[str] = None,
    lang: Language = Language.RU,
) -> List[CategoryRecommendation]:
    """
    Returns recommendations grouped by care steps.
    """
    logger.debug("Fetching formatted recommendations for user_id=%s", user_id)
    try:
        cosmetics_list = await get_user_recommended_cosmetics(
            db, user_id, brand_country=brand_country, sort_by=sort_by
        )
        logger.debug(
            "Loaded %d recommended cosmetics for user_id=%s", len(cosmetics_list), user_id
        )

        await _localize_cosmetics(db, cosmetics_list, lang)

        cat_name_by_id: dict[int, str] = {}
        for cosmetic in cosmetics_list:
            if cosmetic.category and cosmetic.category_id not in cat_name_by_id:
                cat_name_by_id[cosmetic.category_id] = cosmetic.category.category_name

        grouped_recs = {cat_id: [] for cat_id in CATEGORIES_STEPS.keys()}

        for cosmetic in cosmetics_list:
            if cosmetic.category_id in grouped_recs:
                cosmetic_dto = ProductModel(
                    cosmetic_id=cosmetic.cosmetic_id,
                    product_name=cosmetic.product_name,
                    composition=cosmetic.composition,
                    description=cosmetic.description,
                    usage=cosmetic.usage,
                    volume=cosmetic.volume,
                    purpose=cosmetic.purpose,
                    price=cosmetic.price,
                    age=cosmetic.age,
                    photo=cosmetic.photo,
                    category_id=cosmetic.category_id,
                    category=(
                        cosmetic.category.category_name if cosmetic.category else None
                    ),
                    type=cosmetic.type.type_name if cosmetic.type else None,
                    brand_id=cosmetic.brand_id,
                    brand=cosmetic.brand.brand_name if cosmetic.brand else None,
                    brand_country=cosmetic.brand.country if cosmetic.brand else None,
                )
                grouped_recs[cosmetic.category_id].append(cosmetic_dto)

        final_recommendations = []
        step_counter = 1

        for cat_id in CATEGORIES_STEPS.keys():
            products_in_cat = grouped_recs.get(cat_id, [])
            if products_in_cat:
                cat_name = cat_name_by_id.get(cat_id, CATEGORIES_STEPS[cat_id])
                final_recommendations.append(
                    CategoryRecommendation(
                        step_number=step_counter,
                        category_name=cat_name,
                        products=products_in_cat,
                    )
                )
                step_counter += 1

        logger.info(
            "Formatted recommendations for user_id=%s: %d categories, %d total products",
            user_id,
            len(final_recommendations),
            sum(len(r.products) for r in final_recommendations),
        )
        return final_recommendations

    except Exception as e:
        logger.error(
            "Error retrieving formatted recommendations for user_id=%s: %s", user_id, str(e)
        )
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail=f"Error retrieving recommendations: {str(e)}",
        )


async def get_recommendation_countries(user_id: int, db: AsyncSession) -> List[str]:
    """
    Возвращает список уникальных стран брендов из рекомендаций пользователя.
    """
    return await get_recommended_countries(db, user_id)
