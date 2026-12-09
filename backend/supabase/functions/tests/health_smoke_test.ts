// The hourly health smoke: key and usage checks (free endpoints only), probes, and the database snapshot checks.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { checkElevenLabs, checkOpenRouter, checkSnapshot, runHealthSmoke, settleCheck } from "../_shared/health_smoke.ts";
import type { HealthDeps, HealthSnapshot, LlmCounts } from "../_shared/health_smoke.ts";
import { RELIABILITY_CONFIG } from "../_shared/config.ts";

const H = RELIABILITY_CONFIG.health;

function deps(secrets: Record<string, string>, answer: (url: string, headers: Record<string, string>) => [number, unknown]): HealthDeps & { urls: string[] } {
  const urls: string[] = [];
  return {
    urls,
    secret: (n) => secrets[n],
    fetch: ((url: string, init: RequestInit) => {
      urls.push(String(url));
      if (init.method !== "GET") throw new Error("the smoke only reads");
      const [status, body] = answer(String(url), init.headers as Record<string, string>);
      return Promise.resolve(new Response(typeof body === "string" ? body : JSON.stringify(body), { status }));
    }) as typeof fetch,
    projectUrl: "https://proj.supabase.co",
    snapshot: () => Promise.resolve(emptySnap()),
    previousLlm: () => Promise.resolve(null),
  };
}

const counts = (day: string, bc: number, bs: number, pc = 0, ps = 0): LlmCounts => ({ day, backend: { calls: bc, settled: bs }, proxy: { calls: pc, settled: ps } });
function emptySnap(): HealthSnapshot {
  return { open_runs: [], error_runs: [], cron_failures: [], llm: counts("2026-12-09", 0, 0), provider_failures: [] };
}

Deno.test("openrouter: each key's credit is read from the free /key endpoint; low or refused keys fail", async () => {
  const d = deps({ OPENROUTER_API_KEY: "p", OPENROUTER_API_KEY_STANDBY: "s" }, (_u, h) =>
    h.authorization === "Bearer p" ? [200, { data: { limit: 50, limit_remaining: 0.4, usage: 49.6 } }] : [401, { error: "bad key" }]);
  const r = await checkOpenRouter(d);
  assertEquals(r.map((c) => [c.name, c.ok, c.severity]), [["openrouter_key_primary", false, "warning"], ["openrouter_key_standby", false, "critical"]]);
  assert(r[0].message.includes("$0.40"));
  assertEquals(d.urls, [H.openRouterKeyUrl, H.openRouterKeyUrl]);
  const fine = await checkOpenRouter(deps({ OPENROUTER_API_KEY: "p" }, () => [200, { data: { limit: null, limit_remaining: null, usage: 3 } }]));
  assertEquals(fine.map((c) => c.ok), [true], "no limit set: nothing to warn about");
  const none = await checkOpenRouter(deps({}, () => [200, {}]));
  assertEquals([none[0].name, none[0].ok, none[0].severity], ["openrouter_key", false, "critical"]);
  const zero = await checkOpenRouter(deps({ OPENROUTER_API_KEY: "p" }, () => [200, { data: { limit_remaining: 0 } }]));
  assertEquals(zero[0].severity, "critical");
});

Deno.test("elevenlabs: characters left from the subscription; a key without user_read is noted, not failed", async () => {
  const d = deps({ ELEVENLABS_API_KEY: "p", ELEVENLABS_API_KEY_STANDBY: "s" }, (_u, h) =>
    h["xi-api-key"] === "p" ? [200, { character_count: 990_000, character_limit: 1_000_000, tier: "pro" }]
      : [401, { detail: { status: "missing_permissions", message: "needs user_read" } }]);
  const r = await checkElevenLabs(d);
  assertEquals(r.map((c) => [c.name, c.ok]), [["elevenlabs_key_primary", false], ["elevenlabs_key_standby", true]]);
  assertEquals(r[0].detail.charactersLeft, 10_000);
  const bad = await checkElevenLabs(deps({ ELEVENLABS_API_KEY: "p" }, () => [401, { detail: { status: "invalid_api_key" } }]));
  assertEquals([bad[0].ok, bad[0].severity], [false, "critical"]);
});

Deno.test("snapshot checks: crashed runs, errored runs, cron failures and provider failures each fail on their own", () => {
  assert(checkSnapshot(emptySnap(), null).every((c) => c.ok));
  const snap: HealthSnapshot = {
    open_runs: [{ id: 1, job: "news_ingest", started_at: "x" }],
    error_runs: [{ job: "discover_agent", runs: 2, last: "openrouter 402" }],
    cron_failures: [{ job: "clip-pool-ingest", failures: 1, last: "boom" }],
    llm: counts("2026-12-09", 0, 0),
    provider_failures: [{ provider: "elevenlabs", slot: "primary", status: 401, outcome: "failed", n: H.providerFailuresPerHour + 1 }],
  };
  const r = Object.fromEntries(checkSnapshot(snap, null).map((c) => [c.name, c]));
  assertEquals([r.runs_open.ok, r.runs_error.ok, r.cron_failures.ok, r.provider_failures.ok, r.llm_settle.ok], [false, false, false, false, true]);
  assert(r.runs_open.message.includes("news_ingest"));
  assert(r.runs_error.message.includes("openrouter 402"));
});

Deno.test("llm settle: reservations that never settle since the last run alert (the 9 Dec 402 pattern); a new day re-baselines", () => {
  const prev = counts("2026-12-09", 100, 100, 10, 10);
  assert(settleCheck(counts("2026-12-09", 150, 148, 12, 12), prev).ok, "a couple in flight is normal");
  const bad = settleCheck(counts("2026-12-09", 148, 100), prev);
  assertEquals([bad.ok, bad.severity], [false, "critical"]);
  assert(bad.message.includes("backend 48/48"));
  assert(settleCheck(counts("2026-12-10", 48, 0), prev).ok, "first run of a day: baseline only");
  assert(settleCheck(counts("2026-12-09", 48, 0), null).ok, "no previous run: baseline only");
});

Deno.test("runHealthSmoke: only GETs; a failing snapshot is one critical database check", async () => {
  const d = deps({ OPENROUTER_API_KEY: "p", ELEVENLABS_API_KEY: "e" }, (u) =>
    u.endsWith("/remote-config") ? [200, {}] : u.includes("openrouter") ? [200, { data: { limit_remaining: 100 } }] : [200, { character_count: 0, character_limit: 1_000_000 }]);
  d.snapshot = () => Promise.reject(new Error("db down"));
  const r = await runHealthSmoke(d);
  assertEquals(r.filter((c) => !c.ok).map((c) => [c.name, c.severity]), [["database", "critical"]]);
  assert(d.urls.includes("https://proj.supabase.co/functions/v1/remote-config"));
  assert(r.some((c) => c.name === "probe_remote-config" && c.ok));
});
