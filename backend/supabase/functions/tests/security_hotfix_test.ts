// The security hotfix (wave 4; docs/security-audit-2026-12-08.md "Fix before beta"):
//   C1/M1  global daily caps per provider, tighter per-user caps, the TTS character budget, Supadata translate off
//          and credits capped, YouTube units and Supadata credits booked in the shared ledgers;
//   M2     the LLM budget as a real ceiling (reserve before, book the real cost after; llm-proxy's own sub-budget);
//   H3     guests reuse lessons only (no LLM, no Supadata); signed-in generation is capped per learner;
//   H4     a lesson outcome needs a signed-in learner and counts once per learner;
//   H5     news demand cannot steer shared news to an arbitrary domain;
//   0020   the repo mirror of the live hardening, plus the new SQL, additive and idempotent.
// Language-keyed tests run for French and the synthetic "xx". Deterministic stubs only.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { handleLlm, handleNews, handleStt, handleTranscript, handleTts, handleYouTube, proxyLlmReservation, replyUsage } from "../_shared/proxy.ts";
import type { ProxyDeps } from "../_shared/proxy.ts";
import { MeteredLlm, BudgetExceeded } from "../_shared/metered_llm.ts";
import { OpenRouterClient, parseCompletion } from "../_shared/llm.ts";
import type { LlmClient, LlmRequest, LlmResponse } from "../_shared/llm.ts";
import { MemoryCaps, MemoryOriginals } from "../_shared/originals_memory.ts";
import { getItem, MemoryOutcomeVotes, recordUserOutcome, runStarterSet } from "../_shared/lesson_library.ts";
import type { GetRequest, ItemOutcome, LearnerContext, LessonNeed } from "../_shared/lesson_contract.ts";
import { emptyStats } from "../_shared/lesson_quality.ts";
import { eligibleOutlets, filterOutletDemand, mayRecordNewsDemand } from "../_shared/news_guard.ts";
import { planNewsSearches } from "../_shared/news_ingest.ts";
import { budgetStub } from "./support/budget_stub.ts";
import type { BudgetStub } from "./support/budget_stub.ts";
import { fixtureItem, harness as lessonHarness, LESSON_NOW, SOURCE_TEXT } from "./support/lesson_stub.ts";
import conceptBriefs from "../_shared/concept_briefs.json" with { type: "json" };

/** A concept id the language's course map has (generation refuses ids outside the map); any slug for "xx". */
function mappedId(language: string, i: number): string {
  const ids = Object.keys((conceptBriefs as { languages: Record<string, Record<string, unknown>> }).languages[language] ?? {});
  return ids.length ? ids[i % ids.length] : `concept-${i}`;
}

const LANGS = ["fr", "xx"];
const NOW = new Date("2026-12-08T10:20:30Z");
const DAY = "2026-12-08";
const VOICE = CONFIG.proxy.tts.allowedVoices[0];
const llmBody = { model: CONFIG.proxy.llm.allowedModels[0], messages: [{ role: "user", content: "hi" }], temperature: 0.3 };

// ---------------------------------------------------------------------------
// Proxy harness: per-user allowances always pass, so only the daily budgets decide.

type Upstream = { status: number; body?: BodyInit | null; json?: unknown };
function proxy(opts: { user?: string; upstream?: Upstream | ((url: string, body: unknown) => Upstream); budget?: BudgetStub; wire?: boolean } = {}) {
  const b = opts.budget ?? budgetStub();
  const calls: { url: string; body: unknown }[] = [];
  const base: ProxyDeps = {
    aiConsent: () => Promise.resolve(true),
    userId: () => Promise.resolve(opts.user ?? "user-1"),
    consume: () => Promise.resolve(true),
    secret: (n) => `${n}-SECRET`,
    fetch: ((url: string, init: RequestInit) => {
      let body: unknown = null;
      try {
        body = typeof init.body === "string" ? JSON.parse(init.body) : null;
      } catch { /* multipart */ }
      calls.push({ url: String(url), body });
      const u = typeof opts.upstream === "function" ? opts.upstream(String(url), body) : opts.upstream ?? { status: 200, json: {} };
      return Promise.resolve(new Response(u.json !== undefined ? JSON.stringify(u.json) : u.body ?? null, { status: u.status }));
    }) as typeof fetch,
    now: () => NOW,
  };
  const deps: ProxyDeps = opts.wire === false ? base : { ...base, ...b.deps };
  return { deps, calls, budget: b };
}
const post = (body: unknown) => new Request("https://x/fn", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) });
const get = (qs: string) => new Request(`https://x/fn?${qs}`);
function sttForm(bytes: number): Request {
  const form = new FormData();
  form.set("file", new Blob([new Uint8Array(bytes)]), "a.m4a");
  return new Request("https://x/fn", { method: "POST", body: form });
}

// ---------------------------------------------------------------------------
// C1: the configured caps are the audit's shape

