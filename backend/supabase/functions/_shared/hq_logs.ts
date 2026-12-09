// hq_logs.ts — Okiri HQ: Edge Function errors over the last N hours, read from Supabase's log store through the
// Management API (they are not in Postgres). Pure: the unit tests import it with fakes; hq_logs_store.ts wires the
// real dependencies and hq-logs/index.ts serves it.
//
// GET /functions/v1/hq-logs?hours=24   (hours clamped to HQ_LOGS_CONFIG.hours; Authorization: Bearer <HQ user JWT>)
//   → 401 {"error":"unauthorized"}   no bearer token
//   → 403 {"error":"forbidden"}      hq_is_admin() (asked AS THE CALLER, with the public key) is anything but true:
//                                    the database's own rule (an hq_admins row + an aal2 session) is the only gate
//   → 200 {"connected":false, "reason", "functions":[]}   HQ_MANAGEMENT_TOKEN unset, or the Management API failed
//   → 200 {"connected":true, "hours", "generated_at", "functions":[{name, total, errors, by_status, last_error_at,
//          samples:[{at, status, message}]}]}   sorted by errors, most first
//
// Two log sources: `function_edge_logs` (one row per request, with its status) aggregated per function and status in
// the query itself, and `function_logs` (what the functions print) at level "error" for up to N sample messages per
// function. Messages can carry user data: each is redacted (emails, JWTs, bearer tokens, Supabase keys, the
// management token itself) and cut to HQ_LOGS_CONFIG.sampleChars. The management token is never echoed.

import { HQ_LOGS_CONFIG } from "./config.ts";

export type HqLogsSettings = typeof HQ_LOGS_CONFIG;

export interface HqLogsDeps {
  /** An Edge Function secret / env var by name. */
  env(name: string): string | undefined;
  /** hq_is_admin() as the holder of `jwt`. Throws when the check cannot be made (treated as "no"). */
  isAdmin(jwt: string): Promise<boolean>;
  /** fetch (the Management API). */
  fetch(input: string, init?: RequestInit): Promise<Response>;
  now(): Date;
}

export interface FunctionSample {
  at: string | null;
  status: number | null;
  message: string;
}

export interface FunctionReport {
  name: string;
  total: number;
  errors: number;
  by_status: Record<string, number>;
  last_error_at: string | null;
  samples: FunctionSample[];
}

/** One row of the aggregated edge-log query (countsSql). */
export interface CountRow {
  function_id?: unknown;
  status?: unknown;
  n?: unknown;
  url?: unknown;
  last_at?: unknown;
}

/** One row of the error-message query (samplesSql). */
export interface SampleRow {
  timestamp?: unknown;
  event_message?: unknown;
  function_id?: unknown;
}

// ── Pure pieces ──────────────────────────────────────────────────────────────────────────────────────────────

const LOCALHOST = /^http:\/\/localhost(:\d{1,5})?$/;

/** CORS headers for a request's Origin: the HQ origin (and localhost when allowed) is echoed, anything else is not. */
export function corsHeaders(origin: string | null, allowLocalhost: boolean, cfg: HqLogsSettings = HQ_LOGS_CONFIG): Record<string, string> {
  const ok = origin !== null && (origin === cfg.allowedOrigin || (allowLocalhost && LOCALHOST.test(origin)));
  return {
    "access-control-allow-origin": ok ? origin! : cfg.allowedOrigin,
    "access-control-allow-methods": "GET, OPTIONS",
    "access-control-allow-headers": "authorization, apikey, content-type",
    "access-control-max-age": "600",
    "vary": "Origin",
  };
}

/** The bearer token of a request, or null. */
export function bearerToken(req: Request): string | null {
  const m = /^Bearer\s+(\S+)\s*$/i.exec(req.headers.get("authorization") ?? "");
  return m ? m[1] : null;
}

/** The `hours` parameter, clamped; missing or not a number = the default. */
export function clampHours(raw: string | null, cfg: HqLogsSettings = HQ_LOGS_CONFIG): number {
  const n = raw === null || raw.trim() === "" ? NaN : Number(raw);
  if (!Number.isFinite(n)) return cfg.hours.default;
  return Math.min(cfg.hours.max, Math.max(cfg.hours.min, Math.floor(n)));
}

