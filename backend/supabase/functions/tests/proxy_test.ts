// The key proxies: auth, allow-lists, rate limiting, secret handling and what leaves the function.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import {
  allowedLiveModels, handleGeminiLiveToken, handleLlm, handleNews, handleStt, handleTranscript, handleTts, handleYouTube,
  validateNews, validateYouTube, windowStart,
} from "../_shared/proxy.ts";
import type { ProxyDeps } from "../_shared/proxy.ts";
import { CONFIG } from "../_shared/config.ts";
import { budgetStub } from "./support/budget_stub.ts";

const SECRETS: Record<string, string> = {
  OPENROUTER_API_KEY: "sk-or-SECRET", ELEVENLABS_API_KEY: "xi-SECRET", YOUTUBE_API_KEY: "yt-SECRET",
  NEWSAPI_KEY: "news-SECRET", SUPADATA_API_KEY: "sd-SECRET", GEMINI_API_KEY: "gem-SECRET",
};

type Upstream = { status: number; body?: BodyInit | null; json?: unknown };
function harness(opts: { user?: string | null; allow?: boolean; limiterThrows?: boolean; upstream?: Upstream | "throw"; secrets?: Record<string, string> } = {}) {
  const calls: { url: string; init: RequestInit }[] = [];
  const consumed: { service: string; secs: number; cap: number }[] = [];
  const deps: ProxyDeps = {
    aiConsent: () => Promise.resolve(true),
    userId: () => Promise.resolve(opts.user === undefined ? "user-1" : opts.user),
    consume: (_u, service, _w, secs, cap) => {
      if (opts.limiterThrows) throw new Error("db down");
      consumed.push({ service, secs, cap });
      return Promise.resolve(opts.allow !== false);
    },
    secret: (n) => (opts.secrets ?? SECRETS)[n],
    fetch: ((url: string, init: RequestInit) => {
      calls.push({ url: String(url), init });
      if (opts.upstream === "throw") return Promise.reject(new Error("net"));
      const u = opts.upstream ?? { status: 200, json: {} };
      return Promise.resolve(new Response(u.json !== undefined ? JSON.stringify(u.json) : u.body ?? null, { status: u.status }));
    }) as typeof fetch,
    now: () => new Date("2026-03-01T10:20:30Z"),
    ...budgetStub().deps,
  };
  return { deps, calls, consumed };
}
const post = (body: unknown) => new Request("https://x/fn", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) });
const get = (qs: string) => new Request(`https://x/fn?${qs}`);
const llmBody = { model: "openai/gpt-4o-mini", messages: [{ role: "user", content: "hi" }], temperature: 0.3 };
const OK_LLM: Upstream = { status: 200, json: { id: "x", usage: { cost: 1 }, choices: [{ message: { content: "bonjour" } }] } };

async function expectNoSecret(res: Response) {
  const text = await res.clone().text();
  for (const v of Object.values(SECRETS)) assert(!text.includes(v), "a secret leaked in the body");
  for (const [, v] of res.headers) for (const s of Object.values(SECRETS)) assert(!v.includes(s), "a secret leaked in a header");
}

Deno.test("every proxy refuses a caller without a signed-in user, before any upstream call", async () => {
  const cases: [string, (d: ProxyDeps) => Promise<Response>][] = [
    ["llm", (d) => handleLlm(post(llmBody), d)],
    ["tts", (d) => handleTts(post({ text: "a", voice_id: CONFIG.proxy.tts.allowedVoices[0] }), d)],
    ["stt", (d) => handleStt(post({}), d)],
    ["youtube", (d) => handleYouTube(get("endpoint=videos&part=snippet&chart=mostPopular"), d)],
    ["news", (d) => handleNews(get("q=a"), d)],
    ["transcript", (d) => handleTranscript(get("endpoint=transcript&videoId=dQw4w9WgXcQ&lang=fr"), d)],
    ["gemini", (d) => handleGeminiLiveToken(post({}), d)],
  ];
  for (const [name, run] of cases) {
    const h = harness({ user: null });
    const res = await run(h.deps);
    assertEquals(res.status, 401, name);
    assertEquals(h.calls.length, 0, name);
    assertEquals(h.consumed.length, 0, name);
  }
});

