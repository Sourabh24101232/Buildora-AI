import type {
  AdminCurriculumChapter,
  AdminCurriculumResponse,
  AdminCurriculumTopic,
  AdminProjectSpec,
  ApiErrorEnvelope,
  AskAiRequest,
  AskAiResponse,
  AskAiStreamHandlers,
  AuditProjectInput,
  CurriculumResponse,
  Difficulty,
  FeedbackQueryParams,
  FeedbackReply,
  FeedbackResponse,
  FeedbackReview,
  HallOfCraftsmanshipResponse,
  HeartbeatResponse,
  MediaUploadSignatureResponse,
  NoteContentFormat,
  NoteSourceStatus,
  ProfileSummaryResponse,
  ProjectAuditHistoryResponse,
  ProjectAuditResult,
  ProjectStateResponse,
  ProjectStateUpdate,
  ReorderCurriculumPayload,
  ShowcaseToggleResponse,
  SiteSettingKey,
  SiteSettingsResponse,
  SpecCheckResponse,
  SubmitFeedbackInput,
  TelemetrySnapshot,
  TopicNotesResponse,
  TopicProgressResponse,
  TopicProgressUpdate,
  UpdateFeedbackInput,
} from '@/types/buildora';

export type TokenGetter = () => Promise<string | null>;

/** Structured error thrown when the Express backend returns a non-2xx response or cannot be reached. */
export class ApiClientError extends Error {
  readonly status: number;
  readonly code: string;
  readonly details?: unknown;

  constructor(status: number, code: string, message: string, details?: unknown) {
    super(message);
    this.name = 'ApiClientError';
    this.status = status;
    this.code = code;
    this.details = details;
  }
}

export function getApiBaseUrl(): string {
  const configured = process.env.NEXT_PUBLIC_API_URL?.trim();
  const base = configured && configured.length > 0 ? configured : 'http://localhost:5000';
  return base.replace(/\/+$/, '');
}

interface RequestOptions {
  method?: 'GET' | 'POST' | 'PUT' | 'PATCH' | 'DELETE';
  body?: unknown;
  token?: string | null;
  getToken?: TokenGetter;
  headers?: Record<string, string>;
  signal?: AbortSignal;
  cache?: RequestCache;
}

async function resolveBearerToken(
  explicitToken?: string | null,
  getToken?: TokenGetter
): Promise<string | null> {
  if (explicitToken) return explicitToken;
  if (!getToken) return null;
  try {
    return await getToken();
  } catch {
    return null;
  }
}

export async function apiRequest<T>(path: string, options: RequestOptions = {}): Promise<T> {
  const {
    method = 'GET',
    body,
    token,
    getToken,
    headers: customHeaders = {},
    signal,
    cache = 'no-store',
  } = options;

  const bearerToken = await resolveBearerToken(token, getToken);
  const headers: Record<string, string> = {
    Accept: 'application/json',
    ...customHeaders,
  };

  if (body !== undefined) {
    headers['Content-Type'] = 'application/json';
  }
  if (bearerToken) {
    headers.Authorization = `Bearer ${bearerToken}`;
  }

  let response: Response;
  try {
    response = await fetch(`${getApiBaseUrl()}${path}`, {
      method,
      headers,
      body: body !== undefined ? JSON.stringify(body) : undefined,
      signal,
      cache,
    });
  } catch (err) {
    const message =
      err instanceof Error && err.name === 'AbortError'
        ? 'Request cancelled.'
        : 'Unable to reach Buildora API server.';
    throw new ApiClientError(0, 'NETWORK_ERROR', message);
  }

  const contentType = response.headers.get('content-type') || '';
  const isJson = contentType.includes('application/json');
  const parsedBody = isJson ? await response.json().catch(() => null) : null;

  if (!response.ok) {
    const errorObj = (parsedBody as Partial<ApiErrorEnvelope> | null)?.error;
    throw new ApiClientError(
      response.status,
      errorObj?.code || `HTTP_${response.status}`,
      errorObj?.message || `API request failed with status ${response.status}.`,
      errorObj?.details
    );
  }

  return parsedBody as T;
}

// ============================================================================
// Domain API Functions
// ============================================================================

export const telemetryApi = {
  getTelemetry(signal?: AbortSignal) {
    return apiRequest<TelemetrySnapshot>('/api/telemetry', { signal });
  },

  sendHeartbeat(
    payload: { visitorId?: string },
    options?: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<HeartbeatResponse>('/api/telemetry/heartbeat', {
      method: 'POST',
      body: payload,
      getToken: options?.getToken,
      token: options?.token,
      signal: options?.signal,
    });
  },

  getSiteSettings(signal?: AbortSignal) {
    return apiRequest<SiteSettingsResponse>('/api/site-settings', { signal });
  },
};

