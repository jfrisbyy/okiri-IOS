// proxy.ts — the key-proxy handlers (pure: no Deno or npm imports, so the unit tests import it).
//
// Every proxy follows one order of work:
//   1. method / CORS;
//   2. the caller's Supabase user JWT (a signed-in, non-anonymous user; the public anon key is refused);
//   3. validation against allow-lists (endpoints, models, voices, parameters, sizes) — a bad request costs no allowance;
//   4. the per-user rate limit (every window in CONFIG.proxy.*.limits must have room), then the daily budgets
//      (security audit C1/M1/M2: global caps per provider, per-user amounts, the shared quota ledgers);
//   5. the secret, read by name; the upstream call with a timeout;
//   6. an answer that carries no key and no upstream header: only the data the client needs.
// proxy_runtime.ts wires the real dependencies (service-role client, rpc, Deno.env, fetch).

import { CONFIG } from "./config.ts";
import { fetchWithKeys, keyChain, type KeyedResult, type KeySlot } from "./reliability.ts"; // reliability layer: primary + standby keys
import { quotaDay, utcDay } from "./quota.ts";
import {
  decide, guardedContent, guardMessages, latestLearnerMessage, moderationSystemPrompt, moderationUserMessage, parseGuard,
  parseModeration, type GuardSurface, type SafetyVerdict,
} from "./guardrails.ts";
import { aiConsentGate, type AiConsentPort } from "./ai_consent.ts"; // AS-2: the third-party AI consent check (App Store package)
import { storeModeRefusal } from "./remote_config.ts";
import { learnerProvider, withPrivacyRouting } from "./openrouter_privacy.ts"; // privacy policy §6: no-retention routing

export type Limit = { windowSeconds: number; max: number };

