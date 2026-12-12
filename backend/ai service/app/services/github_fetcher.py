import asyncio
from dataclasses import dataclass, field
from pathlib import PurePosixPath
from typing import Optional
from urllib.parse import quote

import httpx
from fastapi import HTTPException, status

from app.config import settings
from app.schemas import GITHUB_URL_PATTERN

GITHUB_API_BASE = "https://api.github.com"

MAX_TREE_PATHS = 200
MAX_FILES_TO_FETCH = 12
MAX_CHARS_PER_FILE = 6_000
MAX_TOTAL_CHARS = 32_000

IGNORED_DIR_PARTS = frozenset(
    {
        "node_modules",
        ".next",
        ".git",
        "dist",
        "build",
        "out",
        ".venv",
        "venv",
        "__pycache__",
        "coverage",
        ".turbo",
        ".cache",
        "vendor",
    }
)

IGNORED_FILENAMES = frozenset(
    {
        "package-lock.json",
        "pnpm-lock.yaml",
        "yarn.lock",
        "bun.lockb",
        "poetry.lock",
        "cargo.lock",
    }
)

IGNORED_EXTENSIONS = frozenset(
    {
        ".png",
        ".jpg",
        ".jpeg",
        ".gif",
        ".webp",
        ".ico",
        ".svg",
        ".woff",
        ".woff2",
        ".ttf",
        ".eot",
        ".pdf",
        ".zip",
        ".tar",
        ".gz",
        ".mp4",
        ".mp3",
        ".exe",
        ".dll",
        ".pyc",
        ".pyo",
        ".map",
        ".sqlite",
        ".db",
    }
)

ALLOWED_SOURCE_EXTENSIONS = frozenset(
    {
        ".tsx",
        ".ts",
        ".jsx",
        ".js",
        ".mjs",
        ".cjs",
        ".py",
        ".html",
        ".htm",
        ".css",
        ".scss",
        ".sql",
        ".json",
        ".md",
        ".yml",
        ".yaml",
    }
)

PRIORITY_FILENAMES = (
    "package.json",
    "tsconfig.json",
    "requirements.txt",
    "readme.md",
)


@dataclass
class RepoFileSnippet:
    """Extracted source or manifest file snippet from a GitHub repository."""

    path: str
    content: str


@dataclass
class RepoContext:
    """Bounded repository snapshot for AI architectural auditing."""

    repo_url: str
    full_name: str
    default_branch: str
    language: Optional[str]
    description: Optional[str]
    tree_paths: list[str] = field(default_factory=list)
    package_json: Optional[str] = None
    files: list[RepoFileSnippet] = field(default_factory=list)

    def format_for_prompt(self) -> str:
        """Render a clean, bounded context string for LangChain audit prompts."""
        sections = [
            f"Repository: {self.full_name} ({self.repo_url})",
            f"Default Branch: {self.default_branch}",
            f"Primary Language: {self.language or 'Unknown'}",
            f"Description: {self.description or 'None'}",
            "",
            f"Repository File Tree ({len(self.tree_paths)} shown):",
            "\n".join(f"- {p}" for p in self.tree_paths) or "- (no files)",
        ]

        if self.package_json:
            sections.extend(["", "=== package.json ===", self.package_json])

        for snippet in self.files:
            if snippet.path.lower() == "package.json" and self.package_json:
                continue
            sections.extend(["", f"=== {snippet.path} ===", snippet.content])

        return "\n".join(sections)


def parse_github_url(repo_url: str) -> tuple[str, str]:
    """Extract normalized (owner, repo) from a GitHub HTTPS repository URL."""
    cleaned = (repo_url or "").strip()
    match = GITHUB_URL_PATTERN.match(cleaned)
    if not match:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Invalid GitHub URL. Expected https://github.com/<owner>/<repo>.",
        )
    return match.group(1), match.group(2)


def _build_github_headers(*, raw: bool = False) -> dict[str, str]:
    headers = {
        "Accept": (
            "application/vnd.github.raw+json"
            if raw
            else "application/vnd.github+json"
        ),
        "X-GitHub-Api-Version": "2022-11-28",
        "User-Agent": "Buildora-AI-Auditor/1.0",
    }
    if settings.github_token:
        headers["Authorization"] = f"Bearer {settings.github_token}"
    return headers


def _raise_for_github_error(response: httpx.Response, context: str) -> None:
    if response.status_code == status.HTTP_404_NOT_FOUND:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"GitHub repository not found or is private ({context}).",
        )

    if response.status_code == status.HTTP_409_CONFLICT:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="GitHub repository is empty and contains no committed files.",
        )

    is_rate_limited = (
        response.status_code == status.HTTP_429_TOO_MANY_REQUESTS
        or (
            response.status_code == status.HTTP_403_FORBIDDEN
            and (
                response.headers.get("x-ratelimit-remaining") == "0"
                or "rate limit" in response.text.lower()
            )
        )
    )
    if is_rate_limited:
        raise HTTPException(
            status_code=status.HTTP_429_TOO_MANY_REQUESTS,
            detail="GitHub API rate limit exceeded. Configure GITHUB_TOKEN or retry later.",
        )

    if response.status_code >= 400:
        raise HTTPException(
            status_code=status.HTTP_502_BAD_GATEWAY,
            detail=f"GitHub API returned {response.status_code} while fetching {context}.",
        )


