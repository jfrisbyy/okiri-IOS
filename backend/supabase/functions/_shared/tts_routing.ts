// tts_routing.ts — routed text-to-speech and the shared audio cache (wave 5, task #41; docs/tts-routing.md).
// Pure: no Deno or npm imports, so the unit tests import it with fakes; tts_routing_runtime.ts wires Storage and the
// entitlement read.
//
// The device decides where a line is voiced (`VoiceRouter`: the phone's own voice for most taps, a stored shared line
// for fixed content, the cheap cloud model for per-learner sentences, the quality model only for premium Kiri). It
// reads stored lines straight from the public bucket; it calls tts-proxy with a `tier` only to voice something:
//
//   POST /functions/v1/tts-proxy  {text, voice_id, lang, tier: "shared"|"standard"|"premium", voice_settings?}
//     shared    the line is looked up in Storage by its key; a hit is returned (no characters spent); a miss is voiced
//               privately with the quality model only after a current AI grant
//     standard  per-learner text on the cheap model, never stored; a paid plan only
//     premium   per-learner text on the quality model, never stored; only a plan with premium voice minutes (Max)
//   → 200 audio/mpeg with `x-okiri-tts: hit|generated|standard|premium`; 400 bad request; 401 signed out; 403 the plan
//     does not include the tier; 429 rate or character budget; 503 not configured / limiter down; 502/504 upstream.
//
// A request without `tier` is the legacy one (the build before this) and runs `handleTts` unchanged.
//
// The key is the SHA-256 of "okiri-tts-v1\n<lang>\n<voice>\n<normalised text>", the path
// "<cacheVersion>/<lang>/<voice>/<hex>.mp3": the same text in the same voice is one object, whoever asked first, and
// the device computes the same path (`SharedLineKey`, Swift). A client cannot prove a line is public.
// The proxy reads existing public objects, but has no write path to the bucket.

import { aiConsentGate, type AiConsentPort, carriesLearnerContent } from "./ai_consent.ts";
import { CONFIG, MONETIZATION_CONFIG, TTS_ROUTING_CONFIG } from "./config.ts";
import { budget, capFrom, fetchWithLearnerConsent, handleTts, jsonResponse, mapStatus, rateLimit, validateTts } from "./proxy.ts";
import type { ProxyDeps } from "./proxy.ts";
import { keyChain } from "./reliability.ts";

export type TtsTier = "shared" | "standard" | "premium";

export interface TtsRoutingDeps extends ProxyDeps, AiConsentPort {
  /** A stored shared line (bytes) or null when there is none. Throws on a Storage failure (read as a miss). */
  ttsCacheGet?(path: string): Promise<Uint8Array | null>;
  /** The caller's plan (`entitlement_plan`); "free" when unknown. Absent: every routed tier but `shared` is refused. */
  planOf?(userId: string): Promise<string>;
}

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info",
  "access-control-allow-methods": "GET, POST, OPTIONS",
};

/** Whitespace the key folds to one space (an explicit list, so Swift and TypeScript agree code point for code point). */
const SPACES = new Set<number>([
  0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x20, 0x85, 0xa0, 0x1680,
  0x2000, 0x2001, 0x2002, 0x2003, 0x2004, 0x2005, 0x2006, 0x2007, 0x2008, 0x2009, 0x200a,
  0x2028, 0x2029, 0x202f, 0x205f, 0x3000, 0xfeff,
]);

/** The text a line is keyed and voiced by: NFC, every whitespace run one space, trimmed. */
export function normalizeTtsText(text: string): string {
  let out = "";
  let pendingSpace = false;
  for (const ch of text.normalize("NFC")) {
    if (SPACES.has(ch.codePointAt(0)!)) {
      pendingSpace = out.length > 0;
      continue;
    }
    if (pendingSpace) out += " ";
    pendingSpace = false;
    out += ch;
  }
  return out;
}

/** The model a tier speaks `lang` with (the cheap one where it has the language; the wide one where nothing else does). */
export function modelFor(tier: TtsTier, lang: string, cfg = TTS_ROUTING_CONFIG): string {
  if (tier === "standard" && cfg.cheapModelLanguages.includes(lang)) return cfg.models.cheap;
  return cfg.qualityModelLanguages.includes(lang) ? cfg.models.quality : cfg.models.wide;
}

