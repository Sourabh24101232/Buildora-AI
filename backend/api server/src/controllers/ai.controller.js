import crypto from 'node:crypto';
import { query } from '../db/pool.js';
import { AppError } from '../middleware/errorHandler.js';
import { requestTopicMentor, requestTopicMentorStream } from '../services/aiClient.js';

const MAX_PROMPT_LENGTH = 1000;

function computePromptHash(prompt, platformNotes) {
  const normalizedPrompt = prompt.trim().toLowerCase().replace(/\s+/g, ' ');
  const normalizedNotes = (platformNotes || '').trim();
  return crypto
    .createHash('sha256')
    .update(`${normalizedPrompt}\n---\n${normalizedNotes}`)
    .digest('hex');
}

function writeSseEvent(res, event, data) {
  if (res.writableEnded || res.destroyed) return;
  res.write(`event: ${event}\ndata: ${JSON.stringify(data)}\n\n`);
}

function parseSseFrame(rawFrame) {
  let event = 'message';
  const dataLines = [];

  for (const line of rawFrame.split('\n')) {
    if (line.startsWith('event:')) {
      event = line.slice(6).trim();
    } else if (line.startsWith('data:')) {
      dataLines.push(line.slice(5).trimStart());
    }
  }

  if (dataLines.length === 0) return null;
  try {
    return { event, data: JSON.parse(dataLines.join('\n')) };
  } catch {
    return null;
  }
}

async function resolveTopicAndCacheContext(req) {
  const topicId = typeof req.body?.topicId === 'string' ? req.body.topicId.trim() : '';
  const prompt = typeof req.body?.prompt === 'string' ? req.body.prompt.trim() : '';

  if (!topicId) {
    throw new AppError(400, 'VALIDATION_ERROR', 'topicId is required.');
  }

  if (!prompt) {
    throw new AppError(400, 'VALIDATION_ERROR', 'prompt is required.');
  }

  if (prompt.length > MAX_PROMPT_LENGTH) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      `prompt must be ${MAX_PROMPT_LENGTH} characters or fewer.`
    );
  }

  const topicRes = await query(
    `SELECT id, title, platform_notes, ai_summary
     FROM curriculum_topics
     WHERE id = $1`,
    [topicId]
  );

  if (topicRes.rows.length === 0) {
    throw new AppError(404, 'TOPIC_NOT_FOUND', `Curriculum topic "${topicId}" not found.`);
  }

  const topic = topicRes.rows[0];
  const aiContext =
    (topic.ai_summary || '').trim() || (topic.platform_notes || '').slice(0, 3500);
  const promptHash = computePromptHash(prompt, aiContext);

  const cacheRes = await query(
    `SELECT response_text, model_name, created_at
     FROM ai_qa_cache
     WHERE topic_id = $1 AND prompt_hash = $2`,
    [topic.id, promptHash]
  );

  return {
    topic,
    prompt,
    aiContext,
    promptHash,
    cachedRow: cacheRes.rows[0] || null,
  };
}

/**
 * POST /api/ai/ask
 * Loads topic context from PostgreSQL, serves identical hits from ai_qa_cache,
 * and proxies cache misses to FastAPI POST /internal/ask.
 */
export async function askBuildoraAi(req, res) {
  const { topic, prompt, aiContext, promptHash, cachedRow } =
    await resolveTopicAndCacheContext(req);

  if (cachedRow) {
    return res.status(200).json({
      topicId: topic.id,
      topicTitle: topic.title,
      prompt,
      answer: cachedRow.response_text,
      model: cachedRow.model_name,
      cached: true,
    });
  }

  const aiResult = await requestTopicMentor({
    topicTitle: topic.title,
    platformNotes: aiContext,
    prompt,
  });

  await query(
    `INSERT INTO ai_qa_cache (topic_id, prompt_hash, prompt_text, response_text, model_name)
     VALUES ($1, $2, $3, $4, $5)
     ON CONFLICT (topic_id, prompt_hash) DO NOTHING`,
    [topic.id, promptHash, prompt, aiResult.answer, aiResult.model]
  );

  return res.status(200).json({
    topicId: topic.id,
    topicTitle: topic.title,
    prompt,
    answer: aiResult.answer,
    model: aiResult.model,
    cached: false,
  });
}

/**
 * POST /api/ai/ask/stream
 * Streams AI mentor responses as Server-Sent Events, serving cached hits instantly
 * and persisting live answers to ai_qa_cache only after clean stream completion.
 */
