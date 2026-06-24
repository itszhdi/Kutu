import json
import logging
import aiofiles
from datetime import date, datetime, timedelta

logger = logging.getLogger(__name__)
from sqlalchemy.ext.asyncio import AsyncSession
from fastapi import HTTPException, UploadFile, status
from sqlalchemy.exc import SQLAlchemyError
from pathlib import Path
from fastapi.concurrency import run_in_threadpool
from fastapi.encoders import jsonable_encoder
from src.features.analyses.repository import save_skin_analysis_result
from src.features.analyses.service import analyze_and_score_skin
from src.features.auth.repository import update_otp, update_user_verification_status
from src.mailing.utils.mail_utils import generate_verification_code, email_content
from src.features.auth.utils.utils_jwt import auth_utils
import src.features.users.model as dto
import src.features.users.repository as repo
import src.features.user_cosmetics.repository as uc_repo
from src.core.config import settings
from src.features.user_cosmetics.service import delete_cosmetic_photo
from src.features.users.edit import process_face_image

UPLOAD_DIR = settings.upload_dir


async def save_user_photo_service(
    db: AsyncSession, user_id: int, file: UploadFile
) -> dict:
    logger.debug(
        "Photo upload started for user_id=%s, content_type=%s",
        user_id,
        file.content_type,
    )
    if not file.content_type.startswith("image/"):
        logger.info(
            "Photo upload rejected for user_id=%s: invalid content_type=%s",
            user_id,
            file.content_type,
        )
        raise HTTPException(status_code=400, detail="File must be an image")

    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    orig_filename = f"user_{user_id}_{timestamp}_original.png"
    proc_filename = f"user_{user_id}_{timestamp}_processed.png"

    orig_path = UPLOAD_DIR / orig_filename
    proc_path = UPLOAD_DIR / proc_filename

    orig_db_path = f"/static/{settings.upload_folder}/{orig_filename}"
    proc_db_path = f"/static/{settings.upload_folder}/{proc_filename}"

    UPLOAD_DIR.mkdir(parents=True, exist_ok=True)

    user = await repo.get_user_by_id(db, user_id)
    user_age = user.age if user else None

    try:
        original_content = await file.read()
        logger.debug(
            "Image read for user_id=%s, size=%d bytes", user_id, len(original_content)
        )

        processed_content = await run_in_threadpool(
            process_face_image, original_content
        )
        logger.debug("Face image processed for user_id=%s", user_id)

        async with aiofiles.open(orig_path, "wb") as f:
            await f.write(original_content)

        async with aiofiles.open(proc_path, "wb") as f:
            await f.write(processed_content)

        logger.debug(
            "Images saved to disk for user_id=%s: orig=%s, proc=%s",
            user_id,
            orig_path,
            proc_path,
        )

        analysis_results = await analyze_and_score_skin(
            str(proc_path), user_age=user_age
        )
        logger.info(
            "Skin analysis completed for user_id=%s: overall_score=%s, skin_type=%s",
            user_id,
            analysis_results.get("overall_score"),
            analysis_results.get("skin_type"),
        )

        analysis_json_str = json.dumps(
            jsonable_encoder(analysis_results), ensure_ascii=False
        )

        await save_skin_analysis_result(
            db=db,
            user_id=user_id,
            analysis_json_str=analysis_json_str,
        )

        old_db_path = await repo.update_user_photo_path(db, user_id, orig_db_path)

        if old_db_path:
            await _delete_old_user_photos(old_db_path)

        logger.info(
            "Photo updated successfully for user_id=%s, path=%s", user_id, orig_db_path
        )
        return {
            "message": "User photo updated successfully",
            "avatar_path": orig_db_path,
            "analysis": analysis_results,
        }

    except Exception as e:
        logger.error("Error processing photo for user_id=%s: %s", user_id, str(e))

        try:
            if orig_path.exists():
                orig_path.unlink()
            if proc_path.exists():
                proc_path.unlink()
        except Exception as cleanup_error:
            logger.error(
                "Cleanup failed for user_id=%s, path=%s: %s",
                user_id,
                orig_path,
                str(cleanup_error),
            )

        if isinstance(e, HTTPException):
            raise e
        raise HTTPException(status_code=500, detail=f"Error saving photo: {str(e)}")


