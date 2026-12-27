export interface TocHeadingItem {
  id: string;
  text: string;
  level: 2 | 3;
}

/** Converts a Markdown heading string into a deterministic URL-safe anchor ID. */
export function slugifyHeading(value: string): string {
  return value
    .toLowerCase()
    .replace(/`([^`]+)`/g, '$1')
    .replace(/\[([^\]]+)\]\([^)]+\)/g, '$1')
    .replace(/[^a-z0-9\s-]/g, '')
    .trim()
    .replace(/\s+/g, '-')
    .replace(/-+/g, '-');
}

/** Strips inline Markdown syntax for clean Table of Contents labels. */
function stripInlineMarkdown(value: string): string {
  return value
    .replace(/`([^`]+)`/g, '$1')
    .replace(/\*\*([^*]+)\*\*/g, '$1')
    .replace(/\*([^*]+)\*/g, '$1')
    .replace(/\[([^\]]+)\]\([^)]+\)/g, '$1')
    .trim();
}

/**
 * Extracts h2 and h3 headings from Markdown while ignoring lines inside fenced code blocks.
 * Duplicate headings receive numeric suffixes matching the renderer's heading ID generator.
 */
export function extractMarkdownToc(markdown: string): TocHeadingItem[] {
  if (!markdown) return [];
  const lines = markdown.split(/\r?\n/);
  const items: TocHeadingItem[] = [];
  const seenCounts = new Map<string, number>();
  let inFence = false;

  for (const rawLine of lines) {
    const trimmed = rawLine.trim();
    if (/^(```|~~~)/.test(trimmed)) {
      inFence = !inFence;
      continue;
    }
    if (inFence) continue;

    const match = trimmed.match(/^(#{2,3})\s+(.+?)\s*#*$/);
    if (!match) continue;

    const level = match[1].length as 2 | 3;
    const text = stripInlineMarkdown(match[2]);
    if (!text) continue;

    const baseId = slugifyHeading(text) || `section-${items.length + 1}`;
    const count = seenCounts.get(baseId) ?? 0;
    seenCounts.set(baseId, count + 1);
    const id = count === 0 ? baseId : `${baseId}-${count + 1}`;

    items.push({ id, text, level });
  }

  return items;
}

/** Rough reading time estimate (minimum 1 min) based on ~200 words/minute. */
export function estimateReadingMinutes(text: string): number {
  const words = text
    .replace(/```[\s\S]*?```/g, ' ')
    .trim()
    .split(/\s+/)
    .filter(Boolean).length;
  return Math.max(1, Math.round(words / 200));
}

/** Parses an internal Buildora topic link (`topic://t-1-2` or `/workspace?topic=t-1-2`). */
export function parseInternalTopicId(href?: string): string | null {
  if (!href) return null;
  const trimmed = href.trim();

  if (trimmed.startsWith('topic://')) {
    const candidate = trimmed.slice('topic://'.length).split(/[?#]/)[0].trim();
    return /^[a-zA-Z0-9_-]+$/.test(candidate) ? candidate : null;
  }

  if (trimmed.startsWith('/workspace?')) {
    try {
      const url = new URL(trimmed, 'https://buildora.local');
      const topic = url.searchParams.get('topic')?.trim();
      return topic && /^[a-zA-Z0-9_-]+$/.test(topic) ? topic : null;
    } catch {
      return null;
    }
  }

  return null;
}
