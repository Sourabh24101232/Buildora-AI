import env from '../config/env.js';

/**
 * Structured HTTP error for domain and validation failures.
 */
export class AppError extends Error {
  constructor(statusCode, code, message, details = undefined) {
    super(message);
    this.name = 'AppError';
    this.statusCode = statusCode;
    this.code = code;
    this.details = details;
  }
}

/**
 * Catch-all 404 handler for unmatched API routes.
 */
export function notFoundHandler(req, res) {
  res.status(404).json({
    error: {
      code: 'NOT_FOUND',
      message: `Route not found: ${req.method} ${req.originalUrl}`,
    },
  });
}

/**
 * Centralized Express v5 error-handling middleware.
 */
export function errorHandler(err, req, res, _next) {
  if (err instanceof SyntaxError && err.status === 400 && 'body' in err) {
    return res.status(400).json({
      error: {
        code: 'INVALID_JSON',
        message: 'Malformed JSON request payload.',
      },
    });
  }

  if (err?.type === 'entity.too.large' || err?.status === 413 || err?.statusCode === 413) {
    return res.status(413).json({
      error: {
        code: 'PAYLOAD_TOO_LARGE',
        message:
          'Request payload exceeds the maximum allowed size. Please upload a smaller image or paste an image URL.',
      },
    });
  }

  const statusCode = Number.isInteger(err?.statusCode)
    ? err.statusCode
    : Number.isInteger(err?.status)
      ? err.status
      : 500;

  const code =
    typeof err?.code === 'string' && err.code.length > 0
      ? err.code
      : statusCode >= 500
        ? 'INTERNAL_SERVER_ERROR'
        : 'REQUEST_ERROR';

  const message =
    statusCode >= 500 && env.isProduction
      ? 'An unexpected server error occurred.'
      : err?.message || 'An unexpected server error occurred.';

  if (statusCode >= 500) {
    console.error(`[API Error] ${req.method} ${req.originalUrl}:`, err?.message || err);
  }

  const payload = {
    error: {
      code,
      message,
    },
  };

  if (err?.details !== undefined) {
    payload.error.details = err.details;
  }

  if (!env.isProduction && statusCode >= 500 && err?.stack) {
    payload.error.stack = err.stack;
  }

  return res.status(statusCode).json(payload);
}
