"""Create tokens table and remove token columns from users

Revision ID: b2c3d4e5f6a7
Revises: a1b2c3d4e5f6
Create Date: 2026-04-07 13:00:00.000000

"""

from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa


# revision identifiers, used by Alembic.
revision: str = "b2c3d4e5f6a7"
down_revision: Union[str, None] = "a1b2c3d4e5f6"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    """Upgrade schema."""
    # Create tokens table
    op.create_table(
        "tokens",
        sa.Column("token_id", sa.Integer(), primary_key=True, autoincrement=True),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.user_id"), unique=True, nullable=False),
        sa.Column("refresh_token", sa.Text(), nullable=True, index=True),
        sa.Column("password_reset_token", sa.String(250), nullable=True, index=True),
        sa.Column("password_reset_token_expiry_date", sa.DateTime(), server_default=sa.text("now()"), nullable=True),
        sa.Column("otp", sa.Text(), nullable=True, index=True),
        sa.Column("otp_expiry_date", sa.DateTime(), server_default=sa.text("now()"), nullable=True),
    )

    # Migrate existing token data from users to tokens
    op.execute("""
        INSERT INTO tokens (user_id, refresh_token, password_reset_token,
                           password_reset_token_expiry_date, otp, otp_expiry_date)
        SELECT user_id, refresh_token, password_reset_token,
               password_reset_token_expiry_date, otp, otp_expiry_date
        FROM users
        WHERE refresh_token IS NOT NULL
           OR password_reset_token IS NOT NULL
           OR otp IS NOT NULL
    """)

    # Drop old token columns from users
    op.drop_index(op.f("ix_users_refresh_token"), table_name="users")
    op.drop_column("users", "refresh_token")
    op.drop_index(op.f("ix_users_password_reset_token"), table_name="users")
    op.drop_column("users", "password_reset_token")
    op.drop_column("users", "password_reset_token_expiry_date")
    op.drop_index(op.f("ix_users_otp"), table_name="users")
    op.drop_column("users", "otp")
    op.drop_column("users", "otp_expiry_date")


def downgrade() -> None:
    """Downgrade schema."""
    # Re-add token columns to users
    op.add_column("users", sa.Column("refresh_token", sa.Text(), nullable=True))
    op.create_index(op.f("ix_users_refresh_token"), "users", ["refresh_token"], unique=False)
    op.add_column("users", sa.Column("password_reset_token", sa.String(250), nullable=True))
    op.create_index(op.f("ix_users_password_reset_token"), "users", ["password_reset_token"], unique=False)
    op.add_column("users", sa.Column("password_reset_token_expiry_date", sa.DateTime(), server_default=sa.text("now()"), nullable=True))
    op.add_column("users", sa.Column("otp", sa.Text(), nullable=True))
    op.create_index(op.f("ix_users_otp"), "users", ["otp"], unique=False)
    op.add_column("users", sa.Column("otp_expiry_date", sa.DateTime(), server_default=sa.text("now()"), nullable=True))

    # Migrate data back from tokens to users
    op.execute("""
        UPDATE users u
        SET refresh_token = t.refresh_token,
            password_reset_token = t.password_reset_token,
            password_reset_token_expiry_date = t.password_reset_token_expiry_date,
            otp = t.otp,
            otp_expiry_date = t.otp_expiry_date
        FROM tokens t
        WHERE u.user_id = t.user_id
    """)

    # Drop tokens table
    op.drop_table("tokens")