async function sha256Hex(input: string): Promise<string> {
  const digest = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(input));
  return Array.from(new Uint8Array(digest), (b) => b.toString(16).padStart(2, "0")).join("");
}

/** The shared line's key and Storage path. `text` must already be normalised. */
export async function sharedLineKey(lang: string, voice: string, text: string, cfg = TTS_ROUTING_CONFIG): Promise<{ hash: string; path: string }> {
  const hash = await sha256Hex(`okiri-tts-v1\n${lang}\n${voice}\n${text}`);
  return { hash, path: `${cfg.cacheVersion}/${lang}/${voice}/${hash}.mp3` };
}

export type RoutedTtsRequest = {
  tier: TtsTier;
  lang: string;
  voice: string;
  text: string;
  /** The ElevenLabs body: text, model_id, voice_settings. */
  upstream: Record<string, unknown>;
};

/** Validates a routed body (one with `tier`): the tier, the language, then the legacy checks on text, voice and settings. */
export function validateRoutedTts(body: Record<string, unknown> | null): { ok: true; value: RoutedTtsRequest } | { ok: false; reason: string } {
  if (!body) return { ok: false, reason: "body must be JSON" };
  const tier = body.tier;
  if (typeof tier !== "string" || !TTS_ROUTING_CONFIG.tiers.includes(tier)) return { ok: false, reason: "tier not allowed" };
  const lang = typeof body.lang === "string" ? body.lang.trim().toLowerCase() : "";
  if (!TTS_ROUTING_CONFIG.languagePattern.test(lang)) return { ok: false, reason: "bad lang" };
  const text = typeof body.text === "string" ? normalizeTtsText(body.text) : "";
  const legacy = validateTts({ text, voice_id: body.voice_id, model_id: CONFIG.proxy.tts.allowedModels[0], voice_settings: body.voice_settings });
  if (!legacy.ok) return legacy;
  const model = modelFor(tier as TtsTier, lang);
  return { ok: true, value: { tier: tier as TtsTier, lang, voice: legacy.voice, text, upstream: { ...legacy.value, model_id: model } } };
}

function fail(status: number, error: string, extra: Record<string, string> = {}): Response {
  return jsonResponse({ error }, status, extra);
}

function audioReply(audio: Uint8Array | ArrayBuffer, source: string): Response {
  return new Response(audio as BodyInit, {
    status: 200,
    headers: { "content-type": "audio/mpeg", "cache-control": "no-store", "x-okiri-tts": source, ...CORS },
  });
}

async function readBody(req: Request): Promise<Record<string, unknown> | null> {
  try {
    const body = await req.json();
    return body && typeof body === "object" && !Array.isArray(body) ? body as Record<string, unknown> : null;
  } catch {
    return null;
  }
}

/** Daily premium-voice characters the plan includes (Max: 3 minutes ≈ 1,080 characters), 0 when none. */
export function premiumDailyChars(plan: string): number {
  const minutes = MONETIZATION_CONFIG.allowances[plan]?.premiumVoiceMinutes ?? 0;
  return Math.max(0, Math.floor(minutes * TTS_ROUTING_CONFIG.charsPerVoiceMinute));
}

/** The plan check for a per-learner tier: null when allowed, else the 403 to send. */
async function planGate(deps: TtsRoutingDeps, userId: string, tier: TtsTier): Promise<{ plan: string } | Response> {
  if (tier === "shared") return { plan: "" };
  if (!deps.planOf) return fail(403, "plan");
  let plan: string;
  try {
    plan = await deps.planOf(userId);
  } catch (e) {
    console.error(`tts: plan read failed: ${e instanceof Error ? e.message : String(e)}`);
    return fail(403, "plan"); // never grant on an error
  }
  if (tier === "standard" && TTS_ROUTING_CONFIG.standardNeedsPaidPlan && (plan === "free" || !(plan in MONETIZATION_CONFIG.allowances))) {
    return fail(403, "plan");
  }
  if (tier === "premium" && premiumDailyChars(plan) <= 0) return fail(403, "plan");
  return { plan };
}

