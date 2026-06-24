from pydantic import BaseModel, Field
from datetime import datetime


class PolicyRead(BaseModel):
    legal_policies_id: int
    language: str
    content: str
    last_updated: datetime

    class Config:
        from_attributes = True


class SupportRequest(BaseModel):
    category: str = Field(..., description="Категория вопроса")
    message: str = Field(..., description="Текст сообщения от пользователя")