Deno.test("C1: every paid proxy has a global daily cap and tighter per-user caps; Supadata translate is off for the beta", () => {
  const p = CONFIG.proxy;
  const daily = (limits: readonly { windowSeconds: number; max: number }[]) => limits.find((l) => l.windowSeconds === 86_400)!.max;
  assert(daily(p.llm.limits) <= 300 && p.llm.globalDaily > 0 && p.llm.defaultOutputTokens <= p.llm.maxOutputTokens && p.llm.maxOutputTokens <= 1_500);
  assert(daily(p.tts.limits) <= 200 && p.tts.userDailyChars < p.tts.globalDailyChars && p.tts.maxTextChars <= p.tts.userDailyChars);
  assert(daily(p.stt.limits) <= 100 && p.stt.maxAudioBytes <= p.stt.userDailyBytes && p.stt.globalDailyBytes < 2 ** 31, "the counter is an integer");
  assert(daily(p.youtube.searchLimits) <= 10 && daily(p.youtube.listLimits) <= 300);
  assert(p.youtube.proxyKindCapUnits < CONFIG.quota.dailyUnits - CONFIG.quota.safetyMarginUnits);
  assert(daily(p.transcript.limits) <= 60 && p.transcript.globalDailyCredits <= 100);
  assertEquals(p.transcript.allowedEndpoints, ["transcript"]);
  assert(daily(p.news.limits) <= 50 && p.news.globalDaily > 0);
});

// ---------------------------------------------------------------------------
// C1: cap exhaustion, per provider

Deno.test("C1 tts: the per-account character budget runs out (429, no upstream call); another account still gets through", async () => {
  const b = budgetStub();
  const text = "a".repeat(CONFIG.proxy.tts.maxTextChars);
  const fits = Math.floor(CONFIG.proxy.tts.userDailyChars / text.length);
  const h = proxy({ budget: b, upstream: { status: 200, body: new Uint8Array([1, 2, 3]) } });
  for (let i = 0; i < fits; i++) assertEquals((await handleTts(post({ text, voice_id: VOICE }), h.deps)).status, 200, `clip ${i}`);
  const over = await handleTts(post({ text, voice_id: VOICE }), h.deps);
  assertEquals(over.status, 429);
  assertEquals((await over.json()).error, "daily limit reached");
  assertEquals(h.calls.length, fits, "the refused clip never reached ElevenLabs");
  assertEquals(b.counters.get(`tts_chars:user-1|${DAY}`), fits * text.length);
  const other = proxy({ budget: b, user: "user-2", upstream: { status: 200, body: new Uint8Array([1]) } });
  assertEquals((await handleTts(post({ text: "bonjour", voice_id: VOICE }), other.deps)).status, 200);
});

Deno.test("C1 tts: the global character budget caps the whole service, whatever the number of accounts", async () => {
  const b = budgetStub();
  b.counters.set(`tts_chars|${DAY}`, CONFIG.proxy.tts.globalDailyChars - 5);
  const h = proxy({ budget: b, user: "fresh-account", upstream: { status: 200, body: new Uint8Array([1]) } });
  assertEquals((await handleTts(post({ text: "abcde", voice_id: VOICE }), h.deps)).status, 200);
  assertEquals((await handleTts(post({ text: "a", voice_id: VOICE }), h.deps)).status, 429);
  assertEquals(h.calls.length, 1);
});

Deno.test("C1 stt: audio bytes per account, then calls for the whole service", async () => {
  const b = budgetStub();
  const size = 1_000_000;
  b.counters.set(`stt_bytes:user-1|${DAY}`, CONFIG.proxy.stt.userDailyBytes - size);
  const h = proxy({ budget: b, upstream: { status: 200, json: { text: "bonjour" } } });
  assertEquals((await handleStt(sttForm(size), h.deps)).status, 200);
  assertEquals((await handleStt(sttForm(size), h.deps)).status, 429, "the account's audio is spent");
  b.counters.set(`stt_calls|${DAY}`, CONFIG.proxy.stt.globalDailyCalls);
  const other = proxy({ budget: b, user: "user-2", upstream: { status: 200, json: { text: "x" } } });
  assertEquals((await handleStt(sttForm(10), other.deps)).status, 429, "the service's calls are spent");
  assertEquals(h.calls.length + other.calls.length, 1);
});

Deno.test("C1 llm: the global call cap refuses before the upstream; max_tokens defaults to the configured default", async () => {
  const b = budgetStub();
  const h = proxy({ budget: b, upstream: { status: 200, json: { choices: [{ message: { content: "ok" } }] } } });
  assertEquals((await handleLlm(post(llmBody), h.deps)).status, 200);
  assertEquals((h.calls[0].body as Record<string, unknown>).max_tokens, CONFIG.proxy.llm.defaultOutputTokens);
  assertEquals((await handleLlm(post({ ...llmBody, max_tokens: CONFIG.proxy.llm.maxOutputTokens + 1 }), h.deps)).status, 400);
  b.counters.set(`llm_calls|${DAY}`, CONFIG.proxy.llm.globalDaily);
  assertEquals((await handleLlm(post(llmBody), h.deps)).status, 429);
  assertEquals(h.calls.length, 1);
});

