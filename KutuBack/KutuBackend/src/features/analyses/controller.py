from typing import List
from fastapi import APIRouter, Depends

from src.core.i18n import CurrentLang
from src.entities import User
import src.features.analyses.model as dto
from src.database.depends import DBSession
from src.features.analyses.repository import get_user_analyse
import src.features.analyses.service as service
from src.features.auth.service import get_current_user


analyseRouter = APIRouter(prefix="/analyse", tags=["Analyse feature"])


@analyseRouter.get("/skin-types", response_model=List[dto.SkinTypeRead])
async def get_skin_types(
    db: DBSession,
    lang: CurrentLang,
):
    return await service.get_all_skin_types_service(db, lang)


@analyseRouter.post("/save-skin-type")
async def save_skin_type(
    user_data: dto.SkinTypeRequest,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    return await service.create_analyse_with_skin_type(
        db, current_user.user_id, user_data
    )


@analyseRouter.put("/save-skin-details")
async def save_skin_details(
    user_data: dto.SkinDetailsRequest,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    analyse = await get_user_analyse(db, current_user.user_id)
    return await service.update_skin_details(db, analyse.analyse_id, user_data)


@analyseRouter.get("/history", response_model=dto.UserHistoryResponse)
async def get_analyse_history(
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    return await service.get_user_history_service(db, current_user.user_id)


@analyseRouter.post("/skin-rating")
async def submit_skin_rating(
    request: dto.SkinRatingRequest,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    """
    Принимает еженедельную оценку состояния кожи от пользователя (1-10).
    Рассчитывает финальный балл и добавляет 1 запись в таблицу Progress.
    """
    return await service.save_weekly_skin_rating(
        db, current_user.user_id, request.rating
    )
