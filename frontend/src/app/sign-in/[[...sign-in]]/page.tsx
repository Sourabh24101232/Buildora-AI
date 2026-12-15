'use client';

import { Suspense } from 'react';
import { useSearchParams } from 'next/navigation';
import { SignIn } from '@clerk/nextjs';
import { useTheme } from '@/components/providers/ThemeProvider';
import { getClerkAppearance } from '@/lib/clerkAppearance';

function getSafeRedirectPath(raw: string | null): string | undefined {
  if (!raw) return undefined;
  if (raw.startsWith('/') && !raw.startsWith('//')) {
    return raw;
  }
  return undefined;
}

function SignInForm() {
  const { theme } = useTheme();
  const searchParams = useSearchParams();
  const explicitRedirect = getSafeRedirectPath(searchParams.get('redirect_url'));

  return (
    <SignIn
      path="/sign-in"
      routing="path"
      signUpUrl="/sign-up"
      fallbackRedirectUrl={explicitRedirect ?? '/workspace'}
      forceRedirectUrl={explicitRedirect}
      appearance={getClerkAppearance(theme)}
    />
  );
}

/** Clerk Sign-In page supporting Username/Password, Google OAuth, GitHub OAuth, and Forgot Password. */
export default function SignInPage() {
  return (
    <section className="min-h-[calc(100vh-4rem)] sm:min-h-[calc(100vh-5rem)] flex items-center justify-center px-4 sm:px-6 py-8 sm:py-12 bg-bg-primary">
      <div className="w-full max-w-md flex flex-col items-center [&>*]:max-w-full">
        <Suspense
          fallback={
            <div className="w-full max-w-sm h-96 rounded-sm border border-border-subtle bg-bg-surface animate-pulse" />
          }
        >
          <SignInForm />
        </Suspense>
      </div>
    </section>
  );
}
