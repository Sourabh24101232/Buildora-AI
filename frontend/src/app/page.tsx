import Link from 'next/link';
import { ArrowRight, Terminal } from 'lucide-react';
import { ArchitecturePreview } from '@/components/home/ArchitecturePreview';
import { HomeFooter } from '@/components/home/HomeFooter';
import { telemetryApi } from '@/lib/apiClient';
import type {
  HomeHeroSetting,
  HomeMetricItem,
  HomeReferenceNoteSetting,
  SiteSettingsResponse,
  TelemetrySnapshot,
} from '@/types/buildora';

export const dynamic = 'force-dynamic';

const DEFAULT_HERO: HomeHeroSetting = {
  badge: 'PRODUCTION MERN & FULL-STACK CURRICULUM',
  headlineMain: 'Move from Watching Tutorials to',
  headlineAccent: 'Verified Code.',
  subheadline:
    'Follow a 31-step MERN & full-stack engineering sequence with structured reference notes, interactive project checklists, and automated repository audits.',
};

const DEFAULT_METRICS: HomeMetricItem[] = [
  { value: '31 Steps', label: 'Structured Path' },
  { value: '77 Lectures', label: 'Core Modules' },
  { value: '262 Topics', label: 'Official Notes' },
  { value: '11 Builds', label: 'Project Audits' },
];

const DEFAULT_REFERENCE_NOTE: HomeReferenceNoteSetting = {
  standardTitle: 'Platform Reference Note',
  standardBody: 'Connect to the Buildora API server to load live architectural guidance.',
};

async function loadHomePageData(): Promise<{
  settings: SiteSettingsResponse | null;
  telemetry: TelemetrySnapshot | null;
}> {
  // Bound SSR wait so sleeping free-tier backends fall back cleanly without blocking initial render.
  const signal = AbortSignal.timeout(4000);
  const [settingsResult, telemetryResult] = await Promise.allSettled([
    telemetryApi.getSiteSettings(signal),
    telemetryApi.getTelemetry(signal),
  ]);

  return {
    settings: settingsResult.status === 'fulfilled' ? settingsResult.value : null,
    telemetry: telemetryResult.status === 'fulfilled' ? telemetryResult.value : null,
  };
}

/** Public Landing Page rendering live PostgreSQL site settings, Architecture Preview, and live telemetry. */
export default async function HomePage() {
  const { settings, telemetry } = await loadHomePageData();

  const hero = settings?.home_hero ?? DEFAULT_HERO;
  const metrics =
    settings?.home_metrics && settings.home_metrics.length > 0
      ? settings.home_metrics
      : DEFAULT_METRICS;
  const referenceNote = settings?.home_reference_note ?? DEFAULT_REFERENCE_NOTE;

  return (
    <div className="flex flex-col min-h-[calc(100vh-5rem)]">
      {/* Hero & 4-Part Metrics Section */}
      <section className="flex-1 bg-bg-surface border-b border-border-subtle py-14 sm:py-24 px-4 sm:px-6 text-center transition-colors duration-300">
        <div className="max-w-4xl mx-auto">
          <div className="inline-flex items-center gap-2 border border-border-gold bg-accent-gold-tint px-3 sm:px-4 py-1.5 rounded-full mb-6 sm:mb-8 max-w-full">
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

          <div className="flex flex-col sm:flex-row justify-center items-center gap-3 sm:gap-4">
            <Link
              href="/workspace"
              className="w-full sm:w-auto bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-6 sm:px-8 py-3.5 sm:py-4 text-xs uppercase tracking-[0.2em] transition-all duration-300 shadow-lg flex items-center justify-center gap-3 rounded-sm group"
            >
              <span>Start Learning</span>
              <ArrowRight className="w-4 h-4 group-hover:translate-x-1 transition-transform" />
            </Link>
            <Link
              href="/about"
              className="w-full sm:w-auto border border-border-subtle hover:border-border-gold bg-bg-surface text-text-primary px-6 sm:px-8 py-3.5 sm:py-4 text-xs uppercase tracking-[0.2em] transition-all duration-300 shadow-sm rounded-sm"
            >
              Know About Us
            </Link>
          </div>

          {/* 4-Part Metrics Bar */}
          <div className="grid grid-cols-2 md:grid-cols-4 gap-3 sm:gap-6 mt-10 sm:mt-16 pt-8 sm:pt-12 border-t border-border-subtle max-w-4xl mx-auto">
            {metrics.map((metric) => (
              <div
                key={metric.label}
                className="p-3.5 sm:p-4 bg-bg-surface border border-border-subtle rounded-sm shadow-2xs hover:border-border-gold transition-all min-w-0"
              >
                <span className="block font-serif text-xl sm:text-3xl text-text-primary font-semibold">
                  {metric.value}
                </span>
                <span className="text-[10px] uppercase tracking-widest text-text-muted mt-1 block font-medium">
                  {metric.label}
                </span>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* Interactive Architecture Preview */}
      <ArchitecturePreview referenceNote={referenceNote} />

      {/* Live Telemetry Footer */}
      <HomeFooter initialTelemetry={telemetry} />
    </div>
  );
}
