import asyncio
import logging
from datetime import datetime, timedelta
from pathlib import Path

import aiofiles
from fastapi import HTTPException, UploadFile
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession
from src.core.config import settings
from src.features.admin.repository import (
    AdminRepository,
    update_admin_name,
    set_admin_pending_email,
    confirm_admin_email,
    update_admin_password,
)
from src.features.admin import import_jobs
from src.features.admin.shop_mock_data import SHOPS, SHOP_DISPLAY_NAMES, PRODUCT_SKIN_TYPES
from src.entities import User, Cosmetics, Article
from src.entities.skin_type import CosmeticSkinAssociation
from src.entities.shop_sync import ShopSync
from src.entities.admin import Admin
from src.entities.likes import Like
from src.entities.reviews import Review
from src.entities.care import Care
from src.entities.user_cosmetics import UserCosmetic
from src.entities.activity import UserActivity
from src.database.core import AsyncSessionLocal
from src.features.auth.utils.utils_jwt import auth_utils
from src.mailing.utils.mail_utils import generate_verification_code, send_verification_email_to
import src.features.admin.models as dto
from src.core.i18n.language import Language

_DETAIL = {
    Language.RU: {
        "like":         "Добавил в избранное: {name}",
        "review":       "Оставил отзыв ({mark}★) на {name}: {text}",
        "care":         "Добавил в уход (шаг {step}): {name}",
        "own":          "Добавил собственный продукт: {name}",
        "act":          "Действие «{action}»",
        "act_with":     "Действие «{action}» с {name}",
        "own_fallback": "собственный продукт",
    },
    Language.EN: {
        "like":         "Added to favourites: {name}",
        "review":       "Left a review ({mark}★) for {name}: {text}",
        "care":         "Added to care routine (step {step}): {name}",
        "own":          "Added own product: {name}",
        "act":          "Action «{action}»",
        "act_with":     "Action «{action}» with {name}",
        "own_fallback": "own product",
    },
    Language.KK: {
        "like":         "Taŋdaulılarğa qosyldy: {name}",
        "review":       "Pikír qaldyrdy ({mark}★) {name}: {text}",
        "care":         "Küiimge qosyldy ({step}-qadam): {name}",
        "own":          "Óz ónimin qosty: {name}",
        "act":          "Ärekeit «{action}»",
        "act_with":     "Ärekeit «{action}» {name} men",
        "own_fallback": "óz ónim",
    },
}

_shop_photos: dict[str, str] = {
    "shop_1": "/static/shops/zolotoe-yabloko.png",
    "shop_2": "/static/shops/diona.png",
    "shop_3": "/static/shops/letual.png",
}

logger = logging.getLogger(__name__)


async def perform_crud(
    db: AsyncSession, model, action: str, obj_id: int = None, data: dict = None
):
    logger.debug(
        "Admin CRUD action=%s on model=%s, obj_id=%s",
        action,
        model.__name__,
        obj_id,
    )
    repo = AdminRepository(db)
    if action == "get_all":
        result = await repo.get_all(model)
        logger.info(
            "Admin get_all: model=%s, returned %d records", model.__name__, len(result)
        )
        return result
    elif action == "create":
        result = await repo.create(model, data)
        logger.info("Admin create: model=%s, created obj", model.__name__)
        return result
    elif action == "update":
        result = await repo.update(model, obj_id, data)
        logger.info("Admin update: model=%s, obj_id=%s", model.__name__, obj_id)
        return result
    elif action == "delete":
        await repo.delete(model, obj_id)
        logger.info("Admin delete: model=%s, obj_id=%s", model.__name__, obj_id)
        return dto.SuccessResponse(success=True, message="Deleted successfully")


