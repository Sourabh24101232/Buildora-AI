from functools import lru_cache
from pathlib import Path
from typing import Optional

from pydantic import Field, field_validator
from pydantic_settings import BaseSettings, SettingsConfigDict

ENV_FILE_PATH = Path(__file__).resolve().parent.parent / ".env"


class Settings(BaseSettings):
    """Runtime settings for the Buildora internal AI microservice."""

    model_config = SettingsConfigDict(
        env_file=str(ENV_FILE_PATH),
        env_file_encoding="utf-8",
        extra="ignore",
    )

    port: int = Field(default=8000, ge=1, le=65535)
    gemini_api_key: str = Field(..., min_length=1)
    internal_ai_secret: str = Field(..., min_length=1)
    github_token: Optional[str] = Field(default=None)
    gemini_mentor_model: str = Field(default="gemini-2.5-flash-lite")
    gemini_audit_model: str = Field(default="gemini-2.5-flash")

    @field_validator("gemini_api_key", "internal_ai_secret", mode="before")
    @classmethod
    def strip_required_secret(cls, value: str) -> str:
        if not isinstance(value, str) or not value.strip():
            raise ValueError("Environment secret must be a non-empty string.")
        return value.strip()

    @field_validator("github_token", mode="before")
    @classmethod
    def normalize_optional_token(cls, value: Optional[str]) -> Optional[str]:
        if value is None:
            return None
        cleaned = str(value).strip()
        return cleaned if cleaned else None


@lru_cache(maxsize=1)
def get_settings() -> Settings:
    """Return cached validated Settings instance."""
    return Settings()


settings = get_settings()
