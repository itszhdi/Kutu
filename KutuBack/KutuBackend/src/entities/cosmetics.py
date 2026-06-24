from sqlalchemy import Integer, String, ForeignKey, TEXT
from sqlalchemy.orm import relationship
from src.database.core import Base
from sqlalchemy.orm import Mapped
from typing import List, Optional
from sqlalchemy.orm import mapped_column


class Cosmetics(Base):
    __tablename__ = "cosmetics"

    cosmetic_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)

    # Product Name
    product_name: Mapped[str] = mapped_column(String(150), index=True)
    product_name_en: Mapped[Optional[str]] = mapped_column(String(150))
    product_name_kk: Mapped[Optional[str]] = mapped_column(String(150))

    # Composition
    composition: Mapped[Optional[str]] = mapped_column(TEXT, index=True)
    composition_en: Mapped[Optional[str]] = mapped_column(TEXT)
    composition_kk: Mapped[Optional[str]] = mapped_column(TEXT)

    # Description
    description: Mapped[Optional[str]] = mapped_column(TEXT, index=True)
    description_en: Mapped[Optional[str]] = mapped_column(TEXT)
    description_kk: Mapped[Optional[str]] = mapped_column(TEXT)

    # Usage
    usage: Mapped[Optional[str]] = mapped_column(TEXT, index=True)
    usage_en: Mapped[Optional[str]] = mapped_column(TEXT)
    usage_kk: Mapped[Optional[str]] = mapped_column(TEXT)

    # Purpose
    purpose: Mapped[Optional[str]] = mapped_column(String(250), index=True)
    purpose_en: Mapped[Optional[str]] = mapped_column(String(250))
    purpose_kk: Mapped[Optional[str]] = mapped_column(String(250))

    price: Mapped[int] = mapped_column(Integer, index=True)
    volume: Mapped[Optional[int]] = mapped_column(Integer, index=True)
    age: Mapped[Optional[int]] = mapped_column(Integer, index=True)
    photo: Mapped[str] = mapped_column(String(150), index=True)

    category_id: Mapped[Optional[int]] = mapped_column(ForeignKey("categories.category_id"))
    type_id: Mapped[Optional[int]] = mapped_column(ForeignKey("types.type_id"))
    brand_id: Mapped[int] = mapped_column(ForeignKey("brands.brand_id"))

    category: Mapped["Category"] = relationship(back_populates="cosmetics")
    type: Mapped["Type"] = relationship(back_populates="cosmetics")
    brand: Mapped["Brand"] = relationship(back_populates="cosmetics")

    likes: Mapped[List["Like"]] = relationship(back_populates="cosmetic", cascade="all, delete-orphan")
    where_to_buy: Mapped[List["WhereToBuy"]] = relationship(back_populates="cosmetic", cascade="all, delete-orphan")
    activity: Mapped[List["UserActivity"]] = relationship(back_populates="cosmetic", cascade="all, delete-orphan")
    reviews: Mapped[List["Review"]] = relationship(back_populates="cosmetic", cascade="all, delete-orphan")
    care_items: Mapped[List["Care"]] = relationship(back_populates="cosmetic", cascade="all, delete-orphan")
    recommendations: Mapped[List["Recommendation"]] = relationship(back_populates="cosmetic", cascade="all, delete-orphan")

    skin_types: Mapped[List["SkinType"]] = relationship(
        secondary="cosmetic_skin_association",
        back_populates="cosmetics"
    )

