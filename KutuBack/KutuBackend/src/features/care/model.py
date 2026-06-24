from pydantic import BaseModel, ConfigDict
from typing import List, Optional
from datetime import date
from datetime import datetime
from src.features.cosmetics.model import ProductModel
from src.features.user_cosmetics.model import UserCosmeticResponse


class CareItemCreate(BaseModel):
    step: int
    cosmetic_id: Optional[int] = None
    user_cosmetic_id: Optional[int] = None


class SaveCareRequest(BaseModel):
    items: List[CareItemCreate]


class CareItemResponse(BaseModel):
    care_id: int
    step: int
    period: str
    start_usage: datetime
    cosmetic: Optional[ProductModel] = None
    user_cosmetic: Optional[UserCosmeticResponse] = None

    model_config = ConfigDict(from_attributes=True)


class SuccessResponse(BaseModel):
    status: str
    message: str


class ToggleRoutineLogRequest(BaseModel):
    care_id: int
    date: date
    period: str
    is_completed: bool


class DailyStatResponse(BaseModel):
    date: date
    completed_count: int


class DailyLogResponse(BaseModel):
    care_id: int
    period: str
    is_completed: bool

    model_config = ConfigDict(from_attributes=True)


class AddCareItemRequest(BaseModel):
    cosmetic_id: int
    replace_care_id: Optional[int] = None


class AddUserCosmeticCareRequest(BaseModel):
    user_cosmetic_id: int
    replace_care_id: Optional[int] = None
