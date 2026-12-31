'use client';

import { useEffect, useState, type ReactNode } from 'react';
import { Cpu, Github, Lightbulb, RefreshCw, Save, Trophy } from 'lucide-react';
import toast from 'react-hot-toast';
import { AuditHistoryTimeline } from '@/components/workspace/AuditHistoryTimeline';
import type {
  ProjectAuditHistoryEntry,
  ProjectStep,
  ProjectVariantChoice,
} from '@/types/buildora';

interface ProjectAuditPanelProps {
  step: ProjectStep;
  selectedVariant: ProjectVariantChoice | null;
  isAuditing: boolean;
  isSavingLearnings: boolean;
  isTogglingShowcase?: boolean;
  cachedAuditHistory?: ProjectAuditHistoryEntry[];
  auditHistoryRefreshKey?: number;
  onAuditHistoryLoaded?: (stepId: string, audits: ProjectAuditHistoryEntry[]) => void;
  onRunAudit: (repoUrl: string, variantId?: string) => Promise<void>;
  onSaveProjectState: (payload: { repoUrl?: string; learnings?: string }) => Promise<void>;
  onToggleShowcase?: () => void;
  showcaseSlot?: ReactNode;
}

const GITHUB_URL_RE = /^https:\/\/(?:www\.)?github\.com\/([A-Za-z0-9_.-]+)\/([A-Za-z0-9_.-]+?)(?:\.git)?\/?$/;

function getScoreBadgeClass(score: number): string {
  if (score >= 90) return 'text-status-emerald';
  if (score >= 75) return 'text-status-amber';
  return 'text-status-rose';
}

/**
 * GitHub Repository AI Code Audit form, 4-category rubric scorecard bars,
 * actionable improvement tips, and persisted Key Architectural Learnings editor.
 */
