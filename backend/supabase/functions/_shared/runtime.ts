// runtime.ts — Deno/Supabase runtime glue shared by the functions: secrets,
// the service-role client, caller authentication, JSON responses, the quota
// ledger and background work. Not imported by the unit tests.
//
// Secrets are read by NAME from the Edge Function environment (Dashboard →
// Edge Functions → Secrets); no key is ever written in a file.

import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import type { SupabaseClient } from "npm:@supabase/supabase-js@2.49.4";
import { loadConfig } from "./config.ts";
import type { Config } from "./config.ts";
import type { SpendByKind } from "./quota.ts";

export type Db = SupabaseClient;

/** The configuration with the owner's numeric overrides applied. */
export function config(): Config {
  return loadConfig((name) => Deno.env.get(name));
}

/** A required secret; throws a clear error naming it when it is missing. */
export function requireSecret(name: string): string {
  const value = Deno.env.get(name)?.trim();
  if (!value) throw new MissingSecret(name);
  return value;
}

export class MissingSecret extends Error {
  constructor(name: string) {
    super(`missing secret ${name}`);
    this.name = "MissingSecret";
  }
}

/**
 * The service-role client (bypasses RLS: only these functions write the pool).
 * Prefers the new secret key (SUPABASE_SECRET_KEYS.default) and falls back to
 * the legacy SUPABASE_SERVICE_ROLE_KEY; both are provided by the platform.
 */
export function adminClient(): Db {
  const url = requireSecret("SUPABASE_URL");
  let key = "";
  const secretKeys = Deno.env.get("SUPABASE_SECRET_KEYS");
  if (secretKeys) {
    try {
      key = JSON.parse(secretKeys)?.default ?? "";
    } catch { /* fall through to the legacy key */ }
  }
  if (!key) key = requireSecret("SUPABASE_SERVICE_ROLE_KEY");
  return createClient(url, key, { auth: { persistSession: false, autoRefreshToken: false } });
}

/** The signed-in user's id from the request's bearer token, or null (anonymous / anon key / invalid). */
export async function callerUserId(req: Request, db: Db): Promise<string | null> {
  const header = req.headers.get("authorization") ?? "";
  const match = /^Bearer\s+(.+)$/i.exec(header);
  if (!match) return null;
  const token = match[1].trim();
  // The anon/publishable key is not a user session: getUser rejects it.
  const { data, error } = await db.auth.getUser(token);
  if (error || !data?.user || data.user.is_anonymous) return null;
  return data.user.id;
}

/** Constant-time string comparison. */
function safeEqual(a: string, b: string): boolean {
  const ea = new TextEncoder().encode(a);
  const eb = new TextEncoder().encode(b);
  let diff = ea.length ^ eb.length;
  for (let i = 0; i < Math.max(ea.length, eb.length); i++) diff |= (ea[i] ?? 0) ^ (eb[i] ?? 0);
  return diff === 0;
}

/**
 * Scheduled functions (ingest, enrich, refresh) run only for the scheduler:
 * the `x-okiri-cron-secret` header must equal the CLIP_POOL_CRON_SECRET secret
 * (the same value is stored in Vault for pg_cron).
 */
export function isScheduler(req: Request): boolean {
  const expected = Deno.env.get("CLIP_POOL_CRON_SECRET")?.trim();
  const got = req.headers.get("x-okiri-cron-secret")?.trim();
  return !!expected && !!got && safeEqual(got, expected);
}

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info",
  "access-control-allow-methods": "GET, POST, OPTIONS",
};

export function json(body: unknown, status = 200, extra: Record<string, string> = {}): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", ...CORS, ...extra },
  });
}

export function preflight(req: Request): Response | null {
  return req.method === "OPTIONS" ? new Response(null, { status: 204, headers: CORS }) : null;
}

/** Units the ledger says each kind spent on `day` for `provider`. */
export async function spentToday(db: Db, day: string, provider: "youtube" | "supadata"): Promise<SpendByKind & Record<string, number>> {
  const { data, error } = await db.from("quota_ledger").select("kind, units").eq("day", day).eq("provider", provider);
  if (error) throw new Error(`quota_ledger read failed: ${error.message}`);
  const out: Record<string, number> = {};
  for (const row of data ?? []) out[row.kind] = (out[row.kind] ?? 0) + Number(row.units);
  return out;
}

/** Adds spend to the ledger (atomic increment in SQL). */
export async function recordSpend(db: Db, day: string, provider: "youtube" | "supadata", byKind: Record<string, number | undefined>, calls: Record<string, number> = {}): Promise<void> {
  for (const [kind, units] of Object.entries(byKind)) {
    if (!units) continue;
    const { error } = await db.rpc("record_quota_usage", {
      p_day: day, p_provider: provider, p_kind: kind, p_units: units, p_calls: calls[kind] ?? 0,
    });
    if (error) console.error(`record_quota_usage failed for ${provider}/${kind}: ${error.message}`);
  }
}

/** Starts a run log row; returns its id. */
export async function startRun(db: Db, job: string): Promise<number | null> {
  const { data, error } = await db.from("ingest_runs").insert({ job }).select("id").single();
  if (error) {
    console.error(`ingest_runs insert failed: ${error.message}`);
    return null;
  }
  return data.id as number;
}

/** Finishes a run log row with its stats. */
export async function finishRun(db: Db, id: number | null, status: "ok" | "partial" | "error", stats: Record<string, unknown>): Promise<void> {
  if (id === null) return;
  const { error } = await db.from("ingest_runs").update({ finished_at: new Date().toISOString(), status, stats }).eq("id", id);
  if (error) console.error(`ingest_runs update failed: ${error.message}`);
}

/**
 * Runs a scheduled job: answers 202 straight away and keeps working in the
 * background (EdgeRuntime.waitUntil), so pg_net's short HTTP timeout never cuts
 * a run. `?wait=1` awaits the job and returns its stats (manual runs).
 */
export async function runScheduled(req: Request, job: string, work: () => Promise<Record<string, unknown>>): Promise<Response> {
  if (!isScheduler(req)) return json({ error: "forbidden" }, 403);
  const wait = new URL(req.url).searchParams.get("wait") === "1";
  const task = work().catch((e) => {
    console.error(`${job} failed: ${e instanceof Error ? e.stack ?? e.message : String(e)}`);
    return { error: e instanceof Error ? e.message : String(e) };
  });
  if (wait) return json({ job, result: await task });
  // deno-lint-ignore no-explicit-any
  const edge = (globalThis as any).EdgeRuntime;
  if (edge?.waitUntil) {
    edge.waitUntil(task);
    return json({ job, accepted: true }, 202);
  }
  return json({ job, result: await task });
}

/** Milliseconds left of a run's time budget. */
export function deadline(budgetMs: number): () => number {
  const end = Date.now() + budgetMs;
  return () => end - Date.now();
}

export function sleep(ms: number): Promise<void> {
  return new Promise((resolve) => setTimeout(resolve, ms));
}
