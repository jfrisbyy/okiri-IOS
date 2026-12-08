// speak_recap.ts — "record, then recap" for the languages ElevenLabs Agents does not accept (Lingala, Haitian
// Creole, Igbo) and any other language the speech worker serves in batch. Pure: no Deno or npm imports.
//
// No warm GPU yet (owner decision, 8 December 2026: hosting is deferred until these languages have learners), so a
// speaking session in these languages is recorded on the phone and transcribed afterwards by the merged speech worker's
// batch captioning (speech-worker/, docs/speech-worker.md). Two calls, so no Edge Function ever waits on the model:
//
//   POST multipart {language, consent, file}  → the worker's /v1/captions/jobs/upload → {v, status, ticket, pollAfterSeconds}
//   POST json {ticket}                         → the worker's /v1/captions/jobs/{id}  → {v, status, words, sentences, …}
//
// The ticket is bound to the signed-in learner and expires (HMAC over user|job|language|expiry, keyed by the worker
// token, which never leaves the server). The words come back in the session contract's shape: tagged target (the
// worker ran the target model; the phone's code-switch segmenter re-tags native spans), final, with the HEARD text of
// any word an LLM corrected (the learner is judged on what was heard, docs/speech-worker.md §3.2). A recording is kept
// by the worker only with the learner's training consent (opt-in; the worker's store enforces licence and scope).
// The function never logs a body, a transcript or a ticket.

import { CONFIG } from "./config.ts";
import { jsonResponse, type ProxyDeps, rateLimit } from "./proxy.ts";
import type { SpokenWordWire, WordRange } from "./speak_contract.ts";
import { baseLanguage } from "./speak_route.ts";

export type RecapConfig = typeof CONFIG.speak.recap;

const CORS_PREFLIGHT = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info",
  "access-control-allow-methods": "POST, OPTIONS",
};

function fail(status: number, error: string, extra: Record<string, string> = {}): Response {
  return jsonResponse({ error }, status, extra);
}

/** Languages this path serves: the worker's batch and live languages. */
export function recapLanguages(cfg = CONFIG): string[] {
  return [...cfg.speak.routing.workerBatchLanguages, ...cfg.speak.routing.workerLiveLanguages];
}

// ---------------------------------------------------------------------------
// The worker's caption result → the session contract's words.

interface WorkerWord {
  text?: unknown;
  start?: unknown;
  end?: unknown;
  confidence?: unknown;
  source?: unknown;
  heard?: unknown;
}

function round(x: number, places: number): number {
  const f = 10 ** places;
  return Math.round(x * f) / f;
}

/** Words and sentences (one per caption segment) from a worker caption result; null when it is not one. */
export function wordsFromCaption(result: unknown): { words: SpokenWordWire[]; sentences: WordRange[]; durationSeconds: number | null; model: string | null } | null {
  if (typeof result !== "object" || result === null) return null;
  const r = result as { segments?: unknown; duration_s?: unknown; model?: unknown };
  if (!Array.isArray(r.segments)) return null;
  const words: SpokenWordWire[] = [];
  const sentences: WordRange[] = [];
  for (const seg of r.segments as { words?: unknown }[]) {
    if (!seg || !Array.isArray(seg.words)) continue;
    const first = words.length;
    for (const w of seg.words as WorkerWord[]) {
      const corrected = w.source === "corrected";
      const text = (corrected ? w.heard : w.text);
      if (typeof text !== "string" || text.trim() === "") continue; // a word the corrector inserted was never heard
      const start = typeof w.start === "number" ? w.start : 0;
      const end = typeof w.end === "number" ? Math.max(start, w.end) : start;
      const conf = !corrected && typeof w.confidence === "number" ? round(Math.min(1, Math.max(0, w.confidence)), 4) : null;
      words.push({ i: words.length, w: text.trim(), l: "t", c: conf, s: round(start, 3), e: round(end, 3), st: "final" });
    }
    if (words.length > first) sentences.push([first, words.length - 1]);
  }
  return {
    words,
    sentences,
    durationSeconds: typeof r.duration_s === "number" ? r.duration_s : null,
    model: typeof r.model === "string" ? r.model : null,
  };
}

