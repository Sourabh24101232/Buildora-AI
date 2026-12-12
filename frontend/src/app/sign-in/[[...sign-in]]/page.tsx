'use client';

import { SignIn } from '@clerk/nextjs';
import { useTheme } from '@/components/providers/ThemeProvider';
import { getClerkAppearance } from '@/lib/clerkAppearance';

/** Clerk Sign-In page supporting Username/Password, Google OAuth, GitHub OAuth, and Forgot Password. */
export default function SignInPage() {
  const { theme } = useTheme();

  return (
    <section className="min-h-[calc(100vh-5rem)] flex items-center justify-center px-6 py-12 bg-bg-primary">
      <div className="w-full max-w-md flex flex-col items-center">
        <SignIn
          path="/sign-in"
          routing="path"
          signUpUrl="/sign-up"
          fallbackRedirectUrl="/workspace"
          appearance={getClerkAppearance(theme)}
        />
      </div>
    </section>
  );
}
