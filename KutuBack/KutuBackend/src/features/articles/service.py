import logging
from typing import List
from sqlalchemy.ext.asyncio import AsyncSession

from src.core.i18n import Language, localize_obj
from src.entities import Article
from src.features.articles.repository import get_random_articles_db

logger = logging.getLogger(__name__)

_ARTICLE_FIELDS = ("article_name", "article_text")


async def get_random_feed_service(
    session: AsyncSession, lang: Language = Language.RU
) -> List[Article]:
    logger.debug("Fetching random article feed (lang=%s)", lang.value)
    articles = await get_random_articles_db(session, limit=5)
    if lang != Language.RU:
        for article in articles:
            await localize_obj(session, article, _ARTICLE_FIELDS, lang)
    logger.info("Fetched %d random articles for feed", len(articles))
    return articles
