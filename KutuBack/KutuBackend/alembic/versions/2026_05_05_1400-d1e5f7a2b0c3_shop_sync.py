"""create shop_sync table

Revision ID: d1e5f7a2b0c3
Revises: c8f2d4e6a910
Create Date: 2026-05-05 14:00:00.000000

"""

from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa


revision: str = "d1e5f7a2b0c3"
down_revision: Union[str, None] = "c8f2d4e6a910"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    op.create_table(
        "shop_sync",
        sa.Column("id", sa.Integer, primary_key=True),
        sa.Column("shop_key", sa.String, nullable=False, unique=True),
        sa.Column("synced_at", sa.DateTime, nullable=False),
    )
    op.create_index("ix_shop_sync_shop_key", "shop_sync", ["shop_key"])


def downgrade() -> None:
    op.drop_index("ix_shop_sync_shop_key", "shop_sync")
    op.drop_table("shop_sync")
