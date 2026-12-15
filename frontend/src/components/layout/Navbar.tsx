'use client';

import { useEffect, useState } from 'react';
import Link from 'next/link';
import { usePathname } from 'next/navigation';
import { Show, useClerk, useUser } from '@clerk/nextjs';
import { Code, LogOut, Menu, Moon, Settings2, Sun, X } from 'lucide-react';
import { useTheme } from '@/components/providers/ThemeProvider';

const NAV_ITEMS = [
  { href: '/', label: 'Home' },
  { href: '/workspace', label: 'Workspace' },
  { href: '/about', label: 'About Us' },
  { href: '/feedback', label: 'Feedback' },
] as const;

function isRouteActive(pathname: string | null, href: string): boolean {
  if (!pathname) return false;
  if (href === '/') return pathname === '/';
  return pathname === href || pathname.startsWith(`${href}/`);
}

function getBuilderIdentity(user: ReturnType<typeof useUser>['user']) {
  const fullName = [user?.firstName, user?.lastName].filter(Boolean).join(' ').trim();
  const emailHandle = user?.primaryEmailAddress?.emailAddress?.split('@')[0];
  const displayName =
    user?.username?.trim() ||
    user?.fullName?.trim() ||
    fullName ||
    emailHandle ||
    'Builder';
  const initial = displayName.charAt(0).toUpperCase() || 'B';
  return { displayName, initial };
}

