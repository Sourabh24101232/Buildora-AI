import {
  Award,
  Cpu,
  Github,
  Globe,
  GraduationCap,
  Layers,
  Linkedin,
  Twitter,
  Youtube,
  type LucideIcon,
} from 'lucide-react';
import { telemetryApi } from '@/lib/apiClient';
import type { SiteSettingsResponse } from '@/types/buildora';

export const dynamic = 'force-dynamic';

const PILLAR_ICONS: readonly LucideIcon[] = [Layers, Cpu, Award];

function resolveChannelIcon(name: string): LucideIcon {
  const lower = name.toLowerCase();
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
      <section className="bg-bg-surface border-b border-border-subtle py-20 px-6 text-center transition-colors duration-300">
        <div className="max-w-4xl mx-auto">
          <span className="text-[10px] uppercase tracking-[0.3em] text-accent-gold font-semibold">
            {about.tag}
          </span>
          <h1 className="font-serif text-4xl sm:text-5xl text-text-primary mt-3 mb-6 font-semibold">
            {about.headline}
          </h1>
          <p className="text-text-secondary font-light text-base leading-relaxed max-w-2xl mx-auto">
            {about.subtext}
          </p>
        </div>
      </section>

      <section className="py-20 px-6 max-w-[1200px] mx-auto space-y-20">
        {/* Dark "Our Purpose" Mission Banner */}
        <div className="bg-[#121215] text-[#F4F4F5] p-10 sm:p-16 rounded-sm shadow-xl border border-[#242429]">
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
        </div>

        {/* 3-Column Core Pillars */}
        {about.pillars.length > 0 && (
          <div className="grid md:grid-cols-3 gap-8">
            {about.pillars.map((pillar, idx) => {
              const IconComp = PILLAR_ICONS[idx % PILLAR_ICONS.length];
              return (
                <article
                  key={pillar.title}
                  className="bg-bg-surface border border-border-subtle p-8 rounded-sm shadow-sm hover:border-border-gold transition-all"
                >
                  <div className="w-10 h-10 bg-accent-gold-tint border border-border-gold text-accent-gold rounded-sm flex items-center justify-center mb-6">
                    <IconComp className="w-5 h-5" />
                  </div>
                  <h3 className="font-serif text-xl text-text-primary mb-3 font-medium">
                    {pillar.title}
                  </h3>
                  <p className="text-xs font-light text-text-secondary leading-relaxed">
                    {pillar.desc}
                  </p>
                </article>
              );
            })}
          </div>
        )}

        {/* 4-Column Platform & Community Channels */}
        {about.socials.length > 0 && (
          <div>
            <h3 className="font-serif text-2xl text-text-primary mb-6 flex items-center gap-2">
              <Globe className="w-5 h-5 text-accent-gold" />
              <span>Platform &amp; Community Channels</span>
            </h3>
            <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
              {about.socials.map((channel) => {
                const IconComp = resolveChannelIcon(channel.name);
                return (
                  <a
                    key={channel.name}
                    href={channel.link}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="bg-bg-surface border border-border-subtle p-5 rounded-sm shadow-sm hover:border-border-gold transition-all block"
                  >
                    <div className="w-9 h-9 bg-accent-gold-tint border border-border-gold text-accent-gold rounded-sm flex items-center justify-center mb-3">
                      <IconComp className="w-4 h-4" />
                    </div>
                    <h4 className="text-sm font-serif text-text-primary font-medium">
                      {channel.name}
                    </h4>
                    <p className="text-[11px] text-text-muted mt-0.5 truncate">
                      {channel.handle}
                    </p>
                  </a>
                );
              })}
            </div>
          </div>
        )}

        {/* 4-Column Platform Contributors & Developers Grid */}
        {contributors.length > 0 && (
          <div>
            <div className="mb-8 pb-4 border-b border-border-subtle">
              <h3 className="font-serif text-2xl text-text-primary flex items-center gap-2">
                <GraduationCap className="w-6 h-6 text-accent-gold" />
                <span>Platform Contributors &amp; Developers</span>
              </h3>
              <p className="text-xs text-text-muted font-light mt-1">
                Engineers and educators behind the Website Buildora curriculum and evaluation
                platform.
              </p>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
              {contributors.map((contrib) => {
                const initial = contrib.name.trim().charAt(0).toUpperCase() || 'B';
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
        )}
      </section>
    </div>
  );
}
