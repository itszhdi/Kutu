from sqlalchemy import Integer, String, DateTime, func
from sqlalchemy.orm import Mapped
from sqlalchemy.orm import mapped_column
from src.database.core import Base
from src.entities.mixins import UserMixin

# Таблица прогресса пользователя
class Progress(UserMixin,Base):
    __tablename__ = "progress"

    _user_back_populates = "progress_info"
    _user_id_unique = False

    progress_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    mark: Mapped[int] = mapped_column(Integer, index=True)
    time: Mapped[DateTime] = mapped_column(DateTime, server_default=func.now())