Deno.test("C1 news: the global call cap", async () => {
  const b = budgetStub();
  b.counters.set(`news_calls|${DAY}`, CONFIG.proxy.news.globalDaily - 1);
  const h = proxy({ budget: b, upstream: { status: 200, json: { articles: [] } } });
  assertEquals((await handleNews(get("q=a"), h.deps)).status, 200);
  assertEquals((await handleNews(get("q=a"), h.deps)).status, 429);
  assertEquals(h.calls.length, 1);
});

Deno.test("C1/M1 transcript: translate is refused; credits come from the shared Supadata day and are booked in the ledger", async () => {
  const b = budgetStub();
  const h = proxy({ budget: b, upstream: { status: 200, json: { content: [], lang: "fr" } } });
  const translate = await handleTranscript(get("endpoint=transcript%2Ftranslate&videoId=dQw4w9WgXcQ&lang=fr"), h.deps);
  assertEquals(translate.status, 400, "no translation on this plan (the app falls back to English captions or its own translation)");
  assertEquals(h.calls.length, 0);
  for (let i = 0; i < CONFIG.proxy.transcript.globalDailyCredits; i++) {
    assertEquals((await handleTranscript(get("endpoint=transcript&videoId=dQw4w9WgXcQ&lang=fr"), h.deps)).status, 200);
  }
  const over = await handleTranscript(get("endpoint=transcript&videoId=dQw4w9WgXcQ&lang=fr"), h.deps);
  assertEquals(over.status, 429);
  assertEquals(h.calls.length, CONFIG.proxy.transcript.globalDailyCredits);
  assertEquals(b.supadataBooked.length, CONFIG.proxy.transcript.globalDailyCredits);
  assert(b.supadataBooked.every((x) => x.day === DAY && x.credits === 1));
});

Deno.test("C1 transcript: if translate is ever re-enabled, only short pool videos, priced per minute, a few per account", async () => {
  const allowed = CONFIG.proxy.transcript.allowedEndpoints;
  allowed.push("transcript/translate");
  try {
    const short = Math.min(CONFIG.proxy.transcript.translateMaxSeconds, 90);
    const b = budgetStub({ videoSeconds: { aaaaaaaaaaa: short, bbbbbbbbbbb: CONFIG.proxy.transcript.translateMaxSeconds + 1 } });
    // Room for the translations' credits only (the test is about the per-account and per-video rules).
    const h = proxy({ budget: b, upstream: { status: 200, json: { content: [] } } });
    const t = (id: string) => handleTranscript(get(`endpoint=transcript%2Ftranslate&videoId=${id}&lang=fr`), h.deps);
    assertEquals((await t("ccccccccccc")).status, 400, "not in the pool");
    assertEquals((await t("bbbbbbbbbbb")).status, 400, "too long");
    const credits = Math.ceil(short / 60) * CONFIG.proxy.transcript.translateCreditsPerMinute;
    if (credits <= CONFIG.proxy.transcript.globalDailyCredits) {
      assertEquals((await t("aaaaaaaaaaa")).status, 200);
      assertEquals(b.counters.get(`supadata_credits|${DAY}`), credits);
    } else {
      assertEquals((await t("aaaaaaaaaaa")).status, 429, "one translation costs more than the day allows");
    }
    b.counters.set(`transcript_translate:user-1|${DAY}`, CONFIG.proxy.transcript.translateUserDaily);
    b.counters.delete(`supadata_credits|${DAY}`);
    assertEquals((await t("aaaaaaaaaaa")).status, 429, "the account's translations are spent");
  } finally {
    allowed.splice(allowed.indexOf("transcript/translate"), 1);
  }
});

Deno.test("M1 youtube: units are reserved in the shared quota ledger (search 100, list 1) under the proxy's own cap", async () => {
  const b = budgetStub();
  const h = proxy({ budget: b, upstream: { status: 200, json: { items: [] } } });
  assertEquals((await handleYouTube(get("endpoint=search&part=snippet&type=video&q=a"), h.deps)).status, 200);
  assertEquals((await handleYouTube(get("endpoint=videos&part=snippet&chart=mostPopular"), h.deps)).status, 200);
  assertEquals(b.youtube.units, CONFIG.quota.searchCost + CONFIG.quota.listCost);
  assertEquals(b.youtube.day, "2026-12-08", "the Pacific quota day");
  b.youtube.units = CONFIG.proxy.youtube.proxyKindCapUnits - 1;
  assertEquals((await handleYouTube(get("endpoint=search&part=snippet&type=video&q=a"), h.deps)).status, 429, "the proxy's cap");
  b.youtube.units = 0;
  b.youtube.otherUnits = CONFIG.quota.dailyUnits - CONFIG.quota.safetyMarginUnits;
  assertEquals((await handleYouTube(get("endpoint=videos&part=snippet&chart=mostPopular"), h.deps)).status, 429, "the day's ceiling (ingest, refresh, search)");
  assertEquals(h.calls.length, 2);
});