export function ProjectAuditPanel({
  step,
  selectedVariant,
  isAuditing,
  isSavingLearnings,
  isTogglingShowcase = false,
  cachedAuditHistory,
  auditHistoryRefreshKey = 0,
  onAuditHistoryLoaded,
  onRunAudit,
  onSaveProjectState,
  onToggleShowcase,
  showcaseSlot,
}: ProjectAuditPanelProps) {
  const [repoInput, setRepoInput] = useState<string>(step.repoUrl);
  const [learningsInput, setLearningsInput] = useState<string>(step.projectLearnings);

  useEffect(() => {
    setRepoInput(step.repoUrl);
  }, [step.repoUrl]);

  useEffect(() => {
    setLearningsInput(step.projectLearnings);
  }, [step.projectLearnings]);

  const audit = step.latestAudit;
  const learningsDirty = learningsInput !== step.projectLearnings;

  const handleEvaluateClick = () => {
    const trimmed = repoInput.trim();
    if (!GITHUB_URL_RE.test(trimmed)) {
      toast.error('Provide a valid public https://github.com/<owner>/<repo> URL.');
      return;
    }
    void onRunAudit(trimmed, selectedVariant?.id);
  };

  const handleRepoBlur = () => {
    const trimmed = repoInput.trim();
    if (trimmed === step.repoUrl) return;
    if (trimmed.length > 0 && !GITHUB_URL_RE.test(trimmed)) return;
    void onSaveProjectState({ repoUrl: trimmed });
  };

  const handleSaveLearningsClick = () => {
    void onSaveProjectState({ learnings: learningsInput });
  };

  const handleLearningsBlur = () => {
    if (!learningsDirty || isSavingLearnings) return;
    void onSaveProjectState({ learnings: learningsInput });
  };

  return (
    <div className="p-4 sm:p-5 bg-bg-surface border border-border-subtle rounded-sm space-y-4">
      {/* Header Row */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
        <span className="text-xs uppercase tracking-wider text-text-primary font-semibold flex items-center gap-2">
          <Github className="w-4 h-4 text-accent-gold" />
          <span>GitHub Repository AI Code Audit</span>
        </span>

        {audit && (
          <div className="flex items-center gap-2">
            <span
              className={`text-xs font-serif font-semibold ${getScoreBadgeClass(
                audit.overallScore
              )}`}
            >
              AI Audit Score: {audit.overallScore}/100
            </span>

            {audit.scoreDelta !== 0 && (
              <span
                className={`text-[10px] px-2 py-0.5 rounded font-mono border ${
                  audit.scoreDelta > 0
                    ? 'bg-status-emerald/15 text-status-emerald border-status-emerald/40'
                    : 'bg-status-rose/15 text-status-rose border-status-rose/40'
                }`}
              >
                {audit.scoreDelta > 0 ? `+${audit.scoreDelta}` : audit.scoreDelta} pts
              </span>
            )}
          </div>
        )}
      </div>

      {/* Hall of Craftsmanship Opt-In Strip (Strictly unlocked only when score >= 90) */}
      {showcaseSlot ??
        (audit && audit.overallScore >= 90 && onToggleShowcase ? (
          <div className="p-3.5 bg-accent-gold-tint border border-border-gold rounded-sm flex flex-col sm:flex-row sm:items-center justify-between gap-3">
            <div className="flex items-center gap-2.5 min-w-0">
              <Trophy className="w-4 h-4 text-accent-gold shrink-0" />
              <div className="min-w-0">
                <span className="text-[10px] uppercase tracking-wider text-accent-gold font-semibold block">
                  Craftsmanship Distinction Unlocked ({audit.overallScore}/100)
                </span>
                <span className="text-xs text-text-secondary font-light">
                  Opt-in to showcase your repository on this step&apos;s Hall of Craftsmanship tab.
                </span>
              </div>
            </div>

            <button
              type="button"
              disabled={isTogglingShowcase}
              onClick={onToggleShowcase}
              aria-pressed={audit.isShowcased}
              className={`px-3.5 py-1.5 text-[10px] uppercase tracking-widest rounded-sm border transition-all shrink-0 cursor-pointer disabled:opacity-60 ${
                audit.isShowcased
                  ? 'bg-status-emerald/15 border-status-emerald/50 text-status-emerald font-semibold'
                  : 'bg-accent-gold hover:bg-accent-gold-hover border-transparent text-[#0A0A0B] font-semibold'
              }`}
            >
              {isTogglingShowcase
                ? 'Updating...'
                : audit.isShowcased
                  ? '✓ Showcased Publicly'
                  : 'Showcase Repository'}
            </button>
          </div>
        ) : null)}

      {/* Repository URL Input & Evaluate CTA */}
      <div className="flex flex-col sm:flex-row gap-3">
        <input
          type="url"
          value={repoInput}
          onChange={(event) => setRepoInput(event.target.value)}
          onBlur={handleRepoBlur}
          placeholder="https://github.com/username/project-repository"
          aria-label={`GitHub repository URL for ${step.title}`}
          className="flex-1 min-w-0 w-full bg-bg-elevated border border-border-subtle px-3.5 py-2.5 text-xs font-mono text-text-primary placeholder:text-text-muted focus:border-border-gold focus:outline-none rounded-sm transition-colors"
        />

        <button
          type="button"
          onClick={handleEvaluateClick}
          disabled={isAuditing || !repoInput.trim()}
          className="bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-5 py-2.5 text-[10px] uppercase tracking-widest rounded-sm inline-flex items-center justify-center gap-2 disabled:opacity-50 transition-colors cursor-pointer shrink-0"
        >
          {isAuditing ? (
            <>
              <RefreshCw className="w-3.5 h-3.5 animate-spin" />
              <span>Auditing Repo...</span>
            </>
          ) : (
            <>
              <Cpu className="w-3.5 h-3.5" />
              <span>Evaluate with AI</span>
            </>
          )}
        </button>
      </div>

      {/* 4-Category Diagnostic Scorecard */}
      {audit && (
        <div className="pt-4 border-t border-border-subtle space-y-4">
          {audit.summary && (
            <p className="text-xs text-text-secondary leading-relaxed">{audit.summary}</p>
          )}

          <div className="grid sm:grid-cols-2 gap-3">
            {audit.categoryScores.map((category) => (
              <div
                key={category.name}
                className="p-3 bg-bg-elevated border border-border-subtle rounded-sm space-y-2"
              >
                <div className="flex justify-between items-center gap-2 text-[11px]">
                  <span className="text-text-secondary font-medium">{category.name}</span>
                  <span className="text-accent-gold font-mono font-semibold shrink-0">
                    {category.score}%
                  </span>
                </div>

                <div className="h-1.5 bg-bg-surface rounded-full overflow-hidden">
                  <div
                    className="h-full bg-accent-gold rounded-full transition-all duration-500"
                    style={{ width: `${Math.max(0, Math.min(100, category.score))}%` }}
                  />
                </div>

                {category.feedback && (
                  <p className="text-[11px] text-text-muted font-light leading-relaxed">
                    {category.feedback}
                  </p>
                )}
              </div>
            ))}
          </div>

          {audit.tips.length > 0 && (
            <div className="p-3.5 bg-bg-elevated border border-border-subtle rounded-sm space-y-2">
              <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold flex items-center gap-1.5">
                <Lightbulb className="w-3.5 h-3.5" /> Actionable Architecture Tips
              </span>
              <ul className="space-y-1.5 list-disc list-inside text-xs text-text-secondary font-light leading-relaxed">
                {audit.tips.map((tip, index) => (
                  <li key={index}>{tip}</li>
                ))}
              </ul>
            </div>
          )}

          {onAuditHistoryLoaded && (
            <AuditHistoryTimeline
              stepId={step.id}
              auditCount={step.auditCount ?? 1}
              scoreTrail={step.scoreTrail ?? [audit.overallScore]}
              cachedAudits={cachedAuditHistory}
              refreshKey={auditHistoryRefreshKey}
              onHistoryLoaded={onAuditHistoryLoaded}
            />
          )}
        </div>
      )}

      {/* Key Architectural Learnings */}
      <div className="pt-2 space-y-2">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <label
            htmlFor={`learnings-${step.id}`}
            className="block text-[10px] uppercase tracking-widest text-text-muted"
          >
            Key Architectural Learnings from This Project
          </label>
          <button
            type="button"
            disabled={isSavingLearnings || !learningsDirty}
            onClick={handleSaveLearningsClick}
            className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-sm border border-border-subtle bg-bg-elevated text-[10px] uppercase tracking-wider text-text-secondary hover:border-border-gold hover:text-accent-gold disabled:opacity-50 transition-colors cursor-pointer"
          >
            <Save className="w-3 h-3" />
            <span>{isSavingLearnings ? 'Saving...' : 'Save Learnings'}</span>
          </button>
        </div>

        <textarea
          id={`learnings-${step.id}`}
          rows={3}
          value={learningsInput}
          onChange={(event) => setLearningsInput(event.target.value)}
          onBlur={handleLearningsBlur}
          placeholder="Document edge cases solved, refactoring insights, or performance takeaways..."
          className="w-full bg-bg-elevated border border-border-subtle p-3 text-xs text-text-primary placeholder:text-text-muted focus:border-border-gold focus:outline-none rounded-sm leading-relaxed transition-colors"
        />
      </div>
    </div>
  );
}
