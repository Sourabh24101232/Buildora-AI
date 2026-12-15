import {
  Compass,
  Cpu,
  FolderGit2,
  Github,
  Globe,
  GraduationCap,
  Instagram,
  Linkedin,
  Twitter,
  Youtube,
  type LucideIcon,
} from 'lucide-react';
import { telemetryApi } from '@/lib/apiClient';
import type { SiteSettingsResponse } from '@/types/buildora';

export const dynamic = 'force-dynamic';

const PILLAR_ICONS: readonly LucideIcon[] = [FolderGit2, Cpu, Compass];

function isValidProfileLink(rawUrl?: string | null): boolean {
  if (!rawUrl) return false;
  try {
    const parsed = new URL(rawUrl.trim());
    if (parsed.protocol !== 'https:' && parsed.protocol !== 'http:') return false;
    return parsed.pathname.replace(/\/+$/, '').length > 0;
  } catch {
    return false;
  }
}

const INCOMPLETE_CHANNEL_STUBS = new Set([
  'https://instagram.com/',
  'https://linkedin.com/company/',
  'https://youtube.com/@',
]);

function isValidChannelUrl(rawUrl?: string | null): boolean {
  if (!rawUrl) return false;
  const trimmed = rawUrl.trim();
  if (INCOMPLETE_CHANNEL_STUBS.has(trimmed.toLowerCase())) return false;
  try {
    const parsed = new URL(trimmed);
    if (parsed.protocol !== 'https:' && parsed.protocol !== 'http:') return false;
    return parsed.hostname.length > 0;
  } catch {
    return false;
  }
}

function resolveChannelIcon(name: string): LucideIcon {
  const lower = name.toLowerCase();
  if (lower.includes('instagram')) return Instagram;
  if (lower.includes('github')) return Github;
  if (lower.includes('linkedin')) return Linkedin;
  if (lower.includes('twitter') || lower.includes('x')) return Twitter;
  if (lower.includes('youtube')) return Youtube;
  return Globe;
}

async function loadAboutSettings(): Promise<SiteSettingsResponse | null> {
  try {
    return await telemetryApi.getSiteSettings();
  } catch {
    return null;
  }
}

