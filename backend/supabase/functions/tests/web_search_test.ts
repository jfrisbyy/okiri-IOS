// web-search (smart search): caps, cache, response shape, and the AI answer always carrying sources.
// Queries and answers are synthetic strings, not learner-facing French.

import { deepStrictEqual as assertEquals, ok as assert } from "node:assert/strict";
import { CONFIG, loadConfig } from "../_shared/config.ts";
import type { Config } from "../_shared/config.ts";
import { OpenRouterClient } from "../_shared/llm.ts";
import { FailoverLlm } from "../_shared/reliability.ts";
import type { LlmClient, LlmRequest, LlmResponse } from "../_shared/llm.ts";
import {
  handleWebSearch, NO_ANSWER, parseWebRequest, siteOf, WEB_SEARCH_COUNTER, webAnswer, webCacheKey, webResults, webSystemPrompt,
} from "../_shared/web_search.ts";
import type { WebSearchCache, WebSearchDeps, WebSearchPayload } from "../_shared/web_search.ts";
import { consumeWindows, installIdFrom, ipSubject, windows, windowStartIso } from "../_shared/anon_limits.ts";
import type { AnonLimiter } from "../_shared/anon_limits.ts";

const INSTALL = "0f8fad5b-d9cb-469f-a165-70867728950e";
const OTHER_INSTALL = "7c9e6679-7425-40de-944b-e07fc1f90ae7";

function completion(text: string, extra: Partial<LlmResponse> = {}): LlmResponse {
  return {
    text,
    model: "perplexity/sonar",
    citations: ["https://www.exemple.fr/a", "https://site-b.fr/b", "https://site-c.fr/c"],
    searchResults: [
      { url: "https://www.exemple.fr/a", title: "Titre A", date: "2026-12-01" },
      { url: "https://site-b.fr/b", title: "Titre B", date: null },
      { url: "https://site-c.fr/c", title: null, date: null },
    ],
    images: [{ imageUrl: "https://img.exemple.fr/a.jpg", originUrl: "https://www.exemple.fr/a", width: 640, height: 360 }],
    usage: { promptTokens: 10, completionTokens: 20 },
    ...extra,
  };
}

/** A limiter with real fixed-window counting in memory. */
class MemoryLimiter implements AnonLimiter {
  counts = new Map<string, number>();
  calls: { subject: string; service: string; secs: number; cap: number }[] = [];
  throws = false;
  consume(subject: string, service: string, windowStart: string, secs: number, cap: number): Promise<boolean> {
    if (this.throws) throw new Error("db down");
    this.calls.push({ subject, service, secs, cap });
    const key = `${subject}|${service}|${windowStart}|${secs}`;
    const n = this.counts.get(key) ?? 0;
    if (n >= cap) return Promise.resolve(false);
    this.counts.set(key, n + 1);
    return Promise.resolve(true);
  }
}

class MemoryCache implements WebSearchCache {
  store = new Map<string, { payload: WebSearchPayload; expires: number }>();
  puts = 0;
  get(key: string, now: Date): Promise<WebSearchPayload | null> {
    const hit = this.store.get(key);
    return Promise.resolve(hit && hit.expires > now.getTime() ? structuredClone(hit.payload) : null);
  }
  put(key: string, payload: WebSearchPayload, now: Date, ttlHours: number): Promise<void> {
    this.puts++;
    this.store.set(key, { payload: structuredClone(payload), expires: now.getTime() + ttlHours * 3_600_000 });
    return Promise.resolve();
  }
}

class StubLlm implements LlmClient {
  requests: LlmRequest[] = [];
  private reply: LlmResponse | Error;
  constructor(reply: LlmResponse | Error) {
    this.reply = reply;
  }
  complete(req: LlmRequest): Promise<LlmResponse> {
    this.requests.push(req);
    return this.reply instanceof Error ? Promise.reject(this.reply) : Promise.resolve(this.reply);
  }
}