Deno.test("C1: budgets fail closed — a missing or failing counter is 503 and nothing reaches the provider", async () => {
  const cases: [string, (d: ProxyDeps) => Promise<Response>][] = [
    ["llm", (d) => handleLlm(post(llmBody), d)],
    ["tts", (d) => handleTts(post({ text: "a", voice_id: VOICE }), d)],
    ["stt", (d) => handleStt(sttForm(10), d)],
    ["youtube", (d) => handleYouTube(get("endpoint=videos&part=snippet&chart=mostPopular"), d)],
    ["news", (d) => handleNews(get("q=a"), d)],
    ["transcript", (d) => handleTranscript(get("endpoint=transcript&videoId=dQw4w9WgXcQ&lang=fr"), d)],
  ];
  for (const [name, run] of cases) {
    for (const h of [proxy({ wire: false }), proxy({ budget: budgetStub({ throws: true }) })]) {
      const res = await run(h.deps);
      assertEquals(res.status, 503, name);
      assertEquals(h.calls.length, 0, name);
    }
  }
});

Deno.test("C1 transcript: one fetch serves every learner from the cache (no credit, no allowance); misses and stale entries fetch", async () => {
  const cache = new Map<string, { status: number; body: string; fetchedAt: string }>();
  const b = budgetStub();
  let allowances = 0;
  const make = (user: string, upstream: Upstream, failing = false) => {
    const h = proxy({ budget: b, user, upstream });
    const deps: ProxyDeps = {
      ...h.deps,
      consume: () => {
        allowances++;
        return Promise.resolve(true);
      },
      transcriptCacheGet: (e, v, l) => failing ? Promise.reject(new Error("db down")) : Promise.resolve(cache.get(`${e}|${v}|${l}`) ?? null),
      transcriptCachePut: (e, v, l, status, body) => {
        cache.set(`${e}|${v}|${l}`, { status, body, fetchedAt: NOW.toISOString() });
        return Promise.resolve();
      },
    };
    return { deps, calls: h.calls };
  };
  const body = { content: [{ text: "tgt-line", offset: 0, duration: 1000 }], lang: "fr" };
  const first = make("user-1", { status: 200, json: body });
  const qs = "endpoint=transcript&videoId=dQw4w9WgXcQ&lang=fr";
  assertEquals(await (await handleTranscript(get(qs), first.deps)).json(), body);
  const allowancesAfterFirst = allowances;
  for (let i = 0; i < 20; i++) {
    const other = make(`viewer-${i}`, { status: 500 });
    const res = await handleTranscript(get(qs), other.deps);
    assertEquals(res.status, 200);
    assertEquals(await res.json(), body);
    assertEquals(other.calls.length, 0, "served from the cache");
  }
  assertEquals(b.counters.get(`supadata_credits|${DAY}`), 1, "one credit for twenty-one views");
  assertEquals(allowances, allowancesAfterFirst, "a cache hit spends no allowance");
  const exactBoundary = make("user-2", { status: 200, json: body });
  cache.get("transcript|dQw4w9WgXcQ|fr")!.fetchedAt = new Date(NOW.getTime() - 30 * 86_400_000).toISOString();
  await handleTranscript(get(qs), exactBoundary.deps);
  assertEquals(exactBoundary.calls.length, 1, "the 30-day boundary is already expired");
  // "No captions" is remembered for a few days, then asked again.
  const none = make("user-1", { status: 404 });
  assertEquals((await handleTranscript(get("endpoint=transcript&videoId=aaaaaaaaaaa&lang=fr"), none.deps)).status, 404);
  const again = make("user-2", { status: 500 });
  assertEquals((await handleTranscript(get("endpoint=transcript&videoId=aaaaaaaaaaa&lang=fr"), again.deps)).status, 404);
  assertEquals(again.calls.length, 0);
  cache.get("transcript|aaaaaaaaaaa|fr")!.fetchedAt = new Date(NOW.getTime() - (CONFIG.proxy.transcript.negativeCacheDays + 1) * 86_400_000).toISOString();
  const later = make("user-2", { status: 200, json: body });
  assertEquals((await handleTranscript(get("endpoint=transcript&videoId=aaaaaaaaaaa&lang=fr"), later.deps)).status, 200);
  assertEquals(later.calls.length, 1, "a stale answer is fetched again");
  // A failing cache is a miss, never an error.
  const broken = make("user-3", { status: 200, json: body }, true);
  assertEquals((await handleTranscript(get("endpoint=transcript&videoId=bbbbbbbbbbb&lang=fr"), broken.deps)).status, 200);
  assertEquals(broken.calls.length, 1);
});

Deno.test("C1: an owner secret can replace a global cap without a redeploy (whole numbers only)", async () => {
  const b = budgetStub();
  const h = proxy({ budget: b, upstream: { status: 200, json: { content: [] } } });
  const secrets: Record<string, string> = { SUPADATA_API_KEY: "k", [CONFIG.security.proxyCapSecrets.supadataCredits]: "2" };
  const deps: ProxyDeps = { ...h.deps, secret: (n) => secrets[n] };
  for (const id of ["aaaaaaaaaaa", "bbbbbbbbbbb"]) assertEquals((await handleTranscript(get(`endpoint=transcript&videoId=${id}&lang=fr`), deps)).status, 200);
  assertEquals((await handleTranscript(get("endpoint=transcript&videoId=ccccccccccc&lang=fr"), deps)).status, 429);
  secrets[CONFIG.security.proxyCapSecrets.supadataCredits] = "lots";
  assertEquals((await handleTranscript(get("endpoint=transcript&videoId=ccccccccccc&lang=fr"), deps)).status, 200, "a non-number is ignored");
});

