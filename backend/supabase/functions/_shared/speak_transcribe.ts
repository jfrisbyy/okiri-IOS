// speak_transcribe.ts — chunked transcription DURING the session, for the languages whose transcript Okiri's own speech
// worker writes (the `chunked` tier: Lingala, Haitian Creole and Igbo until live hosting exists). Pure: no Deno or npm
// imports; the store is an interface (speak_transcribe_store.ts is the Supabase one, memoryTranscribeStore the tests').
//
// The phone uploads ~10–20 s chunks while the learner speaks; each one goes to the worker's captioning as it arrives,
// so the words (and, on the phone, the LLM's native spans and the analysis) are ready almost as soon as the learner
// stops. The contract (tests/fixtures/speak/transcribe_v1.json, Models/SpeakSession.swift):
//
//   POST multipart {v, sessionId, seq, language, consent, start, end, file}   → 202 {v, sessionId, seq, status: "accepted", duplicate: false, pollAfterSeconds}
//        the same (sessionId, seq) with the same bytes again                  → 200 {…, duplicate: true}   (idempotent: no second worker job)
//        the same (sessionId, seq) with other bytes                           → 409
//   POST json {v, op: "poll", sessionId, seqs}                                → 200 status
//   POST json {v, op: "done", sessionId, lastSeq, seqs?}                      → 200 status, with `missing`: the seqs ≤ lastSeq never received
//   status = {v, sessionId, done, lastSeq, missing, pollAfterSeconds, chunks: [{seq, start, end, status, durationSeconds, model, words, sentences}]}
//
// Words come back CHUNK-relative (the phone's SpeakChunkMerger shifts them by `start` and re-indexes), tagged target
// (the worker ran the target model; the LLM span detector finds the native parts), final, with the HEARD text of any
// word an LLM corrected (the learner is judged on what was heard, docs/speech-worker.md §3.2).
//
// The limits are a safety cap only, counted per SESSION (the first chunk of a new session id), never per chunk or poll.
// The store keeps job ids, byte digests and times, never audio or a transcript; a recording is kept by the worker only
// with the learner's training consent. The function never logs a body, a transcript or a job id.
//
// A live third_party_ai grant is needed to send audio or read transcripts. The separate training opt-in is disabled
// at launch. Once offered, a chunk is kept only when a signed-in learner requests it and their verified JWT
// identifies an account with a live `user_consents` row of CONFIG.speak.transcribe.trainingConsentKind at or above
// its min version (granting it needs the 18+ box, ai_consent.ts). Otherwise the chunk is silently sent as `none`: the
// request still succeeds. It is re-checked for every new chunk, so a withdrawal stops the keeping at once; a failed
// lookup or an unwired port counts as no consent. The session row keeps the consent the app ASKED for (so a session
// still keeps its consent, 409 otherwise); it is never read as permission.

import { aiConsentGate, type AiConsentPort } from "./ai_consent.ts";
import { APP_STORE_CONFIG, CONFIG } from "./config.ts";
import { jsonResponse, type ProxyDeps, rateLimit } from "./proxy.ts";
import type { ChunkStatus, SpokenWordWire, WordRange } from "./speak_contract.ts";
import { baseLanguage, languagesInTier, routingTable } from "./speak_route.ts";

export type TranscribeConfig = typeof CONFIG.speak.transcribe;
export type Consent = "training" | "none";

/** One open session, as the store keeps it (no audio, no words). */
export interface TranscribeSession {
  sessionId: string;
  language: string;
  consent: Consent;
  /** Epoch seconds. */
  openedAt: number;
  /** Set by "done": the last chunk's seq. */
  lastSeq: number | null;
}

/** One received chunk: its place in the session, a digest of its bytes and the worker's job. */
export interface TranscribeChunk {
  seq: number;
  start: number;
  end: number;
  digest: string;
  jobId: string;
}

