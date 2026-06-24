from sqlalchemy import Integer, String, DateTime, func, TEXT
from sqlalchemy.orm import Mapped
from sqlalchemy.orm import mapped_column
from src.database.core import Base
from src.entities.mixins import UserMixin


# Таблица токенов пользователей
class Token(UserMixin, Base):
    __tablename__ = "tokens"

    _user_back_populates = "token"
    _user_id_unique = True

    token_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    refresh_token: Mapped[str] = mapped_column(TEXT, index=True, nullable=True)
    password_reset_token: Mapped[str] = mapped_column(String(250), index=True, nullable=True)
    password_reset_token_expiry_date: Mapped[DateTime] = mapped_column(DateTime, server_default=func.now(), nullable=True)
    otp: Mapped[str] = mapped_column(TEXT, index=True, nullable=True)
    otp_expiry_date: Mapped[DateTime] = mapped_column(DateTime, server_default=func.now(), nullable=True)
