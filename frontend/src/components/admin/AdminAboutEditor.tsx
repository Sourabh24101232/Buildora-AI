'use client';

import { useEffect, useState, type ChangeEvent } from 'react';
import { useAuth } from '@clerk/nextjs';
import {
  Compass,
  Cpu,
  Edit3,
  FolderGit2,
  Github,
  Globe,
  GraduationCap,
  Image as ImageIcon,
  Linkedin,
  Plus,
  Trash2,
  Twitter,
  Upload,
  Youtube,
  type LucideIcon,
} from 'lucide-react';
import toast from 'react-hot-toast';
import {
  ConfirmDeleteModal,
  type DeleteConfirmTarget,
} from '@/components/admin/ConfirmDeleteModal';
import { adminApi } from '@/lib/apiClient';
import type {
  AboutContentSetting,
  AboutPillarItem,
  AboutSocialItem,
  ContributorItem,
  SiteSettingKey,
} from '@/types/buildora';

interface AdminAboutEditorProps {
  about: AboutContentSetting;
  contributors: ContributorItem[];
  escapeSignal: number;
  onSettingSaved: <K extends SiteSettingKey>(key: K, value: unknown) => void;
}

const PILLAR_ICONS: readonly LucideIcon[] = [FolderGit2, Cpu, Compass];
const MAX_UPLOAD_BYTES = 5_000_000;

function resolveSocialIcon(name: string): LucideIcon {
  const lower = name.toLowerCase();
  if (lower.includes('github')) return Github;
  if (lower.includes('linkedin')) return Linkedin;
  if (lower.includes('twitter') || lower.includes('x')) return Twitter;
  if (lower.includes('youtube')) return Youtube;
  return Globe;
}

/**
 * Live-Mirror About Us CMS editor with box-level Edit controls across Hero, Our Purpose,
 * Core Pillars, Social Channels, and Contributors (+ Add, Delete modal, URL/file Replace photo).
 */
