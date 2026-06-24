from datetime import datetime
from sqlalchemy import Integer, String, DateTime
from sqlalchemy.orm import Mapped, mapped_column
from src.database.core import Base


class ShopSync(Base):
    __tablename__ = "shop_sync"

    id: Mapped[int] = mapped_column(Integer, primary_key=True)
    shop_key: Mapped[str] = mapped_column(String, unique=True, index=True, nullable=False)
    synced_at: Mapped[datetime] = mapped_column(DateTime, nullable=False, default=datetime.utcnow)
