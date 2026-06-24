from datetime import date
from sqlalchemy import Integer, String, Date, Boolean
from sqlalchemy.orm import Mapped
from sqlalchemy.orm import mapped_column
from sqlalchemy.orm import relationship
from typing import List, Optional
from src.database.core import Base

# Таблица пользователей
class User(Base):
    __tablename__ = "users"

    user_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    username: Mapped[Optional[str]] = mapped_column(String(32), index=True, unique=True)
    user_photo: Mapped[str] = mapped_column(String(200))
    email: Mapped[str] = mapped_column(String(250), index=True)
    password: Mapped[str] = mapped_column(String(250))
    birth_date: Mapped[Optional[date]] = mapped_column(Date, nullable=True)
    sex: Mapped[Optional[str]] = mapped_column(String(32), index=True, nullable=True)
    active: Mapped[bool] = mapped_column(Boolean, index=True, default=False)
    verified: Mapped[bool] = mapped_column(Boolean, index=True, default=False)

    @property
    def age(self) -> Optional[int]:
        if not self.birth_date:
            return None
        today = date.today()
        return today.year - self.birth_date.year - (
            (today.month, today.day) < (self.birth_date.month, self.birth_date.day)
        )

    progress_info: Mapped[List["Progress"]] = relationship(
        back_populates="user",
        cascade="all, delete-orphan"
    )

    recommendations: Mapped[List["Recommendation"]] = relationship(
        back_populates="user",
        cascade="all, delete-orphan"
    )
    likes: Mapped[List["Like"]] = relationship(
        back_populates="user",
        cascade="all, delete-orphan"
    )
    activity: Mapped[List["UserActivity"]] = relationship(
        back_populates="user",
        cascade="all, delete-orphan"
    )
    token: Mapped[Optional["Token"]] = relationship(
        back_populates="user",
        uselist=False,
        cascade="all, delete-orphan"
    )
    analyses: Mapped[List["Analyse"]] = relationship(
        back_populates="user",
        cascade="all, delete-orphan"
    )
    care: Mapped[List["Care"]] = relationship(
        back_populates="user",
        cascade="all, delete-orphan"
    )

    reviews: Mapped[List["Review"]] = relationship(
        "Review",
        back_populates="user",
        cascade="all, delete-orphan"
    )

    routine_logs: Mapped[List["RoutineLog"]] = relationship(
        "RoutineLog",
        back_populates="user",
        cascade="all, delete-orphan"
    )

    user_cosmetics: Mapped[List["UserCosmetic"]] = relationship(
        "UserCosmetic",
        back_populates="user",
        cascade="all, delete-orphan",
    )
