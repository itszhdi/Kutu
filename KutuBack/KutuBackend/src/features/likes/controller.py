from fastapi import APIRouter, Depends
from src.database.depends import DBSession
from src.entities import User
from src.features.auth.service import get_current_user
from src.features.likes.model import UserLikesProductsResponse, LikeStatusResponse
from src.features.likes.service import get_all_user_liked_products, toggle_like
from src.core.i18n import CurrentLang

likesRouter = APIRouter(prefix="/like", tags=["User's likes"])


@likesRouter.get("/likes/{user_id}", response_model=UserLikesProductsResponse)
async def get_user_likes(
    db: DBSession,
    lang: CurrentLang,
    current_user: User = Depends(get_current_user),
):
    return await get_all_user_liked_products(db, current_user.user_id, lang)


@likesRouter.post(
    "/likes/toggle/{user_id}/{cosmetic_id}", response_model=LikeStatusResponse
)
async def toggle_user_like(
    db: DBSession,
    cosmetic_id: int,
    current_user: User = Depends(get_current_user),
):
    return await toggle_like(db, current_user.user_id, cosmetic_id)
