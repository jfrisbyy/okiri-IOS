// Routed text-to-speech and the shared audio cache (wave 5, task #41): the key the device and the server agree on, the
// tiers and their models, the cache path (a hit spends no characters), the plan checks, the per-tier kill switch, and
// the legacy request left untouched. Synthetic text only ("abc", "xé"); no target-language content.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { APP_STORE_CONFIG, CONFIG, TTS_ROUTING_CONFIG } from "../_shared/config.ts";
import {
  handleTtsRouted, modelFor, normalizeTtsText, premiumDailyChars, sharedLineKey, validateRoutedTts,
} from "../_shared/tts_routing.ts";
import type { TtsRoutingDeps } from "../_shared/tts_routing.ts";
import { budgetStub } from "./support/budget_stub.ts";

const F = CONFIG.proxy.tts.allowedVoices[0];
const M = CONFIG.proxy.tts.allowedVoices[1];
const DAY = "2026-03-01";

function harness(opts: { user?: string | null; plan?: string; planThrows?: boolean; noPlan?: boolean; secrets?: Record<string, string>;
  cache?: Map<string, Uint8Array>; cacheThrows?: boolean; upstream?: number | "throw" } = {}) {
  const calls: { url: string; body: Record<string, unknown> }[] = [];
  const cache = opts.cache ?? new Map<string, Uint8Array>();
  const b = budgetStub();
  const deps: TtsRoutingDeps = {
    userId: () => Promise.resolve(opts.user === undefined ? "user-1" : opts.user),
    aiConsent: () => Promise.resolve(true),
    consume: () => Promise.resolve(true),
    secret: (n) => ({ ELEVENLABS_API_KEY: "xi-SECRET", ...(opts.secrets ?? {}) } as Record<string, string>)[n],
    fetch: ((url: string, init: RequestInit) => {
      calls.push({ url: String(url), body: JSON.parse(String(init.body)) });
      if (opts.upstream === "throw") return Promise.reject(new Error("net"));
      const status = opts.upstream ?? 200;
      return Promise.resolve(new Response(status === 200 ? new Uint8Array([7, 8, 9]) : null, { status }));
    }) as typeof fetch,
    now: () => new Date("2026-03-01T10:20:30Z"),
    ...b.deps,
    ttsCacheGet: (path) => opts.cacheThrows ? Promise.reject(new Error("storage down")) : Promise.resolve(cache.get(path) ?? null),
    planOf: opts.noPlan ? undefined : (() => opts.planThrows ? Promise.reject(new Error("db")) : Promise.resolve(opts.plan ?? "beta")),
  };
  return { deps, calls, cache, counters: b.counters };
}
const post = (body: unknown) => new Request("https://x/fn", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) });

Deno.test("per-learner and all legacy voices require live consent before billing or a provider call", async () => {
  const h = harness({ plan: "max" });
  h.deps.aiConsent = () => Promise.resolve(false);
  const body = { text: "synthetic", voice_id: F, lang: "fr" };
  for (const tier of ["standard", "premium"]) {
    const denied = await handleTtsRouted(post({ ...body, tier }), h.deps);
    assertEquals(denied.status, 403);
    assertEquals((await denied.json()).error, "consent_required");
  }
  assertEquals((await handleTtsRouted(post(body), h.deps)).status, 403);
  const legacy = post(body);
  legacy.headers.set(APP_STORE_CONFIG.aiConsent.learnerContentHeader, "1");
  assertEquals((await handleTtsRouted(legacy, h.deps)).status, 403);
  assertEquals(h.calls, []);
  assertEquals(h.counters.size, 0);
  delete h.deps.aiConsent;
  assertEquals((await handleTtsRouted(post({ ...body, tier: "standard" }), h.deps)).status, 503);
  assertEquals(h.calls, []);
  assertEquals((await handleTtsRouted(post({ ...body, tier: "shared" }), h.deps)).status, 503);
});

Deno.test("learner text cannot be written to the shared voice cache, even with processing consent", async () => {
  const h = harness();
  const request = post({ text: "synthetic", voice_id: F, lang: "fr", tier: "shared" });
  request.headers.set(APP_STORE_CONFIG.aiConsent.learnerContentHeader, "1");
  assertEquals((await handleTtsRouted(request, h.deps)).status, 400);
  assertEquals(h.calls, []);
  assertEquals(h.cache.size, 0);
});