Deno.test("methods: wrong verb is 405, OPTIONS is the CORS preflight", async () => {
  const h = harness();
  assertEquals((await handleLlm(get("a=b"), h.deps)).status, 405);
  assertEquals((await handleNews(post({}), h.deps)).status, 405);
  assertEquals((await handleLlm(new Request("https://x/fn", { method: "OPTIONS" }), h.deps)).status, 204);
});

Deno.test("llm: forwards only allow-listed fields with the secret key and returns only the text", async () => {
  const h = harness({ upstream: OK_LLM });
  const res = await handleLlm(post({ ...llmBody, stream: true, tools: [1], transforms: ["x"], max_tokens: 99 }), h.deps);
  assertEquals(res.status, 200);
  await expectNoSecret(res);
  assertEquals(await res.json(), { choices: [{ message: { content: "bonjour" } }] });
  const sent = JSON.parse(String(h.calls[0].init.body));
  assertEquals(Object.keys(sent).sort(), ["max_tokens", "messages", "model", "provider", "temperature", "usage"]);
  assertEquals(sent.usage, { include: true }, "the real cost is asked for (M2)");
  assertEquals(sent.provider, { data_collection: "deny", zdr: true, allow_fallbacks: false, only: ["openai"] });
  assertEquals(h.calls[0].init.redirect, "error");
  assertEquals(sent.max_tokens, 99);
  assertEquals(h.calls[0].url, CONFIG.proxy.llm.url);
  assertEquals((h.calls[0].init.headers as Record<string, string>).authorization, "Bearer sk-or-SECRET");
});

Deno.test("llm: model, role, size and temperature validation (400, no allowance spent)", async () => {
  const bad: unknown[] = [
    { ...llmBody, model: "anthropic/claude-opus" },
    { ...llmBody, model: undefined },
    { ...llmBody, messages: [] },
    { ...llmBody, messages: [{ role: "tool", content: "x" }] },
    { ...llmBody, messages: [{ role: "user", content: 5 }] },
    { ...llmBody, messages: [{ role: "user", content: "x".repeat(CONFIG.proxy.llm.maxTotalChars + 1) }] },
    { ...llmBody, temperature: 9 },
    { ...llmBody, max_tokens: CONFIG.proxy.llm.maxOutputTokens + 1 },
  ];
  for (const b of bad) {
    const h = harness();
    assertEquals((await handleLlm(post(b), h.deps)).status, 400, JSON.stringify(b).slice(0, 60));
    assertEquals(h.consumed.length, 0);
    assertEquals(h.calls.length, 0);
  }
  const h = harness();
  assertEquals((await handleLlm(new Request("https://x/fn", { method: "POST", body: "not json" }), h.deps)).status, 400);
});

Deno.test("rate limit: 429 with Retry-After and no upstream call; the limiter failing closes the door", async () => {
  const h = harness({ allow: false });
  const res = await handleLlm(post(llmBody), h.deps);
  assertEquals(res.status, 429);
  assert(Number(res.headers.get("retry-after")) >= 1);
  assertEquals(h.calls.length, 0);
  const broken = harness({ limiterThrows: true });
  assertEquals((await handleLlm(post(llmBody), broken.deps)).status, 503);
  assertEquals(broken.calls.length, 0);
});

Deno.test("rate limit: every configured window is charged, per service", async () => {
  const h = harness({ upstream: OK_LLM });
  await handleLlm(post(llmBody), h.deps);
  assertEquals(h.consumed.map((c) => [c.service, c.secs, c.cap]), CONFIG.proxy.llm.limits.map((l) => ["llm", l.windowSeconds, l.max]));
  const y = harness({ upstream: { status: 200, json: { items: [] } } });
  await handleYouTube(get("endpoint=search&part=snippet&type=video&q=a"), y.deps);
  assertEquals(y.consumed[0].service, "youtube_search");
  assertEquals(y.consumed[0].cap, CONFIG.proxy.youtube.searchLimits[0].max);
  const l = harness({ upstream: { status: 200, json: { items: [] } } });
  await handleYouTube(get("endpoint=videos&part=snippet&chart=mostPopular"), l.deps);
  assertEquals(l.consumed[0].service, "youtube_list");
});

Deno.test("windowStart floors to the window", () => {
  const now = new Date("2026-03-01T10:20:30Z");
  assertEquals(windowStart(now, 60), "2026-03-01T10:20:00.000Z");
  assertEquals(windowStart(now, 3600), "2026-03-01T10:00:00.000Z");
  assertEquals(windowStart(now, 86400), "2026-03-01T00:00:00.000Z");
});

