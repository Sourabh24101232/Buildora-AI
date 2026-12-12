from functools import lru_cache
from typing import Optional

from fastapi import HTTPException, status
from langchain_core.output_parsers import StrOutputParser
from langchain_core.prompts import ChatPromptTemplate
from langchain_google_genai import ChatGoogleGenerativeAI

from app.config import settings

FALLBACK_MENTOR_MODEL = "gemini-3.5-flash-lite"
_resolved_mentor_model: Optional[str] = None

SYSTEM_PROMPT = """You are Buildora AI, a concise senior web engineering mentor.
Ground every answer in the exact curriculum topic and official platform notes provided.

Topic Title: {topic_title}
Official Platform Notes:
{platform_notes}

Guidelines:
- Keep answers focused, accurate, and practical (typically 120–220 words unless more detail is needed).
- When asked for a real-world production bug, describe a concrete scenario, root cause, and fix.
- When asked for interview questions, provide numbered conceptual + practical questions with brief hints.
- Use inline backticks for code identifiers and avoid raw HTML angle-bracket clutter unless explicitly demonstrating syntax."""


@lru_cache(maxsize=4)
def get_ask_chain(model_name: str):
    """Construct and cache a linear LCEL chain for Ask Buildora AI."""
    prompt = ChatPromptTemplate.from_messages(
        [
            ("system", SYSTEM_PROMPT),
            ("human", "{prompt}"),
        ]
    )
    llm = ChatGoogleGenerativeAI(
        model=model_name,
        google_api_key=settings.gemini_api_key,
    )
    return prompt | llm | StrOutputParser()


def _is_model_unavailable_error(exc: Exception) -> bool:
    msg = str(exc).lower()
    return (
        "404" in msg
        or "not_found" in msg
        or "no longer available" in msg
        or "not found" in msg
    )


async def run_ask_mentor(
    topic_title: str,
    platform_notes: str,
    prompt: str,
) -> tuple[str, str]:
    """Invoke the linear LCEL mentor chain and return (answer, model_used)."""
    global _resolved_mentor_model

    notes_context = platform_notes.strip() or "No additional platform notes provided."
    payload = {
        "topic_title": topic_title,
        "platform_notes": notes_context,
        "prompt": prompt,
    }

    primary_model = _resolved_mentor_model or settings.gemini_mentor_model
    candidate_models = [primary_model]
    if primary_model != FALLBACK_MENTOR_MODEL:
        candidate_models.append(FALLBACK_MENTOR_MODEL)

    last_exc: Optional[Exception] = None
    for idx, model_name in enumerate(candidate_models):
        try:
            answer = await get_ask_chain(model_name).ainvoke(payload)
            cleaned = str(answer or "").strip()
            if not cleaned:
                raise HTTPException(
                    status_code=status.HTTP_502_BAD_GATEWAY,
                    detail="Gemini mentor returned an empty response.",
                )
            _resolved_mentor_model = model_name
            return cleaned, model_name
        except HTTPException:
            raise
        except Exception as exc:
            last_exc = exc
            if idx == 0 and len(candidate_models) > 1 and _is_model_unavailable_error(exc):
                continue
            detail_lower = str(exc).lower()
            if "quota" in detail_lower or "rate" in detail_lower or "429" in detail_lower:
                raise HTTPException(
                    status_code=status.HTTP_429_TOO_MANY_REQUESTS,
                    detail="Gemini Free Tier rate limit reached. Please try again shortly.",
                ) from exc
            raise HTTPException(
                status_code=status.HTTP_502_BAD_GATEWAY,
                detail="Failed to generate response from Gemini mentor model.",
            ) from exc

    raise HTTPException(
        status_code=status.HTTP_502_BAD_GATEWAY,
        detail="Failed to generate response from Gemini mentor model.",
    ) from last_exc
