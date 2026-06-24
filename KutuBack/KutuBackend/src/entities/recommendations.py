from sqlalchemy import Integer, DateTime
from sqlalchemy.orm import Mapped
from sqlalchemy.orm import mapped_column
from sqlalchemy import func
from src.database.core import Base
from src.entities.mixins import UserMixin, CosmeticRelationMixin


# Таблица рекомендаций ухода
class Recommendation(UserMixin, CosmeticRelationMixin, Base):
    __tablename__ = "recommendations"

    _user_back_populates = "recommendations"
    _user_id_unique = False
    _cosmetic_back_populates = "recommendations"

    rec_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    time: Mapped[DateTime] = mapped_column(DateTime, server_default=func.now())