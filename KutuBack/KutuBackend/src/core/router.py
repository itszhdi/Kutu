from fastapi import APIRouter

from src.features.advices.controller import adviceRouter
from src.features.app_data.controller import appDataRouter
from src.features.articles.controller import articleRouter
from src.features.care.controller import careRouter
from src.features.likes.controller import likesRouter
from src.features.reviews.controller import reviewRouter
from src.features.statistics.controller import statisticsRouter
from src.features.users.controller import userRouter
from src.features.analyses.controller import analyseRouter
from src.features.cosmetics.controller import cosmeticRouter
from src.features.admin.controller import adminRouter, adminAuthRouter
from src.features.admin_analytics.controller import analyticsRouter
from src.features.recommendations.controller import recRouter
from src.features.auth.controller import authRouter
from src.features.user_cosmetics.controller import userCosmeticsRouter
from src.core.config import settings


main_router = APIRouter(prefix=settings.api_v1_prefix)

main_router.include_router(userRouter)
main_router.include_router(analyseRouter)
main_router.include_router(cosmeticRouter)
main_router.include_router(recRouter)
main_router.include_router(authRouter)
main_router.include_router(reviewRouter)
main_router.include_router(articleRouter)
main_router.include_router(adminAuthRouter)
main_router.include_router(adminRouter)
main_router.include_router(analyticsRouter)
main_router.include_router(appDataRouter)
main_router.include_router(careRouter)
main_router.include_router(adviceRouter)
main_router.include_router(likesRouter)
main_router.include_router(statisticsRouter)
main_router.include_router(userCosmeticsRouter)