export const curriculumApi = {
  getCurriculum(options?: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }) {
    return apiRequest<CurriculumResponse>('/api/curriculum', options);
  },
};

export const notesApi = {
  getTopicNotes(
    topicId: string,
    options?: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<TopicNotesResponse>(
      `/api/topics/${encodeURIComponent(topicId)}/notes`,
      options
    );
  },

  saveTopicPersonalNotes(
    topicId: string,
    content: string,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<TopicNotesResponse>(`/api/topics/${encodeURIComponent(topicId)}/notes`, {
      method: 'PUT',
      body: { content },
      ...options,
    });
  },

  resetTopicPersonalNotes(
    topicId: string,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<TopicNotesResponse>(`/api/topics/${encodeURIComponent(topicId)}/notes`, {
      method: 'DELETE',
      ...options,
    });
  },
};

export const progressApi = {
  updateTopicProgress(
    topicId: string,
    payload: TopicProgressUpdate,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<TopicProgressResponse>(
      `/api/progress/topics/${encodeURIComponent(topicId)}`,
      {
        method: 'PATCH',
        body: payload,
        ...options,
      }
    );
  },

  updateSpecCheck(
    specId: string,
    checked: boolean,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<SpecCheckResponse>(`/api/progress/specs/${encodeURIComponent(specId)}`, {
      method: 'PATCH',
      body: { checked },
      ...options,
    });
  },

  updateProjectState(
    stepId: string,
    payload: ProjectStateUpdate,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<ProjectStateResponse>(`/api/projects/${encodeURIComponent(stepId)}/state`, {
      method: 'PATCH',
      body: payload,
      ...options,
    });
  },
};

export const aiApi = {
  askBuildoraAi(
    payload: AskAiRequest,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<AskAiResponse>('/api/ai/ask', {
      method: 'POST',
      body: payload,
      ...options,
    });
  },

  async askBuildoraAiStream(
    payload: AskAiRequest,
    handlers: AskAiStreamHandlers,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ): Promise<void> {
    const bearerToken = await resolveBearerToken(options.token, options.getToken);
    const headers: Record<string, string> = {
      'Content-Type': 'application/json',
      Accept: 'text/event-stream',
    };
    if (bearerToken) {
      headers.Authorization = `Bearer ${bearerToken}`;
    }

    let response: Response;
    try {
      response = await fetch(`${getApiBaseUrl()}/api/ai/ask/stream`, {
        method: 'POST',
        headers,
        body: JSON.stringify(payload),
        signal: options.signal,
        cache: 'no-store',
      });
    } catch (err) {
      if (err instanceof Error && err.name === 'AbortError') {
        throw err;
      }
      throw new ApiClientError(0, 'NETWORK_ERROR', 'Unable to reach Buildora API server.');
    }

    if (!response.ok) {
      const parsedBody = await response.json().catch(() => null);
      const errorObj = (parsedBody as Partial<ApiErrorEnvelope> | null)?.error;
      throw new ApiClientError(
        response.status,
        errorObj?.code || `HTTP_${response.status}`,
        errorObj?.message || `API request failed with status ${response.status}.`,
        errorObj?.details
      );
    }

    if (!response.body) {
      throw new ApiClientError(502, 'AI_STREAM_ERROR', 'AI stream response body is unavailable.');
    }

    const reader = response.body.getReader();
    const decoder = new TextDecoder();
    let buffer = '';
    let receivedDone = false;
    let receivedError = false;

    const dispatchFrame = (rawFrame: string) => {
      let event = 'message';
      const dataLines: string[] = [];

      for (const line of rawFrame.split('\n')) {
        if (line.startsWith('event:')) {
          event = line.slice(6).trim();
        } else if (line.startsWith('data:')) {
          dataLines.push(line.slice(5).trimStart());
        }
      }

      if (dataLines.length === 0) return;

      let parsed: Record<string, unknown>;
      try {
        parsed = JSON.parse(dataLines.join('\n')) as Record<string, unknown>;
      } catch {
        return;
      }

      if (event === 'token' && typeof parsed.text === 'string') {
        handlers.onToken(parsed.text);
      } else if (event === 'done') {
        receivedDone = true;
        handlers.onDone({
          model:
            typeof parsed.model === 'string' && parsed.model.trim()
              ? parsed.model
              : 'gemini-2.5-flash-lite',
          cached: Boolean(parsed.cached),
          followUps: Array.isArray(parsed.followUps)
            ? parsed.followUps.filter((item): item is string => typeof item === 'string' && item.trim().length > 0).slice(0, 3)
            : [],
        });
      } else if (event === 'error') {
        receivedError = true;
        handlers.onError({
          code: typeof parsed.code === 'string' ? parsed.code : 'AI_SERVICE_ERROR',
          message:
            typeof parsed.message === 'string'
              ? parsed.message
              : 'Unable to finish streaming response from AI mentor.',
        });
      }
    };

    try {
      while (true) {
        const { value, done } = await reader.read();
        if (done) break;

        buffer += decoder.decode(value, { stream: true }).replace(/\r\n/g, '\n');

        let boundaryIdx = buffer.indexOf('\n\n');
        while (boundaryIdx !== -1) {
          const frame = buffer.slice(0, boundaryIdx);
          buffer = buffer.slice(boundaryIdx + 2);
          if (frame.trim()) {
            dispatchFrame(frame);
          }
          boundaryIdx = buffer.indexOf('\n\n');
        }
      }

      const tail = (buffer + decoder.decode()).replace(/\r\n/g, '\n').trim();
      if (tail) {
        dispatchFrame(tail);
      }

      if (!receivedDone && !receivedError && !options.signal?.aborted) {
        handlers.onError({
          code: 'AI_STREAM_INCOMPLETE',
          message: 'AI mentor stream ended before completing. Please try again.',
        });
      }
    } finally {
      reader.releaseLock();
    }
  },
};

