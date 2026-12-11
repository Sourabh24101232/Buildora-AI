import { createClerkClient } from '@clerk/express';
import env from '../config/env.js';
import { query } from '../db/pool.js';
import { AppError } from '../middleware/errorHandler.js';

const clerkClient = createClerkClient({
  secretKey: env.clerkSecretKey,
  publishableKey: env.clerkPublishableKey,
});

const SYNC_TTL_MS = 60_000;
const recentSyncTimestamps = new Map();

function resolveClaimsRole(sessionClaims) {
  const role =
    sessionClaims?.publicMetadata?.role ??
    sessionClaims?.metadata?.role ??
    null;
  return role === 'admin' ? 'admin' : 'student';
}

/**
 * Normalizes a Clerk Backend User resource into Buildora's PostgreSQL users schema.
 */
export function extractClerkProfile(clerkUser, sessionClaims = {}) {
  const emailList = Array.isArray(clerkUser?.emailAddresses) ? clerkUser.emailAddresses : [];
  const primaryEmailObj =
    emailList.find((item) => item.id === clerkUser?.primaryEmailAddressId) || emailList[0] || null;
  const email = primaryEmailObj?.emailAddress || null;

  const fullName = [clerkUser?.firstName, clerkUser?.lastName].filter(Boolean).join(' ').trim();
  const emailPrefix = email ? email.split('@')[0] : '';
  const username = clerkUser?.username || fullName || emailPrefix || 'Builder';

  const externalAccounts = Array.isArray(clerkUser?.externalAccounts)
    ? clerkUser.externalAccounts
    : [];
  const githubAccount = externalAccounts.find(
    (acc) => acc?.provider === 'oauth_github' || acc?.provider === 'github'
  );
  const githubHandle = githubAccount?.username || null;

  const role =
    clerkUser?.publicMetadata?.role === 'admin' || resolveClaimsRole(sessionClaims) === 'admin'
      ? 'admin'
      : 'student';

  return {
    clerkUserId: clerkUser.id,
    username,
    email,
    avatarUrl: clerkUser?.imageUrl || null,
    githubHandle,
    role,
  };
}

/**
 * Upserts a normalized Clerk user profile into PostgreSQL `users`.
 */
export async function upsertSyncedUser(profile) {
  const { rows } = await query(
    `INSERT INTO users (clerk_user_id, username, email, avatar_url, github_handle, role)
     VALUES ($1, $2, $3, $4, $5, $6)
     ON CONFLICT (clerk_user_id)
     DO UPDATE SET
       username = EXCLUDED.username,
       email = EXCLUDED.email,
       avatar_url = EXCLUDED.avatar_url,
       github_handle = EXCLUDED.github_handle,
       role = EXCLUDED.role,
       updated_at = NOW()
     RETURNING id, clerk_user_id, username, email, avatar_url, github_handle, role, created_at, updated_at`,
    [
      profile.clerkUserId,
      profile.username,
      profile.email,
      profile.avatarUrl,
      profile.githubHandle,
      profile.role,
    ]
  );

  return rows[0];
}

/**
 * Verifies/syncs an authenticated Clerk user into PostgreSQL `users` on first API call
 * and refreshes periodically when the in-process sync TTL expires.
 */
export async function syncClerkUser(clerkUserId, sessionClaims = {}) {
  const existingResult = await query(
    `SELECT id, clerk_user_id, username, email, avatar_url, github_handle, role, created_at, updated_at
     FROM users
     WHERE clerk_user_id = $1`,
    [clerkUserId]
  );
  const existingUser = existingResult.rows[0] || null;
  const lastSyncedAt = recentSyncTimestamps.get(clerkUserId) || 0;
  const claimsRole = resolveClaimsRole(sessionClaims);

  const isFresh =
    existingUser !== null &&
    Date.now() - lastSyncedAt < SYNC_TTL_MS &&
    (claimsRole !== 'admin' || existingUser.role === 'admin');

  if (isFresh) {
    return existingUser;
  }

  try {
    const clerkUser = await clerkClient.users.getUser(clerkUserId);
    const profile = extractClerkProfile(clerkUser, sessionClaims);
    const syncedUser = await upsertSyncedUser(profile);
    recentSyncTimestamps.set(clerkUserId, Date.now());
    return syncedUser;
  } catch (err) {
    if (existingUser) {
      return existingUser;
    }

    if (err?.status === 404) {
      throw new AppError(401, 'UNAUTHORIZED', 'Clerk user account not found.');
    }

    throw new AppError(502, 'CLERK_SYNC_FAILED', 'Unable to verify user profile with Clerk.');
  }
}
