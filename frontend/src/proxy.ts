import { clerkClient, clerkMiddleware, createRouteMatcher } from '@clerk/nextjs/server';
import { NextResponse } from 'next/server';

const isProtectedRoute = createRouteMatcher([
  '/workspace(.*)',
  '/profile(.*)',
  '/feedback(.*)',
  '/admin(.*)',
]);

const isAdminRoute = createRouteMatcher(['/admin(.*)']);

function extractRoleFromClaims(sessionClaims: unknown): string | undefined {
  if (!sessionClaims || typeof sessionClaims !== 'object') {
    return undefined;
  }
  const claims = sessionClaims as {
    metadata?: { role?: unknown };
    publicMetadata?: { role?: unknown };
  };
  const role = claims.metadata?.role ?? claims.publicMetadata?.role;
  return typeof role === 'string' ? role : undefined;
}

export default clerkMiddleware(async (auth, req) => {
  if (!isProtectedRoute(req)) {
    return NextResponse.next();
  }

  const { userId, sessionClaims, redirectToSignIn } = await auth();
  if (!userId) {
    return redirectToSignIn({ returnBackUrl: req.url });
  }

  if (isAdminRoute(req)) {
    let role = extractRoleFromClaims(sessionClaims);

    // Fallback to Clerk Backend API when custom session token claims do not expose publicMetadata
    if (role === undefined) {
      try {
        const client = await clerkClient();
        const user = await client.users.getUser(userId);
        const rawRole = user.publicMetadata?.role;
        role = typeof rawRole === 'string' ? rawRole : 'student';
      } catch {
        role = 'student';
      }
    }

    if (role !== 'admin') {
      return NextResponse.redirect(new URL('/', req.url));
    }
  }

  return NextResponse.next();
});

export const config = {
  matcher: [
    '/((?!_next|[^?]*\\.(?:html?|css|js(?!on)|jpe?g|webp|png|gif|svg|ttf|woff2?|ico|csv|docx?|xlsx?|zip|webmanifest)).*)',
    '/(api|trpc)(.*)',
  ],
};
