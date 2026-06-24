from sqlalchemy import ForeignKey
from sqlalchemy.orm import declared_attr, Mapped, relationship, mapped_column
from typing import List, TYPE_CHECKING

if TYPE_CHECKING:
    from src.entities import Cosmetics, User

class UserMixin:
    _user_back_populates:  str | None = None
    _user_id_unique: bool = True

    @declared_attr
    def user_id(cls) -> Mapped[int]:
        return mapped_column(
            ForeignKey("users.user_id", ondelete="CASCADE"),
            unique=cls._user_id_unique
        )

    @declared_attr
    def user(cls) -> Mapped["User"]:
        return relationship(
            "User",
            back_populates=cls._user_back_populates,
            passive_deletes=True
        )

class HasCosmeticsMixin:
    _cosmetic_back_populates: str | None = None

    @declared_attr
    def cosmetics(cls) -> Mapped[List["Cosmetics"]]:
        return relationship("Cosmetics", back_populates=cls._cosmetic_back_populates)


class CosmeticRelationMixin:
    _cosmetic_back_populates: str | None = None

    @declared_attr
    def cosmetic_id(cls) -> Mapped[int]:
        return mapped_column(
            ForeignKey("cosmetics.cosmetic_id", ondelete="CASCADE"),
            index=True
        )

    @declared_attr
    def cosmetic(cls) -> Mapped["Cosmetics"]:
        return relationship(
            "Cosmetics",
            back_populates=cls._cosmetic_back_populates,
            passive_deletes=True
        )