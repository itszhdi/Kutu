from pydantic import BaseModel, ConfigDict, field_validator
from typing import Optional, Any
from datetime import datetime


class UserCosmeticResponse(BaseModel):
    user_cosmetic_id: int
    product_name: str
    composition: Optional[str] = None
    brand: Optional[str] = None
    photo: Optional[str] = None
    category: Optional[str] = None
    type: Optional[str] = None
    created_at: datetime

    model_config = ConfigDict(from_attributes=True)

    @field_validator("category", mode="before")
    @classmethod
    def extract_category(cls, v: Any) -> Optional[str]:
        if v is None:
            return None
        if hasattr(v, "category_name"):
            return v.category_name
        return str(v)

    @field_validator("type", mode="before")
    @classmethod
    def extract_type(cls, v: Any) -> Optional[str]:
        if v is None:
            return None
        if hasattr(v, "type_name"):
            return v.type_name
        return str(v)


class SuccessResponse(BaseModel):
    status: str
    message: str
