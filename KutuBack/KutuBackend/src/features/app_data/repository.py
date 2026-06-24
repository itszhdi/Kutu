from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession
from src.entities.policy import LegalPolicy
from typing import Optional
import logging

logger = logging.getLogger(__name__)


class PolicyRepository:
    def __init__(self, db: AsyncSession):
        self.db = db

    async def get_by_language(self, lang: str) -> Optional[LegalPolicy]:
        logger.debug("Fetching legal policy from DB for lang=%s", lang)
        try:
            stmt = select(LegalPolicy).where(LegalPolicy.language == lang)
            result = await self.db.execute(stmt)
            policy = result.scalar_one_or_none()
            if policy is None:
                logger.debug("No policy found in DB for lang=%s", lang)
            else:
                logger.debug("Policy found in DB for lang=%s", lang)
            return policy
        except Exception as e:
            logger.error("Error fetching policy from DB for lang=%s: %s", lang, str(e))
            await self.db.rollback()
            raise e