/** tts-proxy's entry point: a body with `tier` is routed here; anything else is the legacy handler, untouched. */
export async function handleTtsRouted(req: Request, deps: TtsRoutingDeps): Promise<Response> {
  if (req.method !== "POST") return handleTts(req, deps);
  const body = await readBody(req.clone());
  if (!body || !("tier" in body)) return handleTts(req, deps);
  return routed(body, req, deps);
}

async function routed(body: Record<string, unknown>, req: Request, deps: TtsRoutingDeps): Promise<Response> {
  const c = CONFIG.proxy.tts;
  const userId = await deps.userId(req);
  if (!userId) return fail(401, "sign in required");
  const v = validateRoutedTts(body);
  if (!v.ok) return fail(400, v.reason);
  const r = v.value;
  if (r.tier === "shared") {
    if (carriesLearnerContent(req)) return fail(400, "personal text cannot be shared");
  } else {
    const denied = await aiConsentGate(deps, userId, req);
    if (denied) return denied;
  }
  const limited = await rateLimit(deps, userId, "tts", c.limits);
  if (limited) return limited;

  // A stored shared line costs no characters: answer it before any budget.
  const key = r.tier === "shared" ? await sharedLineKey(r.lang, r.voice, r.text) : null;
  if (key && deps.ttsCacheGet) {
    try {
      const hit = await deps.ttsCacheGet(key.path);
      if (hit && hit.byteLength > 0) return audioReply(hit, "hit");
    } catch (e) {
      console.error(`tts: cache read failed: ${e instanceof Error ? e.message : String(e)}`);
    }
  }

  if (key) {
    // Unlike a cache hit, a miss sends arbitrary client text to an external service.
    const denied = await aiConsentGate(deps, userId, req);
    if (denied) return denied;
  }
  const gate = await planGate(deps, userId, r.tier);
  if (gate instanceof Response) return gate;

  // Character budgets: the account's and the service's (shared with the legacy path), then the tier's own global cap
  // (its secret replaces it; "0" switches the tier off), then the premium allowance per account.
  const chars = r.text.length;
  const globalChars = capFrom(deps, CONFIG.security.proxyCapSecrets.ttsGlobalChars, c.globalDailyChars);
  const tierCap = capFrom(deps, TTS_ROUTING_CONFIG.capSecrets[r.tier], TTS_ROUTING_CONFIG.globalDailyChars[r.tier]);
  const list: [string, number, number][] = [
    [`tts_chars:${userId}`, chars, c.userDailyChars],
    ["tts_chars", chars, globalChars],
    [`tts_chars_${r.tier}`, chars, tierCap],
  ];
  if (r.tier === "standard") list.push([`tts_standard_chars:${userId}`, chars, TTS_ROUTING_CONFIG.standardUserDailyChars]);
  if (r.tier === "premium") list.push([`tts_premium_chars:${userId}`, chars, premiumDailyChars(gate.plan)]);
  for (const [kind, amount, cap] of list) {
    const over = await budget(deps, kind, amount, cap);
    if (over) return over;
  }

  const keys = keyChain((n) => deps.secret(n), "ELEVENLABS_API_KEY");
  if (!keys.length) {
    console.error("missing secret ELEVENLABS_API_KEY");
    return fail(503, "service not configured");
  }
  const upstreamBody = JSON.stringify(r.upstream);
  // Reliability layer: ELEVENLABS_API_KEY_STANDBY answers when the primary key is refused or down.
  const result = await fetchWithLearnerConsent(req, deps, userId, "elevenlabs", keys, async (k) => {
    try {
      return await deps.fetch(`${c.baseUrl}/${r.voice}`, {
        method: "POST",
        redirect: "error",
        headers: { "xi-api-key": k, "content-type": "application/json", accept: "audio/mpeg" },
        body: upstreamBody,
        signal: AbortSignal.timeout(c.timeoutMs),
      });
    } catch {
      return null;
    }
  }, "tts-proxy");
  if (result instanceof Response) return result;
  const { res } = result;
  if (!res) return fail(504, "upstream unavailable");
  if (!res.ok) return fail(mapStatus(res.status), "upstream error");
  const audio = new Uint8Array(await res.arrayBuffer());
  if (audio.byteLength === 0) return fail(502, "empty audio");

  return audioReply(audio, key ? "generated" : r.tier);
}
