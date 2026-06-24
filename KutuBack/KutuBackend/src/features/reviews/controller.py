from typing import List
from fastapi import APIRouter, Form, UploadFile, File, status, Depends
from src.core.i18n import CurrentLang
from src.database.depends import DBSession
from src.entities import User
from src.features.auth.service import get_current_user
from src.features.reviews.model import ReviewModel
import src.features.reviews.service as service

reviewRouter = APIRouter(prefix="/reviews", tags=["Reviews feature"])


@reviewRouter.get(
    "/all-product-reviews/{cosmetic_id}", response_model=List[ReviewModel]
)
async def get_product_reviews(
    cosmetic_id: int,
    db: DBSession,
    lang: CurrentLang,
):
    """
    Все отзывы продукта
    """
    return await service.get_all_reviews_for_product_service(db, cosmetic_id, lang)


@reviewRouter.post(
    "/add-review", response_model=ReviewModel, status_code=status.HTTP_201_CREATED
)
async def add_review(
    db: DBSession,
    cosmetic_id: int = Form(...),
    mark: int = Form(...),
    review: str = Form(...),
    photos: List[UploadFile] = File(default=[]),
    current_user: User = Depends(get_current_user),
):
    return await service.create_new_review_service(
        db=db,
        cosmetic_id=cosmetic_id,
        user=current_user,
        mark=mark,
        review_text=review,
        photos=photos,
    )


@reviewRouter.get("/my-reviews", response_model=List[ReviewModel])
async def get_my_reviews(
    db: DBSession,
    lang: CurrentLang,
    current_user: User = Depends(get_current_user),
):
    """
    Получить отзывы текущего авторизованного пользователя
    """
    return await service.get_my_reviews_service(db, current_user.user_id, lang)


@reviewRouter.put("/update-review/{review_id}", response_model=ReviewModel)
async def update_review(
    db: DBSession,
    review_id: int,
    mark: int = Form(...),
    review: str = Form(...),
    photos: List[UploadFile] = File(default=[]),
    current_user: User = Depends(get_current_user),
):
    """
    Изменить отзыв пользователя.
    """
    return await service.update_review_service(
        db=db,
        review_id=review_id,
        username=current_user.username,
        mark=mark,
        review_text=review,
        photos=photos,
    )


@reviewRouter.delete("/delete-review/{review_id}", status_code=status.HTTP_200_OK)
async def delete_review(
    db: DBSession,
    review_id: int,
    current_user: User = Depends(get_current_user),
):
    """
    Удалить отзыв пользователя.
    """
    return await service.delete_review_service(db, review_id, current_user.username)
