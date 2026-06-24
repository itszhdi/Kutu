import logging
import random
import httpx
from typing import Optional, Dict

logger = logging.getLogger(__name__)
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession
from src.ML.ml_engine import get_weather_based_recommendations
from src.features.advices.model import (
    WeatherRule,
    OpenMeteoResponse,
    AnalyzedWeather,
    DailyTipsResponse,
)
from src.features.analyses.repository import get_user_skin_types
from src.features.cosmetics.model import ProductModel
from src.features.cosmetics.service import _localize_cosmetics
from src.features.cosmetics.repository import (
    get_products_by_ids_repo,
    get_top_popular_products_repo,
)
from src.entities import UserActivity
from src.core.i18n import Language, get_translator

WEATHER_RULES: dict[str, WeatherRule] = {
    "freezing": WeatherRule(
        condition="freezing",
        tips=[
            "На улице сильный мороз! Нанесите питательный крем за 30 минут до выхода...",
        ],
        search_query="питательный защитный плотный крем бальзам мороз зима восстановление липидный барьер церамиды",
    ),
    "cold": WeatherRule(
        condition="cold",
        tips=[
            "Холодный ветер иссушает кожу. Добавьте в утренний уход увлажняющую сыворотку.",
        ],
        search_query="интенсивное увлажнение сыворотка гиалуроновая кислота защита от ветра увлажняющий крем",
    ),
    "hot": WeatherRule(
        condition="hot",
        tips=[
            "В жару выбирайте лёгкие гелевые текстуры...",
        ],
        search_query="легкий гель флюид матирующий себорегулирующий освежающий мист лето жара",
    ),
    "high_uvi": WeatherRule(
        condition="high_uvi",
        tips=[
            "УФ-индекс высокий — защита от солнца обязательна!",
        ],
        search_query="солнцезащитный крем SPF 50 защита от солнца UV фильтры санскрин",
    ),
    "dry": WeatherRule(
        condition="dry",
        tips=[
            "Влажность воздуха ниже 40% — коже нужно интенсивное увлажнение.",
        ],
        search_query="глубокое увлажнение гиалуроновая кислота влагоудерживающий спрей мист тонер",
    ),
    "default": WeatherRule(
        condition="default",
        tips=[
            "Отличная погода для базового ухода! Придерживайтесь своей привычной рутины.",
        ],
        search_query="базовый уход ежедневный крем очищение тонизирование увлажнение",
    ),
}


async def _fetch_weather(lat: float, lon: float) -> Optional[OpenMeteoResponse]:
    logger.debug("Fetching weather data: lat=%s, lon=%s", lat, lon)
    url = (
        "https://api.open-meteo.com/v1/forecast"
        f"?latitude={lat}&longitude={lon}"
        "&current=temperature_2m,relative_humidity_2m,weather_code,uv_index"
    )
    try:
        async with httpx.AsyncClient(timeout=10.0) as client:
            resp = await client.get(url)
            resp.raise_for_status()
            data = OpenMeteoResponse.model_validate(resp.json())
            logger.debug(
                "Weather fetched: lat=%s, lon=%s, temp=%.1f, uvi=%.1f",
                lat, lon,
                data.current.temperature_2m,
                data.current.uv_index,
            )
            return data
    except (httpx.HTTPError, ValueError) as e:
        logger.error("Failed to fetch weather data: lat=%s, lon=%s: %s", lat, lon, str(e))
        return None


def _analyze_weather(data: OpenMeteoResponse) -> AnalyzedWeather:
    current = data.current
    temp = current.temperature_2m
    humidity = current.relative_humidity_2m
    uvi = current.uv_index
    condition_code = current.weather_code

    if uvi >= 8:
        rule_key = "high_uvi"
    elif temp < -5:
        rule_key = "freezing"
    elif temp < 10:
        rule_key = "cold"
    elif temp > 25:
        rule_key = "hot"
    elif humidity < 40:
        rule_key = "dry"
    else:
        rule_key = "default"

    logger.debug(
        "Weather analyzed: temp=%.1f, humidity=%d, uvi=%.1f, rule=%s",
        temp, humidity, uvi, rule_key,
    )
    return AnalyzedWeather(
        temp_celsius=round(temp, 1),
        humidity=humidity,
        uvi=uvi,
        condition_code=condition_code,
        matched_rule=rule_key,
    )


