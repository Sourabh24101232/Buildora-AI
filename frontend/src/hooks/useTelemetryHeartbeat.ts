'use client';

import { useCallback, useEffect, useRef, useState } from 'react';
import { useAuth } from '@clerk/nextjs';
import { telemetryApi } from '@/lib/apiClient';
import type { TelemetrySnapshot } from '@/types/buildora';

const VISITOR_STORAGE_KEY = 'buildora-visitor-id';
const HEARTBEAT_INTERVAL_MS = 60_000;

function getOrCreateVisitorId(): string {
  if (typeof window === 'undefined') return 'ssr-visitor';

  try {
    const existing = window.localStorage.getItem(VISITOR_STORAGE_KEY);
    if (existing && existing.trim().length > 0) {
      return existing.trim();
    }
  } catch {
    // Ignore storage read failures in private browsing modes
  }

  const generated =
    typeof crypto !== 'undefined' && typeof crypto.randomUUID === 'function'
      ? `v-${crypto.randomUUID()}`
      : `v-${Date.now()}-${Math.random().toString(36).slice(2, 10)}`;

  try {
    window.localStorage.setItem(VISITOR_STORAGE_KEY, generated);
  } catch {
    // Ignore storage write failures in private browsing modes
  }

  return generated;
}

interface UseTelemetryHeartbeatOptions {
  initialTelemetry?: TelemetrySnapshot | null;
  intervalMs?: number;
  enabled?: boolean;
}

/**
 * Registers an active session heartbeat and daily visit against POST /api/telemetry/heartbeat
 * while keeping live footer counters synchronized.
 */
export function useTelemetryHeartbeat(options: UseTelemetryHeartbeatOptions = {}) {
  const {
    initialTelemetry = null,
    intervalMs = HEARTBEAT_INTERVAL_MS,
    enabled = true,
  } = options;

  const { getToken, isLoaded, userId } = useAuth();
  const [telemetry, setTelemetry] = useState<TelemetrySnapshot | null>(initialTelemetry);
  const [isLoading, setIsLoading] = useState<boolean>(!initialTelemetry);
  const visitorIdRef = useRef<string | null>(null);

  const sendBeat = useCallback(
    async (signal?: AbortSignal) => {
      if (!enabled) return null;

      if (!visitorIdRef.current) {
        visitorIdRef.current = getOrCreateVisitorId();
      }

      try {
        const snapshot = await telemetryApi.sendHeartbeat(
          { visitorId: visitorIdRef.current },
          { getToken, signal }
        );
        setTelemetry({
          totalBuilders: snapshot.totalBuilders,
          activeNow: snapshot.activeNow,
          visitorsToday: snapshot.visitorsToday,
        });
        return snapshot;
      } catch {
        // Fallback silently on transient offline/abort states without blocking UI rendering
        return null;
      } finally {
        setIsLoading(false);
      }
    },
    [enabled, getToken]
  );

  useEffect(() => {
    if (!enabled || !isLoaded) return;

    const controller = new AbortController();
    void sendBeat(controller.signal);

    const intervalId = window.setInterval(() => {
      if (document.visibilityState === 'visible') {
        void sendBeat();
      }
    }, intervalMs);

    const onVisibilityChange = () => {
      if (document.visibilityState === 'visible') {
        void sendBeat();
      }
    };
    document.addEventListener('visibilitychange', onVisibilityChange);

    return () => {
      controller.abort();
      window.clearInterval(intervalId);
      document.removeEventListener('visibilitychange', onVisibilityChange);
    };
  }, [enabled, intervalMs, isLoaded, userId, sendBeat]);

  return {
    telemetry,
    isLoading,
    refreshTelemetry: () => sendBeat(),
  };
}
