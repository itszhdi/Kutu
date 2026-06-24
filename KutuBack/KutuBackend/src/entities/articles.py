from typing import Optional
from sqlalchemy import Integer, String, TEXT, DateTime
from sqlalchemy.dialects.postgresql import JSONB
from sqlalchemy.orm import Mapped
from sqlalchemy.orm import mapped_column
from src.database.core import Base


class Article(Base):
    __tablename__ = "articles"

    article_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)

    # Name
    article_name: Mapped[str] = mapped_column(String(255), index=True)
    article_name_en: Mapped[Optional[str]] = mapped_column(String(255))
    article_name_kk: Mapped[Optional[str]] = mapped_column(String(255))

    # Text
    article_text: Mapped[str] = mapped_column(TEXT)
    article_text_en: Mapped[Optional[str]] = mapped_column(TEXT)
    article_text_kk: Mapped[Optional[str]] = mapped_column(TEXT)

    article_date: Mapped[DateTime] = mapped_column(DateTime, nullable=True)
    photos: Mapped[Optional[dict]] = mapped_column(JSONB)