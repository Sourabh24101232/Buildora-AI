'use client';

import { useEffect, type ReactNode } from 'react';
import { Toaster } from 'react-hot-toast';
import { getApiBaseUrl } from '@/lib/apiClient';
import { ThemeProvider, useTheme } from './ThemeProvider';

const WARMUP_SESSION_KEY = 'buildora_backend_warmed';

function BackendWarmupProbe() {
  useEffect(() => {
    try {
      if (window.sessionStorage.getItem(WARMUP_SESSION_KEY) === '1') {
        return;
      }
      window.sessionStorage.setItem(WARMUP_SESSION_KEY, '1');
    } catch {
      // Ignore storage access errors in restricted browsing contexts.
    }

    fetch(`${getApiBaseUrl()}/api/health?warmup=1`, {
      method: 'GET',
      mode: 'cors',
      cache: 'no-store',
    }).catch(() => {});
  }, []);

  return null;
}

function ThemedToaster() {
  const { isDarkMode } = useTheme();

  return (
    <Toaster
      position="bottom-right"
      toastOptions={{
        duration: 3500,
        style: {
          background: isDarkMode ? '#18181C' : '#FFFFFF',
          color: isDarkMode ? '#F4F4F5' : '#141416',
          border: isDarkMode
            ? '1px solid rgba(212, 175, 55, 0.35)'
            : '1px solid rgba(180, 140, 28, 0.40)',
          fontFamily: 'var(--font-sans)',
          fontSize: '13px',
          borderRadius: '4px',
        },
        success: {
          iconTheme: {
            primary: '#10B981',
            secondary: isDarkMode ? '#18181C' : '#FFFFFF',
          },
        },
        error: {
          iconTheme: {
            primary: '#F43F5E',
            secondary: isDarkMode ? '#18181C' : '#FFFFFF',
          },
        },
      }}
    />
  );
}

export function AppProviders({ children }: { children: ReactNode }) {
  return (
    <ThemeProvider>
      <BackendWarmupProbe />
      {children}
      <ThemedToaster />
    </ThemeProvider>
  );
}
