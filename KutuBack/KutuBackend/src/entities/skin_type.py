from sqlalchemy import Integer, String, ForeignKey
from sqlalchemy.orm import Mapped, relationship
from sqlalchemy.orm import mapped_column
from src.database.core import Base
from typing import List, Optional


class SkinType(Base):
    __tablename__ = "skin_types"

    skin_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)

    # Skin Name
    skin_name: Mapped[str] = mapped_column(String(60), index=True)
    skin_name_en: Mapped[Optional[str]] = mapped_column(String(60))
    skin_name_kk: Mapped[Optional[str]] = mapped_column(String(60))
    skin_photo: Mapped[Optional[str]] = mapped_column(String(200))

    analyses: Mapped[List["Analyse"]] = relationship(
        secondary="analyse_skin_association",
        back_populates="skin_conditions"
    )

    cosmetics: Mapped[List["Cosmetics"]] = relationship(
        secondary="cosmetic_skin_association",
        back_populates="skin_types"
    )

# ==================== Промежуточные таблицы ==========================

# Many-to-many для анализа
class AnalyseSkinAssociation(Base):
    __tablename__ = "analyse_skin_association"

    association_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    analyse_id: Mapped[int] = mapped_column(ForeignKey("analyses.analyse_id"))
    skin_id: Mapped[int] = mapped_column(ForeignKey("skin_types.skin_id"))

# Many-to-many для косметики
class CosmeticSkinAssociation(Base):
    __tablename__ = "cosmetic_skin_association"

    association_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    cosmetic_id: Mapped[int] =  mapped_column(ForeignKey("cosmetics.cosmetic_id", ondelete="CASCADE"))
    skin_id: Mapped[int] =  mapped_column(ForeignKey("skin_types.skin_id"))