async def bulk_import_cosmetics(
    db: AsyncSession, items: list[dict]
) -> dto.BulkImportResponse:
    logger.debug("Bulk import cosmetics: %d items", len(items))
    repo = AdminRepository(db)
    created = await repo.bulk_create(Cosmetics, items)
    logger.info("Bulk import complete: %d cosmetics created", len(created))
    return dto.BulkImportResponse(
        success=True,
        message=f"Successfully imported {len(created)} cosmetics",
        imported_count=len(created),
    )


async def toggle_user_block(db: AsyncSession, user_id: int):
    logger.debug("Toggling block status for user_id=%s", user_id)
    repo = AdminRepository(db)
    user = await repo.get_by_id(User, user_id)
    if not user:
        logger.info("Toggle block failed: user_id=%s not found", user_id)
        raise HTTPException(status_code=404, detail="User not found")

    new_status = not user.active
    await repo.update(User, user_id, {"active": new_status})
    status_str = "activated" if new_status else "blocked"
    logger.info("User %s: user_id=%s, new active=%s", status_str, user_id, new_status)
    return dto.SuccessResponse(success=True, message=f"User {status_str} successfully")


def _pick_cosm_name(ru, en, kk, lang, fallback=None):
    if lang == Language.EN:
        return en or ru or str(fallback or '')
    if lang == Language.KK:
        return kk or ru or str(fallback or '')
    return ru or str(fallback or '')


async def get_user_activity(db: AsyncSession, user_id: int, lang: Language = Language.RU) -> dto.UserActivityResponse:
    repo = AdminRepository(db)
    user = await repo.get_by_id(User, user_id)
    if not user:
        raise HTTPException(status_code=404, detail="User not found")

    likes_res = await db.execute(
        select(Like, Cosmetics.product_name, Cosmetics.product_name_en, Cosmetics.product_name_kk)
        .outerjoin(Cosmetics, Like.cosmetic_id == Cosmetics.cosmetic_id)
        .where(Like.user_id == user_id)
    )
    likes_rows = likes_res.all()

    reviews_res = await db.execute(
        select(Review, Cosmetics.product_name, Cosmetics.product_name_en, Cosmetics.product_name_kk)
        .outerjoin(Cosmetics, Review.cosmetic_id == Cosmetics.cosmetic_id)
        .where(Review.user_id == user_id)
    )
    reviews_rows = reviews_res.all()

    care_res = await db.execute(
        select(Care, Cosmetics.product_name, Cosmetics.product_name_en, Cosmetics.product_name_kk)
        .outerjoin(Cosmetics, Care.cosmetic_id == Cosmetics.cosmetic_id)
        .where(Care.user_id == user_id)
    )
    care_rows = care_res.all()

    own_res = await db.execute(
        select(UserCosmetic).where(UserCosmetic.user_id == user_id)
    )
    own_rows = own_res.scalars().all()

    act_res = await db.execute(
        select(UserActivity, Cosmetics.product_name, Cosmetics.product_name_en, Cosmetics.product_name_kk)
        .outerjoin(Cosmetics, UserActivity.cosmetic_id == Cosmetics.cosmetic_id)
        .where(UserActivity.user_id == user_id)
    )
    act_rows = act_res.all()

    feed: list[dto.ActivityFeedItem] = []

    for like, cosm_ru, cosm_en, cosm_kk in likes_rows:
        cosm_name = _pick_cosm_name(cosm_ru, cosm_en, cosm_kk, lang, like.cosmetic_id)
        feed.append(
            dto.ActivityFeedItem(
                kind="like",
                timestamp=None,
                cosmetic_id=like.cosmetic_id,
                cosmetic_name=cosm_name,
                detail=_DETAIL[lang]["like"].format(name=cosm_name),
            )
        )

    for review, cosm_ru, cosm_en, cosm_kk in reviews_rows:
        cosm_name = _pick_cosm_name(cosm_ru, cosm_en, cosm_kk, lang, review.cosmetic_id)
        feed.append(
            dto.ActivityFeedItem(
                kind="review",
                timestamp=review.review_date,
                cosmetic_id=review.cosmetic_id,
                cosmetic_name=cosm_name,
                detail=_DETAIL[lang]["review"].format(mark=review.mark, name=cosm_name, text=(review.review or '')[:80]),
            )
        )

    for care, cosm_ru, cosm_en, cosm_kk in care_rows:
        cosm_name = _pick_cosm_name(cosm_ru, cosm_en, cosm_kk, lang, care.cosmetic_id) or _DETAIL[lang]["own_fallback"]
        feed.append(
            dto.ActivityFeedItem(
                kind="care",
                timestamp=(
                    care.start_usage if isinstance(care.start_usage, datetime) else None
                ),
                cosmetic_id=care.cosmetic_id,
                cosmetic_name=cosm_name,
                detail=_DETAIL[lang]["care"].format(step=care.step, name=cosm_name),
            )
        )

    for own in own_rows:
        feed.append(
            dto.ActivityFeedItem(
                kind="own_product",
                timestamp=(
                    own.created_at if isinstance(own.created_at, datetime) else None
                ),
                cosmetic_id=None,
                cosmetic_name=own.product_name,
                detail=_DETAIL[lang]["own"].format(name=own.product_name),
            )
        )

    for act, cosm_ru, cosm_en, cosm_kk in act_rows:
        cosm_name = _pick_cosm_name(cosm_ru, cosm_en, cosm_kk, lang)
        feed.append(
            dto.ActivityFeedItem(
                kind="activity",
                timestamp=(
                    act.created_at if isinstance(act.created_at, datetime) else None
                ),
                cosmetic_id=act.cosmetic_id,
                cosmetic_name=cosm_name or None,
                detail=(_DETAIL[lang]["act_with"].format(action=act.action_type, name=cosm_name)
                        if cosm_name else _DETAIL[lang]["act"].format(action=act.action_type)),
            )
        )

    feed.sort(key=lambda x: x.timestamp or datetime.min, reverse=True)

    user_detail = dto.UserDetailResponse(
        user_id=user.user_id,
        username=user.username,
        email=user.email,
        active=user.active,
        verified=user.verified,
        sex=user.sex,
        birth_date=user.birth_date,
        likes_count=len(likes_rows),
        reviews_count=len(reviews_rows),
        care_count=len(care_rows),
        own_products_count=len(own_rows),
        activities_count=len(act_rows),
    )

    return dto.UserActivityResponse(user=user_detail, feed=feed)


