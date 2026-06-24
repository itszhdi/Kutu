import logging

from fastapi import Depends, HTTPException, status
from fastapi.security import OAuth2PasswordBearer
from sqlalchemy.ext.asyncio import AsyncSession
from jwt import PyJWTError
from datetime import datetime, timedelta

from src.database.depends import DBSession

logger = logging.getLogger(__name__)
from src.entities import User
from src.features.auth.repository import (
    get_user_token,
    update_otp,
    update_refresh_token,
    create_new_user,
    update_user_verification_status,
)
from src.mailing.utils.mail_utils import (
    generate_verification_code,
    email_content,
    validate_otp,
)
from src.features.auth.utils.utils_jwt import auth_utils
from src.features.auth.model import UserRegister, UserLogin, TokenResponse
from src.features.users.repository import (
    get_user_by_email,
    get_user_by_id,
)

oauth2_scheme = OAuth2PasswordBearer(tokenUrl="/api/v1/auth/sign-in")


async def _get_user_and_handle_not_found(
    db: AsyncSession, email: str = None, user_id: int = None
) -> User:
    user = None
    if email:
        user = await get_user_by_email(db, email)
    elif user_id:
        user = await get_user_by_id(db, user_id)

    if not user:
        logger.info("User lookup failed: email=%s, user_id=%s not found", email, user_id)
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND, detail="User not found"
        )
    return user


async def invalidate_user_tokens(db: AsyncSession, user_id: int):
    logger.debug("Invalidating all tokens for user_id=%s", user_id)
    await update_otp(db, user_id, None, None)
    await update_refresh_token(db, user_id, "")


async def get_current_user(
    db: DBSession,
    token: str = Depends(oauth2_scheme),
) -> User:
    credentials_exception = HTTPException(
        status_code=status.HTTP_401_UNAUTHORIZED,
        detail="Could not validate credentials",
        headers={"WWW-Authenticate": "Bearer"},
    )
    try:
        payload = auth_utils.decode_jwt(token)
        user_id: str = payload.get("sub")
        token_type: str = payload.get("type")

        if user_id is None or token_type != auth_utils.ACCESS_TOKEN:
            logger.debug("Token validation failed: missing sub or wrong token type")
            raise credentials_exception

        user = await get_user_by_id(db, int(user_id))
        if user is None:
            logger.debug("Token validation failed: user_id=%s not found in database", user_id)
            raise credentials_exception

    except PyJWTError as e:
        logger.debug("JWT decode error during authentication: %s", str(e))
        raise credentials_exception

    if not user.active:
        logger.info("Access denied for inactive user_id=%s", user.user_id)
        raise HTTPException(status_code=400, detail="Inactive user")

    logger.debug("Current user resolved: user_id=%s", user.user_id)
    return user


async def register_user_service(user_data: UserRegister, db: AsyncSession) -> dict:
    logger.debug("Starting registration for email=%s", user_data.email)
    existing_user = await get_user_by_email(db, user_data.email)
    if existing_user:
        logger.info("Registration rejected: email=%s already exists", user_data.email)
        raise HTTPException(
            status_code=status.HTTP_409_CONFLICT,
            detail="User with this email already exists",
        )

    hashed_password = auth_utils.hash_password(user_data.password).decode("utf-8")
    new_user = await create_new_user(db, user_data, hashed_password)

    verification_code = generate_verification_code()
    otp_expiry = datetime.utcnow() + timedelta(minutes=15)

    hashed_otp = auth_utils.hash_password(verification_code).decode("utf-8")
    await update_otp(db, new_user.user_id, hashed_otp, otp_expiry)

    try:
        await email_content(new_user, verification_code)
    except Exception as e:
        logger.error(
            "Failed to send verification email to user_id=%s, email=%s: %s",
            new_user.user_id, new_user.email, str(e),
        )
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Failed to send verification email: {str(e)}"
        )

    await db.commit()
    logger.info(
        "User registered successfully: user_id=%s, email=%s",
        new_user.user_id, new_user.email,
    )
    return {
        "message": "Registration successful. Please check your email for verification code.",
        "email": new_user.email,
        "user_id": new_user.user_id,
    }