// ---------------------------------------------------------------------------
// M2: the LLM budget is a real ceiling

Deno.test("M2 llm-proxy: the estimate is reserved before the call and settled to the real cost OpenRouter reports", async () => {
  const b = budgetStub();
  const h = proxy({ budget: b, upstream: { status: 200, json: { usage: { cost: 0.000321, prompt_tokens: 40, completion_tokens: 9 }, choices: [{ message: { content: "ok" } }] } } });
  assertEquals((await handleLlm(post(llmBody), h.deps)).status, 200);
  const reserved = proxyLlmReservation(llmBody.messages, CONFIG.proxy.llm.defaultOutputTokens, false);
  assertEquals(b.llm.reservations, [reserved.main]);
  assertEquals(b.llm.microUsd, 321, "the ledger holds the real cost");
  assertEquals([b.llm.promptTokens, b.llm.completionTokens], [40, 9]);
  assertEquals((h.calls[0].body as Record<string, unknown>).usage, { include: true });
});

Deno.test("M2 llm-proxy: its own sub-budget runs out (429, no call); a refused upstream call is refunded", async () => {
  const b = budgetStub();
  b.llm.microUsd = CONFIG.security.llmBudget.proxyDailyMicroUsd;
  const h = proxy({ budget: b, upstream: { status: 200, json: { choices: [{ message: { content: "ok" } }] } } });
  assertEquals((await handleLlm(post(llmBody), h.deps)).status, 429);
  assertEquals(h.calls.length, 0);
  const r = budgetStub();
  const refused = proxy({ budget: r, upstream: { status: 400, json: {} } });
  assertEquals((await handleLlm(post(llmBody), refused.deps)).status, 400);
  assertEquals(r.llm.microUsd, 0, "nothing billed, nothing booked");
});

Deno.test("M2 llm-proxy: a guarded request reserves the classifier call too and books both real costs", async () => {
  const b = budgetStub();
  const h = proxy({
    budget: b,
    upstream: (_url, body) => {
      const isModeration = (body as { model?: string }).model === CONFIG.guardrails.moderation.model &&
        (body as { temperature?: number }).temperature === 0;
      return isModeration
        ? { status: 200, json: { usage: { cost: 0.00001 }, choices: [{ message: { content: JSON.stringify({ input: "none", output: "none" }) } }] } }
        : { status: 200, json: { usage: { cost: 0.0002 }, choices: [{ message: { content: "<reply>" } }] } };
    },
  });
  const res = await handleLlm(post({ ...llmBody, guard: "coach" }), h.deps);
  assertEquals(res.status, 200);
  const reserved = proxyLlmReservation(llmBody.messages, CONFIG.proxy.llm.defaultOutputTokens, true);
  assert(reserved.moderation > 0);
  assertEquals(b.llm.reservations, [reserved.main + reserved.moderation]);
  assertEquals(b.llm.microUsd, 210);
});

Deno.test("M2: replies are read for their real cost; without one the tokens are priced; the OpenRouter client asks for it", async () => {
  assertEquals(replyUsage({ usage: { cost: 0.0015 } }).microUsd, 1500);
  const b = CONFIG.security.llmBudget;
  assertEquals(replyUsage({ usage: { prompt_tokens: 1000, completion_tokens: 1000 } }).microUsd, b.promptMicroUsdPer1k + b.completionMicroUsdPer1k);
  assertEquals(replyUsage({}).microUsd, null);
  assertEquals(parseCompletion({ choices: [{ message: { content: "x" } }], usage: { prompt_tokens: 1, completion_tokens: 2, cost: 0.000004 } }, "m").usage,
    { promptTokens: 1, completionTokens: 2, costMicroUsd: 4 });
  let sent: Record<string, unknown> = {};
  const client = new OpenRouterClient("k", "https://okiri.test", (_u, init) => {
    sent = JSON.parse(String(init?.body));
    return Promise.resolve(new Response(JSON.stringify({ choices: [{ message: { content: "{}" } }] })));
  });
  await client.complete({ task: "judge", system: "s", user: "u" });
  assertEquals(sent.usage, { include: true });
});

/** An inner client that reports a real cost. */
class CostedLlm implements LlmClient {
  calls = 0;
  private cost: number;
  constructor(cost: number) {
    this.cost = cost;
  }
  complete(_req: LlmRequest): Promise<LlmResponse> {
    this.calls++;
    return Promise.resolve({ text: "{}", model: "m", citations: [], usage: { promptTokens: 10, completionTokens: 5, costMicroUsd: this.cost } });
  }
}

