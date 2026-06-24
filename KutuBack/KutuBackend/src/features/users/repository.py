import json
import logging
from datetime import date

from src.entities import Analyse, Care, Like
from src.entities.activity import UserActivity
from src.entities.users import User

from sqlalchemy.ext.asyncio import AsyncSession
from fastapi import HTTPException
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy import select, update

from src.features.users.model import (
    ChangeDataResponse,
    ChangeEmailResponse,
)

logger = logging.getLogger(__name__)


async def get_user_by_id(db: AsyncSession, user_id: int):
    """Пользователь по ID"""
    logger.debug("Fetching user by user_id=%s", user_id)
    try:
        stmt = await db.execute(select(User).where(User.user_id == user_id))
        user = stmt.scalar_one_or_none()

        if user is None:
            logger.debug("User not found: user_id=%s", user_id)
        return user

    except SQLAlchemyError as e:
        logger.error("Database error fetching user by user_id=%s: %s", user_id, str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")

    except Exception as e:
        logger.error("Unexpected error fetching user by user_id=%s: %s", user_id, str(e))
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Error in get_user_by_id: {str(e)}"
        )


async def get_user_by_email(db: AsyncSession, email: str):
    """Пользователь по E-mail"""
    logger.debug("Fetching user by email=%s", email)
    try:
        stmt = await db.execute(select(User).where(User.email == email))
        user = stmt.scalar_one_or_none()

        if user is None:
            logger.debug("User not found: email=%s", email)
        return user

    except SQLAlchemyError as e:
        logger.error("Database error fetching user by email=%s: %s", email, str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Database error: {str(e)}")

    except Exception as e:
        logger.error("Unexpected error fetching user by email=%s: %s", email, str(e))
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Error in get_user_by_email: {str(e)}"
        )


async def get_user_full_info(db: AsyncSession, user_id: int) -> dict:
    logger.debug("Fetching full user info for user_id=%s", user_id)
    try:
        stmt = select(User).where(User.user_id == user_id)
        result = await db.execute(stmt)
        user = result.scalar_one_or_none()

        if not user:
            logger.info("Full user info not found: user_id=%s", user_id)
            raise HTTPException(status_code=404, detail="User not found")

        analyse_query = (
            select(Analyse)
            .where(Analyse.user_id == user_id)
            .order_by(Analyse.analyse_id.desc())
            .limit(1)
        )
        analyse_result = await db.execute(analyse_query)
        latest_analyse = analyse_result.scalar_one_or_none()

        overall_score = None
        if latest_analyse and latest_analyse.blip_caption:
            try:
                data = json.loads(latest_analyse.blip_caption)
                overall_score = data.get("overall_score")
            except (json.JSONDecodeError, AttributeError):
                overall_score = None

        user_info = {
            "user_id": user.user_id,
            "username": user.username,
            "email": user.email,
            "active": user.active,
            "verified": user.verified,
            "age": user.age,
            "sex": user.sex,
            "user_photo": user.user_photo,
            "overall_score": overall_score,
        }

        logger.debug("Full info retrieved for user_id=%s, overall_score=%s", user_id, overall_score)
        return user_info

    except HTTPException:
        raise
    except SQLAlchemyError as e:
        logger.error("Database error fetching full info for user_id=%s: %s", user_id, str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Can not get user info: {str(e)}")


async def update_user_personal_info(
    db: AsyncSession,
    user_id: int,
    username: str = None,
    birth_date: date = None,
    sex: str = None,
) -> ChangeDataResponse:
    logger.debug(
        "Updating personal info in DB for user_id=%s: username=%s, birth_date=%s, sex=%s",
        user_id, username, birth_date, sex,
    )
    try:
        stmt = select(User).where(User.user_id == user_id)
        result = await db.execute(stmt)
        user = result.scalar_one_or_none()

        if not user:
            logger.info("Personal info update failed: user_id=%s not found", user_id)
            raise HTTPException(status_code=404, detail="User not found")

        if username is not None:
            user.username = username

        if birth_date is not None:
            user.birth_date = birth_date

        if sex is not None:
            user.sex = sex

        await db.commit()
        await db.refresh(user)

        logger.info("Personal info updated in DB for user_id=%s", user_id)
        return ChangeDataResponse(
            user_id=user.user_id,
            username=user.username,
            age=user.age,
            sex=user.sex,
        )

    except HTTPException:
        raise
    except SQLAlchemyError as e:
        logger.error("Database error updating personal info for user_id=%s: %s", user_id, str(e))
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Failed to update user info: {str(e)}"
        )


