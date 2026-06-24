import logging

from sqlalchemy.ext.asyncio import AsyncSession
from fastapi import HTTPException

logger = logging.getLogger(__name__)

from src.core.i18n import Language
from src.features.statistics.model import (
    FullStatisticsResponse,
    OverviewStats,
    DailyCompletionStat,
    MonthlyActivityStat,
    CategoryUsageStat,
    ProgressPoint,
)
from src.features.statistics.repository import (
    get_total_scans_repo,
    get_current_month_scans_repo,
    get_total_care_items_repo,
    get_streaks_repo,
    get_daily_completion_repo,
    get_monthly_activity_repo,
    get_category_distribution_repo,
    get_progress_trend_repo,
)


async def get_full_statistics_service(
    db: AsyncSession, user_id: int, lang: Language = Language.RU
) -> FullStatisticsResponse:
    logger.debug("Building full statistics for user_id=%s", user_id)
    try:
        total_scans = await get_total_scans_repo(db, user_id)
        current_month_scans = await get_current_month_scans_repo(db, user_id)
        total_care_items = await get_total_care_items_repo(db, user_id)
        current_streak, best_streak = await get_streaks_repo(db, user_id)

        logger.debug(
            "Statistics overview for user_id=%s: total_scans=%d, month_scans=%d, "
            "care_items=%d, current_streak=%d, best_streak=%d",
            user_id, total_scans, current_month_scans,
            total_care_items, current_streak, best_streak,
        )

        daily_raw = await get_daily_completion_repo(db, user_id, days=30)
        monthly_raw = await get_monthly_activity_repo(db, user_id, months=6)
        category_raw = await get_category_distribution_repo(db, user_id, lang)
        progress_raw = await get_progress_trend_repo(db, user_id)

        rates = [r["completion_rate"] for r in daily_raw if r["total_count"] > 0]
        avg_rate = round(sum(rates) / len(rates), 4) if rates else 0.0

        overview = OverviewStats(
            total_scans=total_scans,
            current_month_scans=current_month_scans,
            avg_completion_rate=avg_rate,
            current_streak=current_streak,
            best_streak=best_streak,
            total_care_items=total_care_items,
        )

        daily_completion = [DailyCompletionStat(**r) for r in daily_raw]
        monthly_activity = [MonthlyActivityStat(**r) for r in monthly_raw]
        category_distribution = [CategoryUsageStat(**r) for r in category_raw]
        progress_trend = [ProgressPoint(**r) for r in progress_raw]

        logger.info(
            "Statistics built for user_id=%s: avg_completion_rate=%.2f, "
            "progress_points=%d, categories=%d",
            user_id, avg_rate, len(progress_trend), len(category_distribution),
        )
        return FullStatisticsResponse(
            overview=overview,
            daily_completion=daily_completion,
            monthly_activity=monthly_activity,
            category_distribution=category_distribution,
            progress_trend=progress_trend,
        )

    except HTTPException:
        raise
    except Exception as e:
        logger.error("Error building statistics for user_id=%s: %s", user_id, str(e))
        raise HTTPException(
            status_code=500,
            detail=f"Error building statistics: {str(e)}",
        )