async def _delete_old_user_photos(old_db_path: str):
    """Удаляет старые оригинальные и обработанные фото пользователя с диска"""
    logger.debug("Deleting old photos at path=%s", old_db_path)
    try:
        clean_path = old_db_path.lstrip("/")
        old_file_path = Path(clean_path)

        if old_file_path.exists() and old_file_path.is_file():
            old_file_path.unlink()
            logger.debug("Deleted original photo: %s", old_file_path)

        old_processed_path = Path(str(old_file_path).replace("_original", "_processed"))
        if old_processed_path.exists() and old_processed_path.is_file():
            old_processed_path.unlink()
            logger.debug("Deleted processed photo: %s", old_processed_path)

    except Exception as e:
        logger.error("Could not delete old photo at path=%s: %s", old_db_path, str(e))


async def delete_user(db: AsyncSession, user_id: int):
    """
    Удалить пользователя вместе со всеми его фото (профиль и пользовательская косметика).
    """
    logger.debug("Deleting user user_id=%s", user_id)
    try:
        user = await repo.get_user_by_id(db, user_id)

        # Collect profile photo paths (original + processed)
        profile_photos: list[Path] = []
        if user.user_photo:
            orig_filename = Path(user.user_photo).name
            profile_photos.append(settings.upload_dir / orig_filename)
            proc_filename = orig_filename.replace("_original", "_processed")
            profile_photos.append(settings.upload_dir / proc_filename)

        # Collect user_cosmetics photo paths before cascade deletion
        cosmetics = await uc_repo.get_user_cosmetics(db, user_id)
        cosmetic_photos = [uc.photo for uc in cosmetics if uc.photo]

        await db.delete(user)
        await db.commit()

        # Delete profile photos from disk
        for photo_path in profile_photos:
            try:
                if photo_path.exists():
                    photo_path.unlink()
                    logger.debug("Deleted profile photo for user_id=%s: %s", user_id, photo_path)
            except Exception as file_error:
                logger.error(
                    "Could not delete profile photo %s for user_id=%s: %s",
                    photo_path,
                    user_id,
                    str(file_error),
                )

        # Delete all user cosmetics photos from disk
        for cp in cosmetic_photos:
            await delete_cosmetic_photo(cp)

        logger.info("User deleted successfully: user_id=%s", user_id)
        return {"message": f"User {user_id} deleted successfully"}

    except SQLAlchemyError as e:
        logger.error("Database error deleting user_id=%s: %s", user_id, str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")
    except Exception as e:
        logger.error("Unexpected error deleting user_id=%s: %s", user_id, str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Error deleting user: {str(e)}")


async def update_user_info_service(
    db: AsyncSession, user_id: int, data: dto.UpdateProfileRequest
) -> dto.ChangeDataResponse:
    """
    Обновление персональной информации
    """
    logger.debug(
        "Updating personal info for user_id=%s: username=%s, birth_date=%s, sex=%s",
        user_id,
        data.username,
        data.birth_date,
        data.sex,
    )
    result = await repo.update_user_personal_info(
        db,
        user_id,
        username=data.username,
        birth_date=data.birth_date,
        sex=data.sex,
    )
    logger.info("Personal info updated for user_id=%s", user_id)
    return result


async def update_user_email_service(
    db: AsyncSession, user_id: int, data: dto.UpdateEmailRequest
) -> dto.ChangeEmailResponse:
    """
    Обновление почты пользователя с отправкой кода подтверждения
    """
    logger.debug(
        "Email update requested for user_id=%s, new_email=%s", user_id, data.new_email
    )

    existing_user = await repo.get_user_by_email(db, email=data.new_email)
    if existing_user and existing_user.user_id != user_id:
        logger.info(
            "Email update rejected for user_id=%s: email=%s already in use by user_id=%s",
            user_id,
            data.new_email,
            existing_user.user_id,
        )
        raise HTTPException(
            status_code=status.HTTP_409_CONFLICT,
            detail="User with this email already exists",
        )

    verification_code = generate_verification_code()
    otp_expiry = datetime.utcnow() + timedelta(minutes=15)

    try:
        updated_user = await repo.update_user_email(
            db, user_id, new_email=data.new_email
        )
        await update_user_verification_status(db, user_id, verified=False, active=True)

        hashed_otp = auth_utils.hash_password(verification_code).decode("utf-8")
        await update_otp(db, user_id, hashed_otp, otp_expiry)

        await email_content(updated_user, verification_code)

        logger.info(
            "Email updated for user_id=%s, new_email=%s, verification code sent",
            user_id,
            data.new_email,
        )
        return updated_user

    except Exception as e:
        logger.error(
            "Failed to update email for user_id=%s to %s: %s",
            user_id,
            data.new_email,
            str(e),
        )
        await db.rollback()
        raise HTTPException(
            status_code=500, detail="Failed to update email and send verification code"
        )


async def update_user_password_service(
    db: AsyncSession, user_id: int, data: dto.UpdatePasswordRequest
):
    """
    Обновление пароля авторизованного пользователя
    """
    logger.debug("Password update requested for user_id=%s", user_id)
    user = await repo.get_user_by_id(db, user_id)

    if not auth_utils.validate_password(data.old_password, user.password):
        logger.info(
            "Password update rejected for user_id=%s: incorrect old password", user_id
        )
        raise HTTPException(status_code=400, detail="Incorrect old password")

    new_hashed_password = auth_utils.hash_password(data.new_password).decode("utf-8")

    result = await repo.update_user_password(db, user_id, new_hashed_password)
    logger.info("Password updated successfully for user_id=%s", user_id)
    return result


async def save_user_birth_date_service(
    db: AsyncSession, user_id: int, birth_date: date
):
    logger.debug("Saving birth date for user_id=%s: birth_date=%s", user_id, birth_date)
    try:
        user = await repo.get_user_by_id(db, user_id)
        if not user:
            logger.info("Birth date save failed: user_id=%s not found", user_id)
            raise HTTPException(status_code=404, detail="User not found")

        user.birth_date = birth_date
        await db.commit()
        logger.info("Birth date saved for user_id=%s: %s", user_id, birth_date)
        return {"status": "success", "detail": "User birth date saved"}
    except HTTPException as e:
        raise e
    except Exception as e:
        logger.error("Error saving birth date for user_id=%s: %s", user_id, str(e))
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Error saving birth date: {str(e)}"
        )


async def save_user_sex_service(db: AsyncSession, user_id: int, sex: str):
    sex_mapping = {"female": "Женский", "male": "Мужской", "other": "Не указывать"}
    ru_sex = sex_mapping.get(sex.lower(), sex)

    logger.debug("Saving sex for user_id=%s: input=%s, mapped=%s", user_id, sex, ru_sex)
    try:
        user = await repo.get_user_by_id(db, user_id)
        if not user:
            logger.info("Sex save failed: user_id=%s not found", user_id)
            raise HTTPException(status_code=404, detail="User not found")

        user.sex = ru_sex
        await db.commit()
        logger.info("Sex saved for user_id=%s: %s", user_id, ru_sex)
        return {"status": "success", "detail": "User sex saved"}
    except HTTPException as e:
        raise e
    except Exception as e:
        logger.error("Error saving sex for user_id=%s: %s", user_id, str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Error saving sex: {str(e)}")
