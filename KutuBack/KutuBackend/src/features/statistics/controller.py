from fastapi import APIRouter, Depends
from src.database.depends import DBSession
from src.entities import User
from src.features.auth.service import get_current_user
from src.features.statistics.model import FullStatisticsResponse
from src.core.i18n import CurrentLang
import src.features.statistics.service as service

statisticsRouter = APIRouter(prefix="/statistics", tags=["Users' statistics"])


@statisticsRouter.get("/full", response_model=FullStatisticsResponse)
async def get_full_statistics(
    db: DBSession,
    lang: CurrentLang,
    current_user: User = Depends(get_current_user),
):
    return await service.get_full_statistics_service(db, current_user.user_id, lang)