/** Sticky global Obsidian & Soft Gold top navigation bar for all student and public routes. */
export function Navbar() {
  const pathname = usePathname();
  const { isDarkMode, toggleTheme } = useTheme();
  const { user } = useUser();
  const { signOut } = useClerk();
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);

  useEffect(() => {
    setMobileMenuOpen(false);
  }, [pathname]);

  useEffect(() => {
    if (!mobileMenuOpen) return;
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === 'Escape') {
        setMobileMenuOpen(false);
      }
    };
    window.addEventListener('keydown', onKeyDown);
    return () => window.removeEventListener('keydown', onKeyDown);
  }, [mobileMenuOpen]);

  // Admin Console (/admin) renders its own Live-Mirror CMS navigation bar.
  if (pathname?.startsWith('/admin')) {
    return null;
  }

  const { displayName, initial } = getBuilderIdentity(user);
  const profileActive = isRouteActive(pathname, '/profile');

  return (
    <header className="sticky top-0 z-50 border-b border-border-subtle bg-bg-surface shadow-sm transition-colors duration-300">
      <div className="max-w-[1600px] mx-auto px-6 h-20 flex items-center justify-between gap-4">
        {/* Brand Wordmark */}
        <Link href="/" className="flex items-center gap-3.5 group shrink-0">
          <div className="w-10 h-10 rounded-sm bg-accent-gold-tint border border-border-gold flex items-center justify-center text-accent-gold group-hover:bg-accent-gold group-hover:text-[#0A0A0B] transition-all duration-300">
            <Code className="w-5 h-5 stroke-[1.75]" />
          </div>
          <div className="flex flex-col">
            <span className="font-serif text-2xl tracking-[0.18em] uppercase text-text-primary font-semibold leading-none">
              Buildora
            </span>
            <span className="text-[9px] tracking-[0.28em] uppercase text-accent-gold mt-1 font-medium">
              ARCHITECTING CODE MASTERY
            </span>
          </div>
        </Link>

        {/* Primary Desktop Navigation */}
        <nav aria-label="Primary navigation" className="hidden md:flex items-center gap-10">
          {NAV_ITEMS.map((item) => {
            const active = isRouteActive(pathname, item.href);
            return (
              <Link
                key={item.href}
                href={item.href}
                className={`text-[11px] uppercase tracking-[0.16em] transition-all duration-300 pb-1 border-b-2 ${
                  active
                    ? 'border-accent-gold text-text-primary font-medium'
                    : 'border-transparent text-text-muted hover:text-text-primary'
                }`}
              >
                {item.label}
              </Link>
            );
          })}
        </nav>

        {/* Right Controls: Theme Toggle, Auth Pill / CTAs, Mobile Trigger */}
        <div className="flex items-center gap-3 shrink-0">
          <button
            type="button"
            onClick={toggleTheme}
            aria-label={isDarkMode ? 'Switch to light mode' : 'Switch to dark mode'}
            title={isDarkMode ? 'Switch to Light Mode' : 'Switch to Dark Mode'}
            className="p-2.5 rounded-sm border border-border-subtle hover:border-border-gold text-text-muted hover:text-text-primary transition-all cursor-pointer"
          >
            {isDarkMode ? (
              <Sun className="w-4 h-4 text-accent-gold" />
            ) : (
              <Moon className="w-4 h-4 text-text-primary" />
            )}
          </button>

          <Show when="signed-in">
            <Link
              href="/profile"
              className={`px-3.5 py-2 rounded-sm border transition-all flex items-center gap-2.5 ${
                profileActive
                  ? 'border-accent-gold bg-accent-gold-tint'
                  : 'border-border-subtle hover:border-border-gold'
              }`}
            >
              <div className="w-6 h-6 rounded-full bg-accent-gold text-[#0A0A0B] font-serif font-bold text-xs flex items-center justify-center shrink-0">
                {initial}
              </div>
              <span className="text-[11px] uppercase tracking-wider font-medium hidden sm:inline text-text-primary">
                {displayName}
              </span>
            </Link>

            <Link
              href="/admin"
              prefetch={false}
              aria-label="Admin Console"
              title="Admin Console"
              className="hidden sm:inline-flex p-2.5 rounded-sm border border-border-subtle hover:border-border-gold text-text-muted hover:text-accent-gold transition-colors"
            >
              <Settings2 className="w-4 h-4" />
            </Link>

            <button
              type="button"
              onClick={() => void signOut({ redirectUrl: '/' })}
              aria-label="Sign out"
              title="Sign Out"
              className="hidden sm:inline-flex p-2.5 rounded-sm border border-border-subtle hover:border-border-gold text-text-muted hover:text-text-primary transition-all cursor-pointer"
            >
              <LogOut className="w-4 h-4" />
            </button>
          </Show>

          <Show when="signed-out">
            <Link
              href="/sign-in"
              className="hidden sm:inline-flex items-center px-4 py-2 rounded-sm border border-border-subtle hover:border-border-gold text-[11px] uppercase tracking-[0.15em] font-medium text-text-primary transition-all"
            >
              Sign In
            </Link>
            <Link
              href="/sign-in?redirect_url=/admin"
              prefetch={false}
              aria-label="Admin Console"
              title="Admin Console"
              className="hidden sm:inline-flex items-center justify-center p-2.5 rounded-sm border border-border-gold bg-accent-gold-tint text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] transition-colors"
            >
              <Settings2 className="w-4 h-4" />
            </Link>
          </Show>

          <button
            type="button"
            onClick={() => setMobileMenuOpen((prev) => !prev)}
            aria-label={mobileMenuOpen ? 'Close navigation menu' : 'Open navigation menu'}
            aria-expanded={mobileMenuOpen}
            className="md:hidden p-2.5 rounded-sm border border-border-subtle hover:border-border-gold text-text-muted hover:text-text-primary transition-all cursor-pointer"
          >
            {mobileMenuOpen ? <X className="w-4 h-4" /> : <Menu className="w-4 h-4" />}
          </button>
        </div>
      </div>

      {/* Responsive Mobile Navigation Drawer */}
      {mobileMenuOpen && (
        <nav
          aria-label="Mobile navigation"
          className="md:hidden border-t border-border-subtle bg-bg-surface px-6 py-4 space-y-2"
        >
          {NAV_ITEMS.map((item) => {
            const active = isRouteActive(pathname, item.href);
            return (
              <Link
                key={item.href}
                href={item.href}
                onClick={() => setMobileMenuOpen(false)}
                className={`block w-full text-left py-2.5 px-3 rounded-sm text-xs uppercase tracking-[0.18em] transition-colors ${
                  active
                    ? 'bg-accent-gold-tint text-accent-gold font-semibold'
                    : 'text-text-muted hover:text-text-primary'
                }`}
              >
                {item.label}
              </Link>
            );
          })}

          <div className="pt-2 border-t border-border-subtle space-y-2">
            <Show when="signed-in">
              <Link
                href="/profile"
                onClick={() => setMobileMenuOpen(false)}
                className={`block w-full text-left py-2.5 px-3 rounded-sm text-xs uppercase tracking-[0.18em] transition-colors ${
                  profileActive
                    ? 'bg-accent-gold-tint text-accent-gold font-semibold'
                    : 'text-text-muted hover:text-text-primary'
                }`}
              >
                My Profile
              </Link>
              <Link
                href="/admin"
                prefetch={false}
                onClick={() => setMobileMenuOpen(false)}
                className="flex items-center gap-2 w-full text-left py-2.5 px-3 rounded-sm text-xs uppercase tracking-[0.18em] text-text-muted hover:text-accent-gold transition-colors"
              >
                <Settings2 className="w-3.5 h-3.5" />
                <span>Admin Console</span>
              </Link>
              <button
                type="button"
                onClick={() => {
                  setMobileMenuOpen(false);
                  void signOut({ redirectUrl: '/' });
                }}
                className="w-full flex items-center gap-2 py-2.5 px-3 rounded-sm text-xs uppercase tracking-[0.18em] text-text-muted hover:text-status-rose transition-colors cursor-pointer"
              >
                <LogOut className="w-3.5 h-3.5" />
                <span>Sign Out</span>
              </button>
            </Show>

            <Show when="signed-out">
              <Link
                href="/sign-in"
                onClick={() => setMobileMenuOpen(false)}
                className="block w-full text-center py-2.5 px-3 rounded-sm border border-border-subtle text-xs uppercase tracking-[0.18em] font-medium text-text-primary"
              >
                Sign In
              </Link>
              <Link
                href="/sign-in?redirect_url=/admin"
                prefetch={false}
                onClick={() => setMobileMenuOpen(false)}
                className="flex items-center justify-center gap-2 w-full text-center py-2.5 px-3 rounded-sm border border-border-gold bg-accent-gold-tint text-accent-gold text-xs uppercase tracking-[0.18em] font-semibold"
              >
                <Settings2 className="w-3.5 h-3.5" />
                <span>Admin Access</span>
              </Link>
            </Show>
          </div>
        </nav>
      )}
    </header>
  );
}