Deno.test("key: normalisation and SHA-256 match the device's SharedLineKey fixtures (fr and xx)", async () => {
  assertEquals(normalizeTtsText("  ab cd\n?  "), "ab cd ?");
  assertEquals(normalizeTtsText("abc\t\tdef "), "abc def");
  assertEquals(normalizeTtsText("xé"), "xé");
  assertEquals(normalizeTtsText("  ﻿ "), "");
  // The same four cases are pinned in ios/OkiriTests/VoiceRoutingTests.swift.
  const cases: [string, string, string, string][] = [
    ["fr", F, "abc", "89f526d251c58110cb2c46b8ac0038216b816e90db9e922928e13947ad63a166"],
    ["fr", F, "ab cd ?", "fab90061b19f2fb0be2d99ea36449af34508600d4474c5415a858dfd86c973ac"],
    ["xx", M, "abc def", "646b6aeeb7a85a618a5edc0a410f079141b2445a74d0d4d8e1e8a7b416407b58"],
    ["xx", F, "xé", "dabf115cbb9e5ea1dae742d897d0890f744bd4d45c8a67a4ca98c0b4abcb1917"],
  ];
  for (const [lang, voice, text, hex] of cases) {
    const key = await sharedLineKey(lang, voice, text);
    assertEquals(key.hash, hex, `${lang} ${text}`);
    assertEquals(key.path, `${TTS_ROUTING_CONFIG.cacheVersion}/${lang}/${voice}/${hex}.mp3`);
  }
});

Deno.test("models: cheap for per-learner text where it speaks the language, quality for shared and premium, wide elsewhere", () => {
  const m = TTS_ROUTING_CONFIG.models;
  assertEquals(modelFor("standard", "fr"), m.cheap);
  assertEquals(modelFor("shared", "fr"), m.quality);
  assertEquals(modelFor("premium", "fr"), m.quality);
  assertEquals(modelFor("standard", "xx"), m.wide);
  assertEquals(modelFor("shared", "xx"), m.wide);
  assertEquals(modelFor("standard", "hu"), m.cheap);
  assertEquals(modelFor("shared", "hu"), m.wide);
});

Deno.test("validation: tier, language, then the legacy text/voice/settings checks", () => {
  const ok = validateRoutedTts({ text: " abc ", voice_id: F, lang: "FR", tier: "shared" });
  assert(ok.ok);
  if (ok.ok) {
    assertEquals(ok.value.lang, "fr");
    assertEquals(ok.value.text, "abc");
    assertEquals(ok.value.upstream.model_id, TTS_ROUTING_CONFIG.models.quality);
  }
  for (const body of [
    { text: "abc", voice_id: F, lang: "fr", tier: "luxury" },
    { text: "abc", voice_id: F, lang: "fr-FR", tier: "shared" },
    { text: "abc", voice_id: F, tier: "shared" },
    { text: "abc", voice_id: "someone-else", lang: "fr", tier: "shared" },
    { text: "  ", voice_id: F, lang: "fr", tier: "shared" },
    { text: "a".repeat(CONFIG.proxy.tts.maxTextChars + 1), voice_id: F, lang: "fr", tier: "standard" },
    { text: "abc", voice_id: F, lang: "fr", tier: "shared", voice_settings: { stability: 3 } },
  ]) assertEquals(validateRoutedTts(body).ok, false, JSON.stringify(body).slice(0, 80));
});

Deno.test("shared: a consented miss is private, an already published line remains playable without consent", async () => {
  const h = harness();
  const first = await handleTtsRouted(post({ text: "abc", voice_id: F, lang: "fr", tier: "shared" }), h.deps);
  assertEquals(first.status, 200);
  assertEquals(first.headers.get("x-okiri-tts"), "generated");
  assertEquals(first.headers.get("content-type"), "audio/mpeg");
  assertEquals(h.calls.length, 1);
  assertEquals(h.calls[0].body.model_id, TTS_ROUTING_CONFIG.models.quality);
  assertEquals(h.calls[0].body.text, "abc");
  const { path } = await sharedLineKey("fr", F, "abc");
  assertEquals(h.cache.size, 0, "a client-supplied tier cannot authorize publication");
  assertEquals(h.counters.get(`tts_chars_shared|${DAY}`), 3);
  assertEquals(h.counters.get(`tts_chars:user-1|${DAY}`), 3);

  // Another learner (a free plan: shared lines need none), the same text with other spacing: a hit.
  const other = harness({ user: "user-2", plan: "free", cache: h.cache });
  other.deps.aiConsent = () => Promise.resolve(false);
  assertEquals((await handleTtsRouted(post({ text: "abc", voice_id: F, lang: "fr", tier: "shared" }), other.deps)).status, 403);
  other.cache.set(path, new Uint8Array([7, 8, 9]));
  const second = await handleTtsRouted(post({ text: "  abc\n", voice_id: F, lang: "fr", tier: "shared" }), other.deps);
  assertEquals(second.status, 200);
  assertEquals(second.headers.get("x-okiri-tts"), "hit");
  assertEquals(new Uint8Array(await second.arrayBuffer()), new Uint8Array([7, 8, 9]));
  assertEquals(other.calls.length, 0);
  assertEquals(other.counters.size, 0);
});

