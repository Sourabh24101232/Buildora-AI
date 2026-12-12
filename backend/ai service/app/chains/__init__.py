"""Linear LangChain LCEL chains and shared Gemini invocation helper."""

from typing import Any, Callable

from fastapi import HTTPException, status

_RESOLVED_MODELS: dict[str, str] = {}


def is_model_unavailable_error(exc: Exception) -> bool:
    """Detect Gemini 404 NOT_FOUND / deprecated model errors for automatic fallback."""
    msg = str(exc).lower()
    return (
        "404" in msg
        or "not_found" in msg
        or "no longer available" in msg
        or "not found" in msg
    )


async def invoke_with_gemini_fallback(
    cache_key: str,
    primary_model: str,
    fallback_model: str,
    chain_factory: Callable[[str], Any],
    payload: dict[str, Any],
    error_context: str,
) -> tuple[Any, str]:
    """
    Invoke a cached LangChain LCEL runnable with automatic 404 fallback
    and consistent HTTP error normalization.
    """
    chosen_primary = _RESOLVED_MODELS.get(cache_key, primary_model)
    candidates = [chosen_primary]
    if chosen_primary != fallback_model:
        candidates.append(fallback_model)

    last_exc: Exception | None = None
    for idx, model_name in enumerate(candidates):
        try:
            result = await chain_factory(model_name).ainvoke(payload)
            _RESOLVED_MODELS[cache_key] = model_name
            return result, model_name
        except HTTPException:
            raise
        except Exception as exc:
            last_exc = exc
            if idx == 0 and len(candidates) > 1 and is_model_unavailable_error(exc):
                continue
            detail_lower = str(exc).lower()
            if "quota" in detail_lower or "rate" in detail_lower or "429" in detail_lower:
                raise HTTPException(
                    status_code=status.HTTP_429_TOO_MANY_REQUESTS,
                    detail="Gemini Free Tier rate limit reached. Please try again shortly.",
                ) from exc
            raise HTTPException(
                status_code=status.HTTP_502_BAD_GATEWAY,
                detail=f"Failed to generate response from {error_context}.",
            ) from exc

    raise HTTPException(
        status_code=status.HTTP_502_BAD_GATEWAY,
        detail=f"Failed to generate response from {error_context}.",
    ) from last_exc
