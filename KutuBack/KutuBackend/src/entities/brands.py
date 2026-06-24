from sqlalchemy import Integer, TEXT, String
from sqlalchemy.orm import Mapped
from sqlalchemy.orm import mapped_column
from typing import Optional
from src.database.core import Base
from src.entities.mixins import HasCosmeticsMixin


class Brand(HasCosmeticsMixin, Base):
    __tablename__ = "brands"
    _cosmetic_back_populates = "brand"

    brand_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)

    brand_name: Mapped[str] = mapped_column(String, unique=True, index=True)

    # Address
    address: Mapped[Optional[str]] = mapped_column(String, index=True)
    address_en: Mapped[Optional[str]] = mapped_column(String)
    address_kk: Mapped[Optional[str]] = mapped_column(String)

    # Country
    country: Mapped[str] = mapped_column(String, index=True)
    country_en: Mapped[Optional[str]] = mapped_column(String)
    country_kk: Mapped[Optional[str]] = mapped_column(String)

    # Description
    description: Mapped[Optional[str]] = mapped_column(TEXT, index=True)
    description_en: Mapped[Optional[str]] = mapped_column(TEXT)
    description_kk: Mapped[Optional[str]] = mapped_column(TEXT)