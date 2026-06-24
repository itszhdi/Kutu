from typing import List, Optional

from fastapi import APIRouter, Depends, File, Form, UploadFile

from src.database.depends import DBSession
from src.entities import User
from src.features.auth.service import get_current_user
import src.features.user_cosmetics.service as service
from src.features.user_cosmetics.model import UserCosmeticResponse, SuccessResponse

userCosmeticsRouter = APIRouter(prefix="/user-cosmetics", tags=["User Cosmetics"])


@userCosmeticsRouter.post("/", response_model=UserCosmeticResponse)
async def create_user_cosmetic(
    db: DBSession,
    current_user: User = Depends(get_current_user),
    product_name: str = Form(...),
    composition: Optional[str] = Form(None),
    brand: Optional[str] = Form(None),
    category_id: Optional[int] = Form(None),
    type_id: Optional[int] = Form(None),
    photo: Optional[UploadFile] = File(None),
):
    """
    Создает новое косметическое средство пользователя.
    Принимает multipart/form-data для поддержки загрузки фото.
    """
    return await service.create_user_cosmetic_service(
        db, current_user.user_id,
        product_name, composition, brand, category_id, type_id, photo,
    )


@userCosmeticsRouter.get("/my", response_model=List[UserCosmeticResponse])
async def get_my_cosmetics(
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    """
    Возвращает список всех косметических средств, добавленных пользователем.
    """
    return await service.get_my_cosmetics_service(db, current_user.user_id)


@userCosmeticsRouter.put("/{user_cosmetic_id}", response_model=UserCosmeticResponse)
async def update_user_cosmetic(
    user_cosmetic_id: int,
    db: DBSession,
    current_user: User = Depends(get_current_user),
    product_name: Optional[str] = Form(None),
    composition: Optional[str] = Form(None),
    brand: Optional[str] = Form(None),
    category_id: Optional[int] = Form(None),
    type_id: Optional[int] = Form(None),
    photo: Optional[UploadFile] = File(None),
):
    """
    Обновляет данные косметического средства пользователя.
    Если передано новое фото — старое удаляется с диска.
    """
    return await service.update_user_cosmetic_service(
        db, current_user.user_id, user_cosmetic_id,
        product_name, composition, brand, category_id, type_id, photo,
    )


@userCosmeticsRouter.delete("/{user_cosmetic_id}", response_model=SuccessResponse)
async def delete_user_cosmetic(
    user_cosmetic_id: int,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    """
    Удаляет косметическое средство пользователя и связанный файл фото.
    """
    return await service.delete_user_cosmetic_service(
        db, current_user.user_id, user_cosmetic_id
    )
