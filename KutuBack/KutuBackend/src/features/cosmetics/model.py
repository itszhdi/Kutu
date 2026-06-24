from typing import Optional, Any, List
from pydantic import BaseModel, field_validator, model_validator


class SkinTypesModel(BaseModel):
    skin_id: int
    skin_name: str


class BrandModel(BaseModel):
    brand_id: int
    brand_name: str


class BrandDetailModel(BaseModel):
    brand_id: int
    brand_name: str
    country: str
    address: Optional[str] = None
    description: Optional[str] = None

    class Config:
        from_attributes = True


class ProductModel(BaseModel):
    cosmetic_id: int
    product_name: str
    composition: Optional[str] = None
    description: Optional[str] = None
    usage: Optional[str] = None
    purpose: Optional[str] = None
    price: int
    volume: Optional[int] = None
    age: Optional[int] = None
    photo: str

    rating: float = 0.0

    category: Optional[str] = None
    type: Optional[str] = None
    brand: str
    brand_id: int
    brand_country: Optional[str] = None

    class Config:
        from_attributes = True

    @model_validator(mode="before")
    @classmethod
    def inject_brand_country(cls, data: Any) -> Any:
        if hasattr(data, "brand") and hasattr(data.brand, "country"):
            setattr(data, "brand_country", data.brand.country)
        return data

    @field_validator("brand", mode="before")
    @classmethod
    def extract_brand_name(cls, v: Any) -> str:
        if hasattr(v, "brand_name"):
            return v.brand_name
        return str(v)

    @field_validator("category", mode="before")
    @classmethod
    def extract_category_name(cls, v: Any) -> Optional[str]:
        if hasattr(v, "category_name"):
            return v.category_name
        return str(v) if v else None

    @field_validator("type", mode="before")
    @classmethod
    def extract_type_name(cls, v: Any) -> Optional[str]:
        if hasattr(v, "type_name"):
            return v.type_name
        return str(v) if v else None


class FilterParams(BaseModel):
    brands: Optional[List[str]] = None
    categories: Optional[List[str]] = None
    types: Optional[List[str]] = None
    skin_types: Optional[List[str]] = None

    purpose: Optional[str] = None
    age: Optional[int] = None

    min_price: Optional[float] = None
    max_price: Optional[float] = None

    rating: Optional[float] = None
    is_popular: bool = False


class CategoryModel(BaseModel):
    category_id: int
    category_name: str


class TypeModel(BaseModel):
    type_id: int
    type_name: str


class WhereToBuyResponse(BaseModel):
    shop_id: int
    shop_name: str
    link: str
    cosmetic_id: int

    class Config:
        from_attributes = True
