// The reliability layer: key chains, failover, the circuit breaker, events, and the proxies using the standby key.

import { assert, assertEquals, assertRejects } from "jsr:@std/assert@1.0.13";
import {
  breaker, CircuitBreaker, FailoverLlm, fetchWithKeys, isAlertStatus, isFailoverStatus, keyChain, orderByHealth, setReliabilitySink,
} from "../_shared/reliability.ts";
import type { ProviderEvent } from "../_shared/reliability.ts";
import { LlmError, OpenRouterClient, StubLlm } from "../_shared/llm.ts";
import type { LlmClient, LlmRequest } from "../_shared/llm.ts";
import { BudgetExceeded } from "../_shared/metered_llm.ts";
import { handleLlm, handleStt, handleTts } from "../_shared/proxy.ts";
import type { ProxyDeps } from "../_shared/proxy.ts";
import { CONFIG, RELIABILITY_CONFIG } from "../_shared/config.ts";
import { budgetStub } from "./support/budget_stub.ts";

function capture(): ProviderEvent[] {
  const events: ProviderEvent[] = [];
  setReliabilitySink({ event: (e) => events.push(e) }, "test");
  breaker.reset();
  return events;
}

const env = (m: Record<string, string>) => (n: string) => m[n];

Deno.test("key chain: primary then NAME_STANDBY; blanks and duplicates dropped", () => {
  assertEquals(keyChain(env({ K: " a ", K_STANDBY: "b" }), "K"), [{ slot: "primary", key: "a" }, { slot: "standby", key: "b" }]);
  assertEquals(keyChain(env({ K: "a", K_STANDBY: "a" }), "K"), [{ slot: "primary", key: "a" }], "the same key twice is one key");
  assertEquals(keyChain(env({ K_STANDBY: "b" }), "K"), [{ slot: "standby", key: "b" }], "a standby alone still serves");
  assertEquals(keyChain(env({ K: "  " }), "K"), []);
  assertEquals(RELIABILITY_CONFIG.standbySuffix, "_STANDBY");
});

Deno.test("failover statuses: key, credit, rate, server and network failures move on; request errors do not", () => {
  for (const s of [401, 402, 403, 408, 429, 500, 502, 503, 504, null]) assert(isFailoverStatus(s), String(s));
  for (const s of [400, 404, 413, 422]) assert(!isFailoverStatus(s), String(s));
  assert(isAlertStatus(401) && isAlertStatus(402));
  assert(!isAlertStatus(429) && !isAlertStatus(500) && !isAlertStatus(null));
});

Deno.test("circuit breaker: opens after N failures in a row, is tried last while open, closes after the cooldown or a success", () => {
  const b = new CircuitBreaker(2, 1_000);
  const chain = [{ slot: "primary" }, { slot: "standby" }];
  b.record("p/primary", false, 0);
  assertEquals(orderByHealth("p", chain, 10, b).map((k) => k.slot), ["primary", "standby"], "one failure: still first");
  b.record("p/primary", false, 10);
  assert(b.isOpen("p/primary", 500));
  assertEquals(orderByHealth("p", chain, 500, b).map((k) => k.slot), ["standby", "primary"], "open: tried last, never dropped");
  assert(!b.isOpen("p/primary", 1_011), "the cooldown ends");
  b.record("p/primary", true, 1_100);
  b.record("p/primary", false, 1_200);
  assert(!b.isOpen("p/primary", 1_201), "a success resets the count");
});

Deno.test("fetchWithKeys: a refused primary fails over to the standby and reports both", async () => {
  const events = capture();
  const tried: string[] = [];
  const r = await fetchWithKeys("openrouter", [{ slot: "primary", key: "k1" }, { slot: "standby", key: "k2" }], (k) => {
    tried.push(k);
    return Promise.resolve(new Response(k === "k1" ? "no credits" : "ok", { status: k === "k1" ? 402 : 200 }));
  }, { source: "unit" });
  assertEquals(tried, ["k1", "k2"]);
  assertEquals(r.res?.status, 200);
  assertEquals(r.key, "k2");
  assertEquals(events.map((e) => [e.slot, e.status, e.outcome]), [["primary", 402, "failover"], ["standby", 200, "recovered"]]);
  assert(events.every((e) => e.source === "unit" && !JSON.stringify(e).includes("k1")), "no key value in events");
});

Deno.test("fetchWithKeys: a 400 is returned at once; the last failure is reported as failed; network failures fail over", async () => {
  const events = capture();
  const chain = [{ slot: "primary", key: "k1" }, { slot: "standby", key: "k2" }];
  let n = 0;
  let r = await fetchWithKeys("x", chain, () => (n++, Promise.resolve(new Response("bad", { status: 400 }))));
  assertEquals([n, r.res?.status, events.length], [1, 400, 0]);
  r = await fetchWithKeys("x", chain, (k) => Promise.resolve(k === "k1" ? null : new Response("", { status: 503 })));
  assertEquals(r.res?.status, 503);
  assertEquals(events.map((e) => [e.slot, e.status, e.outcome]), [["primary", null, "failover"], ["standby", 503, "failed"]]);
});