function harness(opts: { llm?: StubLlm | null; cfg?: Config; globalAllow?: boolean; globalThrows?: boolean; now?: Date } = {}) {
  const limiter = new MemoryLimiter();
  const cache = new MemoryCache();
  const llm = opts.llm === undefined ? new StubLlm(completion("Réponse courte [1]. Autre phrase [2].")) : opts.llm;
  const globals: { kind: string; day: string; cap: number }[] = [];
  let clock = opts.now ?? new Date("2026-12-08T10:20:30Z");
  const deps: WebSearchDeps = {
    cfg: opts.cfg ?? CONFIG,
    llm,
    cache,
    limiter,
    consumeGlobal(kind, day, cap) {
      if (opts.globalThrows) throw new Error("db down");
      globals.push({ kind, day, cap });
      return Promise.resolve(opts.globalAllow !== false);
    },
    ipSalt: "test-salt",
    now: () => clock,
  };
  return { deps, limiter, cache, llm, globals, setNow: (d: Date) => { clock = d; } };
}

function post(body: unknown, headers: Record<string, string> = { "x-okiri-install": INSTALL, "x-forwarded-for": "203.0.113.7, 10.0.0.1" }) {
  return new Request("https://x/web-search", {
    method: "POST",
    headers: { "content-type": "application/json", ...headers },
    body: typeof body === "string" ? body : JSON.stringify(body),
  });
}
const BODY = { q: "Recette poulet", language: "fr", level: "A2", webConsent: true };

Deno.test("web search needs an affirmative opt-in on every request, even for cached pages", async () => {
  const h = harness();
  const deny = async () => {
    for (const webConsent of [undefined, false, "true", 1, null]) {
      const response = await handleWebSearch(post({ ...BODY, webConsent }), h.deps);
      assertEquals(response.status, 403);
      assertEquals(await response.json(), { error: "web_consent_required" });
    }
  };
  await deny();
  assertEquals(h.llm!.requests, []);
  assertEquals(h.limiter.calls, []);
  assertEquals(h.globals, []);
  assertEquals((await handleWebSearch(post(BODY), h.deps)).status, 200);
  await deny();
  assertEquals(h.llm!.requests.length, 1);
  assertEquals(h.cache.puts, 1);
});

// MARK: Request validation (costs nothing)

Deno.test("parseWebRequest: query normalised, language configured, level required, answer defaults on", () => {
  const ok = parseWebRequest(BODY, CONFIG);
  assert(ok.ok);
  if (ok.ok) {
    assertEquals(ok.value.query, "recette poulet");
    assertEquals(ok.value.language, "fr");
    assertEquals(ok.value.level, "A2");
    assertEquals(ok.value.answer, true);
  }
  assertEquals(parseWebRequest({ ...BODY, answer: false }, CONFIG).ok && (parseWebRequest({ ...BODY, answer: false }, CONFIG) as { value: { answer: boolean } }).value.answer, false);
  assert(!parseWebRequest({ ...BODY, q: " " }, CONFIG).ok);
  assert(!parseWebRequest({ ...BODY, level: "Z9" }, CONFIG).ok);
  assert(!parseWebRequest({ ...BODY, language: "xx-not" }, CONFIG).ok);
  assert(!parseWebRequest({ ...BODY, language: "zz" }, CONFIG).ok, "an unconfigured language is refused");
  assert(!parseWebRequest(["q"], CONFIG).ok);
});

Deno.test("a bad request is refused before any cache read, count or upstream call", async () => {
  const h = harness();
  for (const req of [post({ ...BODY, level: "nope" }), post("{not json"), post({ q: 3 })]) {
    const res = await handleWebSearch(req, h.deps);
    assertEquals(res.status, 400);
  }
  const noInstall = await handleWebSearch(post(BODY, {}), h.deps);
  assertEquals(noInstall.status, 400, "the install id is required");
  const badInstall = await handleWebSearch(post(BODY, { "x-okiri-install": "not-a-uuid" }), h.deps);
  assertEquals(badInstall.status, 400);
  assertEquals(h.llm!.requests.length, 0);
  assertEquals(h.limiter.calls.length, 0);
  assertEquals(h.globals.length, 0);
});

