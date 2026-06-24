import logging
from sqlalchemy import select, delete, update
from sqlalchemy.ext.asyncio import AsyncSession
from src.entities import (
    User,
    Brand,
    Cosmetics,
    Review,
    Type,
    Article,
    LegalPolicy,
    Admin,
)
from typing import Type as T, List, Any

logger = logging.getLogger(__name__)


async def get_admin_by_email(db: AsyncSession, email: str) -> Admin | None:
    result = await db.execute(select(Admin).where(Admin.email == email))
    return result.scalar_one_or_none()


async def get_admin_by_id(db: AsyncSession, admin_id: int) -> Admin | None:
    result = await db.execute(select(Admin).where(Admin.admin_id == admin_id))
    return result.scalar_one_or_none()


async def update_admin_name(db: AsyncSession, admin_id: int, name: str) -> Admin:
    await db.execute(update(Admin).where(Admin.admin_id == admin_id).values(name=name))
    await db.commit()
    return await get_admin_by_id(db, admin_id)


async def set_admin_pending_email(
    db: AsyncSession, admin_id: int, pending_email: str, hashed_otp: str, otp_expiry
) -> Admin:
    await db.execute(
        update(Admin)
        .where(Admin.admin_id == admin_id)
        .values(pending_email=pending_email, otp=hashed_otp, otp_expiry=otp_expiry)
    )
    await db.commit()
    return await get_admin_by_id(db, admin_id)


async def confirm_admin_email(db: AsyncSession, admin_id: int) -> Admin:
    admin = await get_admin_by_id(db, admin_id)
    await db.execute(
        update(Admin)
        .where(Admin.admin_id == admin_id)
        .values(email=admin.pending_email, pending_email=None, otp=None, otp_expiry=None)
    )
    await db.commit()
    return await get_admin_by_id(db, admin_id)


async def update_admin_password(db: AsyncSession, admin_id: int, hashed_password: str) -> Admin:
    await db.execute(
        update(Admin).where(Admin.admin_id == admin_id).values(password=hashed_password)
    )
    await db.commit()
    return await get_admin_by_id(db, admin_id)


async def create_new_admin(
    db: AsyncSession, name: str, email: str, hashed_password: str
) -> Admin:
    new_admin = Admin(name=name, email=email, password=hashed_password)
    db.add(new_admin)
    await db.commit()
    await db.refresh(new_admin)
    return new_admin


class AdminRepository:
    def __init__(self, db: AsyncSession):
        self.db = db

    async def get_all(self, model: T) -> List[Any]:
        logger.debug("Admin get_all: model=%s", model.__name__)
        result = await self.db.execute(select(model))
        rows = result.scalars().all()
        logger.debug(
            "Admin get_all: model=%s, fetched %d records", model.__name__, len(rows)
        )
        return rows

    async def get_by_id(self, model: T, obj_id: int):
        logger.debug("Admin get_by_id: model=%s, obj_id=%s", model.__name__, obj_id)
        result = await self.db.execute(
            select(model).filter(getattr(model, self._get_pk(model)) == obj_id)
        )
        obj = result.scalar_one_or_none()
        if obj is None:
            logger.debug(
                "Admin get_by_id: model=%s, obj_id=%s not found", model.__name__, obj_id
            )
        return obj

    async def create(self, model: T, data: dict):
        logger.debug("Admin create: model=%s", model.__name__)
        obj = model(**data)
        self.db.add(obj)
        await self.db.commit()
        await self.db.refresh(obj)
        logger.info(
            "Admin create: model=%s, created with pk=%s",
            model.__name__,
            getattr(obj, self._get_pk(model), None),
        )
        return obj

    async def bulk_create(self, model: T, items: List[dict]) -> List[Any]:
        logger.debug("Admin bulk_create: model=%s, count=%d", model.__name__, len(items))
        objects = [model(**data) for data in items]
        self.db.add_all(objects)
        await self.db.commit()
        for obj in objects:
            await self.db.refresh(obj)
        logger.info(
            "Admin bulk_create: model=%s, created %d records",
            model.__name__, len(objects),
        )
        return objects

    async def update(self, model: T, obj_id: int, data: dict):
        logger.debug(
            "Admin update: model=%s, obj_id=%s, fields=%s",
            model.__name__,
            obj_id,
            list(data.keys()),
        )
        pk = self._get_pk(model)
        await self.db.execute(
            update(model).where(getattr(model, pk) == obj_id).values(**data)
        )
        await self.db.commit()
        result = await self.get_by_id(model, obj_id)
        logger.info("Admin update: model=%s, obj_id=%s updated", model.__name__, obj_id)
        return result

    async def delete(self, model: T, obj_id: int):
        logger.debug("Admin delete: model=%s, obj_id=%s", model.__name__, obj_id)
        pk = self._get_pk(model)
        await self.db.execute(delete(model).where(getattr(model, pk) == obj_id))
        await self.db.commit()
        logger.info("Admin delete: model=%s, obj_id=%s deleted", model.__name__, obj_id)

    def _get_pk(self, model):
        if model == LegalPolicy:
            return "legal_policies_id"
        if model == Brand:
            return "brand_id"
        if model == Cosmetics:
            return "cosmetic_id"
        if model == Review:
            return "review_id"
        if model == Type:
            return "type_id"
        if model == User:
            return "user_id"
        if model == Article:
            return "article_id"
        return "id"
