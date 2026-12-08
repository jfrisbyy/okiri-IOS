// ai_consent.ts — the third-party AI consent (App Store 5.1.2(i); kit §4.6, package AS-2).
//
// Pure (no Deno or npm imports): the unit tests import it; ai_consent_runtime.ts wires the database.
//
// Two parts:
//   1. `aiConsentGate`, the check the key proxies call right after the session check. A call that carries
//      the learner's own words (a guarded Kiri or scene call, a call with the `x-okiri-learner-content`
//      header, every speech-to-text upload) needs a live `third_party_ai` consent row of at least
//      APP_STORE_CONFIG.aiConsent.minVersion, or it is refused with 403 {"error": "consent_required"} and
//      the app shows the consent sheet. A call that sends no learner data (translating a caption, tagging
//      a clip) needs none. The hook in proxy.ts is one line per handler:
//          { const g = await aiConsentGate(deps, who.userId, req, <learner content?>); if (g) return g; }
//      With no `aiConsent` port wired (unit tests of other packages, other ProxyDeps users) it passes.
//   2. `handleConsent`, the `consent` function: the app records a grant or a withdrawal, or reads the
//      learner's consents.
//
// POST /functions/v1/consent   (signed-in learners only)
//   {"v": 1, "action": "grant" | "withdraw" | "status", "kind": "third_party_ai" | "audio_training",
//    "version": 1, "adult"?: true}
//   → 200 {"v": 1, "consents": [{"kind", "version", "grantedAt", "withdrawnAt"}], "currentVersion": 1}
// `audio_training` (keeping recordings to train Okiri's speech models) is opt-in, 18+ only: a grant needs
// "adult": true (the app's "I am 18 or older" box, kit §3.4).

import { APP_STORE_CONFIG } from "./config.ts";

export type ConsentKind = "third_party_ai" | "audio_training";
const KINDS: readonly ConsentKind[] = ["third_party_ai", "audio_training"];

export interface ConsentRow {
  kind: string;
  version: number;
  granted_at: string;
  withdrawn_at: string | null;
}

/** The port the proxies need: whether the user holds a live consent of at least `minVersion`. Throws on failure. */
export interface AiConsentPort {
  aiConsent?(userId: string, minVersion: number): Promise<boolean>;
  secret(name: string): string | undefined;
}

export interface ConsentDeps {
  userId(req: Request): Promise<string | null>;
  now(): Date;
  /** Per-user fixed-window counter (consume_proxy_allowance). Throws when the limiter fails. */
  consume(userId: string, service: string, windowStartIso: string, windowSeconds: number, cap: number): Promise<boolean>;
  listConsents(userId: string): Promise<ConsentRow[]>;
  grantConsent(userId: string, kind: ConsentKind, version: number): Promise<void>;
  withdrawConsent(userId: string, kind: ConsentKind): Promise<void>;
}

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info, x-okiri-learner-content",
  "access-control-allow-methods": "GET, POST, OPTIONS",
};

function respond(body: unknown, status = 200, extra: Record<string, string> = {}): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS, ...extra },
  });
}

/** Whether the server check is on (APP_STORE_CONFIG.aiConsent.enforce, or the AI_CONSENT_ENFORCE secret). */
export function consentEnforced(deps: Pick<AiConsentPort, "secret">): boolean {
  const c = APP_STORE_CONFIG.aiConsent;
  const flag = deps.secret(c.enforceSecret)?.trim().toLowerCase();
  if (flag === "off" || flag === "false" || flag === "0") return false;
  if (flag === "on" || flag === "true" || flag === "1") return true;
  return c.enforce;
}

/** Whether the request says it carries the learner's own words (the app's header). */
export function carriesLearnerContent(req: Request): boolean {
  const v = req.headers.get(APP_STORE_CONFIG.aiConsent.learnerContentHeader)?.trim();
  return v === "1" || v === "true";
}

/**
 * The proxies' consent check. `learnerContent` is true for a guarded call or a speech upload; the header
 * also counts. Returns the 403 to send, or null to go on. Fails closed (503) when the lookup fails, like
 * the rate limiter: a key call without the check is worse than a refusal.
 */