Deno.test("a missing secret is 503 'service not configured' and names nothing", async () => {
  const h = harness({ secrets: {} });
  const res = await handleLlm(post(llmBody), h.deps);
  assertEquals(res.status, 503);
  assertEquals(await res.json(), { error: "service not configured" });
  assertEquals(h.calls.length, 0);
});

Deno.test("upstream failures map to client-safe statuses and carry no upstream body", async () => {
  const cases: [number, number][] = [[401, 502], [403, 502], [429, 429], [500, 502], [503, 502], [402, 503], [400, 400]];
  for (const [up, want] of cases) {
    const h = harness({ upstream: { status: up, json: { error: "upstream said xi-SECRET" } } });
    const res = await handleLlm(post(llmBody), h.deps);
    assertEquals(res.status, want, `upstream ${up}`);
    assertEquals(await res.json(), { error: "upstream error" });
  }
  assertEquals((await handleLlm(post(llmBody), harness({ upstream: "throw" }).deps)).status, 504);
  assertEquals((await handleLlm(post(llmBody), harness({ upstream: { status: 200, json: { choices: [] } } }).deps)).status, 502);
});

Deno.test("tts: allow-listed voice and model, clamped settings, audio out, key in header only", async () => {
  const voice = CONFIG.proxy.tts.allowedVoices[1];
  const h = harness({ upstream: { status: 200, body: new Uint8Array([1, 2, 3]) } });
  const res = await handleTts(post({ text: " Bonjour ", voice_id: voice, model_id: "eleven_multilingual_v2", voice_settings: { stability: 0.4, style: 0.1 } }), h.deps);
  assertEquals(res.status, 200);
  assertEquals(res.headers.get("content-type"), "audio/mpeg");
  assertEquals(new Uint8Array(await res.arrayBuffer()), new Uint8Array([1, 2, 3]));
  assertEquals(h.calls[0].url, `${CONFIG.proxy.tts.baseUrl}/${voice}`);
  assertEquals((h.calls[0].init.headers as Record<string, string>)["xi-api-key"], "xi-SECRET");
  const sent = JSON.parse(String(h.calls[0].init.body));
  assertEquals(sent.text, "Bonjour");
  assertEquals(sent.voice_settings.stability, 0.4);
  for (const b of [
    { text: "a", voice_id: "someone-elses-voice" },
    { text: "", voice_id: voice },
    { text: "a".repeat(CONFIG.proxy.tts.maxTextChars + 1), voice_id: voice },
    { text: "a", voice_id: voice, model_id: "eleven_turbo_v9" },
    { text: "a", voice_id: voice, voice_settings: { stability: 5 } },
  ]) assertEquals((await handleTts(post(b), harness().deps)).status, 400);
  assertEquals((await handleTts(post({ text: "a", voice_id: voice }), harness({ upstream: { status: 200, body: new Uint8Array() } }).deps)).status, 502);
});

function sttRequest(parts: Record<string, string | Blob>) {
  const form = new FormData();
  for (const [k, v] of Object.entries(parts)) form.set(k, v);
  return new Request("https://x/fn", { method: "POST", body: form });
}

Deno.test("stt: the proxy picks the current model (not scribe_v1), forwards the file, returns only text", async () => {
  const h = harness({ upstream: { status: 200, json: { text: "  salut ", words: [1], language_probability: 1 } } });
  const res = await handleStt(sttRequest({ file: new Blob([new Uint8Array([1, 2])]), language_code: "fra", model_id: "scribe_v1" }), h.deps);
  assertEquals(res.status, 200);
  assertEquals(await res.json(), { text: "  salut " });
  const sent = h.calls[0].init.body as FormData;
  assertEquals(sent.get("model_id"), CONFIG.proxy.stt.model);
  assert((CONFIG.proxy.stt.model as string) !== "scribe_v1");
  assertEquals(sent.get("language_code"), "fra");
  assert(sent.get("file") instanceof Blob);
  assertEquals((h.calls[0].init.headers as Record<string, string>)["xi-api-key"], "xi-SECRET");
});

