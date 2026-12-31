'use client';

import { useEffect, useState, type ReactNode } from 'react';
import Link from 'next/link';
import { useClerk } from '@clerk/nextjs';
import { ArrowLeft, Code, LogOut, Menu, Moon, Sun, X } from 'lucide-react';
import { useTheme } from '@/components/providers/ThemeProvider';

export type AdminTab = 'home' | 'workspace' | 'about' | 'feedback';

const ADMIN_TABS: ReadonlyArray<{ id: AdminTab; label: string }> = [
  { id: 'home', label: 'Home' },
  { id: 'workspace', label: 'Workspace' },
  { id: 'about', label: 'About Us' },
  { id: 'feedback', label: 'Feedback' },
];

const USER_ROUTE_BY_TAB: Record<AdminTab, string> = {
  home: '/',
  workspace: '/workspace',
  about: '/about',
  feedback: '/feedback',
};

interface AdminShellProps {
  activeTab: AdminTab;
  onTabChange: (tab: AdminTab) => void;
  dirtyCount?: number;
  isSavingAll?: boolean;
  onSaveAll?: () => Promise<void> | void;
  onEscapeModal?: () => void;
  children: ReactNode;
}

/**
 * Protected Admin Console shell mirroring the Student Obsidian & Soft Gold navbar,
 * mobile drawer, theme toggle, Clerk Logout, Esc modal close, and Ctrl/Cmd + S shortcut.
 */
