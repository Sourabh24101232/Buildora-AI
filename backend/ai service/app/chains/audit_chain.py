from functools import lru_cache

from fastapi import HTTPException, status
from langchain_core.prompts import ChatPromptTemplate
from langchain_google_genai import ChatGoogleGenerativeAI
from pydantic import ValidationError

from app.chains import invoke_with_gemini_fallback
from app.config import settings
from app.schemas import AuditRequest, AuditResponse
from app.services.github_fetcher import RepoContext

FALLBACK_AUDIT_MODEL = "gemini-3.5-flash"

AUDIT_SYSTEM_PROMPT = """You are Buildora's senior architectural code auditor.
Evaluate the submitted GitHub repository strictly against the project track and expectations below.

You MUST return exactly 4 category objects in `categories` using these exact names:
1. "Code Architecture & Syntax"
2. "Requirements & Spec Alignment"
3. "Best Practices & Security"
4. "UI Precision & Accessibility"

Scoring rules:
- Each category `score` and `overall_score` must be an integer between 0 and 100.
- `overall_score` should reflect a fair weighted summary of the 4 category scores given the evidence in the repository tree and files.
- Provide 2 to 5 concrete, actionable improvement `tips` referencing actual files or patterns observed.
- Provide a concise `summary` (1–3 sentences) highlighting strengths and primary gaps.
- Do not fabricate files that are not present in the repository snapshot."""

AUDIT_HUMAN_PROMPT = """Project Milestone: {step_title}
Selected Track: {variant_title} ({difficulty})

Expected Specs & Requirements:
{specs_block}

{repo_snapshot}"""


@lru_cache(maxsize=4)
def get_audit_chain(model_name: str):
    """Construct and cache a linear LCEL structured-output audit chain."""
    prompt = ChatPromptTemplate.from_messages(
        [
            ("system", AUDIT_SYSTEM_PROMPT),
            ("human", AUDIT_HUMAN_PROMPT),
        ]
    )
    llm = ChatGoogleGenerativeAI(
        model=model_name,
        google_api_key=settings.gemini_api_key,
    ).with_structured_output(AuditResponse)
    return prompt | llm


async def run_project_audit(
    request: AuditRequest,
    repo_context: RepoContext,
) -> AuditResponse:
    """Run the 4-category structured Gemini repository audit."""
    specs_block = (
        "\n".join(f"- {spec}" for spec in request.specs)
        if request.specs
        else "- General full-stack engineering quality and cleanliness"
    )

    raw_result, _ = await invoke_with_gemini_fallback(
        cache_key="audit",
        primary_model=settings.gemini_audit_model,
        fallback_model=FALLBACK_AUDIT_MODEL,
        chain_factory=get_audit_chain,
        payload={
            "step_title": request.step_title,
            "variant_title": request.variant_title,
            "difficulty": request.difficulty,
            "specs_block": specs_block,
            "repo_snapshot": repo_context.format_for_prompt(),
        },
        error_context="Gemini repository audit model",
    )

    try:
        if isinstance(raw_result, AuditResponse):
            return raw_result
        return AuditResponse.model_validate(raw_result)
    except ValidationError as exc:
        raise HTTPException(
            status_code=status.HTTP_502_BAD_GATEWAY,
            detail="Gemini audit model returned a malformed scorecard.",
        ) from exc
