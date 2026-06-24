from typing import Optional, List, TYPE_CHECKING
from sqlalchemy import Integer, String, TEXT, ForeignKey, DateTime, func
from sqlalchemy.orm import Mapped, mapped_column, relationship
from src.database.core import Base
from src.entities.mixins import UserMixin

if TYPE_CHECKING:
    from src.entities.users import User
    from src.entities.category import Category
    from src.entities.types import Type
    from src.entities.care import Care


class UserCosmetic(UserMixin, Base):
    __tablename__ = "user_cosmetics"

    _user_back_populates = "user_cosmetics"
    _user_id_unique = False

    user_cosmetic_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    product_name: Mapped[str] = mapped_column(String(150), index=True)
    composition: Mapped[Optional[str]] = mapped_column(TEXT)
    brand: Mapped[Optional[str]] = mapped_column(String(150))
    photo: Mapped[Optional[str]] = mapped_column(String(250))
    category_id: Mapped[Optional[int]] = mapped_column(
        ForeignKey("categories.category_id"), nullable=True
    )
    type_id: Mapped[Optional[int]] = mapped_column(
        ForeignKey("types.type_id"), nullable=True
    )
    created_at: Mapped[DateTime] = mapped_column(DateTime, server_default=func.now())
    category: Mapped[Optional["Category"]] = relationship("Category")
    type: Mapped[Optional["Type"]] = relationship("Type")

    care_items: Mapped[List["Care"]] = relationship("Care", back_populates="user_cosmetic")