async def get_user_history_weights(db: AsyncSession, user_id: int) -> Dict[int, float]:
    """
    Получает историю активности пользователя и преобразует ее в веса для ML-модели.
    """
    logger.debug("Fetching user activity weights for user_id=%s", user_id)
    try:
        stmt = select(UserActivity.cosmetic_id, UserActivity.action_type).where(
            UserActivity.user_id == user_id
        )
        result = await db.execute(stmt)
        records = result.all()

        weights = {}
        action_weights = {
            "VIEW": 1.0,
            "LIKE": 3.0,
            "FAVORITE": 3.0,
            "CARE": 5.0,
            "ADD_TO_CARE": 5.0,
        }

        for cosmetic_id, action_type in records:
            w = action_weights.get(action_type.upper(), 1.0)
            if cosmetic_id in weights:
                weights[cosmetic_id] += w
            else:
                weights[cosmetic_id] = w

        logger.debug(
            "User history weights built for user_id=%s: %d activity records, %d unique cosmetics",
            user_id, len(records), len(weights),
        )
        return weights
    except Exception as e:
        logger.error("Error fetching user activity history for user_id=%s: %s", user_id, str(e))
        return {}


async def _fallback_recommendations(db: AsyncSession, lang: Language = Language.RU) -> list[ProductModel]:
    logger.debug("Fetching fallback popular product recommendations")
    try:
        popular_products_rows = await get_top_popular_products_repo(db, limit=20)
        orm_products = [row[0] for row in popular_products_rows]

        await _localize_cosmetics(db, orm_products, lang)

        if len(orm_products) > 3:
            orm_products = random.sample(orm_products, 3)
            logger.debug("Fallback: sampled 3 from popular products")
        else:
            logger.debug("Fallback: returning %d popular products", len(orm_products))

        return [ProductModel.model_validate(p) for p in orm_products]
    except Exception as e:
        logger.error("Error fetching fallback recommendations: %s", str(e))
        return []


async def get_daily_tips(
    lat: float, lon: float, user_id: int, db: AsyncSession, lang: Language = Language.RU
) -> DailyTipsResponse:
    logger.debug("Fetching daily tips for user_id=%s: lat=%s, lon=%s", user_id, lat, lon)
    weather_data = await _fetch_weather(lat, lon)
    if weather_data is None:
        logger.error("Cannot build daily tips: weather data unavailable for lat=%s, lon=%s", lat, lon)
        raise ValueError("Не удалось получить данные о погоде.")

    analyzed = _analyze_weather(weather_data)
    rule = WEATHER_RULES.get(analyzed.matched_rule, WEATHER_RULES["default"])

    logger.debug(
        "Daily tips rule selected for user_id=%s: condition=%s, temp=%.1f, humidity=%d",
        user_id, analyzed.matched_rule, analyzed.temp_celsius, analyzed.humidity,
    )

    if lang != Language.RU:
        translator = get_translator()
        tips = [await translator.translate(tip, lang) for tip in rule.tips]
    else:
        tips = rule.tips

    user_skin_types = await get_user_skin_types(db, user_id)
    user_history = await get_user_history_weights(db, user_id)

    recommended_ids = get_weather_based_recommendations(
        weather_query=rule.search_query,
        user_history_weights=user_history,
        user_skin_type_ids=user_skin_types,
        top_n=3,
    )
    logger.debug(
        "Weather-based ML recommendation returned %d IDs for user_id=%s",
        len(recommended_ids) if recommended_ids else 0, user_id,
    )

    recommended_products = []
    if recommended_ids:
        db_products = await get_products_by_ids_repo(db, recommended_ids)
        await _localize_cosmetics(db, db_products, lang)
        products_dict = {p.cosmetic_id: p for p in db_products}
        recommended_products = [
            ProductModel.model_validate(products_dict[c_id])
            for c_id in recommended_ids
            if c_id in products_dict
        ]

    if not recommended_products:
        logger.info(
            "No ML-based weather recommendations for user_id=%s, using fallback", user_id
        )
        recommended_products = await _fallback_recommendations(db, lang)

    logger.info(
        "Daily tips built for user_id=%s: condition=%s, temp=%.1f, products=%d",
        user_id, analyzed.matched_rule, analyzed.temp_celsius, len(recommended_products),
    )
    return DailyTipsResponse(
        temp_celsius=analyzed.temp_celsius,
        humidity=analyzed.humidity,
        condition=analyzed.matched_rule,
        tips=tips,
        recommended_products=recommended_products,
    )
