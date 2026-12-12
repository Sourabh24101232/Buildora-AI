import re
from typing import Literal

from pydantic import BaseModel, Field, field_validator, model_validator

GITHUB_URL_PATTERN = re.compile(
    r"^https://(?:www\.)?github\.com/([A-Za-z0-9_.-]+)/([A-Za-z0-9_.-]+?)(?:\.git)?/?$"
)

AuditCategoryName = Literal[
    "Code Architecture & Syntax",
    "Requirements & Spec Alignment",
    "Best Practices & Security",
    "UI Precision & Accessibility",
]

EXPECTED_AUDIT_CATEGORIES = frozenset(
    {
        "Code Architecture & Syntax",
        "Requirements & Spec Alignment",
        "Best Practices & Security",
        "UI Precision & Accessibility",
    }
)


class AskRequest(BaseModel):
    """Request payload for Ask Buildora AI contextual mentor."""

    topic_title: str = Field(..., min_length=1, max_length=300)
    platform_notes: str = Field(default="", max_length=20000)
    prompt: str = Field(..., min_length=1, max_length=1000)

    @field_validator("topic_title", "prompt", mode="before")
    @classmethod
    def strip_non_empty(cls, value: str) -> str:
        if not isinstance(value, str) or not value.strip():
            raise ValueError("Field must be a non-empty string.")
        return value.strip()

    @field_validator("platform_notes", mode="before")
    @classmethod
    def normalize_notes(cls, value: str) -> str:
        if value is None:
            return ""
        return str(value).strip()


class AskResponse(BaseModel):
    """Response payload returned by Ask Buildora AI."""

    answer: str = Field(..., min_length=1)
    model: str = Field(..., min_length=1)

    @field_validator("answer", "model", mode="before")
    @classmethod
    def strip_required_output(cls, value: str) -> str:
        if not isinstance(value, str) or not value.strip():
            raise ValueError("Output field must be non-empty.")
        return value.strip()


class AuditRequest(BaseModel):
    """Request payload for 4-category GitHub repository AI audit."""

    step_title: str = Field(..., min_length=1, max_length=300)
    variant_title: str = Field(..., min_length=1, max_length=300)
    difficulty: Literal["Beginner", "Intermediate", "Advanced"]
    repo_url: str = Field(..., min_length=1, max_length=500)
    specs: list[str] = Field(default_factory=list, max_length=30)

    @field_validator("step_title", "variant_title", mode="before")
    @classmethod
    def strip_titles(cls, value: str) -> str:
        if not isinstance(value, str) or not value.strip():
            raise ValueError("Title must be a non-empty string.")
        return value.strip()

    @field_validator("repo_url", mode="before")
    @classmethod
    def validate_github_url(cls, value: str) -> str:
        if not isinstance(value, str) or not value.strip():
            raise ValueError("repo_url is required.")
        cleaned = value.strip()
        match = GITHUB_URL_PATTERN.match(cleaned)
        if not match:
            raise ValueError(
                "repo_url must be a valid https://github.com/<owner>/<repo> URL."
            )
        owner, repo = match.groups()
        return f"https://github.com/{owner}/{repo}"


class AuditCategoryScore(BaseModel):
    """Diagnostic score and feedback for one mandatory audit category."""

    name: AuditCategoryName
    score: int = Field(..., ge=0, le=100)
    feedback: str = Field(..., min_length=1, max_length=600)


class AuditResponse(BaseModel):
    """Structured 4-category AI audit scorecard returned to the Express backend."""

    overall_score: int = Field(..., ge=0, le=100)
    categories: list[AuditCategoryScore] = Field(..., min_length=4, max_length=4)
    tips: list[str] = Field(..., min_length=1, max_length=6)
    summary: str = Field(..., min_length=1, max_length=800)

    @model_validator(mode="after")
    def verify_four_unique_categories(self) -> "AuditResponse":
        names = {cat.name for cat in self.categories}
        if names != EXPECTED_AUDIT_CATEGORIES:
            missing = sorted(EXPECTED_AUDIT_CATEGORIES - names)
            raise ValueError(
                f"AuditResponse must include all 4 unique mandatory categories; missing: {missing}"
            )
        return self
