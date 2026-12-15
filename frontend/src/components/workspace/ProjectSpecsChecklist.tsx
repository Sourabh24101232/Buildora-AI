'use client';

import { BookMarked, CheckCircle2, Circle, FileCode } from 'lucide-react';
import { FormattedNoteText } from '@/components/workspace/TopicNotesPanel';
import type { ProjectVariantChoice } from '@/types/buildora';

interface ProjectSpecsChecklistProps {
  selectedVariant: ProjectVariantChoice | null;
  platformGuidance: string;
  onToggleSpec: (specId: string) => void;
}

/**
 * Interactive project expectations checklist displaying X/Y Specs Checked,
 * plain-text semantic spec badges (zero raw HTML angle brackets), and optional Platform Guidance.
 */
export function ProjectSpecsChecklist({
  selectedVariant,
  platformGuidance,
  onToggleSpec,
}: ProjectSpecsChecklistProps) {
  if (!selectedVariant && !platformGuidance.trim()) {
    return null;
  }

  const expectations = selectedVariant?.expectations ?? [];
  const totalCount = expectations.length;
  const checkedCount = expectations.filter((item) => item.checked).length;
  const allChecked = totalCount > 0 && checkedCount === totalCount;

  return (
    <div className="space-y-6">
      {selectedVariant && (
        <div className="p-4 bg-bg-surface border border-border-subtle rounded-sm space-y-3">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div className="flex items-center gap-2 min-w-0">
              <FileCode className="w-4 h-4 text-accent-gold shrink-0" />
              <h4 className="text-xs uppercase tracking-wider text-accent-gold font-semibold">
                Project Expectations &amp; Specs · {selectedVariant.title}
              </h4>
            </div>

            <span
              className={`text-[10px] font-mono px-2.5 py-0.5 rounded border shrink-0 ${
                allChecked
                  ? 'bg-status-emerald/15 border-status-emerald/45 text-status-emerald font-semibold'
                  : 'bg-bg-elevated border-border-subtle text-text-muted'
              }`}
            >
              {checkedCount}/{totalCount} Specs Checked
            </span>
          </div>

          <div className="space-y-2">
            {expectations.map((spec) => (
              <button
                key={spec.id}
                type="button"
                onClick={() => onToggleSpec(spec.id)}
                aria-pressed={spec.checked}
                className={`w-full text-left p-2.5 rounded-sm border flex items-start gap-3 transition-colors cursor-pointer ${
                  spec.checked
                    ? 'border-status-emerald/40 bg-status-emerald/10'
                    : 'border-border-subtle bg-bg-elevated hover:border-border-gold'
                }`}
              >
                {spec.checked ? (
                  <CheckCircle2 className="w-4 h-4 text-status-emerald shrink-0 mt-0.5" />
                ) : (
                  <Circle className="w-4 h-4 text-text-muted shrink-0 mt-0.5" />
                )}
                <span
                  className={`text-xs font-light leading-relaxed min-w-0 break-words ${
                    spec.checked ? 'text-text-primary' : 'text-text-secondary'
                  }`}
                >
                  <FormattedNoteText text={spec.label} />
                </span>
              </button>
            ))}
          </div>
        </div>
      )}

      {platformGuidance.trim().length > 0 && (
        <div className="p-4 bg-bg-surface border border-border-gold rounded-sm space-y-1.5">
          <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold flex items-center gap-1.5">
            <BookMarked className="w-3.5 h-3.5" /> Platform Guidance
          </span>
          <p className="text-xs sm:text-[13px] text-text-secondary font-light leading-relaxed">
            <FormattedNoteText text={platformGuidance} />
          </p>
        </div>
      )}
    </div>
  );
}
