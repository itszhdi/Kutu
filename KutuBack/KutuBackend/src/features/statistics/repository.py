import logging
from datetime import date, timedelta
from typing import List, Tuple

from fastapi import HTTPException
from sqlalchemy import func, select, case, text
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.ext.asyncio import AsyncSession

from src.entities import Care, Cosmetics, Category, Analyse, UserActivity
from src.entities.progress import Progress
from src.entities.routine_log import RoutineLog
from src.core.i18n import localize_obj, Language

logger = logging.getLogger(__name__)

_CATEGORY_FIELDS = ("category_name", "description")


async def get_total_scans_repo(db: AsyncSession, user_id: int) -> int:
    logger.debug("Fetching total scan count for user_id=%s", user_id)
    result = await db.execute(
        select(func.count(Analyse.analyse_id)).where(Analyse.user_id == user_id)
    )
    count = result.scalar() or 0
    logger.debug("Total scans for user_id=%s: %d", user_id, count)
    return count


async def get_current_month_scans_repo(db: AsyncSession, user_id: int) -> int:
    logger.debug("Fetching current month scan count for user_id=%s", user_id)
    today = date.today()
    month_start = today.replace(day=1)
    result = await db.execute(
        select(func.count(Analyse.analyse_id)).where(
            Analyse.user_id == user_id,
            func.date(Analyse.created_at) >= month_start,
        )
    )
    count = result.scalar() or 0
    logger.debug("Current month scans for user_id=%s: %d (since %s)", user_id, count, month_start)
    return count


async def get_total_care_items_repo(db: AsyncSession, user_id: int) -> int:
    logger.debug("Fetching total care item count for user_id=%s", user_id)
    result = await db.execute(
        select(func.count(Care.care_id)).where(Care.user_id == user_id)
    )
    count = result.scalar() or 0
    logger.debug("Total care items for user_id=%s: %d", user_id, count)
    return count


async def get_streaks_repo(db: AsyncSession, user_id: int) -> Tuple[int, int]:
    """
    Возвращает (current_streak, best_streak) в днях.
    День считается «выполненным», если хотя бы один RoutineLog.is_completed = True.
    """
    logger.debug("Computing streaks for user_id=%s", user_id)
    try:
        stmt = (
            select(RoutineLog.date)
            .where(
                RoutineLog.user_id == user_id,
                RoutineLog.is_completed.is_(True),
                RoutineLog.period != "weekly",
            )
            .distinct()
            .order_by(RoutineLog.date.desc())
        )
        result = await db.execute(stmt)
        completed_dates = sorted({row.date for row in result.all()}, reverse=True)

        if not completed_dates:
            logger.debug("No completed routine days found for user_id=%s", user_id)
            return 0, 0

        today = date.today()
        current_streak = 0
        check = today

        for d in completed_dates:
            if d == check or d == check - timedelta(days=1):
                if d != check:
                    check = d
                current_streak += 1
                check -= timedelta(days=1)
            else:
                break

        best = 1
        cur = 1
        all_sorted = sorted(completed_dates)
        for i in range(1, len(all_sorted)):
            if (all_sorted[i] - all_sorted[i - 1]).days == 1:
                cur += 1
                best = max(best, cur)
            else:
                cur = 1

        logger.debug(
            "Streaks for user_id=%s: current=%d, best=%d", user_id, current_streak, best
        )
        return current_streak, best

    except SQLAlchemyError as e:
        logger.error("Database error computing streaks for user_id=%s: %s", user_id, str(e))
        raise HTTPException(status_code=500, detail=str(e))


async def get_daily_completion_repo(
    db: AsyncSession, user_id: int, days: int = 30
) -> List[dict]:
    """
    Для каждого дня из последних `days` дней возвращает:
      - completed_count: уникальных care_id, отмеченных выполненными
      - total_count: общее кол-во care-позиций пользователя (не weekly)
    """
    logger.debug("Fetching daily completion for user_id=%s, last %d days", user_id, days)
    try:
        start_date = date.today() - timedelta(days=days - 1)

        total_stmt = await db.execute(
            select(func.count(Care.care_id)).where(
                Care.user_id == user_id,
                Care.period != "weekly",
            )
        )
        total_daily = total_stmt.scalar() or 0

        completed_stmt = (
            select(
                RoutineLog.date,
                func.count(RoutineLog.log_id.distinct()).label("completed"),
            )
            .where(
                RoutineLog.user_id == user_id,
                RoutineLog.is_completed.is_(True),
                RoutineLog.date >= start_date,
                RoutineLog.period != "weekly",
            )
            .group_by(RoutineLog.date)
            .order_by(RoutineLog.date)
        )
        result = await db.execute(completed_stmt)
        completed_by_date = {row.date: row.completed for row in result.all()}

        rows = []
        for i in range(days):
            d = start_date + timedelta(days=i)
            completed = completed_by_date.get(d, 0)
            rate = (completed / total_daily) if total_daily > 0 else 0.0
            rows.append(
                {
                    "date": d,
                    "completed_count": completed,
                    "total_count": total_daily,
                    "completion_rate": round(min(rate, 1.0), 4),
                }
            )

        active_days = sum(1 for r in rows if r["completed_count"] > 0)
        logger.debug(
            "Daily completion for user_id=%s: %d active days out of %d",
            user_id, active_days, days,
        )
        return rows

    except SQLAlchemyError as e:
        logger.error("Database error fetching daily completion for user_id=%s: %s", user_id, str(e))
        raise HTTPException(status_code=500, detail=str(e))


