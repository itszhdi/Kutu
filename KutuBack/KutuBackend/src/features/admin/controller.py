from datetime import datetime

from fastapi import APIRouter, Depends, BackgroundTasks, File, UploadFile
from typing import List
from src.database.depends import DBSession
from src.entities import Admin, User, Brand, Cosmetics, Review, Type, Article, LegalPolicy
import src.features.admin.models as dto
import src.features.admin.service as service
from src.features.admin import auth_service
from src.features.admin.auth_service import get_current_admin
from src.core.i18n.language import CurrentLang
from src.features.reviews.service import _localize_reviews

adminAuthRouter = APIRouter(prefix="/admin", tags=["Administrator"])

adminRouter = APIRouter(
    prefix="/admin", tags=["Administrator"], dependencies=[Depends(get_current_admin)]
)


@adminRouter.get("/me", response_model=dto.AdminMeResponse)
async def get_me(admin: Admin = Depends(get_current_admin)):
    return admin


@adminRouter.put("/me/name", response_model=dto.AdminMeResponse)
async def update_admin_name(
    data: dto.UpdateAdminName, db: DBSession, admin: Admin = Depends(get_current_admin)
):
    return await service.update_admin_name_service(admin, data, db)


@adminRouter.put("/me/email", response_model=dto.AdminMeResponse)
async def update_admin_email(
    data: dto.UpdateAdminEmail, db: DBSession, admin: Admin = Depends(get_current_admin)
):
    return await service.update_admin_email_service(admin, data, db)


@adminRouter.post("/me/verify-email", response_model=dto.AdminMeResponse)
async def verify_admin_email(
    data: dto.VerifyAdminEmail, db: DBSession, admin: Admin = Depends(get_current_admin)
):
    return await service.verify_admin_email_service(admin, data, db)


@adminRouter.put("/me/password", response_model=dto.SuccessResponse)
async def change_admin_password(
    data: dto.ChangeAdminPassword, db: DBSession, admin: Admin = Depends(get_current_admin)
):
    return await service.change_admin_password_service(admin, data, db)


@adminAuthRouter.post("/sign-up", response_model=dto.SuccessResponse)
async def admin_sign_up(data: dto.AdminRegister, db: DBSession):
    return await auth_service.register_admin_service(data, db)


@adminAuthRouter.post("/sign-in", response_model=dto.AdminTokenResponse)
async def admin_sign_in(data: dto.AdminLogin, db: DBSession):
    return await auth_service.login_admin_service(data, db)


# --- BRANDS ---
@adminRouter.get("/brands", response_model=List[dto.BrandResponse])
async def get_brands(db: DBSession):
    return await service.perform_crud(db, Brand, "get_all")


@adminRouter.post("/brands", response_model=dto.BrandResponse)
async def add_brand(data: dto.BrandCreate, db: DBSession):
    return await service.perform_crud(db, Brand, "create", data=data.model_dump())


@adminRouter.put("/brands/{brand_id}", response_model=dto.BrandResponse)
async def update_brand(brand_id: int, data: dto.BrandCreate, db: DBSession):
    return await service.perform_crud(
        db, Brand, "update", obj_id=brand_id, data=data.model_dump()
    )


@adminRouter.delete("/brands/{brand_id}")
async def delete_brand(brand_id: int, db: DBSession):
    return await service.perform_crud(db, Brand, "delete", obj_id=brand_id)


# --- COSMETICS ---
@adminRouter.get("/cosmetics", response_model=List[dto.CosmeticResponse])
async def get_cosmetics(db: DBSession):
    return await service.perform_crud(db, Cosmetics, "get_all")


@adminRouter.post("/cosmetics", response_model=dto.CosmeticResponse)
async def add_cosmetic(data: dto.CosmeticCreate, db: DBSession):
    return await service.perform_crud(db, Cosmetics, "create", data=data.model_dump())


@adminRouter.post("/cosmetics/bulk", response_model=dto.BulkImportResponse)
async def bulk_import_cosmetics(products: List[dto.CosmeticCreate], db: DBSession):
    items = [p.model_dump() for p in products]
    return await service.bulk_import_cosmetics(db, items)


@adminRouter.put("/cosmetics/{cosmetic_id}", response_model=dto.CosmeticResponse)
async def update_cosmetic(cosmetic_id: int, data: dto.CosmeticUpdate, db: DBSession):
    return await service.update_cosmetic(db, cosmetic_id, data)


