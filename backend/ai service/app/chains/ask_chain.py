from functools import lru_cache
from typing import Any, AsyncIterator

from fastapi import HTTPException, status
from langchain_core.output_parsers import StrOutputParser
from langchain_core.prompts import ChatPromptTemplate
from langchain_google_genai import ChatGoogleGenerativeAI

from app.chains import invoke_with_gemini_fallback, stream_with_gemini_fallback
from app.config import settings

FALLBACK_MENTOR_MODEL = "gemini-3.5-flash-lite"
FOLLOW_UPS_MARKER = "<<FOLLOW_UPS>>"
MAX_FOLLOW_UPS = 3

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


STREAM_SYSTEM_PROMPT = SYSTEM_PROMPT + """

At the very end of your response, on a new line, output the exact marker <<FOLLOW_UPS>> followed by exactly 3 concise, relevant follow-up questions the student might ask next (one per line, prefixed with "- "). Do not add anything after the 3 follow-up questions."""


@lru_cache(maxsize=4)
def get_ask_stream_chain(model_name: str):
    """Construct and cache a streaming linear LCEL chain that emits trailing follow-up chips."""
    prompt = ChatPromptTemplate.from_messages(
        [
            ("system", STREAM_SYSTEM_PROMPT),
            ("human", "{prompt}"),
        ]
    )
    llm = ChatGoogleGenerativeAI(
        model=model_name,
        google_api_key=settings.gemini_api_key,
    )
    return prompt | llm | StrOutputParser()


def parse_follow_ups(raw_tail: str) -> list[str]:
    """Extract up to 3 clean follow-up questions from text following <<FOLLOW_UPS>>."""
    items: list[str] = []
    for line in raw_tail.splitlines():
        cleaned = line.strip()
        if not cleaned:
            continue
        cleaned = cleaned.lstrip("-*•").strip()
        if len(cleaned) >= 3 and cleaned[0].isdigit() and cleaned[1] in {".", ")"}:
            cleaned = cleaned[2:].strip()
        if cleaned and len(cleaned) <= 140:
            items.append(cleaned)
        if len(items) >= MAX_FOLLOW_UPS:
            break
    return items


async def stream_ask_mentor(
    topic_title: str,
    platform_notes: str,
    prompt: str,
) -> AsyncIterator[tuple[str, Any]]:
    """
    Stream mentor answer tokens without leaking <<FOLLOW_UPS>>, then yield a
    final ("done", {"model": model_used, "followUps": [...]}) event.
    """
    notes_context = platform_notes.strip() or "No additional platform notes provided."
    tail_guard = len(FOLLOW_UPS_MARKER) - 1
    buffer = ""
    follow_up_tail = ""
    in_follow_ups = False
    model_used = settings.gemini_mentor_model

    async for chunk_text, resolved_model in stream_with_gemini_fallback(
        cache_key="mentor",
        primary_model=settings.gemini_mentor_model,
        fallback_model=FALLBACK_MENTOR_MODEL,
        chain_factory=get_ask_stream_chain,
        payload={
            "topic_title": topic_title,
            "platform_notes": notes_context,
            "prompt": prompt,
        },
        error_context="Gemini mentor model",
    ):
        model_used = resolved_model

        if in_follow_ups:
            follow_up_tail += chunk_text
            continue

        buffer += chunk_text
        marker_idx = buffer.find(FOLLOW_UPS_MARKER)
        if marker_idx != -1:
            visible = buffer[:marker_idx].rstrip()
            if visible:
                yield "token", visible
            follow_up_tail = buffer[marker_idx + len(FOLLOW_UPS_MARKER) :]
            buffer = ""
            in_follow_ups = True
            continue

        if len(buffer) > tail_guard:
            safe_len = len(buffer) - tail_guard
            yield "token", buffer[:safe_len]
            buffer = buffer[safe_len:]

    if not in_follow_ups and buffer:
        yield "token", buffer.rstrip()

    follow_ups = parse_follow_ups(follow_up_tail) if in_follow_ups else []
    yield "done", {"model": model_used, "followUps": follow_ups}


async def run_ask_mentor(
    topic_title: str,
    platform_notes: str,
    prompt: str,
) -> tuple[str, str]:
    """Invoke the linear LCEL mentor chain and return (answer, model_used)."""
    notes_context = platform_notes.strip() or "No additional platform notes provided."
    answer, model_used = await invoke_with_gemini_fallback(
        cache_key="mentor",
        primary_model=settings.gemini_mentor_model,
        fallback_model=FALLBACK_MENTOR_MODEL,
        chain_factory=get_ask_chain,
        payload={
            "topic_title": topic_title,
            "platform_notes": notes_context,
            "prompt": prompt,
        },
        error_context="Gemini mentor model",
    )

    cleaned = str(answer or "").strip()
    if not cleaned:
        raise HTTPException(
            status_code=status.HTTP_502_BAD_GATEWAY,
            detail="Gemini mentor returned an empty response.",
        )

    return cleaned, model_used
