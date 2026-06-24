from typing import Optional, Dict
from datetime import datetime
from pydantic import BaseModel


class ArticleResponse(BaseModel):
    article_id: int
    article_name: str
    article_text: str
    article_date: Optional[datetime] = None
    photos: Optional[Dict] = None

    model_config = {"from_attributes": True}