export function AdminAboutEditor({
  about,
  contributors,
  escapeSignal,
  onSettingSaved,
}: AdminAboutEditorProps) {
  const { getToken } = useAuth();
  const [editingBoxId, setEditingBoxId] = useState<string | null>(null);
  const [saving, setSaving] = useState<boolean>(false);

  const [aboutHeroDraft, setAboutHeroDraft] = useState({
    tag: about.tag,
    headline: about.headline,
    subtext: about.subtext,
  });
  const [purposeDraft, setPurposeDraft] = useState({
    purposeTitle: about.purposeTitle,
    purposeBody: about.purposeBody,
    purposeQuote: about.purposeQuote,
  });
  const [pillarDraft, setPillarDraft] = useState<AboutPillarItem>({ title: '', desc: '' });
  const [socialDraft, setSocialDraft] = useState<AboutSocialItem>({
    name: '',
    handle: '',
    link: '',
  });

  const [editingImageContribId, setEditingImageContribId] = useState<string | null>(null);
  const [uploadingContribId, setUploadingContribId] = useState<string | null>(null);
  const [imageUrlDraft, setImageUrlDraft] = useState<string>('');
  const [contribDraft, setContribDraft] = useState<Omit<ContributorItem, 'id' | 'image'>>({
    name: '',
    college: '',
    role: '',
    linkedin: '',
  });
  const [deleteTarget, setDeleteTarget] = useState<DeleteConfirmTarget | null>(null);
  const [deleting, setDeleting] = useState<boolean>(false);

  useEffect(() => {
    if (escapeSignal > 0) {
      setEditingBoxId(null);
      setEditingImageContribId(null);
      setDeleteTarget(null);
    }
  }, [escapeSignal]);

  const persistAboutContent = async (
    nextAbout: AboutContentSetting,
    successMessage: string
  ) => {
    if (saving) return;
    setSaving(true);
    try {
      await adminApi.updateSiteSettings(
        { key: 'about_content', value: nextAbout },
        { getToken }
      );
      onSettingSaved('about_content', nextAbout);
      setEditingBoxId(null);
      toast.success(successMessage);
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to save About Us changes.');
    } finally {
      setSaving(false);
    }
  };

  const persistContributors = async (
    nextContributors: ContributorItem[],
    successMessage: string
  ): Promise<boolean> => {
    setSaving(true);
    try {
      await adminApi.updateSiteSettings(
        { key: 'contributors', value: nextContributors },
        { getToken }
      );
      onSettingSaved('contributors', nextContributors);
      setEditingBoxId(null);
      setEditingImageContribId(null);
      toast.success(successMessage);
      return true;
    } catch (err) {
      toast.error(
        err instanceof Error ? err.message : 'Unable to save contributors roster.'
      );
      return false;
    } finally {
      setSaving(false);
    }
  };

  const handleAddContributor = () => {
    const newMember: ContributorItem = {
      id: `contrib-${Date.now().toString(36)}`,
      name: 'New Maintainer',
      college: 'Organization or Institution',
      role: 'Curriculum & Platform Maintainer',
      image: '',
      linkedin: '',
    };
    void persistContributors([...contributors, newMember], 'Added new contributor card.');
  };

  const cleanupPreviousAsset = async (previousPublicId?: string, nextPublicId?: string) => {
    if (!previousPublicId || previousPublicId === nextPublicId) return;
    try {
      await adminApi.deleteMediaAsset({ publicId: previousPublicId }, { getToken });
    } catch {
      // Best-effort remote asset cleanup should not block saved contributor updates.
    }
  };

  const handleFileUpload = async (
    contributorId: string,
    event: ChangeEvent<HTMLInputElement>
  ) => {
    const inputEl = event.target;
    const file = inputEl.files?.[0];
    inputEl.value = '';
    if (!file) return;

    if (!file.type.startsWith('image/')) {
      toast.error('Please select a valid image file.');
      return;
    }

    if (file.size > MAX_UPLOAD_BYTES) {
      toast.error('Please upload an image under 5 MB or paste an image URL.');
      return;
    }

    const previousPublicId = contributors.find((c) => c.id === contributorId)?.imagePublicId;
    setUploadingContribId(contributorId);

    try {
      const signed = await adminApi.getMediaUploadSignature({ contributorId }, { getToken });
      const formData = new FormData();
      formData.append('file', file);
      formData.append('api_key', signed.apiKey);
      formData.append('timestamp', String(signed.timestamp));
      formData.append('folder', signed.folder);
      formData.append('public_id', signed.publicId);
      formData.append('signature', signed.signature);

      const uploadResponse = await fetch(signed.uploadUrl, {
        method: 'POST',
        body: formData,
      });

      const uploadPayload = (await uploadResponse.json().catch(() => null)) as {
        secure_url?: string;
        public_id?: string;
        error?: { message?: string };
      } | null;

      if (!uploadResponse.ok || !uploadPayload?.secure_url || !uploadPayload?.public_id) {
        throw new Error(
          uploadPayload?.error?.message || 'Cloudinary image upload failed.'
        );
      }

      const next = contributors.map((c) =>
        c.id === contributorId
          ? {
              ...c,
              image: uploadPayload.secure_url as string,
              imagePublicId: uploadPayload.public_id,
            }
          : c
      );

      const saved = await persistContributors(
        next,
        'Contributor photo uploaded to Cloudinary and saved!'
      );
      if (saved) {
        await cleanupPreviousAsset(previousPublicId, uploadPayload.public_id);
      }
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Failed to upload contributor image.');
    } finally {
      setUploadingContribId(null);
    }
  };

  const handleConfirmDeleteContributor = async () => {
    if (!deleteTarget || deleting) return;
    setDeleting(true);
    try {
      const removedContrib = contributors.find((c) => c.id === deleteTarget.id);
      const next = contributors.filter((c) => c.id !== deleteTarget.id);
      const saved = await persistContributors(
        next,
        `Removed contributor "${deleteTarget.label}".`
      );
      if (saved) {
        await cleanupPreviousAsset(removedContrib?.imagePublicId);
        setDeleteTarget(null);
      }
    } finally {
      setDeleting(false);
    }
  };

  return (
    <div className="transition-colors duration-300">
      {/* About Hero Section (Unified Box Edit) */}
      <section className="bg-bg-surface border-b border-border-subtle py-20 px-6 text-center">
        <div className="max-w-4xl mx-auto relative">
          {editingBoxId !== 'about-hero' && (
            <button
              type="button"
              onClick={() => {
                setAboutHeroDraft({
                  tag: about.tag,
                  headline: about.headline,
                  subtext: about.subtext,
                });
                setEditingBoxId('about-hero');
              }}
              title="Edit About Us Hero Box"
              className="absolute top-0 right-0 p-2 rounded-sm bg-accent-gold-tint border border-border-gold text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] transition-all cursor-pointer"
            >
              <Edit3 className="w-4 h-4" />
            </button>
          )}

          {editingBoxId === 'about-hero' ? (
            <div className="bg-bg-elevated border border-border-gold p-6 rounded-sm text-left space-y-3 shadow-lg">
              <div>
                <label className="block text-[10px] uppercase tracking-wider text-text-muted mb-1">
                  Tag
                </label>
                <input
                  type="text"
                  value={aboutHeroDraft.tag}
                  onChange={(event) =>
                    setAboutHeroDraft((prev) => ({ ...prev, tag: event.target.value }))
                  }
                  className="w-full bg-bg-surface border border-border-subtle px-3 py-2 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                />
              </div>
              <div>
                <label className="block text-[10px] uppercase tracking-wider text-text-muted mb-1">
                  Headline
                </label>
                <input
                  type="text"
                  value={aboutHeroDraft.headline}
                  onChange={(event) =>
                    setAboutHeroDraft((prev) => ({ ...prev, headline: event.target.value }))
                  }
                  className="w-full bg-bg-surface border border-border-subtle px-3 py-2 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                />
              </div>
              <div>
                <label className="block text-[10px] uppercase tracking-wider text-text-muted mb-1">
                  Subtext
                </label>
                <textarea
                  rows={2}
                  value={aboutHeroDraft.subtext}
                  onChange={(event) =>
                    setAboutHeroDraft((prev) => ({ ...prev, subtext: event.target.value }))
                  }
                  className="w-full bg-bg-surface border border-border-subtle px-3 py-2 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                />
              </div>
              <div className="flex justify-end gap-2">
                <button
                  type="button"
                  disabled={saving}
                  onClick={() =>
                    void persistAboutContent(
                      { ...about, ...aboutHeroDraft },
                      'About Hero updated!'
                    )
                  }
                  className="px-3.5 py-1.5 bg-status-emerald text-[#0A0A0B] font-semibold text-[10px] uppercase tracking-wider rounded-sm cursor-pointer"
                >
                  Save Box
                </button>
                <button
                  type="button"
                  onClick={() => setEditingBoxId(null)}
                  className="px-3.5 py-1.5 bg-bg-surface border border-border-subtle text-text-secondary text-[10px] uppercase tracking-wider rounded-sm cursor-pointer"
                >
                  Cancel
                </button>
              </div>
            </div>
          ) : (
            <>
              <span className="text-[10px] uppercase tracking-[0.3em] text-accent-gold font-semibold">
                {about.tag}
              </span>
              <h1 className="font-serif text-4xl sm:text-5xl text-text-primary mt-3 mb-6 font-semibold">
                {about.headline}
              </h1>
              <p className="text-text-secondary font-light text-base leading-relaxed max-w-2xl mx-auto">
                {about.subtext}
              </p>
            </>
          )}
        </div>
      </section>

      <section className="py-20 px-6 max-w-[1200px] mx-auto space-y-20">
        {/* Our Purpose Dark Banner (Unified Box Edit) */}
        <div className="bg-[#121215] text-[#F4F4F5] p-10 sm:p-16 rounded-sm shadow-xl border border-[#242429] relative">
          {editingBoxId !== 'about-purpose' && (
            <button
              type="button"
              onClick={() => {
                setPurposeDraft({
                  purposeTitle: about.purposeTitle,
                  purposeBody: about.purposeBody,
                  purposeQuote: about.purposeQuote,
                });
                setEditingBoxId('about-purpose');
              }}
              title="Edit Our Purpose Box"
              className="absolute top-5 right-5 p-2 rounded-sm bg-[rgba(212,175,55,0.12)] border border-[rgba(212,175,55,0.35)] text-[#D4AF37] hover:bg-[#D4AF37] hover:text-[#0A0A0B] transition-all cursor-pointer"
            >
              <Edit3 className="w-4 h-4" />
            </button>
          )}

          {editingBoxId === 'about-purpose' ? (
            <div className="space-y-3 max-w-3xl">
              <input
                type="text"
                value={purposeDraft.purposeTitle}
                onChange={(event) =>
                  setPurposeDraft((prev) => ({
                    ...prev,
                    purposeTitle: event.target.value,
                  }))
                }
                aria-label="Purpose title"
                className="w-full bg-[#18181C] border border-[#242429] px-3 py-2 text-sm text-[#F4F4F5] rounded-sm focus:border-[#D4AF37] focus:outline-none"
              />
              <textarea
                rows={3}
                value={purposeDraft.purposeBody}
                onChange={(event) =>
                  setPurposeDraft((prev) => ({
                    ...prev,
                    purposeBody: event.target.value,
                  }))
                }
                aria-label="Purpose description"
                className="w-full bg-[#18181C] border border-[#242429] px-3 py-2 text-xs text-[#F4F4F5] rounded-sm focus:border-[#D4AF37] focus:outline-none"
              />
              <input
                type="text"
                value={purposeDraft.purposeQuote}
                onChange={(event) =>
                  setPurposeDraft((prev) => ({
                    ...prev,
                    purposeQuote: event.target.value,
                  }))
                }
                aria-label="Purpose quote"
                className="w-full bg-[#18181C] border border-[#242429] px-3 py-2 text-xs text-[#D4AF37] italic rounded-sm focus:border-[#D4AF37] focus:outline-none"
              />
              <div className="flex justify-end gap-2">
                <button
                  type="button"
                  disabled={saving}
                  onClick={() =>
                    void persistAboutContent(
                      { ...about, ...purposeDraft },
                      'Updated Our Purpose mission!'
                    )
                  }
                  className="px-3.5 py-1.5 bg-[#10B981] text-[#0A0A0B] font-semibold text-[10px] uppercase tracking-wider rounded-sm cursor-pointer"
                >
                  Save Box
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
            <div className="max-w-3xl space-y-5">
              <span className="text-[10px] uppercase tracking-[0.3em] text-[#D4AF37] font-semibold block">
                Our Purpose
              </span>
              <h2 className="font-serif text-3xl sm:text-4xl text-[#F4F4F5]">
                {about.purposeTitle}
              </h2>
              <p className="text-[#A1A1AA] font-light text-sm leading-relaxed">
                {about.purposeBody}
              </p>
              <p className="text-[#D4AF37] font-serif italic text-base">
                {about.purposeQuote}
              </p>
            </div>
          )}
        </div>

        {/* Asymmetric Architectural Pillars Layout (1 Edit Icon Per Card) */}
        <div className="grid lg:grid-cols-12 gap-6 items-stretch">
          {about.pillars.map((pillar, idx) => {
            const IconComp = PILLAR_ICONS[idx % PILLAR_ICONS.length];
            const boxKey = `pillar-${idx}`;
            const isPrimary = idx === 0;

            return (
              <div
                key={`${pillar.title}-${idx}`}
                className={`relative ${
                  isPrimary ? 'lg:col-span-7 bg-bg-elevated' : 'lg:col-span-5 bg-bg-surface'
                } border border-border-subtle p-7 sm:p-8 rounded-sm hover:border-border-gold transition-colors`}
              >
                {editingBoxId !== boxKey && (
                  <button
                    type="button"
                    onClick={() => {
                      setPillarDraft(pillar);
                      setEditingBoxId(boxKey);
                    }}
                    title="Edit Pillar"
                    className="absolute top-4 right-4 p-1.5 rounded-sm bg-accent-gold-tint border border-border-gold text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] transition-all cursor-pointer"
                  >
                    <Edit3 className="w-3.5 h-3.5" />
                  </button>
                )}

                <div className="flex items-center gap-2.5 text-accent-gold border-b border-border-subtle pb-4 mb-5 pr-8">
                  <IconComp className="w-4 h-4 shrink-0" />
                  <span className="font-mono text-[10px] uppercase tracking-[0.22em]">
                    0{idx + 1} / Principle
                  </span>
                </div>

                {editingBoxId === boxKey ? (
                  <div className="space-y-2.5">
                    <input
                      type="text"
                      value={pillarDraft.title}
                      onChange={(event) =>
                        setPillarDraft((prev) => ({
                          ...prev,
                          title: event.target.value,
                        }))
                      }
                      className="w-full bg-bg-elevated border border-border-subtle px-2.5 py-1.5 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                    />
                    <textarea
                      rows={3}
                      value={pillarDraft.desc}
                      onChange={(event) =>
                        setPillarDraft((prev) => ({
                          ...prev,
                          desc: event.target.value,
                        }))
                      }
                      className="w-full bg-bg-elevated border border-border-subtle px-2.5 py-1.5 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                    />
                    <div className="flex justify-end gap-2">
                      <button
                        type="button"
                        disabled={saving}
                        onClick={() => {
                          const nextPillars = about.pillars.map((p, i) =>
                            i === idx ? pillarDraft : p
                          );
                          void persistAboutContent(
                            { ...about, pillars: nextPillars },
                            'Updated Core Pillar!'
                          );
                        }}
                        className="px-3 py-1 bg-status-emerald text-[#0A0A0B] font-semibold text-[10px] uppercase rounded-sm cursor-pointer"
                      >
                        Save
                      </button>
                      <button
                        type="button"
                        onClick={() => setEditingBoxId(null)}
                        className="px-3 py-1 bg-bg-elevated border border-border-subtle text-text-muted text-[10px] uppercase rounded-sm cursor-pointer"
                      >
                        Cancel
                      </button>
                    </div>
                  </div>
                ) : (
                  <>
                    <h3 className="font-serif text-xl text-text-primary mb-3 pr-6">
                      {pillar.title}
                    </h3>
                    <p className="text-xs font-light text-text-secondary leading-relaxed">
                      {pillar.desc}
                    </p>
                  </>
                )}
              </div>
            );
          })}
        </div>

        {/* Social & Community Channels (1 Edit Icon Per Channel Card) */}
        <div>
          <h3 className="font-serif text-2xl text-text-primary mb-6 flex items-center gap-2">
            <Globe className="w-5 h-5 text-accent-gold" />
            <span>Platform &amp; Community Channels</span>
          </h3>

          <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
            {about.socials.map((soc, idx) => {
              const IconComp = resolveSocialIcon(soc.name);
              const boxKey = `social-${idx}`;

              return (
                <div
                  key={`${soc.name}-${idx}`}
                  className="relative bg-bg-surface border border-border-subtle p-5 rounded-sm shadow-sm hover:border-border-gold transition-all"
                >
                  {editingBoxId !== boxKey && (
                    <button
                      type="button"
                      onClick={() => {
                        setSocialDraft(soc);
                        setEditingBoxId(boxKey);
                      }}
                      title={`Edit ${soc.name}`}
                      className="absolute top-3 right-3 p-1 rounded-sm bg-accent-gold-tint border border-border-gold text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] transition-all cursor-pointer"
                    >
                      <Edit3 className="w-3 h-3" />
                    </button>
                  )}

                  <div className="w-9 h-9 bg-accent-gold-tint border border-border-gold text-accent-gold rounded-sm flex items-center justify-center mb-3">
                    <IconComp className="w-4 h-4" />
                  </div>

                  {editingBoxId === boxKey ? (
                    <div className="space-y-2">
                      <input
                        type="text"
                        placeholder="Channel Name"
                        value={socialDraft.name}
                        onChange={(event) =>
                          setSocialDraft((prev) => ({
                            ...prev,
                            name: event.target.value,
                          }))
                        }
                        className="w-full bg-bg-elevated border border-border-subtle px-2 py-1 text-xs text-text-primary rounded-sm"
                      />
                      <input
                        type="text"
                        placeholder="Handle"
                        value={socialDraft.handle}
                        onChange={(event) =>
                          setSocialDraft((prev) => ({
                            ...prev,
                            handle: event.target.value,
                          }))
                        }
                        className="w-full bg-bg-elevated border border-border-subtle px-2 py-1 text-xs text-text-primary rounded-sm"
                      />
                      <input
                        type="url"
                        placeholder="URL"
                        value={socialDraft.link}
                        onChange={(event) =>
                          setSocialDraft((prev) => ({
                            ...prev,
                            link: event.target.value,
                          }))
                        }
                        className="w-full bg-bg-elevated border border-border-subtle px-2 py-1 text-[10px] font-mono text-text-primary rounded-sm"
                      />
                      <div className="flex justify-end gap-1.5">
                        <button
                          type="button"
                          disabled={saving}
                          onClick={() => {
                            const nextSocials = about.socials.map((item, i) =>
                              i === idx ? socialDraft : item
                            );
                            void persistAboutContent(
                              { ...about, socials: nextSocials },
                              'Updated channel details!'
                            );
                          }}
                          className="px-2.5 py-1 bg-status-emerald text-[#0A0A0B] font-semibold text-[9px] uppercase rounded-sm cursor-pointer"
                        >
                          Save
                        </button>
                        <button
                          type="button"
                          onClick={() => setEditingBoxId(null)}
                          className="px-2.5 py-1 bg-bg-elevated border border-border-subtle text-text-muted text-[9px] uppercase rounded-sm cursor-pointer"
                        >
                          Cancel
                        </button>
                      </div>
                    </div>
                  ) : (
                    <>
                      <h4 className="text-sm font-serif text-text-primary font-medium pr-5">
                        {soc.name}
                      </h4>
                      <p className="text-[11px] text-text-muted truncate">{soc.handle}</p>
                    </>
                  )}
                </div>
              );
            })}
          </div>
        </div>

        {/* Platform Contributors Roster (+ Add Contributor, Delete Modal, Replace Photo) */}
        <div>
          <div className="flex flex-col sm:flex-row sm:items-center justify-between mb-8 pb-4 border-b border-border-subtle gap-4">
            <div>
              <h3 className="font-serif text-2xl text-text-primary flex items-center gap-2">
                <GraduationCap className="w-6 h-6 text-accent-gold" />
                <span>Platform Contributors &amp; Developers</span>
              </h3>
              <p className="text-xs text-text-muted font-light mt-1">
                Add new contributors, update profiles or photos, or remove team members.
              </p>
            </div>

            <button
              type="button"
              disabled={saving}
              onClick={handleAddContributor}
              className="bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-4 py-2.5 text-[10px] uppercase tracking-widest rounded-sm inline-flex items-center gap-1.5 self-start sm:self-auto shadow-sm disabled:opacity-60 cursor-pointer"
            >
              <Plus className="w-3.5 h-3.5" /> Add Contributor
            </button>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
            {contributors.map((contrib) => {
              const boxKey = `contrib-${contrib.id}`;
              const initial = contrib.name.trim().charAt(0).toUpperCase() || 'B';
              const isPhotoOpen = editingImageContribId === contrib.id;

              return (
                <article
                  key={contrib.id}
                  className="bg-bg-surface border border-border-subtle p-5 rounded-sm shadow-sm hover:border-border-gold transition-all flex flex-col justify-between"
                >
                  <div>
                    {/* Square Photo + Delete + Replace Overlay */}
                    <div className="relative mb-4 overflow-hidden rounded-sm border border-border-subtle aspect-square bg-bg-elevated flex items-center justify-center">
                      {contrib.image ? (
                        <img
                          src={contrib.image}
                          alt={contrib.name}
                          className="w-full h-full object-cover"
                        />
                      ) : (
                        <span className="font-serif text-4xl font-bold text-accent-gold">
                          {initial}
                        </span>
                      )}

                      <button
                        type="button"
                        onClick={() =>
                          setDeleteTarget({
                            id: contrib.id,
                            type: 'contributor',
                            label: contrib.name,
                          })
                        }
                        title="Delete Contributor"
                        aria-label={`Delete ${contrib.name}`}
                        className="absolute top-2.5 left-2.5 p-1.5 bg-rose-950/90 border border-rose-700/70 text-rose-300 hover:bg-rose-600 hover:text-white rounded-sm shadow-lg transition-all cursor-pointer"
                      >
                        <Trash2 className="w-3.5 h-3.5" />
                      </button>

                      <button
                        type="button"
                        onClick={() => {
                          setImageUrlDraft(contrib.image);
                          setEditingImageContribId(isPhotoOpen ? null : contrib.id);
                        }}
                        title="Replace Contributor Photo"
                        className="absolute top-2.5 right-2.5 px-2.5 py-1.5 bg-[#0A0A0B]/90 border border-accent-gold text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] rounded-sm text-[10px] uppercase tracking-wider font-semibold inline-flex items-center gap-1.5 shadow-lg transition-all cursor-pointer"
                      >
                        <ImageIcon className="w-3.5 h-3.5" />
                        <span>Replace</span>
                      </button>
                    </div>

                    {/* Photo Replacement Drawer (URL or File Upload) */}
                    {isPhotoOpen && (
                      <div className="mb-4 p-3 bg-bg-elevated border border-border-gold rounded-sm space-y-2">
                        <div className="flex gap-1.5">
                          <input
                            type="url"
                            value={imageUrlDraft}
                            onChange={(event) => setImageUrlDraft(event.target.value)}
                            placeholder="Paste image URL..."
                            className="flex-1 min-w-0 bg-bg-surface border border-border-subtle px-2 py-1.5 text-[10px] font-mono text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                          />
                          <button
                            type="button"
                            disabled={saving || uploadingContribId === contrib.id}
                            onClick={() => {
                              const previousPublicId = contrib.imagePublicId;
                              const next = contributors.map((c) =>
                                c.id === contrib.id
                                  ? { ...c, image: imageUrlDraft.trim(), imagePublicId: undefined }
                                  : c
                              );
                              void (async () => {
                                const saved = await persistContributors(
                                  next,
                                  'Updated contributor photo URL!'
                                );
                                if (saved) {
                                  await cleanupPreviousAsset(previousPublicId);
                                }
                              })();
                            }}
                            className="px-2.5 py-1 bg-status-emerald text-[#0A0A0B] text-[9px] uppercase font-semibold rounded-sm cursor-pointer shrink-0 disabled:opacity-50"
                          >
                            Apply
                          </button>
                        </div>

                        <label
                          className={`w-full bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold py-1.5 px-2 text-[9px] uppercase tracking-wider rounded-sm flex items-center justify-center gap-1.5 transition-colors ${
                            saving || uploadingContribId === contrib.id
                              ? 'opacity-60 cursor-not-allowed'
                              : 'cursor-pointer'
                          }`}
                        >
                          <Upload className="w-3 h-3" />
                          <span>
                            {uploadingContribId === contrib.id
                              ? 'Uploading Photo...'
                              : 'Upload Photo File'}
                          </span>
                          <input
                            type="file"
                            accept="image/*"
                            disabled={saving || uploadingContribId === contrib.id}
                            onChange={(event) => void handleFileUpload(contrib.id, event)}
                            className="hidden"
                          />
                        </label>
                      </div>
                    )}

                    {/* Single Unified Info Box Editor */}
                    {editingBoxId === boxKey ? (
                      <div className="space-y-2 mb-3">
                        <input
                          type="text"
                          placeholder="Name"
                          value={contribDraft.name}
                          onChange={(event) =>
                            setContribDraft((prev) => ({
                              ...prev,
                              name: event.target.value,
                            }))
                          }
                          className="w-full bg-bg-elevated border border-border-subtle px-2.5 py-1 text-xs text-text-primary rounded-sm"
                        />
                        <input
                          type="text"
                          placeholder="College / University"
                          value={contribDraft.college}
                          onChange={(event) =>
                            setContribDraft((prev) => ({
                              ...prev,
                              college: event.target.value,
                            }))
                          }
                          className="w-full bg-bg-elevated border border-border-subtle px-2.5 py-1 text-xs text-text-primary rounded-sm"
                        />
                        <input
                          type="text"
                          placeholder="Role"
                          value={contribDraft.role}
                          onChange={(event) =>
                            setContribDraft((prev) => ({
                              ...prev,
                              role: event.target.value,
                            }))
                          }
                          className="w-full bg-bg-elevated border border-border-subtle px-2.5 py-1 text-xs text-text-primary rounded-sm"
                        />
                        <input
                          type="url"
                          placeholder="LinkedIn URL"
                          value={contribDraft.linkedin}
                          onChange={(event) =>
                            setContribDraft((prev) => ({
                              ...prev,
                              linkedin: event.target.value,
                            }))
                          }
                          className="w-full bg-bg-elevated border border-border-subtle px-2.5 py-1 text-[10px] font-mono text-text-primary rounded-sm"
                        />

                        <div className="flex justify-end gap-1.5 pt-1">
                          <button
                            type="button"
                            disabled={saving}
                            onClick={() => {
                              const next = contributors.map((c) =>
                                c.id === contrib.id ? { ...c, ...contribDraft } : c
                              );
                              void persistContributors(
                                next,
                                'Updated Contributor profile on Student Side!'
                              );
                            }}
                            className="px-2.5 py-1 bg-status-emerald text-[#0A0A0B] font-semibold text-[9px] uppercase rounded-sm cursor-pointer"
                          >
                            Save
                          </button>
                          <button
                            type="button"
                            onClick={() => setEditingBoxId(null)}
                            className="px-2.5 py-1 bg-bg-elevated border border-border-subtle text-text-muted text-[9px] uppercase rounded-sm cursor-pointer"
                          >
                            Cancel
                          </button>
                        </div>
                      </div>
                    ) : (
                      <div className="relative pr-7">
                        <button
                          type="button"
                          onClick={() => {
                            setContribDraft({
                              name: contrib.name,
                              college: contrib.college,
                              role: contrib.role,
                              linkedin: contrib.linkedin,
                            });
                            setEditingBoxId(boxKey);
                          }}
                          title="Edit Contributor Info"
                          className="absolute top-0 right-0 p-1 rounded-sm bg-accent-gold-tint border border-border-gold text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] transition-all cursor-pointer"
                        >
                          <Edit3 className="w-3 h-3" />
                        </button>

                        <h4 className="font-serif text-lg text-text-primary font-semibold">
                          {contrib.name}
                        </h4>
                        <div className="flex items-center gap-1.5 mt-1 text-[11px] text-accent-gold font-medium">
                          <GraduationCap className="w-3.5 h-3.5 shrink-0" />
                          <span>{contrib.college}</span>
                        </div>
                        <p className="text-xs text-text-secondary mt-2 font-light leading-snug">
                          {contrib.role}
                        </p>
                      </div>
                    )}
                  </div>

                  <div className="mt-5 pt-4 border-t border-border-subtle">
                    <a
                      href={contrib.linkedin}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="w-full border border-border-subtle hover:border-border-gold bg-bg-elevated text-text-primary py-2.5 px-3 text-[10px] uppercase tracking-widest font-semibold flex items-center justify-center gap-2 rounded-sm transition-all"
                    >
                      <Linkedin className="w-3.5 h-3.5 text-accent-gold" />
                      <span>LinkedIn Profile</span>
                    </a>
                  </div>
                </article>
              );
            })}
          </div>
        </div>
      </section>

      <ConfirmDeleteModal
        target={deleteTarget}
        isDeleting={deleting}
        onCancel={() => setDeleteTarget(null)}
        onConfirm={handleConfirmDeleteContributor}
      />
    </div>
  );
}