async def update_cosmetic(
    db: AsyncSession, cosmetic_id: int, data: dto.CosmeticUpdate
) -> dto.CosmeticResponse:
    repo = AdminRepository(db)
    obj = await repo.get_by_id(Cosmetics, cosmetic_id)
    if not obj:
        raise HTTPException(status_code=404, detail="Cosmetic not found")
    updated = await repo.update(
        Cosmetics, cosmetic_id, data.model_dump(exclude_unset=True)
    )
    return updated


async def update_article(
    db: AsyncSession, article_id: int, data: dto.ArticleUpdate
) -> dto.ArticleResponse:
    repo = AdminRepository(db)
    obj = await repo.get_by_id(Article, article_id)
    if not obj:
        raise HTTPException(status_code=404, detail="Article not found")
    updated = await repo.update(
        Article, article_id, data.model_dump(exclude_unset=True)
    )
    return updated


async def get_all_shops(db: AsyncSession, lang: Language = Language.RU) -> list[dto.ShopInfo]:
    result = await db.execute(select(ShopSync.shop_key))
    synced_keys = {row[0] for row in result.fetchall()}
    return [
        dto.ShopInfo(
            shop_key=key,
            display_name=SHOP_DISPLAY_NAMES.get(key, {}).get(lang.value, key),
            product_count=len(SHOPS.get(key, [])),
            photo=_shop_photos.get(key),
            is_synchronized=key in synced_keys,
        )
        for key in SHOPS
    ]


_CONTENT_TYPE_EXT: dict[str, str] = {
    "image/jpeg": "jpg",
    "image/png": "png",
    "image/webp": "webp",
    "image/gif": "gif",
}