/** The project ref: the HQ_PROJECT_REF secret, else the `<ref>` of SUPABASE_URL's `<ref>.supabase.co` host. */
export function projectRef(env: (name: string) => string | undefined, cfg: HqLogsSettings = HQ_LOGS_CONFIG): string | null {
  const explicit = env(cfg.projectRefSecret)?.trim();
  if (explicit && /^[a-z0-9]{6,40}$/.test(explicit)) return explicit;
  const url = env("SUPABASE_URL")?.trim();
  if (!url) return null;
  try {
    const m = /^([a-z0-9]{6,40})\.supabase\.(co|in)$/.exec(new URL(url).hostname);
    return m ? m[1] : null;
  } catch {
    return null;
  }
}

/** Requests per function and status in one window (Supabase log SQL, BigQuery dialect). */
export function countsSql(limit: number = HQ_LOGS_CONFIG.countRowLimit): string {
  return [
    "select m.function_id as function_id, response.status_code as status, count(*) as n,",
    "max(request.url) as url, max(timestamp) as last_at",
    "from function_edge_logs",
    "cross join unnest(metadata) as m",
    "cross join unnest(m.response) as response",
    "cross join unnest(m.request) as request",
    "group by m.function_id, response.status_code",
    "order by n desc",
    `limit ${Math.max(1, Math.floor(limit))}`,
  ].join(" ");
}

/** The newest error-level messages the functions printed in one window. */
export function samplesSql(limit: number = HQ_LOGS_CONFIG.sampleRowLimit): string {
  return [
    "select timestamp, event_message, m.function_id as function_id",
    "from function_logs",
    "cross join unnest(metadata) as m",
    "where m.level = 'error'",
    "order by timestamp desc",
    `limit ${Math.max(1, Math.floor(limit))}`,
  ].join(" ");
}

/** The Management API logs URL for one query and window. */
export function logsUrl(base: string, ref: string, sql: string, start: Date, end: Date): string {
  const q = new URLSearchParams({ sql, iso_timestamp_start: start.toISOString(), iso_timestamp_end: end.toISOString() });
  return `${base}/v1/projects/${encodeURIComponent(ref)}/analytics/endpoints/logs.all?${q.toString()}`;
}

/** [start, end) windows of at most `chunkHours` covering the last `hours` before `now`, oldest first. */
export function windows(now: Date, hours: number, chunkHours: number): Array<{ start: Date; end: Date }> {
  const out: Array<{ start: Date; end: Date }> = [];
  const endMs = now.getTime();
  const step = Math.max(1, chunkHours) * 3_600_000;
  for (let s = endMs - hours * 3_600_000; s < endMs; s += step) {
    out.push({ start: new Date(s), end: new Date(Math.min(endMs, s + step)) });
  }
  return out;
}

