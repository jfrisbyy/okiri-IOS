// health_smoke.ts — the hourly live smoke test (reliability layer; migration 0037, function health_smoke).
//
// Each run checks, without generating anything or spending credits:
//   • every OpenRouter key (primary, standby): GET /api/v1/key answers, and the remaining credit is above the floor;
//   • every ElevenLabs key: GET /v1/user/subscription answers, and characters left this period are above the floor
//     (a key without the user_read permission cannot report usage: that is noted, not failed);
//   • the public functions in RELIABILITY_CONFIG.health.publicProbes answer 200;
//   • the database snapshot (ops_health_snapshot): crashed runs still open, runs that errored in the last hour,
//     failed cron jobs, provider failures in the last hour, and LLM calls reserved but never settled since the
//     previous run (the 9 Dec pattern: OpenRouter 402 after the budget reservation).
// Every check writes a health_checks row. A failing check raises a de-duplicated ops_alerts row (key "health:<name>");
// alerts whose check passes again are resolved. Pure: the runtime (health_smoke/index.ts) supplies the ports.

import { RELIABILITY_CONFIG } from "./config.ts";
import { keyChain } from "./reliability.ts";

const H = RELIABILITY_CONFIG.health;

export interface CheckResult {
  name: string;
  ok: boolean;
  severity: "critical" | "warning";
  message: string;
  detail: Record<string, unknown>;
}

export interface LlmCounts {
  day: string;
  backend: { calls: number; settled: number };
  proxy: { calls: number; settled: number };
}

export interface HealthSnapshot {
  open_runs: { id: number; job: string; started_at: string }[];
  error_runs: { job: string; runs: number; last: string | null }[];
  cron_failures: { job: string; failures: number; last: string | null }[];
  llm: LlmCounts & { micro_usd?: number };
  provider_failures: { provider: string; slot: string; status: number | null; outcome: string; n: number }[];
}

export interface HealthDeps {
  secret(name: string): string | undefined;
  fetch: typeof fetch;
  /** The project's base URL (SUPABASE_URL), for the public probes; null skips them. */
  projectUrl: string | null;
  snapshot(): Promise<HealthSnapshot>;
  /** The LLM counts the previous run recorded (health_checks 'llm_settle'), or null. */
  previousLlm(): Promise<LlmCounts | null>;
}

async function get(deps: HealthDeps, url: string, headers: Record<string, string>): Promise<{ status: number | null; body: unknown; text: string }> {
  try {
    const res = await deps.fetch(url, { method: "GET", headers, signal: AbortSignal.timeout(H.timeoutMs) });
    const text = await res.text();
    let body: unknown = null;
    try {
      body = JSON.parse(text);
    } catch { /* not JSON */ }
    return { status: res.status, body, text: text.slice(0, 300) };
  } catch (e) {
    return { status: null, body: null, text: e instanceof Error ? e.message : String(e) };
  }
}

const num = (v: unknown): number | null => (typeof v === "number" && Number.isFinite(v) ? v : null);

export async function checkOpenRouter(deps: HealthDeps): Promise<CheckResult[]> {
  const keys = keyChain(deps.secret, "OPENROUTER_API_KEY");
  if (!keys.length) {
    return [{ name: "openrouter_key", ok: false, severity: "critical", message: "OPENROUTER_API_KEY is not set: every LLM path is off", detail: {} }];
  }
  const out: CheckResult[] = [];
  for (const k of keys) {
    const r = await get(deps, H.openRouterKeyUrl, { authorization: `Bearer ${k.key}` });
    const name = `openrouter_key_${k.slot}`;
    if (r.status !== 200) {
      out.push({
        name, ok: false, severity: r.status === 401 || r.status === 402 ? "critical" : "warning",
        message: `OpenRouter ${k.slot} key check answered ${r.status ?? "no response"}`, detail: { status: r.status },
      });
      continue;
    }
    // deno-lint-ignore no-explicit-any
    const d = (r.body as any)?.data ?? {};
    const remaining = num(d.limit_remaining);
    const detail = { status: 200, limit: num(d.limit), limitRemaining: remaining, usage: num(d.usage), isFreeTier: d.is_free_tier ?? null };
    if (remaining !== null && remaining < H.openRouterMinCreditUsd) {
      out.push({
        name, ok: false, severity: remaining <= 0 ? "critical" : "warning",
        message: `OpenRouter ${k.slot} key has $${remaining.toFixed(2)} left (floor $${H.openRouterMinCreditUsd})`, detail,
      });
    } else {
      out.push({ name, ok: true, severity: "warning", message: "ok", detail });
    }
  }
  return out;
}

