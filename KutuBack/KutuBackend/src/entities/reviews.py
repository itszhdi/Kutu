from typing import Optional
from sqlalchemy import Integer, String, TEXT, DateTime, ForeignKey
from sqlalchemy.dialects.postgresql import JSONB
from sqlalchemy.orm import Mapped, mapped_column, relationship
from src.database.core import Base
from src.entities.mixins import CosmeticRelationMixin
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from src.entities import User


class Review(CosmeticRelationMixin, Base):
    __tablename__ = "reviews"
    _cosmetic_back_populates = "reviews"

    review_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    user_id: Mapped[Optional[int]] = mapped_column(ForeignKey("users.user_id"), nullable=True, index=True)
    user: Mapped[Optional["User"]] = relationship("User", back_populates="reviews")
    username: Mapped[Optional[str]] = mapped_column(String(100), index=True)

    mark: Mapped[int] = mapped_column(Integer, index=True)

    review: Mapped[str] = mapped_column(TEXT, index=True)
    review_en: Mapped[Optional[str]] = mapped_column(TEXT)
    review_kk: Mapped[Optional[str]] = mapped_column(TEXT)

    review_date: Mapped[DateTime] = mapped_column(DateTime, nullable=True)
    photos: Mapped[Optional[dict]] = mapped_column(JSONB)

    @property
    def cosmetic_name(self) -> str | None:
        if not self.cosmetic:
            return None
        return self.cosmetic.product_name