// ---------------------------------------------------------------------------
// Tickets.

function b64url(bytes: Uint8Array): string {
  let s = "";
  for (const b of bytes) s += String.fromCharCode(b);
  return btoa(s).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "");
}

function fromB64url(text: string): string | null {
  try {
    return atob(text.replace(/-/g, "+").replace(/_/g, "/") + "===".slice((text.length + 3) % 4));
  } catch {
    return null;
  }
}

async function hmac(key: string, message: string): Promise<string> {
  const k = await crypto.subtle.importKey("raw", new TextEncoder().encode(key), { name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
  return b64url(new Uint8Array(await crypto.subtle.sign("HMAC", k, new TextEncoder().encode(message))));
}

function sameText(a: string, b: string): boolean {
  if (a.length !== b.length) return false;
  let diff = 0;
  for (let i = 0; i < a.length; i++) diff |= a.charCodeAt(i) ^ b.charCodeAt(i);
  return diff === 0;
}

/** A poll ticket for one job, bound to one learner, valid until `expiresAt` (epoch seconds). */
export async function makeTicket(key: string, userId: string, jobId: string, language: string, expiresAt: number): Promise<string> {
  const payload = `${jobId}.${language}.${expiresAt}`;
  return `${b64url(new TextEncoder().encode(payload))}.${await hmac(key, `${userId}|${payload}`)}`;
}

/** The job a ticket names, or null when it is forged, someone else's or expired. */
export async function readTicket(key: string, userId: string, ticket: string, nowSeconds: number): Promise<{ jobId: string; language: string } | null> {
  const [encoded, sig, extra] = ticket.split(".");
  if (!encoded || !sig || extra !== undefined) return null;
  const payload = fromB64url(encoded);
  if (!payload) return null;
  const parts = payload.split(".");
  if (parts.length !== 3) return null;
  const [jobId, language, exp] = parts;
  if (!/^[A-Za-z0-9-]{8,64}$/.test(jobId) || !/^[a-z]{2,3}$/.test(language) || !/^\d{9,12}$/.test(exp)) return null;
  if (Number(exp) < nowSeconds) return null;
  return sameText(sig, await hmac(key, `${userId}|${payload}`)) ? { jobId, language } : null;
}

// ---------------------------------------------------------------------------
// The handler.

async function upstream(deps: ProxyDeps, url: string, init: RequestInit, timeoutMs: number): Promise<Response | null> {
  try {
    return await deps.fetch(url, { ...init, signal: AbortSignal.timeout(timeoutMs) });
  } catch {
    return null;
  }
}

export async function handleSpeakRecap(req: Request, deps: ProxyDeps, cfg = CONFIG): Promise<Response> {
  const c = cfg.speak.recap;
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS_PREFLIGHT });
  if (req.method !== "POST") return fail(405, "method not allowed");
  const userId = await deps.userId(req);
  if (!userId) return fail(401, "sign in required");
  const baseUrl = deps.secret(c.workerUrlEnv)?.trim().replace(/\/+$/, "");
  const token = deps.secret(c.workerTokenEnv)?.trim();
  if (!baseUrl || !token) {
    console.error("speak-recap: the speech worker is not configured");
    return fail(503, "service not configured");
  }
  const type = req.headers.get("content-type") ?? "";
  return type.startsWith("multipart/form-data")
    ? await submit(req, deps, cfg, userId, baseUrl, token)
    : await poll(req, deps, cfg, userId, baseUrl, token);
}

