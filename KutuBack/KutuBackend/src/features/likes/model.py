from typing import List
from pydantic import BaseModel
from src.features.cosmetics.model import ProductModel


class LikeStatusResponse(BaseModel):
    is_liked: bool
    message: str | None = None


class UserLikesProductsResponse(BaseModel):
    products: List[ProductModel]
