import type { Metadata } from 'next';
import { Inter, JetBrains_Mono, Playfair_Display } from 'next/font/google';
import { ClerkProvider } from '@clerk/nextjs';
import type { ReactNode } from 'react';
import { Navbar } from '@/components/layout/Navbar';
import { AppProviders } from '@/components/providers/AppProviders';
import './globals.css';

const playfair = Playfair_Display({
  subsets: ['latin'],
  weight: ['400', '500', '600', '700'],
  style: ['normal', 'italic'],
  variable: '--font-playfair',
  display: 'swap',
});

const inter = Inter({
  subsets: ['latin'],
  variable: '--font-inter',
  display: 'swap',
});

const jetbrainsMono = JetBrains_Mono({
  subsets: ['latin'],
  variable: '--font-jetbrains-mono',
  display: 'swap',
});

export const metadata: Metadata = {
  title: 'Website Buildora — Architecting Code Mastery',
  description:
    'Milestone-driven web engineering curriculum, contextual AI mentorship, and automated GitHub repository audits.',
};

export default function RootLayout({
  children,
}: Readonly<{
  children: ReactNode;
}>) {
  return (
    <ClerkProvider
      signInUrl="/sign-in"
      signUpUrl="/sign-up"
      appearance={{
        variables: {
          colorPrimary: '#D4AF37',
          colorBackground: '#121215',
          colorInput: '#18181C',
          colorInputForeground: '#F4F4F5',
          colorForeground: '#F4F4F5',
          colorMutedForeground: '#A1A1AA',
          borderRadius: '0.25rem',
        },
      }}
    >
      <html
        lang="en"
        data-theme="dark"
        suppressHydrationWarning
        className={`${playfair.variable} ${inter.variable} ${jetbrainsMono.variable}`}
      >
        <body className="min-h-screen flex flex-col antialiased">
          <AppProviders>
            <Navbar />
            <main className="flex-1">{children}</main>
          </AppProviders>
        </body>
      </html>
    </ClerkProvider>
  );
}
