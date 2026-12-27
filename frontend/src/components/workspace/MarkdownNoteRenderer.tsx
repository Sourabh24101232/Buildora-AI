'use client';

import { type ReactNode } from 'react';
import ReactMarkdown, { type Components } from 'react-markdown';
import remarkGfm from 'remark-gfm';
import rehypeSanitize, { defaultSchema } from 'rehype-sanitize';
import { ArrowUpRight, ExternalLink } from 'lucide-react';
import { parseInternalTopicId, slugifyHeading } from '@/lib/markdownUtils';

interface MarkdownNoteRendererProps {
  markdown: string;
  idPrefix?: string;
  onNavigateTopic?: (topicId: string) => void;
  className?: string;
}

const SANITIZE_SCHEMA = {
  ...defaultSchema,
  protocols: {
    ...defaultSchema.protocols,
    href: ['http', 'https', 'mailto', 'topic'],
  },
};

function safeUrlTransform(url: string): string {
  const trimmed = url.trim();
  if (trimmed.startsWith('#')) return trimmed;
  if (/^topic:\/\/[a-zA-Z0-9_-]+([?#].*)?$/.test(trimmed)) return trimmed;
  if (/^\/workspace\?/.test(trimmed)) return trimmed;
  if (/^https?:\/\//i.test(trimmed)) return trimmed;
  if (/^mailto:/i.test(trimmed)) return trimmed;
  return '';
}

function extractNodeText(children: ReactNode): string {
  if (typeof children === 'string' || typeof children === 'number') {
    return String(children);
  }
  if (Array.isArray(children)) {
    return children.map(extractNodeText).join('');
  }
  if (children && typeof children === 'object' && 'props' in children) {
    const props = (children as { props?: { children?: ReactNode } }).props;
    return extractNodeText(props?.children);
  }
  return '';
}

/**
 * Safe, sanitized GFM Markdown renderer for rich platform notes.
 * Preserves angle brackets inside code blocks and routes `topic://` links inside Buildora.
 */
export function MarkdownNoteRenderer({
  markdown,
  idPrefix = '',
  onNavigateTopic,
  className = '',
}: MarkdownNoteRendererProps) {
  if (!markdown) return null;

  const seenIds = new Map<string, number>();

  const nextHeadingId = (children: ReactNode) => {
    const text = extractNodeText(children);
    const base = slugifyHeading(text) || 'section';
    const count = seenIds.get(base) ?? 0;
    seenIds.set(base, count + 1);
    const slug = count === 0 ? base : `${base}-${count + 1}`;
    return idPrefix ? `${idPrefix}${slug}` : slug;
  };

  const components: Components = {
    h1: ({ children }) => (
      <h2 className="font-serif text-xl sm:text-2xl text-text-primary mt-6 mb-3 pb-2 border-b border-border-subtle first:mt-0">
        {children}
      </h2>
    ),
    h2: ({ children }) => {
      const id = nextHeadingId(children);
      return (
        <h2
          id={id}
          className="font-serif text-lg sm:text-xl text-text-primary mt-7 mb-2.5 pb-1.5 border-b border-border-subtle/80 scroll-mt-6 first:mt-0"
        >
          {children}
        </h2>
      );
    },
    h3: ({ children }) => {
      const id = nextHeadingId(children);
      return (
        <h3
          id={id}
          className="text-[15px] font-semibold text-accent-gold mt-5 mb-2 tracking-wide scroll-mt-6"
        >
          {children}
        </h3>
      );
    },
    h4: ({ children }) => (
      <h4 className="text-sm font-semibold text-text-primary mt-4 mb-1.5">{children}</h4>
    ),
    p: ({ children }) => (
      <p className="text-[14.5px] leading-[1.75] text-text-secondary my-2.5">{children}</p>
    ),
    ul: ({ children }) => (
      <ul className="list-disc pl-5 my-2.5 space-y-1.5 text-[14.5px] leading-[1.7] text-text-secondary marker:text-accent-gold">
        {children}
      </ul>
    ),
    ol: ({ children }) => (
      <ol className="list-decimal pl-5 my-2.5 space-y-1.5 text-[14.5px] leading-[1.7] text-text-secondary marker:text-accent-gold marker:font-mono marker:text-xs">
        {children}
      </ol>
    ),
    li: ({ children }) => <li className="pl-1">{children}</li>,
    strong: ({ children }) => (
      <strong className="font-semibold text-text-primary">{children}</strong>
    ),
    em: ({ children }) => <em className="italic text-text-primary/90">{children}</em>,
    blockquote: ({ children }) => (
      <blockquote className="my-4 pl-4 pr-3 py-2.5 border-l-2 border-accent-gold bg-accent-gold-tint/40 rounded-r-sm text-[14px] text-text-secondary [&>p]:my-1">
        {children}
      </blockquote>
    ),
    hr: () => <hr className="my-6 border-border-subtle" />,
    table: ({ children }) => (
      <div className="my-4 overflow-x-auto rounded-sm border border-border-subtle bg-bg-surface">
        <table className="w-full text-left border-collapse text-[13px]">{children}</table>
      </div>
    ),
    thead: ({ children }) => (
      <thead className="bg-bg-elevated border-b border-border-subtle">{children}</thead>
    ),
    th: ({ children }) => (
      <th className="px-3.5 py-2.5 text-[11px] uppercase tracking-wider font-semibold text-accent-gold whitespace-nowrap">
        {children}
      </th>
    ),
    td: ({ children }) => (
      <td className="px-3.5 py-2.5 border-t border-border-subtle/70 text-text-secondary align-top leading-relaxed">
        {children}
      </td>
    ),
    pre: ({ children }) => (
      <pre className="my-4 p-4 overflow-x-auto rounded-sm bg-bg-primary border border-border-subtle font-mono text-[12.5px] leading-relaxed text-text-primary">
        {children}
      </pre>
    ),
    code: ({ className: codeClassName, children }) => {
      const isBlock = Boolean(codeClassName && codeClassName.startsWith('language-'));
      if (isBlock) {
        return <code className={codeClassName}>{children}</code>;
      }
      return (
        <code className="px-1.5 py-0.5 mx-0.5 rounded font-mono text-[12px] bg-bg-surface border border-border-subtle text-accent-gold break-words">
          {children}
        </code>
      );
    },
    a: ({ href, children }) => {
      const internalTopicId = parseInternalTopicId(href);
      if (internalTopicId) {
        return (
          <button
            type="button"
            onClick={() => onNavigateTopic?.(internalTopicId)}
            title="Jump to this topic in Buildora"
            className="inline-flex items-baseline gap-0.5 font-medium text-accent-gold underline decoration-accent-gold/45 underline-offset-2 hover:decoration-accent-gold hover:text-accent-gold-hover transition-colors cursor-pointer"
          >
            <span>{children}</span>
            <ArrowUpRight className="w-3 h-3 self-center shrink-0" />
          </button>
        );
      }

      if (href?.startsWith('#')) {
        const targetId = idPrefix ? `${idPrefix}${href.slice(1)}` : href.slice(1);
        return (
          <a
            href={`#${targetId}`}
            onClick={(event) => {
              event.preventDefault();
              document.getElementById(targetId)?.scrollIntoView({ behavior: 'smooth', block: 'start' });
            }}
            className="font-medium text-accent-gold underline decoration-accent-gold/45 underline-offset-2 hover:decoration-accent-gold"
          >
            {children}
          </a>
        );
      }

      return (
        <a
          href={href}
          target="_blank"
          rel="noopener noreferrer"
          className="inline-flex items-baseline gap-0.5 font-medium text-accent-gold underline decoration-accent-gold/45 underline-offset-2 hover:decoration-accent-gold"
        >
          <span>{children}</span>
          <ExternalLink className="w-3 h-3 self-center shrink-0" />
        </a>
      );
    },
  };

  return (
    <div className={`min-w-0 max-w-none ${className}`}>
      <ReactMarkdown
        remarkPlugins={[remarkGfm]}
        rehypePlugins={[[rehypeSanitize, SANITIZE_SCHEMA]]}
        urlTransform={safeUrlTransform}
        components={components}
      >
        {markdown}
      </ReactMarkdown>
    </div>
  );
}
