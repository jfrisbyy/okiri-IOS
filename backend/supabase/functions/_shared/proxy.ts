// proxy.ts — the key-proxy handlers (pure: no Deno or npm imports, so the unit tests import it).
//
// Every proxy follows one order of work:
//   1. method / CORS;
//   2. the caller's Supabase user JWT (a signed-in, non-anonymous user; the public anon key is refused);
//   3. validation against allow-lists (endpoints, models, voices, parameters, sizes) — a bad request costs no allowance;
//   4. the per-user rate limit (every window in CONFIG.proxy.*.limits must have room);
//   5. the secret, read by name; the upstream call with a timeout;
//   6. an answer that carries no key and no upstream header: only the data the client needs.
// proxy_runtime.ts wires the real dependencies (service-role client, rpc, Deno.env, fetch).

import { CONFIG } from "./config.ts";
import {
  decide, guardedContent, guardMessages, latestLearnerMessage, moderationSystemPrompt, moderationUserMessage, parseGuard,
  parseModeration, type GuardSurface, type SafetyVerdict,
} from "./guardrails.ts";

export type Limit = { windowSeconds: number; max: number };

export interface ProxyDeps {
  /** The signed-in user's id from the request, or null (no token, anon key, invalid, anonymous user). */
  userId(req: Request): Promise<string | null>;
  /** Counts one call in a window; false when the cap is reached. Throws when the limiter itself fails. */
  consume(userId: string, service: string, windowStartIso: string, windowSeconds: number, cap: number): Promise<boolean>;
  /** A secret by name (undefined when unset). */
  secret(name: string): string | undefined;
  fetch: typeof fetch;
  now(): Date;
}

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info",
  "access-control-allow-methods": "GET, POST, OPTIONS",
};

export function jsonResponse(body: unknown, status = 200, extra: Record<string, string> = {}): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS, ...extra },
  });
}

function fail(status: number, error: string, extra: Record<string, string> = {}): Response {
  return jsonResponse({ error }, status, extra);
}

/** ISO start of the fixed window of `seconds` that contains `now`. */
export function windowStart(now: Date, seconds: number): string {
  const ms = seconds * 1000;
  return new Date(Math.floor(now.getTime() / ms) * ms).toISOString();
}

/** Counts a call against every window; a Response when one is full or the limiter fails, else null. */
export async function rateLimit(deps: ProxyDeps, userId: string, service: string, limits: readonly Limit[]): Promise<Response | null> {
  const now = deps.now();
  for (const limit of limits) {
    let ok: boolean;
    try {
      ok = await deps.consume(userId, service, windowStart(now, limit.windowSeconds), limit.windowSeconds, limit.max);
    } catch (e) {
      console.error(`${service}: rate limiter failed: ${e instanceof Error ? e.message : String(e)}`);
      return fail(503, "rate limiter unavailable"); // fail closed: an unmetered key is worse than a refusal
    }
    if (!ok) {
      const into = Math.floor((now.getTime() / 1000) % limit.windowSeconds);
      return fail(429, "rate limited", { "retry-after": String(Math.max(1, limit.windowSeconds - into)) });
    }
  }
  return null;
}

/** Shared prologue: CORS, method, JWT. Returns the user id or the Response to send. */
async function begin(req: Request, deps: ProxyDeps, methods: string[]): Promise<{ userId: string } | Response> {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });
  if (!methods.includes(req.method)) return fail(405, "method not allowed");
  const userId = await deps.userId(req);
  if (!userId) return fail(401, "sign in required");
  return { userId };
}

function isResponse(x: unknown): x is Response {
  return x instanceof Response;
}

/** Calls the upstream with a timeout; null on a network failure or timeout. */
async function upstream(deps: ProxyDeps, url: string, init: RequestInit, timeoutMs: number): Promise<Response | null> {
  try {
    return await deps.fetch(url, { ...init, signal: AbortSignal.timeout(timeoutMs) });
  } catch {
    return null;
  }
}

/** The status the client sees for an upstream status: the client's own errors stay, the rest become 502. */
export function mapStatus(status: number): number {
  if (status === 429) return 429;
  if (status === 401 || status === 403) return 502; // our key is wrong: the learner can do nothing
  if (status === 402) return 503;
  return status >= 500 ? 502 : status;
}

function notConfigured(name: string): Response {
  console.error(`missing secret ${name}`);
  return fail(503, "service not configured");
}

