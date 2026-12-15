'use client';

import { useCallback, useEffect, useState } from 'react';
import { useAuth } from '@clerk/nextjs';
import { ExternalLink, Github, RefreshCw, Trophy } from 'lucide-react';
import toast from 'react-hot-toast';
import { projectsApi } from '@/lib/apiClient';
import type { HallOfCraftsmanshipEntry } from '@/types/buildora';

interface HallOfCraftsmanshipTabProps {
  stepId: string;
  cachedEntries?: HallOfCraftsmanshipEntry[];
  refreshKey?: number;
  onEntriesLoaded: (stepId: string, entries: HallOfCraftsmanshipEntry[]) => void;
}

/**
 * Peer showcase gallery listing verified repositories scoring >= 90 and opted-in
 * for the active project milestone (GET /api/projects/:stepId/hall-of-craftsmanship).
 */
export function HallOfCraftsmanshipTab({
  stepId,
  cachedEntries,
  refreshKey = 0,
  onEntriesLoaded,
}: HallOfCraftsmanshipTabProps) {
  const { getToken } = useAuth();
  const [entries, setEntries] = useState<HallOfCraftsmanshipEntry[]>(cachedEntries ?? []);
  const [loading, setLoading] = useState<boolean>(cachedEntries === undefined);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);

  const loadEntries = useCallback(
    async (signal?: AbortSignal) => {
      setLoading(true);
      setErrorMessage(null);
      try {
        const res = await projectsApi.getHallOfCraftsmanship(stepId, {
          getToken,
          signal,
        });
        setEntries(res.entries);
        onEntriesLoaded(stepId, res.entries);
      } catch (err) {
        if (signal?.aborted) return;
        const message =
          err instanceof Error
            ? err.message
            : 'Unable to load Hall of Craftsmanship entries.';
        setErrorMessage(message);
        toast.error(message);
      } finally {
        if (!signal?.aborted) {
          setLoading(false);
        }
      }
    },
    [getToken, onEntriesLoaded, stepId]
  );

  useEffect(() => {
    const controller = new AbortController();
    void loadEntries(controller.signal);
    return () => controller.abort();
  }, [loadEntries, refreshKey]);

  return (
    <div className="p-4 sm:p-5 bg-bg-surface border border-border-gold rounded-sm space-y-4">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2 border-b border-border-subtle pb-3">
        <div>
          <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold flex items-center gap-1.5">
            <Trophy className="w-3.5 h-3.5" />
            <span>Hall of Craftsmanship · Top Audited Repositories</span>
          </span>
          <p className="text-xs text-text-muted font-light mt-1">
            Study peer repositories that achieved an AI Audit score ≥ 90 on this milestone.
          </p>
        </div>

        <button
          type="button"
          disabled={loading}
          onClick={() => void loadEntries()}
          aria-label="Refresh Hall of Craftsmanship"
          className="inline-flex items-center gap-1.5 px-2.5 py-1.5 rounded-sm border border-border-subtle bg-bg-elevated text-[10px] uppercase tracking-wider text-text-muted hover:text-accent-gold hover:border-border-gold disabled:opacity-50 transition-colors cursor-pointer self-start sm:self-center"
        >
          <RefreshCw className={`w-3 h-3 ${loading ? 'animate-spin' : ''}`} />
          <span>Refresh</span>
        </button>
      </div>

      {loading && entries.length === 0 ? (
        <div className="grid md:grid-cols-2 gap-4">
          {[1, 2].map((item) => (
            <div
              key={item}
              className="h-36 bg-bg-elevated border border-border-subtle rounded-sm animate-pulse"
            />
          ))}
        </div>
      ) : errorMessage && entries.length === 0 ? (
        <div className="p-6 bg-bg-elevated border border-border-subtle rounded-sm text-center space-y-3">
          <p className="text-xs text-status-rose">{errorMessage}</p>
          <button
            type="button"
            onClick={() => void loadEntries()}
            className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-sm border border-border-subtle bg-bg-surface text-[10px] uppercase tracking-wider text-text-primary hover:border-border-gold cursor-pointer"
          >
            <RefreshCw className="w-3 h-3" />
            <span>Retry</span>
          </button>
        </div>
      ) : entries.length === 0 ? (
        <div className="p-8 bg-bg-elevated border border-border-subtle rounded-sm text-center space-y-1.5">
          <p className="text-sm font-serif text-text-primary">
            No Showcased Architectures Yet
          </p>
          <p className="text-xs text-text-muted font-light max-w-md mx-auto">
            Earn an AI Audit score ≥ 90 on your project submission and opt in via{' '}
            <strong className="text-accent-gold font-medium">Showcase Repository</strong>{' '}
            to inspire fellow builders here.
          </p>
        </div>
      ) : (
        <div className="grid md:grid-cols-2 gap-4">
          {entries.map((entry) => (
            <div
              key={entry.id}
              className={`p-4 bg-bg-elevated border rounded-sm space-y-3 flex flex-col justify-between transition-colors min-w-0 ${
                entry.isCurrentUser ? 'border-border-gold' : 'border-border-subtle'
              }`}
            >
              <div className="space-y-1.5">
                <div className="flex items-center justify-between gap-2">
                  <span className="font-serif text-sm text-text-primary font-semibold truncate">
                    {entry.builder}
                    {entry.isCurrentUser ? ' (You)' : ''}
                  </span>
                  <span className="text-[11px] font-mono text-status-emerald bg-status-emerald/15 border border-status-emerald/40 px-2 py-0.5 rounded font-semibold shrink-0">
                    {entry.score}/100
                  </span>
                </div>

                <p className="text-[11px] text-accent-gold">
                  {entry.track} <span className="text-text-muted">• {entry.difficulty}</span>
                </p>

                <p className="text-xs text-text-secondary font-light leading-relaxed">
                  {entry.highlight}
                </p>
              </div>

              <a
                href={entry.repoUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="pt-2 border-t border-border-subtle text-[11px] font-mono text-accent-gold flex items-center gap-1.5 hover:underline"
              >
                <Github className="w-3.5 h-3.5 shrink-0" />
                <span className="truncate">{entry.repoUrl}</span>
                <ExternalLink className="w-3 h-3 shrink-0" />
              </a>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
