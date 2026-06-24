from pydantic import BaseModel
from typing import List
from src.features.cosmetics.model import ProductModel


class CategoryRecommendation(BaseModel):
    step_number: int
    category_name: str
    products: List[ProductModel]


class RecommendationResponse(BaseModel):
    status: str
    message: str


class UserRecommendations(BaseModel):
    recommendations: List[CategoryRecommendation]


class RecommendationCountriesResponse(BaseModel):
    countries: List[str]