async function readJson(req: Request): Promise<Record<string, unknown> | null> {
  try {
    const body = await req.json();
    return body && typeof body === "object" && !Array.isArray(body) ? body as Record<string, unknown> : null;
  } catch {
    return null;
  }
}

function num(v: unknown, min: number, max: number, fallback: number): number | null {
  if (v === undefined || v === null) return fallback;
  return typeof v === "number" && Number.isFinite(v) && v >= min && v <= max ? v : null;
}

// ---------------------------------------------------------------------------
// llm-proxy — OpenRouter chat completions. Secret: OPENROUTER_API_KEY.

export function validateLlm(
  body: Record<string, unknown> | null,
): { ok: true; value: Record<string, unknown>; guard: GuardSurface | null } | { ok: false; reason: string } {
  const c = CONFIG.proxy.llm;
  if (!body) return { ok: false, reason: "body must be JSON" };
  if (typeof body.model !== "string" || !c.allowedModels.includes(body.model)) return { ok: false, reason: "model not allowed" };
  const messages = body.messages;
  if (!Array.isArray(messages) || messages.length === 0 || messages.length > c.maxMessages) return { ok: false, reason: "bad messages" };
  let chars = 0;
  const clean: { role: string; content: string }[] = [];
  for (const m of messages) {
    if (!m || typeof m !== "object") return { ok: false, reason: "bad message" };
    const { role, content } = m as Record<string, unknown>;
    if (role !== "system" && role !== "user" && role !== "assistant") return { ok: false, reason: "bad role" };
    if (typeof content !== "string") return { ok: false, reason: "bad content" };
    chars += content.length;
    clean.push({ role, content });
  }
  if (chars > c.maxTotalChars) return { ok: false, reason: "messages too long" };
  const temperature = num(body.temperature, 0, 2, 0.7);
  if (temperature === null) return { ok: false, reason: "bad temperature" };
  const maxTokens = num(body.max_tokens, 1, c.maxOutputTokens, c.maxOutputTokens);
  if (maxTokens === null) return { ok: false, reason: "bad max_tokens" };
  // The guardrails (wave 3): `guard` names the surface (coach = Kiri, inCharacter = a scene character).
  const guard = parseGuard(body.guard);
  if (guard === "invalid") return { ok: false, reason: "bad guard" };
  return { ok: true, value: { model: body.model, messages: clean, temperature, max_tokens: Math.floor(maxTokens) }, guard };
}

export async function handleLlm(req: Request, deps: ProxyDeps): Promise<Response> {
  const c = CONFIG.proxy.llm;
  const who = await begin(req, deps, ["POST"]);
  if (isResponse(who)) return who;
  const v = validateLlm(await readJson(req));
  if (!v.ok) return fail(400, v.reason);
  const limited = await rateLimit(deps, who.userId, "llm", c.limits);
  if (limited) return limited;
  const key = deps.secret("OPENROUTER_API_KEY")?.trim();
  if (!key) return notConfigured("OPENROUTER_API_KEY");
  const clientMessages = v.value.messages as { role: string; content: string }[];
  const payload = v.guard ? { ...v.value, messages: guardMessages(clientMessages, v.guard) } : v.value;
  const res = await upstream(deps, c.url, {
    method: "POST",
    headers: { authorization: `Bearer ${key}`, "content-type": "application/json" },
    body: JSON.stringify(payload),
  }, c.timeoutMs);
  if (!res) return fail(504, "upstream unavailable");
  if (!res.ok) return fail(mapStatus(res.status), "upstream error");
  let content: unknown;
  try {
    const data = await res.json();
    content = data?.choices?.[0]?.message?.content;
  } catch {
    return fail(502, "bad upstream reply");
  }
  if (typeof content !== "string") return fail(502, "bad upstream reply");
  // Only what the app reads: the first choice's text, in the OpenAI shape.
  if (!v.guard) return jsonResponse({ choices: [{ message: { content } }] });
  const safety = await moderate(deps, key, latestLearnerMessage(clientMessages), content);
  if (safety.action !== "allow") console.warn(`llm: guard ${v.guard} ${safety.action} (${safety.side}: ${safety.category})`);
  return jsonResponse({ choices: [{ message: { content: guardedContent(content, safety) } }], safety });
}

/** The moderation pass on one exchange (one classifier call). Fail-open per CONFIG: an unreadable or failed
 *  classification serves the reply marked unchecked (the safety section still applied); fail-closed withholds it. */