Deno.test("an oversized body and a wrong method are refused", async () => {
  const h = harness();
  const big = await handleWebSearch(post({ ...BODY, pad: "x".repeat(CONFIG.smartSearch.maxBodyBytes) }), h.deps);
  assertEquals(big.status, 413);
  const get = await handleWebSearch(new Request("https://x/web-search?q=a"), h.deps);
  assertEquals(get.status, 405);
  const options = await handleWebSearch(new Request("https://x/web-search", { method: "OPTIONS" }), h.deps);
  assertEquals(options.status, 204);
  assert((options.headers.get("access-control-allow-headers") ?? "").includes("x-okiri-install"));
});

// MARK: Response shape

Deno.test("a live answer has the documented shape: cited results with site, date and image; an AI answer with sources", async () => {
  const h = harness();
  const res = await handleWebSearch(post(BODY), h.deps);
  assertEquals(res.status, 200);
  const body = await res.json();
  assertEquals(Object.keys(body).sort(), ["answer", "cached", "language", "level", "query", "results"]);
  assertEquals(body.cached, false);
  assertEquals(body.query, "recette poulet");
  assertEquals(body.results.length, 3);
  assertEquals(body.results[0], { title: "Titre A", site: "exemple.fr", url: "https://www.exemple.fr/a", date: "2026-12-01", imageUrl: "https://img.exemple.fr/a.jpg" });
  assertEquals(body.results[2].title, "site-c.fr", "an untitled page is titled by its site");
  assertEquals(body.answer.label, "AI");
  assertEquals(body.answer.level, "A2");
  assertEquals(body.answer.language, "fr");
  assertEquals(body.answer.text, "Réponse courte. Autre phrase.", "citation markers are removed from the text");
  assertEquals(body.answer.sources.map((s: { url: string }) => s.url), ["https://www.exemple.fr/a", "https://site-b.fr/b"]);
  assertEquals(body.answer.sources[0], { title: "Titre A", site: "exemple.fr", url: "https://www.exemple.fr/a" });
  assertEquals(res.headers.get("cache-control"), "no-store");
});

Deno.test("the search model is asked for target-language pages and a level-fitted answer, with the configured model", async () => {
  const h = harness();
  await handleWebSearch(post(BODY), h.deps);
  const req = h.llm!.requests[0];
  assertEquals(req.model, CONFIG.smartSearch.webModel);
  assertEquals(req.task, "research");
  assert(req.system.includes("WRITTEN IN French"));
  assert(req.system.includes("A2"));
  assert(req.system.includes(NO_ANSWER));
  assertEquals(req.user, "Search: recette poulet");
  assertEquals(req.search, { contextSize: CONFIG.smartSearch.webContextSize, images: CONFIG.smartSearch.webReturnImages });
  assert(!req.system.includes(INSTALL) && !req.user.includes(INSTALL), "no install id reaches the model");
});

Deno.test("answer: false asks for no answer and returns answer null", async () => {
  const h = harness();
  const res = await handleWebSearch(post({ ...BODY, answer: false }), h.deps);
  const body = await res.json();
  assertEquals(body.answer, null);
  assert(webSystemPrompt({ languageName: "French", level: "B1", answer: false }, CONFIG).includes(`Reply with exactly: ${NO_ANSWER}`));
});

// MARK: The AI answer always carries sources

Deno.test("an answer citing nothing is dropped: never an AI answer without sources", () => {
  const res = completion("Une réponse sans aucune source.");
  const results = webResults(res, CONFIG);
  assertEquals(webAnswer(res.text, res, results, { language: "fr", level: "B1" }, CONFIG), null);
});

Deno.test("an answer whose markers point past the citations is dropped", () => {
  const res = completion("Une réponse [7].");
  assertEquals(webAnswer(res.text, res, webResults(res, CONFIG), { language: "fr", level: "B1" }, CONFIG), null);
});

