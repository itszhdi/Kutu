"""admin profile fields

Revision ID: b7e3a1c9f042
Revises: 1449d9d89534
Create Date: 2026-05-05 12:00:00.000000

"""

from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa


revision: str = "b7e3a1c9f042"
down_revision: Union[str, None] = "1449d9d89534"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    op.add_column("admin", sa.Column("pending_email", sa.String(150), nullable=True))
    op.add_column("admin", sa.Column("otp", sa.Text, nullable=True))
    op.add_column("admin", sa.Column("otp_expiry", sa.DateTime, nullable=True))


def downgrade() -> None:
    op.drop_column("admin", "otp_expiry")
    op.drop_column("admin", "otp")
    op.drop_column("admin", "pending_email")
