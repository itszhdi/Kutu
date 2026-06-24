from sqlalchemy import Integer, String, DateTime, ForeignKey, func
from sqlalchemy.orm import Mapped, mapped_column
from src.database.core import Base
from src.entities.mixins import CosmeticRelationMixin, UserMixin


class UserActivity(UserMixin, CosmeticRelationMixin,Base):
    __tablename__ = "user_activities"

    _user_back_populates = "activity"
    _user_id_unique = False
    _cosmetic_back_populates = "activity"

    activity_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    action_type: Mapped[str] = mapped_column(String(50), index=True)
    created_at: Mapped[DateTime] = mapped_column(DateTime, server_default=func.now())