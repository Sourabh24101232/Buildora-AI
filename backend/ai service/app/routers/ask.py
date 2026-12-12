from fastapi import APIRouter, Depends

from app.chains.ask_chain import run_ask_mentor
from app.schemas import AskRequest, AskResponse
from app.security import verify_internal_secret

router = APIRouter(
    prefix="/internal",
    tags=["internal-ai"],
    dependencies=[Depends(verify_internal_secret)],
)


@router.post("/ask", response_model=AskResponse)
async def ask_buildora_ai(payload: AskRequest) -> AskResponse:
    """Answer a student question grounded in a specific topic and its platform notes."""
    answer, model_used = await run_ask_mentor(
        topic_title=payload.topic_title,
        platform_notes=payload.platform_notes,
        prompt=payload.prompt,
    )
    return AskResponse(answer=answer, model=model_used)