export function AdminShell({
  activeTab,
  onTabChange,
  dirtyCount = 0,
  isSavingAll = false,
  onSaveAll,
  onEscapeModal,
  children,
}: AdminShellProps) {
  const { isDarkMode, toggleTheme } = useTheme();
  const { signOut } = useClerk();
  const [mobileMenuOpen, setMobileMenuOpen] = useState<boolean>(false);

  useEffect(() => {
    const handleKeyDown = (event: KeyboardEvent) => {
      if (event.key === 'Escape') {
        setMobileMenuOpen(false);
        onEscapeModal?.();
        return;
      }

      if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === 's') {
        event.preventDefault();
        void onSaveAll?.();
      }
    };

    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [onEscapeModal, onSaveAll]);

  return (
    <div className="min-h-screen flex flex-col bg-bg-primary text-text-primary transition-colors duration-300">
      {/* Live-Mirror Top Navigation Header */}
      <header className="sticky top-0 z-50 border-b border-border-subtle bg-bg-surface shadow-sm transition-colors duration-300">
        <div className="max-w-[1600px] mx-auto px-4 sm:px-6 h-16 sm:h-20 flex items-center justify-between gap-2 sm:gap-4">
          {/* Brand Logo */}
          <button
            type="button"
            onClick={() => onTabChange('home')}
            className="flex items-center gap-2.5 sm:gap-3.5 cursor-pointer group text-left min-w-0"
          >
            <div className="w-9 h-9 sm:w-10 sm:h-10 rounded-sm bg-accent-gold-tint border border-border-gold flex items-center justify-center text-accent-gold group-hover:bg-accent-gold group-hover:text-[#0A0A0B] transition-all duration-300 shrink-0">
              <Code className="w-4 h-4 sm:w-5 sm:h-5 stroke-[1.75]" />
            </div>
            <div className="flex flex-col min-w-0">
              <span className="font-serif text-lg sm:text-2xl tracking-[0.12em] sm:tracking-[0.18em] uppercase text-text-primary font-semibold leading-none truncate">
                Buildora AI
              </span>
              <span className="text-[8px] sm:text-[9px] tracking-[0.16em] sm:tracking-[0.28em] uppercase text-accent-gold mt-1 font-medium truncate">
                ARCHITECTING CODE MASTERY
              </span>
            </div>
          </button>

          {/* Primary Mirror Tabs */}
          <nav aria-label="Admin sections" className="hidden md:flex items-center gap-10">
            {ADMIN_TABS.map((tab) => {
              const isActive = activeTab === tab.id;
              return (
                <button
                  key={tab.id}
                  type="button"
                  onClick={() => onTabChange(tab.id)}
                  className={`text-[11px] uppercase tracking-[0.16em] transition-all duration-300 pb-1 border-b-2 cursor-pointer ${
                    isActive
                      ? 'border-accent-gold text-text-primary font-medium'
                      : 'border-transparent text-text-muted hover:text-text-primary'
                  }`}
                >
                  {tab.label}
                </button>
              );
            })}
          </nav>

          {/* Right Controls: Dirty Indicator, Mobile Toggle, Theme Switch, Logout */}
          <div className="flex items-center gap-2 sm:gap-3 shrink-0">
            {dirtyCount > 0 && (
              <button
                type="button"
                disabled={isSavingAll}
                onClick={() => void onSaveAll?.()}
                title="Save all pending changes (Ctrl/Cmd + S)"
                className="hidden sm:inline-flex items-center gap-1.5 px-3 py-1.5 rounded-sm bg-status-amber/15 border border-status-amber/40 text-status-amber text-[10px] font-mono uppercase tracking-wider hover:bg-status-amber/25 disabled:opacity-60 transition-colors cursor-pointer"
              >
                <span>
                  {isSavingAll
                    ? 'Syncing...'
                    : `${dirtyCount} Unsaved • Ctrl+S`}
                </span>
              </button>
            )}

            <button
              type="button"
              onClick={() => setMobileMenuOpen((prev) => !prev)}
              aria-label="Toggle Admin Navigation Menu"
              aria-expanded={mobileMenuOpen}
              className="md:hidden p-2 sm:p-2.5 rounded-sm border border-border-subtle hover:border-border-gold text-text-muted hover:text-text-primary transition-all cursor-pointer"
            >
              {mobileMenuOpen ? <X className="w-4 h-4" /> : <Menu className="w-4 h-4" />}
            </button>

            <Link
              href={USER_ROUTE_BY_TAB[activeTab]}
              title="Switch to Normal User View"
              aria-label="Switch to Normal User View"
              className="hidden sm:inline-flex items-center gap-1.5 px-3 py-2 sm:py-2.5 rounded-sm border border-border-subtle hover:border-border-gold text-text-muted hover:text-accent-gold text-[10px] uppercase tracking-wider transition-all"
            >
              <ArrowLeft className="w-3.5 h-3.5" />
              <span>User View</span>
            </Link>

            <button
              type="button"
              onClick={toggleTheme}
              aria-label={isDarkMode ? 'Switch to light mode' : 'Switch to dark mode'}
              title={isDarkMode ? 'Switch to Light Mode' : 'Switch to Dark Mode'}
              className="p-2 sm:p-2.5 rounded-sm border border-border-subtle hover:border-border-gold text-text-muted hover:text-text-primary transition-all cursor-pointer"
            >
              {isDarkMode ? (
                <Sun className="w-4 h-4 text-accent-gold" />
              ) : (
                <Moon className="w-4 h-4 text-text-primary" />
              )}
            </button>

            <button
              type="button"
              onClick={() => void signOut({ redirectUrl: '/' })}
              title="Logout Admin"
              aria-label="Logout Admin"
              className="px-2.5 sm:px-3.5 py-2 sm:py-2.5 rounded-sm border border-border-subtle hover:border-status-rose/60 text-text-muted hover:text-status-rose text-[10px] uppercase tracking-wider flex items-center gap-1.5 transition-all cursor-pointer"
            >
              <LogOut className="w-3.5 h-3.5" />
              <span className="hidden sm:inline">Logout</span>
            </button>
          </div>
        </div>

        {/* Mobile Drawer */}
        {mobileMenuOpen && (
          <nav
            aria-label="Mobile admin navigation"
            className="md:hidden border-t border-border-subtle bg-bg-surface px-4 sm:px-6 py-4 space-y-2"
          >
            {ADMIN_TABS.map((tab) => {
              const isActive = activeTab === tab.id;
              return (
                <button
                  key={tab.id}
                  type="button"
                  onClick={() => {
                    onTabChange(tab.id);
                    setMobileMenuOpen(false);
                  }}
                  className={`w-full text-left py-2.5 px-3 rounded-sm text-xs uppercase tracking-[0.18em] transition-colors cursor-pointer ${
                    isActive
                      ? 'bg-accent-gold-tint text-accent-gold font-semibold'
                      : 'text-text-muted hover:text-text-primary'
                  }`}
                >
                  {tab.label}
                </button>
              );
            })}
            <Link
              href={USER_ROUTE_BY_TAB[activeTab]}
              onClick={() => setMobileMenuOpen(false)}
              className="flex items-center gap-2 w-full py-2.5 px-3 rounded-sm border border-border-subtle hover:border-border-gold text-xs uppercase tracking-[0.18em] text-text-secondary hover:text-accent-gold transition-colors"
            >
              <ArrowLeft className="w-3.5 h-3.5" />
              <span>Switch to User View</span>
            </Link>

            {dirtyCount > 0 && (
              <button
                type="button"
                disabled={isSavingAll}
                onClick={() => {
                  void onSaveAll?.();
                  setMobileMenuOpen(false);
                }}
                className="w-full py-2.5 px-3 rounded-sm bg-status-amber/15 border border-status-amber/40 text-status-amber text-xs font-mono uppercase tracking-wider text-center cursor-pointer disabled:opacity-60"
              >
                {isSavingAll ? 'Syncing...' : `Save ${dirtyCount} Unsaved Changes`}
              </button>
            )}
          </nav>
        )}
      </header>

      {/* Main Live-Mirror Content Area */}
      <main className="flex-1">{children}</main>

      {/* Minimal Mirror Footer */}
      <footer className="border-t border-border-subtle bg-bg-surface py-6 px-6 text-xs text-text-muted font-light">
        <div className="max-w-[1600px] mx-auto flex flex-col sm:flex-row justify-between items-center gap-3 text-center">
          <span className="font-serif tracking-widest text-text-primary uppercase">
            Website Buildora • Admin CMS
          </span>
          <span className="font-mono text-[11px]">
            Press <kbd className="px-1.5 py-0.5 rounded bg-bg-elevated border border-border-subtle">Ctrl/Cmd + S</kbd> to sync edits • <kbd className="px-1.5 py-0.5 rounded bg-bg-elevated border border-border-subtle">Esc</kbd> to dismiss
          </span>
        </div>
      </footer>
    </div>
  );
}