export interface ProxyDeps extends AiConsentPort {
  /** The signed-in user's id from the request, or null (no token, anon key, invalid, anonymous user). */
  userId(req: Request): Promise<string | null>;
  /** Counts one call in a window; false when the cap is reached. Throws when the limiter itself fails. */
  consume(userId: string, service: string, windowStartIso: string, windowSeconds: number, cap: number): Promise<boolean>;
  /** A secret by name (undefined when unset). */
  secret(name: string): string | undefined;
  fetch: typeof fetch;
  now(): Date;
  // Daily budgets (security audit C1, M1, M2). Optional so other ProxyDeps users (speak-transcribe) need not wire
  // them, but a handler that needs one and finds it missing refuses with 503: an unmetered key is worse than a refusal.
  /** Adds `amount` to a daily counter (`daily_counters`, `consume_daily_amount`) only if it stays within `cap`. Throws on failure. */
  consumeAmount?(kind: string, day: string, amount: number, cap: number): Promise<boolean>;
  /** Duration of a pool video in seconds (`videos.duration_seconds`), or null when it is not in the pool. */
  videoSeconds?(videoId: string): Promise<number | null>;
  /** M1: reserves YouTube units in `quota_ledger` (kind `proxy`) under the kind cap and the day's ceiling. Throws on failure. */
  reserveYouTube?(day: string, units: number, kindCap: number, dayCeiling: number): Promise<boolean>;
  /** M1: books Supadata credits in `quota_ledger` (provider `supadata`, kind `proxy`) so enrich sees them. */
  bookSupadata?(day: string, credits: number): Promise<void>;
  /** M2: reserves estimated LLM spend in `llm_ledger` (the proxy's own task and sub-budget). Throws on failure. */
  reserveLlm?(day: string, microUsd: number, budget: number): Promise<boolean>;
  /** M2: corrects the reservation to the real cost (`delta` may be negative) and books the tokens. */
  settleLlm?(day: string, deltaMicroUsd: number, promptTokens: number, completionTokens: number): Promise<void>;
  /** The shared transcript cache (`transcript_cache`): one fetch serves every learner. Absent: no cache. */
  transcriptCacheGet?(endpoint: string, videoId: string, lang: string): Promise<{ status: number; body: string; fetchedAt: string } | null>;
  transcriptCachePut?(endpoint: string, videoId: string, lang: string, status: 200 | 404, body: string): Promise<void>;
  /** FE-19 store mode (migration 0032): false = this YouTube video's caption text must not be served or fetched. Absent: allowed. */
  allowsCaptions?(videoId: string): Promise<boolean>;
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

/** A refusal for a spent daily budget. */
function dailyLimit(): Response {
  return fail(429, "daily limit reached", { "retry-after": "3600" });
}

/**
 * Counts `amount` against a daily budget (a global cap per provider, or a per-user amount such as TTS characters);
 * a Response when the budget is spent or the counter fails (fail closed, like `rateLimit`), else null.
 */
export async function budget(deps: ProxyDeps, kind: string, amount: number, cap: number): Promise<Response | null> {
  if (!deps.consumeAmount) {
    console.error(`${kind}: no budget counter wired`);
    return fail(503, "rate limiter unavailable");
  }
  try {
    return (await deps.consumeAmount(kind, utcDay(deps.now()), amount, cap)) ? null : dailyLimit();
  } catch (e) {
    console.error(`${kind}: budget failed: ${e instanceof Error ? e.message : String(e)}`);
    return fail(503, "rate limiter unavailable");
  }
}

/** A global cap, or its replacement from an Edge Function secret (CONFIG.security.proxyCapSecrets): a whole number. */
export function capFrom(deps: Pick<ProxyDeps, "secret">, secretName: string, fallback: number): number {
  const raw = deps.secret(secretName)?.trim();
  if (!raw || !/^\d{1,9}$/.test(raw)) return fallback; // the counters are integers: stay below 2^31
  return Number(raw);
}

/** Several budgets in order; the first refusal wins (earlier ones stay counted, which only errs on the safe side). */
async function budgets(deps: ProxyDeps, list: [kind: string, amount: number, cap: number][]): Promise<Response | null> {
  for (const [kind, amount, cap] of list) {
    const over = await budget(deps, kind, amount, cap);
    if (over) return over;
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

/** Recheck after budget work and before every standby retry. A consent refusal must stop key failover. */
export async function fetchWithLearnerConsent(
  req: Request, deps: ProxyDeps, userId: string, provider: "openrouter" | "elevenlabs",
  keys: KeySlot[], attempt: (key: string) => Promise<Response | null>, source: string,
): Promise<KeyedResult | Response> {
  try {
    return await fetchWithKeys(provider, keys, async (key) => {
      const denied = await aiConsentGate(deps, userId, req);
      if (denied) throw denied;
      return attempt(key);
    }, { source, now: () => deps.now().getTime() });
  } catch (err) {
    if (err instanceof Response) return err;
    throw err;
  }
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
  const maxTokens = num(body.max_tokens, 1, c.maxOutputTokens, c.defaultOutputTokens);
  if (maxTokens === null) return { ok: false, reason: "bad max_tokens" };
  // The guardrails (wave 3): `guard` names the surface (coach = Kiri, inCharacter = a scene character).
  const guard = parseGuard(body.guard);
  if (guard === "invalid") return { ok: false, reason: "bad guard" };
  return { ok: true, value: { model: body.model, messages: clean, temperature, max_tokens: Math.floor(maxTokens) }, guard };
}

/** M2: the micro-USD reserved before an llm-proxy call: the prompt at `charsPerToken`, plus the safety section when
 *  guarded, plus the whole `max_tokens` of output, plus one moderation call when guarded. Never below 1. */
export function proxyLlmReservation(messages: { content: string }[], maxTokens: number, guarded: boolean): { main: number; moderation: number } {
  const b = CONFIG.security.llmBudget;
  const chars = messages.reduce((n, m) => n + m.content.length, 0);
  const promptTokens = Math.ceil(chars / b.charsPerToken) + (guarded ? b.guardPromptTokens : 0);
  const main = Math.max(1, Math.ceil((promptTokens * b.promptMicroUsdPer1k + maxTokens * b.completionMicroUsdPer1k) / 1000));
  return { main, moderation: guarded && CONFIG.guardrails.moderation.enabled ? b.moderationMicroUsd : 0 };
}

/** What one OpenRouter reply says it cost: `usage.cost` (USD, asked for with `usage.include`), else priced from its
 *  token counts, else null (the reservation stands). */
export function replyUsage(data: unknown): { microUsd: number | null; promptTokens: number; completionTokens: number } {
  // deno-lint-ignore no-explicit-any
  const u = (data as any)?.usage;
  const promptTokens = Math.max(0, Number(u?.prompt_tokens) || 0);
  const completionTokens = Math.max(0, Number(u?.completion_tokens) || 0);
  const cost = u?.cost === undefined || u?.cost === null ? NaN : Number(u.cost);
  if (Number.isFinite(cost) && cost >= 0) return { microUsd: Math.round(cost * 1_000_000), promptTokens, completionTokens };
  const b = CONFIG.security.llmBudget;
  const priced = promptTokens + completionTokens > 0
    ? Math.ceil((promptTokens * b.promptMicroUsdPer1k + completionTokens * b.completionMicroUsdPer1k) / 1000)
    : null;
  return { microUsd: priced, promptTokens, completionTokens };
}

/** M2: reserves the call's estimate in the proxy's own ledger line; a Response when the sub-budget is spent or the
 *  ledger fails (fail closed), else null. */
async function reserveLlmSpend(deps: ProxyDeps, day: string, microUsd: number): Promise<Response | null> {
  if (!deps.reserveLlm) {
    console.error("llm: no LLM ledger wired");
    return fail(503, "rate limiter unavailable");
  }
  try {
    const cap = capFrom(deps, CONFIG.security.proxyCapSecrets.llmProxyMicroUsd, CONFIG.security.llmBudget.proxyDailyMicroUsd);
    return (await deps.reserveLlm(day, microUsd, cap)) ? null : dailyLimit();
  } catch (e) {
    console.error(`llm: ledger reservation failed: ${e instanceof Error ? e.message : String(e)}`);
    return fail(503, "rate limiter unavailable");
  }
}

/** Books the difference between the real cost and the reservation; a failed write is logged, never shown. */
async function settleLlmSpend(deps: ProxyDeps, day: string, delta: number, promptTokens: number, completionTokens: number): Promise<void> {
  if (!deps.settleLlm || (delta === 0 && promptTokens === 0 && completionTokens === 0)) return;
  try {
    await deps.settleLlm(day, delta, promptTokens, completionTokens);
  } catch (e) {
    console.error(`llm: ledger settle failed: ${e instanceof Error ? e.message : String(e)}`);
  }
}

/** The moderation call's usage, filled in by `moderate` (null cost: unknown, its reservation stands). */
type ModerationUsage = { ran: boolean; microUsd: number | null; promptTokens: number; completionTokens: number };

export async function handleLlm(req: Request, deps: ProxyDeps): Promise<Response> {
  const c = CONFIG.proxy.llm;
  const who = await begin(req, deps, ["POST"]);
  if (isResponse(who)) return who;
  const v = validateLlm(await readJson(req));
  if (!v.ok) return fail(400, v.reason);
  const denied = await aiConsentGate(deps, who.userId, req);
  if (denied) return denied;
  const limited = await rateLimit(deps, who.userId, "llm", c.limits);
  if (limited) return limited;
  const over = await budget(deps, "llm_calls", 1, capFrom(deps, CONFIG.security.proxyCapSecrets.llmGlobalCalls, c.globalDaily));
  if (over) return over;
  const keys = keyChain((n) => deps.secret(n), "OPENROUTER_API_KEY");
  if (!keys.length) return notConfigured("OPENROUTER_API_KEY");
  const clientMessages = v.value.messages as { role: string; content: string }[];
  const day = utcDay(deps.now());
  const reserved = proxyLlmReservation(clientMessages, v.value.max_tokens as number, v.guard !== null);
  const held = await reserveLlmSpend(deps, day, reserved.main + reserved.moderation);
  if (held) return held;
  const messages = v.guard ? guardMessages(clientMessages, v.guard) : clientMessages;
  // `usage.include` asks OpenRouter for the call's real cost, which is what the ledger books (M2).
  // Privacy policy §6: routed only to providers that neither keep nor train on the prompt (never client-set).
  const payload = withPrivacyRouting({ ...v.value, messages, usage: { include: true } }, learnerProvider("openai"));
  const body = JSON.stringify(payload);
  // Reliability layer: the standby key (OPENROUTER_API_KEY_STANDBY) answers when the primary is refused or down.
  let attempted = false;
  const result = await fetchWithLearnerConsent(req, deps, who.userId, "openrouter", keys, (k) => {
    attempted = true;
    return upstream(deps, c.url, {
      redirect: "error",
      method: "POST",
      headers: { authorization: `Bearer ${k}`, "content-type": "application/json" },
      body,
    }, c.timeoutMs);
  }, "llm-proxy");
  if (isResponse(result)) {
    // Withdrawal can block either the first send or a retry after a possibly billable timeout.
    if (!attempted) await settleLlmSpend(deps, day, -(reserved.main + reserved.moderation), 0, 0);
    return result;
  }
  const { res, key } = result;
  if (!res) return fail(504, "upstream unavailable"); // a timed-out call may still be billed: the reservation stands
  if (!res.ok) {
    await settleLlmSpend(deps, day, -(reserved.main + reserved.moderation), 0, 0); // a refused call is not billed
    return fail(mapStatus(res.status), "upstream error");
  }
  let content: unknown;
  let usage: ReturnType<typeof replyUsage>;
  try {
    const data = await res.json();
    content = data?.choices?.[0]?.message?.content;
    usage = replyUsage(data);
  } catch {
    return fail(502, "bad upstream reply");
  }
  const mod: ModerationUsage = { ran: false, microUsd: null, promptTokens: 0, completionTokens: 0 };
  const settle = () => {
    const main = usage.microUsd ?? reserved.main;
    const moderation = mod.ran ? (mod.microUsd ?? reserved.moderation) : 0;
    return settleLlmSpend(deps, day, main + moderation - (reserved.main + reserved.moderation),
      usage.promptTokens + mod.promptTokens, usage.completionTokens + mod.completionTokens);
  };
  if (typeof content !== "string") {
    await settle();
    return fail(502, "bad upstream reply");
  }
  // Only what the app reads: the first choice's text, in the OpenAI shape.
  if (!v.guard) {
    await settle();
    return jsonResponse({ choices: [{ message: { content } }] });
  }
  const withdrawn = await aiConsentGate(deps, who.userId, req);
  if (withdrawn) {
    await settle();
    return withdrawn;
  }
  const safety = await moderate(deps, key, latestLearnerMessage(clientMessages), content, mod);
  await settle();
  if (safety.action !== "allow") console.warn(`llm: guard ${v.guard} ${safety.action} (${safety.side}: ${safety.category})`);
  return jsonResponse({ choices: [{ message: { content: guardedContent(content, safety) } }], safety });
}

/** The moderation pass on one exchange (one classifier call). Fail-open per CONFIG: an unreadable or failed
 *  classification serves the reply marked unchecked (the safety section still applied); fail-closed withholds it.
 *  The call's usage is written into `usage` for the ledger (M2). */
async function moderate(deps: ProxyDeps, key: string, input: string, output: string, usage: ModerationUsage): Promise<SafetyVerdict> {
  const m = CONFIG.guardrails.moderation;
  if (!m.enabled) return decide(null);
  const failed = (): SafetyVerdict =>
    m.failOpen ? decide(null) : { ...decide(null), action: "block", category: "unchecked" };
  usage.ran = true;
  const res = await upstream(deps, CONFIG.proxy.llm.url, {
    redirect: "error",
    method: "POST",
    headers: { authorization: `Bearer ${key}`, "content-type": "application/json" },
    body: JSON.stringify(withPrivacyRouting({
      model: m.model,
      temperature: 0,
      max_tokens: m.maxTokens,
      messages: [
        { role: "system", content: moderationSystemPrompt() },
        { role: "user", content: moderationUserMessage(input, output) },
      ],
      usage: { include: true },
    }, learnerProvider("openai"))),
  }, m.timeoutMs);
  if (!res || !res.ok) {
    if (res) usage.microUsd = 0; // refused: not billed
    return failed();
  }
  try {
    const data = await res.json();
    const u = replyUsage(data);
    usage.microUsd = u.microUsd;
    usage.promptTokens = u.promptTokens;
    usage.completionTokens = u.completionTokens;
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
  const denied = await aiConsentGate(deps, who.userId, req);
  if (denied) return denied;
  const limited = await rateLimit(deps, who.userId, "tts", c.limits);
  if (limited) return limited;
  // C1: a character budget per account and for the whole service (ElevenLabs bills per character).
  const chars = (v.value.text as string).length;
  const globalChars = capFrom(deps, CONFIG.security.proxyCapSecrets.ttsGlobalChars, c.globalDailyChars);
  const over = await budgets(deps, [[`tts_chars:${who.userId}`, chars, c.userDailyChars], ["tts_chars", chars, globalChars]]);
  if (over) return over;
  const keys = keyChain((n) => deps.secret(n), "ELEVENLABS_API_KEY");
  if (!keys.length) return notConfigured("ELEVENLABS_API_KEY");
  const body = JSON.stringify(v.value);
  const result = await fetchWithLearnerConsent(req, deps, who.userId, "elevenlabs", keys, (k) => upstream(deps, `${c.baseUrl}/${v.voice}`, {
    redirect: "error",
    method: "POST",
    headers: { "xi-api-key": k, "content-type": "application/json", accept: "audio/mpeg" },
    body,
  }, c.timeoutMs), "tts-proxy");
  if (isResponse(result)) return result;
  const { res } = result;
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
  const denied = await aiConsentGate(deps, who.userId, req);
  if (denied) return denied;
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
  // C1: audio bytes per account, and calls and bytes for the whole service (Scribe bills per audio minute).
  const over = await budgets(deps, [
    [`stt_bytes:${who.userId}`, file.size, c.userDailyBytes], ["stt_calls", 1, c.globalDailyCalls], ["stt_bytes", file.size, c.globalDailyBytes],
  ]);
  if (over) return over;
  const keys = keyChain((n) => deps.secret(n), "ELEVENLABS_API_KEY");
  if (!keys.length) return notConfigured("ELEVENLABS_API_KEY");
  const out = new FormData();
  out.set("model_id", c.model); // the client never chooses the model
  if (language) out.set("language_code", language);
  out.set("file", file, "speech.m4a");
  const result = await fetchWithLearnerConsent(req, deps, who.userId, "elevenlabs", keys, (k) => upstream(deps, c.url, {
    method: "POST", redirect: "error", headers: { "xi-api-key": k }, body: out,
  }, c.timeoutMs), "stt-proxy");
  if (isResponse(result)) return result;
  const { res } = result;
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

/** M1: reserves the call's units in the YouTube quota ledger (kind `proxy`, Pacific quota day, inside the day's ceiling);
 *  a Response when the cap is reached or the ledger fails (fail closed), else null. */
async function reserveYouTubeUnits(deps: ProxyDeps, units: number, kindCap: number): Promise<Response | null> {
  if (!deps.reserveYouTube) {
    console.error("youtube: no quota ledger wired");
    return fail(503, "rate limiter unavailable");
  }
  try {
    const ceiling = CONFIG.quota.dailyUnits - CONFIG.quota.safetyMarginUnits;
    return (await deps.reserveYouTube(quotaDay(deps.now()), units, kindCap, ceiling)) ? null : dailyLimit();
  } catch (e) {
    console.error(`youtube: quota reservation failed: ${e instanceof Error ? e.message : String(e)}`);
    return fail(503, "rate limiter unavailable");
  }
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
  // M1: the units are booked in the same ledger ingest, refresh and search read, under the proxy's own cap.
  const reserved = await reserveYouTubeUnits(deps, isSearch ? CONFIG.quota.searchCost : CONFIG.quota.listCost, c.proxyKindCapUnits);
  if (reserved) return reserved;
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
  const over = await budget(deps, "news_calls", 1, c.globalDaily);
  if (over) return over;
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
  const videoId = v.query.get("videoId")!;
  const lang = v.query.get("lang")!;
  // FE-19 store mode: no caption text of a YouTube video that is not Okiri's own, cached or fetched.
  if (deps.allowsCaptions && await storeModeRefusal(videoId, { allowsCaptions: deps.allowsCaptions })) return fail(404, "store mode");
  // A transcript is the same for every learner: one fetch serves everyone for `cacheDays` (a hit spends no credit
  // and no allowance; it is a read, like the public pool endpoints).
  const cached = await readTranscriptCache(deps, v.endpoint, videoId, lang);
  if (cached) return cached;
  const limited = await rateLimit(deps, who.userId, "transcript", c.limits);
  if (limited) return limited;
  const key = deps.secret("SUPADATA_API_KEY")?.trim();
  if (!key) return notConfigured("SUPADATA_API_KEY");
  // C1/M1: every call spends Supadata credits from the shared day (`supadata_credits`, also used by the lessons'
  // clip checks); a translation costs per minute of video, so it is allowed only for short pool videos.
  let credits = 1;
  if (v.endpoint === "transcript/translate") {
    const secs = deps.videoSeconds ? await deps.videoSeconds(videoId) : null;
    if (secs === null || secs <= 0 || secs > c.translateMaxSeconds) return fail(400, "video not translatable");
    credits = Math.ceil(secs / 60) * c.translateCreditsPerMinute;
    const over = await budget(deps, `transcript_translate:${who.userId}`, 1, c.translateUserDaily);
    if (over) return over;
  }
  const over = await budget(deps, "supadata_credits", credits, capFrom(deps, CONFIG.security.proxyCapSecrets.supadataCredits, c.globalDailyCredits));
  if (over) return over;
  const res = await upstream(deps, `${c.baseUrl}/${v.endpoint}?${v.query}`, { method: "GET", headers: { "x-api-key": key, accept: "application/json" } }, c.timeoutMs);
  if (!res) return fail(504, "upstream unavailable");
  // 404 = the provider answered: this video has no such captions (the app treats it as "no captions").
  if (res.status === 404) {
    await writeTranscriptCache(deps, v.endpoint, videoId, lang, 404, "");
    return fail(404, "no captions");
  }
  if (!res.ok) return fail(mapStatus(res.status), "upstream error");
  await bookSupadataCredits(deps, credits);
  const text = await res.text();
  await writeTranscriptCache(deps, v.endpoint, videoId, lang, 200, text);
  return transcriptReply(text);
}

function transcriptReply(text: string): Response {
  return new Response(text, { status: 200, headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS } });
}

/** A fresh cached answer (200 within `cacheDays`, 404 within `negativeCacheDays`), or null. A failing cache is a miss. */
async function readTranscriptCache(deps: ProxyDeps, endpoint: string, videoId: string, lang: string): Promise<Response | null> {
  if (!deps.transcriptCacheGet) return null;
  const c = CONFIG.proxy.transcript;
  try {
    const hit = await deps.transcriptCacheGet(endpoint, videoId, lang);
    if (!hit) return null;
    const ageDays = (deps.now().getTime() - new Date(hit.fetchedAt).getTime()) / 86_400_000;
    if (!(ageDays >= 0) || ageDays >= (hit.status === 404 ? c.negativeCacheDays : c.cacheDays)) return null;
    if (hit.status === 404) return fail(404, "no captions");
    return hit.status === 200 && hit.body ? transcriptReply(hit.body) : null;
  } catch (e) {
    console.error(`transcript: cache read failed: ${e instanceof Error ? e.message : String(e)}`);
    return null;
  }
}

async function writeTranscriptCache(deps: ProxyDeps, endpoint: string, videoId: string, lang: string, status: 200 | 404, body: string): Promise<void> {
  if (!deps.transcriptCachePut || body.length > CONFIG.proxy.transcript.maxCachedBytes) return;
  try {
    await deps.transcriptCachePut(endpoint, videoId, lang, status, body);
  } catch (e) {
    console.error(`transcript: cache write failed: ${e instanceof Error ? e.message : String(e)}`);
  }
}

/** M1: Supadata credits the proxy spent, in `quota_ledger` (kind `proxy`), where enrich counts the day's spend. */
async function bookSupadataCredits(deps: ProxyDeps, credits: number): Promise<void> {
  if (!deps.bookSupadata) return;
  try {
    await deps.bookSupadata(utcDay(deps.now()), credits);
  } catch (e) {
    console.error(`transcript: ledger booking failed: ${e instanceof Error ? e.message : String(e)}`);
  }
}

// ---------------------------------------------------------------------------
// gemini-live-token — mints a short-lived, single-use Gemini Live ephemeral token locked to one model.
// Secret: GEMINI_API_KEY (never returned). Optional secret GEMINI_LIVE_MODELS (comma list) replaces the allow-list.

export function allowedLiveModels(secret: string | undefined): string[] {
  const list = (secret ?? "").split(",").map((s) => s.trim().replace(/^models\//, "")).filter(Boolean);
  return list.length > 0 ? list : [...CONFIG.proxy.geminiLive.allowedModels];
}

export async function handleGeminiLiveToken(req: Request, deps: ProxyDeps, c = CONFIG.proxy.geminiLive): Promise<Response> {
  const who = await begin(req, deps, ["POST"]);
  if (isResponse(who)) return who;
  if (!c.enabled) return fail(403, "live sessions unavailable");
  const denied = await aiConsentGate(deps, who.userId, req);
  if (denied) return denied;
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
    redirect: "error",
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
