import logging
from sqlalchemy.ext.asyncio import AsyncSession
from src.features.likes.model import LikeStatusResponse, UserLikesProductsResponse
from src.core.i18n import Language
from src.features.cosmetics.service import _localize_cosmetics

logger = logging.getLogger(__name__)
from src.features.likes.repository import (
    check_like_exists,
    delete_user_like,
    add_user_like,
    get_user_liked_products,
)


async def toggle_like(
    db: AsyncSession, user_id: int, cosmetic_id: int
) -> LikeStatusResponse:
    """
    Управление избранным пользователя
    """
    logger.debug("Toggle like: user_id=%s, cosmetic_id=%s", user_id, cosmetic_id)
    is_exists = await check_like_exists(db, user_id, cosmetic_id)

    if is_exists:
        await delete_user_like(db, user_id, cosmetic_id)
        logger.info("Like removed: user_id=%s, cosmetic_id=%s", user_id, cosmetic_id)
        return LikeStatusResponse(is_liked=False, message="Like removed")
    else:
        await add_user_like(db, user_id, cosmetic_id)
        logger.info("Like added: user_id=%s, cosmetic_id=%s", user_id, cosmetic_id)
        return LikeStatusResponse(is_liked=True, message="Like added")


async def get_all_user_liked_products(
    db: AsyncSession, user_id: int, lang: Language = Language.RU
) -> UserLikesProductsResponse:
    """
    Получение всего избранного пользователя
    """
    logger.debug("Fetching all liked products for user_id=%s", user_id)
    products = await get_user_liked_products(db, user_id)
    await _localize_cosmetics(db, products, lang)
    logger.info("Fetched %d liked products for user_id=%s", len(products), user_id)
    return UserLikesProductsResponse(products=products)
