import logging
from typing import Optional, Sequence
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.orm import selectinload
from src.entities.user_cosmetics import UserCosmetic

logger = logging.getLogger(__name__)


async def create_user_cosmetic(
    db: AsyncSession, user_id: int, data: dict
) -> UserCosmetic:
    obj = UserCosmetic(**data, user_id=user_id)
    db.add(obj)
    await db.flush()
    logger.debug("Created user_cosmetic id=%s for user_id=%s", obj.user_cosmetic_id, user_id)
    return obj


async def get_user_cosmetics(
    db: AsyncSession, user_id: int
) -> Sequence[UserCosmetic]:
    stmt = (
        select(UserCosmetic)
        .where(UserCosmetic.user_id == user_id)
        .options(
            selectinload(UserCosmetic.category),
            selectinload(UserCosmetic.type),
        )
        .order_by(UserCosmetic.created_at.desc())
    )
    result = await db.execute(stmt)
    return result.scalars().all()


async def get_user_cosmetic_by_id(
    db: AsyncSession, user_id: int, user_cosmetic_id: int
) -> Optional[UserCosmetic]:
    stmt = (
        select(UserCosmetic)
        .where(
            UserCosmetic.user_cosmetic_id == user_cosmetic_id,
            UserCosmetic.user_id == user_id,
        )
        .options(
            selectinload(UserCosmetic.category),
            selectinload(UserCosmetic.type),
        )
    )
    result = await db.execute(stmt)
    return result.scalar_one_or_none()


async def update_user_cosmetic(
    db: AsyncSession, obj: UserCosmetic, updates: dict
) -> UserCosmetic:
    for key, value in updates.items():
        setattr(obj, key, value)
    await db.flush()
    logger.debug("Updated user_cosmetic id=%s", obj.user_cosmetic_id)
    return obj


async def delete_user_cosmetic(db: AsyncSession, obj: UserCosmetic) -> None:
    await db.delete(obj)
    await db.flush()
    logger.debug("Deleted user_cosmetic id=%s", obj.user_cosmetic_id)
