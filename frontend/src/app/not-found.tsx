import type { Metadata } from 'next';
import Link from 'next/link';
import { ArrowRight, Compass, Home, MessageSquare } from 'lucide-react';
import { NotFoundFace } from '@/components/errors/NotFoundFace';

export const metadata: Metadata = {
  title: '404 — Page Not Found',
  description: 'The page you are looking for could not be found on Buildora AI.',
};

/** Custom global 404 page featuring the animated 404 face styled to Buildora's dual-theme tokens. */
export default function NotFound() {
  return (
    <div className="min-h-[calc(100vh-5rem)] bg-bg-primary px-4 sm:px-6 py-12 sm:py-16 flex items-center justify-center transition-colors duration-300">
      <section
        aria-labelledby="not-found-title"
        className="w-full max-w-xl bg-bg-surface border border-border-subtle rounded-md shadow-sm px-6 sm:px-10 py-10 sm:py-12 text-center transition-colors duration-300"
      >
        <div className="inline-flex items-center gap-2 border border-border-gold bg-accent-gold-tint px-3.5 py-1.5 rounded-full mb-4">
          <Compass className="w-3.5 h-3.5 text-accent-gold shrink-0" />
          <span className="font-mono text-[10px] uppercase tracking-[0.22em] text-accent-gold font-semibold">
            Error 404
          </span>
        </div>

        <NotFoundFace />

        <h1
          id="not-found-title"
          className="font-serif text-2xl sm:text-4xl text-text-primary tracking-tight leading-tight font-bold mt-2 mb-3"
        >
          Oops! This Blueprint{' '}
          <span className="text-accent-gold italic">Went Missing.</span>
        </h1>

        <p className="text-text-secondary font-light text-sm sm:text-base leading-relaxed max-w-md mx-auto mb-8">
          We looked left and right, blinked twice, and still couldn&apos;t find the page you
          requested. It may have moved or never existed.
        </p>

        <div className="flex flex-col sm:flex-row items-center justify-center gap-3">
          <Link
            href="/"
            className="w-full sm:w-auto bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-6 py-3 text-xs uppercase tracking-[0.18em] transition-all duration-300 shadow-sm flex items-center justify-center gap-2.5 rounded-sm group"
          >
            <Home className="w-3.5 h-3.5" />
            <span>Back to Home</span>
          </Link>

          <Link
            href="/workspace"
            className="w-full sm:w-auto border border-border-subtle hover:border-border-gold bg-bg-elevated text-text-primary font-medium px-6 py-3 text-xs uppercase tracking-[0.18em] transition-all duration-300 flex items-center justify-center gap-2.5 rounded-sm group"
          >
            <span>Go to Workspace</span>
            <ArrowRight className="w-3.5 h-3.5 text-accent-gold transition-transform group-hover:translate-x-0.5" />
          </Link>
        </div>

        <div className="mt-7 pt-6 border-t border-border-subtle">
          <Link
            href="/feedback"
            className="inline-flex items-center gap-2 text-xs text-text-muted hover:text-accent-gold transition-colors"
          >
            <MessageSquare className="w-3.5 h-3.5" />
            <span>Report a broken link</span>
          </Link>
        </div>
      </section>
    </div>
  );
}
