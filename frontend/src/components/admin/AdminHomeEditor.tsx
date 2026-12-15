'use client';

import { useEffect, useState } from 'react';
import { useAuth } from '@clerk/nextjs';
import { ArrowRight, BookOpen, Check, Cpu, Edit3, Terminal, X } from 'lucide-react';
import toast from 'react-hot-toast';
import { adminApi } from '@/lib/apiClient';
import type {
  HomeHeroSetting,
  HomeMetricItem,
  HomeReferenceNoteSetting,
  SiteSettingKey,
} from '@/types/buildora';

interface AdminHomeEditorProps {
  hero: HomeHeroSetting;
  metrics: HomeMetricItem[];
  referenceNote: HomeReferenceNoteSetting;
  escapeSignal: number;
  onNavigateTab: (tab: 'workspace' | 'about') => void;
  onSettingSaved: <K extends SiteSettingKey>(key: K, value: unknown) => void;
}

const PREVIEW_RUBRIC = [
  { label: 'Code Architecture & Syntax', score: 96 },
  { label: 'Requirements & Spec Alignment', score: 94 },
  { label: 'Best Practices & Security', score: 91 },
  { label: 'UI Precision & Accessibility', score: 95 },
] as const;

/**
 * Live-Mirror Home CMS editor with unified box-level Edit controls for the Hero card,
 * 4-Part Metrics cards, and Official Platform Architecture Note card.
 */
