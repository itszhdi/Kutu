from fastapi import APIRouter, Depends, Query
from typing import List, Optional
from src.database.depends import DBSession
from src.entities import User
from src.features.auth.service import get_current_user
from src.features.recommendations.service import (
    generate_and_save_recommendations,
    get_formatted_user_recommendations,
    get_recommendation_countries,
)
from src.features.recommendations.model import (
    RecommendationResponse,
    CategoryRecommendation,
    RecommendationCountriesResponse,
)
from src.core.i18n import CurrentLang

recRouter = APIRouter(prefix="/recs", tags=["Recommendations feature"])


@recRouter.post("/save-recommendations", response_model=RecommendationResponse)
async def save_users_recs(
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    """
    Генерирует рекомендации на основе последнего сканирования лица и сохраняет в БД.
    """
    return await generate_and_save_recommendations(current_user.user_id, db)


@recRouter.get(
    "/get-recommended-cosmetics", response_model=List[CategoryRecommendation]
)
async def get_recs_of_user(
    db: DBSession,
    lang: CurrentLang,
    brand_country: Optional[str] = Query(None, description="Filter by brand country (case-insensitive)"),
    sort_by: Optional[str] = Query(None, description="Sort: popular | new | rating"),
    current_user: User = Depends(get_current_user),
):
    """
    Returns user's recommended care routine grouped by care steps.
    Supports filtering by brand country and sorting.
    """
    return await get_formatted_user_recommendations(
        current_user.user_id, db,
        brand_country=brand_country,
        sort_by=sort_by,
        lang=lang,
    )


@recRouter.get("/recommendation-countries", response_model=RecommendationCountriesResponse)
async def get_countries_for_filter(
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    """
    Возвращает список уникальных стран брендов из рекомендаций пользователя.
    Используется для построения фильтра на клиенте — только те страны,
    по которым есть хотя бы один продукт.
    """
    countries = await get_recommendation_countries(current_user.user_id, db)
    return RecommendationCountriesResponse(countries=countries)
