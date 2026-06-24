from datetime import datetime
from sqlalchemy import Integer, TEXT, DateTime, func
from sqlalchemy.orm import Mapped
from sqlalchemy.orm import mapped_column
from typing import Optional, List
from sqlalchemy.orm import relationship
from sqlalchemy.dialects.postgresql import JSONB
from src.database.core import Base
from src.entities.mixins import UserMixin


# Таблица анализа кожи
class Analyse(UserMixin, Base):
    __tablename__ = "analyses"

    _user_back_populates = "analyses"
    _user_id_unique = False

    analyse_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    blip_caption: Mapped[str] = mapped_column(TEXT, index=True)
    user_comment: Mapped[Optional[str]] = mapped_column(TEXT, index=True)
    cosmetic_experience: Mapped[Optional[dict]] = mapped_column(JSONB)
    characteristics: Mapped[Optional[dict]] = mapped_column(JSONB)
    created_at: Mapped[datetime] = mapped_column(
        DateTime,
        server_default=func.now(),
        nullable=False
    )

    skin_conditions: Mapped[List["SkinType"]] = relationship(
        secondary="analyse_skin_association",
        back_populates="analyses"
    )