export function AdminHomeEditor({
  hero,
  metrics,
  referenceNote,
  escapeSignal,
  onNavigateTab,
  onSettingSaved,
}: AdminHomeEditorProps) {
  const { getToken } = useAuth();
  const [editingBoxId, setEditingBoxId] = useState<string | null>(null);
  const [saving, setSaving] = useState<boolean>(false);

  const [heroDraft, setHeroDraft] = useState<HomeHeroSetting>(hero);
  const [metricDraft, setMetricDraft] = useState<HomeMetricItem>({ value: '', label: '' });
  const [refDraft, setRefDraft] = useState<HomeReferenceNoteSetting>(referenceNote);
  const [previewTab, setPreviewTab] = useState<'audit' | 'notes'>('notes');

  useEffect(() => {
    if (escapeSignal > 0) {
      setEditingBoxId(null);
    }
  }, [escapeSignal]);

  const saveSetting = async (key: SiteSettingKey, value: unknown, message: string) => {
    if (saving) return;
    setSaving(true);
    try {
      await adminApi.updateSiteSettings({ key, value }, { getToken });
      onSettingSaved(key, value);
      setEditingBoxId(null);
      toast.success(message);
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to save setting.');
    } finally {
      setSaving(false);
    }
  };

  const handleSaveHero = () => {
    void saveSetting('home_hero', heroDraft, 'Home Hero updated on Student Side!');
  };

  const handleSaveMetric = (index: number) => {
    const nextMetrics = metrics.map((item, idx) => (idx === index ? metricDraft : item));
    void saveSetting('home_metrics', nextMetrics, 'Metric card updated!');
  };

  const handleSaveReferenceNote = () => {
    void saveSetting(
      'home_reference_note',
      refDraft,
      'Official Platform Architecture Note updated!'
    );
  };

  return (
    <div className="transition-colors duration-300">
      {/* Mirror Hero Section */}
      <section className="bg-bg-surface border-b border-border-subtle py-14 sm:py-24 px-4 sm:px-6 text-center">
        <div className="max-w-4xl mx-auto relative">
          {editingBoxId !== 'home-hero' && (
            <button
              type="button"
              onClick={() => {
                setHeroDraft(hero);
                setEditingBoxId('home-hero');
              }}
              title="Edit Hero Section"
              aria-label="Edit Hero Section"
              className="absolute top-0 right-0 p-2 rounded-sm bg-accent-gold-tint border border-border-gold text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] transition-all cursor-pointer"
            >
              <Edit3 className="w-4 h-4" />
            </button>
          )}

          {editingBoxId === 'home-hero' ? (
            <div className="bg-bg-surface border border-border-gold p-6 rounded-sm text-left space-y-4 mb-8 shadow-xl">
              <div className="flex items-center justify-between border-b border-border-subtle pb-3">
                <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold">
                  Edit Hero Section
                </span>
                <div className="flex gap-2">
                  <button
                    type="button"
                    disabled={saving}
                    onClick={handleSaveHero}
                    className="px-3 py-1 bg-status-emerald hover:opacity-90 text-[#0A0A0B] font-semibold text-[10px] uppercase tracking-wider rounded-sm inline-flex items-center gap-1 disabled:opacity-60 cursor-pointer"
                  >
                    <Check className="w-3.5 h-3.5" />
                    <span>{saving ? 'Saving...' : 'Save Box'}</span>
                  </button>
                  <button
                    type="button"
                    disabled={saving}
                    onClick={() => setEditingBoxId(null)}
                    className="px-3 py-1 bg-bg-elevated border border-border-subtle text-text-secondary hover:text-text-primary text-[10px] uppercase tracking-wider rounded-sm inline-flex items-center gap-1 cursor-pointer"
                  >
                    <X className="w-3.5 h-3.5" /> Cancel
                  </button>
                </div>
              </div>

              <div>
                <label className="block text-[10px] uppercase tracking-wider text-text-muted mb-1">
                  Badge Text
                </label>
                <input
                  type="text"
                  value={heroDraft.badge}
                  onChange={(event) =>
                    setHeroDraft((prev) => ({ ...prev, badge: event.target.value }))
                  }
                  className="w-full bg-bg-elevated border border-border-subtle px-3 py-2 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                />
              </div>

              <div className="grid sm:grid-cols-2 gap-3">
                <div>
                  <label className="block text-[10px] uppercase tracking-wider text-text-muted mb-1">
                    Main Headline
                  </label>
                  <input
                    type="text"
                    value={heroDraft.headlineMain}
                    onChange={(event) =>
                      setHeroDraft((prev) => ({
                        ...prev,
                        headlineMain: event.target.value,
                      }))
                    }
                    className="w-full bg-bg-elevated border border-border-subtle px-3 py-2 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                  />
                </div>
                <div>
                  <label className="block text-[10px] uppercase tracking-wider text-text-muted mb-1">
                    Accent Headline
                  </label>
                  <input
                    type="text"
                    value={heroDraft.headlineAccent}
                    onChange={(event) =>
                      setHeroDraft((prev) => ({
                        ...prev,
                        headlineAccent: event.target.value,
                      }))
                    }
                    className="w-full bg-bg-elevated border border-border-subtle px-3 py-2 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                  />
                </div>
              </div>

              <div>
                <label className="block text-[10px] uppercase tracking-wider text-text-muted mb-1">
                  Subheadline Description
                </label>
                <textarea
                  rows={3}
                  value={heroDraft.subheadline}
                  onChange={(event) =>
                    setHeroDraft((prev) => ({
                      ...prev,
                      subheadline: event.target.value,
                    }))
                  }
                  className="w-full bg-bg-elevated border border-border-subtle px-3 py-2 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                />
              </div>
            </div>
          ) : (
            <>
              <div className="inline-flex items-center gap-2 border border-border-gold bg-accent-gold-tint px-3 sm:px-4 py-1.5 rounded-full mb-6 sm:mb-8 max-w-full pr-10 sm:pr-4">
                <Terminal className="w-3.5 h-3.5 text-accent-gold shrink-0" />
                <span className="text-[10px] uppercase tracking-[0.14em] sm:tracking-[0.25em] text-accent-gold font-semibold">
                  {hero.badge}
                </span>
              </div>

              <h1 className="font-serif text-3xl sm:text-5xl lg:text-6xl text-text-primary tracking-tight leading-[1.15] mb-6 sm:mb-8 font-bold">
                {hero.headlineMain}{' '}
                <span className="text-accent-gold italic">{hero.headlineAccent}</span>
              </h1>

              <p className="text-text-secondary font-light text-sm sm:text-lg leading-relaxed max-w-2xl mx-auto mb-8 sm:mb-10">
                {hero.subheadline}
              </p>
            </>
          )}

          {/* Mirror Navigation CTAs */}
          <div className="flex flex-col sm:flex-row justify-center items-center gap-3 sm:gap-4">
            <button
              type="button"
              onClick={() => onNavigateTab('workspace')}
              className="w-full sm:w-auto bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-6 sm:px-8 py-3.5 sm:py-4 text-xs uppercase tracking-[0.2em] transition-all shadow-lg flex items-center justify-center gap-3 rounded-sm group cursor-pointer"
            >
              <span>Edit Workspace Curriculum</span>
              <ArrowRight className="w-4 h-4 group-hover:translate-x-1 transition-transform" />
            </button>

            <button
              type="button"
              onClick={() => onNavigateTab('about')}
              className="w-full sm:w-auto border border-border-subtle hover:border-border-gold bg-bg-surface text-text-primary px-6 sm:px-8 py-3.5 sm:py-4 text-xs uppercase tracking-[0.2em] transition-all shadow-sm rounded-sm cursor-pointer"
            >
              Edit About Us &amp; Images
            </button>
          </div>

          {/* 4-Part Metrics Bar (1 Edit Trigger Per Card) */}
          <div className="grid grid-cols-2 md:grid-cols-4 gap-3 sm:gap-6 mt-10 sm:mt-16 pt-8 sm:pt-12 border-t border-border-subtle max-w-4xl mx-auto">
            {metrics.map((metric, mIdx) => {
              const boxKey = `metric-${mIdx}`;
              const isEditingMetric = editingBoxId === boxKey;

              return (
                <div
                  key={`${metric.label}-${mIdx}`}
                  className="relative p-4 bg-bg-surface border border-border-subtle rounded-sm shadow-2xs hover:border-border-gold transition-all"
                >
                  {isEditingMetric ? (
                    <div className="space-y-2 text-left">
                      <input
                        type="text"
                        value={metricDraft.value}
                        onChange={(event) =>
                          setMetricDraft((prev) => ({
                            ...prev,
                            value: event.target.value,
                          }))
                        }
                        aria-label="Metric value"
                        className="w-full bg-bg-elevated border border-border-subtle px-2 py-1 text-xs font-mono text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                      />
                      <input
                        type="text"
                        value={metricDraft.label}
                        onChange={(event) =>
                          setMetricDraft((prev) => ({
                            ...prev,
                            label: event.target.value,
                          }))
                        }
                        aria-label="Metric label"
                        className="w-full bg-bg-elevated border border-border-subtle px-2 py-1 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                      />
                      <div className="flex justify-end gap-1.5 pt-1">
                        <button
                          type="button"
                          disabled={saving}
                          onClick={() => handleSaveMetric(mIdx)}
                          className="px-2.5 py-1 bg-status-emerald text-[#0A0A0B] font-semibold text-[10px] uppercase rounded-sm cursor-pointer"
                        >
                          Save
                        </button>
                        <button
                          type="button"
                          onClick={() => setEditingBoxId(null)}
                          className="px-2.5 py-1 bg-bg-elevated border border-border-subtle text-text-muted text-[10px] uppercase rounded-sm cursor-pointer"
                        >
                          Cancel
                        </button>
                      </div>
                    </div>
                  ) : (
                    <>
                      <button
                        type="button"
                        onClick={() => {
                          setMetricDraft(metric);
                          setEditingBoxId(boxKey);
                        }}
                        title={`Edit ${metric.label}`}
                        aria-label={`Edit ${metric.label}`}
                        className="absolute top-2 right-2 p-1 rounded-sm bg-accent-gold-tint border border-border-gold text-accent-gold opacity-75 hover:opacity-100 hover:bg-accent-gold hover:text-[#0A0A0B] transition-all cursor-pointer"
                      >
                        <Edit3 className="w-3 h-3" />
                      </button>
                      <span className="block font-serif text-2xl sm:text-3xl text-text-primary font-semibold pr-5">
                        {metric.value}
                      </span>
                      <span className="text-[10px] uppercase tracking-widest text-text-muted mt-1 block font-medium">
                        {metric.label}
                      </span>
                    </>
                  )}
                </div>
              );
            })}
          </div>
        </div>
      </section>

      {/* Interactive Architecture Preview & Reference Note Box Editor */}
      <section className="py-12 sm:py-20 px-4 sm:px-6 border-y border-[#242429] bg-[#0E0E11] text-[#F4F4F5]">
        <div className="max-w-[1400px] mx-auto">
          <div className="text-center mb-8 sm:mb-12">
            <span className="text-[10px] uppercase tracking-[0.25em] sm:tracking-[0.3em] text-[#D4AF37] font-semibold">
              Interactive Architecture
            </span>
            <h2 className="font-serif text-2xl sm:text-3xl text-[#F4F4F5] mt-2">
              Official Platform Architecture Note &amp; Rubric Preview
            </h2>
          </div>

          <div className="flex justify-center border-b border-[#242429] mb-8 sm:mb-10">
            <div className="flex flex-wrap justify-center gap-4 sm:gap-8">
              <button
                type="button"
                onClick={() => setPreviewTab('notes')}
                className={`pb-3 sm:pb-4 text-[11px] sm:text-xs uppercase tracking-widest font-medium border-b-2 transition-colors cursor-pointer ${
                  previewTab === 'notes'
                    ? 'border-[#D4AF37] text-[#D4AF37]'
                    : 'border-transparent text-[#71717A] hover:text-[#A1A1AA]'
                }`}
              >
                Official Platform Architecture Note
              </button>
              <button
                type="button"
                onClick={() => setPreviewTab('audit')}
                className={`pb-3 sm:pb-4 text-[11px] sm:text-xs uppercase tracking-widest font-medium border-b-2 transition-colors cursor-pointer ${
                  previewTab === 'audit'
                    ? 'border-[#D4AF37] text-[#D4AF37]'
                    : 'border-transparent text-[#71717A] hover:text-[#A1A1AA]'
                }`}
              >
                AI Audit Preview Rubric
              </button>
            </div>
          </div>

          <div className="bg-[#0A0A0B] border border-[#242429] rounded-sm p-4 sm:p-8 max-w-4xl mx-auto shadow-2xl">
            {previewTab === 'notes' ? (
              <div className="bg-[#121215] border border-[#242429] rounded-sm p-4 sm:p-6 space-y-4">
                <div className="flex items-center justify-between gap-3 border-b border-[#242429] pb-3">
                  <span className="text-xs uppercase tracking-widest text-[#D4AF37] font-semibold flex items-center gap-2">
                    <BookOpen className="w-4 h-4" /> Official Platform Architecture Note
                  </span>

                  {editingBoxId !== 'home-reference-note' && (
                    <button
                      type="button"
                      onClick={() => {
                        setRefDraft(referenceNote);
                        setEditingBoxId('home-reference-note');
                      }}
                      title="Edit Official Platform Architecture Note"
                      className="p-1.5 rounded-sm bg-[rgba(212,175,55,0.12)] border border-[rgba(212,175,55,0.35)] text-[#D4AF37] hover:bg-[#D4AF37] hover:text-[#0A0A0B] transition-all cursor-pointer"
                    >
                      <Edit3 className="w-3.5 h-3.5" />
                    </button>
                  )}
                </div>

                {editingBoxId === 'home-reference-note' ? (
                  <div className="space-y-3">
                    <div>
                      <label className="block text-[10px] uppercase tracking-wider text-[#A1A1AA] mb-1">
                        Standard Title
                      </label>
                      <input
                        type="text"
                        value={refDraft.standardTitle}
                        onChange={(event) =>
                          setRefDraft((prev) => ({
                            ...prev,
                            standardTitle: event.target.value,
                          }))
                        }
                        className="w-full bg-[#18181C] border border-[#242429] px-3 py-2 text-xs text-[#F4F4F5] rounded-sm focus:border-[#D4AF37] focus:outline-none"
                      />
                    </div>
                    <div>
                      <label className="block text-[10px] uppercase tracking-wider text-[#A1A1AA] mb-1">
                        Standard Body
                      </label>
                      <textarea
                        rows={3}
                        value={refDraft.standardBody}
                        onChange={(event) =>
                          setRefDraft((prev) => ({
                            ...prev,
                            standardBody: event.target.value,
                          }))
                        }
                        className="w-full bg-[#18181C] border border-[#242429] px-3 py-2 text-xs text-[#F4F4F5] rounded-sm focus:border-[#D4AF37] focus:outline-none"
                      />
                    </div>
                    <div className="flex justify-end gap-2">
                      <button
                        type="button"
                        disabled={saving}
                        onClick={handleSaveReferenceNote}
                        className="px-3.5 py-1.5 bg-[#10B981] text-[#0A0A0B] font-semibold text-[10px] uppercase tracking-wider rounded-sm inline-flex items-center gap-1 cursor-pointer"
                      >
                        <Check className="w-3.5 h-3.5" /> Save Note Box
                      </button>
                      <button
                        type="button"
                        onClick={() => setEditingBoxId(null)}
                        className="px-3.5 py-1.5 bg-[#18181C] border border-[#242429] text-[#A1A1AA] text-[10px] uppercase tracking-wider rounded-sm cursor-pointer"
                      >
                        Cancel
                      </button>
                    </div>
                  </div>
                ) : (
                  <div className="space-y-2">
                    <h3 className="font-serif text-lg text-[#F4F4F5]">
                      {referenceNote.standardTitle}
                    </h3>
                    <p className="text-xs sm:text-sm text-[#A1A1AA] leading-relaxed">
                      {referenceNote.standardBody}
                    </p>
                  </div>
                )}
              </div>
            ) : (
              <div className="grid sm:grid-cols-2 gap-4">
                {PREVIEW_RUBRIC.map((item) => (
                  <div
                    key={item.label}
                    className="p-4 bg-[#121215] border border-[#242429] rounded-sm space-y-2"
                  >
                    <div className="flex justify-between text-xs">
                      <span className="text-[#A1A1AA] flex items-center gap-1.5">
                        <Cpu className="w-3.5 h-3.5 text-[#D4AF37]" />
                        {item.label}
                      </span>
                      <span className="font-mono text-[#D4AF37]">{item.score}%</span>
                    </div>
                    <div className="h-1.5 bg-[#18181C] rounded-full overflow-hidden">
                      <div
                        className="h-full bg-[#D4AF37]"
                        style={{ width: `${item.score}%` }}
                      />
                    </div>
                  </div>
                ))}
              </div>
            )}
          </div>
        </div>
      </section>
    </div>
  );
}
