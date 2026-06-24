from sqlalchemy import Integer, TEXT, String
from sqlalchemy.orm import Mapped
from sqlalchemy.orm import mapped_column
from src.database.core import Base
from typing import Optional
from src.entities.mixins import HasCosmeticsMixin


class Category(HasCosmeticsMixin, Base):
    __tablename__ = "categories"
    _cosmetic_back_populates = "category"

    category_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)

    # Name
    category_name: Mapped[str] = mapped_column(String, index=True)
    category_name_en: Mapped[Optional[str]] = mapped_column(String)
    category_name_kk: Mapped[Optional[str]] = mapped_column(String)

    # Description
    description: Mapped[Optional[str]] = mapped_column(TEXT)
    description_en: Mapped[Optional[str]] = mapped_column(TEXT)
    description_kk: Mapped[Optional[str]] = mapped_column(TEXT)