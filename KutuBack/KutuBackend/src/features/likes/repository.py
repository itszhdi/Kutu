import logging
from sqlalchemy.orm import joinedload

from src.entities import Like, Cosmetics
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy import select, delete, exists

logger = logging.getLogger(__name__)


async def add_user_like(db: AsyncSession, user_id: int, cosmetic_id: int) -> Like:
    logger.debug("Inserting like: user_id=%s, cosmetic_id=%s", user_id, cosmetic_id)
    new_like = Like(user_id=user_id, cosmetic_id=cosmetic_id)
    db.add(new_like)
    await db.commit()
    await db.refresh(new_like)
    logger.debug("Like inserted: like_id=%s, user_id=%s, cosmetic_id=%s", new_like.like_id, user_id, cosmetic_id)
    return new_like


async def delete_user_like(db: AsyncSession, user_id: int, cosmetic_id: int) -> bool:
    logger.debug("Deleting like: user_id=%s, cosmetic_id=%s", user_id, cosmetic_id)
    stmt = delete(Like).where(Like.user_id == user_id, Like.cosmetic_id == cosmetic_id)
    result = await db.execute(stmt)
    await db.commit()
    deleted = result.rowcount > 0
    logger.debug("Like deleted: user_id=%s, cosmetic_id=%s, success=%s", user_id, cosmetic_id, deleted)
    return deleted


async def get_user_liked_products(db: AsyncSession, user_id: int):
    logger.debug("Fetching liked products for user_id=%s", user_id)
    stmt = (
        select(Cosmetics)
        .join(Like, Like.cosmetic_id == Cosmetics.cosmetic_id)
        .where(Like.user_id == user_id)
        .options(
            joinedload(Cosmetics.brand),
            joinedload(Cosmetics.category),
            joinedload(Cosmetics.type),
        )
    )
    result = await db.execute(stmt)
    products = result.scalars().all()
    logger.debug("Found %d liked products for user_id=%s", len(products), user_id)
    return products


async def check_like_exists(db: AsyncSession, user_id: int, cosmetic_id: int) -> bool:
    logger.debug("Checking like existence: user_id=%s, cosmetic_id=%s", user_id, cosmetic_id)
    query = select(
        exists().where(Like.user_id == user_id, Like.cosmetic_id == cosmetic_id)
    )
    result = await db.execute(query)
    exists_val = result.scalar()
    logger.debug("Like exists=%s for user_id=%s, cosmetic_id=%s", exists_val, user_id, cosmetic_id)
    return exists_val
