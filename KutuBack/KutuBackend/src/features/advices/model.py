from pydantic import BaseModel, Field
from typing import List

from src.features.cosmetics.model import ProductModel


class OpenMeteoCurrent(BaseModel):
    temperature_2m: float
    relative_humidity_2m: int
    weather_code: int
    uv_index: float


class OpenMeteoResponse(BaseModel):
    latitude: float
    longitude: float
    current: OpenMeteoCurrent


class WeatherRule(BaseModel):
    condition: str
    tips: list[str]
    search_query: str  # Изменили db_keyword на search_query


class AnalyzedWeather(BaseModel):
    """Результат анализа погоды — передаётся в сервисный слой."""

    temp_celsius: float
    humidity: int
    uvi: float
    condition_code: int
    matched_rule: str


class DailyTipsResponse(BaseModel):
    temp_celsius: float = Field(..., description="Температура в °C")
    humidity: int = Field(..., description="Влажность воздуха, %")
    condition: str = Field(..., description="Условие погоды (ключ правила)")
    tips: List[str] = Field(..., description="1–2 совета по уходу за кожей")
    recommended_products: List[ProductModel] = Field(
        default_factory=list,
        description="До 5 подходящих товаров из каталога",
    )