Deno.test("M2 MeteredLlm: concurrent calls cannot all pass one check — the reservation is atomic — and the real cost is booked", async () => {
  const caps = new MemoryCaps();
  const estimate = CONFIG.llm.estimatedMicroUsd.judge;
  const budget = estimate * 3;
  const inner = new CostedLlm(estimate);
  const metered = new MeteredLlm(inner, caps, () => DAY, budget);
  const results = await Promise.allSettled(Array.from({ length: 8 }, () => metered.complete({ task: "judge", system: "s", user: "u" })));
  assertEquals(results.filter((r) => r.status === "fulfilled").length, 3);
  assert(results.filter((r) => r.status === "rejected").every((r) => (r as PromiseRejectedResult).reason instanceof BudgetExceeded));
  assertEquals(inner.calls, 3, "a refused call never reaches the model");
  assert(caps.spent <= budget);
  const cheap = new MemoryCaps();
  await new MeteredLlm(new CostedLlm(7), cheap, () => DAY).complete({ task: "judge", system: "s", user: "u" });
  assertEquals(cheap.spent, 7, "the real cost replaces the estimate");
});

// ---------------------------------------------------------------------------
// H3: guests reuse only

const PAID = { tier: "paid" as const, userId: "11111111-1111-4111-8111-111111111111" };
const FREE = { tier: "free" as const, userId: "22222222-2222-4222-8222-222222222222" };
const GUEST = { tier: "guest" as const, userId: null };

function learner(over: Partial<LearnerContext> = {}): LearnerContext {
  return { coverageByBand: [0.99, 0.95, 0.8, 0.5, 0.3, 0.2, 0.1, 0.05], recurringErrors: [], interests: [], seenItemIds: [], ...over };
}
function need(language: string, over: Partial<LessonNeed> = {}): LessonNeed {
  return { type: "micro_lesson", language, nativeLanguage: "en", level: "A2", conceptId: "passe-compose-avoir", targets: [], theme: null, source: null, ...over };
}
function req(n: LessonNeed, l: LearnerContext = learner()): GetRequest {
  return { op: "get", requestId: "0c0c0c0c-0000-4000-8000-000000000001", entitlement: null, need: n, learner: l };
}

Deno.test("H3: a guest with nothing saved gets no_shared_item and spends nothing (any concept slug)", async () => {
  for (const language of LANGS) {
    const h = lessonHarness();
    for (const conceptId of ["passe-compose-avoir", "made-up-slug-1", "made-up-slug-2"]) {
      assertEquals(await getItem(h.deps, req(need(language, { conceptId })), GUEST), { ok: false, error: "no_shared_item" });
    }
    assertEquals(h.stub.calls.length, 0, `${language}: no LLM call`);
    assertEquals(h.caps.llmCalls.length, 0);
    assertEquals(h.caps.globals.size, 0, "no counter touched");
  }
});

Deno.test("H3: a guest's comprehension check never fetches a source text; it reuses a saved check for the same source", async () => {
  for (const language of LANGS) {
    const ref = "clip:vid00000001:30-90";
    const h = lessonHarness(undefined, { texts: { [ref]: SOURCE_TEXT } });
    const n = need(language, { type: "comprehension_check", conceptId: null, source: { kind: "clip", videoId: "vid00000001", start: 30, end: 90 } });
    assertEquals(await getItem(h.deps, req(n), GUEST), { ok: false, error: "no_shared_item" });
    assertEquals(h.sources.calls, 0, "no Supadata fetch for a guest");
    const made = await getItem(h.deps, req(n), FREE);
    assert(made.ok && !made.reused);
    const fetches = h.sources.calls;
    const reused = await getItem(h.deps, req(n), GUEST);
    assert(reused.ok && reused.reused && made.ok && reused.item.id === made.item.id, `${language}: ${JSON.stringify(reused)}`);
    assertEquals(h.sources.calls, fetches, "the guest's reuse fetched nothing");
    const other = await getItem(h.deps, req({ ...n, source: { kind: "clip", videoId: "vid00000009", start: 0, end: 60 } }), GUEST);
    assertEquals(other, { ok: false, error: "no_shared_item" });
  }
});

Deno.test("H3: each signed-in learner's generation is capped per day (shared and personal caps), before the service's", async () => {
  for (const language of LANGS) {
    const h = lessonHarness();
    const cap = CONFIG.lessonLibrary.generation.sharedUserDailyCap;
    for (let i = 0; i < cap; i++) {
      const got = await getItem(h.deps, req(need(language, { conceptId: mappedId(language, i) })), FREE);
      assert(got.ok && !got.reused, `${language} #${i}: ${JSON.stringify(got)}`);
    }
    assertEquals(await getItem(h.deps, req(need(language, { conceptId: mappedId(language, 99) })), FREE), { ok: false, error: "user_cap" });
    const calls = h.stub.calls.length;
    // Another learner is not affected; a paid learner has the larger personal cap.
    const other = await getItem(h.deps, req(need(language, { conceptId: mappedId(language, 99) })), { tier: "free", userId: "33333333-3333-4333-8333-333333333333" });
    assert(other.ok);
    assert(h.stub.calls.length > calls);
    assert(CONFIG.lessonLibrary.generation.userDailyCap > cap);
    for (let i = 0; i < cap + 1; i++) {
      const got = await getItem(h.deps, req(need(language, { conceptId: mappedId(language, 120 + i) })), PAID);
      assert(got.ok, `${language} paid #${i}`);
    }
    // The service's cap still applies to everyone.
    const day = LESSON_NOW.toISOString().slice(0, 10);
    h.caps.globals.set(`lesson_generate|${day}`, CONFIG.lessonLibrary.generation.dailyCap);
    assertEquals(await getItem(h.deps, req(need(language, { conceptId: mappedId(language, 200) })), PAID), { ok: false, error: "global_cap" });
  }
});

