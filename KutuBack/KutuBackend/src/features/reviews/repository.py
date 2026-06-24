import logging
from typing import Sequence, Optional
from fastapi import HTTPException
from sqlalchemy import select
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.orm import joinedload

from src.entities import Review

logger = logging.getLogger(__name__)


async def get_reviews_on_product(
    db: AsyncSession, cosmetic_id: int
) -> Sequence[Review]:
    """Получение всех отзывов для конкретного продукта."""
    logger.debug("Fetching reviews for cosmetic_id=%s", cosmetic_id)
    try:
        stmt = await db.execute(
            select(Review)
            .options(joinedload(Review.cosmetic))
            .where(Review.cosmetic_id == cosmetic_id)
        )
        result = stmt.scalars().all()
        logger.debug("Found %d reviews for cosmetic_id=%s", len(result), cosmetic_id)
        return result
    except SQLAlchemyError as e:
        logger.error("Database error loading reviews for cosmetic_id=%s: %s", cosmetic_id, str(e))
        raise HTTPException(
            status_code=500, detail=f"Database error loading reviews: {str(e)}"
        )


async def add_user_review(db: AsyncSession, review_data: dict) -> Review:
    """Добавление нового отзыва в БД."""
    logger.debug(
        "Inserting new review: cosmetic_id=%s, user_id=%s, mark=%s",
        review_data.get("cosmetic_id"),
        review_data.get("user_id"),
        review_data.get("mark"),
    )
    try:
        new_review = Review(**review_data)
        db.add(new_review)
        await db.commit()

        result = await get_review_by_id(db, new_review.review_id)
        logger.info(
            "Review inserted: review_id=%s, cosmetic_id=%s, user_id=%s",
            result.review_id,
            review_data.get("cosmetic_id"),
            review_data.get("user_id"),
        )
        return result

    except SQLAlchemyError as e:
        logger.error(
            "Database error inserting review for cosmetic_id=%s, user_id=%s: %s",
            review_data.get("cosmetic_id"), review_data.get("user_id"), str(e),
        )
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def get_reviews_by_user_id(db: AsyncSession, user_id: int) -> Sequence[Review]:
    """
    Получение всех отзывов по ID пользователя.
    """
    logger.debug("Fetching reviews by user_id=%s", user_id)
    try:
        stmt = await db.execute(
            select(Review)
            .options(joinedload(Review.cosmetic))
            .where(Review.user_id == user_id)
            .order_by(Review.review_date.desc())
        )
        result = stmt.scalars().all()
        logger.debug("Found %d reviews for user_id=%s", len(result), user_id)
        return result
    except SQLAlchemyError as e:
        logger.error("Database error fetching reviews for user_id=%s: %s", user_id, str(e))
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")


async def get_review_by_id(db: AsyncSession, review_id: int) -> Optional[Review]:
    """Получение одного отзыва по ID."""
    logger.debug("Fetching review by review_id=%s", review_id)
    try:
        stmt = await db.execute(
            select(Review)
            .options(joinedload(Review.cosmetic))
            .where(Review.review_id == review_id)
        )
        result = stmt.scalars().first()
        if result is None:
            logger.debug("Review not found: review_id=%s", review_id)
        return result
    except SQLAlchemyError as e:
        logger.error("Database error fetching review_id=%s: %s", review_id, str(e))
        raise HTTPException(
            status_code=500, detail=f"Database error loading review: {str(e)}"
        )


async def delete_review_from_db(db: AsyncSession, review: Review) -> None:
    """Удаление отзыва."""
    logger.debug("Deleting review review_id=%s from DB", review.review_id)
    try:
        await db.delete(review)
        await db.commit()
        logger.info("Review deleted from DB: review_id=%s", review.review_id)
    except SQLAlchemyError as e:
        logger.error("Database error deleting review_id=%s: %s", review.review_id, str(e))
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Database error deleting review: {str(e)}"
        )