async function moderate(deps: ProxyDeps, key: string, input: string, output: string): Promise<SafetyVerdict> {
  const m = CONFIG.guardrails.moderation;
  if (!m.enabled) return decide(null);
  const failed = (): SafetyVerdict =>
    m.failOpen ? decide(null) : { ...decide(null), action: "block", category: "unchecked" };
  const res = await upstream(deps, CONFIG.proxy.llm.url, {
    method: "POST",
    headers: { authorization: `Bearer ${key}`, "content-type": "application/json" },
    body: JSON.stringify({
      model: m.model,
      temperature: 0,
      max_tokens: m.maxTokens,
      messages: [
        { role: "system", content: moderationSystemPrompt() },
        { role: "user", content: moderationUserMessage(input, output) },
      ],
    }),
  }, m.timeoutMs);
  if (!res || !res.ok) return failed();
  try {
    const data = await res.json();
    const text = data?.choices?.[0]?.message?.content;
    const verdict = typeof text === "string" ? parseModeration(text) : null;
    return verdict ? decide(verdict) : failed();
  } catch {
    return failed();
  }
}

// ---------------------------------------------------------------------------
// tts-proxy — ElevenLabs text-to-speech. Secret: ELEVENLABS_API_KEY.

export function validateTts(body: Record<string, unknown> | null): { ok: true; value: Record<string, unknown>; voice: string } | { ok: false; reason: string } {
  const c = CONFIG.proxy.tts;
  if (!body) return { ok: false, reason: "body must be JSON" };
  const text = typeof body.text === "string" ? body.text.trim() : "";
  if (!text || text.length > c.maxTextChars) return { ok: false, reason: "bad text" };
  const voice = body.voice_id;
  if (typeof voice !== "string" || !c.allowedVoices.includes(voice)) return { ok: false, reason: "voice not allowed" };
  const modelId = body.model_id ?? c.allowedModels[0];
  if (typeof modelId !== "string" || !c.allowedModels.includes(modelId)) return { ok: false, reason: "model not allowed" };
  const vs = (body.voice_settings ?? {}) as Record<string, unknown>;
  const stability = num(vs.stability, 0, 1, 0.5);
  const similarity = num(vs.similarity_boost, 0, 1, 0.75);
  const style = num(vs.style, 0, 1, 0);
  if (stability === null || similarity === null || style === null) return { ok: false, reason: "bad voice_settings" };
  return {
    ok: true,
    voice,
    value: {
      text, model_id: modelId,
      voice_settings: { stability, similarity_boost: similarity, style, use_speaker_boost: vs.use_speaker_boost !== false },
    },
  };
}

export async function handleTts(req: Request, deps: ProxyDeps): Promise<Response> {
  const c = CONFIG.proxy.tts;
  const who = await begin(req, deps, ["POST"]);
  if (isResponse(who)) return who;
  const v = validateTts(await readJson(req));
  if (!v.ok) return fail(400, v.reason);
  const limited = await rateLimit(deps, who.userId, "tts", c.limits);
  if (limited) return limited;
  const key = deps.secret("ELEVENLABS_API_KEY")?.trim();
  if (!key) return notConfigured("ELEVENLABS_API_KEY");
  const res = await upstream(deps, `${c.baseUrl}/${v.voice}`, {
    method: "POST",
    headers: { "xi-api-key": key, "content-type": "application/json", accept: "audio/mpeg" },
    body: JSON.stringify(v.value),
  }, c.timeoutMs);
  if (!res) return fail(504, "upstream unavailable");
  if (!res.ok) return fail(mapStatus(res.status), "upstream error");
  const audio = await res.arrayBuffer();
  if (audio.byteLength === 0) return fail(502, "empty audio");
  return new Response(audio, { status: 200, headers: { "content-type": "audio/mpeg", "cache-control": "no-store", ...CORS } });
}

// ---------------------------------------------------------------------------
// stt-proxy — ElevenLabs speech-to-text (multipart: file, optional language_code). Secret: ELEVENLABS_API_KEY.