async function submit(req: Request, deps: ProxyDeps, cfg: typeof CONFIG, userId: string, baseUrl: string, token: string): Promise<Response> {
  const c = cfg.speak.recap;
  const declared = Number(req.headers.get("content-length") ?? "0");
  if (declared > c.maxAudioBytes + 8_192) return fail(413, "audio too large");
  let form: FormData;
  try {
    form = await req.formData();
  } catch {
    return fail(400, "body must be multipart form data");
  }
  const rawLanguage = form.get("language");
  const language = typeof rawLanguage === "string" ? baseLanguage(rawLanguage) : "";
  if (!recapLanguages(cfg).includes(language)) return fail(400, "language not served by record-then-recap");
  const consent = form.get("consent");
  if (consent !== null && consent !== "training" && consent !== "none") return fail(400, "consent must be training or none");
  const file = form.get("file");
  if (!(file instanceof Blob) || file.size === 0) return fail(400, "file missing");
  if (file.size > c.maxAudioBytes) return fail(413, "audio too large");
  const limited = await rateLimit(deps, userId, "speak_recap", c.limits);
  if (limited) return limited;

  const keep = consent === "training";
  const out = new FormData();
  out.set("lang", language);
  out.set("store", keep ? "true" : "false");
  out.set("source_kind", "learner_speech");
  out.set("consent_scope", keep ? "training" : "none");
  if (keep) out.set("licence", c.learnerClipLicence);
  out.set("file", file, "session.m4a");
  const res = await upstream(deps, `${baseUrl}/v1/captions/jobs/upload`, {
    method: "POST",
    headers: { authorization: `Bearer ${token}` },
    body: out,
  }, c.timeoutMs);
  if (!res) return fail(504, "speech worker unavailable");
  if (!res.ok) return fail(res.status === 400 ? 400 : 502, "speech worker refused the recording");
  let jobId: unknown;
  try {
    jobId = (await res.json())?.job_id;
  } catch {
    return fail(502, "bad speech worker reply");
  }
  if (typeof jobId !== "string" || !/^[A-Za-z0-9-]{8,64}$/.test(jobId)) return fail(502, "bad speech worker reply");
  const expiresAt = Math.floor(deps.now().getTime() / 1000) + c.ticketTtlSeconds;
  return jsonResponse({
    v: cfg.speak.contractVersion,
    status: "queued",
    ticket: await makeTicket(token, userId, jobId, language, expiresAt),
    pollAfterSeconds: c.pollAfterSeconds,
  }, 202);
}

async function poll(req: Request, deps: ProxyDeps, cfg: typeof CONFIG, userId: string, baseUrl: string, token: string): Promise<Response> {
  const c = cfg.speak.recap;
  let body: unknown;
  try {
    body = await req.json();
  } catch {
    return fail(400, "body must be JSON");
  }
  const ticket = typeof body === "object" && body !== null ? (body as { ticket?: unknown }).ticket : undefined;
  if (typeof ticket !== "string" || ticket.length > 512) return fail(400, "ticket missing");
  const job = await readTicket(token, userId, ticket, Math.floor(deps.now().getTime() / 1000));
  if (!job) return fail(403, "ticket not valid");
  const res = await upstream(deps, `${baseUrl}/v1/captions/jobs/${encodeURIComponent(job.jobId)}`, {
    method: "GET",
    headers: { authorization: `Bearer ${token}` },
  }, c.timeoutMs);
  if (!res) return fail(504, "speech worker unavailable");
  if (res.status === 404) return fail(404, "no such recording");
  if (!res.ok) return fail(502, "speech worker error");
  let data: { status?: unknown; result?: unknown };
  try {
    data = await res.json();
  } catch {
    return fail(502, "bad speech worker reply");
  }
  const v = cfg.speak.contractVersion;
  const pending = { v, durationSeconds: null, model: null, words: null, sentences: null };
  if (data?.status === "queued" || data?.status === "running") {
    return jsonResponse({ ...pending, status: data.status });
  }
  if (data?.status !== "done") return jsonResponse({ ...pending, status: "failed" });
  const mapped = wordsFromCaption(data.result);
  if (!mapped) return jsonResponse({ ...pending, status: "failed" });
  return jsonResponse({ v, status: "done", ...mapped });
}