Deno.test("H3: a guest still gets a shared item that exists", async () => {
  for (const language of LANGS) {
    const h = lessonHarness();
    const n = need(language);
    const item = { ...fixtureItem("micro_lesson"), id: "6f1c2d3e-0000-4000-8000-0000000000a1", language, nativeLanguage: "en", level: "A2" as const, conceptId: n.conceptId };
    await h.store.insert(item, emptyStats(0.9));
    const got = await getItem(h.deps, req(n), GUEST);
    assert(got.ok && got.reused && got.item.id === item.id);
    assertEquals(h.stub.calls.length, 0);
  }
});

// ---------------------------------------------------------------------------
// H4: outcomes need a user and count once per user

const OUT_GOOD: ItemOutcome = { completed: true, answered: 4, correct: 4, closeEnough: 0, retained: true, report: false };
const user = (i: number) => `44444444-4444-4444-8444-${String(i).padStart(12, "0")}`;

Deno.test("H4: an outcome without a signed-in learner is refused and changes nothing", async () => {
  for (const language of LANGS) {
    const h = lessonHarness();
    const made = await getItem(h.deps, req(need(language)), PAID);
    assert(made.ok);
    if (!made.ok) continue;
    const votes = new MemoryOutcomeVotes(h.store);
    assertEquals(await recordUserOutcome(h.deps, votes, null, made.item.id, { ...OUT_GOOD, report: true }), { ok: false, error: "sign_in_required" });
    assertEquals((await h.store.get(made.item.id))!.stats.n, 0);
    assertEquals(await recordUserOutcome(h.deps, votes, user(1), "6f1c2d3e-0000-4000-8000-0000000000ff", OUT_GOOD), { ok: false, error: "not_found" });
  }
});

Deno.test("H4: one learner counts once per item, so one account cannot retire or promote a shared item", async () => {
  for (const language of LANGS) {
    const h = lessonHarness();
    const made = await getItem(h.deps, req(need(language)), PAID);
    assert(made.ok);
    if (!made.ok) continue;
    const id = made.item.id;
    const votes = new MemoryOutcomeVotes(h.store);
    const first = await recordUserOutcome(h.deps, votes, user(1), id, { ...OUT_GOOD, report: true });
    assertEquals(first, { ok: true, status: "active", counted: true });
    for (let i = 0; i < 50; i++) {
      const again = await recordUserOutcome(h.deps, votes, user(1), id, { ...OUT_GOOD, report: true });
      assertEquals(again, { ok: true, status: "active", counted: false });
    }
    const stats = (await h.store.get(id))!.stats;
    assertEquals([stats.n, stats.reports], [1, 1]);
    // Retiring takes retireReports different accounts.
    const needed = CONFIG.lessonLibrary.variants.retireReports;
    assert(needed >= 5);
    for (let i = 2; i < needed; i++) {
      assertEquals((await recordUserOutcome(h.deps, votes, user(i), id, { ...OUT_GOOD, report: true })), { ok: true, status: "active", counted: true });
    }
    assertEquals(await recordUserOutcome(h.deps, votes, user(needed), id, { ...OUT_GOOD, report: true }), { ok: true, status: "retired", counted: true });
  }
});

// ---------------------------------------------------------------------------
// H5: news demand cannot steer shared news

Deno.test("H5: demand is counted for signed-in learners only, once per learner per day; a failing counter counts nothing", async () => {
  const caps = new MemoryCaps();
  const consume = (k: string, d: string, c: number) => caps.consumeGlobal(k, d, c);
  assertEquals(await mayRecordNewsDemand(null, DAY, consume), false);
  assertEquals(await mayRecordNewsDemand("user-1", DAY, consume), true);
  for (let i = 0; i < 5; i++) assertEquals(await mayRecordNewsDemand("user-1", DAY, consume), CONFIG.security.newsDemandPerUserDaily > i + 1);
  assertEquals(await mayRecordNewsDemand("user-1", "2026-12-09", consume), true, "a new day");
  assertEquals(await mayRecordNewsDemand("user-1", DAY, () => Promise.reject(new Error("db down"))), false);
});

Deno.test("H5: an outlet is searchable only when approved, organically cited, or on the owner's list (never by demand alone)", async () => {
  const cfg = { allowedDomains: ["owner-listed.test"], minOrganicStories: 3 };
  const standing = [
    { id: "approved.test", stories: 0, approved: true },
    { id: "cited.test", stories: 3, approved: false },
    { id: "barely.test", stories: 2, approved: false },
  ];
  const requested = ["attacker.example", "approved.test", "cited.test", "barely.test", "sport.owner-listed.test", "owner-listed.test.evil.example"];
  assertEquals(eligibleOutlets(requested, standing, cfg), ["approved.test", "cited.test", "sport.owner-listed.test"]);
  assertEquals(await filterOutletDemand({}, requested, cfg), ["sport.owner-listed.test"], "a store that cannot tell leaves only the owner's list");
  assertEquals(await filterOutletDemand({ outletStanding: () => Promise.reject(new Error("db down")) }, requested, cfg), ["sport.owner-listed.test"]);
});

