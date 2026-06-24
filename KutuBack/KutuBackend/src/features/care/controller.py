from datetime import date
from fastapi import APIRouter, Depends
from typing import List
from src.database.depends import DBSession
from src.entities import User
from src.features.auth.service import get_current_user
from src.core.i18n import CurrentLang
import src.features.care.model as dto
import src.features.care.service as service

careRouter = APIRouter(prefix="/care", tags=["Care Routine"])


@careRouter.post("/save", response_model=dto.SuccessResponse)
async def save_care_routine(
    request: dto.SaveCareRequest,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    """
    Сохраняет итоговый план ухода пользователя со страницы рекомендаций.
    Старый план ухода будет полностью заменен новым.
    """
    return await service.save_user_care(db, current_user.user_id, request)


@careRouter.get("/my-care", response_model=List[dto.CareItemResponse])
async def get_my_care(
    db: DBSession,
    lang: CurrentLang,
    current_user: User = Depends(get_current_user),
):
    """
    Возвращает список всех средств, добавленных в ежедневный уход пользователя.
    """
    return await service.fetch_user_care(db, current_user.user_id, lang)


@careRouter.delete("/{care_id}", response_model=dto.SuccessResponse)
async def delete_item_from_care(
    care_id: int,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    """
    Удаляет конкретное средство (по его care_id) из ежедневного ухода.
    """
    return await service.remove_care_item(db, current_user.user_id, care_id)


@careRouter.post("/add-item", response_model=dto.SuccessResponse)
async def add_care_item_route(
    request: dto.AddCareItemRequest,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    """
    Добавляет продукт в уход. Если есть конфликты или лимиты, возвращает ошибку.
    """
    return await service.add_care_item(db, current_user.user_id, request)


@careRouter.post("/logs/toggle", response_model=dto.SuccessResponse)
async def toggle_care_log(
    request: dto.ToggleRoutineLogRequest,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    """
    Ставит или снимает галочку с конкретного средства в определенный день.
    Вызывается из Flutter при нажатии на чекбокс.
    """
    return await service.toggle_routine_step(db, current_user.user_id, request)


@careRouter.get("/logs/date", response_model=List[dto.DailyLogResponse])
async def get_logs_by_date(
    target_date: date,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    """
    Получает список выполненных шагов за выбранную дату.
    Нужно вызывать во Flutter при свайпе календаря, чтобы подгрузить галочки.
    """
    return await service.fetch_daily_logs(db, current_user.user_id, target_date)


@careRouter.get("/logs/statistics", response_model=List[dto.DailyStatResponse])
async def get_routine_statistics(
    start_date: date,
    end_date: date,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    """
    Получает статистику выполнения ухода за период (например, за неделю или месяц).
    Идеально для будущего экрана "Моя статистика".
    """
    return await service.fetch_routine_statistics(
        db, current_user.user_id, start_date, end_date
    )


@careRouter.post("/add-user-cosmetic", response_model=dto.SuccessResponse)
async def add_user_cosmetic_to_care_route(
    request: dto.AddUserCosmeticCareRequest,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    """
    Добавляет собственное средство пользователя в план ухода.
    Проверяет те же ограничения, что и при добавлении системного продукта:
    лимит 8 средств, уникальность категории, конфликты составов.
    """
    return await service.add_user_cosmetic_to_care(db, current_user.user_id, request)