export async function askBuildoraAiStream(req, res) {
  const { topic, prompt, aiContext, promptHash, cachedRow } =
    await resolveTopicAndCacheContext(req);

  if (cachedRow) {
    res.setHeader('Content-Type', 'text/event-stream; charset=utf-8');
    res.setHeader('Cache-Control', 'no-cache, no-transform');
    res.setHeader('Connection', 'keep-alive');
    res.setHeader('X-Accel-Buffering', 'no');
    res.flushHeaders?.();

    writeSseEvent(res, 'token', { text: cachedRow.response_text });
    writeSseEvent(res, 'done', {
      model: cachedRow.model_name,
      cached: true,
      followUps: [],
    });
    return res.end();
  }

  const upstreamAbort = new AbortController();
  let clientDisconnected = false;

  res.on('close', () => {
    if (!res.writableEnded) {
      clientDisconnected = true;
      upstreamAbort.abort();
    }
  });

  let upstreamResponse;
  try {
    upstreamResponse = await requestTopicMentorStream({
      topicTitle: topic.title,
      platformNotes: aiContext,
      prompt,
      signal: upstreamAbort.signal,
    });
  } catch (err) {
    if (clientDisconnected) {
      return res.end();
    }
    throw err;
  }

  res.setHeader('Content-Type', 'text/event-stream; charset=utf-8');
  res.setHeader('Cache-Control', 'no-cache, no-transform');
  res.setHeader('Connection', 'keep-alive');
  res.setHeader('X-Accel-Buffering', 'no');
  res.flushHeaders?.();

  const reader = upstreamResponse.body.getReader();
  const decoder = new TextDecoder();
  let sseBuffer = '';
  let fullAnswer = '';
  let modelName = 'gemini-2.5-flash-lite';
  let followUps = [];
  let streamCompleted = false;
  let streamFailed = false;

  const handleFrame = (rawFrame) => {
    const parsed = parseSseFrame(rawFrame);
    if (!parsed) return;

    if (parsed.event === 'token' && typeof parsed.data?.text === 'string') {
      fullAnswer += parsed.data.text;
      writeSseEvent(res, 'token', { text: parsed.data.text });
    } else if (parsed.event === 'done') {
      streamCompleted = true;
      if (typeof parsed.data?.model === 'string' && parsed.data.model.trim()) {
        modelName = parsed.data.model.trim();
      }
      if (Array.isArray(parsed.data?.followUps)) {
        followUps = parsed.data.followUps
          .filter((item) => typeof item === 'string' && item.trim())
          .slice(0, 3);
      }
    } else if (parsed.event === 'error') {
      streamFailed = true;
      writeSseEvent(res, 'error', {
        code: typeof parsed.data?.code === 'string' ? parsed.data.code : 'AI_SERVICE_ERROR',
        message:
          typeof parsed.data?.message === 'string'
            ? parsed.data.message
            : 'Failed to stream response from AI mentor.',
      });
    }
  };

  try {
    while (true) {
      const { value, done } = await reader.read();
      if (done) break;

      sseBuffer += decoder.decode(value, { stream: true }).replace(/\r\n/g, '\n');

      let boundaryIdx = sseBuffer.indexOf('\n\n');
      while (boundaryIdx !== -1) {
        const frame = sseBuffer.slice(0, boundaryIdx);
        sseBuffer = sseBuffer.slice(boundaryIdx + 2);
        if (frame.trim()) {
          handleFrame(frame);
        }
        boundaryIdx = sseBuffer.indexOf('\n\n');
      }
    }

    const tail = (sseBuffer + decoder.decode()).replace(/\r\n/g, '\n').trim();
    if (tail) {
      handleFrame(tail);
    }

    const cleanedAnswer = fullAnswer.trim();
    if (!clientDisconnected && !streamFailed && streamCompleted && cleanedAnswer) {
      await query(
        `INSERT INTO ai_qa_cache (topic_id, prompt_hash, prompt_text, response_text, model_name)
         VALUES ($1, $2, $3, $4, $5)
         ON CONFLICT (topic_id, prompt_hash) DO NOTHING`,
        [topic.id, promptHash, prompt, cleanedAnswer, modelName]
      ).catch((cacheErr) => {
        console.error('Failed to persist streamed AI response in cache:', cacheErr?.message || cacheErr);
      });

      writeSseEvent(res, 'done', {
        model: modelName,
        cached: false,
        followUps,
      });
    } else if (!clientDisconnected && !streamFailed && !streamCompleted) {
      writeSseEvent(res, 'error', {
        code: 'AI_STREAM_INCOMPLETE',
        message: 'AI mentor stream ended before completing. Please try again.',
      });
    }
  } catch (err) {
    if (!clientDisconnected) {
      const isTimeout = err?.name === 'TimeoutError' || err?.name === 'AbortError';
      writeSseEvent(res, 'error', {
        code: isTimeout ? 'AI_SERVICE_TIMEOUT' : 'AI_SERVICE_ERROR',
        message: isTimeout
          ? 'AI service timed out while streaming your response.'
          : 'Unable to finish streaming response from AI mentor.',
      });
    }
  } finally {
    reader.releaseLock();
    if (!res.writableEnded) {
      res.end();
    }
  }
}
