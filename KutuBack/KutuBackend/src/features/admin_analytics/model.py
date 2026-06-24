from typing import Dict, List, Optional
from pydantic import BaseModel


class AnalyticsKPIs(BaseModel):
    active_users_30d: int
    scans_this_month: int
    avg_routine_adherence: float
    rec_acted_on_rate: float


class AdherenceBucket(BaseModel):
    tier: str
    avg_score_delta: float
    user_count: int


class AdherenceVsImprovementResponse(BaseModel):
    buckets: List[AdherenceBucket]
    window_days: int


class RecWeeklyPoint(BaseModel):
    week: str
    total: int
    acted_on: int
    rate: float


class RecEffectivenessResponse(BaseModel):
    total: int
    acted_on: int
    rate: float
    weekly_trend: List[RecWeeklyPoint]


class FeatureUsageItem(BaseModel):
    action_type: str
    count: int


class RoutineTrendPoint(BaseModel):
    date: str
    overall: float
    morning: float
    evening: float


class ScanTrendPoint(BaseModel):
    date: str
    count: int


class SkinScoreTrendPoint(BaseModel):
    week: str
    avg_score: float
    data_points: int


# ─────────────────────────────────────────────────────────────────────
# Extended analytics models (anonymous aggregates only)
# ─────────────────────────────────────────────────────────────────────


class KPIWithDelta(BaseModel):
    value: float
    previous_value: float
    delta_pct: float


class ExtendedKPIs(BaseModel):
    active_users: KPIWithDelta
    scans: KPIWithDelta
    adherence: KPIWithDelta
    skin_score_delta: KPIWithDelta
    new_users: KPIWithDelta
    rec_acted_on_rate: float
    window_days: int


class DemographicsSegment(BaseModel):
    segment: str
    user_count: int
    avg_adherence: float
    avg_skin_score: float
    scans_per_user: float


class DemographicsResponse(BaseModel):
    by_age_bucket: List[DemographicsSegment]
    by_sex: List[DemographicsSegment]
    window_days: int


class SkinConditionPoint(BaseModel):
    condition: str
    avg_score: float
    sample_count: int


class SkinConditionMonthPoint(BaseModel):
    month: str
    conditions: Dict[str, float]


class SkinConditionTrendResponse(BaseModel):
    latest: List[SkinConditionPoint]
    trend: List[SkinConditionMonthPoint]


class SkincareScanBucket(BaseModel):
    bucket: str
    user_count: int
    avg_adherence: float
    avg_skin_score_delta: float
    avg_scans_per_month: float


class SkincareScanCorrelationResponse(BaseModel):
    buckets: List[SkincareScanBucket]
    window_days: int


class FunnelStepPoint(BaseModel):
    step: str
    user_count: int
    pct_of_signups: float


class FunnelResponse(BaseModel):
    cohort_size: int
    steps: List[FunnelStepPoint]


class RetentionCohortRow(BaseModel):
    cohort_month: str
    cohort_size: int
    weeks: Dict[str, float]


class RetentionCohortResponse(BaseModel):
    rows: List[RetentionCohortRow]


class ActivityHeatmapCell(BaseModel):
    weekday: int
    hour: int
    count: int


class CategoryEffectivenessItem(BaseModel):
    category_name: str
    user_count: int
    avg_adherence: float
    avg_skin_score_delta: float
