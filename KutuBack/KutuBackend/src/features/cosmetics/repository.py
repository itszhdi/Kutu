import logging
from typing import Sequence
from datetime import date, datetime, timedelta
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.orm import selectinload
import pandas as pd
from sqlalchemy import cast, Integer, or_, literal_column

from src.entities.activity import UserActivity
from src.entities import (
    SkinType,
    Brand,
    Care,
    Review,
    Category,
    Type as ProductType,
    Cosmetics,
    Like,
    Recommendation,
    WhereToBuy,
    RoutineLog,
)
from src.features.cosmetics.model import FilterParams

from sqlalchemy import select, func, desc
from sqlalchemy.exc import SQLAlchemyError
from fastapi import HTTPException

logger = logging.getLogger(__name__)


async def get_products_sync(db: AsyncSession) -> Sequence[Cosmetics]:
    """
    Синхронная версия вашей функции получения продуктов.
    """
    logger.debug("Fetching all cosmetics (sync version)")
    try:
        stmt = await db.execute(
            select(Cosmetics).options(
                selectinload(Cosmetics.brand),
                selectinload(Cosmetics.category),
                selectinload(Cosmetics.type),
            )
        )

        cosmetic = stmt.scalars().all()
        logger.debug("Fetched %d cosmetics from DB", len(cosmetic))
        return cosmetic

    except SQLAlchemyError as e:
        logger.error("Database error loading cosmetics: %s", str(e))
        raise HTTPException(
            status_code=500, detail=f"Database error loading cosmetics: {str(e)}"
        )


async def get_cosmetics_data_from_db(db: AsyncSession):
    """
    Обновленная функция для ML.
    Добавляем category_id (для diversity) и считаем базовую популярность.
    """
    logger.debug("Fetching cosmetics dataset for ML processing")
    try:
        popularity_stmt = (
            select(
                Cosmetics.cosmetic_id,
                (
                    func.count(Care.care_id) * 3
                    + func.count(Like.like_id) * 2
                    + func.count(Recommendation.rec_id)
                ).label("pop_score"),
            )
            .outerjoin(Care, Cosmetics.cosmetic_id == Care.cosmetic_id)
            .outerjoin(Like, Cosmetics.cosmetic_id == Like.cosmetic_id)
            .outerjoin(
                Recommendation, Cosmetics.cosmetic_id == Recommendation.cosmetic_id
            )
            .group_by(Cosmetics.cosmetic_id)
        )

        pop_result = await db.execute(popularity_stmt)
        pop_dict = {row.cosmetic_id: row.pop_score for row in pop_result.all()}

        stmt = await db.execute(
            select(Cosmetics).options(
                selectinload(Cosmetics.brand),
                selectinload(Cosmetics.category),
                selectinload(Cosmetics.type),
                selectinload(Cosmetics.skin_types),
            )
        )
        cosmetics = stmt.scalars().unique().all()
        data = []

        for cosmetic in cosmetics:
            overview_parts = [
                cosmetic.description or "",
                cosmetic.purpose or "",
                cosmetic.composition or "",
                cosmetic.category.category_name if cosmetic.category else "",
                cosmetic.type.type_name if cosmetic.type else "",
                cosmetic.brand.brand_name if cosmetic.brand else "",
            ]
            skin_types_names = [st.skin_name for st in cosmetic.skin_types]
            if skin_types_names:
                overview_parts.append(" ".join(skin_types_names))

            data.append(
                {
                    "cosmetic_id": cosmetic.cosmetic_id,
                    "overview": " ".join(overview_parts).strip(),
                    "category_id": cosmetic.category_id,
                    "skin_type_ids": [st.skin_id for st in cosmetic.skin_types],
                    "popularity_score": pop_dict.get(cosmetic.cosmetic_id, 0),
                    "type_name": cosmetic.type.type_name if cosmetic.type else "",
                    "category_name": (
                        cosmetic.category.category_name if cosmetic.category else ""
                    ),
                }
            )

        df_cosmetics = pd.DataFrame(data)
        df_cosmetics.dropna(subset=["overview"], inplace=True)
        logger.info("ML dataset built: %d cosmetics loaded", len(df_cosmetics))
        return df_cosmetics
    except SQLAlchemyError as e:
        logger.error("Database error building ML dataset: %s", str(e))
        raise HTTPException(status_code=500, detail=str(e))


