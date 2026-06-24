from sqlalchemy import Integer, Date, Boolean, String, ForeignKey, UniqueConstraint
from sqlalchemy.orm import Mapped, mapped_column, relationship
from datetime import date
from src.database.core import Base
from src.entities.mixins import UserMixin


class RoutineLog(UserMixin, Base):
    __tablename__ = "routine_logs"

    _user_back_populates = "routine_logs"
    _user_id_unique = False

    __table_args__ = (
        UniqueConstraint(
            'user_id', 'care_id', 'date', 'period',
            name='_user_care_date_period_uc'
        ),
    )

    log_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    care_id: Mapped[int] = mapped_column(
        ForeignKey("care.care_id", ondelete="CASCADE"),
        index=True
    )
    date: Mapped[date] = mapped_column(Date, index=True)
    period: Mapped[str] = mapped_column(String(10), index=True)
    is_completed: Mapped[bool] = mapped_column(Boolean, default=False)

    care_item: Mapped["Care"] = relationship(back_populates="logs")