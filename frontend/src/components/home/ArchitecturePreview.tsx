'use client';

import { useState } from 'react';
import { BookOpen, Cpu, RotateCcw } from 'lucide-react';
import type { HomeReferenceNoteSetting } from '@/types/buildora';

interface ArchitecturePreviewProps {
  referenceNote: HomeReferenceNoteSetting;
}

const PREVIEW_AUDIT_CATEGORIES = [
  { label: 'Code Architecture & Syntax', score: 96 },
  { label: 'Requirements & Spec Alignment', score: 94 },
  { label: 'Best Practices & Security', score: 91 },
  { label: 'UI Precision & Accessibility', score: 95 },
] as const;

/**
 * Interactive landing showcase demonstrating Buildora's 4-category AI Repository Audit
 * and single-view Platform vs. Personal Topic Notes switcher.
 */
export function ArchitecturePreview({ referenceNote }: ArchitecturePreviewProps) {
  const [activeTab, setActiveTab] = useState<'audit' | 'notes'>('audit');
  const [noteMode, setNoteMode] = useState<'platform' | 'personal'>('platform');
  const [personalDraft, setPersonalDraft] = useState<string>(referenceNote.standardBody);

  return (
    <section className="py-12 sm:py-20 px-4 sm:px-6 border-y border-[#242429] bg-[#0E0E11] text-[#F4F4F5] transition-colors duration-300">
      <div className="max-w-[1400px] mx-auto">
        <div className="text-center mb-8 sm:mb-12">
          <span className="text-[10px] uppercase tracking-[0.25em] sm:tracking-[0.3em] text-[#D4AF37] font-semibold">
            Interactive Architecture
          </span>
          <h2 className="font-serif text-2xl sm:text-3xl text-[#F4F4F5] mt-2">
            Platform Reference Notes &amp; AI Code Audits
          </h2>
        </div>

        <div className="flex justify-center border-b border-[#242429] mb-8 sm:mb-10">
          <div
            className="flex flex-wrap justify-center gap-4 sm:gap-8"
            role="tablist"
            aria-label="Architecture showcase"
          >
            <button
              type="button"
              role="tab"
              aria-selected={activeTab === 'audit'}
              onClick={() => setActiveTab('audit')}
              className={`pb-3 sm:pb-4 text-[11px] sm:text-xs uppercase tracking-widest font-medium transition-all border-b-2 cursor-pointer whitespace-nowrap ${
                activeTab === 'audit'
                  ? 'border-[#D4AF37] text-[#D4AF37]'
                  : 'border-transparent text-[#71717A] hover:text-[#A1A1AA]'
              }`}
            >
              AI Repository Audit
            </button>
            <button
              type="button"
              role="tab"
              aria-selected={activeTab === 'notes'}
              onClick={() => setActiveTab('notes')}
              className={`pb-3 sm:pb-4 text-[11px] sm:text-xs uppercase tracking-widest font-medium transition-all border-b-2 cursor-pointer whitespace-nowrap ${
                activeTab === 'notes'
                  ? 'border-[#D4AF37] text-[#D4AF37]'
                  : 'border-transparent text-[#71717A] hover:text-[#A1A1AA]'
              }`}
            >
              Toggleable Topic Notes
            </button>
          </div>
        </div>

        <div className="bg-[#0A0A0B] border border-[#242429] rounded-sm p-4 sm:p-8 max-w-5xl mx-auto shadow-2xl">
          {activeTab === 'audit' ? (
            <div className="grid md:grid-cols-2 gap-6 sm:gap-8 items-center">
              <div className="space-y-3 sm:space-y-4 min-w-0">
                <span className="text-[10px] uppercase tracking-widest text-[#D4AF37] font-semibold flex items-center gap-2">
                  <Cpu className="w-4 h-4 shrink-0" /> Deterministic Rubric Evaluation
                </span>
                <h3 className="font-serif text-xl sm:text-2xl text-[#F4F4F5]">
                  Real GitHub Repository Grading
                </h3>
                <p className="text-xs sm:text-sm text-[#A1A1AA] font-light leading-relaxed">
                  Choose from Beginner, Intermediate, or Advanced project variants, check off your
                  interactive specs, and submit your public GitHub repository URL for 4-category
                  architectural feedback.
                </p>
              </div>

              <div className="bg-[#121215] border border-[#242429] p-4 sm:p-5 rounded-sm space-y-3 min-w-0">
                <div className="flex justify-between items-center border-b border-[#242429] pb-3 gap-3">
                  <span className="text-[11px] sm:text-xs font-mono text-[#A1A1AA] truncate min-w-0">
                    sample: github.com/buildora-examples/semantic-web
                  </span>
                  <span className="text-xs sm:text-sm font-mono text-[#10B981] font-semibold shrink-0">
                    Example Audit
                  </span>
                </div>

                {PREVIEW_AUDIT_CATEGORIES.map((category) => (
                  <div key={category.label} className="space-y-1">
                    <div className="flex justify-between gap-2 text-[11px]">
                      <span className="text-[#A1A1AA]">{category.label}</span>
                      <span className="text-[#D4AF37] font-mono shrink-0">{category.score}%</span>
                    </div>
                    <div className="h-1.5 bg-[#18181C] rounded-full overflow-hidden">
                      <div
                        className="h-full bg-[#D4AF37] rounded-full"
                        style={{ width: `${category.score}%` }}
                      />
                    </div>
                  </div>
                ))}
              </div>
            </div>
          ) : (
            <div className="max-w-2xl mx-auto bg-[#121215] border border-[#242429] rounded-sm p-4 sm:p-6 space-y-4">
              <div className="flex flex-wrap items-center justify-between gap-3 border-b border-[#242429] pb-3">
                <div className="flex items-center gap-2">
                  <BookOpen className="w-4 h-4 text-[#D4AF37]" />
                  <span className="text-sm font-serif text-[#F4F4F5] font-medium">
                    {referenceNote.standardTitle}
                  </span>
                </div>

                <div
                  className="inline-flex items-center rounded-sm border border-[#242429] bg-[#18181C] p-0.5"
                  role="group"
                  aria-label="Note view toggle"
                >
                  <button
                    type="button"
                    onClick={() => setNoteMode('platform')}
                    className={`px-3 py-1 text-[10px] uppercase tracking-wider font-medium rounded-sm transition-colors cursor-pointer ${
                      noteMode === 'platform'
                        ? 'bg-[rgba(212,175,55,0.12)] text-[#D4AF37]'
                        : 'text-[#71717A] hover:text-[#F4F4F5]'
                    }`}
                  >
                    Platform
                  </button>
                  <button
                    type="button"
                    onClick={() => setNoteMode('personal')}
                    className={`px-3 py-1 text-[10px] uppercase tracking-wider font-medium rounded-sm transition-colors cursor-pointer ${
                      noteMode === 'personal'
                        ? 'bg-[rgba(212,175,55,0.12)] text-[#D4AF37]'
                        : 'text-[#71717A] hover:text-[#F4F4F5]'
                    }`}
                  >
                    Personal
                  </button>
                </div>
              </div>

              {noteMode === 'platform' ? (
                <p className="text-xs sm:text-sm text-[#A1A1AA] leading-relaxed bg-[#18181C] border border-[#242429] rounded-sm p-4">
                  {referenceNote.standardBody}
                </p>
              ) : (
                <div className="space-y-2.5">
                  <div className="flex items-center justify-between">
                    <span className="text-[10px] uppercase tracking-widest text-[#71717A]">
                      Editable Personal Sandbox Note
                    </span>
                    <button
                      type="button"
                      onClick={() => setPersonalDraft(referenceNote.standardBody)}
                      className="inline-flex items-center gap-1.5 text-[10px] uppercase tracking-wider text-[#A1A1AA] hover:text-[#D4AF37] transition-colors cursor-pointer"
                    >
                      <RotateCcw className="w-3 h-3" />
                      <span>Reset</span>
                    </button>
                  </div>
                  <textarea
                    rows={3}
                    value={personalDraft}
                    onChange={(event) => setPersonalDraft(event.target.value)}
                    aria-label="Personal architecture note preview"
                    className="w-full bg-[#18181C] border border-[#242429] rounded-sm p-3 text-xs sm:text-sm text-[#F4F4F5] leading-relaxed focus:outline-none focus:border-[#D4AF37]"
                  />
                </div>
              )}
            </div>
          )}
        </div>
      </div>
    </section>
  );
}