Deno.test("stt: rejects a missing, empty, oversized or oddly-tagged upload", async () => {
  const ok = new Blob([new Uint8Array([1])]);
  assertEquals((await handleStt(sttRequest({ language_code: "fra" }), harness().deps)).status, 400);
  assertEquals((await handleStt(sttRequest({ file: new Blob([]) }), harness().deps)).status, 400);
  assertEquals((await handleStt(sttRequest({ file: ok, language_code: "../x" }), harness().deps)).status, 400);
  assertEquals((await handleStt(post({ a: 1 }), harness().deps)).status, 400);
  const big = new Blob([new Uint8Array(CONFIG.proxy.stt.maxAudioBytes + 1)]);
  const h = harness();
  assertEquals((await handleStt(sttRequest({ file: big }), h.deps)).status, 413);
  assertEquals(h.consumed.length, 0);
});

Deno.test("youtube: only allow-listed endpoints and parameters; the key is added server-side; safeSearch cannot be dropped", async () => {
  const h = harness({ upstream: { status: 200, json: { items: [{ id: "a" }] } } });
  const res = await handleYouTube(get("endpoint=search&part=snippet&type=video&q=crêpes&maxResults=10&regionCode=FR&relevanceLanguage=fr&videoDuration=short"), h.deps);
  assertEquals(res.status, 200);
  await expectNoSecret(res);
  assertEquals(await res.json(), { items: [{ id: "a" }] });
  const url = new URL(h.calls[0].url);
  assertEquals(url.pathname, "/youtube/v3/search");
  assertEquals(url.searchParams.get("key"), "yt-SECRET");
  assertEquals(url.searchParams.get("safeSearch"), "strict");
  assertEquals(url.searchParams.get("q"), "crêpes");
  assert(!url.searchParams.has("endpoint"));
  const loose = validateYouTube(new URLSearchParams("endpoint=search&part=snippet&type=video&safeSearch=none"));
  assert(loose.ok && loose.query.get("safeSearch") === "strict");
  const moderate = validateYouTube(new URLSearchParams("endpoint=search&part=snippet&type=video&safeSearch=moderate"));
  assert(moderate.ok && moderate.query.get("safeSearch") === "moderate");
});

Deno.test("youtube: rejects other endpoints, extra params, bad parts, ids and sizes", () => {
  const bad = [
    "endpoint=channels&part=snippet&id=UC",
    "endpoint=videos&part=snippet&chart=mostPopular&key=EVIL",
    "endpoint=videos&part=snippet&chart=mostPopular&forContentOwner=true",
    "endpoint=videos&part=fileDetails&chart=mostPopular",
    "endpoint=videos&part=snippet",
    "endpoint=videos&part=snippet&chart=mostPopular&id=dQw4w9WgXcQ",
    "endpoint=videos&part=snippet&id=short",
    "endpoint=videos&part=snippet&chart=mostPopular&maxResults=500",
    "endpoint=videos&part=snippet&chart=mostPopular&regionCode=FRA",
    "endpoint=videos&part=snippet&chart=mostPopular&regionCode=FR&regionCode=US",
    "endpoint=search&part=snippet&type=channel",
    "endpoint=search&part=snippet&type=video&videoDuration=forever",
    "endpoint=search&part=snippet&type=video&q=" + "a".repeat(301),
    "",
  ];
  for (const qs of bad) assert(!validateYouTube(new URLSearchParams(qs)).ok, qs);
  const good = validateYouTube(new URLSearchParams("endpoint=videos&part=snippet,contentDetails&id=dQw4w9WgXcQ,aaaaaaaaaaa&maxResults=50"));
  assert(good.ok);
});

Deno.test("news: allow-listed query only, key in a header, never in the URL", async () => {
  const h = harness({ upstream: { status: 200, json: { articles: [] } } });
  const res = await handleNews(get("q=élections&language=fr&sortBy=relevancy&pageSize=20"), h.deps);
  assertEquals(res.status, 200);
  const url = new URL(h.calls[0].url);
  assertEquals(url.origin + url.pathname, CONFIG.proxy.news.url);
  assert(!h.calls[0].url.includes("NEWS-SECRET") && !h.calls[0].url.includes("news-SECRET"));
  assertEquals((h.calls[0].init.headers as Record<string, string>)["x-api-key"], "news-SECRET");
  for (const qs of ["q=", "q=a&language=xx", "q=a&sortBy=popularity", "q=a&pageSize=100", "q=a&apiKey=EVIL", "q=a&domains=evil.com"]) {
    assertEquals((await handleNews(get(qs), harness().deps)).status, 400, qs);
  }
});

