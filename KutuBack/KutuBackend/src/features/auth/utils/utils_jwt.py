import jwt
import bcrypt
import hashlib
from datetime import timedelta, datetime

from src.core.config import settings
from src.features.users.model import UserModel


class AuthUtils:
    TOKEN_TYPE = "type"
    ACCESS_TOKEN = "access"
    REFRESH_TOKEN = "refresh"
    RESET_TOKEN = "reset"

    def __init__(
        self,
        private_key_path=settings.auth_jwt.private_key_path,
        public_key_path=settings.auth_jwt.public_key_path,
        algorithm: str = settings.auth_jwt.algorithm,
        access_token_expire_minutes: int = settings.auth_jwt.access_token_expire_minutes,
        refresh_token_expire_days: int = settings.auth_jwt.refresh_token_expire_days,
    ):
        self.private_key = private_key_path.read_text()
        self.public_key = public_key_path.read_text()
        self.algorithm = algorithm
        self.access_token_expire_minutes = access_token_expire_minutes
        self.refresh_token_expire_days = refresh_token_expire_days

    def encode_jwt(
        self,
        payload: dict,
        expire_timedelta: timedelta | None = None,
    ) -> str:
        """Базовый метод кодирования JWT. Использует UTC время."""
        to_encode = payload.copy()
        now = datetime.utcnow()

        if expire_timedelta:
            expire = now + expire_timedelta
        else:
            expire = now + timedelta(minutes=self.access_token_expire_minutes)

        to_encode.update(
            exp=expire,
            iat=now,
        )

        encoded = jwt.encode(to_encode, self.private_key, algorithm=self.algorithm)
        return encoded

    def decode_jwt(self, token: str | bytes) -> dict:
        """Декодирование и валидация JWT."""
        decoded = jwt.decode(
            token, self.public_key, algorithms=[self.algorithm], leeway=5
        )
        return decoded

    def create_jwt(
        self,
        token_type: str,
        token_data: dict,
        expire_timedelta: timedelta | None = None,
    ) -> str:
        """Универсальный метод создания токена с указанием типа."""
        payload = {self.TOKEN_TYPE: token_type}
        payload.update(token_data)

        return self.encode_jwt(
            payload=payload,
            expire_timedelta=expire_timedelta,
        )

    def create_access_token(
        self, user: UserModel, expires_delta: timedelta | None = None
    ) -> str:
        """Специфичный метод для Access Token."""
        payload = {
            "sub": str(user.user_id),
            "email": user.email,
            "username": user.username,
        }

        expiration = (
            expires_delta
            if expires_delta
            else timedelta(minutes=self.access_token_expire_minutes)
        )

        return self.create_jwt(
            token_type=self.ACCESS_TOKEN,
            token_data=payload,
            expire_timedelta=expiration,
        )

    def create_refresh_token(self, user: UserModel) -> str:
        """Специфичный метод для Refresh Token."""
        payload = {
            "sub": str(user.user_id),
        }
        return self.create_jwt(
            token_type=self.REFRESH_TOKEN,
            token_data=payload,
            expire_timedelta=timedelta(days=self.refresh_token_expire_days),
        )

    def create_reset_token(self, user: UserModel) -> str:
        """Специфичный метод для токена сброса пароля (изолирован от API)."""
        payload = {
            "sub": str(user.user_id),
        }
        return self.create_jwt(
            token_type=self.RESET_TOKEN,
            token_data=payload,
            expire_timedelta=timedelta(minutes=10),
        )

    def create_admin_access_token(
        self, admin: "Admin", expires_delta: timedelta | None = None
    ) -> str:
        """Специфичный метод для Access Token администратора."""
        payload = {
            "sub": str(admin.admin_id),
            "email": admin.email,
            "name": admin.name,
            "role": "admin",
        }

        expiration = (
            expires_delta
            if expires_delta
            else timedelta(minutes=self.access_token_expire_minutes)
        )

        return self.create_jwt(
            token_type=self.ACCESS_TOKEN,
            token_data=payload,
            expire_timedelta=expiration,
        )

    @staticmethod
    def hash_password(password: str) -> bytes:
        """Возвращает хеш в байтах (bcrypt по умолчанию)"""
        salt = bcrypt.gensalt()
        return bcrypt.hashpw(password.encode("utf-8"), salt)

    @staticmethod
    def validate_password(password: str, hashed_password: str | bytes) -> bool:
        if isinstance(hashed_password, str):
            hashed_password = hashed_password.encode("utf-8")

        return bcrypt.checkpw(
            password=password.encode("utf-8"),
            hashed_password=hashed_password,
        )

    @staticmethod
    def hash_token(token: str) -> str:
        """
        Хэширование токена (SHA-256) для безопасного хранения в БД.
        Используется для Refresh токенов.
        """
        return hashlib.sha256(token.encode("utf-8")).hexdigest()


auth_utils = AuthUtils()