Deno.test("shared: an unavailable storage lookup requires consent before voicing a private miss", async () => {
  const h = harness({ cacheThrows: true });
  const res = await handleTtsRouted(post({ text: "abc", voice_id: F, lang: "xx", tier: "shared" }), h.deps);
  assertEquals(res.status, 200);
  assertEquals(res.headers.get("x-okiri-tts"), "generated");
  assertEquals(h.calls[0].body.model_id, TTS_ROUTING_CONFIG.models.wide);
  assertEquals(h.cache.size, 0);
});

Deno.test("standard: the cheap model, never stored, paid plans only", async () => {
  const h = harness({ plan: "plus" });
  const res = await handleTtsRouted(post({ text: "abc def", voice_id: M, lang: "fr", tier: "standard" }), h.deps);
  assertEquals(res.status, 200);
  assertEquals(res.headers.get("x-okiri-tts"), "standard");
  assertEquals(h.calls[0].body.model_id, TTS_ROUTING_CONFIG.models.cheap);
  assertEquals(h.cache.size, 0);
  assertEquals(h.counters.get(`tts_chars_standard|${DAY}`), 7);
  for (const opts of [{ plan: "free" }, { plan: "mystery" }, { planThrows: true }, { noPlan: true }]) {
    const g = harness(opts);
    const r = await handleTtsRouted(post({ text: "abc", voice_id: M, lang: "fr", tier: "standard" }), g.deps);
    assertEquals(r.status, 403, JSON.stringify(opts));
    assertEquals(g.calls.length, 0);
  }
});

Deno.test("premium: Max (and the owner) only, within the premium voice allowance per account", async () => {
  assertEquals(premiumDailyChars("max"), 3 * TTS_ROUTING_CONFIG.charsPerVoiceMinute);
  assertEquals(premiumDailyChars("beta"), 0);
  assertEquals(premiumDailyChars("plus"), 0);
  const denied = harness({ plan: "beta" });
  assertEquals((await handleTtsRouted(post({ text: "abc", voice_id: F, lang: "fr", tier: "premium" }), denied.deps)).status, 403);
  const h = harness({ plan: "max" });
  const ok = await handleTtsRouted(post({ text: "abc", voice_id: F, lang: "fr", tier: "premium" }), h.deps);
  assertEquals(ok.status, 200);
  assertEquals(ok.headers.get("x-okiri-tts"), "premium");
  assertEquals(h.calls[0].body.model_id, TTS_ROUTING_CONFIG.models.quality);
  assertEquals(h.counters.get(`tts_premium_chars:user-1|${DAY}`), 3);
  // The allowance runs out (1,080 characters a day on Max).
  h.counters.set(`tts_premium_chars:user-1|${DAY}`, premiumDailyChars("max") - 2);
  assertEquals((await handleTtsRouted(post({ text: "abc", voice_id: F, lang: "fr", tier: "premium" }), h.deps)).status, 429);
});

Deno.test("kill switch: a tier's cap secret at 0 turns that tier off; a stored line is still served", async () => {
  const cache = new Map<string, Uint8Array>();
  const { path } = await sharedLineKey("fr", F, "abc");
  cache.set(path, new Uint8Array([1]));
  const off = { TTS_SHARED_DAILY_CHARS: "0", TTS_STANDARD_DAILY_CHARS: "0" };
  const h = harness({ secrets: off, cache, plan: "plus" });
  assertEquals((await handleTtsRouted(post({ text: "abc", voice_id: F, lang: "fr", tier: "shared" }), h.deps)).status, 200);
  assertEquals((await handleTtsRouted(post({ text: "abd", voice_id: F, lang: "fr", tier: "shared" }), h.deps)).status, 429);
  assertEquals((await handleTtsRouted(post({ text: "abc", voice_id: F, lang: "fr", tier: "standard" }), h.deps)).status, 429);
  assertEquals(h.calls.length, 0);
  // The whole-service cap (TTS_GLOBAL_DAILY_CHARS) still bounds every tier.
  const g = harness({ secrets: { TTS_GLOBAL_DAILY_CHARS: "0" } });
  assertEquals((await handleTtsRouted(post({ text: "abd", voice_id: F, lang: "fr", tier: "shared" }), g.deps)).status, 429);
});

