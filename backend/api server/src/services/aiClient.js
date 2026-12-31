import env from '../config/env.js';
import { AppError } from '../middleware/errorHandler.js';

const WARMUP_COOLDOWN_MS = 60_000;
let lastWarmupAt = 0;

/**
 * Fires a non-blocking health probe to wake the AI microservice if it is sleeping.
 * Rate-limited in-memory to at most once per minute.
 */
export function warmUpAiService() {
  const now = Date.now();
  if (now - lastWarmupAt < WARMUP_COOLDOWN_MS) {
    return;
  }
  lastWarmupAt = now;

  fetch(`${env.aiServiceUrl}/health`, {
    method: 'GET',
    signal: AbortSignal.timeout(60_000),
  }).catch(() => {});
}

async function postToAiService(endpoint, payload, timeoutMs) {
  const url = `${env.aiServiceUrl}${endpoint}`;
  let response;

  try {
    response = await fetch(url, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'X-Internal-Secret': env.internalAiSecret,
      },
      body: JSON.stringify(payload),
      signal: AbortSignal.timeout(timeoutMs),
    });
  } catch (err) {
    if (err?.name === 'TimeoutError' || err?.name === 'AbortError') {
      throw new AppError(504, 'AI_SERVICE_TIMEOUT', 'AI service timed out while processing your request.');
    }
    throw new AppError(503, 'AI_SERVICE_UNAVAILABLE', 'AI microservice is currently unavailable.');
  }

  let data = null;
  try {
    data = await response.json();
  } catch {
    data = null;
  }

  if (!response.ok) {
    const upstreamMessage =
      data?.detail || data?.error?.message || data?.message || 'AI microservice returned an error.';
    const statusCode = response.status >= 500 ? 502 : response.status;
    throw new AppError(statusCode, 'AI_SERVICE_ERROR', String(upstreamMessage));
  }

  return data;
}

/**
 * Calls FastAPI POST /internal/ask for topic-grounded mentorship Q&A.
 */
export async function requestTopicMentor({ topicTitle, platformNotes, prompt }) {
  const data = await postToAiService(
    '/internal/ask',
    {
      topic_title: topicTitle,
      platform_notes: platformNotes || '',
      prompt,
    },
    60_000
  );

  return {
    answer: data?.answer || '',
    model: data?.model || 'gemini-2.5-flash-lite',
  };
}

/**
 * Calls FastAPI POST /internal/ask/stream and returns the streaming Response.
 * Links the caller's AbortSignal with a 60s timeout.
 */
export async function requestTopicMentorStream({ topicTitle, platformNotes, prompt, signal }) {
  const url = `${env.aiServiceUrl}/internal/ask/stream`;
  const timeoutSignal = AbortSignal.timeout(60_000);
  const combinedSignal = signal ? AbortSignal.any([signal, timeoutSignal]) : timeoutSignal;

  let response;
  try {
    response = await fetch(url, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        Accept: 'text/event-stream',
        'X-Internal-Secret': env.internalAiSecret,
      },
      body: JSON.stringify({
        topic_title: topicTitle,
        platform_notes: platformNotes || '',
        prompt,
      }),
      signal: combinedSignal,
    });
  } catch (err) {
    if (signal?.aborted) {
      throw err;
    }
    if (err?.name === 'TimeoutError' || err?.name === 'AbortError') {
      throw new AppError(504, 'AI_SERVICE_TIMEOUT', 'AI service timed out while processing your request.');
    }
    throw new AppError(503, 'AI_SERVICE_UNAVAILABLE', 'AI microservice is currently unavailable.');
  }

  if (!response.ok || !response.body) {
    let data = null;
    try {
      data = await response.json();
    } catch {
      data = null;
    }
    const upstreamMessage =
      data?.detail || data?.error?.message || data?.message || 'AI microservice returned an error.';
    const statusCode = response.status >= 500 ? 502 : response.status;
    throw new AppError(statusCode, 'AI_SERVICE_ERROR', String(upstreamMessage));
  }

  return response;
}

/**
 * Calls FastAPI POST /internal/audit-project for 4-category GitHub repository evaluation.
 */
export async function requestProjectAudit({ stepTitle, variantTitle, difficulty, repoUrl, specs }) {
  return postToAiService(
    '/internal/audit-project',
    {
      step_title: stepTitle,
      variant_title: variantTitle,
      difficulty,
      repo_url: repoUrl,
      specs,
    },
    90_000
  );
}
