// HQ v1.1 provider routing (docs/okiri-hq-v11.md §2): preferSlot over session 4's {slot, key} chains, and the cached
// ops_provider_routing reader that fails open to "primary" (errors, timeouts and missing rows, each cached for the TTL).

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { createRoutingReader, preferSlot, resetSharedRoutingReader, sharedRoutingReader } from "../_shared/provider_routing.ts";

const P = { slot: "primary", key: "kp" };
const S = { slot: "standby", key: "ks" };

Deno.test("provider routing: preferSlot moves the preferred slot first and keeps the others' order", () => {
  assertEquals(preferSlot([P, S], "standby"), [S, P]);
  assertEquals(preferSlot([P, S], "primary"), [P, S]);
  const T = { slot: "tertiary", key: "kt" };
  assertEquals(preferSlot([P, S, T], "tertiary"), [T, P, S]);
  assertEquals(preferSlot([P, S, T], "standby"), [S, P, T]);
});

Deno.test("provider routing: preferSlot leaves the chain as it was when the slot is absent, and never mutates it", () => {
  const chain = [P];
  const out = preferSlot(chain, "standby");
  assertEquals(out, [P]);
  assert(out !== chain, "a copy");
  assertEquals(preferSlot([], "standby"), []);
  assertEquals(preferSlot([S], "standby"), [S], "a standby alone still serves");
  const two = [P, S];
  preferSlot(two, "standby");
  assertEquals(two, [P, S]);
});

interface Call {
  url: string;
  headers: Record<string, string>;
}

function fakeFetch(answer: () => Promise<Response>) {
  const calls: Call[] = [];
  const fetch = (url: string, init?: RequestInit) => {
    calls.push({ url, headers: { ...(init?.headers as Record<string, string>) } });
    return answer();
  };
  return { fetch, calls };
}

const rows = (body: unknown, status = 200) => () => Promise.resolve(new Response(JSON.stringify(body), { status }));

Deno.test("provider routing: the reader asks PostgREST once with the service key and answers every provider", async () => {
  const f = fakeFetch(rows([{ provider: "openrouter", preferred_slot: "standby" }, { provider: "elevenlabs", preferred_slot: "primary" }]));
  let t = 1_000;
  const r = createRoutingReader({ fetch: f.fetch, url: "https://ref.supabase.co/", serviceKey: "svc-key", now: () => t });
  assertEquals(await r.preferred("openrouter"), "standby");
  assertEquals(await r.preferred("elevenlabs"), "primary");
  assertEquals(f.calls.length, 1);
  assertEquals(f.calls[0].url, "https://ref.supabase.co/rest/v1/ops_provider_routing?select=provider,preferred_slot");
  assertEquals(f.calls[0].headers.apikey, "svc-key");
  assertEquals(f.calls[0].headers.authorization, "Bearer svc-key");
  t += 59_999;
  assertEquals(await r.preferred("openrouter"), "standby");
  assertEquals(f.calls.length, 1, "cached within the TTL");
});

Deno.test("provider routing: the cache expires after ttlMs and a change is picked up", async () => {
  let slot = "standby";
  const f = fakeFetch(() => Promise.resolve(new Response(JSON.stringify([{ provider: "openrouter", preferred_slot: slot }]))));
  let t = 0;
  const r = createRoutingReader({ fetch: f.fetch, url: "https://x", serviceKey: "k", ttlMs: 1_000, now: () => t });
  assertEquals(await r.preferred("openrouter"), "standby");
  slot = "primary";
  t = 999;
  assertEquals(await r.preferred("openrouter"), "standby");
  t = 1_000;
  assertEquals(await r.preferred("openrouter"), "primary");
  assertEquals(f.calls.length, 2);
});

Deno.test("provider routing: concurrent callers share one request", async () => {
  const f = fakeFetch(rows([{ provider: "openrouter", preferred_slot: "standby" }]));
  const r = createRoutingReader({ fetch: f.fetch, url: "https://x", serviceKey: "k", now: () => 0 });
  const got = await Promise.all([r.preferred("openrouter"), r.preferred("openrouter"), r.preferred("elevenlabs")]);
  assertEquals(got, ["standby", "standby", "primary"]);
  assertEquals(f.calls.length, 1);
});

Deno.test("provider routing: a missing row or an unknown value is primary", async () => {
  const f = fakeFetch(rows([{ provider: "openrouter", preferred_slot: "tertiary" }, { provider: 5, preferred_slot: "standby" }, null]));
  const r = createRoutingReader({ fetch: f.fetch, url: "https://x", serviceKey: "k", now: () => 0 });
  assertEquals(await r.preferred("openrouter"), "primary");
  assertEquals(await r.preferred("elevenlabs"), "primary");
  const g = fakeFetch(rows({ not: "an array" }));
  assertEquals(await createRoutingReader({ fetch: g.fetch, url: "https://x", serviceKey: "k", now: () => 0 }).preferred("openrouter"), "primary");
});

Deno.test("provider routing: an error status, a thrown fetch or bad JSON fail open to primary, cached for the TTL", async () => {
  const answers: Array<() => Promise<Response>> = [
    rows({ message: "permission denied" }, 401),
    rows([], 500),
    () => Promise.reject(new Error("network down")),
    () => Promise.resolve(new Response("not json", { status: 200 })),
  ];
  for (const answer of answers) {
    const f = fakeFetch(answer);
    let t = 0;
    const r = createRoutingReader({ fetch: f.fetch, url: "https://x", serviceKey: "k", ttlMs: 60_000, now: () => t });
    assertEquals(await r.preferred("openrouter"), "primary");
    t = 30_000;
    assertEquals(await r.preferred("openrouter"), "primary");
    assertEquals(f.calls.length, 1, "the failure is cached");
    t = 60_000;
    await r.preferred("openrouter");
    assertEquals(f.calls.length, 2, "and asked again after the TTL");
  }
});

Deno.test("provider routing: a read slower than the timeout is primary, and the failure is cached", async () => {
  const f = fakeFetch(() => new Promise<Response>(() => {})); // never answers
  let t = 0;
  const r = createRoutingReader({ fetch: f.fetch, url: "https://x", serviceKey: "k", timeoutMs: 20, now: () => t });
  const started = Date.now();
  assertEquals(await r.preferred("openrouter"), "primary");
  assert(Date.now() - started < 1_000, "gave up quickly");
  t = 1_000;
  assertEquals(await r.preferred("openrouter"), "primary");
  assertEquals(f.calls.length, 1);
});

Deno.test("provider routing: the shared reader without SUPABASE_URL or a service key always says primary", async () => {
  resetSharedRoutingReader();
  const r = sharedRoutingReader(() => undefined);
  assertEquals(await r.preferred("openrouter"), "primary");
  assert(sharedRoutingReader() === r, "one per instance");
  resetSharedRoutingReader();
});