export async function handleStt(req: Request, deps: ProxyDeps): Promise<Response> {
  const c = CONFIG.proxy.stt;
  const who = await begin(req, deps, ["POST"]);
  if (isResponse(who)) return who;
  const declared = Number(req.headers.get("content-length") ?? "0");
  if (declared > c.maxAudioBytes + 4_096) return fail(413, "audio too large");
  let form: FormData;
  try {
    form = await req.formData();
  } catch {
    return fail(400, "body must be multipart form data");
  }
  const file = form.get("file");
  if (!(file instanceof Blob) || file.size === 0) return fail(400, "file missing");
  if (file.size > c.maxAudioBytes) return fail(413, "audio too large");
  const language = form.get("language_code");
  if (language !== null && (typeof language !== "string" || !/^[a-z]{2,3}$/.test(language))) return fail(400, "bad language_code");
  const limited = await rateLimit(deps, who.userId, "stt", c.limits);
  if (limited) return limited;
  const key = deps.secret("ELEVENLABS_API_KEY")?.trim();
  if (!key) return notConfigured("ELEVENLABS_API_KEY");
  const out = new FormData();
  out.set("model_id", c.model); // the client never chooses the model
  if (language) out.set("language_code", language);
  out.set("file", file, "speech.m4a");
  const res = await upstream(deps, c.url, { method: "POST", headers: { "xi-api-key": key }, body: out }, c.timeoutMs);
  if (!res) return fail(504, "upstream unavailable");
  if (!res.ok) return fail(mapStatus(res.status), "upstream error");
  try {
    const data = await res.json();
    return jsonResponse({ text: typeof data?.text === "string" ? data.text : "" });
  } catch {
    return fail(502, "bad upstream reply");
  }
}

// ---------------------------------------------------------------------------
// youtube-proxy — GET ?endpoint=videos|search&<allow-listed params>. Secret: YOUTUBE_API_KEY.

const ID_RE = /^[A-Za-z0-9_-]{1,32}$/;
const REGION_RE = /^[A-Za-z]{2}$/;
const LANG_RE = /^[A-Za-z]{2,3}(-[A-Za-z0-9]{2,8})?$/;

export function validateYouTube(params: URLSearchParams): { ok: true; endpoint: string; query: URLSearchParams } | { ok: false; reason: string } {
  const c = CONFIG.proxy.youtube;
  const endpoint = params.get("endpoint") ?? "";
  if (!c.allowedEndpoints.includes(endpoint)) return { ok: false, reason: "endpoint not allowed" };
  const q = new URLSearchParams();
  const allowed = endpoint === "videos"
    ? ["endpoint", "part", "chart", "id", "regionCode", "maxResults", "videoCategoryId", "pageToken"]
    : ["endpoint", "part", "type", "q", "maxResults", "videoDuration", "regionCode", "relevanceLanguage", "safeSearch", "pageToken"];
  for (const name of new Set(params.keys())) {
    if (!allowed.includes(name)) return { ok: false, reason: `parameter ${name} not allowed` };
    if (params.getAll(name).length > 1) return { ok: false, reason: `parameter ${name} repeated` };
  }
  const get = (n: string) => params.get(n);
  const part = get("part");
  if (!part || !part.split(",").every((p) => c.allowedParts.includes(p))) return { ok: false, reason: "bad part" };
  q.set("part", part);
  const max = get("maxResults");
  if (max !== null) {
    const n = Number(max);
    if (!Number.isInteger(n) || n < 1 || n > c.maxResults) return { ok: false, reason: "bad maxResults" };
    q.set("maxResults", String(n));
  }
  for (const [name, re] of [["regionCode", REGION_RE], ["relevanceLanguage", LANG_RE], ["videoCategoryId", ID_RE]] as const) {
    const v = get(name);
    if (v !== null) {
      if (!re.test(v)) return { ok: false, reason: `bad ${name}` };
      q.set(name, v);
    }
  }
  const token = get("pageToken");
  if (token !== null) {
    if (!/^[A-Za-z0-9_-]{1,100}$/.test(token)) return { ok: false, reason: "bad pageToken" };
    q.set("pageToken", token);
  }
  if (endpoint === "videos") {
    const chart = get("chart");
    const id = get("id");
    if ((chart === null) === (id === null)) return { ok: false, reason: "exactly one of chart or id" };
    if (chart !== null) {
      if (chart !== "mostPopular") return { ok: false, reason: "bad chart" };
      q.set("chart", chart);
    }
    if (id !== null) {
      const ids = id.split(",");
      if (ids.length > c.maxIds || !ids.every((i) => /^[A-Za-z0-9_-]{11}$/.test(i))) return { ok: false, reason: "bad id" };
      q.set("id", id);
    }
  } else {
    if (get("type") !== "video") return { ok: false, reason: "type must be video" };
    q.set("type", "video");
    const text = get("q");
    if (text !== null) {
      if (text.length === 0 || text.length > 300) return { ok: false, reason: "bad q" };
      q.set("q", text);
    }
    const dur = get("videoDuration");
    if (dur !== null) {
      if (!c.allowedDurations.includes(dur)) return { ok: false, reason: "bad videoDuration" };
      q.set("videoDuration", dur);
    }
    // safeSearch is always set by the proxy: a client cannot turn it off.
    const safe = get("safeSearch") ?? "strict";
    q.set("safeSearch", c.allowedSafeSearch.includes(safe) ? safe : "strict");
  }
  return { ok: true, endpoint, query: q };
}

