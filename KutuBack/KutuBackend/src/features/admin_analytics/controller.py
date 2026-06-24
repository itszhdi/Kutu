from typing import List

from fastapi import APIRouter, Depends, Query

from src.database.depends import DBSession
from src.features.admin.auth_service import get_current_admin
from src.features.admin_analytics import service
from src.features.admin_analytics.model import (
    ActivityHeatmapCell,
    AdherenceVsImprovementResponse,
    AnalyticsKPIs,
    CategoryEffectivenessItem,
    DemographicsResponse,
    ExtendedKPIs,
    FeatureUsageItem,
    FunnelResponse,
    RecEffectivenessResponse,
    RetentionCohortResponse,
    RoutineTrendPoint,
    ScanTrendPoint,
    SkinConditionTrendResponse,
    SkincareScanCorrelationResponse,
    SkinScoreTrendPoint,
)

analyticsRouter = APIRouter(
    prefix="/admin/analytics",
    tags=["Admin Analytics"],
    dependencies=[Depends(get_current_admin)],
)


# ─── Legacy endpoints (preserved for backward compatibility) ────────

@analyticsRouter.get("/kpis", response_model=AnalyticsKPIs)
async def get_kpis(db: DBSession):
    return await service.get_analytics_kpis(db)


@analyticsRouter.get("/adherence-vs-improvement", response_model=AdherenceVsImprovementResponse)
async def get_adherence_vs_improvement(db: DBSession):
    return await service.get_adherence_vs_improvement(db)


@analyticsRouter.get("/recommendation-effectiveness", response_model=RecEffectivenessResponse)
async def get_recommendation_effectiveness(db: DBSession):
    return await service.get_rec_effectiveness(db)


@analyticsRouter.get("/feature-usage", response_model=List[FeatureUsageItem])
async def get_feature_usage(db: DBSession):
    return await service.get_feature_usage(db)


@analyticsRouter.get("/routine-completion-trend", response_model=List[RoutineTrendPoint])
async def get_routine_trend(db: DBSession):
    return await service.get_routine_trend(db)


@analyticsRouter.get("/scan-trend", response_model=List[ScanTrendPoint])
async def get_scan_trend(db: DBSession):
    return await service.get_scan_trend(db)


@analyticsRouter.get("/skin-score-trend", response_model=List[SkinScoreTrendPoint])
async def get_skin_score_trend(db: DBSession):
    return await service.get_skin_score_trend(db)


# ─── Extended analytics endpoints ───────────────────────────────────


@analyticsRouter.get("/kpis-extended", response_model=ExtendedKPIs)
async def get_kpis_extended(
    db: DBSession,
    window_days: int = Query(90, ge=7, le=365),
):
    return await service.get_kpis_extended(db, window_days)


@analyticsRouter.get("/demographics", response_model=DemographicsResponse)
async def get_demographics(
    db: DBSession,
    window_days: int = Query(90, ge=7, le=365),
):
    return await service.get_demographics(db, window_days)


@analyticsRouter.get("/skin-conditions", response_model=SkinConditionTrendResponse)
async def get_skin_conditions(db: DBSession):
    return await service.get_skin_conditions(db)


@analyticsRouter.get("/skincare-scan-correlation", response_model=SkincareScanCorrelationResponse)
async def get_skincare_scan_correlation(
    db: DBSession,
    window_days: int = Query(90, ge=7, le=365),
):
    return await service.get_skincare_scan_correlation(db, window_days)


@analyticsRouter.get("/funnel", response_model=FunnelResponse)
async def get_funnel(db: DBSession):
    return await service.get_onboarding_funnel(db)


@analyticsRouter.get("/retention", response_model=RetentionCohortResponse)
async def get_retention(db: DBSession):
    return await service.get_retention_cohorts(db)


@analyticsRouter.get("/routine-heatmap", response_model=List[ActivityHeatmapCell])
async def get_routine_heatmap(
    db: DBSession,
    window_days: int = Query(90, ge=7, le=365),
):
    return await service.get_routine_heatmap(db, window_days)


@analyticsRouter.get("/category-effectiveness", response_model=List[CategoryEffectivenessItem])
async def get_category_effectiveness(
    db: DBSession,
    window_days: int = Query(90, ge=7, le=365),
):
    return await service.get_category_effectiveness(db, window_days)
