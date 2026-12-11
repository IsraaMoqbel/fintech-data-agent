/**
 * In-memory sliding-window rate limiter. Good enough for a single instance
 * demo; a multi-instance deployment would use Redis or the platform's limiter.
 */
export function createRateLimiter(options: { limit: number; windowMs: number; now?: () => number }) {
  const hits = new Map<string, number[]>();
  const now = options.now ?? Date.now;

  return {
    /** Returns true if the request is allowed (and records it). */
    check(key: string): { allowed: boolean; retryAfterMs: number } {
      const t = now();
      const windowStart = t - options.windowMs;
      const recent = (hits.get(key) ?? []).filter((ts) => ts > windowStart);
      if (recent.length >= options.limit) {
        hits.set(key, recent);
        return { allowed: false, retryAfterMs: (recent[0] as number) + options.windowMs - t };
      }
      recent.push(t);
      hits.set(key, recent);
      // Opportunistic cleanup so the map can't grow without bound.
      if (hits.size > 10_000) {
        for (const [k, v] of hits) if (v.every((ts) => ts <= windowStart)) hits.delete(k);
      }
      return { allowed: true, retryAfterMs: 0 };
    },
  };
}
