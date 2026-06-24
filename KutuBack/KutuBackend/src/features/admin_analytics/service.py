import logging
from typing import List

from sqlalchemy.ext.asyncio import AsyncSession

from src.features.admin_analytics import repository as repo
from src.features.admin_analytics.model import (
    ActivityHeatmapCell,
    AdherenceBucket,
    AdherenceVsImprovementResponse,
    AnalyticsKPIs,
    CategoryEffectivenessItem,
    DemographicsResponse,
    DemographicsSegment,
    ExtendedKPIs,
    FeatureUsageItem,
    FunnelResponse,
    FunnelStepPoint,
    KPIWithDelta,
    RecEffectivenessResponse,
    RecWeeklyPoint,
    RetentionCohortResponse,
    RetentionCohortRow,
    RoutineTrendPoint,
    ScanTrendPoint,
    SkinConditionMonthPoint,
    SkinConditionPoint,
    SkinConditionTrendResponse,
    SkincareScanBucket,
    SkincareScanCorrelationResponse,
    SkinScoreTrendPoint,
)

logger = logging.getLogger(__name__)

_MIN_BUCKET_SIZE = 1
_ADHERENCE_TIERS = [
    ("0–25%",   0.00, 0.25),
    ("25–50%",  0.25, 0.50),
    ("50–75%",  0.50, 0.75),
    ("75–100%", 0.75, 1.01),
]


async def get_analytics_kpis(db: AsyncSession) -> AnalyticsKPIs:
    data = await repo.get_kpis_repo(db)
    return AnalyticsKPIs(**data)


async def get_adherence_vs_improvement(
    db: AsyncSession, days: int = 30
) -> AdherenceVsImprovementResponse:
    user_data = await repo.get_adherence_vs_improvement_repo(db, days)

    buckets: dict[str, list[int]] = {tier: [] for tier, _, _ in _ADHERENCE_TIERS}
    for _, adherence, delta in user_data:
        for tier, low, high in _ADHERENCE_TIERS:
            if low <= adherence < high:
                buckets[tier].append(delta)
                break

    result_buckets = [
        AdherenceBucket(
            tier=tier,
            avg_score_delta=round(sum(deltas) / len(deltas), 2),
            user_count=len(deltas),
        )
        for tier, deltas in buckets.items()
        if len(deltas) >= _MIN_BUCKET_SIZE
    ]
    return AdherenceVsImprovementResponse(buckets=result_buckets, window_days=days)


async def get_rec_effectiveness(db: AsyncSession) -> RecEffectivenessResponse:
    data = await repo.get_rec_effectiveness_repo(db)
    return RecEffectivenessResponse(
        total=data["total"],
        acted_on=data["acted_on"],
        rate=data["rate"],
        weekly_trend=[RecWeeklyPoint(**p) for p in data["weekly_trend"]],
    )


async def get_feature_usage(db: AsyncSession) -> List[FeatureUsageItem]:
    rows = await repo.get_feature_usage_repo(db)
    return [FeatureUsageItem(**r) for r in rows]


async def get_routine_trend(db: AsyncSession) -> List[RoutineTrendPoint]:
    rows = await repo.get_routine_trend_repo(db)
    return [RoutineTrendPoint(**r) for r in rows]


async def get_scan_trend(db: AsyncSession) -> List[ScanTrendPoint]:
    rows = await repo.get_scan_trend_repo(db)
    return [ScanTrendPoint(**r) for r in rows]


async def get_skin_score_trend(db: AsyncSession) -> List[SkinScoreTrendPoint]:
    rows = await repo.get_skin_score_trend_repo(db)
    return [SkinScoreTrendPoint(**r) for r in rows]


# ─────────────────────────────────────────────────────────────────────
# Extended analytics services
# ─────────────────────────────────────────────────────────────────────


