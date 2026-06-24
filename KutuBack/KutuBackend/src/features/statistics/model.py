from pydantic import BaseModel
from typing import List, Optional
from datetime import date


class DailyCompletionStat(BaseModel):
    date: date
    completed_count: int
    total_count: int
    completion_rate: float


class MonthlyActivityStat(BaseModel):
    month: str
    month_label: Optional[str] = None
    scan_count: int
    avg_completion_rate: float


class CategoryUsageStat(BaseModel):
    category_name: str
    count: int
    percentage: float


class ProgressPoint(BaseModel):
    date: str
    mark: int


class OverviewStats(BaseModel):
    total_scans: int
    current_month_scans: int
    avg_completion_rate: float
    current_streak: int
    best_streak: int
    total_care_items: int


class FullStatisticsResponse(BaseModel):
    overview: OverviewStats
    daily_completion: List[DailyCompletionStat]  # последние 30 дней
    monthly_activity: List[MonthlyActivityStat]  # последние 6 месяцев
    category_distribution: List[CategoryUsageStat]  # распределение по категориям
    progress_trend: List[ProgressPoint]  # прогресс пользователя
