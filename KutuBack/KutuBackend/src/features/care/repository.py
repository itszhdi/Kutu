import logging
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.orm import selectinload
from typing import List, Dict, Any, Sequence
from sqlalchemy import select, func, delete, insert, or_, and_
from datetime import date, timedelta
from src.entities import Care, Cosmetics, RoutineLog
from src.entities.user_cosmetics import UserCosmetic

logger = logging.getLogger(__name__)


async def get_cosmetics_data_map(
    db: AsyncSession, cosmetic_ids: List[int]
) -> dict:
    """Returns {cosmetic_id: (category_name, composition, product_name)} for a list of DB cosmetic IDs."""
    if not cosmetic_ids:
        return {}
    try:
        stmt = (
            select(Cosmetics)
            .where(Cosmetics.cosmetic_id.in_(cosmetic_ids))
            .options(selectinload(Cosmetics.category))
        )
        result = await db.execute(stmt)
        products = result.scalars().all()
        return {
            p.cosmetic_id: (
                p.category.category_name if p.category else "Обычный уход",
                p.composition or "",
                p.product_name,
            )
            for p in products
        }
    except SQLAlchemyError as e:
        logger.error("Database error building cosmetics data map: %s", str(e))
        await db.rollback()
        return {}


async def get_user_cosmetics_data_map(
    db: AsyncSession, user_cosmetic_ids: List[int]
) -> dict:
    """Returns {user_cosmetic_id: (category_name, composition, product_name)} for a list of user cosmetic IDs."""
    if not user_cosmetic_ids:
        return {}
    try:
        stmt = (
            select(UserCosmetic)
            .where(UserCosmetic.user_cosmetic_id.in_(user_cosmetic_ids))
            .options(selectinload(UserCosmetic.category))
        )
        result = await db.execute(stmt)
        products = result.scalars().all()
        return {
            p.user_cosmetic_id: (
                p.category.category_name if p.category else "Обычный уход",
                p.composition or "",
                p.product_name,
            )
            for p in products
        }
    except SQLAlchemyError as e:
        logger.error("Database error building user cosmetics data map: %s", str(e))
        await db.rollback()
        return {}


async def get_cosmetic_categories_map(db: AsyncSession, cosmetic_ids: List[int]):
    """
    Возвращает информацию о категориях для списка ID косметики.
    """
    logger.debug("Fetching category map for %d cosmetic IDs", len(cosmetic_ids))
    try:
        stmt = (
            select(Cosmetics)
            .where(Cosmetics.cosmetic_id.in_(cosmetic_ids))
            .options(selectinload(Cosmetics.category))
        )
        result = await db.execute(stmt)
        products = result.scalars().all()

        category_map = {p.cosmetic_id: p.category.category_name for p in products if p.category}
        logger.debug(
            "Category map built: %d out of %d cosmetics have categories",
            len(category_map), len(cosmetic_ids),
        )
        return category_map

    except SQLAlchemyError as e:
        logger.error("Database error building category map: %s", str(e))
        await db.rollback()


async def clear_user_care_routine(db: AsyncSession, user_id: int) -> None:
    """Удаляет все старые средства из ухода пользователя."""
    logger.debug("Clearing existing care routine for user_id=%s", user_id)
    stmt = (
        delete(Care)
        .where(Care.user_id == user_id)
        .execution_options(synchronize_session=False)
    )
    await db.execute(stmt)
    logger.debug("Care routine cleared for user_id=%s", user_id)


async def insert_care_items(db: AsyncSession, items_data: List[Dict[str, Any]]) -> None:
    """Массово добавляет новые средства в уход."""
    if items_data:
        logger.debug("Inserting %d care items into DB", len(items_data))
        stmt = insert(Care).values(items_data)
        await db.execute(stmt)
        logger.debug("Inserted %d care items", len(items_data))


async def get_care_items_by_user(db: AsyncSession, user_id: int) -> Sequence[Care]:
    """Получает список средств в уходе с подгрузкой информации о косметике."""
    logger.debug("Fetching care items for user_id=%s", user_id)
    stmt = (
        select(Care)
        .where(Care.user_id == user_id)
        .options(
            selectinload(Care.cosmetic).selectinload(Cosmetics.brand),
            selectinload(Care.cosmetic).selectinload(Cosmetics.category),
            selectinload(Care.cosmetic).selectinload(Cosmetics.type),
            selectinload(Care.cosmetic).selectinload(Cosmetics.skin_types),
            selectinload(Care.user_cosmetic).selectinload(UserCosmetic.category),
            selectinload(Care.user_cosmetic).selectinload(UserCosmetic.type),
        )
        .order_by(Care.step)
    )
    result = await db.execute(stmt)
    items = result.scalars().all()
    logger.debug("Found %d care items for user_id=%s", len(items), user_id)
    return items