async def upload_shop_photo_service(shop_key: str, file: UploadFile) -> dict:
    if shop_key not in SHOPS:
        raise HTTPException(status_code=404, detail=f"Shop '{shop_key}' not found")
    if not file.content_type or not file.content_type.startswith("image/"):
        raise HTTPException(status_code=400, detail="File must be an image")

    ext = _CONTENT_TYPE_EXT.get(file.content_type, "jpg")
    shops_dir = settings.static_dir / "shops"
    shops_dir.mkdir(exist_ok=True)
    dest = shops_dir / f"{shop_key}.{ext}"

    contents = await file.read()
    async with aiofiles.open(dest, "wb") as f:
        await f.write(contents)

    photo_path = f"/static/shops/{shop_key}.{ext}"
    _shop_photos[shop_key] = photo_path
    return {"photo": photo_path}


async def start_shop_import(shop_key: str, background_tasks, db: AsyncSession) -> dto.ImportJobStart:
    if shop_key not in SHOPS:
        raise HTTPException(status_code=404, detail=f"Shop '{shop_key}' not found")
    existing = await db.execute(select(ShopSync).where(ShopSync.shop_key == shop_key))
    if existing.scalar_one_or_none():
        raise HTTPException(status_code=409, detail="Shop already synchronized")
    products = SHOPS[shop_key]
    job_id = import_jobs.create_job(shop_key, len(products))
    background_tasks.add_task(_run_shop_import, job_id, shop_key, list(products))
    return dto.ImportJobStart(job_id=job_id, total=len(products))


async def _run_shop_import(job_id: str, shop_key: str, products: list[dict]):
    logger.info(
        "Shop import started: job_id=%s, shop=%s, total=%d",
        job_id,
        shop_key,
        len(products),
    )
    try:
        async with AsyncSessionLocal() as db:
            for i, product_data in enumerate(products):
                obj = Cosmetics(**product_data)
                db.add(obj)
                await db.commit()
                await db.refresh(obj)

                skin_ids = PRODUCT_SKIN_TYPES.get(obj.product_name, [])
                if skin_ids:
                    db.add_all(
                        CosmeticSkinAssociation(cosmetic_id=obj.cosmetic_id, skin_id=sid)
                        for sid in skin_ids
                    )
                    await db.commit()

                import_jobs.update_job(
                    job_id,
                    imported=i + 1,
                    product={
                        "cosmetic_id": obj.cosmetic_id,
                        "name": obj.product_name,
                        "photo": obj.photo,
                    },
                )
                await asyncio.sleep(0.05)
            db.add(ShopSync(shop_key=shop_key, synced_at=datetime.utcnow()))
            await db.commit()
        import_jobs.update_job(job_id, imported=len(products), status="done")
        logger.info("Shop import done: job_id=%s", job_id)
    except Exception as e:
        logger.error("Shop import error: job_id=%s, error=%s", job_id, e)
        import_jobs.update_job(job_id, imported=0, status="error", error=str(e))


def get_import_status(job_id: str) -> dto.ImportJobStatus:
    job = import_jobs.get_job(job_id)
    if not job:
        raise HTTPException(status_code=404, detail="Job not found")
    total = job["total"] or 1
    pct = int((job["imported"] / total) * 100)
    return dto.ImportJobStatus(
        job_id=job_id,
        status=job["status"],
        imported=job["imported"],
        total=job["total"],
        percentage=pct,
        error=job["error"],
        items=[dto.ImportedItem(**item) for item in job.get("items", [])],
    )


# --- ADMIN PROFILE ---

async def update_admin_name_service(
    admin: Admin, data: dto.UpdateAdminName, db: AsyncSession
) -> dto.AdminMeResponse:
    from src.features.admin.repository import get_admin_by_email
    existing = await db.execute(
        select(Admin).where(Admin.name == data.name, Admin.admin_id != admin.admin_id)
    )
    if existing.scalar_one_or_none():
        raise HTTPException(status_code=409, detail="Name already taken")
    updated = await update_admin_name(db, admin.admin_id, data.name)
    return updated


