from typing import List, Optional, TYPE_CHECKING

from sqlalchemy import Integer, DateTime, func, String, CheckConstraint, ForeignKey
from sqlalchemy.orm import Mapped, relationship, mapped_column
from src.database.core import Base
from src.entities.mixins import UserMixin

if TYPE_CHECKING:
    from src.entities.cosmetics import Cosmetics
    from src.entities.user_cosmetics import UserCosmetic
    from src.entities.routine_log import RoutineLog


# Таблица выбранной косметики
class Care(UserMixin, Base):
    __tablename__ = "care"

    __table_args__ = (
        CheckConstraint(
            "(cosmetic_id IS NOT NULL AND user_cosmetic_id IS NULL) OR "
            "(cosmetic_id IS NULL AND user_cosmetic_id IS NOT NULL)",
            name="ck_care_exactly_one_cosmetic",
        ),
    )

    _user_back_populates = "care"
    _user_id_unique = False

    care_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    step: Mapped[int] = mapped_column(Integer, index=True)
    start_usage: Mapped[DateTime] = mapped_column(DateTime, server_default=func.now())
    period: Mapped[str] = mapped_column(String(20), default="both")

    cosmetic_id: Mapped[Optional[int]] = mapped_column(
        ForeignKey("cosmetics.cosmetic_id"), index=True, nullable=True
    )
    cosmetic: Mapped[Optional["Cosmetics"]] = relationship(
        "Cosmetics", back_populates="care_items"
    )

    user_cosmetic_id: Mapped[Optional[int]] = mapped_column(
        ForeignKey("user_cosmetics.user_cosmetic_id", ondelete="CASCADE"),
        index=True,
        nullable=True,
    )
    user_cosmetic: Mapped[Optional["UserCosmetic"]] = relationship(
        "UserCosmetic", back_populates="care_items"
    )

    logs: Mapped[List["RoutineLog"]] = relationship(
        "RoutineLog",
        back_populates="care_item",
        cascade="all, delete-orphan",
    )
