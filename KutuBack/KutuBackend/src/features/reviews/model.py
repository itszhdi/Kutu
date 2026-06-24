from typing import Optional, List, Dict, Any
from datetime import datetime
from pydantic import BaseModel, ConfigDict


class ReviewModel(BaseModel):
    review_id: int
    cosmetic_id: int
    cosmetic_name: Optional[str] = None
    user_id: Optional[int] = None
    username: Optional[str]
    mark: int
    review: str
    review_en: Optional[str] = None
    review_kk: Optional[str] = None
    review_date: Optional[datetime]
    photos: Optional[Dict[str, Any] | List[str]] = None

    model_config = ConfigDict(from_attributes=True)


class ReviewResponseModel(ReviewModel):
    pass
