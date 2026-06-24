import logging
import os
import uuid
import aiofiles
from datetime import datetime

logger = logging.getLogger(__name__)
from typing import List
from fastapi import HTTPException, UploadFile
from sqlalchemy.ext.asyncio import AsyncSession

from src.core.i18n import Language, localize_obj
from src.entities import User
from src.features.reviews.model import ReviewModel
import src.features.reviews.repository as repo
from src.core.config import settings


_REVIEW_FIELDS = ("review",)


async def _localize_reviews(
    db: AsyncSession, reviews, lang: Language
) -> None:
    if lang == Language.RU:
        return
    for review in reviews:
        await localize_obj(db, review, _REVIEW_FIELDS, lang)


async def get_all_reviews_for_product_service(
    db: AsyncSession, cosmetic_id: int, lang: Language = Language.RU
) -> List[ReviewModel]:
    logger.debug(
        "Fetching all reviews for cosmetic_id=%s (lang=%s)", cosmetic_id, lang.value
    )
    try:
        reviews = await repo.get_reviews_on_product(db, cosmetic_id)
        await _localize_reviews(db, reviews, lang)
        result = [ReviewModel.model_validate(review) for review in reviews]
        logger.info("Fetched %d reviews for cosmetic_id=%s", len(result), cosmetic_id)
        return result
    except Exception as e:
        logger.error("Error fetching reviews for cosmetic_id=%s: %s", cosmetic_id, str(e))
        raise HTTPException(status_code=500, detail=f"Error fetching reviews: {str(e)}")


async def save_review_photos(files: List[UploadFile]) -> dict:
    """Сохраняет фото на диск и возвращает структуру для JSONB."""
    if not files:
        return {}

    logger.debug("Saving %d review photo(s)", len(files))
    saved_paths = []
    os.makedirs(settings.review_dir, exist_ok=True)

    for file in files:
        file_ext = file.filename.split(".")[-1]
        filename = f"{uuid.uuid4()}.{file_ext}"
        file_path = settings.review_dir / filename

        relative_path = f"{settings.reviews}/{filename}"

        async with aiofiles.open(file_path, "wb") as out_file:
            content = await file.read()
            await out_file.write(content)

        saved_paths.append(relative_path)
        logger.debug("Saved review photo: %s", relative_path)

    logger.info("Saved %d review photos", len(saved_paths))
    return {"paths": saved_paths}


async def create_new_review_service(
    db: AsyncSession,
    cosmetic_id: int,
    user: User,
    mark: int,
    review_text: str,
    photos: List[UploadFile],
) -> ReviewModel:
    logger.debug(
        "Creating review for cosmetic_id=%s by user_id=%s, mark=%d",
        cosmetic_id, user.user_id, mark,
    )
    try:
        photos_data = await save_review_photos(photos)

        review_data = {
            "cosmetic_id": cosmetic_id,
            "user_id": user.user_id,
            "username": user.username,
            "mark": mark,
            "review": review_text,
            "review_date": datetime.now(),
            "photos": photos_data,
        }
        new_review = await repo.add_user_review(db, review_data)

        logger.info(
            "Review created: review_id=%s, cosmetic_id=%s, user_id=%s, mark=%d",
            new_review.review_id, cosmetic_id, user.user_id, mark,
        )
        return ReviewModel.model_validate(new_review)

    except Exception as e:
        logger.error(
            "Error creating review for cosmetic_id=%s, user_id=%s: %s",
            cosmetic_id, user.user_id, str(e),
        )
        raise HTTPException(status_code=500, detail=f"Error adding review: {str(e)}")


async def get_my_reviews_service(
    db: AsyncSession, user_id: int, lang: Language = Language.RU
) -> List[ReviewModel]:
    logger.debug("Fetching all reviews by user_id=%s (lang=%s)", user_id, lang.value)
    try:
        reviews = await repo.get_reviews_by_user_id(db, user_id)
        await _localize_reviews(db, reviews, lang)
        result = [ReviewModel.model_validate(review) for review in reviews]
        logger.info("Fetched %d reviews for user_id=%s", len(result), user_id)
        return result
    except Exception as e:
        logger.error("Error fetching reviews for user_id=%s: %s", user_id, str(e))
        raise HTTPException(
            status_code=500, detail=f"Error fetching my reviews: {str(e)}"
        )


async def update_review_service(
    db: AsyncSession,
    review_id: int,
    username: str,
    mark: int,
    review_text: str,
    photos: List[UploadFile],
) -> ReviewModel:
    logger.debug("Updating review review_id=%s by username=%s", review_id, username)
    review_obj = await repo.get_review_by_id(db, review_id)
    if not review_obj:
        logger.info("Review update failed: review_id=%s not found", review_id)
        raise HTTPException(status_code=404, detail="Review not found")

    if review_obj.username != username:
        logger.info(
            "Review update rejected: review_id=%s belongs to %s, requested by %s",
            review_id, review_obj.username, username,
        )
        raise HTTPException(
            status_code=403, detail="Not authorized to edit this review"
        )

    try:
        if photos:
            photos_data = await save_review_photos(photos)
            review_obj.photos = photos_data

        review_obj.mark = mark
        review_obj.review = review_text

        await db.commit()
        updated_review = await repo.get_review_by_id(db, review_id)

        logger.info("Review updated: review_id=%s, new_mark=%d", review_id, mark)
        return ReviewModel.model_validate(updated_review)

    except Exception as e:
        logger.error("Error updating review review_id=%s: %s", review_id, str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Error updating review: {str(e)}")


async def delete_review_service(
    db: AsyncSession, review_id: int, username: str
) -> dict:
    logger.debug("Deleting review review_id=%s by username=%s", review_id, username)

    review_obj = await repo.get_review_by_id(db, review_id)
    if not review_obj:
        logger.info("Review delete failed: review_id=%s not found", review_id)
        raise HTTPException(status_code=404, detail="Review not found")

    if review_obj.username != username:
        logger.info(
            "Review delete rejected: review_id=%s belongs to %s, requested by %s",
            review_id, review_obj.username, username,
        )
        raise HTTPException(
            status_code=403, detail="Not authorized to delete this review"
        )

    if review_obj.photos:
        paths_to_delete = []

        if isinstance(review_obj.photos, dict):
            paths_to_delete = review_obj.photos.get("paths", [])
        elif isinstance(review_obj.photos, list):
            paths_to_delete = review_obj.photos

        for relative_path in paths_to_delete:
            try:
                filename = os.path.basename(relative_path)
                full_path = settings.review_dir / filename

                if os.path.exists(full_path):
                    os.remove(full_path)
                    logger.debug("Deleted review photo: %s", full_path)
            except Exception as e:
                logger.error("Error deleting review photo %s: %s", relative_path, str(e))

    await repo.delete_review_from_db(db, review_obj)

    logger.info("Review deleted: review_id=%s", review_id)
    return {"status": "success", "message": "Review and associated photos deleted"}
