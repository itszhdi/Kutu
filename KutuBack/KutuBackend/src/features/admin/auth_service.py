import logging
from fastapi import Depends, HTTPException, status
from fastapi.security import OAuth2PasswordBearer
from sqlalchemy.ext.asyncio import AsyncSession
from jwt import PyJWTError
from src.database.depends import DBSession
from src.entities import Admin
from src.features.auth.utils.utils_jwt import auth_utils
from src.features.admin.models import AdminRegister, AdminLogin, AdminTokenResponse
from src.features.admin.repository import (
    get_admin_by_email,
    create_new_admin,
    get_admin_by_id,
)

logger = logging.getLogger(__name__)
oauth2_admin_scheme = OAuth2PasswordBearer(tokenUrl="/api/v1/admin/sign-in")


async def get_current_admin(
    db: DBSession,
    token: str = Depends(oauth2_admin_scheme),
) -> Admin:
    credentials_exception = HTTPException(
        status_code=status.HTTP_401_UNAUTHORIZED,
        detail="Could not validate admin credentials",
        headers={"WWW-Authenticate": "Bearer"},
    )
    try:
        payload = auth_utils.decode_jwt(token)
        admin_id: str = payload.get("sub")
        token_type: str = payload.get("type")
        role: str = payload.get("role")

        # Проверяем, что токен именно админский
        if admin_id is None or token_type != auth_utils.ACCESS_TOKEN or role != "admin":
            logger.warning("Unauthorized access attempt with non-admin token")
            raise credentials_exception

        admin = await get_admin_by_id(db, int(admin_id))
        if admin is None:
            raise credentials_exception

    except PyJWTError as e:
        logger.debug("JWT decode error during admin authentication: %s", str(e))
        raise credentials_exception

    return admin


async def register_admin_service(data: AdminRegister, db: AsyncSession) -> dict:
    existing_admin = await get_admin_by_email(db, data.email)
    if existing_admin:
        raise HTTPException(status_code=409, detail="Admin already exists")

    hashed_password = auth_utils.hash_password(data.password).decode("utf-8")
    await create_new_admin(db, data.name, data.email, hashed_password)

    return {"success": True, "message": "Admin registered successfully"}


async def login_admin_service(data: AdminLogin, db: AsyncSession) -> AdminTokenResponse:
    admin = await get_admin_by_email(db, data.email)

    if not admin or not auth_utils.validate_password(data.password, admin.password):
        raise HTTPException(status_code=401, detail="Incorrect email or password")

    access_token = auth_utils.create_admin_access_token(admin)
    logger.info("Admin logged in: %s", admin.email)

    return AdminTokenResponse(access_token=access_token)
