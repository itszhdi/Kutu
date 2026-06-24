import secrets
from datetime import datetime

from fastapi import HTTPException
from starlette import status

from src.entities.tokens import Token
from src.features.auth.utils.utils_jwt import auth_utils
from src.mailing.send_email import send_email
from pathlib import Path


def generate_verification_code() -> str:
    """Генерирует 6-значный код верификации"""
    return "".join([str(secrets.randbelow(10)) for _ in range(6)])


def get_template_path() -> Path:
    """Получает путь к email шаблону"""
    template_path = Path(__file__).parent.parent / "template.html"

    if not template_path.exists():
        raise FileNotFoundError(f"Email template not found: {template_path.absolute()}")

    return template_path


async def email_content(user, verification_code):
    """Содержимое письма"""
    template_path = get_template_path()

    with open(template_path, "r", encoding="utf-8") as f:
        html_template = f.read()

    for i, digit in enumerate(verification_code, start=1):
        html_template = html_template.replace(f"{{digit{i}}}", digit)

    return await send_email(
        recipient=user.email,
        subject="Подтвердите вашу электронную почту",
        plain_content=f"Ваш код верификации: {verification_code}\n\nКод истечёт через 15 минут!",
        html_content=html_template,
    )


async def send_verification_email_to(recipient_email: str, verification_code: str):
    """Send verification email directly to an address (used for admin email change)."""
    template_path = get_template_path()

    with open(template_path, "r", encoding="utf-8") as f:
        html_template = f.read()

    for i, digit in enumerate(verification_code, start=1):
        html_template = html_template.replace(f"{{digit{i}}}", digit)

    return await send_email(
        recipient=recipient_email,
        subject="Подтвердите вашу электронную почту",
        plain_content=f"Ваш код верификации: {verification_code}\n\nКод истечёт через 15 минут!",
        html_content=html_template,
    )


def validate_otp(token: Token, code: str, error_detail: str = "Invalid or expired code"):
    """
    Валидация OTP кода из таблицы токенов.
    """
    if not token or not token.otp:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST, detail=error_detail
        )
    if token.otp_expiry_date < datetime.utcnow():  # type: ignore
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST, detail="Code has expired"
        )
    if not auth_utils.validate_password(code, token.otp):
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST, detail=error_detail
        )
