import logging
from sqlalchemy.ext.asyncio import AsyncSession
from fastapi import HTTPException
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy import select, delete, insert, func
from sqlalchemy.orm import selectinload
from typing import List, Optional, Sequence
from src.entities.recommendations import Recommendation
from src.entities.cosmetics import Cosmetics
from src.entities.brands import Brand
from src.entities.likes import Like
from src.entities.care import Care
from src.entities.reviews import Review

logger = logging.getLogger(__name__)


async def get_all_cosmetics_for_recs(db: AsyncSession) -> Sequence[Cosmetics]:
    logger.debug("Fetching all cosmetics for recommendation engine")
    try:
        stmt = await db.execute(
            select(Cosmetics).options(
                selectinload(Cosmetics.category),
                selectinload(Cosmetics.type),
                selectinload(Cosmetics.brand),
                selectinload(Cosmetics.skin_types),
            )
        )
        result = stmt.scalars().all()
        logger.debug("Fetched %d cosmetics for recommendation engine", len(result))
        return result
    except SQLAlchemyError as e:
        logger.error("Database error fetching cosmetics for recommendations: %s", str(e))
        raise HTTPException(
            status_code=500, detail=f"DB error fetching cosmetics: {str(e)}"
        )


async def clear_old_recommendations(db: AsyncSession, user_id: int):
    logger.debug("Clearing old recommendations for user_id=%s", user_id)
    try:
        stmt = (
            delete(Recommendation)
            .where(Recommendation.user_id == user_id)
            .execution_options(synchronize_session=False)
        )

        await db.execute(stmt)
        await db.commit()
        logger.debug("Old recommendations cleared for user_id=%s", user_id)
    except SQLAlchemyError as e:
        logger.error("Database error clearing recommendations for user_id=%s: %s", user_id, str(e))
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Error clearing old recs: {str(e)}"
        )


async def save_recommendation_to_db(
    db: AsyncSession, user_id: int, cosmetic_ids: List[int]
):
    logger.debug(
        "Saving %d recommendations for user_id=%s", len(cosmetic_ids), user_id
    )
    try:
        await clear_old_recommendations(db, user_id)

        if cosmetic_ids:
            stmt = insert(Recommendation).values(
                [{"user_id": user_id, "cosmetic_id": c_id} for c_id in cosmetic_ids]
            )
            await db.execute(stmt)
            await db.commit()

        logger.info(
            "Saved %d recommendations for user_id=%s", len(cosmetic_ids), user_id
        )
        return {
            "success": True,
            "message": f"Saved {len(cosmetic_ids)} recommendations.",
        }

    except SQLAlchemyError as e:
        logger.error(
            "Database error saving recommendations for user_id=%s: %s", user_id, str(e)
        )
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Database error saving recs: {str(e)}"
        )


async def get_user_recommended_cosmetics(
    db: AsyncSession,
    user_id: int,
    brand_country: Optional[str] = None,
    sort_by: Optional[str] = None,
) -> Sequence[Cosmetics]:
    logger.debug("Fetching recommended cosmetics for user_id=%s", user_id)
    try:
        stmt = (
            select(Cosmetics)
            .join(Recommendation, Cosmetics.cosmetic_id == Recommendation.cosmetic_id)
            .where(Recommendation.user_id == user_id)
            .options(
                selectinload(Cosmetics.category),
                selectinload(Cosmetics.type),
                selectinload(Cosmetics.brand),
            )
        )

        if brand_country:
            stmt = stmt.join(Brand, Cosmetics.brand_id == Brand.brand_id).where(
                func.lower(Brand.country) == brand_country.lower()
            )

        if sort_by == "new":
            stmt = stmt.order_by(Cosmetics.cosmetic_id.desc())
        elif sort_by == "popular":
            like_count = (
                select(func.count(Like.like_id))
                .where(Like.cosmetic_id == Cosmetics.cosmetic_id)
                .correlate(Cosmetics)
                .scalar_subquery()
            )
            care_count = (
                select(func.count(Care.care_id))
                .where(Care.cosmetic_id == Cosmetics.cosmetic_id)
                .correlate(Cosmetics)
                .scalar_subquery()
            )
            review_count = (
                select(func.count(Review.review_id))
                .where(Review.cosmetic_id == Cosmetics.cosmetic_id)
                .correlate(Cosmetics)
                .scalar_subquery()
            )
            stmt = stmt.order_by((like_count + care_count + review_count).desc())
        elif sort_by == "rating":
            avg_rating = (
                select(func.coalesce(func.avg(Review.mark), 0.0))
                .where(Review.cosmetic_id == Cosmetics.cosmetic_id)
                .correlate(Cosmetics)
                .scalar_subquery()
            )
            stmt = stmt.order_by(avg_rating.desc())
        else:
            stmt = stmt.order_by(Recommendation.rec_id)

        result = await db.execute(stmt)
        cosmetics = result.scalars().all()
        logger.debug(
            "Found %d recommended cosmetics for user_id=%s", len(cosmetics), user_id
        )
        return cosmetics
    except SQLAlchemyError as e:
        logger.error(
            "Database error fetching recommended cosmetics for user_id=%s: %s",
            user_id, str(e),
        )
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def get_recommended_countries(db: AsyncSession, user_id: int) -> list:
    logger.debug("Fetching recommendation countries for user_id=%s", user_id)
    try:
        stmt = (
            select(Brand.country)
            .join(Cosmetics, Cosmetics.brand_id == Brand.brand_id)
            .join(Recommendation, Recommendation.cosmetic_id == Cosmetics.cosmetic_id)
            .where(
                Recommendation.user_id == user_id,
                Brand.country.isnot(None),
                Brand.country != "",
            )
            .distinct()
            .order_by(Brand.country)
        )
        result = await db.execute(stmt)
        return list(result.scalars().all())
    except SQLAlchemyError as e:
        logger.error(
            "Database error fetching recommendation countries for user_id=%s: %s",
            user_id, str(e),
        )
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")
