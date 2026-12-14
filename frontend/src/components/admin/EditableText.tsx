'use client';

import {
  useEffect,
  useState,
  type KeyboardEvent,
  type MouseEvent,
} from 'react';
import { Check, Edit3, X } from 'lucide-react';

interface EditableTextProps {
  value: string;
  onSave: (nextValue: string) => void;
  multiline?: boolean;
  className?: string;
  placeholder?: string;
  ariaLabel?: string;
}

/**
 * Reusable inline editable text component for Admin CMS titles, headers, and specs.
 * Isolates click propagation so toggling edits inside accordion headers never collapses cards.
 */
export function EditableText({
  value,
  onSave,
  multiline = false,
  className = '',
  placeholder = 'Enter text...',
  ariaLabel = 'Edit field value',
}: EditableTextProps) {
  const [isEditing, setIsEditing] = useState<boolean>(false);
  const [draft, setDraft] = useState<string>(value);

  useEffect(() => {
    setDraft(value);
  }, [value]);

  const handleCommit = (event?: MouseEvent | KeyboardEvent) => {
    if (event) event.stopPropagation();
    const trimmed = draft.trim();
    if (trimmed.length > 0) {
      onSave(trimmed);
    } else {
      setDraft(value);
    }
    setIsEditing(false);
  };

  const handleCancel = (event?: MouseEvent | KeyboardEvent) => {
    if (event) event.stopPropagation();
    setDraft(value);
    setIsEditing(false);
  };

  if (isEditing) {
    return (
      <span
        onClick={(event) => event.stopPropagation()}
        className="inline-flex flex-wrap items-center gap-1.5 w-full max-w-2xl z-20"
      >
        {multiline ? (
          <textarea
            rows={2}
            autoFocus
            value={draft}
            placeholder={placeholder}
            aria-label={ariaLabel}
            onChange={(event) => setDraft(event.target.value)}
            onKeyDown={(event) => {
              if (event.key === 'Escape') {
                handleCancel(event);
              }
            }}
            className="flex-1 min-w-[220px] bg-bg-elevated border border-border-gold px-2.5 py-1.5 text-xs text-text-primary rounded-sm focus:outline-none leading-relaxed"
          />
        ) : (
          <input
            type="text"
            autoFocus
            value={draft}
            placeholder={placeholder}
            aria-label={ariaLabel}
            onChange={(event) => setDraft(event.target.value)}
            onKeyDown={(event) => {
              if (event.key === 'Enter') {
                event.preventDefault();
                handleCommit(event);
              }
              if (event.key === 'Escape') {
                event.preventDefault();
                handleCancel(event);
              }
            }}
            className="flex-1 min-w-[180px] bg-bg-elevated border border-border-gold px-2.5 py-1 text-xs text-text-primary rounded-sm focus:outline-none"
          />
        )}

        <button
          type="button"
          onClick={(event) => handleCommit(event)}
          title="Confirm Edit"
          aria-label="Confirm Edit"
          className="p-1.5 bg-status-emerald hover:opacity-90 text-[#0A0A0B] rounded-sm transition-opacity cursor-pointer"
        >
          <Check className="w-3 h-3 stroke-[2.5]" />
        </button>

        <button
          type="button"
          onClick={(event) => handleCancel(event)}
          title="Cancel Edit"
          aria-label="Cancel Edit"
          className="p-1.5 bg-bg-elevated border border-border-subtle hover:border-border-gold text-text-muted hover:text-text-primary rounded-sm transition-colors cursor-pointer"
        >
          <X className="w-3 h-3" />
        </button>
      </span>
    );
  }

  return (
    <span className={`inline-flex items-center gap-2 group/edit ${className}`}>
      <span>{value}</span>
      <button
        type="button"
        onClick={(event) => {
          event.stopPropagation();
          setDraft(value);
          setIsEditing(true);
        }}
        title="Edit Text"
        aria-label={`Edit ${value}`}
        className="p-1 rounded-sm bg-accent-gold-tint border border-border-gold text-accent-gold opacity-75 group-hover/edit:opacity-100 hover:bg-accent-gold hover:text-[#0A0A0B] transition-all shrink-0 cursor-pointer"
      >
        <Edit3 className="w-3 h-3" />
      </button>
    </span>
  );
}