export async function handleYouTube(req: Request, deps: ProxyDeps): Promise<Response> {
  const c = CONFIG.proxy.youtube;
  const who = await begin(req, deps, ["GET"]);
  if (isResponse(who)) return who;
  const v = validateYouTube(new URL(req.url).searchParams);
  if (!v.ok) return fail(400, v.reason);
  const isSearch = v.endpoint === "search";
  const limited = await rateLimit(deps, who.userId, isSearch ? "youtube_search" : "youtube_list", isSearch ? c.searchLimits : c.listLimits);
  if (limited) return limited;
  const key = deps.secret("YOUTUBE_API_KEY")?.trim();
  if (!key) return notConfigured("YOUTUBE_API_KEY");
  v.query.set("key", key);
  const res = await upstream(deps, `${c.baseUrl}/${v.endpoint}?${v.query}`, { method: "GET", headers: { accept: "application/json" } }, c.timeoutMs);
  if (!res) return fail(504, "upstream unavailable");
  if (!res.ok) return fail(mapStatus(res.status), "upstream error");
  return new Response(await res.text(), { status: 200, headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS } });
}

// ---------------------------------------------------------------------------
// news-proxy — GET ?q=&language=&sortBy=&pageSize=. Secret: NEWSAPI_KEY.

export function validateNews(params: URLSearchParams): { ok: true; query: URLSearchParams } | { ok: false; reason: string } {
  const c = CONFIG.proxy.news;
  for (const name of new Set(params.keys())) {
    if (!["q", "language", "sortBy", "pageSize"].includes(name)) return { ok: false, reason: `parameter ${name} not allowed` };
  }
  const q = (params.get("q") ?? "").trim();
  if (!q || q.length > c.maxQueryChars) return { ok: false, reason: "bad q" };
  // A request that names no language is for the default target language (FE-21; v1 clients).
  const language = params.get("language") ?? CONFIG.defaultLanguage;
  if (!c.allowedLanguages.includes(language)) return { ok: false, reason: "bad language" };
  const sortBy = params.get("sortBy") ?? "publishedAt";
  if (!c.allowedSortBy.includes(sortBy)) return { ok: false, reason: "bad sortBy" };
  const size = Number(params.get("pageSize") ?? c.maxPageSize);
  if (!Number.isInteger(size) || size < 1 || size > c.maxPageSize) return { ok: false, reason: "bad pageSize" };
  return { ok: true, query: new URLSearchParams({ q, language, sortBy, pageSize: String(size) }) };
}

export async function handleNews(req: Request, deps: ProxyDeps): Promise<Response> {
  const c = CONFIG.proxy.news;
  const who = await begin(req, deps, ["GET"]);
  if (isResponse(who)) return who;
  const v = validateNews(new URL(req.url).searchParams);
  if (!v.ok) return fail(400, v.reason);
  const limited = await rateLimit(deps, who.userId, "news", c.limits);
  if (limited) return limited;
  const key = deps.secret("NEWSAPI_KEY")?.trim();
  if (!key) return notConfigured("NEWSAPI_KEY");
  const res = await upstream(deps, `${c.url}?${v.query}`, { method: "GET", headers: { "x-api-key": key, accept: "application/json" } }, c.timeoutMs);
  if (!res) return fail(504, "upstream unavailable");
  if (!res.ok) return fail(mapStatus(res.status), "upstream error");
  return new Response(await res.text(), { status: 200, headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS } });
}

// ---------------------------------------------------------------------------
// transcript-proxy — GET ?endpoint=transcript|transcript/translate&videoId=&lang=. Secret: SUPADATA_API_KEY.

