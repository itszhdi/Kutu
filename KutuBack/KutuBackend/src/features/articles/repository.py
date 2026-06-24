import logging
from typing import List
from sqlalchemy import select, func
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.exc import SQLAlchemyError
from fastapi import HTTPException

from src.entities import Article

logger = logging.getLogger(__name__)


async def get_random_articles_db(db: AsyncSession, limit: int = 5) -> List[Article]:
    """
    Выполняет запрос к БД для получения случайных статей.
    """
    logger.debug("Fetching %d random articles from DB", limit)
    try:
        stmt = await db.execute(select(Article).order_by(func.random()).limit(limit))
        result = stmt.scalars().all()
        logger.debug("Fetched %d random articles", len(result))
        return result

    except SQLAlchemyError as e:
        logger.error("Database error loading random articles: %s", str(e))
        raise HTTPException(
            status_code=500,
            detail=f"Database error loading random articles: {str(e)}",
        )
