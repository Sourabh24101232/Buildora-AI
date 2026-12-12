import hmac
from typing import Annotated, Optional

from fastapi import Header, HTTPException, status

from app.config import settings


def is_valid_internal_secret(provided_secret: Optional[str]) -> bool:
    """Validate X-Internal-Secret using constant-time comparison."""
    if not provided_secret:
        return False
    return hmac.compare_digest(provided_secret, settings.internal_ai_secret)


def verify_internal_secret(
    x_internal_secret: Annotated[Optional[str], Header(alias="X-Internal-Secret")] = None,
) -> None:
    """FastAPI dependency protecting internal AI endpoints."""
    if not is_valid_internal_secret(x_internal_secret):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Missing or invalid X-Internal-Secret header.",
        )
