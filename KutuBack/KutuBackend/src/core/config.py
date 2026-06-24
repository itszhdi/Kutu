from pydantic_settings import BaseSettings, SettingsConfigDict
from pathlib import Path
from pydantic import Field, BaseModel


BASE_DIR = Path(__file__).resolve().parent.parent.parent


class AuthJWT(BaseModel):
    private_key_path: Path = BASE_DIR / "certs" / "jwt.private.pem"
    public_key_path: Path = BASE_DIR / "certs" / "jwt.public.pem"

    algorithm: str = "RS256"
    access_token_expire_minutes: int = 15
    refresh_token_expire_days: int = 30


class DBSettings(BaseSettings):
    model_config = SettingsConfigDict(env_file=str(BASE_DIR / ".env"), extra="allow")

    db_url: str = Field(validation_alias="DATABASE_URL")
    db_echo: bool = False


class MailSettings(BaseSettings):
    model_config = SettingsConfigDict(env_file=str(BASE_DIR / ".env"), extra="allow")

    smtp_host: str = Field(validation_alias="SMTP_HOST")
    smtp_port: int = Field(validation_alias="SMTP_PORT")
    smtp_user: str = Field(validation_alias="SMTP_USER")
    smtp_password: str = Field(validation_alias="SMTP_PASSWORD")


class VLMSettings(BaseSettings):
    model_config = SettingsConfigDict(env_file=str(BASE_DIR / ".env"), extra="allow")

    gemini_api_key: str = Field(default="", validation_alias="GEMINI_API_KEY")
    gemini_model: str = Field(
        default="gemini-2.5-flash", validation_alias="GEMINI_MODEL"
    )
    vlm_timeout: float = Field(default=15.0, validation_alias="VLM_TIMEOUT")
    vlm_enabled: bool = Field(default=True, validation_alias="VLM_ENABLED")
    vlm_weight: float = Field(default=0.4, validation_alias="VLM_WEIGHT")


class Settings(BaseSettings):

    api_v1_prefix: str = "/api/v1"
    static_dir: Path = BASE_DIR / "static"
    upload_folder: str = "uploads"
    article_folder: str = "article_uploads"
    reviews: str = "review_photos"
    cosmetics_folder: str = "cosmetics"
    upload_dir: Path = BASE_DIR / "static" / upload_folder
    article_dir: Path = BASE_DIR / "static" / article_folder
    review_dir: Path = BASE_DIR / "static" / reviews
    cosmetics_dir: Path = BASE_DIR / "static" / cosmetics_folder

    auth_jwt: AuthJWT = AuthJWT()

    db_settings: DBSettings = DBSettings()
    mail_settings: MailSettings = MailSettings()
    vlm_settings: VLMSettings = VLMSettings()


settings = Settings()