async def verify_email_service(
    user_id: int, verification_code: str, db: AsyncSession
) -> TokenResponse:
    logger.debug("Email verification attempt for user_id=%s", user_id)
    user = await _get_user_and_handle_not_found(db, user_id=user_id)
    if user.verified:
        logger.info("Email verification rejected: user_id=%s already verified", user_id)
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST, detail="Email already verified"
        )

    user_token = await get_user_token(db, user_id)
    validate_otp(user_token, verification_code, "Invalid verification code")

    await update_user_verification_status(db, user_id, verified=True, active=True)
    await update_otp(db, user_id, None, None)

    access_token = auth_utils.create_access_token(user)
    refresh_token = auth_utils.create_refresh_token(user)

    hashed_refresh_token = auth_utils.hash_token(refresh_token)
    await update_refresh_token(db, user_id, hashed_refresh_token)

    logger.info("Email verified successfully for user_id=%s", user_id)
    return TokenResponse(access_token=access_token, refresh_token=refresh_token)


async def login_user_service(user_data: UserLogin, db: AsyncSession) -> TokenResponse:
    logger.debug("Login attempt for email=%s", user_data.email)
    user = await get_user_by_email(db, user_data.email)

    if not user or not auth_utils.validate_password(user_data.password, user.password):
        logger.info("Login failed: invalid credentials for email=%s", user_data.email)
        raise HTTPException(status_code=401, detail="Incorrect email or password")

    if not user.verified:
        logger.info("Login rejected: email=%s not verified, user_id=%s", user_data.email, user.user_id)
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="Email not verified. Please verify your email first.",
        )
    if not user.active:
        logger.info("Login rejected: user_id=%s is not active", user.user_id)
        raise HTTPException(status_code=403, detail="User is not active")

    access_token = auth_utils.create_access_token(user)
    refresh_token = auth_utils.create_refresh_token(user)

    hashed_refresh_token = auth_utils.hash_token(refresh_token)
    await update_refresh_token(db, user.user_id, hashed_refresh_token)

    logger.info("User logged in successfully: user_id=%s, email=%s", user.user_id, user_data.email)
    return TokenResponse(access_token=access_token, refresh_token=refresh_token)


async def resend_verification_code_service(email: str, db: AsyncSession) -> dict:
    logger.debug("Resend verification code requested for email=%s", email)
    user = await _get_user_and_handle_not_found(db, email=email)
    if user.verified:
        logger.info("Resend rejected: email=%s already verified, user_id=%s", email, user.user_id)
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST, detail="Email already verified"
        )

    verification_code = generate_verification_code()
    otp_expiry = datetime.utcnow() + timedelta(minutes=15)

    hashed_otp = auth_utils.hash_password(verification_code).decode("utf-8")
    await update_otp(db, user.user_id, hashed_otp, otp_expiry)

    try:
        await email_content(user, verification_code)
    except Exception as e:
        logger.error(
            "Failed to resend verification email to user_id=%s, email=%s: %s",
            user.user_id, email, str(e),
        )
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Failed to send verification email: {str(e)}"
        )

    await db.commit()
    logger.info("Verification code resent to email=%s, user_id=%s", email, user.user_id)
    return {
        "message": "Verification code has been resent to your email",
        "email": user.email,
    }


