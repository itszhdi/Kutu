from fastapi import APIRouter, Depends, status

from src.database.depends import DBSession
from src.entities import User
import src.features.auth.model as dto
import src.features.auth.service as service
from src.features.users.model import UserModel
from src.features.users.repository import get_user_full_info

authRouter = APIRouter(prefix="/auth", tags=["Registration & Authorisation"])


@authRouter.post("/sign-out", status_code=status.HTTP_200_OK)
async def sign_out(
    db: DBSession, current_user: User = Depends(service.get_current_user)
):
    return await service.logout_user_service(current_user.user_id, db)


@authRouter.post("/sign-up", status_code=status.HTTP_201_CREATED)
async def sign_up(user_data: dto.UserRegister, db: DBSession):
    return await service.register_user_service(user_data, db)


@authRouter.post("/verify-email", response_model=dto.TokenResponse)
async def verify_email(
    verification_data: dto.EmailVerification,
    db: DBSession,
):
    return await service.verify_email_service(
        user_id=verification_data.user_id,
        verification_code=verification_data.verification_code,
        db=db,
    )


@authRouter.post("/resend-verification")
async def resend_verification_code(
    request: dto.ResendVerificationRequest,
    db: DBSession,
):
    return await service.resend_verification_code_service(request.email, db)


@authRouter.post("/sign-in", response_model=dto.TokenResponse)
async def sign_in(user_data: dto.UserLogin, db: DBSession):
    return await service.login_user_service(user_data, db)


@authRouter.post("/refresh", response_model=dto.TokenResponse)
async def refresh_tokens(request: dto.RefreshTokenRequest, db: DBSession):
    return await service.refresh_token_service(request.refresh_token, db)


@authRouter.get("/user/me", response_model=UserModel)
async def get_user_info(
    db: DBSession, current_user: User = Depends(service.get_current_user)
):
    user_info = await get_user_full_info(db, current_user.user_id)
    return user_info


@authRouter.post("/password/forgot", status_code=status.HTTP_200_OK)
async def request_password_reset(request: dto.ResendVerificationRequest, db: DBSession):
    return await service.request_password_reset_service(request.email, db)


@authRouter.post("/password/verify-code", response_model=dto.TempTokenResponse)
async def verify_password_reset_code(
    request: dto.PasswordResetCodeVerification, db: DBSession
):
    return await service.verify_reset_code_service(
        request.email, request.reset_code, db
    )


@authRouter.post("/password/reset", status_code=status.HTTP_200_OK)
async def reset_password(request: dto.PasswordReset, db: DBSession):
    return await service.reset_password_service(
        request.temp_token, request.new_password, db
    )