async def get_kpis_extended(db: AsyncSession, window_days: int = 90) -> ExtendedKPIs:
    d = await repo.get_kpis_extended_repo(db, window_days)
    return ExtendedKPIs(
        active_users=KPIWithDelta(**d["active_users"]),
        scans=KPIWithDelta(**d["scans"]),
        adherence=KPIWithDelta(**d["adherence"]),
        skin_score_delta=KPIWithDelta(**d["skin_score_delta"]),
        new_users=KPIWithDelta(**d["new_users"]),
        rec_acted_on_rate=d["rec_acted_on_rate"],
        window_days=d["window_days"],
    )


async def get_demographics(db: AsyncSession, window_days: int = 90) -> DemographicsResponse:
    d = await repo.get_demographics_segments_repo(db, window_days)
    return DemographicsResponse(
        by_age_bucket=[DemographicsSegment(**s) for s in d["by_age_bucket"]],
        by_sex=[DemographicsSegment(**s) for s in d["by_sex"]],
        window_days=d["window_days"],
    )


async def get_skin_conditions(db: AsyncSession) -> SkinConditionTrendResponse:
    d = await repo.get_skin_condition_trend_repo(db)
    return SkinConditionTrendResponse(
        latest=[SkinConditionPoint(**p) for p in d["latest"]],
        trend=[SkinConditionMonthPoint(**p) for p in d["trend"]],
    )


async def get_skincare_scan_correlation(
    db: AsyncSession, window_days: int = 90
) -> SkincareScanCorrelationResponse:
    """Classify each user into one of 4 buckets, then aggregate."""
    rows = await repo.get_skincare_scan_correlation_repo(db, window_days)

    buckets: dict[str, list[dict]] = {
        "no-routine": [],
        "routine-no-scans": [],
        "routine-few-scans": [],
        "routine-regular-scans": [],
    }

    for r in rows:
        scans_pm = r["scans_per_month"]
        if not r["has_routine"]:
            key = "no-routine"
        elif scans_pm < 0.5:
            key = "routine-no-scans"
        elif scans_pm < 3.0:
            key = "routine-few-scans"
        else:
            key = "routine-regular-scans"
        buckets[key].append(r)

    def _agg(items: list[dict]) -> dict:
        if not items:
            return {"user_count": 0, "avg_adherence": 0.0,
                    "avg_skin_score_delta": 0.0, "avg_scans_per_month": 0.0}
        deltas = [i["score_delta"] for i in items if i["score_delta"] is not None]
        return {
            "user_count": len(items),
            "avg_adherence": round(sum(i["adherence"] for i in items) / len(items), 4),
            "avg_skin_score_delta": round(sum(deltas) / len(deltas), 2) if deltas else 0.0,
            "avg_scans_per_month": round(sum(i["scans_per_month"] for i in items) / len(items), 2),
        }

    result = []
    for key, items in buckets.items():
        agg = _agg(items)
        if agg["user_count"] < _MIN_BUCKET_SIZE:
            continue
        result.append(SkincareScanBucket(bucket=key, **agg))

    return SkincareScanCorrelationResponse(buckets=result, window_days=window_days)


async def get_onboarding_funnel(db: AsyncSession) -> FunnelResponse:
    d = await repo.get_onboarding_funnel_repo(db)
    return FunnelResponse(
        cohort_size=d["cohort_size"],
        steps=[FunnelStepPoint(**s) for s in d["steps"]],
    )


async def get_retention_cohorts(db: AsyncSession) -> RetentionCohortResponse:
    rows = await repo.get_retention_cohorts_repo(db)
    return RetentionCohortResponse(rows=[RetentionCohortRow(**r) for r in rows])


async def get_routine_heatmap(
    db: AsyncSession, window_days: int = 90
) -> List[ActivityHeatmapCell]:
    rows = await repo.get_routine_heatmap_repo(db, window_days)
    return [ActivityHeatmapCell(**r) for r in rows]


async def get_category_effectiveness(
    db: AsyncSession, window_days: int = 90
) -> List[CategoryEffectivenessItem]:
    rows = await repo.get_category_effectiveness_repo(db, window_days)
    return [CategoryEffectivenessItem(**r) for r in rows]
