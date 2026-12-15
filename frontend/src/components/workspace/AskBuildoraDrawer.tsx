'use client';

import { useState, type KeyboardEvent, type ReactNode } from 'react';
import { useAuth } from '@clerk/nextjs';
import { Bot, RefreshCw, Send } from 'lucide-react';
import toast from 'react-hot-toast';
import { aiApi } from '@/lib/apiClient';
import type { AskAiResponse } from '@/types/buildora';

interface AskBuildoraDrawerProps {
  topicId: string;
  topicTitle: string;
  formatAnswer?: (text: string) => ReactNode;
}

/**
 * Inline contextual AI mentor drawer mounted at the bottom of TopicNotesPanel.
 * Offers one-click quick prompts and custom Q&A backed by POST /api/ai/ask.
 */
export function AskBuildoraDrawer({
  topicId,
  topicTitle,
  formatAnswer,
}: AskBuildoraDrawerProps) {
  const { getToken } = useAuth();
  const [isOpen, setIsOpen] = useState<boolean>(false);
  const [promptInput, setPromptInput] = useState<string>('');
  const [loading, setLoading] = useState<boolean>(false);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);
  const [aiResponse, setAiResponse] = useState<AskAiResponse | null>(null);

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

  const submitQuestion = async (overridePrompt?: string) => {
    const cleanPrompt = (overridePrompt ?? promptInput).trim();
    if (!cleanPrompt || loading) return;

    if (overridePrompt) {
      setPromptInput(cleanPrompt);
    }

    setLoading(true);
    setErrorMessage(null);

    try {
      const res = await aiApi.askBuildoraAi(
        { topicId, prompt: cleanPrompt },
        { getToken }
      );
      setAiResponse(res);
    } catch (err) {
      const message =
        err instanceof Error ? err.message : 'Unable to reach Buildora AI mentor.';
      setErrorMessage(message);
      toast.error(message);
    } finally {
      setLoading(false);
    }
  };

  const handleKeyDown = (event: KeyboardEvent<HTMLInputElement>) => {
    if (event.key === 'Enter') {
      event.preventDefault();
      void submitQuestion();
    }
  };

  return (
    <div className="pt-3 border-t border-border-subtle space-y-3">
      <div className="flex items-center justify-between gap-3">
        <button
          type="button"
          onClick={() => setIsOpen((prev) => !prev)}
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
        <div className="p-3 sm:p-4 bg-bg-surface border border-border-subtle rounded-sm space-y-3">
          {/* Quick Prompts */}
          <div className="flex flex-wrap gap-2">
            {quickPrompts.map((item) => (
              <button
                key={item.label}
                type="button"
                disabled={loading}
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
            <button
              type="button"
              onClick={() => void submitQuestion()}
              disabled={loading || !promptInput.trim()}
              className="w-full sm:w-auto justify-center bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-3.5 py-2 text-[10px] uppercase tracking-wider rounded-sm inline-flex items-center gap-1.5 disabled:opacity-50 transition-colors cursor-pointer shrink-0"
            >
              {loading ? (
                <RefreshCw className="w-3.5 h-3.5 animate-spin" />
              ) : (
                <Send className="w-3.5 h-3.5" />
              )}
              <span>{loading ? 'Thinking...' : 'Ask'}</span>
            </button>
          </div>

          {errorMessage && (
            <p className="text-xs text-status-rose">{errorMessage}</p>
          )}

          {aiResponse && (
            <div className="p-3.5 bg-bg-elevated border-l-2 border-accent-gold rounded-sm space-y-2">
              <div className="text-[13px] text-text-secondary font-light leading-relaxed">
                {formatAnswer ? (
                  formatAnswer(aiResponse.answer)
                ) : (
                  <span className="whitespace-pre-wrap">{aiResponse.answer}</span>
                )}
              </div>
              <div className="flex items-center justify-between pt-2 border-t border-border-subtle text-[10px] font-mono text-text-muted">
                <span>Model: {aiResponse.model}</span>
                <span>{aiResponse.cached ? 'Cached Answer' : 'Live Gemini'}</span>
              </div>
            </div>
          )}
        </div>
      )}
    </div>
  );
}