async def refresh_token_service(refresh_token: str, db: AsyncSession) -> TokenResponse:
    logger.debug("Token refresh requested")
    try:
        payload = auth_utils.decode_jwt(refresh_token)
        if payload.get(auth_utils.TOKEN_TYPE) != auth_utils.REFRESH_TOKEN:
            logger.info("Token refresh rejected: incorrect token type in payload")
            raise HTTPException(status_code=401, detail="Incorrect token type")
        user_id = int(payload.get("sub"))
    except Exception as e:
        logger.info("Token refresh failed: could not decode token - %s", str(e))
        raise HTTPException(status_code=401, detail="Invalid token")

    user = await _get_user_and_handle_not_found(db, user_id=user_id)
    user_token = await get_user_token(db, user_id)

    hashed_incoming_token = auth_utils.hash_token(refresh_token)
    if user_token.refresh_token != hashed_incoming_token:
        logger.info(
            "Token mismatch detected for user_id=%s — invalidating all tokens", user_id
        )
        await invalidate_user_tokens(db, user_id)
        await db.commit()
        raise HTTPException(status_code=401, detail="Token is invalid or compromised")

    new_access_token = auth_utils.create_access_token(user)
    new_refresh_token = auth_utils.create_refresh_token(user)

    hashed_new_refresh_token = auth_utils.hash_token(new_refresh_token)
    await update_refresh_token(db, user_id, hashed_new_refresh_token)

    logger.info("Tokens refreshed successfully for user_id=%s", user_id)
    return TokenResponse(access_token=new_access_token, refresh_token=new_refresh_token)


async def request_password_reset_service(email: str, db: AsyncSession) -> dict:
    logger.debug("Password reset requested for email=%s", email)
    user = await get_user_by_email(db, email)
    success_response = {
        "message": "If an account with this email exists, a password reset code has been sent"
    }

    if not user:
        logger.info("Password reset requested for non-existent email=%s (returning generic response)", email)
        return success_response
    if not user.verified:
        logger.info("Password reset rejected: email=%s not verified, user_id=%s", email, user.user_id)
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Email not verified. Please verify your email first.",
        )

    reset_code = generate_verification_code()
    otp_expiry = datetime.utcnow() + timedelta(minutes=15)

    hashed_reset_code = auth_utils.hash_password(reset_code).decode("utf-8")
    await update_otp(db, user.user_id, hashed_reset_code, otp_expiry)

    try:
        await email_content(user, reset_code)
    except Exception as e:
        logger.error(
            "Failed to send password reset email to user_id=%s, email=%s: %s",
            user.user_id, email, str(e),
        )
        await db.rollback()
        raise HTTPException(
            status_code=500, detail=f"Failed to send password reset email: {str(e)}"
        )

    await db.commit()
    logger.info("Password reset code sent to user_id=%s, email=%s", user.user_id, email)
    return success_response


async def verify_reset_code_service(
    email: str, reset_code: str, db: AsyncSession
) -> dict:
    logger.debug("Reset code verification attempt for email=%s", email)
    user = await _get_user_and_handle_not_found(db, email=email)
    user_token = await get_user_token(db, user.user_id)
    validate_otp(user_token, reset_code, "Invalid or expired reset code")

    temp_token = auth_utils.create_reset_token(user)

    logger.info("Reset code verified successfully for user_id=%s, email=%s", user.user_id, email)
    return {
        "message": "Reset code verified successfully",
        "temp_token": temp_token,
    }


async def reset_password_service(
    temp_token: str, new_password: str, db: AsyncSession
) -> dict:
    logger.debug("Password reset execution started")
    try:
        payload = auth_utils.decode_jwt(temp_token)
        user_id = int(payload.get("sub"))

        if payload.get("type") != auth_utils.RESET_TOKEN:
            logger.info("Password reset rejected: invalid token type in payload")
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED, detail="Invalid token type"
            )
    except Exception as e:
        logger.info("Password reset failed: could not decode temp token - %s", str(e))
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED, detail="Invalid or expired token"
        )

    user = await _get_user_and_handle_not_found(db, user_id=user_id)
    user.password = auth_utils.hash_password(new_password).decode("utf-8")

    await invalidate_user_tokens(db, user.user_id)

    await db.commit()
    logger.info("Password reset successfully for user_id=%s", user_id)
    return {"message": "Password has been reset successfully"}


async def logout_user_service(user_id: int, db: AsyncSession) -> dict:
    logger.debug("Logout requested for user_id=%s", user_id)
    await update_refresh_token(db, user_id, None)
    logger.info("User logged out successfully: user_id=%s", user_id)
    return {"message": "Successfully logged out"}