async def get_monthly_activity_repo(
    db: AsyncSession, user_id: int, months: int = 6
) -> List[dict]:
    logger.debug("Fetching monthly activity for user_id=%s, last %d months", user_id, months)
    try:
        today = date.today()
        start_month = (today.replace(day=1) - timedelta(days=months * 30)).replace(
            day=1
        )

        scan_stmt = (
            select(
                func.to_char(Analyse.created_at, "YYYY-MM").label("month"),
                func.count(Analyse.analyse_id).label("scan_count"),
            )
            .where(
                Analyse.user_id == user_id,
                func.date(Analyse.created_at) >= start_month,
            )
            .group_by(text("month"))
            .order_by(text("month"))
        )
        scan_result = await db.execute(scan_stmt)
        scans_by_month = {row.month: row.scan_count for row in scan_result.all()}

        completion_stmt = (
            select(
                func.to_char(RoutineLog.date, "YYYY-MM").label("month"),
                func.avg(
                    case(
                        (RoutineLog.is_completed.is_(True), 1),
                        else_=0,
                    )
                ).label("avg_rate"),
            )
            .where(
                RoutineLog.user_id == user_id,
                RoutineLog.date >= start_month,
                RoutineLog.period != "weekly",
            )
            .group_by(text("month"))
        )
        comp_result = await db.execute(completion_stmt)
        completion_by_month = {
            row.month: float(row.avg_rate or 0.0) for row in comp_result.all()
        }

        rows = []
        for i in range(months):

            target_date = today.replace(day=1)
            for _ in range(months - 1 - i):
                last_day_of_prev_month = target_date - timedelta(days=1)
                target_date = last_day_of_prev_month.replace(day=1)

            month_key = target_date.strftime("%Y-%m")

            rows.append(
                {
                    "month": month_key,
                    "scan_count": scans_by_month.get(month_key, 0),
                    "avg_completion_rate": round(
                        completion_by_month.get(month_key, 0.0), 4
                    ),
                }
            )

        logger.debug("Monthly activity built for user_id=%s: %d months", user_id, len(rows))
        return rows

    except SQLAlchemyError as e:
        logger.error("Database error fetching monthly activity for user_id=%s: %s", user_id, str(e))
        raise HTTPException(status_code=500, detail=str(e))


async def get_category_distribution_repo(
    db: AsyncSession, user_id: int, lang: Language = Language.RU
) -> List[dict]:
    logger.debug("Fetching care category distribution for user_id=%s", user_id)
    try:
        stmt = (
            select(
                Category.category_id,
                func.count(Care.care_id).label("count"),
            )
            .join(Cosmetics, Care.cosmetic_id == Cosmetics.cosmetic_id)
            .outerjoin(Category, Cosmetics.category_id == Category.category_id)
            .where(Care.user_id == user_id)
            .group_by(Category.category_id)
            .order_by(func.count(Care.care_id).desc())
        )
        result = await db.execute(stmt)
        rows = result.all()

        total = sum(r.count for r in rows) or 1

        cat_ids = [r.category_id for r in rows if r.category_id is not None]
        cat_name_map: dict[int, str] = {}
        if cat_ids:
            cat_stmt = select(Category).where(Category.category_id.in_(cat_ids))
            cat_result = await db.execute(cat_stmt)
            categories = list(cat_result.scalars().all())
            for category in categories:
                await localize_obj(db, category, _CATEGORY_FIELDS, lang)
            cat_name_map = {c.category_id: c.category_name for c in categories}

        distribution = []
        for r in rows:
            if r.category_id is None:
                name = "Без категории"
            else:
                name = cat_name_map.get(r.category_id, "Без категории")
            distribution.append({
                "category_name": name,
                "count": r.count,
                "percentage": round(r.count / total * 100, 1),
            })

        logger.debug(
            "Category distribution for user_id=%s: %d categories", user_id, len(distribution)
        )
        return distribution

    except SQLAlchemyError as e:
        logger.error("Database error fetching category distribution for user_id=%s: %s", user_id, str(e))
        raise HTTPException(status_code=500, detail=str(e))


async def get_progress_trend_repo(db: AsyncSession, user_id: int) -> List[dict]:
    logger.debug("Fetching progress trend for user_id=%s", user_id)
    try:
        stmt = (
            select(Progress)
            .where(Progress.user_id == user_id)
            .order_by(Progress.time.asc())
        )
        result = await db.execute(stmt)
        records = list(result.scalars().all())

        trend = [
            {
                "date": r.time.strftime("%Y-%m-%d"),
                "mark": r.mark,
            }
            for r in records
        ]
        logger.debug(
            "Progress trend for user_id=%s: %d data points", user_id, len(trend)
        )
        return trend

    except SQLAlchemyError as e:
        logger.error("Database error fetching progress trend for user_id=%s: %s", user_id, str(e))
        raise HTTPException(status_code=500, detail=str(e))
