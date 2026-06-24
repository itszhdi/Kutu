from fastapi import APIRouter, Depends
from src.core.i18n import CurrentLang
from src.database.depends import DBSession
from src.entities import User
from src.features.auth.service import get_current_user
from src.features.cosmetics.repository import track_product_view_repo
import src.features.cosmetics.service as service
import src.features.cosmetics.model as dto
from typing import List

cosmeticRouter = APIRouter(prefix="/cosmetics", tags=["Cosmetics feature"])


@cosmeticRouter.get("/all-skin-types", response_model=List[dto.SkinTypesModel])
async def get_skin_data(
    db: DBSession,
    lang: CurrentLang,
):
    return await service.get_all_skin_types(db, lang)


@cosmeticRouter.get("/all-brands", response_model=List[dto.BrandModel])
async def get_brand_data(
    db: DBSession,
    lang: CurrentLang,
):
    return await service.get_all_brands(db, lang)


@cosmeticRouter.get("/brand/{brand_id}", response_model=dto.BrandDetailModel)
async def get_brand_details_endpoint(
    db: DBSession, brand_id: int, lang: CurrentLang
) -> dto.BrandDetailModel:
    return await service.get_brand_details(db, brand_id, lang)


@cosmeticRouter.get(
    "/brand/{brand_id}/products", response_model=List[dto.ProductModel]
)
async def get_brand_products_endpoint(
    db: DBSession, brand_id: int, lang: CurrentLang
) -> List[dto.ProductModel]:
    return await service.get_brand_products(db, brand_id, lang)


@cosmeticRouter.get("/popular-products", response_model=List[dto.ProductModel])
async def get_popular_cosmetics(
    db: DBSession,
    lang: CurrentLang,
):
    return await service.get_cosmetics_by_users(db, lang)


@cosmeticRouter.get("/product/{cosmetic_id}", response_model=dto.ProductModel)
async def get_cosmetic_product_by_id(
    db: DBSession, cosmetic_id: int, lang: CurrentLang
) -> dto.ProductModel:
    return await service.get_cosmetic_by_id(db, cosmetic_id, lang)


@cosmeticRouter.get("/all-categories", response_model=List[dto.CategoryModel])
async def get_categories_data(db: DBSession, lang: CurrentLang):
    return await service.get_all_categories(db, lang)


@cosmeticRouter.get("/all-types", response_model=List[dto.TypeModel])
async def get_types_data(db: DBSession, lang: CurrentLang):
    return await service.get_all_product_types(db, lang)


@cosmeticRouter.post("/filter", response_model=List[dto.ProductModel])
async def filter_cosmetics_endpoint(
    filters: dto.FilterParams,
    db: DBSession,
    lang: CurrentLang,
):
    return await service.filter_products(db, filters, lang)


@cosmeticRouter.get("/top-products", response_model=List[dto.ProductModel])
async def get_top_10_products(db: DBSession, lang: CurrentLang):
    return await service.get_top_products(db, lang)


@cosmeticRouter.get("/{cosmetic_id}/similar", response_model=List[dto.ProductModel])
async def get_similar_cosmetics(cosmetic_id: int, db: DBSession, lang: CurrentLang):
    return await service.get_similar_products_service(db, cosmetic_id, lang)


@cosmeticRouter.get("/for-you", response_model=List[dto.ProductModel])
async def get_for_you_cosmetics(
    db: DBSession,
    lang: CurrentLang,
    current_user: User = Depends(get_current_user),
):
    return await service.get_for_you_products_service(db, current_user.user_id, lang)


@cosmeticRouter.post("/{cosmetic_id}/view")
async def track_product_view(
    cosmetic_id: int, db: DBSession, current_user: User = Depends(get_current_user)
):
    return await track_product_view_repo(cosmetic_id, db, current_user.user_id)


@cosmeticRouter.get("/{cosmetic_id}/shops", response_model=list[dto.WhereToBuyResponse])
async def get_where_to_buy(
    db: DBSession,
    cosmetic_id: int,
):
    return await service.get_shops(db, cosmetic_id)


@cosmeticRouter.get("/user-best", response_model=List[dto.ProductModel])
async def get_my_best_products(
    db: DBSession,
    lang: CurrentLang,
    current_user: User = Depends(get_current_user),
):
    return await service.get_user_best_products_service(db, current_user.user_id, lang)