export function validateTranscript(params: URLSearchParams): { ok: true; endpoint: string; query: URLSearchParams } | { ok: false; reason: string } {
  const c = CONFIG.proxy.transcript;
  for (const name of new Set(params.keys())) {
    if (!["endpoint", "videoId", "lang", "text"].includes(name)) return { ok: false, reason: `parameter ${name} not allowed` };
  }
  const endpoint = params.get("endpoint") ?? "";
  if (!c.allowedEndpoints.includes(endpoint)) return { ok: false, reason: "endpoint not allowed" };
  const videoId = params.get("videoId") ?? "";
  if (!/^[A-Za-z0-9_-]{11}$/.test(videoId)) return { ok: false, reason: "bad videoId" };
  const lang = params.get("lang") ?? "";
  if (!/^[a-z]{2,3}$/.test(lang)) return { ok: false, reason: "bad lang" };
  const query = new URLSearchParams({ videoId, lang });
  // Structured segments only: the proxy always asks for text=false.
  query.set("text", "false");
  return { ok: true, endpoint, query };
}

export async function handleTranscript(req: Request, deps: ProxyDeps): Promise<Response> {
  const c = CONFIG.proxy.transcript;
  const who = await begin(req, deps, ["GET"]);
  if (isResponse(who)) return who;
  const v = validateTranscript(new URL(req.url).searchParams);
  if (!v.ok) return fail(400, v.reason);
  const limited = await rateLimit(deps, who.userId, "transcript", c.limits);
  if (limited) return limited;
  const key = deps.secret("SUPADATA_API_KEY")?.trim();
  if (!key) return notConfigured("SUPADATA_API_KEY");
  const res = await upstream(deps, `${c.baseUrl}/${v.endpoint}?${v.query}`, { method: "GET", headers: { "x-api-key": key, accept: "application/json" } }, c.timeoutMs);
  if (!res) return fail(504, "upstream unavailable");
  // 404 = the provider answered: this video has no such captions (the app treats it as "no captions").
  if (res.status === 404) return fail(404, "no captions");
  if (!res.ok) return fail(mapStatus(res.status), "upstream error");
  return new Response(await res.text(), { status: 200, headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS } });
}

// ---------------------------------------------------------------------------
// gemini-live-token — mints a short-lived, single-use Gemini Live ephemeral token locked to one model.
// Secret: GEMINI_API_KEY (never returned). Optional secret GEMINI_LIVE_MODELS (comma list) replaces the allow-list.

export function allowedLiveModels(secret: string | undefined): string[] {
  const list = (secret ?? "").split(",").map((s) => s.trim().replace(/^models\//, "")).filter(Boolean);
  return list.length > 0 ? list : [...CONFIG.proxy.geminiLive.allowedModels];
}

export async function handleGeminiLiveToken(req: Request, deps: ProxyDeps): Promise<Response> {
  const c = CONFIG.proxy.geminiLive;
  const who = await begin(req, deps, ["POST"]);
  if (isResponse(who)) return who;
  const allowed = allowedLiveModels(deps.secret("GEMINI_LIVE_MODELS"));
  const body = req.headers.get("content-length") === "0" ? {} : (await readJson(req)) ?? {};
  const requested = typeof body.model === "string" ? body.model.replace(/^models\//, "") : allowed[0];
  if (!allowed.includes(requested)) return fail(400, "model not allowed");
  const limited = await rateLimit(deps, who.userId, "gemini_live", c.limits);
  if (limited) return limited;
  const key = deps.secret("GEMINI_API_KEY")?.trim();
  if (!key) return notConfigured("GEMINI_API_KEY");
  const now = deps.now();
  const expireTime = new Date(now.getTime() + c.expireSeconds * 1000).toISOString();
  const newSessionExpireTime = new Date(now.getTime() + c.newSessionSeconds * 1000).toISOString();
  const res = await upstream(deps, c.url, {
    method: "POST",
    headers: { "x-goog-api-key": key, "content-type": "application/json" },
    // uses: 1 = one session; the token is locked to the model (the client's setup message cannot change it).
    body: JSON.stringify({ uses: 1, expireTime, newSessionExpireTime, bidiGenerateContentSetup: { model: `models/${requested}` } }),
  }, c.timeoutMs);
  if (!res) return fail(504, "upstream unavailable");
  if (!res.ok) return fail(mapStatus(res.status), "upstream error");
  try {
    const data = await res.json();
    const token = data?.name;
    if (typeof token !== "string" || !token) return fail(502, "bad upstream reply");
    return jsonResponse({ token, model: requested, expireTime, newSessionExpireTime });
  } catch {
    return fail(502, "bad upstream reply");
  }
}