export const projectsApi = {
  getAuditHistory(
    stepId: string,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<ProjectAuditHistoryResponse>(
      `/api/projects/${encodeURIComponent(stepId)}/audits`,
      options
    );
  },

  auditProjectRepo(
    stepId: string,
    payload: AuditProjectInput,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<ProjectAuditResult>(`/api/projects/${encodeURIComponent(stepId)}/audit`, {
      method: 'POST',
      body: payload,
      ...options,
    });
  },

  toggleProjectShowcase(
    stepId: string,
    showcased: boolean,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<ShowcaseToggleResponse>(
      `/api/projects/${encodeURIComponent(stepId)}/showcase`,
      {
        method: 'PATCH',
        body: { showcased },
        ...options,
      }
    );
  },

  getHallOfCraftsmanship(
    stepId: string,
    options?: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<HallOfCraftsmanshipResponse>(
      `/api/projects/${encodeURIComponent(stepId)}/hall-of-craftsmanship`,
      options
    );
  },
};

export const profileApi = {
  getSummary(options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }) {
    return apiRequest<ProfileSummaryResponse>('/api/profile/summary', options);
  },
};

export const feedbackApi = {
  getFeedback(
    params?: FeedbackQueryParams,
    options?: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    const search = new URLSearchParams();
    if (params?.rating && params.rating >= 1 && params.rating <= 5) {
      search.set('rating', String(params.rating));
    }
    if (params?.category && params.category !== 'All') {
      search.set('category', params.category);
    }
    if (params?.sort) {
      search.set('sort', params.sort);
    }
    if (params?.limit !== undefined) {
      search.set('limit', String(params.limit));
    }
    if (params?.offset !== undefined) {
      search.set('offset', String(params.offset));
    }
    const qs = search.toString();
    return apiRequest<FeedbackResponse>(qs ? `/api/feedback?${qs}` : '/api/feedback', options);
  },

  submitFeedback(
    payload: SubmitFeedbackInput,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<{ review: FeedbackReview }>('/api/feedback', {
      method: 'POST',
      body: payload,
      ...options,
    });
  },

  updateFeedback(
    feedbackId: string,
    payload: UpdateFeedbackInput,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<{ review: FeedbackReview }>(
      `/api/feedback/${encodeURIComponent(feedbackId)}`,
      {
        method: 'PATCH',
        body: payload,
        ...options,
      }
    );
  },

  deleteOwnFeedback(
    feedbackId: string,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<{ deleted: boolean; feedbackId: string }>(
      `/api/feedback/${encodeURIComponent(feedbackId)}`,
      {
        method: 'DELETE',
        ...options,
      }
    );
  },

  toggleLike(
    feedbackId: string,
    liked: boolean,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<{
      reviewId: string;
      likeCount: number;
      adminLiked: boolean;
      likedByMe: boolean;
    }>(`/api/feedback/${encodeURIComponent(feedbackId)}/like`, {
      method: 'PATCH',
      body: { liked },
      ...options,
    });
  },

  addReply(
    feedbackId: string,
    content: string,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<{ feedbackId: string; reply: FeedbackReply }>(
      `/api/feedback/${encodeURIComponent(feedbackId)}/replies`,
      {
        method: 'POST',
        body: { content },
        ...options,
      }
    );
  },
};