Deno.test("NO_ANSWER and an empty reply give no answer, the results still come back", async () => {
  for (const text of [NO_ANSWER, `${NO_ANSWER}.`, "   "]) {
    const h = harness({ llm: new StubLlm(completion(text)) });
    const body = await (await handleWebSearch(post(BODY), h.deps)).json();
    assertEquals(body.answer, null);
    assertEquals(body.results.length, 3);
  }
});

Deno.test("every answer that survives has at least one source, each a cited http(s) page", () => {
  const texts = ["A [1].", "B [2] [3].", "C [1][1].", "D [9] [2].", "E **gras** [3] (https://lien.fr/x)."];
  for (const t of texts) {
    const res = completion(t);
    const a = webAnswer(t, res, webResults(res, CONFIG), { language: "fr", level: "B1" }, CONFIG);
    assert(a !== null, t);
    assert(a!.sources.length >= 1, t);
    for (const s of a!.sources) assert(/^https?:\/\//.test(s.url) && s.site.length > 0, t);
    assert(!/\[\d+\]/.test(a!.text), "markers removed");
    assert(!a!.text.includes("**") && !a!.text.includes("https://"), "markdown and links removed");
  }
});

Deno.test("a long answer is cut at a sentence end within the limit", () => {
  const long = Array.from({ length: 40 }, (_, i) => `Phrase numéro ${i} assez longue pour remplir [1].`).join(" ");
  const res = completion(long);
  const a = webAnswer(long, res, webResults(res, CONFIG), { language: "fr", level: "B1" }, CONFIG)!;
  assert(a.text.length <= CONFIG.smartSearch.webAnswerMaxChars);
  assert(a.text.endsWith("."));
});

// MARK: Results parsing

Deno.test("results: deduped by URL, non-http dropped, capped, bare citations kept after structured results", () => {
  const res = completion("x", {
    citations: ["https://a.fr/1", "https://a.fr/1#frag", "ftp://nope.fr/x", "javascript:alert(1)", "https://b.fr/2/"],
    searchResults: [{ url: "https://a.fr/1/", title: "  Un   titre  ", date: " " }],
    images: [],
  });
  const out = webResults(res, CONFIG);
  assertEquals(out.map((r) => r.url), ["https://a.fr/1/", "https://b.fr/2/"]);
  assertEquals(out[0].title, "Un titre");
  assertEquals(out[0].date, null);
  const many = completion("x", { citations: Array.from({ length: 30 }, (_, i) => `https://s${i}.fr/p`), searchResults: [], images: [] });
  assertEquals(webResults(many, CONFIG).length, CONFIG.smartSearch.webMaxResults);
  assertEquals(siteOf("https://www.Exemple.FR/x"), "exemple.fr");
  assertEquals(siteOf("mailto:a@b.fr"), null);
});

// MARK: Cache

Deno.test("cache: a repeat (any case or spacing) is served from the cache, free and uncounted", async () => {
  const h = harness();
  const first = await (await handleWebSearch(post(BODY), h.deps)).json();
  const callsAfterFirst = h.limiter.calls.length;
  const second = await (await handleWebSearch(post({ ...BODY, q: "  RECETTE   poulet " }, { "x-okiri-install": OTHER_INSTALL }), h.deps)).json();
  assertEquals(second.cached, true);
  assertEquals({ ...second, cached: false }, first);
  assertEquals(h.llm!.requests.length, 1, "one upstream call for both");
  assertEquals(h.limiter.calls.length, callsAfterFirst, "a cache hit consumes no allowance");
  assertEquals(h.globals.length, 1);
  assertEquals(h.cache.puts, 1);
});

Deno.test("cache key: level, language and answer flag separate entries; no install id or IP in the key", async () => {
  const base = { language: "fr", level: "A2" as const, answer: true, cacheKey: "recette poulet" };
  const k = await webCacheKey(base);
  assert(/^[0-9a-f]{64}$/.test(k));
  assert(k !== await webCacheKey({ ...base, level: "B2" }));
  assert(k !== await webCacheKey({ ...base, answer: false }));
  assert(k !== await webCacheKey({ ...base, cacheKey: "autre" }));
  const h = harness();
  await handleWebSearch(post(BODY), h.deps);
  const stored = [...h.cache.store.values()][0].payload;
  const text = JSON.stringify(stored);
  assert(!text.includes(INSTALL) && !text.includes("203.0.113.7"), "the cached payload holds no install id or IP");
});

Deno.test("cache: an entry expires after the TTL and the next search goes live again", async () => {
  const h = harness();
  await handleWebSearch(post(BODY), h.deps);
  h.setNow(new Date(Date.parse("2026-12-08T10:20:30Z") + (CONFIG.smartSearch.webCacheTtlHours + 1) * 3_600_000));
  const body = await (await handleWebSearch(post(BODY), h.deps)).json();
  assertEquals(body.cached, false);
  assertEquals(h.llm!.requests.length, 2);
});

Deno.test("an upstream failure is not cached and costs no cache entry", async () => {
  const h = harness({ llm: new StubLlm(new Error("openrouter 500")) });
  const res = await handleWebSearch(post(BODY), h.deps);
  assertEquals(res.status, 502);
  assertEquals((await res.json()).error, "search_failed");
  assertEquals(h.cache.puts, 0);
});

Deno.test("the LLM day budget refusal answers 503 budget", async () => {
  const err = new Error("daily LLM budget reached");
  err.name = "BudgetExceeded";
  const h = harness({ llm: new StubLlm(err) });
  const res = await handleWebSearch(post(BODY), h.deps);
  assertEquals(res.status, 503);
  assertEquals((await res.json()).error, "budget");
});

// MARK: Caps

Deno.test("no key: a cached answer still serves; a live search answers 503 no_key and counts nothing", async () => {
  const warm = harness();
  await handleWebSearch(post(BODY), warm.deps);
  const h = harness({ llm: null });
  h.deps.cache = warm.cache;
  const hit = await handleWebSearch(post(BODY), h.deps);
  assertEquals(hit.status, 200);
  const miss = await handleWebSearch(post({ ...BODY, q: "autre chose" }), h.deps);
  assertEquals(miss.status, 503);
  assertEquals((await miss.json()).error, "no_key");
  assertEquals(h.limiter.calls.length, 0);
  assertEquals(h.globals.length, 0);
});

Deno.test("per-install cap: the install's minute window refuses with 429 install_cap and a retry-after", async () => {
  const h = harness();
  const perMinute = CONFIG.smartSearch.webInstallPerMinute;
  for (let i = 0; i < perMinute; i++) {
    const res = await handleWebSearch(post({ ...BODY, q: `requete ${i}` }), h.deps);
    assertEquals(res.status, 200, `search ${i}`);
  }
  const over = await handleWebSearch(post({ ...BODY, q: "une de trop" }), h.deps);
  assertEquals(over.status, 429);
  assertEquals((await over.json()).error, "install_cap");
  assert(Number(over.headers.get("retry-after")) >= 1);
  assertEquals(h.llm!.requests.length, perMinute, "the refused search reached no upstream");
  // Another install on the same IP still has room.
  const other = await handleWebSearch(post({ ...BODY, q: "une de trop" }, { "x-okiri-install": OTHER_INSTALL, "x-forwarded-for": "203.0.113.7" }), h.deps);
  assertEquals(other.status, 200);
});

Deno.test("per-install daily cap is overridable from a secret, and the day window uses it", async () => {
  const cfg = loadConfig((n) => ({ WEB_SEARCH_INSTALL_DAILY_CAP: "2", WEB_SEARCH_GLOBAL_DAILY_CAP: "7", WEB_SEARCH_IP_DAILY_CAP: "9" } as Record<string, string>)[n]);
  assertEquals(cfg.smartSearch.webInstallDailyCap, 2);
  assertEquals(cfg.smartSearch.webGlobalDailyCap, 7);
  assertEquals(cfg.smartSearch.webIpDailyCap, 9);
  const h = harness({ cfg });
  for (let i = 0; i < 2; i++) assertEquals((await handleWebSearch(post({ ...BODY, q: `jour ${i}` }), h.deps)).status, 200);
  // A minute later the minute window is fresh, the day window is not.
  h.setNow(new Date("2026-12-08T10:25:00Z"));
  const over = await handleWebSearch(post({ ...BODY, q: "jour 3" }), h.deps);
  assertEquals(over.status, 429);
  assertEquals((await over.json()).error, "install_cap");
  assertEquals(h.globals[0].cap, 7);
});

Deno.test("per-IP cap: many installs behind one address are refused with ip_cap; the IP is stored only as a salted hash", async () => {
  const cfg = loadConfig((n) => (n === "WEB_SEARCH_IP_DAILY_CAP" ? "3" : undefined));
  const h = harness({ cfg });
  const installs = ["11111111-1111-4111-8111-111111111111", "22222222-2222-4222-8222-222222222222",
    "33333333-3333-4333-8333-333333333333", "44444444-4444-4444-8444-444444444444"];
  const statuses: number[] = [];
  let last: Response | null = null;
  for (const [i, id] of installs.entries()) {
    last = await handleWebSearch(post({ ...BODY, q: `ip ${i}` }, { "x-okiri-install": id, "x-forwarded-for": "198.51.100.4" }), h.deps);
    statuses.push(last.status);
  }
  assertEquals(statuses, [200, 200, 200, 429]);
  assertEquals((await last!.json()).error, "ip_cap");
  const ipSubjects = [...new Set(h.limiter.calls.filter((c) => c.subject.startsWith("ip:")).map((c) => c.subject))];
  assertEquals(ipSubjects.length, 1);
  assert(/^ip:[0-9a-f]{40}$/.test(ipSubjects[0]));
  assert(!ipSubjects[0].includes("198.51.100.4"));
  assertEquals(ipSubjects[0], await ipSubject("198.51.100.4", "test-salt"));
  assert(ipSubjects[0] !== await ipSubject("198.51.100.4", "another-salt"), "the salt changes the hash");
});

Deno.test("global daily cap: a full day answers 429 global_cap with the seconds to UTC midnight, and nothing upstream", async () => {
  const h = harness({ globalAllow: false });
  const res = await handleWebSearch(post(BODY), h.deps);
  assertEquals(res.status, 429);
  assertEquals((await res.json()).error, "global_cap");
  assertEquals(Number(res.headers.get("retry-after")), 86_400 - (10 * 3600 + 20 * 60 + 30));
  assertEquals(h.globals[0], { kind: WEB_SEARCH_COUNTER, day: "2026-12-08", cap: CONFIG.smartSearch.webGlobalDailyCap });
  assertEquals(h.llm!.requests.length, 0);
});

Deno.test("a failing limiter or counter refuses (fail closed) without an upstream call", async () => {
  const h = harness();
  h.limiter.throws = true;
  const res = await handleWebSearch(post(BODY), h.deps);
  assertEquals(res.status, 503);
  assertEquals((await res.json()).error, "limiter_unavailable");
  const g = harness({ globalThrows: true });
  const res2 = await handleWebSearch(post(BODY), g.deps);
  assertEquals(res2.status, 503);
  assertEquals(h.llm!.requests.length + g.llm!.requests.length, 0);
});

// MARK: Device and server agree

Deno.test("the device's smart search constants match the server's (query length, search topics)", () => {
  const tuning = Deno.readTextFileSync(new URL("../../../../ios/Okiri/Services/Tuning.swift", import.meta.url));
  const swift = (name: string): number => {
    const m = new RegExp(`static let ${name}: Int = ([0-9_]+)`).exec(tuning);
    assert(m, `${name} not found in Tuning.swift`);
    return Number(m[1].replaceAll("_", ""));
  };
  assertEquals(swift("smartSearchMinQueryChars"), CONFIG.search.minQueryChars);
  assertEquals(swift("smartSearchMaxQueryChars"), CONFIG.search.maxQueryChars);
  assertEquals(swift("feedSearchTopicsMax"), CONFIG.feedV2.maxSearchTopics);
});

// MARK: The shared limiter helpers

Deno.test("anon limits: install id from the header (or the body), windows, and a 0 cap allows nothing", async () => {
  assertEquals(installIdFrom(new Request("https://x", { headers: { "x-okiri-install": INSTALL.toUpperCase() } })), INSTALL);
  assertEquals(installIdFrom(new Request("https://x"), INSTALL), INSTALL);
  assertEquals(installIdFrom(new Request("https://x"), "nope"), null);
  assertEquals(windows(5, 25), [{ windowSeconds: 60, max: 5 }, { windowSeconds: 86_400, max: 25 }]);
  assertEquals(windows(0, 25), [{ windowSeconds: 86_400, max: 25 }]);
  assertEquals(windowStartIso(new Date("2026-12-08T10:20:30Z"), 60), "2026-12-08T10:20:00.000Z");
  const limiter = new MemoryLimiter();
  const off = await consumeWindows(limiter, "i:x", "video_search", windows(0, 0), new Date());
  assertEquals(off.ok, false);
  assertEquals(limiter.calls.length, 0);
});

Deno.test("a learner search cannot use a fallback processor or weaken retention preferences", async () => {
  const h = harness();
  let forwarded = 0;
  const calls: RequestInit[] = [];
  const client = new OpenRouterClient("fixture", "https://okiri.app", (_url, init) => {
    calls.push(init!);
    return Promise.resolve(new Response("{}", { status: 503 }));
  }, null);
  h.deps.llm = new FailoverLlm([
    { provider: "openrouter", slot: "web-primary", client },
    { provider: "other", slot: "web-alternate", client: {
      complete() { forwarded++; return Promise.resolve(completion("fixture")); },
    } },
  ]);
  const res = await handleWebSearch(post({ ...BODY, provider: { allow_fallbacks: true } }), h.deps);
  assertEquals(forwarded, 0);
  assertEquals(res.status, 502);
  assertEquals(calls.length, 1);
  assertEquals(calls[0].redirect, "error");
  assertEquals(JSON.parse(String(calls[0].body)).provider,
    { data_collection: "deny", zdr: true, only: ["perplexity"], allow_fallbacks: false });
  assertEquals(h.cache.puts, 0);
});

Deno.test("the configured learner web processor must match the disclosure", async () => {
  const cfg = structuredClone(CONFIG);
  Object.assign(cfg.smartSearch, { webModel: "other/not-approved" });
  const h = harness({ cfg });
  assertEquals((await handleWebSearch(post(BODY), h.deps)).status, 503);
  assertEquals(h.llm!.requests, []);
  assertEquals(h.globals, []);
});

Deno.test("a missing IP cannot bypass either live search limit", async () => {
  const h = harness();
  const res = await handleWebSearch(post(BODY, { "x-okiri-install": INSTALL }), h.deps);
  assertEquals(res.status, 503);
  assertEquals((await res.json()).error, "limiter_unavailable");
  assertEquals(h.llm!.requests, []);
  assertEquals(h.limiter.calls, []);
  assertEquals(h.globals, []);
});

Deno.test("distinct accented queries do not share a web answer or echo a different learner's query", async () => {
  const h = harness();
  await handleWebSearch(post({ ...BODY, q: "tést" }), h.deps);
  const second = await (await handleWebSearch(post({ ...BODY, q: "test" }), h.deps)).json();
  assertEquals(second.cached, false);
  assertEquals(second.query, "test");
  assertEquals(h.llm!.requests.length, 2);
});