/** Rows are per (learner, session id): one learner never sees another's. Writes are first-writer-wins. */
export interface TranscribeStore {
  session(userId: string, sessionId: string): Promise<TranscribeSession | null>;
  /** Inserts the session; when it already exists, returns the stored row unchanged. */
  openSession(userId: string, session: TranscribeSession): Promise<TranscribeSession>;
  closeSession(userId: string, sessionId: string, lastSeq: number): Promise<void>;
  chunks(userId: string, sessionId: string): Promise<TranscribeChunk[]>;
  /** Inserts the chunk; when (session, seq) already exists, returns the stored row unchanged. */
  putChunk(userId: string, sessionId: string, chunk: TranscribeChunk): Promise<TranscribeChunk>;
}

export interface TranscribeDeps extends ProxyDeps, AiConsentPort {
  store: TranscribeStore;
  /** Whether the user holds a live (not withdrawn) consent row of `kind` at `minVersion` or above. Throws on failure.
   *  Not wired → no learner's chunk is ever kept. */
  liveConsent?(userId: string, kind: string, minVersion: number): Promise<boolean>;
}

/**
 * The consent a chunk is actually sent with: `training` only for a signed-in learner (the id from the verified JWT,
 * never the body) holding a live training consent row; else `none`. Never throws.
 */
export async function effectiveConsent(deps: Pick<TranscribeDeps, "liveConsent">, userId: string | null, requested: Consent,
  cfg = CONFIG, trainingOffered: boolean = APP_STORE_CONFIG.aiConsent.trainingOffered): Promise<Consent> {
  if (!trainingOffered || requested !== "training") return "none";
  const c = cfg.speak.transcribe;
  let ok = false;
  if (userId && deps.liveConsent) {
    try {
      ok = await deps.liveConsent(userId, c.trainingConsentKind, c.trainingConsentMinVersion);
    } catch (e) {
      console.error(`speak-transcribe: training consent lookup failed, chunk not kept: ${e instanceof Error ? e.message : String(e)}`);
      return "none";
    }
  }
  // No user id, body or job id in the line: only that a request for training was downgraded.
  if (!ok) console.info("speak-transcribe: consent=training without a live training consent on file; sent as none");
  return ok ? "training" : "none";
}

/** An in-memory store (tests, local runs). */
export function memoryTranscribeStore(): TranscribeStore & { sessions: Map<string, TranscribeSession>; chunkRows: Map<string, TranscribeChunk> } {
  const sessions = new Map<string, TranscribeSession>();
  const chunkRows = new Map<string, TranscribeChunk>();
  const key = (u: string, s: string) => `${u}|${s}`;
  return {
    sessions,
    chunkRows,
    session: (u, s) => Promise.resolve(sessions.get(key(u, s)) ?? null),
    openSession(u, row) {
      const k = key(u, row.sessionId);
      if (!sessions.has(k)) sessions.set(k, { ...row });
      return Promise.resolve({ ...sessions.get(k)! });
    },
    closeSession(u, s, lastSeq) {
      const row = sessions.get(key(u, s));
      if (row) row.lastSeq = lastSeq;
      return Promise.resolve();
    },
    chunks(u, s) {
      const prefix = `${key(u, s)}|`;
      return Promise.resolve([...chunkRows.entries()].filter(([k]) => k.startsWith(prefix)).map(([, c]) => ({ ...c }))
        .sort((a, b) => a.seq - b.seq));
    },
    putChunk(u, s, c) {
      const k = `${key(u, s)}|${c.seq}`;
      if (!chunkRows.has(k)) chunkRows.set(k, { ...c });
      return Promise.resolve({ ...chunkRows.get(k)! });
    },
  };
}

const CORS_PREFLIGHT = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info",
  "access-control-allow-methods": "POST, OPTIONS",
};
const SESSION_ID = /^[A-Za-z0-9-]{8,64}$/;
const JOB_ID = /^[A-Za-z0-9-]{8,64}$/;

