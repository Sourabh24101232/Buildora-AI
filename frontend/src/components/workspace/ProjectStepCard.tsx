'use client';

import type { ReactNode } from 'react';
import { Sparkles, Trophy } from 'lucide-react';
import type { Difficulty, ProjectStep, ProjectVariantChoice } from '@/types/buildora';

export type ProjectSubTab = 'build' | 'hall';

interface ProjectStepCardProps {
  step: ProjectStep;
  activeTab: ProjectSubTab;
  onTabChange: (tab: ProjectSubTab) => void;
  onSelectVariant: (variantId: string) => void;
  isSavingVariant?: boolean;
  hallCount?: number;
  renderSpecsSection?: (
    step: ProjectStep,
    selectedVariant: ProjectVariantChoice | null
  ) => ReactNode;
  renderAuditSection?: (
    step: ProjectStep,
    selectedVariant: ProjectVariantChoice | null
  ) => ReactNode;
  renderHallSection?: (
    step: ProjectStep,
    selectedVariant: ProjectVariantChoice | null
  ) => ReactNode;
}

const VARIANT_DIFFICULTY_STYLES: Record<Difficulty, string> = {
  Beginner: 'bg-status-emerald/15 border border-status-emerald/40 text-status-emerald',
  Intermediate: 'bg-status-amber/15 border border-status-amber/40 text-status-amber',
  Advanced: 'bg-status-rose/15 border border-status-rose/40 text-status-rose',
};

/**
 * Project Milestone card body displaying the two-tab switcher (My Build & AI Audit vs.
 * Hall of Craftsmanship) and the 3-column Implementation Variant track selector.
 */
export function ProjectStepCard({
  step,
  activeTab,
  onTabChange,
  onSelectVariant,
  isSavingVariant = false,
  hallCount,
  renderSpecsSection,
  renderAuditSection,
  renderHallSection,
}: ProjectStepCardProps) {
  const selectedVariant =
    step.choices.find((choice) => choice.id === step.selectedVariantId) ??
    step.choices[0] ??
    null;

  const isEligibleForHall =
    step.latestAudit !== null && step.latestAudit.overallScore >= 90;

  return (
    <div className="space-y-6">
      {/* Tab Switcher: My Build & AI Audit vs Hall of Craftsmanship */}
      <div className="flex flex-wrap items-center justify-between gap-3 border-b border-border-subtle pb-3">
        <div className="inline-flex items-center gap-2" role="tablist">
          <button
            type="button"
            role="tab"
            aria-selected={activeTab === 'build'}
            onClick={() => onTabChange('build')}
            className={`px-3.5 py-1.5 text-[10px] uppercase tracking-widest rounded-sm border transition-all cursor-pointer ${
              activeTab === 'build'
                ? 'bg-accent-gold-tint border-border-gold text-accent-gold font-semibold'
                : 'bg-bg-surface border-border-subtle text-text-muted hover:text-text-primary'
            }`}
          >
            My Build &amp; AI Audit
          </button>

          <button
            type="button"
            role="tab"
            aria-selected={activeTab === 'hall'}
            onClick={() => onTabChange('hall')}
            className={`px-3.5 py-1.5 text-[10px] uppercase tracking-widest rounded-sm border transition-all inline-flex items-center gap-1.5 cursor-pointer ${
              activeTab === 'hall'
                ? 'bg-accent-gold-tint border-border-gold text-accent-gold font-semibold'
                : 'bg-bg-surface border-border-subtle text-text-muted hover:text-text-primary'
            }`}
          >
            <Trophy className="w-3 h-3 text-accent-gold" />
            <span>
              Hall of Craftsmanship
              {typeof hallCount === 'number' ? ` (${hallCount})` : ''}
            </span>
          </button>
        </div>

        {isEligibleForHall && (
          <span className="text-[10px] uppercase tracking-wider text-status-emerald font-medium">
            ★ Eligible for Hall of Craftsmanship
          </span>
        )}
      </div>

      {activeTab === 'hall' ? (
        renderHallSection ? (
          renderHallSection(step, selectedVariant)
        ) : (
          <div className="p-5 bg-bg-surface border border-border-gold rounded-sm space-y-2">
            <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold flex items-center gap-1.5">
              <Trophy className="w-3.5 h-3.5" /> Hall of Craftsmanship — Top Audited Architectures
            </span>
            <p className="text-xs text-text-muted font-light">
              Peer showcase gallery and score ≥ 90 opt-in controls will load here in Step 40.
            </p>
          </div>
        )
      ) : (
        <div className="space-y-6">
          {/* Choose 1 of 3 Implementation Variants */}
          <div className="p-4 bg-bg-surface border border-border-gold rounded-sm space-y-3">
            <div className="flex items-center justify-between gap-2">
              <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold flex items-center gap-1.5">
                <Sparkles className="w-3.5 h-3.5" /> Choose 1 of 3 Implementation Variants
              </span>
              {isSavingVariant && (
                <span className="text-[10px] font-mono text-text-muted">Saving track...</span>
              )}
            </div>

            <div className="grid md:grid-cols-3 gap-3">
              {step.choices.map((choice) => {
                const isSelected = selectedVariant?.id === choice.id;
                return (
                  <button
                    key={choice.id}
                    type="button"
                    disabled={isSavingVariant}
                    onClick={() => {
                      if (!isSelected) {
                        onSelectVariant(choice.id);
                      }
                    }}
                    aria-pressed={isSelected}
                    className={`p-3.5 text-left border rounded-sm transition-all flex flex-col justify-between cursor-pointer disabled:opacity-70 ${
                      isSelected
                        ? 'bg-accent-gold-tint border-border-gold text-text-primary font-medium'
                        : 'bg-bg-elevated border-border-subtle text-text-muted hover:text-text-primary hover:border-border-gold'
                    }`}
                  >
                    <div>
                      <div className="flex items-center justify-between gap-2 mb-2">
                        <span
                          className={`text-[9px] uppercase tracking-wider px-2 py-0.5 rounded font-semibold ${
                            VARIANT_DIFFICULTY_STYLES[choice.difficulty]
                          }`}
                        >
                          {choice.difficulty}
                        </span>
                        <span
                          className={`text-[9px] uppercase tracking-wider font-medium ${
                            isSelected ? 'text-accent-gold' : 'text-text-muted'
                          }`}
                        >
                          {isSelected ? '✓ Selected' : 'Select Track'}
                        </span>
                      </div>
                      <div className="text-xs font-serif leading-snug text-text-primary">
                        {choice.title}
                      </div>
                    </div>
                  </button>
                );
              })}
            </div>
          </div>

          {renderSpecsSection ? renderSpecsSection(step, selectedVariant) : null}
          {renderAuditSection ? renderAuditSection(step, selectedVariant) : null}
        </div>
      )}
    </div>
  );
}