Deno.test("news: a request that names no language is for the default target language (FE-21)", () => {
  const r = validateNews(new URLSearchParams("q=a"));
  assert(r.ok);
  assertEquals(r.query.get("language"), CONFIG.defaultLanguage);
});

Deno.test("transcript: videoId and lang are validated, text=false is forced, 404 means no captions", async () => {
  const h = harness({ upstream: { status: 200, json: { content: [], lang: "fr" } } });
  const res = await handleTranscript(get("endpoint=transcript&videoId=dQw4w9WgXcQ&lang=fr&text=true"), h.deps);
  assertEquals(res.status, 200);
  const url = new URL(h.calls[0].url);
  assertEquals(url.pathname, "/v1/youtube/transcript");
  assertEquals(url.searchParams.get("text"), "false");
  assertEquals((h.calls[0].init.headers as Record<string, string>)["x-api-key"], "sd-SECRET");
  for (const qs of [
    "endpoint=transcript&videoId=short&lang=fr", "endpoint=transcript&videoId=dQw4w9WgXcQ&lang=FR1",
    "endpoint=usage&videoId=dQw4w9WgXcQ&lang=fr", "endpoint=transcript&videoId=dQw4w9WgXcQ&lang=fr&url=evil",
  ]) assertEquals((await handleTranscript(get(qs), harness().deps)).status, 400, qs);
  const none = await handleTranscript(get("endpoint=transcript&videoId=dQw4w9WgXcQ&lang=fr"), harness({ upstream: { status: 404 } }).deps);
  assertEquals(none.status, 404);
});

Deno.test("the French release cannot open direct Gemini Live sessions, even with general AI permission", async () => {
  const h = harness({ upstream: { status: 200, json: { name: "unused" } } });
  const res = await handleGeminiLiveToken(post({}), h.deps);
  assertEquals(res.status, 403);
  assertEquals(h.consumed, []);
  assertEquals(h.calls, []);
});

Deno.test("gemini-live-token: needs a user, is rate limited, mints a locked single-use token and never returns the key", async () => {
  const live = (req: Request, deps: ProxyDeps) => handleGeminiLiveToken(req, deps, { ...CONFIG.proxy.geminiLive, enabled: true });
  const denied = harness();
  denied.deps.aiConsent = () => Promise.resolve(false);
  assertEquals((await live(post({}), denied.deps)).status, 403);
  assertEquals(denied.calls, []);
  const h = harness({ upstream: { status: 200, json: { name: "auth_tokens/abc123" } } });
  const res = await live(post({}), h.deps);
  assertEquals(res.status, 200);
  const out = await res.json();
  assertEquals(out.token, "auth_tokens/abc123");
  assertEquals(out.model, CONFIG.proxy.geminiLive.allowedModels[0]);
  assertEquals(out.expireTime, "2026-03-01T10:50:30.000Z");
  assertEquals(out.newSessionExpireTime, "2026-03-01T10:21:30.000Z");
  assert(!JSON.stringify(out).includes("gem-SECRET"));
  assertEquals(h.calls[0].url, CONFIG.proxy.geminiLive.url);
  assertEquals((h.calls[0].init.headers as Record<string, string>)["x-goog-api-key"], "gem-SECRET");
  const sent = JSON.parse(String(h.calls[0].init.body));
  assertEquals(sent.uses, 1);
  assertEquals(sent.bidiGenerateContentSetup.model, `models/${CONFIG.proxy.geminiLive.allowedModels[0]}`);
  assertEquals(h.consumed.map((c) => c.service), ["gemini_live", "gemini_live", "gemini_live"]);
  // An empty body also works; a model outside the allow-list does not.
  assertEquals((await live(new Request("https://x/fn", { method: "POST" }), harness({ upstream: { status: 200, json: { name: "t" } } }).deps)).status, 200);
  assertEquals((await live(post({ model: "gemini-9-ultra" }), harness().deps)).status, 400);
  assertEquals((await live(post({}), harness({ allow: false }).deps)).status, 429);
  assertEquals((await live(post({}), harness({ upstream: { status: 200, json: {} } }).deps)).status, 502);
});

Deno.test("gemini live models: the secret list replaces the default and models/ prefixes are dropped", () => {
  assertEquals(allowedLiveModels(undefined), [...CONFIG.proxy.geminiLive.allowedModels]);
  assertEquals(allowedLiveModels(" models/a-live , b-live ,"), ["a-live", "b-live"]);
});
