from typing import List
from fastapi import APIRouter, BackgroundTasks, HTTPException
from src.core.i18n import CurrentLang
from src.database.depends import DBSession
from src.features.articles.articles_parser import run_article_scraping as run_articles
from src.features.articles.model import ArticleResponse
from src.features.articles.service import get_random_feed_service

articleRouter = APIRouter(prefix="/articles", tags=["Articles"])


@articleRouter.post("/run/articles")
async def trigger_article_parser(background_tasks: BackgroundTasks):
    """
    Запускает парсинг в фоновом режиме.
    """
    try:
        background_tasks.add_task(run_articles)
        return {
            "status": "success",
            "message": "Articles scraping started in background.",
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@articleRouter.get("/random", response_model=List[ArticleResponse])
async def get_random_articles_feed(db: DBSession, lang: CurrentLang):
    """
    Возвращает 5 случайных статей.
    """
    return await get_random_feed_service(db, lang)