function fail(status: number, error: string): Response {
  return jsonResponse({ error }, status);
}

/** Languages this endpoint serves: the chunked tier of the routing table. */
export function transcribeLanguages(cfg = CONFIG): string[] {
  return languagesInTier("chunked", routingTable(cfg));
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
      const text = corrected ? w.heard : w.text;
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
// The handler.

async function upstream(deps: ProxyDeps, url: string, init: RequestInit, timeoutMs: number): Promise<Response | null> {
  try {
    return await deps.fetch(url, { ...init, signal: AbortSignal.timeout(timeoutMs) });
  } catch {
    return null;
  }
}

async function sha256Hex(bytes: BufferSource): Promise<string> {
  const digest = new Uint8Array(await crypto.subtle.digest("SHA-256", bytes));
  return [...digest].map((b) => b.toString(16).padStart(2, "0")).join("");
}

function nowSeconds(deps: ProxyDeps): number {
  return Math.floor(deps.now().getTime() / 1000);
}

function expired(session: TranscribeSession, deps: ProxyDeps, c: TranscribeConfig): boolean {
  return nowSeconds(deps) - session.openedAt > c.sessionTtlSeconds;
}

interface Worker {
  baseUrl: string;
  token: string;
}

export async function handleSpeakTranscribe(req: Request, deps: TranscribeDeps, cfg = CONFIG): Promise<Response> {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS_PREFLIGHT });
  if (req.method !== "POST") return fail(405, "method not allowed");
  const userId = await deps.userId(req);
  if (!userId) return fail(401, "sign in required");
  const refused = await aiConsentGate(deps, userId, req);
  if (refused) return refused;
  const c = cfg.speak.transcribe;
  const baseUrl = deps.secret(c.workerUrlEnv)?.trim().replace(/\/+$/, "");
  const token = deps.secret(c.workerTokenEnv)?.trim();
  if (!baseUrl || !token) {
    console.error("speak-transcribe: the speech worker is not configured");
    return fail(503, "service not configured");
  }
  const worker = { baseUrl, token };
  const type = req.headers.get("content-type") ?? "";
  if (type.startsWith("multipart/form-data")) return await chunk(req, deps, cfg, userId, worker);
  let body: unknown;
  try {
    body = await req.json();
  } catch {
    return fail(400, "body must be multipart form data or JSON");
  }
  if (typeof body !== "object" || body === null) return fail(400, "body must be an object");
  const b = body as Record<string, unknown>;
  if (b.v !== cfg.speak.contractVersion) return fail(400, "wrong contract version");
  if (b.op === "poll") return await status(b, deps, cfg, userId, worker, false);
  if (b.op === "done") return await status(b, deps, cfg, userId, worker, true);
  return fail(400, "op must be poll or done");
}

function numberField(form: FormData, name: string): number | null {
  const raw = form.get(name);
  if (typeof raw !== "string" || raw.trim() === "") return null;
  const n = Number(raw);
  return Number.isFinite(n) ? n : null;
}

