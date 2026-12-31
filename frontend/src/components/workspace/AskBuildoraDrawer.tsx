'use client';

import { useEffect, useMemo, useRef, useState, type KeyboardEvent, type ReactNode } from 'react';
import { useAuth } from '@clerk/nextjs';
import { Bot, RefreshCw, Send, Sparkles, Square } from 'lucide-react';
import toast from 'react-hot-toast';
import { aiApi } from '@/lib/apiClient';

interface AskBuildoraDrawerProps {
  topicId: string;
  topicTitle: string;
  formatAnswer?: (text: string) => ReactNode;
}

type StreamStatus = 'idle' | 'connecting' | 'streaming' | 'error';

function buildFallbackFollowUps(topicTitle: string, lastPrompt: string): string[] {
  const candidates = [
    `Show a minimal code example of ${topicTitle}`,
    `What common mistakes should I avoid with ${topicTitle}?`,
    `How does ${topicTitle} scale in production?`,
    `Compare ${topicTitle} with its main alternatives`,
  ];
  const normalizedLast = lastPrompt.trim().toLowerCase();
  return candidates
    .filter((item) => item.toLowerCase() !== normalizedLast)
    .slice(0, 3);
}

/**
 * Inline contextual AI mentor drawer mounted at the bottom of TopicNotesPanel.
 * Streams answers token-by-token from POST /api/ai/ask/stream with Stop control
 * and one-click follow-up prompt chips.
 */