async def get_care_item_by_id(db: AsyncSession, user_id: int, care_id: int) -> Care | None:
    """Возвращает конкретное средство из ухода с проверкой владельца."""
    stmt = select(Care).where(Care.care_id == care_id, Care.user_id == user_id)
    result = await db.execute(stmt)
    return result.scalar_one_or_none()


async def delete_care_item_by_id(db: AsyncSession, user_id: int, care_id: int) -> int:
    """Удаляет конкретное средство из ухода по его ID. Возвращает количество удаленных строк."""
    logger.debug("Deleting care item care_id=%s for user_id=%s", care_id, user_id)
    stmt = delete(Care).where(Care.user_id == user_id, Care.care_id == care_id)
    result = await db.execute(stmt)
    deleted = result.rowcount
    logger.debug("Deleted %d care item(s): care_id=%s, user_id=%s", deleted, care_id, user_id)
    return deleted


async def upsert_routine_log(
    db: AsyncSession,
    user_id: int,
    care_id: int,
    log_date: date,
    period: str,
    is_completed: bool,
) -> RoutineLog:
    """Создает новую запись о выполнении или обновляет существующую"""
    logger.debug(
        "Upserting routine log: user_id=%s, care_id=%s, date=%s, period=%s, is_completed=%s",
        user_id, care_id, log_date, period, is_completed,
    )

    if period == "weekly":
        monday = log_date - timedelta(days=log_date.weekday())
        sunday = monday + timedelta(days=6)

        stmt = select(RoutineLog).where(
            RoutineLog.user_id == user_id,
            RoutineLog.care_id == care_id,
            RoutineLog.period == period,
            RoutineLog.date >= monday,
            RoutineLog.date <= sunday,
        )
    else:
        stmt = select(RoutineLog).where(
            RoutineLog.user_id == user_id,
            RoutineLog.care_id == care_id,
            RoutineLog.date == log_date,
            RoutineLog.period == period,
        )

    result = await db.execute(stmt)
    log = result.scalar_one_or_none()

    if log:
        log.is_completed = is_completed
        logger.debug(
            "Updated existing routine log: user_id=%s, care_id=%s, is_completed=%s",
            user_id, care_id, is_completed,
        )
    else:
        log = RoutineLog(
            user_id=user_id,
            care_id=care_id,
            date=log_date,
            period=period,
            is_completed=is_completed,
        )
        db.add(log)
        logger.debug(
            "Created new routine log: user_id=%s, care_id=%s, date=%s, period=%s",
            user_id, care_id, log_date, period,
        )

    return log


async def get_logs_for_date(
    db: AsyncSession, user_id: int, target_date: date
) -> Sequence[RoutineLog]:
    logger.debug("Fetching completed routine logs for user_id=%s on date=%s", user_id, target_date)

    monday = target_date - timedelta(days=target_date.weekday())
    sunday = monday + timedelta(days=6)

    stmt = select(RoutineLog).where(
        RoutineLog.user_id == user_id,
        RoutineLog.is_completed == True,
        or_(
            and_(RoutineLog.date == target_date, RoutineLog.period != "weekly"),
            and_(
                RoutineLog.date >= monday,
                RoutineLog.date <= sunday,
                RoutineLog.period == "weekly",
            ),
        ),
    )
    result = await db.execute(stmt)
    logs = result.scalars().all()
    logger.debug(
        "Found %d completed log entries for user_id=%s on date=%s",
        len(logs), user_id, target_date,
    )
    return logs


async def get_completed_stats_for_period(
    db: AsyncSession, user_id: int, start_date: date, end_date: date
):
    """Считает количество выполненных шагов по дням (для графиков статистики)"""
    logger.debug(
        "Fetching completion stats for user_id=%s: %s to %s", user_id, start_date, end_date
    )
    stmt = (
        select(RoutineLog.date, func.count(RoutineLog.log_id).label("completed_count"))
        .where(
            RoutineLog.user_id == user_id,
            RoutineLog.date >= start_date,
            RoutineLog.date <= end_date,
            RoutineLog.is_completed == True,
        )
        .group_by(RoutineLog.date)
        .order_by(RoutineLog.date)
    )
    result = await db.execute(stmt)
    rows = result.all()
    logger.debug(
        "Completion stats fetched for user_id=%s: %d active days in period",
        user_id, len(rows),
    )
    return rows


async def get_user_cosmetic_for_care(
    db: AsyncSession, user_id: int, user_cosmetic_id: int
) -> UserCosmetic | None:
    """Fetches a user cosmetic by ID with ownership check, loading category and type."""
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
