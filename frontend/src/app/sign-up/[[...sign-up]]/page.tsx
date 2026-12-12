'use client';

import { SignUp } from '@clerk/nextjs';
import { useTheme } from '@/components/providers/ThemeProvider';
import { getClerkAppearance } from '@/lib/clerkAppearance';

/** Clerk Sign-Up page supporting Username/Password, Google OAuth, and GitHub OAuth. */
export default function SignUpPage() {
  const { theme } = useTheme();

  return (
    <section className="min-h-[calc(100vh-5rem)] flex items-center justify-center px-6 py-12 bg-bg-primary">
      <div className="w-full max-w-md flex flex-col items-center">
        <SignUp
          path="/sign-up"
          routing="path"
          signInUrl="/sign-in"
          fallbackRedirectUrl="/workspace"
          appearance={getClerkAppearance(theme)}
        />
      </div>
    </section>
  );
}
