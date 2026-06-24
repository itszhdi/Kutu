from pydantic import BaseModel, EmailStr, Field, model_validator


class UserRegister(BaseModel):
    email: EmailStr
    username: str = Field(..., min_length=2, max_length=32)
    password: str = Field(..., min_length=6)


class UserLogin(BaseModel):
    email: EmailStr
    password: str


class TokenResponse(BaseModel):
    access_token: str
    refresh_token: str
    token_type: str = "bearer"


class RefreshTokenRequest(BaseModel):
    refresh_token: str


class EmailVerification(BaseModel):
    user_id: int
    verification_code: str = Field(min_length=6, max_length=6)


class ResendVerificationRequest(BaseModel):
    email: EmailStr


class PasswordResetCodeVerification(BaseModel):
    email: EmailStr
    reset_code: str = Field(..., min_length=6, max_length=6)


class TempTokenResponse(BaseModel):
    message: str
    temp_token: str


class PasswordReset(BaseModel):
    temp_token: str
    new_password: str = Field(..., min_length=6)
    confirm_password: str = Field(..., min_length=6)

    @model_validator(mode="after")
    def check_passwords_match(self) -> "PasswordReset":
        if self.new_password != self.confirm_password:
            raise ValueError("Passwords do not match")
        return self
