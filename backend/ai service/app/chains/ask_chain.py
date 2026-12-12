from functools import lru_cache

from fastapi import HTTPException, status
from langchain_core.output_parsers import StrOutputParser
from langchain_core.prompts import ChatPromptTemplate
from langchain_google_genai import ChatGoogleGenerativeAI

from app.chains import invoke_with_gemini_fallback
from app.config import settings

FALLBACK_MENTOR_MODEL = "gemini-3.5-flash-lite"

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