Deno.test("H5: a flood of demand for an unknown domain never becomes a news search; a cited outlet does", async () => {
  for (const language of LANGS) {
    const store = new MemoryOriginals();
    store.demand.outlet.set("attacker.example", 1_000_000);
    store.demand.outlet.set("harbourtimes.test", 2);
    for (let i = 0; i < CONFIG.security.newsOutlets.minOrganicStories; i++) await store.recordSource("harbourtimes.test", "Harbour Times");
    const desks = await planNewsSearches(store, new Date("2026-12-07T10:00:00Z"));
    const outletDomains = desks.filter((d) => d.kind === "outlet").flatMap((d) => d.domains);
    assertEquals(outletDomains, ["harbourtimes.test"], language);
  }
});

// ---------------------------------------------------------------------------
// 0020: the repo migration

const MIGRATION = Deno.readTextFileSync(new URL("../../../migrations/0020_security_hardening.sql", import.meta.url));

Deno.test("0020 mirrors the live hardening (H2, M3, L1) and is additive and idempotent", () => {
  const sql = MIGRATION.replace(/--.*$/gm, "");
  for (const s of [
    "drop policy if exists translation_cache_read", "drop policy if exists translation_cache_insert", "drop policy if exists translation_cache_update",
    "revoke all on public.translation_cache from anon, authenticated",
    `drop policy if exists "Anonymous installs insert events without a user" on public.events`,
    `drop policy if exists "Signed-in clients insert their own events" on public.events`,
    "revoke insert on public.events from anon, authenticated",
    "revoke execute on function public.handle_new_user() from public, anon, authenticated",
    "revoke execute on function public.rls_auto_enable() from public, anon, authenticated",
    "alter function public.handle_new_user() set search_path = ''",
    "alter function public.ios_progress_snapshots_set_updated_at() set search_path = ''",
    "alter function public.clip_pool_set_updated_at() set search_path = ''",
  ]) assert(sql.includes(s), s);
  const withoutPurge = sql.replace("delete from public.transcript_cache where fetched_at < now() - interval '30 days'", "");
  assert(!/\bdrop\s+table\b|\btruncate\b|\bdrop\s+column\b|\bdelete\s+from\b/i.test(withoutPurge), "nothing destructive (the cache purge aside)");
  assertEquals(CONFIG.proxy.transcript.cacheDays, 30, "the purge age in 0020");
  assert(sql.includes(`check (length(body) <= ${CONFIG.proxy.transcript.maxCachedBytes})`));
  assert(!/create\s+table\s+(?!if not exists)/i.test(sql), "tables are created only if missing");
  assert(!/create\s+function\b/i.test(sql), "functions are create or replace");
  assert(/add column if not exists approved/.test(sql));
});

Deno.test("0020 defines what the code calls, service role only, with the proxy's own LLM pool", () => {
  const sql = MIGRATION.replace(/--.*$/gm, "");
  for (const fn of ["consume_daily_amount(text, date, integer, integer)", "try_reserve_llm_spend(date, text, bigint, bigint)",
    "settle_llm_spend(date, text, bigint, bigint, bigint)", "claim_lesson_outcome(uuid, uuid)"]) {
    assert(sql.includes(`revoke execute on function public.${fn} from public, anon, authenticated`), fn);
    assert(sql.includes(`grant execute on function public.${fn} to service_role`), fn);
  }
  assert(sql.includes(`((task = '${CONFIG.security.llmBudget.proxyTask}') = (p_task = '${CONFIG.security.llmBudget.proxyTask}'))`), "two pools");
  assert(sql.includes("pg_advisory_xact_lock"), "reservations are serialised");
  assert(sql.includes("primary key (item_id, user_id)"), "one vote per learner and item");
  assert(sql.includes("revoke all on public.lesson_outcome_votes from anon, authenticated"));
});

Deno.test("a concept id outside the language's course map is never generated (signed-in) and is listed by the starter job", async () => {
  const h = lessonHarness();
  const got = await getItem(h.deps, req(need("fr", { conceptId: "not-a-french-concept" })), FREE);
  assertEquals(got, { ok: false, error: "unknown_concept" });
  assertEquals(h.stub.calls.length, 0, "no model call for an unknown concept");
  assertEquals(await getItem(h.deps, req(need("fr", { conceptId: "not-a-french-concept" })), GUEST), { ok: false, error: "no_shared_item" });
  const s = await runStarterSet(h.deps, { language: "fr", concepts: [{ id: "not-a-french-concept", level: "A1" }, { id: "negation", level: "A1" }], natives: ["en"] }, () => 1_000);
  assertEquals(s.unknownConcepts, ["not-a-french-concept"]);
  assertEquals(s.generated, 1);
});
