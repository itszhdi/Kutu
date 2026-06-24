"""Move sex and birth_date from analyses to users, remove unique constraint on analyses.user_id

Revision ID: a1b2c3d4e5f6
Revises: d554b4dab3b9
Create Date: 2026-04-07 12:00:00.000000

"""

from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa


# revision identifiers, used by Alembic.
revision: str = "a1b2c3d4e5f6"
down_revision: Union[str, None] = "d554b4dab3b9"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    """Upgrade schema."""
    # Add sex and birth_date columns to users table
    op.add_column("users", sa.Column("birth_date", sa.Date(), nullable=True))
    op.add_column("users", sa.Column("sex", sa.String(32), nullable=True))
    op.create_index(op.f("ix_users_sex"), "users", ["sex"], unique=False)

    # Migrate data: copy latest analyse's sex and birth_date to each user
    op.execute("""
        UPDATE users u
        SET sex = sub.sex,
            birth_date = sub.birth_date
        FROM (
            SELECT DISTINCT ON (user_id) user_id, sex, birth_date
            FROM analyses
            ORDER BY user_id, analyse_id DESC
        ) sub
        WHERE u.user_id = sub.user_id
    """)

    # Remove sex and birth_date columns from analyses table
    op.drop_index(op.f("ix_analyses_sex"), table_name="analyses")
    op.drop_column("analyses", "sex")
    op.drop_column("analyses", "birth_date")

    # Remove unique constraint on analyses.user_id to allow multiple records per user
    op.drop_constraint("analyses_user_id_key", "analyses", type_="unique")


def downgrade() -> None:
    """Downgrade schema."""
    # Re-add unique constraint on analyses.user_id
    op.create_unique_constraint("analyses_user_id_key", "analyses", ["user_id"])

    # Re-add sex and birth_date columns to analyses table
    op.add_column("analyses", sa.Column("birth_date", sa.Date(), nullable=True))
    op.add_column("analyses", sa.Column("sex", sa.String(32), nullable=True))
    op.create_index(op.f("ix_analyses_sex"), "analyses", ["sex"], unique=False)

    # Migrate data back: copy user's sex and birth_date to their analyses
    op.execute("""
        UPDATE analyses a
        SET sex = u.sex,
            birth_date = u.birth_date
        FROM users u
        WHERE a.user_id = u.user_id
    """)

    # Remove sex and birth_date columns from users table
    op.drop_index(op.f("ix_users_sex"), table_name="users")
    op.drop_column("users", "sex")
    op.drop_column("users", "birth_date")