Deno.test("fetchWithKeys: a primary with an open circuit is tried after the standby", async () => {
  capture();
  const chain = [{ slot: "primary", key: "k1" }, { slot: "standby", key: "k2" }];
  const fail = (k: string) => Promise.resolve(new Response("", { status: k === "k1" ? 401 : 200 }));
  for (let i = 0; i < RELIABILITY_CONFIG.breaker.openAfterFailures; i++) await fetchWithKeys("cb", chain, fail, { now: () => 0 });
  const tried: string[] = [];
  await fetchWithKeys("cb", chain, (k) => (tried.push(k), fail(k)), { now: () => 1 });
  assertEquals(tried, ["k2"], "the standby answers first; the dead primary adds no latency");
  breaker.reset();
});

function failing(status: number | null, message = "openrouter " + status): LlmClient {
  return { complete: () => Promise.reject(new LlmError(message, status)) };
}

const REQ: LlmRequest = { task: "piece", system: "s", user: "u", json: true };

Deno.test("FailoverLlm: the standby client answers a 402; a 400 or a budget refusal is thrown at once", async () => {
  const events = capture();
  const ok = new StubLlm({ piece: "{\"headline\":\"x\"}" });
  const llm = new FailoverLlm([
    { provider: "openrouter", slot: "primary", client: failing(402) },
    { provider: "openrouter", slot: "standby", client: ok },
  ], { source: "unit" });
  const res = await llm.complete(REQ);
  assertEquals(res.text, "{\"headline\":\"x\"}");
  assertEquals(events.map((e) => [e.slot, e.outcome]), [["primary", "failover"], ["standby", "recovered"]]);

  const second = new StubLlm();
  const bad = new FailoverLlm([{ provider: "o", slot: "primary", client: failing(400) }, { provider: "o", slot: "standby", client: second }]);
  await assertRejects(() => bad.complete(REQ), LlmError, "openrouter 400");
  assertEquals(second.calls.length, 0, "a bad request is not retried on another key");

  const budget = new FailoverLlm([{ provider: "o", slot: "primary", client: { complete: () => Promise.reject(new BudgetExceeded()) } }, { provider: "o", slot: "standby", client: second }]);
  await assertRejects(() => budget.complete(REQ), BudgetExceeded);
  assertEquals(second.calls.length, 0);

  const empty = new FailoverLlm([{ provider: "o", slot: "primary", client: failing(null, "empty completion") }, { provider: "o", slot: "standby", client: second }]);
  await assertRejects(() => empty.complete(REQ), LlmError, "empty completion");
  assertEquals(second.calls.length, 0, "an empty reply is the model's answer, not an outage");

  events.length = 0;
  const all = new FailoverLlm([{ provider: "o", slot: "primary", client: failing(402) }, { provider: "o", slot: "standby", client: failing(401) }]);
  await assertRejects(() => all.complete(REQ), LlmError, "openrouter 401");
  assertEquals(events.map((e) => [e.slot, e.status, e.outcome]), [["primary", 402, "failover"], ["standby", 401, "failed"]]);
  breaker.reset();
});

Deno.test("OpenRouterClient on a fallback endpoint: its base URL and models, no OpenRouter-only fields; no model → LlmError", async () => {
  const sent: { url: string; body: Record<string, unknown> }[] = [];
  const fetchFn = (url: string, init?: RequestInit) => {
    sent.push({ url, body: JSON.parse(String(init?.body)) });
    return Promise.resolve(new Response(JSON.stringify({ choices: [{ message: { content: "hi" } }], usage: { prompt_tokens: 1, completion_tokens: 2 } })));
  };
  const c = new OpenRouterClient("k", "https://okiri.app", fetchFn, { data_collection: "deny" } as never, {
    baseUrl: "https://fallback.example/v1", openRouterExtras: false, models: { writer: "w-model", judge: "j-model" },
  });
  await c.complete({ ...REQ, search: { domains: ["a.com"] } });
  await c.complete({ task: "judge", system: "s", user: "u" });
  assertEquals(sent[0].url, "https://fallback.example/v1/chat/completions");
  assertEquals(sent[0].body.model, "w-model");
  assertEquals(sent[1].body.model, "j-model");
  for (const k of ["usage", "provider", "search_domain_filter"]) assert(!(k in sent[0].body), k);
  await assertRejects(() => c.complete({ task: "research", system: "s", user: "u" }), LlmError, "no research model");
  assertEquals(sent.length, 2);
  // The default endpoint is unchanged: OpenRouter's URL and extras.
  const d = new OpenRouterClient("k", "https://okiri.app", fetchFn);
  await d.complete(REQ);
  assertEquals(sent[2].url, `${CONFIG.llm.baseUrl}/chat/completions`);
  assertEquals(sent[2].body.usage, { include: true });
});

// ---- The proxies with a standby key.