def _is_relevant_path(path: str) -> bool:
    posix = PurePosixPath(path)
    parts_lower = {part.lower() for part in posix.parts[:-1]}
    if parts_lower & IGNORED_DIR_PARTS:
        return False

    name_lower = posix.name.lower()
    if name_lower in IGNORED_FILENAMES:
        return False

    suffix_lower = posix.suffix.lower()
    if suffix_lower in IGNORED_EXTENSIONS:
        return False

    if suffix_lower and suffix_lower not in ALLOWED_SOURCE_EXTENSIONS:
        return False

    return True


def _rank_file_priority(path: str) -> tuple[int, int, str]:
    posix = PurePosixPath(path)
    name_lower = posix.name.lower()
    path_lower = path.lower()

    if name_lower in PRIORITY_FILENAMES:
        return (0, PRIORITY_FILENAMES.index(name_lower), path_lower)

    if name_lower.startswith("next.config.") or name_lower.startswith("tailwind.config."):
        return (0, len(PRIORITY_FILENAMES), path_lower)

    if any(seg in path_lower for seg in ("src/", "app/", "pages/", "components/", "routes/", "controllers/")):
        return (1, len(posix.parts), path_lower)

    if posix.suffix.lower() in {".html", ".css", ".js", ".ts", ".tsx", ".jsx", ".py", ".sql"}:
        return (2, len(posix.parts), path_lower)

    return (3, len(posix.parts), path_lower)


async def _fetch_file_content(
    client: httpx.AsyncClient,
    owner: str,
    repo: str,
    branch: str,
    path: str,
) -> Optional[RepoFileSnippet]:
    encoded_path = quote(path, safe="/")
    url = f"{GITHUB_API_BASE}/repos/{owner}/{repo}/contents/{encoded_path}"
    try:
        resp = await client.get(
            url,
            params={"ref": branch},
            headers=_build_github_headers(raw=True),
        )
    except httpx.HTTPError:
        return None

    if resp.status_code != status.HTTP_200_OK:
        return None

    text = resp.content.decode("utf-8", errors="replace")
    if len(text) > MAX_CHARS_PER_FILE:
        text = text[:MAX_CHARS_PER_FILE] + "\n... [truncated for audit budget]"

    return RepoFileSnippet(path=path, content=text)


async def fetch_repository_context(repo_url: str) -> RepoContext:
    """
    Fetch bounded repository metadata, file tree, package.json, and key source files
    from a public GitHub repository using async httpx.
    """
    owner, repo = parse_github_url(repo_url)
    normalized_url = f"https://github.com/{owner}/{repo}"

    try:
        async with httpx.AsyncClient(timeout=15.0, follow_redirects=True) as client:
            meta_resp = await client.get(
                f"{GITHUB_API_BASE}/repos/{owner}/{repo}",
                headers=_build_github_headers(),
            )
            _raise_for_github_error(meta_resp, "repository metadata")
            meta = meta_resp.json()

            default_branch = meta.get("default_branch") or "main"

            tree_resp = await client.get(
                f"{GITHUB_API_BASE}/repos/{owner}/{repo}/git/trees/{quote(default_branch, safe='')}",
                params={"recursive": "1"},
                headers=_build_github_headers(),
            )
            _raise_for_github_error(tree_resp, "repository file tree")
            tree_data = tree_resp.json()

            blob_paths = [
                item["path"]
                for item in tree_data.get("tree", [])
                if item.get("type") == "blob" and item.get("path")
            ]

            relevant_paths = [p for p in blob_paths if _is_relevant_path(p)]
            tree_paths = relevant_paths[:MAX_TREE_PATHS]
            prioritized = sorted(relevant_paths, key=_rank_file_priority)[:MAX_FILES_TO_FETCH]

            fetched = await asyncio.gather(
                *[
                    _fetch_file_content(client, owner, repo, default_branch, p)
                    for p in prioritized
                ]
            )
    except HTTPException:
        raise
    except httpx.TimeoutException as exc:
        raise HTTPException(
            status_code=status.HTTP_504_GATEWAY_TIMEOUT,
            detail="Timed out while fetching repository from GitHub.",
        ) from exc
    except httpx.HTTPError as exc:
        raise HTTPException(
            status_code=status.HTTP_502_BAD_GATEWAY,
            detail="Unable to communicate with GitHub API.",
        ) from exc

    snippets: list[RepoFileSnippet] = []
    package_json: Optional[str] = None
    total_chars = 0

    for item in fetched:
        if item is None:
            continue
        if item.path.lower() == "package.json":
            package_json = item.content
        if total_chars + len(item.content) > MAX_TOTAL_CHARS and len(snippets) > 0:
            break
        snippets.append(item)
        total_chars += len(item.content)

    return RepoContext(
        repo_url=normalized_url,
        full_name=meta.get("full_name") or f"{owner}/{repo}",
        default_branch=default_branch,
        language=meta.get("language"),
        description=meta.get("description"),
        tree_paths=tree_paths,
        package_json=package_json,
        files=snippets,
    )
