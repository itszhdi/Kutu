from fastapi import APIRouter, HTTPException, Query, Depends
from src.database.depends import DBSession
from src.features.advices.model import DailyTipsResponse
from src.features.advices.service import get_daily_tips
from src.entities import User
from src.features.auth.service import get_current_user
from src.core.i18n import CurrentLang

adviceRouter = APIRouter(prefix="/advice", tags=["Advices"])

_ASTANA_LAT = 51.1801
_ASTANA_LON = 71.4460


@adviceRouter.get("/daily-tips", response_model=DailyTipsResponse)
async def get_daily_skincare_tips(
    db: DBSession,
    lang: CurrentLang,
    current_user: User = Depends(get_current_user),
    lat: float = Query(default=_ASTANA_LAT, ge=-90, le=90, description="Latitude"),
    lon: float = Query(default=_ASTANA_LON, ge=-180, le=180, description="Longitude"),
) -> DailyTipsResponse:
    try:
        return await get_daily_tips(lat, lon, current_user.user_id, db, lang)
    except ValueError as e:
        raise HTTPException(status_code=503, detail=str(e))
