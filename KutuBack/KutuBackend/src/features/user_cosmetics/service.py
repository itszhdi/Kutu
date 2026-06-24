import logging
import aiofiles
from datetime import datetime
from pathlib import Path
from typing import Optional, List

from fastapi import HTTPException, UploadFile
from sqlalchemy.ext.asyncio import AsyncSession

import src.features.user_cosmetics.repository as repo
from src.features.user_cosmetics.model import UserCosmeticResponse, SuccessResponse
from src.core.config import settings

logger = logging.getLogger(__name__)

UPLOAD_DIR = settings.upload_dir


async def _save_cosmetic_photo(file: UploadFile, user_id: int, name: str) -> str:
    if not file.content_type or not file.content_type.startswith("image/"):
        raise HTTPException(status_code=400, detail="File must be an image")
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    safe_name = name[:20].replace(" ", "_")
    filename = f"uc_{user_id}_{safe_name}_{timestamp}.png"
    path = UPLOAD_DIR / filename
    UPLOAD_DIR.mkdir(parents=True, exist_ok=True)
    content = await file.read()
    async with aiofiles.open(path, "wb") as f:
        await f.write(content)
    logger.debug("Saved cosmetic photo: %s", path)
    return f"/static/{settings.upload_folder}/{filename}"


async def delete_cosmetic_photo(db_path: Optional[str]) -> None:
    if not db_path:
        return
    try:
        file_path = settings.upload_dir / Path(db_path).name
        if file_path.exists():
            file_path.unlink()
            logger.debug("Deleted cosmetic photo: %s", file_path)
    except Exception as e:
        logger.error("Could not delete cosmetic photo %s: %s", db_path, e)


async def create_user_cosmetic_service(
    db: AsyncSession,
    user_id: int,
    product_name: str,
    composition: Optional[str],
    brand: Optional[str],
    category_id: Optional[int],
    type_id: Optional[int],
    photo: Optional[UploadFile],
) -> UserCosmeticResponse:
    photo_path = None
    if photo and photo.filename:
        photo_path = await _save_cosmetic_photo(photo, user_id, product_name)

    data = dict(
        product_name=product_name,
        composition=composition,
        brand=brand,
        category_id=category_id,
        type_id=type_id,
        photo=photo_path,
    )
    obj = await repo.create_user_cosmetic(db, user_id, data)
    await db.commit()

    # Reload with relationships
    fresh = await repo.get_user_cosmetic_by_id(db, user_id, obj.user_cosmetic_id)
    return UserCosmeticResponse.model_validate(fresh)


async def get_my_cosmetics_service(
    db: AsyncSession, user_id: int
) -> List[UserCosmeticResponse]:
    items = await repo.get_user_cosmetics(db, user_id)
    return [UserCosmeticResponse.model_validate(i) for i in items]


async def update_user_cosmetic_service(
    db: AsyncSession,
    user_id: int,
    user_cosmetic_id: int,
    product_name: Optional[str],
    composition: Optional[str],
    brand: Optional[str],
    category_id: Optional[int],
    type_id: Optional[int],
    photo: Optional[UploadFile],
) -> UserCosmeticResponse:
    obj = await repo.get_user_cosmetic_by_id(db, user_id, user_cosmetic_id)
    if not obj:
        raise HTTPException(status_code=404, detail="Cosmetic not found")

    updates = {}
    if product_name is not None:
        updates["product_name"] = product_name
    if composition is not None:
        updates["composition"] = composition
    if brand is not None:
        updates["brand"] = brand
    if category_id is not None:
        updates["category_id"] = category_id
    if type_id is not None:
        updates["type_id"] = type_id

    if photo and photo.filename:
        old_path = obj.photo
        updates["photo"] = await _save_cosmetic_photo(
            photo, user_id, product_name or obj.product_name
        )
        await delete_cosmetic_photo(old_path)

    await repo.update_user_cosmetic(db, obj, updates)
    await db.commit()

    fresh = await repo.get_user_cosmetic_by_id(db, user_id, user_cosmetic_id)
    return UserCosmeticResponse.model_validate(fresh)


async def delete_user_cosmetic_service(
    db: AsyncSession, user_id: int, user_cosmetic_id: int
) -> SuccessResponse:
    obj = await repo.get_user_cosmetic_by_id(db, user_id, user_cosmetic_id)
    if not obj:
        raise HTTPException(status_code=404, detail="Cosmetic not found")

    photo_path = obj.photo
    await repo.delete_user_cosmetic(db, obj)
    await db.commit()
    await delete_cosmetic_photo(photo_path)

    return SuccessResponse(status="success", message="Cosmetic deleted successfully")