async function chunk(req: Request, deps: TranscribeDeps, cfg: typeof CONFIG, userId: string, worker: Worker): Promise<Response> {
  const c = cfg.speak.transcribe;
  const declared = Number(req.headers.get("content-length") ?? "0");
  if (declared > c.maxChunkBytes + 8_192) return fail(413, "chunk too large");
  let form: FormData;
  try {
    form = await req.formData();
  } catch {
    return fail(400, "body must be multipart form data");
  }
  if (numberField(form, "v") !== cfg.speak.contractVersion) return fail(400, "wrong contract version");
  const sessionId = form.get("sessionId");
  if (typeof sessionId !== "string" || !SESSION_ID.test(sessionId)) return fail(400, "sessionId missing");
  const seq = numberField(form, "seq");
  if (seq === null || !Number.isInteger(seq) || seq < 0 || seq >= c.maxChunksPerSession) return fail(400, "seq out of range");
  const rawLanguage = form.get("language");
  const language = typeof rawLanguage === "string" ? baseLanguage(rawLanguage) : "";
  if (!transcribeLanguages(cfg).includes(language)) return fail(400, "language not transcribed in chunks");
  const rawConsent = form.get("consent") ?? "none";
  if (rawConsent !== "training" && rawConsent !== "none") return fail(400, "consent must be training or none");
  const consent = rawConsent as Consent;
  const start = numberField(form, "start");
  const end = numberField(form, "end");
  if (start === null || end === null || start < 0 || end <= start) return fail(400, "start and end must be seconds, start < end");
  if (end - start > c.maxChunkSeconds) return fail(400, "chunk too long");
  if (end > c.maxSessionSeconds) return fail(400, "past the longest session");
  const file = form.get("file");
  if (!(file instanceof Blob) || file.size === 0) return fail(400, "file missing");
  if (file.size > c.maxChunkBytes) return fail(413, "chunk too large");
  const bytes = await file.arrayBuffer();
  const digest = await sha256Hex(bytes);

  let session = await deps.store.session(userId, sessionId);
  if (!session) {
    // A new session: the only thing the safety cap counts.
    const limited = await rateLimit(deps, userId, "speak_transcribe", c.limits);
    if (limited) return limited;
    session = await deps.store.openSession(userId, { sessionId, language, consent, openedAt: nowSeconds(deps), lastSeq: null });
  }
  if (session.language !== language || session.consent !== consent) return fail(409, "a session keeps its language and consent");
  if (expired(session, deps, c)) return fail(410, "session expired");
  if (session.lastSeq !== null && seq > session.lastSeq) return fail(409, "session is done");

  const accepted = (duplicate: boolean, status: number) =>
    jsonResponse({ v: cfg.speak.contractVersion, sessionId, seq, status: "accepted", duplicate, pollAfterSeconds: c.pollAfterSeconds }, status);
  const existing = (await deps.store.chunks(userId, sessionId)).find((x) => x.seq === seq);
  if (existing) return existing.digest === digest ? accepted(true, 200) : fail(409, "another chunk already has this seq");

  const keep = (await effectiveConsent(deps, userId, consent, cfg)) === "training";
  const out = new FormData();
  out.set("lang", language);
  out.set("store", keep ? "true" : "false");
  out.set("source_kind", "learner_speech");
  out.set("consent_scope", keep ? "training" : "none");
  if (keep) out.set("licence", c.learnerClipLicence);
  out.set("file", new Blob([bytes], { type: file.type || "application/octet-stream" }), "chunk.m4a");
  // Workers can receive this request twice before either Edge invocation records
  // the job. Use the worker database's existing job key to claim it once.
  const jobKey = await sha256Hex(new TextEncoder().encode(JSON.stringify(["speak-transcribe", userId, sessionId, seq])));
  const denied = await aiConsentGate(deps, userId, req);
  if (denied) return denied;
  const res = await upstream(deps, `${worker.baseUrl}/v1/captions/jobs/upload`, {
    redirect: "error",
    method: "POST",
    headers: { authorization: `Bearer ${worker.token}`, "idempotency-key": jobKey },
    body: out,
  }, c.timeoutMs);
  if (!res) return fail(504, "speech worker unavailable");
  if (res.status === 409) return fail(409, "another chunk already has this seq");
  if (!res.ok) return fail(res.status === 400 ? 400 : 502, "speech worker refused the chunk");
  let jobId: unknown;
  try {
    jobId = (await res.json())?.job_id;
  } catch {
    return fail(502, "bad speech worker reply");
  }
  if (typeof jobId !== "string" || !JOB_ID.test(jobId)) return fail(502, "bad speech worker reply");
  const stored = await deps.store.putChunk(userId, sessionId, { seq, start, end, digest, jobId });
  // A concurrent re-send may have won the insert: the stored row is the answer either way.
  if (stored.digest !== digest) return fail(409, "another chunk already has this seq");
  const duplicate = res.status === 200 || stored.jobId !== jobId;
  return accepted(duplicate, duplicate ? 200 : 202);
}