@adminRouter.post("/cosmetics/{cosmetic_id}/photo", response_model=dto.CosmeticResponse)
async def upload_cosmetic_photo(
    cosmetic_id: int, db: DBSession, file: UploadFile = File(...)
):
    return await service.update_cosmetic_photo_service(db, cosmetic_id, file)


@adminRouter.delete("/cosmetics/{cosmetic_id}")
async def delete_cosmetic(cosmetic_id: int, db: DBSession):
    return await service.perform_crud(db, Cosmetics, "delete", obj_id=cosmetic_id)


# --- USERS ---
@adminRouter.get("/users", response_model=List[dto.UserResponse])
async def get_users(db: DBSession):
    return await service.perform_crud(db, User, "get_all")


@adminRouter.get("/users/{user_id}/activity", response_model=dto.UserActivityResponse)
async def get_user_activity(user_id: int, db: DBSession, lang: CurrentLang):
    return await service.get_user_activity(db, user_id, lang)


@adminRouter.put("/users/block/{user_id}", response_model=dto.SuccessResponse)
async def block_unblock_user(user_id: int, db: DBSession):
    return await service.toggle_user_block(db, user_id)


@adminRouter.delete("/users/{user_id}")
async def delete_user(user_id: int, db: DBSession):
    return await service.perform_crud(db, User, "delete", obj_id=user_id)


# --- REVIEWS ---
@adminRouter.get("/reviews", response_model=List[dto.ReviewResponse])
async def get_reviews(db: DBSession, lang: CurrentLang):
    reviews = await service.perform_crud(db, Review, "get_all")
    await _localize_reviews(db, reviews, lang)
    return reviews


@adminRouter.delete("/reviews/{review_id}")
async def delete_review(review_id: int, db: DBSession):
    return await service.perform_crud(db, Review, "delete", obj_id=review_id)


# --- ARTICLES ---
@adminRouter.get("/articles", response_model=List[dto.ArticleResponse])
async def get_articles(db: DBSession):
    return await service.perform_crud(db, Article, "get_all")


@adminRouter.post("/articles", response_model=dto.ArticleResponse)
async def add_article(data: dto.ArticleCreate, db: DBSession):
    return await service.perform_crud(db, Article, "create", data=data.model_dump())


@adminRouter.put("/articles/{article_id}", response_model=dto.ArticleResponse)
async def update_article(article_id: int, data: dto.ArticleUpdate, db: DBSession):
    return await service.update_article(db, article_id, data)


# --- TYPES ---
@adminRouter.get("/types", response_model=List[dto.TypeResponse])
async def get_types(db: DBSession):
    return await service.perform_crud(db, Type, "get_all")


@adminRouter.post("/types", response_model=dto.TypeResponse)
async def add_type(data: dto.TypeCreate, db: DBSession):
    return await service.perform_crud(db, Type, "create", data=data.model_dump())


# --- LEGAL POLICIES ---
@adminRouter.get("/policies", response_model=List[dto.LegalPolicyResponse])
async def get_policies(db: DBSession):
    return await service.perform_crud(db, LegalPolicy, "get_all")


@adminRouter.put("/policies/{policy_id}", response_model=dto.LegalPolicyResponse)
async def update_policy(policy_id: int, data: dto.LegalPolicyUpdate, db: DBSession):
    update_data = data.model_dump()
    update_data["last_updated"] = datetime.utcnow()
    return await service.perform_crud(
        db, LegalPolicy, "update", obj_id=policy_id, data=update_data
    )


# --- SHOP INTEGRATION ---
@adminRouter.get("/shops", response_model=List[dto.ShopInfo])
async def get_shops(db: DBSession, lang: CurrentLang):
    return await service.get_all_shops(db, lang)


@adminRouter.post("/shops/{shop_key}/photo")
async def upload_shop_photo(shop_key: str, file: UploadFile = File(...)):
    return await service.upload_shop_photo_service(shop_key, file)


@adminRouter.post("/shops/{shop_key}/import", response_model=dto.ImportJobStart)
async def start_shop_import(shop_key: str, db: DBSession, background_tasks: BackgroundTasks):
    return await service.start_shop_import(shop_key, background_tasks, db)


@adminRouter.get("/shops/import/{job_id}", response_model=dto.ImportJobStatus)
async def get_import_status(job_id: str):
    return service.get_import_status(job_id)
