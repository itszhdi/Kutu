from pydantic import BaseModel, Field
from typing import List, Optional, Union
from datetime import date, datetime


class UserFullAnalyse(BaseModel):
    skin_name: Union[str, List[str]]
    user_experience: List[str]
    skin_characteristics: List[str]
    age: Optional[int]
    comment: Optional[str]


class SkinTypeRequest(BaseModel):
    skin_name: Optional[Union[str, List[str]]] = None


class SkinDetailsRequest(BaseModel):
    allergies: Optional[str] = None
    comment: Optional[str] = None


class SkinTypeRead(BaseModel):
    skin_id: int
    name: str
    photo: str

    class Config:
        from_attributes = True


class SkinIssueScore(BaseModel):
    name: str
    score: int


class SkinAnalysisResult(BaseModel):
    overall_score: int
    skin_type: str
    strengths: List[SkinIssueScore]
    concerns: List[SkinIssueScore]


class CosmeticBrief(BaseModel):
    cosmetic_id: int
    product_name: str
    photo: str

    class Config:
        from_attributes = True


class CareHistoryItem(BaseModel):
    care_id: int
    step: int
    period: str
    start_usage: datetime
    cosmetic: CosmeticBrief

    class Config:
        from_attributes = True


class AnalyseHistoryItem(BaseModel):
    analyse_id: int
    created_at: datetime
    overall_score: int
    skin_type_ml: str
    selected_skin_conditions: List[str]
    ml_result: dict
    care: List[CareHistoryItem]

    class Config:
        from_attributes = True


class UserHistoryResponse(BaseModel):
    analyses: List[AnalyseHistoryItem]


class SkinRatingRequest(BaseModel):
    rating: int = Field(..., ge=1, le=10, description="Оценка кожи от 1 до 10")
