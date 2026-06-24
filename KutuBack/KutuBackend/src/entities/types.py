from typing import Optional

from sqlalchemy import Integer, String
from sqlalchemy.orm import Mapped
from sqlalchemy.orm import mapped_column
from src.database.core import Base
from src.entities.mixins import HasCosmeticsMixin


class Type(HasCosmeticsMixin, Base):
    __tablename__ = "types"
    _cosmetic_back_populates = "type"

    type_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)

    # Type Name
    type_name: Mapped[str] = mapped_column(String, unique=True, index=True)
    type_name_en: Mapped[Optional[str]] = mapped_column(String)
    type_name_kk: Mapped[Optional[str]] = mapped_column(String)