/** Public About Us Page rendering mission, core pillars, channels, and contributors from PostgreSQL. */
export default async function AboutPage() {
  const settings = await loadAboutSettings();
  const about = settings?.about_content ?? null;
  const contributors = settings?.contributors ?? [];

  if (!about) {
    return (
      <div className="max-w-[1200px] mx-auto px-6 py-24">
        <div className="bg-bg-surface border border-border-subtle rounded-sm p-10 text-center space-y-3">
          <span className="text-[10px] uppercase tracking-[0.25em] text-accent-gold font-semibold block">
            Website Buildora
          </span>
          <h1 className="font-serif text-3xl text-text-primary">
            Architectural Philosophy Unavailable
          </h1>
          <p className="text-sm text-text-secondary max-w-md mx-auto">
            Unable to load platform philosophy and contributor roster from the Buildora API
            server. Ensure the backend service is running and refresh this page.
          </p>
        </div>
      </div>
    );
  }

  return (
    <div className="transition-colors duration-300">
      {/* About Hero Header */}
      <section className="bg-bg-surface border-b border-border-subtle py-12 sm:py-20 px-4 sm:px-6 text-center transition-colors duration-300">
        <div className="max-w-4xl mx-auto">
          <span className="text-[10px] uppercase tracking-[0.25em] sm:tracking-[0.3em] text-accent-gold font-semibold">
            {about.tag}
          </span>
          <h1 className="font-serif text-3xl sm:text-5xl text-text-primary mt-3 mb-5 sm:mb-6 font-semibold">
            {about.headline}
          </h1>
          <p className="text-text-secondary font-light text-sm sm:text-base leading-relaxed max-w-2xl mx-auto">
            {about.subtext}
          </p>
        </div>
      </section>

      <section className="py-12 sm:py-20 px-4 sm:px-6 max-w-[1200px] mx-auto space-y-12 sm:space-y-20">
        {/* Dark "Our Purpose" Mission Banner */}
        <div className="bg-[#121215] text-[#F4F4F5] p-6 sm:p-16 rounded-sm shadow-xl border border-[#242429]">
          <div className="max-w-3xl space-y-4 sm:space-y-5">
            <span className="text-[10px] uppercase tracking-[0.25em] sm:tracking-[0.3em] text-[#D4AF37] font-semibold block">
              Our Purpose
            </span>
            <h2 className="font-serif text-2xl sm:text-4xl text-[#F4F4F5]">
              {about.purposeTitle}
            </h2>
            <p className="text-[#A1A1AA] font-light text-xs sm:text-sm leading-relaxed">
              {about.purposeBody}
            </p>
            <p className="text-[#D4AF37] font-serif italic text-sm sm:text-base">
              {about.purposeQuote}
            </p>
          </div>
        </div>

        {/* Asymmetric Architectural Pillars Layout */}
        {about.pillars.length > 0 && (
          <div className="grid lg:grid-cols-12 gap-5 sm:gap-6 items-stretch">
            {about.pillars.map((pillar, idx) => {
              const IconComp = PILLAR_ICONS[idx % PILLAR_ICONS.length];
              const isPrimary = idx === 0;
              return (
                <article
                  key={pillar.title}
                  className={`${
                    isPrimary ? 'lg:col-span-7 bg-bg-elevated' : 'lg:col-span-5 bg-bg-surface'
                  } border border-border-subtle p-5 sm:p-8 rounded-sm hover:border-border-gold transition-colors flex flex-col justify-between gap-5 sm:gap-6 min-w-0`}
                >
                  <div className="space-y-4">
                    <div className="flex items-center justify-between gap-3 border-b border-border-subtle pb-4">
                      <div className="inline-flex items-center gap-2.5 text-accent-gold">
                        <IconComp className="w-4 h-4 shrink-0" />
                        <span className="font-mono text-[10px] uppercase tracking-[0.22em]">
                          0{idx + 1} / Principle
                        </span>
                      </div>
                    </div>
                    <h3
                      className={`font-serif ${
                        isPrimary ? 'text-2xl sm:text-3xl' : 'text-xl'
                      } text-text-primary font-medium leading-snug`}
                    >
                      {pillar.title}
                    </h3>
                    <p className="text-xs sm:text-sm font-light text-text-secondary leading-relaxed">
                      {pillar.desc}
                    </p>
                  </div>
                </article>
              );
            })}
          </div>
        )}

        {/* Verified Platform & Community Channels */}
        {about.socials.some((channel) => isValidChannelUrl(channel.link)) && (
          <div>
            <h3 className="font-serif text-2xl text-text-primary mb-6 flex items-center gap-2">
              <Globe className="w-5 h-5 text-accent-gold" />
              <span>Platform &amp; Community Channels</span>
            </h3>
            <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-4">
              {about.socials
                .filter((channel) => isValidChannelUrl(channel.link))
                .map((channel, idx) => {
                  const IconComp = resolveChannelIcon(channel.name);
                  return (
                    <a
                      key={channel.id ?? `${channel.name}-${idx}`}
                      href={channel.link}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="bg-bg-surface border border-border-subtle p-5 rounded-sm shadow-sm hover:border-border-gold transition-all block group"
                    >
                      <div className="flex items-center justify-between mb-3">
                        <IconComp className="w-4 h-4 text-accent-gold" />
                        <span className="font-mono text-[9px] uppercase tracking-wider text-text-muted group-hover:text-accent-gold transition-colors">
                          External
                        </span>
                      </div>
                      {channel.image && (
                        <div className="mb-3 overflow-hidden rounded-sm border border-border-subtle aspect-[16/9] bg-bg-elevated">
                          <img
                            src={channel.image}
                            alt={channel.name}
                            className="w-full h-full object-cover group-hover:scale-[1.02] transition-transform duration-300"
                          />
                        </div>
                      )}
                      <h4 className="text-sm font-serif text-text-primary font-medium">
                        {channel.name}
                      </h4>
                      {channel.handle && (
                        <p className="text-[11px] text-text-muted mt-0.5 truncate">
                          {channel.handle}
                        </p>
                      )}
                    </a>
                  );
                })}
            </div>
          </div>
        )}

        {/* Platform Contributors & Maintainers Grid */}
        {contributors.length > 0 && (
          <div>
            <div className="mb-8 pb-4 border-b border-border-subtle">
              <h3 className="font-serif text-2xl text-text-primary flex items-center gap-2">
                <GraduationCap className="w-6 h-6 text-accent-gold" />
                <span>Platform Maintainers</span>
              </h3>
              <p className="text-xs text-text-muted font-light mt-1">
                Engineers maintaining the Buildora curriculum and audit engine.
              </p>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
              {contributors.map((contrib) => {
                const initial = contrib.name.trim().charAt(0).toUpperCase() || 'B';
                const hasRealLinkedin = isValidProfileLink(contrib.linkedin);
                return (
                  <article
                    key={contrib.id}
                    className="bg-bg-surface border border-border-subtle p-5 rounded-sm shadow-sm hover:border-border-gold transition-all flex flex-col justify-between"
                  >
                    <div>
                      <div className="mb-4 overflow-hidden rounded-sm border border-border-subtle aspect-square bg-bg-elevated flex items-center justify-center">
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
                      </div>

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

                    {hasRealLinkedin && (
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
                    )}
                  </article>
                );
              })}
            </div>
          </div>
        )}
      </section>
    </div>
  );
}