async def update_user_email(
    db: AsyncSession, user_id: int, new_email: str
) -> ChangeEmailResponse:
    logger.debug("Updating email in DB for user_id=%s to new_email=%s", user_id, new_email)
    try:
        stmt = (
            update(User)
            .where(User.user_id == user_id)
            .values(email=new_email, verified=False)
            .returning(User)
        )
        result = await db.execute(stmt)

        updated_user = result.scalar_one_or_none()

        await db.commit()

        if updated_user:
            logger.info("Email updated in DB for user_id=%s to %s", user_id, new_email)
            return ChangeEmailResponse(
                user_id=updated_user.user_id, email=updated_user.email
            )
    except HTTPException:
        raise
    except SQLAlchemyError as e:
        logger.error("Database error updating email for user_id=%s: %s", user_id, str(e))
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Failed to update user main: {str(e)}"
        )


async def update_user_password(
    db: AsyncSession, user_id: int, hashed_password: str
) -> dict:
    logger.debug("Updating password in DB for user_id=%s", user_id)
    stmt = (
        update(User)
        .where(User.user_id == user_id)
        .values(password=hashed_password)
        .returning(User.user_id)
    )
    result = await db.execute(stmt)
    updated = result.scalar_one_or_none()
    await db.commit()

    if updated:
        logger.info("Password updated in DB for user_id=%s", user_id)
        return {"status": "success", "message": "Password updated"}
    logger.info("Password update skipped: user_id=%s not found", user_id)
    return {"status": "error", "message": "User not found"}


async def update_user_photo_path(
    db: AsyncSession, user_id: int, new_path: str
) -> str | None:
    logger.debug("Updating photo path in DB for user_id=%s to %s", user_id, new_path)
    try:
        stmt = await db.execute(select(User).where(User.user_id == user_id))
        user = stmt.scalar_one_or_none()

        if not user:
            logger.info("Photo path update failed: user_id=%s not found", user_id)
            raise HTTPException(status_code=404, detail="User not found")

        old_path = user.user_photo
        user.user_photo = new_path

        await db.commit()
        await db.refresh(user)

        logger.debug("Photo path updated for user_id=%s, old=%s, new=%s", user_id, old_path, new_path)
        return old_path

    except Exception as e:
        logger.error("Error updating photo path for user_id=%s: %s", user_id, str(e))
        await db.rollback()
        raise e


async def get_weighted_user_history_repo(db: AsyncSession, user_id: int) -> dict:
    logger.debug("Fetching weighted user activity history for user_id=%s", user_id)
    history = {}

    # 1. Просмотры (Вес 1.0)
    views_stmt = select(UserActivity.cosmetic_id).where(
        UserActivity.user_id == user_id, UserActivity.action_type == "VIEW"
    )
    views = await db.execute(views_stmt)
    for v in views.scalars().all():
        history[v] = max(history.get(v, 0), 1.0)

    # 2. Лайки (Вес 3.0)
    likes_stmt = select(Like.cosmetic_id).where(Like.user_id == user_id)
    likes = await db.execute(likes_stmt)
    for l in likes.scalars().all():
        history[l] = max(history.get(l, 0), 3.0)

    # 3. Уход (Вес 5.0)
    care_stmt = select(Care.cosmetic_id).where(Care.user_id == user_id)
    care = await db.execute(care_stmt)
    for c in care.scalars().all():
        history[c] = max(history.get(c, 0), 5.0)

    logger.debug(
        "User activity history fetched for user_id=%s: %d unique cosmetic items",
        user_id, len(history),
    )
    return history