export function AskBuildoraDrawer({
  topicId,
  topicTitle,
  formatAnswer,
}: AskBuildoraDrawerProps) {
  const { getToken } = useAuth();
  const [isOpen, setIsOpen] = useState<boolean>(false);
  const [promptInput, setPromptInput] = useState<string>('');
  const [status, setStatus] = useState<StreamStatus>('idle');
  const [errorMessage, setErrorMessage] = useState<string | null>(null);
  const [streamedAnswer, setStreamedAnswer] = useState<string>('');
  const [modelName, setModelName] = useState<string>('');
  const [isCached, setIsCached] = useState<boolean>(false);
  const [wasStopped, setWasStopped] = useState<boolean>(false);
  const [followUps, setFollowUps] = useState<string[]>([]);
  const [lastSubmittedPrompt, setLastSubmittedPrompt] = useState<string>('');

  const abortControllerRef = useRef<AbortController | null>(null);
  const mountedRef = useRef<boolean>(true);

  useEffect(() => {
    mountedRef.current = true;
    return () => {
      mountedRef.current = false;
      abortControllerRef.current?.abort();
      abortControllerRef.current = null;
    };
  }, []);

  const isBusy = status === 'connecting' || status === 'streaming';

  const quickPrompts = [
    {
      label: 'Real-world production bug',
      prompt: `Give me a real-world production bug caused by ${topicTitle}`,
    },
    {
      label: 'Quiz me with 2 interview questions',
      prompt: `Quiz me with 2 interview questions on ${topicTitle}`,
    },
  ] as const;

  const displayedFollowUps = useMemo(() => {
    if (isBusy || !streamedAnswer || wasStopped || status === 'error') {
      return [];
    }
    const base =
      followUps.length > 0
        ? followUps
        : buildFallbackFollowUps(topicTitle, lastSubmittedPrompt);
    const normalizedLast = lastSubmittedPrompt.trim().toLowerCase();
    return base
      .filter((chip) => chip.trim() && chip.trim().toLowerCase() !== normalizedLast)
      .slice(0, 3);
  }, [followUps, isBusy, lastSubmittedPrompt, status, streamedAnswer, topicTitle, wasStopped]);

  const handleStop = () => {
    if (!abortControllerRef.current) return;
    abortControllerRef.current.abort();
    abortControllerRef.current = null;
    setStatus('idle');
    setWasStopped(true);
  };

  const submitQuestion = async (overridePrompt?: string) => {
    const cleanPrompt = (overridePrompt ?? promptInput).trim();
    if (!cleanPrompt) return;

    abortControllerRef.current?.abort();
    const controller = new AbortController();
    abortControllerRef.current = controller;

    if (overridePrompt) {
      setPromptInput(cleanPrompt);
    }

    setLastSubmittedPrompt(cleanPrompt);
    setStatus('connecting');
    setErrorMessage(null);
    setStreamedAnswer('');
    setModelName('');
    setIsCached(false);
    setWasStopped(false);
    setFollowUps([]);

    try {
      await aiApi.askBuildoraAiStream(
        { topicId, prompt: cleanPrompt },
        {
          onToken: (text) => {
            if (!mountedRef.current || controller.signal.aborted) return;
            setStatus('streaming');
            setStreamedAnswer((prev) => prev + text);
          },
          onDone: (payload) => {
            if (!mountedRef.current || controller.signal.aborted) return;
            setModelName(payload.model);
            setIsCached(payload.cached);
            setFollowUps(payload.followUps);
            setStatus('idle');
          },
          onError: (err) => {
            if (!mountedRef.current || controller.signal.aborted) return;
            setStatus('error');
            setErrorMessage(err.message);
            toast.error(err.message);
          },
        },
        { getToken, signal: controller.signal }
      );
    } catch (err) {
      if (err instanceof Error && err.name === 'AbortError') {
        return;
      }
      if (!mountedRef.current) return;
      const message =
        err instanceof Error ? err.message : 'Unable to reach Buildora AI mentor.';
      setStatus('error');
      setErrorMessage(message);
      toast.error(message);
    } finally {
      if (abortControllerRef.current === controller) {
        abortControllerRef.current = null;
      }
    }
  };

  const handleKeyDown = (event: KeyboardEvent<HTMLInputElement>) => {
    if (event.key === 'Enter' && !isBusy) {
      event.preventDefault();
      void submitQuestion();
    }
  };

  return (
    <div className="pt-3 border-t border-border-subtle space-y-3">
      <div className="flex items-center justify-between gap-3">
        <button
          type="button"
          onClick={() => {
            if (isOpen && isBusy) {
              handleStop();
            }
            setIsOpen((prev) => !prev);
          }}
          aria-expanded={isOpen}
          className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-sm border border-border-gold bg-accent-gold-tint text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] text-[10px] uppercase tracking-wider font-semibold transition-all cursor-pointer"
        >
          <Bot className="w-3.5 h-3.5" />
          <span>{isOpen ? 'Hide Buildora AI' : 'Ask Buildora AI'}</span>
        </button>

        <span className="text-[10px] text-text-muted hidden sm:inline truncate">
          Context-aware mentor for &quot;{topicTitle}&quot;
        </span>
      </div>

      {isOpen && (
        <div
          className="p-3 sm:p-4 bg-bg-surface border border-border-subtle rounded-sm space-y-3"
          aria-busy={isBusy}
        >
          {/* Quick Prompts */}
          <div className="flex flex-wrap gap-2">
            {quickPrompts.map((item) => (
              <button
                key={item.label}
                type="button"
                disabled={isBusy}
                onClick={() => void submitQuestion(item.prompt)}
                className="px-2.5 py-1 text-[10px] rounded-sm border border-border-subtle bg-bg-elevated text-text-secondary hover:text-accent-gold hover:border-border-gold disabled:opacity-50 transition-colors cursor-pointer text-left"
              >
                {item.label}
              </button>
            ))}
          </div>

          {/* Custom Question Row */}
          <div className="flex flex-col sm:flex-row gap-2">
            <input
              type="text"
              value={promptInput}
              onChange={(event) => setPromptInput(event.target.value)}
              onKeyDown={handleKeyDown}
              placeholder={`Ask anything about ${topicTitle}...`}
              aria-label={`Ask Buildora AI about ${topicTitle}`}
              className="flex-1 min-w-0 w-full bg-bg-elevated border border-border-subtle px-3 py-2 text-xs text-text-primary placeholder:text-text-muted focus:border-border-gold focus:outline-none rounded-sm transition-colors"
            />
            {isBusy ? (
              <button
                type="button"
                onClick={handleStop}
                className="w-full sm:w-auto justify-center border border-rose-700/70 bg-rose-950/60 hover:bg-rose-900/70 text-rose-300 font-semibold px-3.5 py-2 text-[10px] uppercase tracking-wider rounded-sm inline-flex items-center gap-1.5 transition-colors cursor-pointer shrink-0"
              >
                <Square className="w-3 h-3 fill-current" />
                <span>Stop</span>
              </button>
            ) : (
              <button
                type="button"
                onClick={() => void submitQuestion()}
                disabled={!promptInput.trim()}
                className="w-full sm:w-auto justify-center bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-3.5 py-2 text-[10px] uppercase tracking-wider rounded-sm inline-flex items-center gap-1.5 disabled:opacity-50 transition-colors cursor-pointer shrink-0"
              >
                <Send className="w-3.5 h-3.5" />
                <span>Ask</span>
              </button>
            )}
          </div>

          {status === 'connecting' && !streamedAnswer && (
            <div className="inline-flex items-center gap-2 text-xs text-text-muted" role="status">
              <RefreshCw className="w-3.5 h-3.5 animate-spin motion-reduce:animate-none text-accent-gold" />
              <span>Thinking...</span>
            </div>
          )}

          {errorMessage && (
            <p className="text-xs text-status-rose" role="alert">
              {errorMessage}
            </p>
          )}

          {streamedAnswer && (
            <div className="p-3.5 bg-bg-elevated border-l-2 border-accent-gold rounded-sm space-y-2.5">
              <div className="text-[13px] text-text-secondary font-light leading-relaxed">
                {formatAnswer ? (
                  formatAnswer(streamedAnswer)
                ) : (
                  <span className="whitespace-pre-wrap">{streamedAnswer}</span>
                )}
                {status === 'streaming' && (
                  <span
                    aria-hidden="true"
                    className="inline-block w-1.5 h-3.5 ml-1 align-middle bg-accent-gold animate-pulse motion-reduce:animate-none"
                  />
                )}
              </div>

              {(modelName || wasStopped || status === 'streaming') && (
                <div className="flex flex-wrap items-center justify-between gap-2 pt-2 border-t border-border-subtle text-[10px] font-mono text-text-muted">
                  <span>{modelName ? `Model: ${modelName}` : 'Streaming response...'}</span>
                  <span>
                    {wasStopped
                      ? 'Stopped'
                      : status === 'streaming'
                        ? 'Live Stream'
                        : isCached
                          ? 'Cached Answer'
                          : 'Live Gemini'}
                  </span>
                </div>
              )}

              {displayedFollowUps.length > 0 && (
                <div className="pt-2 border-t border-border-subtle space-y-2" aria-live="polite">
                  <span className="inline-flex items-center gap-1 text-[10px] uppercase tracking-wider text-accent-gold font-semibold">
                    <Sparkles className="w-3 h-3" />
                    <span>Follow-Up Questions</span>
                  </span>
                  <div className="flex flex-wrap gap-2">
                    {displayedFollowUps.map((chip) => (
                      <button
                        key={chip}
                        type="button"
                        onClick={() => void submitQuestion(chip)}
                        className="px-2.5 py-1 text-[10px] rounded-sm border border-border-subtle bg-bg-surface text-text-secondary hover:text-accent-gold hover:border-border-gold transition-colors cursor-pointer text-left"
                      >
                        {chip}
                      </button>
                    ))}
                  </div>
                </div>
              )}
            </div>
          )}
        </div>
      )}
    </div>
  );
}
