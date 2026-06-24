from datetime import date
from typing import Optional
from pydantic import BaseModel, EmailStr, Field
from src.features.analyses.model import SkinAnalysisResult


class UserModel(BaseModel):
    user_id: int
    username: Optional[str]
    email: EmailStr
    age: Optional[int] = None
    sex: Optional[str] = None
    active: bool
    verified: bool
    user_photo: Optional[str] = None
    overall_score: Optional[int] = None

    class Config:
        from_attributes = True


class UpdateProfileRequest(BaseModel):
    username: Optional[str] = None
    birth_date: Optional[date] = None
    sex: Optional[str] = None


class PhotoUploadResponse(BaseModel):
    message: str
    avatar_path: str
    analysis: SkinAnalysisResult


class UpdateEmailRequest(BaseModel):
    new_email: EmailStr


class UpdatePasswordRequest(BaseModel):
    old_password: str
    new_password: str


class ChangeDataResponse(BaseModel):
    user_id: int
    username: Optional[str]
    age: Optional[int]
    sex: Optional[str]


class ChangeEmailResponse(BaseModel):
    user_id: int
    email: EmailStr


class UserBirthDateUpdate(BaseModel):
    birth_date: date


class UserSexUpdate(BaseModel):
    user_sex: str = Field(..., min_length=1, max_length=32)