export const adminApi = {
  getCurriculum(options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }) {
    return apiRequest<AdminCurriculumResponse>('/api/admin/curriculum', options);
  },

  createStep(
    payload: { isProject: boolean; phase?: number; insertAt?: number; title?: string },
    options: { getToken?: TokenGetter; token?: string | null }
  ) {
    return apiRequest<{
      step: { id: string; title: string; phase: number; isProject: boolean; orderIndex: number };
    }>('/api/admin/steps', {
      method: 'POST',
      body: payload,
      ...options,
    });
  },

  updateStep(
    stepId: string,
    payload: { title?: string; phase?: number; platformNotes?: string },
    options: { getToken?: TokenGetter; token?: string | null }
  ) {
    return apiRequest<{ step: Record<string, unknown> }>(
      `/api/admin/steps/${encodeURIComponent(stepId)}`,
      {
        method: 'PATCH',
        body: payload,
        ...options,
      }
    );
  },

  deleteStep(stepId: string, options: { getToken?: TokenGetter; token?: string | null }) {
    return apiRequest<{ deleted: boolean; stepId: string }>(
      `/api/admin/steps/${encodeURIComponent(stepId)}`,
      {
        method: 'DELETE',
        ...options,
      }
    );
  },

  renumberSteps(options: { getToken?: TokenGetter; token?: string | null }) {
    return apiRequest<{ ok: boolean; renumberedSteps: number; renumberedChapters: number }>(
      '/api/admin/steps/renumber',
      {
        method: 'POST',
        ...options,
      }
    );
  },

  createChapter(
    stepId: string,
    payload: { insertAt?: number; title?: string },
    options: { getToken?: TokenGetter; token?: string | null }
  ) {
    return apiRequest<{ chapter: Omit<AdminCurriculumChapter, 'topics'> }>(
      `/api/admin/steps/${encodeURIComponent(stepId)}/chapters`,
      {
        method: 'POST',
        body: payload,
        ...options,
      }
    );
  },

  updateChapter(
    chapterId: string,
    payload: { title: string },
    options: { getToken?: TokenGetter; token?: string | null }
  ) {
    return apiRequest<{ chapter: Record<string, unknown> }>(
      `/api/admin/chapters/${encodeURIComponent(chapterId)}`,
      {
        method: 'PATCH',
        body: payload,
        ...options,
      }
    );
  },

  deleteChapter(chapterId: string, options: { getToken?: TokenGetter; token?: string | null }) {
    return apiRequest<{ deleted: boolean; chapterId: string }>(
      `/api/admin/chapters/${encodeURIComponent(chapterId)}`,
      {
        method: 'DELETE',
        ...options,
      }
    );
  },

  createTopic(
    chapterId: string,
    payload: { title?: string; difficulty?: Difficulty; platformNotes?: string },
    options: { getToken?: TokenGetter; token?: string | null }
  ) {
    return apiRequest<{ topic: AdminCurriculumTopic }>(
      `/api/admin/chapters/${encodeURIComponent(chapterId)}/topics`,
      {
        method: 'POST',
        body: payload,
        ...options,
      }
    );
  },

  updateTopic(
    topicId: string,
    payload: {
      title?: string;
      difficulty?: Difficulty;
      platformNotes?: string;
      contentFormat?: NoteContentFormat;
      aiSummary?: string;
      sourceStatus?: NoteSourceStatus;
    },
    options: { getToken?: TokenGetter; token?: string | null }
  ) {
    return apiRequest<{ topic: AdminCurriculumTopic }>(
      `/api/admin/topics/${encodeURIComponent(topicId)}`,
      {
        method: 'PATCH',
        body: payload,
        ...options,
      }
    );
  },

  deleteTopic(topicId: string, options: { getToken?: TokenGetter; token?: string | null }) {
    return apiRequest<{ deleted: boolean; topicId: string }>(
      `/api/admin/topics/${encodeURIComponent(topicId)}`,
      {
        method: 'DELETE',
        ...options,
      }
    );
  },

  updateVariant(
    variantId: string,
    payload: { title?: string; difficulty?: Difficulty },
    options: { getToken?: TokenGetter; token?: string | null }
  ) {
    return apiRequest<{ variant: Record<string, unknown> }>(
      `/api/admin/variants/${encodeURIComponent(variantId)}`,
      {
        method: 'PATCH',
        body: payload,
        ...options,
      }
    );
  },

  createSpec(
    variantId: string,
    payload: { label?: string },
    options: { getToken?: TokenGetter; token?: string | null }
  ) {
    return apiRequest<{ spec: AdminProjectSpec }>(
      `/api/admin/variants/${encodeURIComponent(variantId)}/specs`,
      {
        method: 'POST',
        body: payload,
        ...options,
      }
    );
  },

  updateSpec(
    specId: string,
    payload: { label: string },
    options: { getToken?: TokenGetter; token?: string | null }
  ) {
    return apiRequest<{ spec: AdminProjectSpec }>(
      `/api/admin/specs/${encodeURIComponent(specId)}`,
      {
        method: 'PATCH',
        body: payload,
        ...options,
      }
    );
  },

  deleteSpec(specId: string, options: { getToken?: TokenGetter; token?: string | null }) {
    return apiRequest<{ deleted: boolean; specId: string }>(
      `/api/admin/specs/${encodeURIComponent(specId)}`,
      {
        method: 'DELETE',
        ...options,
      }
    );
  },

  reorderCurriculum(
    payload: ReorderCurriculumPayload,
    options: { getToken?: TokenGetter; token?: string | null }
  ) {
    return apiRequest<{ reordered: boolean }>('/api/admin/reorder', {
      method: 'PATCH',
      body: payload,
      ...options,
    });
  },

  updateSiteSettings(
    payload:
      | { key: SiteSettingKey; value: unknown }
      | { settings: Partial<Record<SiteSettingKey, unknown>> },
    options: { getToken?: TokenGetter; token?: string | null }
  ) {
    return apiRequest<{ ok: boolean; updatedKeys: string[] }>('/api/admin/site-settings', {
      method: 'PUT',
      body: payload,
      ...options,
    });
  },

  getMediaUploadSignature(
    payload: { contributorId: string },
    options: { getToken?: TokenGetter; token?: string | null }
  ) {
    return apiRequest<MediaUploadSignatureResponse>('/api/admin/media/signature', {
      method: 'POST',
      body: payload,
      ...options,
    });
  },

  deleteMediaAsset(
    payload: { publicId: string },
    options: { getToken?: TokenGetter; token?: string | null }
  ) {
    return apiRequest<{ ok: boolean; deleted: boolean; result?: string; skipped?: boolean }>(
      '/api/admin/media',
      {
        method: 'DELETE',
        body: payload,
        ...options,
      }
    );
  },

  getFeedback(options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }) {
    return apiRequest<FeedbackResponse>('/api/admin/feedback', options);
  },

  setFeedbackLike(
    feedbackId: string,
    liked: boolean,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<{ review: FeedbackReview }>(
      `/api/admin/feedback/${encodeURIComponent(feedbackId)}/like`,
      {
        method: 'PATCH',
        body: { liked },
        ...options,
      }
    );
  },

  replyToFeedback(
    feedbackId: string,
    reply: string,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<{ review: FeedbackReview }>(
      `/api/admin/feedback/${encodeURIComponent(feedbackId)}/reply`,
      {
        method: 'PUT',
        body: { reply },
        ...options,
      }
    );
  },

  deleteFeedbackReply(
    feedbackId: string,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<{ review: FeedbackReview }>(
      `/api/admin/feedback/${encodeURIComponent(feedbackId)}/reply`,
      {
        method: 'DELETE',
        ...options,
      }
    );
  },

  deleteFeedback(
    feedbackId: string,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<{ deleted: boolean; feedbackId: string }>(
      `/api/admin/feedback/${encodeURIComponent(feedbackId)}`,
      {
        method: 'DELETE',
        ...options,
      }
    );
  },

  deleteFeedbackReplyById(
    feedbackId: string,
    replyId: string,
    options: { getToken?: TokenGetter; token?: string | null; signal?: AbortSignal }
  ) {
    return apiRequest<{ deleted: boolean; feedbackId: string; replyId: string }>(
      `/api/admin/feedback/${encodeURIComponent(feedbackId)}/replies/${encodeURIComponent(replyId)}`,
      {
        method: 'DELETE',
        ...options,
      }
    );
  },
};
