from sqlalchemy import Integer
from sqlalchemy.orm import Mapped
from sqlalchemy.orm import mapped_column
from src.database.core import Base
from src.entities.mixins import UserMixin, CosmeticRelationMixin


# Таблица избранного
class Like(UserMixin, CosmeticRelationMixin, Base):
    __tablename__ = "likes"

    _user_back_populates = "likes"
    _user_id_unique = False
    _cosmetic_back_populates = "likes"

    like_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)