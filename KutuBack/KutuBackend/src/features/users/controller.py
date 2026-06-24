from fastapi import APIRouter, UploadFile, File, Depends
from src.database.depends import DBSession
from src.entities import User
from src.features.auth.service import get_current_user
import src.features.users.model as dto
import src.features.users.service as service

userRouter = APIRouter(prefix="/user", tags=["Users management"])


@userRouter.put("/save-photo", response_model=dto.PhotoUploadResponse)
async def save_user_face(
    db: DBSession,
    file: UploadFile = File(...),
    current_user: User = Depends(get_current_user),
):
    result = await service.save_user_photo_service(db, current_user.user_id, file)

    return dto.PhotoUploadResponse(
        message=result["message"],
        avatar_path=result["avatar_path"],
        analysis=result["analysis"],
    )


@userRouter.delete("/delete-me")
async def delete_current_user(
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    return await service.delete_user(db, current_user.user_id)


@userRouter.put("/update-data/{user_id}", response_model=dto.ChangeDataResponse)
async def update_user_personal_info(
    body: dto.UpdateProfileRequest,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    return await service.update_user_info_service(db, current_user.user_id, body)


@userRouter.put("/update-email/{user_id}", response_model=dto.ChangeEmailResponse)
async def new_email_for_user(
    db: DBSession,
    body: dto.UpdateEmailRequest,
    current_user: User = Depends(get_current_user),
):
    return await service.update_user_email_service(db, current_user.user_id, body)


@userRouter.put("/update-password/{user_id}")
async def new_password_for_user(
    db: DBSession,
    body: dto.UpdatePasswordRequest,
    current_user: User = Depends(get_current_user),
):
    return await service.update_user_password_service(db, current_user.user_id, body)


@userRouter.put("/save-birth-date")
async def set_user_birth_date(
    data: dto.UserBirthDateUpdate,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    return await service.save_user_birth_date_service(
        db, current_user.user_id, data.birth_date
    )


@userRouter.put("/save-sex")
async def set_user_sex(
    data: dto.UserSexUpdate,
    db: DBSession,
    current_user: User = Depends(get_current_user),
):
    return await service.save_user_sex_service(db, current_user.user_id, data.user_sex)
