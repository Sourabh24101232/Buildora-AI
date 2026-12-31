import json
from typing import Any, AsyncIterator

from fastapi import APIRouter, Depends
from fastapi.responses import StreamingResponse

from app.chains import StreamError
from app.chains.ask_chain import run_ask_mentor, stream_ask_mentor
from app.schemas import AskRequest, AskResponse
from app.security import verify_internal_secret

router = APIRouter(
    prefix="/internal",
    tags=["internal-ai"],
    dependencies=[Depends(verify_internal_secret)],
)


def format_sse_event(event: str, data: dict[str, Any]) -> str:
    return f"event: {event}\ndata: {json.dumps(data, ensure_ascii=False)}\n\n"


@router.post("/ask", response_model=AskResponse)
async def ask_buildora_ai(payload: AskRequest) -> AskResponse:
    """Answer a student question grounded in a specific topic and its platform notes."""
    answer, model_used = await run_ask_mentor(
        topic_title=payload.topic_title,
        platform_notes=payload.platform_notes,
        prompt=payload.prompt,
    )
    return AskResponse(answer=answer, model=model_used)


@router.post("/ask/stream")
async def ask_buildora_ai_stream(payload: AskRequest) -> StreamingResponse:
    """Stream a student mentor answer as Server-Sent Events with trailing follow-up chips."""

    async def event_generator() -> AsyncIterator[str]:
        try:
            async for event_type, value in stream_ask_mentor(
                topic_title=payload.topic_title,
                platform_notes=payload.platform_notes,
                prompt=payload.prompt,
            ):
                if event_type == "token":
                    yield format_sse_event("token", {"text": value})
                elif event_type == "done":
                    yield format_sse_event("done", value)
        except StreamError as exc:
            yield format_sse_event(
                "error",
                {"code": exc.code, "message": exc.message, "status": exc.status_code},
            )
        except Exception:
            yield format_sse_event(
                "error",
                {
                    "code": "AI_SERVICE_ERROR",
                    "message": "Failed to stream response from Gemini mentor model.",
                    "status": 502,
                },
            )

    return StreamingResponse(
        event_generator(),
        media_type="text/event-stream",
        headers={
            "Cache-Control": "no-cache",
            "Connection": "keep-alive",
            "X-Accel-Buffering": "no",
        },
    )
