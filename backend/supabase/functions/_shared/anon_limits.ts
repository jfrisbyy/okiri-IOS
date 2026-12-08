// anon_limits.ts — rate limits for callers who need no account (pure: no Deno or npm imports).
//
// Learners start signed out (docs/smart-search.md). A function that spends money or
// quota for a signed-out caller limits it three ways:
//   1. per install: the app's install id (the same UUID telemetry uses), sent as the
//      `x-okiri-install` header — `i:<uuid>`;
//   2. per IP: the caller's address, salted and hashed before it is stored — `ip:<hex>`
//      (never the address itself);
//   3. a global daily counter (the caller's own `consume_daily_counter` kind).
// A missing or malformed install id is refused before any spend. Every window must have
// room; the limiter failing refuses the call (fail closed: an unmetered key is worse than
// a refusal). Subjects hold no user id and no query text.

export interface Window {
  windowSeconds: number;
  max: number;
}

/** Counts one call in a window; false when the cap is reached. Throws when the limiter itself fails. */
export interface AnonLimiter {
  consume(subject: string, service: string, windowStartIso: string, windowSeconds: number, cap: number): Promise<boolean>;
}

export type LimitOutcome = { ok: true } | { ok: false; reason: "limited" | "unavailable"; retryAfterSeconds: number };

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

/** The request header that carries the install id. */
export const INSTALL_HEADER = "x-okiri-install";

/** The install id from the header (or a body field as a fallback), lower case; null when absent or malformed. */
export function installIdFrom(req: Request, bodyValue?: unknown): string | null {
  const raw = req.headers.get(INSTALL_HEADER) ?? (typeof bodyValue === "string" ? bodyValue : "");
  const id = raw.trim();
  return UUID.test(id) ? id.toLowerCase() : null;
}

/** The caller's address as the platform reports it (first hop of x-forwarded-for), or null. */
export function clientIp(req: Request): string | null {
  const forwarded = req.headers.get("x-forwarded-for");
  const first = forwarded?.split(",")[0]?.trim();
  const ip = first || req.headers.get("x-real-ip")?.trim() || req.headers.get("cf-connecting-ip")?.trim() || "";
  return ip.length > 0 && ip.length <= 64 ? ip.toLowerCase() : null;
}

/** `i:<uuid>`. */
export function installSubject(installId: string): string {
  return `i:${installId.toLowerCase()}`;
}

/** `ip:<40 hex>`: sha-256 of the salt and the address, truncated. The address itself is never stored. */
export async function ipSubject(ip: string, salt: string): Promise<string> {
  const bytes = new TextEncoder().encode(`${salt}|${ip}`);
  const digest = new Uint8Array(await crypto.subtle.digest("SHA-256", bytes));
  return `ip:${Array.from(digest, (b) => b.toString(16).padStart(2, "0")).join("").slice(0, 40)}`;
}

/** ISO start of the fixed window of `seconds` that contains `now`. */
export function windowStartIso(now: Date, seconds: number): string {
  const ms = seconds * 1000;
  return new Date(Math.floor(now.getTime() / ms) * ms).toISOString();
}

/** Seconds until the window of `seconds` that contains `now` ends (at least 1). */
export function secondsLeft(now: Date, seconds: number): number {
  const into = Math.floor((now.getTime() / 1000) % seconds);
  return Math.max(1, seconds - into);
}

/** The per-minute and per-day windows of one subject kind; a cap of 0 or less leaves its window out. */
export function windows(perMinute: number, perDay: number): Window[] {
  const out: Window[] = [];
  if (perMinute > 0) out.push({ windowSeconds: 60, max: perMinute });
  if (perDay > 0) out.push({ windowSeconds: 86_400, max: perDay });
  return out;
}

/**
 * Counts one call for `subject` in every window, shortest first. The first full window
 * refuses (`limited`, with how long until it opens); a limiter failure refuses as
 * `unavailable`. An empty window list allows nothing: a cap of 0 means "off".
 */
export async function consumeWindows(
  limiter: AnonLimiter,
  subject: string,
  service: string,
  list: readonly Window[],
  now: Date,
): Promise<LimitOutcome> {
  if (list.length === 0) return { ok: false, reason: "limited", retryAfterSeconds: secondsLeft(now, 86_400) };
  for (const w of [...list].sort((a, b) => a.windowSeconds - b.windowSeconds)) {
    let ok: boolean;
    try {
      ok = await limiter.consume(subject, service, windowStartIso(now, w.windowSeconds), w.windowSeconds, w.max);
    } catch (e) {
      console.error(`${service}: anon limiter failed: ${e instanceof Error ? e.message : String(e)}`);
      return { ok: false, reason: "unavailable", retryAfterSeconds: 60 };
    }
    if (!ok) return { ok: false, reason: "limited", retryAfterSeconds: secondsLeft(now, w.windowSeconds) };
  }
  return { ok: true };
}
