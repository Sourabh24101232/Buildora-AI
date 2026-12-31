'use client';

import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { useAuth } from '@clerk/nextjs';
import {
  AlertCircle,
  CheckCircle2,
  ChevronDown,
  ChevronRight,
  ChevronUp,
  ExternalLink,
  History,
  RefreshCw,
  Sparkles,
  Trophy,
} from 'lucide-react';
import toast from 'react-hot-toast';
import { projectsApi } from '@/lib/apiClient';
import { diffAuditTips } from '@/lib/auditDiff';
import type { ProjectAuditHistoryEntry } from '@/types/buildora';

interface AuditHistoryTimelineProps {
  stepId: string;
  auditCount: number;
  scoreTrail: number[];
  cachedAudits?: ProjectAuditHistoryEntry[];
  refreshKey?: number;
  onHistoryLoaded: (stepId: string, audits: ProjectAuditHistoryEntry[]) => void;
}

function getScoreTone(score: number): string {
  if (score >= 90) return 'text-status-emerald';
  if (score >= 75) return 'text-status-amber';
  return 'text-status-rose';
}

function formatAuditDateTime(isoDate: string): string {
  const parsed = new Date(isoDate);
  if (Number.isNaN(parsed.getTime())) return '';
  return parsed.toLocaleString('en-US', {
    month: 'short',
    day: 'numeric',
    year: 'numeric',
    hour: 'numeric',
    minute: '2-digit',
  });
}

function getCategoryDelta(
  current: ProjectAuditHistoryEntry,
  previous: ProjectAuditHistoryEntry | null,
  categoryName: string,
  currentScore: number
): number | null {
  if (!previous) return null;
  const prevCat = previous.categoryScores.find((c) => c.name === categoryName);
  if (!prevCat) return null;
  return currentScore - prevCat.score;
}

/**
 * Collapsible Attempt History timeline displaying chronological AI audit score progression
 * (e.g., 68 → 84 → 93), per-category score deltas, and likely addressed vs. still flagged tips.
 */
