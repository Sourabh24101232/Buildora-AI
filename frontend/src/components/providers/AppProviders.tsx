'use client';

import type { ReactNode } from 'react';
import { Toaster } from 'react-hot-toast';
import { ThemeProvider, useTheme } from './ThemeProvider';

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
      {children}
      <ThemedToaster />
    </ThemeProvider>
  );
}
