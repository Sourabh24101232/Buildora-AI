import { getAuth } from '@clerk/express';
import { AppError } from './errorHandler.js';
import { syncClerkUser } from '../services/userSync.js';

/**
 * Enforces a verified Clerk session token and attaches the synced PostgreSQL user (`req.user`).
 */
export async function requireAuth(req, _res, next) {
  const auth = getAuth(req);
  if (!auth?.userId) {
    return next(new AppError(401, 'UNAUTHORIZED', 'Authentication required.'));
  }

  const user = await syncClerkUser(auth.userId, auth.sessionClaims);
  req.clerkAuth = auth;
  req.user = user;
  return next();
}

/**
 * Attaches `req.user` if a valid Clerk session is present; otherwise continues as guest (`req.user = null`).
 */
export async function optionalAuth(req, _res, next) {
  const auth = getAuth(req);
  if (!auth?.userId) {
    req.clerkAuth = null;
    req.user = null;
    return next();
  }

  try {
    req.clerkAuth = auth;
    req.user = await syncClerkUser(auth.userId, auth.sessionClaims);
  } catch {
    req.user = null;
  }
  return next();
}

/**
 * Restricts access to users with Clerk `publicMetadata.role === "admin"`.
 */
export function requireAdmin(req, _res, next) {
  if (!req.user) {
    return next(new AppError(401, 'UNAUTHORIZED', 'Authentication required.'));
  }

  if (req.user.role !== 'admin') {
    return next(new AppError(403, 'FORBIDDEN', 'Administrator privileges required.'));
  }

  return next();
}