export async function checkElevenLabs(deps: HealthDeps): Promise<CheckResult[]> {
  const keys = keyChain(deps.secret, "ELEVENLABS_API_KEY");
  if (!keys.length) {
    return [{ name: "elevenlabs_key", ok: false, severity: "critical", message: "ELEVENLABS_API_KEY is not set: voices are off", detail: {} }];
  }
  const out: CheckResult[] = [];
  for (const k of keys) {
    const r = await get(deps, H.elevenLabsSubscriptionUrl, { "xi-api-key": k.key });
    const name = `elevenlabs_key_${k.slot}`;
    if (r.status === 401 && /missing_permissions|user_read/i.test(r.text)) {
      out.push({ name, ok: true, severity: "warning", message: "key valid; it cannot read usage (no user_read permission)", detail: { status: 401, usage: "not readable" } });
      continue;
    }
    if (r.status !== 200) {
      out.push({
        name, ok: false, severity: r.status === 401 || r.status === 402 ? "critical" : "warning",
        message: `ElevenLabs ${k.slot} key check answered ${r.status ?? "no response"}`, detail: { status: r.status },
      });
      continue;
    }
    // deno-lint-ignore no-explicit-any
    const d = r.body as any;
    const used = num(d?.character_count);
    const limit = num(d?.character_limit);
    const left = used !== null && limit !== null ? limit - used : null;
    const detail = { status: 200, characterCount: used, characterLimit: limit, charactersLeft: left, tier: d?.tier ?? null, status_text: d?.status ?? null };
    if (left !== null && left < H.elevenLabsMinCharacters) {
      out.push({ name, ok: false, severity: left <= 0 ? "critical" : "warning", message: `ElevenLabs ${k.slot} key has ${left} characters left this period`, detail });
    } else {
      out.push({ name, ok: true, severity: "warning", message: "ok", detail });
    }
  }
  return out;
}

export async function checkProbes(deps: HealthDeps): Promise<CheckResult[]> {
  if (!deps.projectUrl) return [];
  const out: CheckResult[] = [];
  for (const fn of H.publicProbes) {
    const started = Date.now();
    const r = await get(deps, `${deps.projectUrl}/functions/v1/${fn}`, { accept: "application/json" });
    const ms = Date.now() - started;
    out.push({
      name: `probe_${fn}`, ok: r.status === 200, severity: "critical",
      message: r.status === 200 ? "ok" : `${fn} answered ${r.status ?? "no response"}`, detail: { status: r.status, ms },
    });
  }
  return out;
}

/** The database checks from one snapshot, plus the reserve/settle delta since the previous run. */
export function checkSnapshot(snap: HealthSnapshot, previous: LlmCounts | null): CheckResult[] {
  const out: CheckResult[] = [];
  const open = snap.open_runs ?? [];
  out.push({
    name: "runs_open", ok: open.length === 0, severity: "warning",
    message: open.length ? `${open.length} scheduled run(s) never closed (crashed): ${[...new Set(open.map((r) => r.job))].join(", ")}` : "ok",
    detail: { runs: open.slice(0, 20) },
  });
  const errs = snap.error_runs ?? [];
  out.push({
    name: "runs_error", ok: errs.length === 0, severity: "warning",
    message: errs.length ? `runs failed in the last hour: ${errs.map((e) => `${e.job} ×${e.runs} (${String(e.last ?? "").slice(0, 80)})`).join("; ")}` : "ok",
    detail: { jobs: errs },
  });
  const cron = snap.cron_failures ?? [];
  out.push({
    name: "cron_failures", ok: cron.length === 0, severity: "warning",
    message: cron.length ? `cron jobs failed in the last hour: ${cron.map((c) => `${c.job} ×${c.failures}`).join(", ")}` : "ok",
    detail: { jobs: cron },
  });
  const failed = (snap.provider_failures ?? []).filter((p) => p.outcome === "failed");
  const failedN = failed.reduce((a, p) => a + p.n, 0);
  out.push({
    name: "provider_failures", ok: failedN <= H.providerFailuresPerHour, severity: "warning",
    message: failedN > H.providerFailuresPerHour ? `${failedN} provider calls failed on every key in the last hour` : "ok",
    detail: { failures: snap.provider_failures ?? [] },
  });
  out.push(settleCheck(snap.llm, previous));
  return out;
}

/** Calls reserved minus calls settled since the previous run (same day), per pool. The first run of a day has no baseline. */
export function settleCheck(now: LlmCounts, previous: LlmCounts | null): CheckResult {
  const counts = { day: now.day, backend: now.backend, proxy: now.proxy };
  if (!previous || previous.day !== now.day) {
    return { name: "llm_settle", ok: true, severity: "warning", message: "baseline recorded", detail: { ...counts, baseline: true } };
  }
  const pools = (["backend", "proxy"] as const).map((pool) => {
    const calls = Math.max(0, now[pool].calls - previous[pool].calls);
    const settled = Math.max(0, now[pool].settled - previous[pool].settled);
    return { pool, calls, settled, unsettled: Math.max(0, calls - settled) };
  });
  const bad = pools.filter((p) => p.unsettled > H.unsettledLlmCallsPerHour && p.unsettled * 2 > p.calls);
  return {
    name: "llm_settle", ok: bad.length === 0, severity: "critical",
    message: bad.length
      ? `LLM calls reserved but never settled since the last check: ${bad.map((p) => `${p.pool} ${p.unsettled}/${p.calls}`).join(", ")} (provider failing after the budget reservation, e.g. 401/402)`
      : "ok",
    detail: { ...counts, sinceLast: pools },
  };
}

export async function runHealthSmoke(deps: HealthDeps): Promise<CheckResult[]> {
  const [or, el, probes] = await Promise.all([checkOpenRouter(deps), checkElevenLabs(deps), checkProbes(deps)]);
  let db: CheckResult[];
  try {
    db = checkSnapshot(await deps.snapshot(), await deps.previousLlm());
  } catch (e) {
    db = [{ name: "database", ok: false, severity: "critical", message: `health snapshot failed: ${e instanceof Error ? e.message : String(e)}`, detail: {} }];
  }
  return [...or, ...el, ...probes, ...db];
}

export function alertKey(check: CheckResult): string {
  return `health:${check.name}`;
}
