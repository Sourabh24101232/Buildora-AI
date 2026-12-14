'use client';

import { useState } from 'react';
import { BookMarked, FileCode, Plus, Sparkles, Trash2 } from 'lucide-react';
import { EditableText } from '@/components/admin/EditableText';
import type {
  AdminProjectSpec,
  AdminProjectStep,
  Difficulty,
} from '@/types/buildora';

interface AdminProjectEditorProps {
  step: AdminProjectStep;
  mutating?: boolean;
  onUpdateVariantTitle: (variantId: string, nextTitle: string) => void;
  onAddSpec: (variantId: string) => void;
  onUpdateSpecLabel: (variantId: string, specId: string, nextLabel: string) => void;
  onRequestDeleteSpec: (variantId: string, spec: AdminProjectSpec) => void;
  onPlatformNotesChange: (nextNotes: string) => void;
}

const VARIANT_BADGE_STYLES: Record<Difficulty, string> = {
  Beginner: 'bg-status-emerald/15 border border-status-emerald/45 text-status-emerald',
  Intermediate: 'bg-status-amber/15 border border-status-amber/45 text-status-amber',
  Advanced: 'bg-status-rose/15 border border-status-rose/45 text-status-rose',
};

/**
 * Admin Project Milestone editor for renaming 3 Implementation Variants, adding/editing/deleting
 * variant specs, and updating Official Platform Reference Notes synced via Save / Ctrl+S.
 */
export function AdminProjectEditor({
  step,
  mutating = false,
  onUpdateVariantTitle,
  onAddSpec,
  onUpdateSpecLabel,
  onRequestDeleteSpec,
  onPlatformNotesChange,
}: AdminProjectEditorProps) {
  const [selectedVariantId, setSelectedVariantId] = useState<string>(
    step.choices[0]?.id ?? ''
  );

  const activeVariant =
    step.choices.find((choice) => choice.id === selectedVariantId) ??
    step.choices[0] ??
    null;

  return (
    <div className="space-y-6">
      {/* 3 Implementation Variants */}
      {step.choices.length > 0 && (
        <div className="p-4 bg-bg-surface border border-border-gold rounded-sm space-y-3">
          <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold flex items-center gap-1.5">
            <Sparkles className="w-3.5 h-3.5" />
            <span>3 Implementation Variants (Click Edit Icon to Rename)</span>
          </span>

          <div className="grid md:grid-cols-3 gap-3">
            {step.choices.map((choice) => {
              const isSelected = activeVariant?.id === choice.id;
              return (
                <div
                  key={choice.id}
                  role="button"
                  tabIndex={0}
                  onClick={() => setSelectedVariantId(choice.id)}
                  onKeyDown={(event) => {
                    if (event.key === 'Enter' || event.key === ' ') {
                      event.preventDefault();
                      setSelectedVariantId(choice.id);
                    }
                  }}
                  aria-pressed={isSelected}
                  className={`p-3.5 text-left border rounded-sm cursor-pointer transition-all flex flex-col justify-between ${
                    isSelected
                      ? 'bg-accent-gold-tint border-border-gold text-text-primary font-medium'
                      : 'bg-bg-elevated border-border-subtle text-text-muted hover:text-text-primary hover:border-border-gold'
                  }`}
                >
                  <div>
                    <div className="flex items-center justify-between gap-2 mb-2">
                      <span
                        className={`text-[9px] uppercase tracking-wider px-2 py-0.5 rounded font-semibold ${
                          VARIANT_BADGE_STYLES[choice.difficulty]
                        }`}
                      >
                        {choice.difficulty}
                      </span>

                      <span
                        className={`text-[9px] uppercase tracking-wider ${
                          isSelected ? 'text-accent-gold' : 'text-text-muted'
                        }`}
                      >
                        {isSelected ? '✓ Active Spec' : 'Preview Spec'}
                      </span>
                    </div>

                    <div className="text-xs font-serif leading-snug text-text-primary">
                      <EditableText
                        value={choice.title}
                        onSave={(val) => onUpdateVariantTitle(choice.id, val)}
                      />
                    </div>
                  </div>
                </div>
              );
            })}
          </div>
        </div>
      )}

      {/* Editable Project Expectations & Specs */}
      {activeVariant && (
        <div className="p-4 bg-bg-surface border border-border-subtle rounded-sm space-y-3">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div className="flex items-center gap-2 min-w-0">
              <FileCode className="w-4 h-4 text-accent-gold shrink-0" />
              <h4 className="text-xs uppercase tracking-wider text-accent-gold font-semibold">
                Project Expectations &amp; Specs — {activeVariant.title}
              </h4>
            </div>

            <button
              type="button"
              disabled={mutating}
              onClick={() => onAddSpec(activeVariant.id)}
              className="border border-border-subtle hover:border-border-gold bg-bg-elevated text-text-primary px-2.5 py-1 text-[10px] uppercase tracking-wider rounded-sm inline-flex items-center gap-1 transition-colors disabled:opacity-60 cursor-pointer"
            >
              <Plus className="w-3 h-3 text-accent-gold" /> Add Spec
            </button>
          </div>

          {activeVariant.expectations.length === 0 ? (
            <p className="text-xs text-text-muted italic py-2">
              No specs yet for this variant — click &quot;Add Spec&quot; above.
            </p>
          ) : (
            <ul className="space-y-2 text-xs font-light">
              {activeVariant.expectations.map((spec) => (
                <li
                  key={spec.id}
                  className="flex items-start justify-between gap-3 p-2.5 rounded-sm bg-bg-elevated border border-border-subtle"
                >
                  <div className="flex-1 min-w-0 text-text-secondary">
                    <EditableText
                      value={spec.label}
                      multiline
                      onSave={(val) => onUpdateSpecLabel(activeVariant.id, spec.id, val)}
                    />
                  </div>

                  <button
                    type="button"
                    onClick={() => onRequestDeleteSpec(activeVariant.id, spec)}
                    title="Delete Spec"
                    aria-label={`Delete spec ${spec.label}`}
                    className="p-1 rounded-sm text-text-muted hover:text-status-rose transition-colors shrink-0 cursor-pointer"
                  >
                    <Trash2 className="w-3.5 h-3.5" />
                  </button>
                </li>
              ))}
            </ul>
          )}
        </div>
      )}

      {/* Official Platform Reference Notes for Project Step */}
      <div className="p-4 bg-bg-surface border border-border-gold rounded-sm space-y-2.5">
        <div className="flex items-center justify-between gap-2">
          <span className="text-xs uppercase tracking-wider text-accent-gold font-semibold flex items-center gap-2">
            <BookMarked className="w-4 h-4" />
            <span>Official Platform Reference Notes</span>
          </span>
          <span className="text-[9px] uppercase tracking-wider text-text-muted">
            Synced via Save / Ctrl+S
          </span>
        </div>

        <textarea
          rows={3}
          placeholder="Write official architectural guidance & platform notes for this project milestone..."
          value={step.platformNotes}
          onChange={(event) => onPlatformNotesChange(event.target.value)}
          aria-label={`Official Platform Reference Notes for ${step.title}`}
          className="w-full bg-bg-elevated border border-border-subtle p-3 text-xs text-text-primary placeholder:text-text-muted focus:border-border-gold focus:outline-none rounded-sm leading-relaxed"
        />
      </div>
    </div>
  );
}
