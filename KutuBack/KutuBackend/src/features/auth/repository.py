import logging
from datetime import datetime

from src.entities.tokens import Token
from src.entities.users import User
from src.features.auth.model import UserRegister

from sqlalchemy.ext.asyncio import AsyncSession
from fastapi import HTTPException
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy import select

logger = logging.getLogger(__name__)


async def get_user_token(db: AsyncSession, user_id: int) -> Token:
    """Получает токен пользователя, создает если не существует"""
    logger.debug("Fetching token record for user_id=%s", user_id)
    stmt = await db.execute(select(Token).where(Token.user_id == user_id))
    token = stmt.scalar_one_or_none()

    if not token:
        logger.debug("No token record found for user_id=%s, creating new one", user_id)
        token = Token(user_id=user_id)
        db.add(token)
        await db.flush()

    return token


async def create_new_user(
    db: AsyncSession,
    user_data: UserRegister,
    hashed_password: str,
) -> User:
    """Создает нового пользователя и запись токенов в БД"""
    logger.debug("Creating new user record for email=%s", user_data.email)
    try:
        new_user = User(
            email=user_data.email,
            username=user_data.username,
            password=hashed_password,
            user_photo="",
            active=True,
        )
        db.add(new_user)
        await db.flush()
        await db.refresh(new_user)

        token = Token(user_id=new_user.user_id)
        db.add(token)
        await db.flush()

        logger.info(
            "New user record created: user_id=%s, email=%s",
            new_user.user_id, new_user.email,
        )
        return new_user

    except SQLAlchemyError as e:
        logger.error("Database error creating user for email=%s: %s", user_data.email, str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Registration failed: {str(e)}")


async def update_refresh_token(db: AsyncSession, user_id: int, refresh_token: str):
    """Обновляет refresh_token в таблице токенов"""
    logger.debug("Updating refresh token for user_id=%s", user_id)
    try:
        token = await get_user_token(db, user_id)
        token.refresh_token = refresh_token
        await db.commit()
        logger.debug("Refresh token updated for user_id=%s", user_id)
    except SQLAlchemyError as e:
        logger.error("Database error updating refresh token for user_id=%s: %s", user_id, str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail="Failed to update token")


async def update_otp(
    db: AsyncSession, user_id: int, otp: str | None, otp_expiry: datetime | None
):
    """Обновляет OTP код и срок его действия"""
    logger.debug("Updating OTP for user_id=%s, expiry=%s", user_id, otp_expiry)
    try:
        token = await get_user_token(db, user_id)
        token.otp = otp
        token.otp_expiry_date = otp_expiry
        await db.commit()
        logger.debug("OTP updated for user_id=%s", user_id)
    except SQLAlchemyError as e:
        logger.error("Database error updating OTP for user_id=%s: %s", user_id, str(e))
        await db.rollback()
        raise HTTPException(status_code=500, detail=f"Failed to update OTP: {str(e)}")


async def update_user_verification_status(
    db: AsyncSession, user_id: int, verified: bool, active: bool
) -> User:
    """Обновляет статус верификации и активности пользователя"""
    logger.debug(
        "Updating verification status for user_id=%s: verified=%s, active=%s",
        user_id, verified, active,
    )
    try:
        stmt = await db.execute(select(User).where(User.user_id == user_id))
        user = stmt.scalar_one_or_none()

        if not user:
            logger.info("Cannot update verification status: user_id=%s not found", user_id)
            raise HTTPException(status_code=404, detail="User not found")

        user.verified = verified
        user.active = active

        await db.commit()
        await db.refresh(user)

        logger.info(
            "Verification status updated for user_id=%s: verified=%s, active=%s",
            user_id, verified, active,
        )
        return user

    except HTTPException:
        raise
    except SQLAlchemyError as e:
        logger.error(
            "Database error updating verification status for user_id=%s: %s",
            user_id, str(e),
        )
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Failed to update verification status: {str(e)}"
        )
