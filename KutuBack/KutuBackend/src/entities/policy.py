from sqlalchemy import Integer, String, TEXT, DateTime, func, UniqueConstraint
from sqlalchemy.orm import Mapped
from sqlalchemy.orm import mapped_column
from src.database.core import Base


class LegalPolicy(Base):
    __tablename__ = 'legal_policies'

    legal_policies_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    language: Mapped[str] = mapped_column(String)
    content: Mapped[str] = mapped_column(TEXT)

    last_updated: Mapped[DateTime] = mapped_column(DateTime, server_default=func.now())

    __table_args__ = (
        UniqueConstraint('language'),
    )

    def __repr__(self):
        return f"<LegalPolicy(type='{self.legal_policies_id}', lang='{self.language}')>"