const SECRETS: Record<string, string> = {
  OPENROUTER_API_KEY: "or-PRIMARY", OPENROUTER_API_KEY_STANDBY: "or-STANDBY",
  ELEVENLABS_API_KEY: "xi-PRIMARY", ELEVENLABS_API_KEY_STANDBY: "xi-STANDBY",
};

function proxyHarness(statusFor: (key: string) => number, body: () => BodyInit = () => "{}") {
  const keys: string[] = [];
  const stub = budgetStub();
  const deps: ProxyDeps = {
    aiConsent: () => Promise.resolve(true),
    userId: () => Promise.resolve("user-1"),
    consume: () => Promise.resolve(true),
    secret: (n) => SECRETS[n],
    fetch: ((_url: string, init: RequestInit) => {
      const h = init.headers as Record<string, string>;
      const key = h["xi-api-key"] ?? String(h.authorization ?? "").replace("Bearer ", "");
      keys.push(key);
      return Promise.resolve(new Response(body(), { status: statusFor(key) }));
    }) as typeof fetch,
    now: () => new Date("2026-12-09T10:00:00Z"),
    ...stub.deps,
  };
  return { deps, keys, stub };
}
const post = (b: unknown) => new Request("https://x/fn", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(b) });

Deno.test("tts-proxy: a refused primary ElevenLabs key fails over to the standby; the reply is the standby's audio", async () => {
  const events = capture();
  const h = proxyHarness((k) => (k === "xi-PRIMARY" ? 401 : 200), () => new Uint8Array([7, 8]));
  const res = await handleTts(post({ text: "Bonjour", voice_id: CONFIG.proxy.tts.allowedVoices[0] }), h.deps);
  assertEquals(res.status, 200);
  assertEquals(new Uint8Array(await res.arrayBuffer()), new Uint8Array([7, 8]));
  assertEquals(h.keys, ["xi-PRIMARY", "xi-STANDBY"]);
  assertEquals(events.map((e) => [e.provider, e.slot, e.status, e.outcome, e.source]), [
    ["elevenlabs", "primary", 401, "failover", "tts-proxy"], ["elevenlabs", "standby", 200, "recovered", "tts-proxy"],
  ]);
  breaker.reset();
});

Deno.test("stt-proxy: the standby key answers when the primary is out of credits", async () => {
  capture();
  const h = proxyHarness((k) => (k === "xi-PRIMARY" ? 402 : 200), () => JSON.stringify({ text: "bonjour" }));
  const form = new FormData();
  form.set("file", new Blob([new Uint8Array([1, 2, 3])]), "a.m4a");
  const res = await handleStt(new Request("https://x/fn", { method: "POST", body: form }), h.deps);
  assertEquals(res.status, 200, await res.clone().text());
  assertEquals(await res.json(), { text: "bonjour" });
  assertEquals(h.keys, ["xi-PRIMARY", "xi-STANDBY"]);
  breaker.reset();
});

Deno.test("llm-proxy: the standby OpenRouter key answers a 402; a client 400 is not retried", async () => {
  capture();
  const reply = () => JSON.stringify({ usage: { cost: 0.000001 }, choices: [{ message: { content: "salut" } }] });
  const h = proxyHarness((k) => (k === "or-PRIMARY" ? 402 : 200), reply);
  const res = await handleLlm(post({ model: "openai/gpt-4o-mini", messages: [{ role: "user", content: "hi" }] }), h.deps);
  assertEquals(res.status, 200);
  assertEquals(await res.json(), { choices: [{ message: { content: "salut" } }] });
  assertEquals(h.keys, ["or-PRIMARY", "or-STANDBY"]);
  assertEquals(h.stub.llm.reservations.length, 1, "one logical call reserves its budget once");

  breaker.reset();
  const bad = proxyHarness(() => 400);
  const r2 = await handleLlm(post({ model: "openai/gpt-4o-mini", messages: [{ role: "user", content: "hi" }] }), bad.deps);
  assertEquals(r2.status, 400);
  assertEquals(bad.keys, ["or-PRIMARY"]);
  breaker.reset();
  setReliabilitySink(null);
});

Deno.test("a withdrawal after a primary failure blocks a second disclosure to the standby key", async () => {
  capture();
  const h = proxyHarness(() => 402);
  h.deps.aiConsent = () => Promise.resolve(h.keys.length === 0);
  const res = await handleTts(post({ text: "synthetic", voice_id: CONFIG.proxy.tts.allowedVoices[0] }), h.deps);
  assertEquals(res.status, 403);
  assertEquals(h.keys, ["xi-PRIMARY"]);
  breaker.reset();
});

Deno.test("withdrawal stops an LLM retry without refunding a possibly billed first attempt", async () => {
  capture();
  const h = proxyHarness(() => { throw new Error("lost response"); });
  h.deps.aiConsent = () => Promise.resolve(h.keys.length === 0);
  const res = await handleLlm(post({ model: "openai/gpt-4o-mini", messages: [{ role: "user", content: "synthetic" }] }), h.deps);
  assertEquals(res.status, 403);
  assertEquals(h.keys, ["or-PRIMARY"]);
  assert(h.stub.llm.microUsd > 0);
  breaker.reset();
});
