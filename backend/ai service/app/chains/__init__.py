"""Linear LangChain LCEL chains and shared Gemini invocation helper."""

from typing import Any, AsyncIterator, Callable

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


class StreamError(Exception):
    """Structured error raised during Gemini token streaming."""

    def __init__(self, code: str, message: str, status_code: int = 502) -> None:
        super().__init__(message)
        self.code = code
        self.message = message
        self.status_code = status_code


async def stream_with_gemini_fallback(
    cache_key: str,
    primary_model: str,
    fallback_model: str,
    chain_factory: Callable[[str], Any],
    payload: dict[str, Any],
    error_context: str,
) -> AsyncIterator[tuple[str, str]]:
    """
    Stream text chunks from a cached LangChain LCEL runnable, yielding
    (chunk_text, model_used). Falls back to fallback_model only if an
    unavailable/404 error occurs before the first chunk is yielded.
    """
    chosen_primary = _RESOLVED_MODELS.get(cache_key, primary_model)
    candidates = [chosen_primary]
    if chosen_primary != fallback_model:
        candidates.append(fallback_model)

    last_exc: Exception | None = None
    for idx, model_name in enumerate(candidates):
        emitted_any = False
        try:
            async for chunk in chain_factory(model_name).astream(payload):
                text = str(chunk or "")
                if not text:
                    continue
                if not emitted_any:
                    emitted_any = True
                    _RESOLVED_MODELS[cache_key] = model_name
                yield text, model_name
            if not emitted_any:
                raise StreamError(
                    code="AI_EMPTY_RESPONSE",
                    message=f"{error_context} returned an empty response.",
                    status_code=502,
                )
            return
        except StreamError:
            raise
        except Exception as exc:
            last_exc = exc
            if (
                not emitted_any
                and idx == 0
                and len(candidates) > 1
                and is_model_unavailable_error(exc)
            ):
                continue
            detail_lower = str(exc).lower()
            if "quota" in detail_lower or "rate" in detail_lower or "429" in detail_lower:
                raise StreamError(
                    code="RATE_LIMITED",
                    message="Gemini Free Tier rate limit reached. Please try again shortly.",
                    status_code=429,
                ) from exc
            raise StreamError(
                code="AI_SERVICE_ERROR",
                message=f"Failed to generate response from {error_context}.",
                status_code=502,
            ) from exc

    raise StreamError(
        code="AI_SERVICE_ERROR",
        message=f"Failed to generate response from {error_context}.",
        status_code=502,
    ) from last_exc