/** The function's name from a request URL (`…/functions/v1/<name>…`), or null. */
export function functionNameFromUrl(url: unknown): string | null {
  if (typeof url !== "string") return null;
  const m = /\/functions\/v1\/([A-Za-z0-9_-]{1,100})(?=[/?#]|$)/.exec(url);
  return m ? m[1] : null;
}

/** A log timestamp (microseconds since the epoch as the log store returns it, or ms / s, or an ISO string) as ISO. */
export function parseTimestamp(raw: unknown): string | null {
  let ms: number | null = null;
  if (typeof raw === "number" || (typeof raw === "string" && /^\d+(\.\d+)?$/.test(raw.trim()))) {
    const n = Number(raw);
    if (!Number.isFinite(n) || n <= 0) return null;
    ms = n > 1e14 ? n / 1000 : n > 1e11 ? n : n * 1000;
  } else if (typeof raw === "string" && raw.trim()) {
    const t = Date.parse(raw.trim());
    ms = Number.isFinite(t) ? t : null;
  }
  if (ms === null) return null;
  const d = new Date(Math.floor(ms));
  return Number.isFinite(d.getTime()) ? d.toISOString() : null;
}

const REDACTIONS: Array<[RegExp, string]> = [
  [/\bBearer\s+[A-Za-z0-9._~+/=-]+/gi, "Bearer [redacted]"],
  [/eyJ[A-Za-z0-9_-]{4,}\.[A-Za-z0-9_-]{4,}\.[A-Za-z0-9_-]*/g, "[jwt]"],
  [/\b(?:sbp|sb_secret|sb_publishable)_[A-Za-z0-9_-]+/g, "[key]"],
  [/[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}/g, "[email]"],
  // Provider keys: OpenAI/OpenRouter/Anthropic-style sk-…, Google AIza…, ElevenLabs/Supadata/other long key=values.
  [/\b(?:sk|pk|rk|xi)[-_][A-Za-z0-9_-]{16,}/g, "[key]"],
  [/\bAIza[A-Za-z0-9_-]{20,}/g, "[key]"],
  [/([?&](?:key|api_key|apikey|token|access_token|secret|signature|sig)=)[^&\s"']+/gi, "$1[redacted]"],
  [/\b(?:\d{1,3}\.){3}\d{1,3}\b/g, "[ip]"],
  [/\b[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}\b/gi, "[uuid]"],
];

/** Text with emails, JWTs, bearer tokens, provider and Supabase keys, secret query parameters, IPs, uuids and the given secrets removed, whitespace collapsed, cut to `max`. */
export function redact(text: unknown, max: number, secrets: readonly string[] = []): string {
  let s = typeof text === "string" ? text : text === null || text === undefined ? "" : String(text);
  for (const secret of secrets) if (secret && secret.length >= 8) s = s.split(secret).join("[secret]");
  for (const [re, by] of REDACTIONS) s = s.replace(re, by);
  s = s.replace(/\s+/g, " ").trim();
  return s.length > max ? s.slice(0, Math.max(0, max - 1)) + "…" : s;
}

function laterIso(a: string | null, b: string | null): string | null {
  if (!a) return b;
  if (!b) return a;
  return Date.parse(b) > Date.parse(a) ? b : a;
}

/** Per-function totals, errors (status >= 400) by status, the last error and up to N redacted samples. */
export function aggregate(
  countRows: readonly CountRow[],
  sampleRows: readonly SampleRow[],
  secrets: readonly string[] = [],
  cfg: HqLogsSettings = HQ_LOGS_CONFIG,
): FunctionReport[] {
  const byName = new Map<string, FunctionReport>();
  const nameOfId = new Map<string, string>();
  const entry = (name: string): FunctionReport => {
    let r = byName.get(name);
    if (!r) {
      r = { name, total: 0, errors: 0, by_status: {}, last_error_at: null, samples: [] };
      byName.set(name, r);
    }
    return r;
  };
  for (const row of countRows) {
    const name = functionNameFromUrl(row.url);
    if (name && typeof row.function_id === "string" && row.function_id) nameOfId.set(row.function_id, name);
  }
  for (const row of countRows) {
    const id = typeof row.function_id === "string" && row.function_id ? row.function_id : null;
    const name = (id ? nameOfId.get(id) : undefined) ?? functionNameFromUrl(row.url) ?? id;
    if (!name) continue;
    const n = Number(row.n);
    const count = Number.isFinite(n) && n > 0 ? Math.floor(n) : 0;
    const status = Number(row.status);
    const r = entry(name);
    r.total += count;
    if (Number.isFinite(status) && status >= 400 && count > 0) {
      const key = String(Math.floor(status));
      r.errors += count;
      r.by_status[key] = (r.by_status[key] ?? 0) + count;
      r.last_error_at = laterIso(r.last_error_at, parseTimestamp(row.last_at));
    }
  }
  const sorted = [...sampleRows].sort((a, b) => Date.parse(parseTimestamp(b.timestamp) ?? "0") - Date.parse(parseTimestamp(a.timestamp) ?? "0"));
  for (const row of sorted) {
    const id = typeof row.function_id === "string" && row.function_id ? row.function_id : null;
    if (!id) continue;
    const r = entry(nameOfId.get(id) ?? id);
    if (r.samples.length >= cfg.samplesPerFunction) continue;
    const message = redact(row.event_message, cfg.sampleChars, secrets);
    if (!message || r.samples.some((s) => s.message === message)) continue;
    const at = parseTimestamp(row.timestamp);
    r.samples.push({ at, status: null, message });
    if (r.errors === 0) r.last_error_at = laterIso(r.last_error_at, at);
  }
  return [...byName.values()].sort((a, b) => b.errors - a.errors || b.total - a.total || a.name.localeCompare(b.name));
}

// ── The Management API ───────────────────────────────────────────────────────────────────────────────────────

class UpstreamError extends Error {
  readonly reason: string;
  readonly detail: string;
  constructor(reason: string, detail: string) {
    super(reason);
    this.reason = reason;
    this.detail = detail;
  }
}

async function queryLogs(deps: HqLogsDeps, url: string, token: string, cfg: HqLogsSettings): Promise<Record<string, unknown>[]> {
  let res: Response;
  try {
    res = await deps.fetch(url, {
      headers: { authorization: `Bearer ${token}`, accept: "application/json" },
      signal: AbortSignal.timeout(cfg.upstreamTimeoutMs),
    });
  } catch (e) {
    throw new UpstreamError("management api unreachable", redact(e instanceof Error ? e.message : String(e), cfg.upstreamDetailChars, [token]));
  }
  const text = await res.text().catch(() => "");
  if (!res.ok) throw new UpstreamError(`management api ${res.status}`, redact(text, cfg.upstreamDetailChars, [token]));
  let body: unknown;
  try {
    body = JSON.parse(text);
  } catch {
    throw new UpstreamError("management api bad response", "");
  }
  const obj = body && typeof body === "object" && !Array.isArray(body) ? body as Record<string, unknown> : {};
  if (obj.error) {
    const detail = typeof obj.error === "string" ? obj.error : JSON.stringify(obj.error);
    throw new UpstreamError("management api query error", redact(detail, cfg.upstreamDetailChars, [token]));
  }
  const rows = Array.isArray(obj.result) ? obj.result : Array.isArray(body) ? body as unknown[] : [];
  return rows.filter((r): r is Record<string, unknown> => !!r && typeof r === "object" && !Array.isArray(r));
}

// ── The handler ──────────────────────────────────────────────────────────────────────────────────────────────

/** GET /functions/v1/hq-logs?hours=N (see the header). */
export async function handleHqLogs(req: Request, deps: HqLogsDeps, cfg: HqLogsSettings = HQ_LOGS_CONFIG): Promise<Response> {
  const cors = corsHeaders(req.headers.get("origin"), deps.env(cfg.allowLocalhostSecret)?.trim() === "1", cfg);
  const reply = (body: unknown, status = 200) =>
    new Response(JSON.stringify(body), {
      status,
      headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...cors },
    });
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: cors });
  if (req.method !== "GET") return reply({ error: "method not allowed" }, 405);

  const jwt = bearerToken(req);
  if (!jwt) return reply({ error: "unauthorized" }, 401);
  let admin = false;
  try {
    admin = (await deps.isAdmin(jwt)) === true;
  } catch (e) {
    console.error(`hq-logs: hq_is_admin failed: ${e instanceof Error ? e.message : String(e)}`);
    admin = false;
  }
  if (!admin) return reply({ error: "forbidden" }, 403);

  const hours = clampHours(new URL(req.url).searchParams.get("hours"), cfg);
  const now = deps.now();
  const notConnected = (reason: string, detail?: string) =>
    reply({ connected: false, reason, ...(detail ? { detail } : {}), hours, generated_at: now.toISOString(), functions: [] });

  const token = deps.env(cfg.tokenSecret)?.trim();
  if (!token) return notConnected(`${cfg.tokenSecret} secret not set`);
  const ref = projectRef(deps.env, cfg);
  if (!ref) return notConnected(`project ref unknown (set ${cfg.projectRefSecret})`);

  const spans = windows(now, hours, cfg.chunkHours);
  const countsQ = countsSql(cfg.countRowLimit);
  const samplesQ = samplesSql(cfg.sampleRowLimit);
  let countRows: Record<string, unknown>[] = [];
  try {
    const parts = await Promise.all(spans.map((w) => queryLogs(deps, logsUrl(cfg.managementApiBase, ref, countsQ, w.start, w.end), token, cfg)));
    countRows = parts.flat();
  } catch (e) {
    if (e instanceof UpstreamError) return notConnected(e.reason, e.detail || undefined);
    return notConnected("management api failed");
  }
  // Samples are a nice-to-have: their failure leaves the counts standing.
  const warnings: string[] = [];
  let sampleRows: Record<string, unknown>[] = [];
  try {
    const parts = await Promise.all(spans.map((w) => queryLogs(deps, logsUrl(cfg.managementApiBase, ref, samplesQ, w.start, w.end), token, cfg)));
    sampleRows = parts.flat();
  } catch (e) {
    warnings.push(`samples unavailable: ${e instanceof UpstreamError ? e.reason : "management api failed"}`);
  }

  const functions = aggregate(countRows, sampleRows, [token], cfg);
  return reply({ connected: true, hours, generated_at: now.toISOString(), functions, ...(warnings.length ? { warnings } : {}) });
}
