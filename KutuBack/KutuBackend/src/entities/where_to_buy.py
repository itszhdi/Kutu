from sqlalchemy import Integer, String
from sqlalchemy.orm import Mapped, mapped_column
from src.database.core import Base
from src.entities.mixins import CosmeticRelationMixin


# Таблица для ссылок магазинов
class WhereToBuy(CosmeticRelationMixin, Base):
    __tablename__ = "where_to_buy"

    _cosmetic_back_populates = "where_to_buy"

    shop_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    shop_name: Mapped[str] = mapped_column(String(255), index=True)
    link: Mapped[str] = mapped_column(String(255), index=True, unique=True)