interface ChunkResult {
  seq: number;
  start: number | null;
  end: number | null;
  status: ChunkStatus;
  durationSeconds: number | null;
  model: string | null;
  words: SpokenWordWire[] | null;
  sentences: WordRange[] | null;
}

function seqList(x: unknown, max: number, limit: number): number[] | null {
  if (x === undefined) return [];
  if (!Array.isArray(x) || x.length > limit || !x.every((n) => Number.isInteger(n) && n >= 0 && n < max)) return null;
  return [...new Set(x as number[])].sort((a, b) => a - b);
}

async function status(b: Record<string, unknown>, deps: TranscribeDeps, cfg: typeof CONFIG, userId: string, worker: Worker,
  done: boolean): Promise<Response> {
  const c = cfg.speak.transcribe;
  const sessionId = b.sessionId;
  if (typeof sessionId !== "string" || !SESSION_ID.test(sessionId)) return fail(400, "sessionId missing");
  const seqs = seqList(b.seqs, c.maxChunksPerSession, c.maxSeqsPerPoll);
  if (!seqs) return fail(400, `seqs: at most ${c.maxSeqsPerPoll} chunk indices`);
  const session = await deps.store.session(userId, sessionId);
  if (!session) return fail(404, "no such session");
  if (expired(session, deps, c)) return fail(410, "session expired");
  const chunks = await deps.store.chunks(userId, sessionId);

  let lastSeq = session.lastSeq;
  if (done) {
    const asked = b.lastSeq;
    if (typeof asked !== "number" || !Number.isInteger(asked) || asked < 0 || asked >= c.maxChunksPerSession) return fail(400, "lastSeq out of range");
    if (lastSeq !== null && lastSeq !== asked) return fail(409, "the session is already done with another last seq");
    if (chunks.some((x) => x.seq > asked)) return fail(409, "a chunk was received after the last seq");
    if (lastSeq === null) await deps.store.closeSession(userId, sessionId, asked);
    lastSeq = asked;
  }

  const bySeq = new Map(chunks.map((x) => [x.seq, x]));
  const results: ChunkResult[] = [];
  for (const seq of seqs) {
    const row = bySeq.get(seq);
    const empty = { durationSeconds: null, model: null, words: null, sentences: null };
    if (!row) {
      results.push({ seq, start: null, end: null, status: "missing", ...empty });
      continue;
    }
    const res = await upstream(deps, `${worker.baseUrl}/v1/captions/jobs/${encodeURIComponent(row.jobId)}`, {
      method: "GET",
      headers: { authorization: `Bearer ${worker.token}` },
    }, c.timeoutMs);
    if (!res) return fail(504, "speech worker unavailable");
    const at = { seq, start: row.start, end: row.end };
    if (res.status === 404) {
      results.push({ ...at, status: "failed", ...empty });
      continue;
    }
    if (!res.ok) return fail(502, "speech worker error");
    let data: { status?: unknown; result?: unknown };
    try {
      data = await res.json();
    } catch {
      return fail(502, "bad speech worker reply");
    }
    if (data?.status === "queued" || data?.status === "running") {
      results.push({ ...at, status: data.status, ...empty });
      continue;
    }
    const mapped = data?.status === "done" ? wordsFromCaption(data.result) : null;
    results.push(mapped ? { ...at, status: "done", ...mapped } : { ...at, status: "failed", ...empty });
  }

  const missing: number[] = [];
  if (lastSeq !== null) for (let s = 0; s <= lastSeq; s++) if (!bySeq.has(s)) missing.push(s);
  return jsonResponse({
    v: cfg.speak.contractVersion,
    sessionId,
    done: lastSeq !== null,
    lastSeq,
    missing,
    pollAfterSeconds: c.pollAfterSeconds,
    chunks: results,
  });
}