Deno.test("routed requests: signed out 401, bad body 400, upstream errors mapped, no key 503, no secret in replies", async () => {
  assertEquals((await handleTtsRouted(post({ text: "abc", voice_id: F, lang: "fr", tier: "shared" }), harness({ user: null }).deps)).status, 401);
  assertEquals((await handleTtsRouted(post({ text: "abc", voice_id: F, lang: "fr", tier: "nope" }), harness().deps)).status, 400);
  assertEquals((await handleTtsRouted(post({ text: "abc", voice_id: F, lang: "fr", tier: "shared" }), harness({ upstream: "throw" }).deps)).status, 504);
  assertEquals((await handleTtsRouted(post({ text: "abc", voice_id: F, lang: "fr", tier: "shared" }), harness({ upstream: 401 }).deps)).status, 502);
  const noKey = harness();
  noKey.deps.secret = () => undefined;
  const r = await handleTtsRouted(post({ text: "abc", voice_id: F, lang: "fr", tier: "shared" }), noKey.deps);
  assertEquals(r.status, 503);
  assert(!(await r.text()).includes("xi-SECRET"));
});

Deno.test("legacy: a body without `tier` runs the old handler unchanged (model_id honoured, nothing stored)", async () => {
  const h = harness();
  const res = await handleTtsRouted(post({ text: " abc ", voice_id: F, model_id: "eleven_multilingual_v2" }), h.deps);
  assertEquals(res.status, 200);
  assertEquals(res.headers.get("x-okiri-tts"), null);
  assertEquals(h.calls[0].body.model_id, "eleven_multilingual_v2");
  assertEquals(h.cache.size, 0);
  const options = await handleTtsRouted(new Request("https://x/fn", { method: "OPTIONS" }), h.deps);
  assertEquals(options.status, 204);
});

Deno.test("device and server agree: cache version, bucket, text cap, tiers (Tuning MARK \"Text-to-speech routing\")", () => {
  const tuning = Deno.readTextFileSync(new URL("../../../../ios/Okiri/Services/Tuning.swift", import.meta.url));
  const str = (name: string) => new RegExp(`static let ${name}: String = "([^"]*)"`).exec(tuning)?.[1];
  assertEquals(str("ttsSharedCacheVersion"), TTS_ROUTING_CONFIG.cacheVersion);
  assertEquals(str("ttsSharedCacheBucket"), TTS_ROUTING_CONFIG.bucket);
  const cap = /static let ttsCloudMaxChars: Int = ([0-9_]+)/.exec(tuning)?.[1];
  assertEquals(Number(cap?.replaceAll("_", "")), CONFIG.proxy.tts.maxTextChars);
  for (const tier of TTS_ROUTING_CONFIG.tiers) assert(tuning.includes(`"${tier}"`), `the device names tier ${tier}`);
});

Deno.test("standard: the per-account daily allowance runs out (429), then the device voice takes over", async () => {
  const h = harness({ plan: "plus" });
  h.counters.set(`tts_standard_chars:user-1|${DAY}`, TTS_ROUTING_CONFIG.standardUserDailyChars - 2);
  assertEquals((await handleTtsRouted(post({ text: "abc", voice_id: M, lang: "fr", tier: "standard" }), h.deps)).status, 429);
  assertEquals(h.calls.length, 0);
  const tuning = Deno.readTextFileSync(new URL("../../../../ios/Okiri/Services/Tuning.swift", import.meta.url));
  const n = /static let ttsStandardUserDailyChars: Int = ([0-9_]+)/.exec(tuning)?.[1];
  assertEquals(Number(n?.replaceAll("_", "")), TTS_ROUTING_CONFIG.standardUserDailyChars);
  const per = /static let ttsCharsPerVoiceMinute: Double = ([0-9_.]+)/.exec(tuning)?.[1];
  assertEquals(Number(per), TTS_ROUTING_CONFIG.charsPerVoiceMinute);
});
