from pydantic import BaseModel, ConfigDict, Field, EmailStr
from typing import Optional
from datetime import datetime


class SuccessResponse(BaseModel):
    success: bool
    message: str


# --- BRANDS ---
class BrandBase(BaseModel):
    brand_name: str
    address: Optional[str] = None
    address_en: Optional[str] = None
    address_kk: Optional[str] = None
    country: str
    country_en: Optional[str] = None
    country_kk: Optional[str] = None
    description: Optional[str] = None
    description_en: Optional[str] = None
    description_kk: Optional[str] = None


class BrandCreate(BrandBase):
    pass


class BrandResponse(BrandBase):
    model_config = ConfigDict(from_attributes=True)
    brand_id: int


# --- TYPES ---
class TypeBase(BaseModel):
    type_name: str
    type_name_en: Optional[str] = None
    type_name_kk: Optional[str] = None


class TypeCreate(TypeBase):
    pass


class TypeResponse(TypeBase):
    model_config = ConfigDict(from_attributes=True)
    type_id: int


# --- COSMETICS ---
class CosmeticBase(BaseModel):
    product_name: str
    product_name_en: Optional[str] = None
    product_name_kk: Optional[str] = None
    composition: Optional[str] = None
    composition_en: Optional[str] = None
    composition_kk: Optional[str] = None
    description: Optional[str] = None
    description_en: Optional[str] = None
    description_kk: Optional[str] = None
    usage: Optional[str] = None
    usage_en: Optional[str] = None
    usage_kk: Optional[str] = None
    purpose: Optional[str] = None
    purpose_en: Optional[str] = None
    purpose_kk: Optional[str] = None
    price: int
    volume: Optional[int] = None
    age: Optional[int] = None
    photo: str
    category_id: Optional[int] = None
    type_id: Optional[int] = None
    brand_id: int


class CosmeticCreate(CosmeticBase):
    pass


class CosmeticResponse(CosmeticBase):
    model_config = ConfigDict(from_attributes=True)
    cosmetic_id: int


# --- REVIEWS ---
class ReviewResponse(BaseModel):
    model_config = ConfigDict(from_attributes=True)
    review_id: int
    user_id: Optional[int]
    username: Optional[str]
    mark: int
    review: str
    review_date: Optional[datetime]
    cosmetic_id: int


# --- USERS ---
class UserResponse(BaseModel):
    model_config = ConfigDict(from_attributes=True)
    user_id: int
    username: Optional[str]
    email: str
    active: bool
    verified: bool
    sex: str
    birth_date: Optional[datetime]


# --- ARTICLES ---
class ArticleBase(BaseModel):
    article_name: str
    article_name_en: Optional[str] = None
    article_name_kk: Optional[str] = None
    article_text: str
    article_text_en: Optional[str] = None
    article_text_kk: Optional[str] = None
    photos: Optional[dict] = None


class ArticleCreate(ArticleBase):
    pass


class ArticleResponse(ArticleBase):
    model_config = ConfigDict(from_attributes=True)
    article_id: int
    article_date: Optional[datetime]


# --- LEGAL POLICIES ---
class LegalPolicyBase(BaseModel):
    language: str
    content: str


class LegalPolicyCreate(LegalPolicyBase):
    pass


class LegalPolicyUpdate(BaseModel):
    content: str


class LegalPolicyResponse(LegalPolicyBase):
    model_config = ConfigDict(from_attributes=True)
    legal_policies_id: int
    last_updated: datetime


class AdminRegister(BaseModel):
    name: str = Field(..., min_length=2, max_length=100)
    email: EmailStr
    password: str = Field(..., min_length=8)


class AdminLogin(BaseModel):
    email: EmailStr
    password: str


class AdminTokenResponse(BaseModel):
    access_token: str
    token_type: str = "bearer"


class AdminMeResponse(BaseModel):
    model_config = ConfigDict(from_attributes=True)
    admin_id: int
    name: str
    email: str
    pending_email: Optional[str] = None


class UpdateAdminName(BaseModel):
    name: str = Field(..., min_length=2, max_length=100)


class UpdateAdminEmail(BaseModel):
    new_email: EmailStr


class VerifyAdminEmail(BaseModel):
    verification_code: str


class ChangeAdminPassword(BaseModel):
    old_password: str
    new_password: str = Field(..., min_length=8)
    confirm_password: str


class BulkImportResponse(BaseModel):
    success: bool
    message: str
    imported_count: int


# --- COSMETIC UPDATE ---
class CosmeticUpdate(BaseModel):
    product_name: Optional[str] = None
    product_name_en: Optional[str] = None
    product_name_kk: Optional[str] = None
    composition: Optional[str] = None
    composition_en: Optional[str] = None
    composition_kk: Optional[str] = None
    description: Optional[str] = None
    description_en: Optional[str] = None
    description_kk: Optional[str] = None
    usage: Optional[str] = None
    usage_en: Optional[str] = None
    usage_kk: Optional[str] = None
    purpose: Optional[str] = None
    purpose_en: Optional[str] = None
    purpose_kk: Optional[str] = None
    price: Optional[int] = None
    volume: Optional[int] = None
    age: Optional[int] = None
    photo: Optional[str] = None
    category_id: Optional[int] = None
    type_id: Optional[int] = None
    brand_id: Optional[int] = None


# --- ARTICLE UPDATE ---
class ArticleUpdate(BaseModel):
    article_name: Optional[str] = None
    article_name_en: Optional[str] = None
    article_name_kk: Optional[str] = None
    article_text: Optional[str] = None
    article_text_en: Optional[str] = None
    article_text_kk: Optional[str] = None
    photos: Optional[dict] = None


# --- USER ACTIVITY FEED ---
class ActivityFeedItem(BaseModel):
    kind: str
    timestamp: Optional[datetime] = None
    cosmetic_id: Optional[int] = None
    cosmetic_name: Optional[str] = None
    detail: str


class UserDetailResponse(UserResponse):
    likes_count: int = 0
    reviews_count: int = 0
    care_count: int = 0
    own_products_count: int = 0
    activities_count: int = 0


class UserActivityResponse(BaseModel):
    user: UserDetailResponse
    feed: list[ActivityFeedItem]


# --- SHOP INTEGRATION ---
class ShopInfo(BaseModel):
    shop_key: str
    display_name: str
    product_count: int
    photo: Optional[str] = None
    is_synchronized: bool = False


class ImportJobStart(BaseModel):
    job_id: str
    total: int


class ImportedItem(BaseModel):
    cosmetic_id: int
    name: str
    photo: Optional[str] = None


class ImportJobStatus(BaseModel):
    job_id: str
    status: str
    imported: int
    total: int
    percentage: int
    error: Optional[str] = None
    items: list[ImportedItem] = []