async def update_admin_email_service(
    admin: Admin, data: dto.UpdateAdminEmail, db: AsyncSession
) -> dto.AdminMeResponse:
    from src.features.admin.repository import get_admin_by_email
    existing = await get_admin_by_email(db, data.new_email)
    if existing and existing.admin_id != admin.admin_id:
        raise HTTPException(status_code=409, detail="Email already in use")
    code = generate_verification_code()
    hashed = auth_utils.hash_password(code).decode("utf-8")
    expiry = datetime.utcnow() + timedelta(minutes=15)
    updated = await set_admin_pending_email(db, admin.admin_id, data.new_email, hashed, expiry)
    await send_verification_email_to(data.new_email, code)
    return updated


async def verify_admin_email_service(
    admin: Admin, data: dto.VerifyAdminEmail, db: AsyncSession
) -> dto.AdminMeResponse:
    if not admin.otp or not admin.pending_email:
        raise HTTPException(status_code=400, detail="No pending email change")
    if admin.otp_expiry < datetime.utcnow():
        raise HTTPException(status_code=400, detail="Code has expired")
    if not auth_utils.validate_password(data.verification_code, admin.otp):
        raise HTTPException(status_code=400, detail="Invalid verification code")
    updated = await confirm_admin_email(db, admin.admin_id)
    return updated


async def change_admin_password_service(
    admin: Admin, data: dto.ChangeAdminPassword, db: AsyncSession
) -> dict:
    if not auth_utils.validate_password(data.old_password, admin.password):
        raise HTTPException(status_code=400, detail="Old password is incorrect")
    if data.new_password != data.confirm_password:
        raise HTTPException(status_code=400, detail="New passwords do not match")
    if auth_utils.validate_password(data.new_password, admin.password):
        raise HTTPException(status_code=400, detail="New password must differ from the old one")
    hashed = auth_utils.hash_password(data.new_password).decode("utf-8")
    await update_admin_password(db, admin.admin_id, hashed)
    return {"success": True, "message": "Password changed successfully"}


# --- COSMETIC PHOTO UPLOAD ---

_CONTENT_TYPE_EXT_PHOTO: dict[str, str] = {
    "image/jpeg": "jpg",
    "image/png": "png",
    "image/webp": "webp",
    "image/gif": "gif",
}


async def update_cosmetic_photo_service(
    db: AsyncSession, cosmetic_id: int, file: UploadFile
) -> dto.CosmeticResponse:
    if not file.content_type or not file.content_type.startswith("image/"):
        raise HTTPException(status_code=400, detail="File must be an image")

    repo = AdminRepository(db)
    cosmetic = await repo.get_by_id(Cosmetics, cosmetic_id)
    if not cosmetic:
        raise HTTPException(status_code=404, detail="Cosmetic not found")

    ext = _CONTENT_TYPE_EXT_PHOTO.get(file.content_type, "jpg")
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"cosmetic_{cosmetic_id}_{timestamp}.{ext}"
    dest = settings.cosmetics_dir / filename
    settings.cosmetics_dir.mkdir(parents=True, exist_ok=True)

    contents = await file.read()
    async with aiofiles.open(dest, "wb") as f:
        await f.write(contents)

    if cosmetic.photo and cosmetic.photo.startswith("/static/"):
        rel = cosmetic.photo[len("/static/"):]
        old_path = settings.static_dir / rel
        try:
            if old_path.exists():
                old_path.unlink()
        except Exception as e:
            logger.warning("Could not delete old cosmetic photo %s: %s", old_path, e)

    new_db_path = f"/static/{settings.cosmetics_folder}/{filename}"
    updated = await repo.update(Cosmetics, cosmetic_id, {"photo": new_db_path})
    return updated