async def get_skin_types(db: AsyncSession) -> Sequence[SkinType]:
    logger.debug("Fetching all skin types from DB")
    try:
        stmt = await db.execute(select(SkinType))
        types = stmt.scalars().all()

        if not types:
            logger.info("No skin types found in DB")
            raise HTTPException(status_code=404, detail="Types are not found")

        logger.debug("Fetched %d skin types", len(types))
        return types

    except SQLAlchemyError as e:
        logger.error("Database error fetching skin types: %s", str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def get_brands(db: AsyncSession) -> Sequence[Brand]:
    logger.debug("Fetching all brands from DB")
    try:
        stmt = await db.execute(select(Brand))
        brands = stmt.scalars().all()

        if not brands:
            logger.info("No brands found in DB")
            raise HTTPException(status_code=404, detail="Brands are not found")

        logger.debug("Fetched %d brands", len(brands))
        return brands

    except SQLAlchemyError as e:
        logger.error("Database error fetching brands: %s", str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def get_brand_by_id_repo(db: AsyncSession, brand_id: int) -> Brand:
    logger.debug("Fetching brand by brand_id=%s", brand_id)
    try:
        stmt = await db.execute(select(Brand).where(Brand.brand_id == brand_id))
        brand = stmt.scalar_one_or_none()

        if brand is None:
            logger.info("Brand not found: brand_id=%s", brand_id)
            raise HTTPException(
                status_code=404, detail=f"Brand with ID {brand_id} not found"
            )

        return brand
    except SQLAlchemyError as e:
        logger.error("Database error fetching brand_id=%s: %s", brand_id, str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def get_products_by_brand_id_repo(
    db: AsyncSession, brand_id: int
) -> Sequence[Cosmetics]:
    logger.debug("Fetching products by brand_id=%s", brand_id)
    try:
        stmt = await db.execute(
            select(Cosmetics)
            .where(Cosmetics.brand_id == brand_id)
            .options(
                selectinload(Cosmetics.brand),
                selectinload(Cosmetics.category),
                selectinload(Cosmetics.type),
            )
        )
        products = stmt.scalars().all()
        logger.debug("Fetched %d products for brand_id=%s", len(products), brand_id)
        return products
    except SQLAlchemyError as e:
        logger.error("Database error fetching products for brand_id=%s: %s", brand_id, str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def get_cosmetics_by_users_repo(db: AsyncSession):
    logger.debug("Fetching cosmetics ordered by user care count")
    try:
        stmt = (
            select(Cosmetics, func.count(Care.care_id).label("care_count"))
            .outerjoin(Care, Cosmetics.cosmetic_id == Care.cosmetic_id)
            .options(
                selectinload(Cosmetics.brand),
                selectinload(Cosmetics.category),
                selectinload(Cosmetics.type),
                selectinload(Cosmetics.skin_types),
            )
            .group_by(Cosmetics.cosmetic_id)
            .order_by(desc("care_count"))
        )

        result = await db.execute(stmt)
        cosmetics = [row[0] for row in result.all()]

        if not cosmetics:
            logger.info("No cosmetics found in care-ordered query, fetching all")
            stmt_all = select(Cosmetics).options(
                selectinload(Cosmetics.brand),
                selectinload(Cosmetics.category),
                selectinload(Cosmetics.type),
                selectinload(Cosmetics.skin_types),
            )
            result_all = await db.execute(stmt_all)
            return result_all.scalars().all()

        logger.debug("Fetched %d cosmetics ordered by user activity", len(cosmetics))
        return cosmetics

    except SQLAlchemyError as e:
        logger.error("Database error fetching cosmetics by users: %s", str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def get_product_by_id(db: AsyncSession, cosmetic_id: int):
    """
    Получает информацию о косметическом продукте по его ID.
    """
    logger.debug("Fetching cosmetic by cosmetic_id=%s", cosmetic_id)
    try:
        stmt = await db.execute(
            select(Cosmetics)
            .where(Cosmetics.cosmetic_id == cosmetic_id)
            .options(
                selectinload(Cosmetics.brand),
                selectinload(Cosmetics.category),
                selectinload(Cosmetics.type),
                selectinload(Cosmetics.skin_types),
            )
        )

        product = stmt.scalar_one_or_none()

        if product is None:
            logger.info("Cosmetic not found: cosmetic_id=%s", cosmetic_id)
            raise HTTPException(
                status_code=404, detail=f"Product with ID {cosmetic_id} not found"
            )

        return product
    except SQLAlchemyError as e:
        logger.error("Database error fetching cosmetic_id=%s: %s", cosmetic_id, str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def get_categories(db: AsyncSession) -> Sequence[Category]:
    """
    Получает информацию о категориях
    """
    logger.debug("Fetching all categories from DB")
    stmt = await db.execute(select(Category))
    categories = stmt.scalars().all()
    logger.debug("Fetched %d categories", len(categories))
    return categories


async def get_types(db: AsyncSession) -> Sequence[ProductType]:
    """
    Получает информацию о типе продукта
    """
    logger.debug("Fetching all product types from DB")
    stmt = await db.execute(select(ProductType))
    types = stmt.scalars().all()
    logger.debug("Fetched %d product types", len(types))
    return types


async def filter_cosmetics_repo(db: AsyncSession, filters: FilterParams):
    """
    Фильтры продуктов в поиске с учетом рейтинга
    """
    logger.debug("Filtering cosmetics with filters: %s", filters)
    try:
        stmt = select(
            Cosmetics, func.coalesce(func.avg(Review.mark), 0.0).label("rating")
        ).options(
            selectinload(Cosmetics.brand),
            selectinload(Cosmetics.category),
            selectinload(Cosmetics.type),
            selectinload(Cosmetics.skin_types),
        )
        stmt = stmt.outerjoin(Review, Cosmetics.cosmetic_id == Review.cosmetic_id)

        if filters.brands:
            stmt = stmt.join(Cosmetics.brand).where(
                Brand.brand_name.in_(filters.brands)
            )

        if filters.categories:
            stmt = stmt.join(Cosmetics.category).where(
                Category.category_name.in_(filters.categories)
            )

        if filters.types:
            stmt = stmt.join(Cosmetics.type).where(
                ProductType.type_name.in_(filters.types)
            )

        if filters.skin_types:
            stmt = stmt.where(
                Cosmetics.skin_types.any(SkinType.skin_name.in_(filters.skin_types))
            )

        if filters.purpose:
            stmt = stmt.where(Cosmetics.purpose.ilike(f"%{filters.purpose}%"))

        if filters.age is not None:
            stmt = stmt.where(or_(Cosmetics.age == None, Cosmetics.age <= filters.age))

        if filters.min_price is not None:
            stmt = stmt.where(cast(Cosmetics.price, Integer) >= filters.min_price)

        if filters.max_price is not None:
            stmt = stmt.where(cast(Cosmetics.price, Integer) <= filters.max_price)

        stmt = stmt.group_by(Cosmetics.cosmetic_id)

        if filters.rating is not None:
            stmt = stmt.having(
                func.coalesce(func.avg(Review.mark), 0.0) >= filters.rating
            )

        if filters.is_popular:
            stmt = stmt.order_by(desc("rating"))

        result = await db.execute(stmt)
        rows = result.all()
        logger.info("Cosmetic filter query returned %d results", len(rows))
        return rows

    except SQLAlchemyError as e:
        logger.error("Database error filtering cosmetics: %s", str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Filter error: {str(e)}")


async def get_top_popular_products_repo(db: AsyncSession, limit: int = 10):
    """
    Получает топ-10 продуктов на основе суммы лайков, отзывов и рекомендаций.
    Также вычисляет средний рейтинг для модели.
    """
    logger.debug("Fetching top %d popular products", limit)
    try:
        likes_count = (
            select(func.count(Like.like_id))
            .where(Like.cosmetic_id == Cosmetics.cosmetic_id)
            .correlate(Cosmetics)
            .scalar_subquery()
        )

        reviews_count = (
            select(func.count(Review.review_id))
            .where(Review.cosmetic_id == Cosmetics.cosmetic_id)
            .correlate(Cosmetics)
            .scalar_subquery()
        )

        recommendations_count = (
            select(func.count(Recommendation.rec_id))
            .where(Recommendation.cosmetic_id == Cosmetics.cosmetic_id)
            .correlate(Cosmetics)
            .scalar_subquery()
        )

        avg_rating = (
            select(func.coalesce(func.avg(Review.mark), 0.0))
            .where(Review.cosmetic_id == Cosmetics.cosmetic_id)
            .correlate(Cosmetics)
            .scalar_subquery()
        )

        popularity_score = likes_count + reviews_count + recommendations_count

        stmt = (
            select(Cosmetics, avg_rating.label("avg_rating"))
            .options(
                selectinload(Cosmetics.brand),
                selectinload(Cosmetics.category),
                selectinload(Cosmetics.type),
                selectinload(Cosmetics.skin_types),
            )
            .order_by(desc(popularity_score))
            .limit(limit)
        )

        result = await db.execute(stmt)
        rows = result.all()
        logger.debug("Fetched %d top popular products", len(rows))
        return rows

    except SQLAlchemyError as e:
        logger.error("Database error fetching popular products: %s", str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Popular products error: {str(e)}")


async def get_products_by_ids_repo(
    db: AsyncSession, cosmetic_ids: list[int]
) -> Sequence[Cosmetics]:
    """
    Получает полные модели косметики по списку ID.
    """
    if not cosmetic_ids:
        return []

    logger.debug("Fetching %d cosmetics by ID list", len(cosmetic_ids))
    try:
        stmt = (
            select(Cosmetics)
            .where(Cosmetics.cosmetic_id.in_(cosmetic_ids))
            .options(
                selectinload(Cosmetics.brand),
                selectinload(Cosmetics.category),
                selectinload(Cosmetics.type),
                selectinload(Cosmetics.skin_types),
            )
        )
        result = await db.execute(stmt)
        rows = result.scalars().unique().all()
        logger.debug("Fetched %d cosmetics by ID list (requested %d)", len(rows), len(cosmetic_ids))
        return rows
    except SQLAlchemyError as e:
        logger.error("Database error fetching cosmetics by IDs: %s", str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def track_product_view_repo(cosmetic_id: int, db: AsyncSession, user_id: int):
    logger.debug("Tracking VIEW activity: user_id=%s, cosmetic_id=%s", user_id, cosmetic_id)
    try:
        activity = UserActivity(
            user_id=user_id, cosmetic_id=cosmetic_id, action_type="VIEW"
        )
        db.add(activity)
        await db.commit()
        return {"status": "success"}
    except Exception as e:
        logger.error(
            "Error tracking product view for user_id=%s, cosmetic_id=%s: %s",
            user_id, cosmetic_id, str(e),
        )
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def get_today_recommendations_repo(db: AsyncSession, user_id: int):
    logger.debug("Checking today's cached recommendations for user_id=%s", user_id)
    try:
        time_stmt = (
            select(Recommendation.time)
            .where(Recommendation.user_id == user_id)
            .limit(1)
        )
        rec_time = (await db.execute(time_stmt)).scalar()

        if not rec_time or rec_time.date() != date.today():
            logger.debug("No valid cached recommendations for today: user_id=%s", user_id)
            return None

        products_stmt = (
            select(Cosmetics)
            .join(Recommendation, Cosmetics.cosmetic_id == Recommendation.cosmetic_id)
            .where(Recommendation.user_id == user_id)
            .options(
                selectinload(Cosmetics.brand),
                selectinload(Cosmetics.category),
                selectinload(Cosmetics.type),
            )
        )
        result = await db.execute(products_stmt)
        products = result.scalars().all()
        logger.debug("Found %d cached recommendations for user_id=%s", len(products), user_id)
        return products

    except Exception as e:
        logger.error("Error fetching cached recommendations for user_id=%s: %s", user_id, str(e))
        return None


async def get_shops_by_cosmetic_id(
    db: AsyncSession, cosmetic_id: int
) -> Sequence[WhereToBuy]:
    logger.debug("Fetching shops for cosmetic_id=%s", cosmetic_id)
    stmt = select(WhereToBuy).where(WhereToBuy.cosmetic_id == cosmetic_id)
    result = await db.execute(stmt)
    shops = result.scalars().all()
    logger.debug("Found %d shops for cosmetic_id=%s", len(shops), cosmetic_id)
    return shops


async def get_user_best_products_repo(db: AsyncSession, user_id: int, limit: int = 5):
    """
    Вычисляет топ-5 средств пользователя на основе активности за последние 30 дней.
    """
    logger.debug("Fetching top %d best products for user_id=%s", limit, user_id)
    thirty_days_ago = datetime.now() - timedelta(days=30)

    routine_score_sub = (
        select(Care.cosmetic_id, (func.count(RoutineLog.log_id) * 5).label("score"))
        .join(RoutineLog, Care.care_id == RoutineLog.care_id)
        .where(
            Care.user_id == user_id,
            RoutineLog.is_completed.is_(True),
            RoutineLog.date >= thirty_days_ago.date(),
        )
        .group_by(Care.cosmetic_id)
        .subquery()
    )

    view_score_sub = (
        select(
            UserActivity.cosmetic_id,
            (func.count(UserActivity.activity_id) * 1).label("score"),
        )
        .where(
            UserActivity.user_id == user_id,
            UserActivity.action_type == "VIEW",
            UserActivity.created_at >= thirty_days_ago,
        )
        .group_by(UserActivity.cosmetic_id)
        .subquery()
    )

    like_score_sub = (
        select(Like.cosmetic_id, literal_column("15").label("score"))
        .where(Like.user_id == user_id)
        .subquery()
    )

    total_score = (
        func.coalesce(routine_score_sub.c.score, 0)
        + func.coalesce(view_score_sub.c.score, 0)
        + func.coalesce(like_score_sub.c.score, 0)
    ).label("total_engagement_score")

    stmt = (
        select(Cosmetics, total_score)
        .outerjoin(
            routine_score_sub, Cosmetics.cosmetic_id == routine_score_sub.c.cosmetic_id
        )
        .outerjoin(
            view_score_sub, Cosmetics.cosmetic_id == view_score_sub.c.cosmetic_id
        )
        .outerjoin(
            like_score_sub, Cosmetics.cosmetic_id == like_score_sub.c.cosmetic_id
        )
        .options(
            selectinload(Cosmetics.brand),
            selectinload(Cosmetics.category),
            selectinload(Cosmetics.type),
        )
        .where(total_score > 0)
        .order_by(desc("total_engagement_score"))
        .limit(limit)
    )

    result = await db.execute(stmt)
    rows = result.all()
    logger.debug("Found %d best products for user_id=%s based on 30-day activity", len(rows), user_id)
    return rows
