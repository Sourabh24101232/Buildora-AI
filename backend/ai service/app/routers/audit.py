from fastapi import APIRouter, Depends

from app.chains.audit_chain import run_project_audit
from app.schemas import AuditRequest, AuditResponse
from app.security import verify_internal_secret
from app.services.github_fetcher import fetch_repository_context

router = APIRouter(
    prefix="/internal",
    tags=["internal-ai"],
    dependencies=[Depends(verify_internal_secret)],
)


@router.post("/audit-project", response_model=AuditResponse)
async def audit_project_repository(payload: AuditRequest) -> AuditResponse:
    """Inspect a public GitHub repository and return a 4-category AI audit scorecard."""
    repo_context = await fetch_repository_context(payload.repo_url)
    return await run_project_audit(payload, repo_context)
