import type { ComponentProps } from 'react';
import type { SignIn } from '@clerk/nextjs';
import type { ThemeMode } from '@/components/providers/ThemeProvider';

export type ClerkAppearance = NonNullable<ComponentProps<typeof SignIn>['appearance']>;

/**
 * Generates Obsidian & Soft Gold Clerk appearance settings synchronized with the active theme.
 * Explicit hex values are passed in `variables` so Clerk's internal color utilities resolve reliably.
 */
export function getClerkAppearance(theme: ThemeMode = 'dark'): ClerkAppearance {
  const isDark = theme === 'dark';

  const bgSurface = isDark ? '#121215' : '#FFFFFF';
  const bgElevated = isDark ? '#18181C' : '#F3F1EC';
  const borderSubtle = isDark ? '#242429' : '#E4E0D8';
  const borderGold = isDark ? 'rgba(212, 175, 55, 0.35)' : 'rgba(180, 140, 28, 0.40)';
  const accentGold = isDark ? '#D4AF37' : '#B48C1C';
  const accentGoldHover = isDark ? '#E5C158' : '#9A7412';
  const textPrimary = isDark ? '#F4F4F5' : '#141416';
  const textSecondary = isDark ? '#A1A1AA' : '#52525B';

  return {
    variables: {
      colorPrimary: accentGold,
      colorBackground: bgSurface,
      colorInput: bgElevated,
      colorInputForeground: textPrimary,
      colorForeground: textPrimary,
      colorMutedForeground: textSecondary,
      colorDanger: isDark ? '#F43F5E' : '#E11D48',
      colorSuccess: isDark ? '#10B981' : '#059669',
      fontFamily: 'var(--font-inter), ui-sans-serif, system-ui, sans-serif',
      borderRadius: '0.25rem',
    },
    elements: {
      rootBox: 'w-full max-w-[440px] mx-auto',
      cardBox: 'w-full shadow-2xl',
      card: {
        backgroundColor: bgSurface,
        border: `1px solid ${borderSubtle}`,
        overflow: 'hidden',
        boxShadow: isDark
          ? '0 24px 60px -15px rgba(0, 0, 0, 0.75)'
          : '0 20px 45px -15px rgba(20, 20, 22, 0.12)',
      },
      alert: {
        maxWidth: '100%',
        overflowWrap: 'anywhere',
      },
      alertText: {
        overflowWrap: 'anywhere',
        wordBreak: 'break-word',
      },
      headerTitle: {
        fontFamily: 'var(--font-playfair), Georgia, serif',
        fontWeight: 600,
        letterSpacing: '0.01em',
        color: textPrimary,
      },
      headerSubtitle: {
        color: textSecondary,
      },
      socialButtonsBlockButton: {
        backgroundColor: bgElevated,
        border: `1px solid ${borderSubtle}`,
        color: textPrimary,
        transition: 'border-color 0.2s ease, background-color 0.2s ease',
      },
      socialButtonsBlockButtonText: {
        color: textPrimary,
        fontWeight: 500,
      },
      dividerLine: {
        backgroundColor: borderSubtle,
      },
      dividerText: {
        color: textSecondary,
        fontSize: '11px',
        textTransform: 'uppercase',
        letterSpacing: '0.16em',
      },
      formFieldLabel: {
        color: textSecondary,
        fontSize: '12px',
        fontWeight: 500,
      },
      formFieldInput: {
        backgroundColor: bgElevated,
        border: `1px solid ${borderSubtle}`,
        color: textPrimary,
      },
      formButtonPrimary: {
        backgroundColor: accentGold,
        color: '#0A0A0B',
        fontWeight: 600,
        letterSpacing: '0.06em',
        textTransform: 'uppercase',
        boxShadow: 'none',
      },
      formButtonPrimaryHover: {
        backgroundColor: accentGoldHover,
      },
      footerActionLink: {
        color: accentGold,
        fontWeight: 500,
      },
      formFieldAction: {
        color: accentGold,
      },
      formResendCodeLink: {
        color: accentGold,
      },
      identityPreview: {
        backgroundColor: bgElevated,
        border: `1px solid ${borderGold}`,
      },
      identityPreviewText: {
        color: textPrimary,
      },
      identityPreviewEditButton: {
        color: accentGold,
      },
      footer: {
        borderTop: `1px solid ${borderSubtle}`,
      },
    },
  };
}

export const buildoraClerkAppearance: ClerkAppearance = getClerkAppearance('dark');
