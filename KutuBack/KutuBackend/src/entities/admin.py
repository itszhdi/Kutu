from datetime import datetime
from typing import Optional
from sqlalchemy import DateTime, Integer, String, Text
from sqlalchemy.orm import Mapped, mapped_column
from src.database.core import Base

class Admin(Base):
    __tablename__ = "admin"

    admin_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    name: Mapped[str] = mapped_column(String(100), index=True, unique=True)
    email: Mapped[str] = mapped_column(String(150), index=True)
    password: Mapped[str] = mapped_column(String(250), index=True)
    pending_email: Mapped[Optional[str]] = mapped_column(String(150), nullable=True)
    otp: Mapped[Optional[str]] = mapped_column(Text, nullable=True)
    otp_expiry: Mapped[Optional[datetime]] = mapped_column(DateTime, nullable=True)
