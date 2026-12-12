from fastapi import FastAPI, Request, status
from fastapi.responses import JSONResponse

from app.config import settings
from app.routers.ask import router as ask_router
from app.routers.audit import router as audit_router
from app.security import is_valid_internal_secret

app = FastAPI(
    title="Buildora AI Service",
    version="1.0.0",
    description="Internal LangChain + Gemini AI microservice for Website Buildora.",
)


@app.middleware("http")
async def internal_secret_middleware(request: Request, call_next):
    """Reject unauthenticated requests to /internal/* before route dispatch."""
    if request.url.path.startswith("/internal"):
        provided_secret = request.headers.get("x-internal-secret")
        if not is_valid_internal_secret(provided_secret):
            return JSONResponse(
                status_code=status.HTTP_401_UNAUTHORIZED,
                content={"detail": "Missing or invalid X-Internal-Secret header."},
            )
    return await call_next(request)


@app.get("/health")
async def health_check():
    """Verify FastAPI microservice liveness and configured Gemini models."""
    return {
        "status": "ok",
        "service": "buildora-ai-service",
        "mentor_model": settings.gemini_mentor_model,
        "audit_model": settings.gemini_audit_model,
    }


app.include_router(ask_router)
app.include_router(audit_router)