export async function aiConsentGate(deps: AiConsentPort, userId: string, req: Request, learnerContent: boolean): Promise<Response | null> {
  if (!deps.aiConsent) return null;                         // not wired: the check is not part of this deployment
  if (!learnerContent && !carriesLearnerContent(req)) return null;
  if (!consentEnforced(deps)) return null;
  let ok: boolean;
  try {
    ok = await deps.aiConsent(userId, APP_STORE_CONFIG.aiConsent.minVersion);
  } catch (e) {
    console.error(`consent check failed: ${e instanceof Error ? e.message : String(e)}`);
    return respond({ error: "consent check unavailable" }, 503);
  }
  if (ok) return null;
  return respond({ error: "consent_required", kind: "third_party_ai", version: APP_STORE_CONFIG.aiConsent.currentVersion }, 403);
}

/** Whether these rows hold a live consent of `kind` at `minVersion` or above. */
export function hasLiveConsent(rows: readonly ConsentRow[], kind: ConsentKind, minVersion: number): boolean {
  return rows.some((r) => r.kind === kind && r.version >= minVersion && !r.withdrawn_at);
}

export type ConsentRequest =
  | { action: "status" }
  | { action: "grant"; kind: ConsentKind; version: number }
  | { action: "withdraw"; kind: ConsentKind };

/** Validates a consent request body. */
export function parseConsentRequest(body: unknown): { ok: true; value: ConsentRequest } | { ok: false; error: string } {
  if (!body || typeof body !== "object" || Array.isArray(body)) return { ok: false, error: "body must be a JSON object" };
  const b = body as Record<string, unknown>;
  if (b.v !== undefined && b.v !== 1) return { ok: false, error: "unsupported version" };
  const action = b.action ?? "status";
  if (action === "status") return { ok: true, value: { action } };
  if (action !== "grant" && action !== "withdraw") return { ok: false, error: "bad action" };
  if (typeof b.kind !== "string" || !KINDS.includes(b.kind as ConsentKind)) return { ok: false, error: "bad kind" };
  const kind = b.kind as ConsentKind;
  if (action === "withdraw") return { ok: true, value: { action, kind } };
  const version = b.version;
  if (typeof version !== "number" || !Number.isInteger(version) || version < 1 || version > APP_STORE_CONFIG.aiConsent.currentVersion) {
    return { ok: false, error: "bad version" };
  }
  if (kind === "audio_training" && b.adult !== true) return { ok: false, error: "adults only" };
  return { ok: true, value: { action, kind, version } };
}

function wire(rows: readonly ConsentRow[]) {
  return rows.map((r) => ({ kind: r.kind, version: r.version, grantedAt: r.granted_at, withdrawnAt: r.withdrawn_at }));
}

/** POST /functions/v1/consent. */
export async function handleConsent(req: Request, deps: ConsentDeps): Promise<Response> {
  const c = APP_STORE_CONFIG.aiConsent;
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });
  if (req.method !== "POST") return respond({ error: "method not allowed" }, 405);
  const declared = Number(req.headers.get("content-length") ?? 0);
  if (declared > c.maxBodyBytes) return respond({ error: "body too large" }, 413);
  let text: string;
  try {
    text = await req.text();
  } catch {
    return respond({ error: "body must be JSON" }, 400);
  }
  if (new TextEncoder().encode(text).length > c.maxBodyBytes) return respond({ error: "body too large" }, 413);
  let body: unknown;
  try {
    body = text.trim() === "" ? {} : JSON.parse(text);
  } catch {
    return respond({ error: "body must be JSON" }, 400);
  }
  const parsed = parseConsentRequest(body);
  if (!parsed.ok) return respond({ error: parsed.error }, 400);

  const userId = await deps.userId(req);
  if (!userId) return respond({ error: "sign in required" }, 401);
  const now = deps.now();
  const windowStart = new Date(Math.floor(now.getTime() / 3_600_000) * 3_600_000).toISOString();
  try {
    if (!(await deps.consume(userId, "consent", windowStart, 3600, c.perUserHourly))) {
      return respond({ error: "rate limited" }, 429, { "retry-after": "3600" });
    }
  } catch (e) {
    console.error(`consent: limiter failed: ${e instanceof Error ? e.message : String(e)}`);
    return respond({ error: "consent unavailable" }, 503);
  }
  try {
    const request = parsed.value;
    if (request.action === "grant") await deps.grantConsent(userId, request.kind, request.version);
    if (request.action === "withdraw") await deps.withdrawConsent(userId, request.kind);
    const rows = await deps.listConsents(userId);
    return respond({ v: 1, consents: wire(rows), currentVersion: c.currentVersion });
  } catch (e) {
    console.error(`consent: write failed: ${e instanceof Error ? e.message : String(e)}`);
    return respond({ error: "consent unavailable" }, 503);
  }
}
