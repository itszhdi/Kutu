"""add ON DELETE CASCADE to cosmetic_skin_association.cosmetic_id

Revision ID: c8f2d4e6a910
Revises: b7e3a1c9f042
Create Date: 2026-05-05 13:00:00.000000

"""

from typing import Sequence, Union

from alembic import op


revision: str = "c8f2d4e6a910"
down_revision: Union[str, None] = "b7e3a1c9f042"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    op.drop_constraint(
        "cosmetic_skin_association_cosmetic_id_fkey",
        "cosmetic_skin_association",
        type_="foreignkey",
    )
    op.create_foreign_key(
        "cosmetic_skin_association_cosmetic_id_fkey",
        "cosmetic_skin_association",
        "cosmetics",
        ["cosmetic_id"],
        ["cosmetic_id"],
        ondelete="CASCADE",
    )


def downgrade() -> None:
    op.drop_constraint(
        "cosmetic_skin_association_cosmetic_id_fkey",
        "cosmetic_skin_association",
        type_="foreignkey",
    )
    op.create_foreign_key(
        "cosmetic_skin_association_cosmetic_id_fkey",
        "cosmetic_skin_association",
        "cosmetics",
        ["cosmetic_id"],
        ["cosmetic_id"],
    )