export function AuditHistoryTimeline({
  stepId,
  auditCount,
  scoreTrail,
  cachedAudits,
  refreshKey = 0,
  onHistoryLoaded,
}: AuditHistoryTimelineProps) {
  const { getToken } = useAuth();
  const [expanded, setExpanded] = useState<boolean>(false);
  const [expandedAttemptId, setExpandedAttemptId] = useState<string | null>(null);
  const [audits, setAudits] = useState<ProjectAuditHistoryEntry[]>(cachedAudits ?? []);
  const [loading, setLoading] = useState<boolean>(false);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);
  const lastFetchedRefreshKey = useRef<number>(-1);

  useEffect(() => {
    if (cachedAudits) {
      setAudits(cachedAudits);
    }
  }, [cachedAudits]);

  const loadHistory = useCallback(
    async (signal?: AbortSignal) => {
      setLoading(true);
      setErrorMessage(null);
      try {
        const res = await projectsApi.getAuditHistory(stepId, { getToken, signal });
        setAudits(res.audits);
        onHistoryLoaded(stepId, res.audits);
        lastFetchedRefreshKey.current = refreshKey;
        setExpandedAttemptId((prev) => prev ?? res.audits[0]?.id ?? null);
      } catch (err) {
        if (signal?.aborted) return;
        const message =
          err instanceof Error ? err.message : 'Unable to load audit attempt history.';
        setErrorMessage(message);
        toast.error(message);
      } finally {
        if (!signal?.aborted) {
          setLoading(false);
        }
      }
    },
    [getToken, onHistoryLoaded, refreshKey, stepId]
  );

  useEffect(() => {
    if (!expanded) return;
    if (cachedAudits !== undefined && lastFetchedRefreshKey.current === refreshKey) {
      return;
    }
    const controller = new AbortController();
    void loadHistory(controller.signal);
    return () => controller.abort();
  }, [expanded, cachedAudits, refreshKey, loadHistory]);

  const displayTrail = useMemo(() => {
    if (audits.length > 0) {
      return [...audits].reverse().map((a) => a.overallScore);
    }
    return scoreTrail;
  }, [audits, scoreTrail]);

  const displayCount = Math.max(auditCount, audits.length, displayTrail.length);
  const overallGain =
    displayTrail.length >= 2
      ? displayTrail[displayTrail.length - 1] - displayTrail[0]
      : 0;

  if (displayCount === 0) {
    return null;
  }

  return (
    <div className="border border-border-subtle bg-bg-elevated/50 rounded-sm overflow-hidden">
      <button
        type="button"
        aria-expanded={expanded}
        onClick={() => setExpanded((prev) => !prev)}
        className="w-full px-3.5 py-2.5 flex flex-wrap items-center justify-between gap-2 text-left hover:bg-bg-elevated transition-colors cursor-pointer"
      >
        <div className="flex flex-wrap items-center gap-2 min-w-0">
          <History className="w-3.5 h-3.5 text-accent-gold shrink-0" />
          <span className="text-[10px] uppercase tracking-widest text-text-primary font-semibold">
            Attempt History ({displayCount})
          </span>

          {displayTrail.length >= 2 && (
            <span className="inline-flex flex-wrap items-center gap-1 px-2 py-0.5 rounded-sm bg-bg-surface border border-border-subtle font-mono text-[10px]">
              {displayTrail.map((score, idx) => (
                <span key={idx} className="inline-flex items-center gap-1">
                  <span className={getScoreTone(score)}>{score}</span>
                  {idx < displayTrail.length - 1 && (
                    <span className="text-text-muted">&rarr;</span>
                  )}
                </span>
              ))}
            </span>
          )}
        </div>

        <span className="text-text-muted shrink-0">
          {expanded ? <ChevronUp className="w-4 h-4" /> : <ChevronDown className="w-4 h-4" />}
        </span>
      </button>

      {expanded && (
        <div className="p-3.5 border-t border-border-subtle space-y-4">
          {loading && audits.length === 0 ? (
            <div className="space-y-2.5 animate-pulse motion-reduce:animate-none" role="status" aria-label="Loading audit history">
              <div className="h-10 bg-bg-surface border border-border-subtle rounded-sm" />
              <div className="h-16 bg-bg-surface border border-border-subtle rounded-sm" />
            </div>
          ) : errorMessage && audits.length === 0 ? (
            <div className="p-4 bg-bg-surface border border-border-subtle rounded-sm text-center space-y-2.5">
              <p className="text-xs text-text-secondary">{errorMessage}</p>
              <button
                type="button"
                onClick={() => void loadHistory()}
                className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-sm border border-border-subtle hover:border-border-gold bg-bg-elevated text-[10px] uppercase tracking-wider text-text-primary hover:text-accent-gold transition-colors cursor-pointer"
              >
                <RefreshCw className="w-3 h-3" />
                <span>Retry</span>
              </button>
            </div>
          ) : (
            <>
              {/* Score Progression Strip */}
              {audits.length >= 2 && (
                <div className="p-3 bg-bg-surface border border-border-subtle rounded-sm flex flex-wrap items-center justify-between gap-3">
                  <div className="flex flex-wrap items-center gap-1.5 text-[11px] font-mono">
                    {displayTrail.map((score, idx) => (
                      <span key={idx} className="inline-flex items-center gap-1.5">
                        <span className="px-2 py-0.5 rounded-sm bg-bg-elevated border border-border-subtle">
                          <span className="text-text-muted mr-1">#{idx + 1}</span>
                          <span className={`font-semibold ${getScoreTone(score)}`}>{score}</span>
                        </span>
                        {idx < displayTrail.length - 1 && (
                          <span className="text-text-muted">&rarr;</span>
                        )}
                      </span>
                    ))}
                  </div>

                  {overallGain !== 0 && (
                    <span
                      className={`text-[10px] px-2 py-0.5 rounded-sm font-mono border shrink-0 ${
                        overallGain > 0
                          ? 'bg-status-emerald/15 text-status-emerald border-status-emerald/40'
                          : 'bg-status-rose/15 text-status-rose border-status-rose/40'
                      }`}
                    >
                      {overallGain > 0 ? `+${overallGain}` : overallGain} pts overall
                    </span>
                  )}
                </div>
              )}

              {audits.length === 1 && (
                <p className="text-[11px] text-text-muted font-light">
                  Run another audit after pushing fixes to track score progression and see which tips are likely addressed.
                </p>
              )}

              {/* Chronological Attempt Rows (Newest First) */}
              <div className="space-y-2.5">
                {audits.map((entry, idx) => {
                  const attemptNumber = audits.length - idx;
                  const previousEntry = idx + 1 < audits.length ? audits[idx + 1] : null;
                  const isOpen = expandedAttemptId === entry.id;
                  const tipsDiff = previousEntry
                    ? diffAuditTips(previousEntry.tips, entry.tips)
                    : null;

                  return (
                    <div
                      key={entry.id}
                      className={`bg-bg-surface border rounded-sm overflow-hidden ${
                        idx === 0 ? 'border-border-gold/60' : 'border-border-subtle'
                      }`}
                    >
                      <button
                        type="button"
                        aria-expanded={isOpen}
                        onClick={() =>
                          setExpandedAttemptId((prev) => (prev === entry.id ? null : entry.id))
                        }
                        className="w-full px-3 py-2.5 flex flex-wrap items-center justify-between gap-2 text-left hover:bg-bg-elevated/60 transition-colors cursor-pointer"
                      >
                        <div className="flex flex-wrap items-center gap-2 min-w-0">
                          <span className="text-text-muted shrink-0">
                            {isOpen ? (
                              <ChevronDown className="w-3.5 h-3.5" />
                            ) : (
                              <ChevronRight className="w-3.5 h-3.5" />
                            )}
                          </span>
                          <span className="text-[11px] font-mono text-text-primary font-semibold">
                            Attempt #{attemptNumber}
                          </span>
                          {idx === 0 && (
                            <span className="text-[9px] uppercase tracking-wider px-1.5 py-0.5 rounded-sm bg-accent-gold-tint border border-border-gold/60 text-accent-gold font-medium">
                              Latest
                            </span>
                          )}
                          {entry.isShowcased && (
                            <span className="inline-flex items-center gap-1 text-[9px] uppercase tracking-wider px-1.5 py-0.5 rounded-sm bg-status-emerald/15 border border-status-emerald/40 text-status-emerald font-medium">
                              <Trophy className="w-2.5 h-2.5" />
                              <span>Showcased</span>
                            </span>
                          )}
                          {entry.variantTitle && (
                            <span className="text-[10px] text-text-muted truncate max-w-[200px]">
                              {entry.variantTitle}
                            </span>
                          )}
                        </div>

                        <div className="flex flex-wrap items-center gap-2 shrink-0">
                          <span className={`text-xs font-mono font-semibold ${getScoreTone(entry.overallScore)}`}>
                            {entry.overallScore}/100
                          </span>
                          {previousEntry && entry.scoreDelta !== 0 && (
                            <span
                              className={`text-[10px] px-1.5 py-0.5 rounded-sm font-mono border ${
                                entry.scoreDelta > 0
                                  ? 'bg-status-emerald/15 text-status-emerald border-status-emerald/40'
                                  : 'bg-status-rose/15 text-status-rose border-status-rose/40'
                              }`}
                            >
                              {entry.scoreDelta > 0 ? `+${entry.scoreDelta}` : entry.scoreDelta}
                            </span>
                          )}
                          <span className="text-[10px] font-mono text-text-muted">
                            {formatAuditDateTime(entry.createdAt)}
                          </span>
                        </div>
                      </button>

                      {isOpen && (
                        <div className="px-3.5 pb-3.5 pt-2 border-t border-border-subtle space-y-3">
                          <div className="flex flex-wrap items-center justify-between gap-2 text-[11px]">
                            <a
                              href={entry.repoUrl}
                              target="_blank"
                              rel="noopener noreferrer"
                              className="inline-flex items-center gap-1 font-mono text-accent-gold hover:underline truncate max-w-full"
                            >
                              <span className="truncate">{entry.repoUrl}</span>
                              <ExternalLink className="w-3 h-3 shrink-0" />
                            </a>
                          </div>

                          {/* Category Scores with Delta vs Previous Attempt */}
                          {entry.categoryScores.length > 0 && (
                            <div className="grid sm:grid-cols-2 gap-2">
                              {entry.categoryScores.map((cat) => {
                                const delta = getCategoryDelta(
                                  entry,
                                  previousEntry,
                                  cat.name,
                                  cat.score
                                );
                                return (
                                  <div
                                    key={cat.name}
                                    className="px-2.5 py-2 bg-bg-elevated border border-border-subtle rounded-sm flex items-center justify-between gap-2 text-[11px]"
                                  >
                                    <span className="text-text-secondary truncate">{cat.name}</span>
                                    <div className="flex items-center gap-1.5 shrink-0 font-mono">
                                      <span className="text-text-primary font-semibold">
                                        {cat.score}%
                                      </span>
                                      {delta !== null && delta !== 0 && (
                                        <span
                                          className={
                                            delta > 0 ? 'text-status-emerald' : 'text-status-rose'
                                          }
                                        >
                                          ({delta > 0 ? `+${delta}` : delta})
                                        </span>
                                      )}
                                    </div>
                                  </div>
                                );
                              })}
                            </div>
                          )}

                          {/* Tips Diff vs Previous Attempt */}
                          {tipsDiff ? (
                            <div className="space-y-2.5 pt-1">
                              {tipsDiff.likelyAddressed.length === 0 &&
                              tipsDiff.stillFlagged.length === 0 &&
                              tipsDiff.newTips.length === 0 ? (
                                <p className="text-xs text-text-muted font-light">
                                  No improvement tips flagged on this attempt.
                                </p>
                              ) : (
                                <>
                                  {tipsDiff.likelyAddressed.length > 0 && (
                                    <div className="space-y-1">
                                      <span className="inline-flex items-center gap-1.5 text-[10px] uppercase tracking-wider text-status-emerald font-semibold">
                                        <CheckCircle2 className="w-3 h-3" />
                                        <span>
                                          Likely Addressed ({tipsDiff.likelyAddressed.length})
                                        </span>
                                      </span>
                                      <ul className="space-y-1 text-xs text-text-secondary font-light pl-4 list-disc">
                                        {tipsDiff.likelyAddressed.map((tip, i) => (
                                          <li key={i} className="line-through decoration-status-emerald/50 opacity-85">
                                            {tip}
                                          </li>
                                        ))}
                                      </ul>
                                    </div>
                                  )}

                                  {tipsDiff.stillFlagged.length > 0 && (
                                    <div className="space-y-1">
                                      <span className="inline-flex items-center gap-1.5 text-[10px] uppercase tracking-wider text-status-amber font-semibold">
                                        <AlertCircle className="w-3 h-3" />
                                        <span>Still Flagged ({tipsDiff.stillFlagged.length})</span>
                                      </span>
                                      <ul className="space-y-1 text-xs text-text-secondary font-light pl-4 list-disc">
                                        {tipsDiff.stillFlagged.map((tip, i) => (
                                          <li key={i}>{tip}</li>
                                        ))}
                                      </ul>
                                    </div>
                                  )}

                                  {tipsDiff.newTips.length > 0 && (
                                    <div className="space-y-1">
                                      <span className="inline-flex items-center gap-1.5 text-[10px] uppercase tracking-wider text-accent-gold font-semibold">
                                        <Sparkles className="w-3 h-3" />
                                        <span>New ({tipsDiff.newTips.length})</span>
                                      </span>
                                      <ul className="space-y-1 text-xs text-text-secondary font-light pl-4 list-disc">
                                        {tipsDiff.newTips.map((tip, i) => (
                                          <li key={i}>{tip}</li>
                                        ))}
                                      </ul>
                                    </div>
                                  )}
                                </>
                              )}
                            </div>
                          ) : entry.tips.length > 0 ? (
                            <div className="space-y-1 pt-1">
                              <span className="text-[10px] uppercase tracking-wider text-accent-gold font-semibold block">
                                Initial Audit Tips ({entry.tips.length})
                              </span>
                              <ul className="space-y-1 text-xs text-text-secondary font-light pl-4 list-disc">
                                {entry.tips.map((tip, i) => (
                                  <li key={i}>{tip}</li>
                                ))}
                              </ul>
                            </div>
                          ) : (
                            <p className="text-xs text-text-muted font-light">
                              No improvement tips flagged on this attempt.
                            </p>
                          )}
                        </div>
                      )}
                    </div>
                  );
                })}
              </div>
            </>
          )}
        </div>
      )}
    </div>
  );
}
