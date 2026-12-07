// events_validation.ts — measurement events, validated before insert (pure).
//
// A batch is accepted event by event: a bad event is rejected with its index
// and reason while the good ones are inserted. The whole request is refused
// only when it is not a batch at all (wrong shape, too many events).
//
// The user id NEVER comes from the body: the events function takes it from the
// verified JWT. Anonymous installs (before sign-in, e.g. the first session) are
// identified by `installId` alone.

import { CONFIG } from "./config.ts";

export type EventsConfig = typeof CONFIG.events;

/** One event as the app sends it. */
export interface IncomingEvent {
  name: string;
  installId: string;
  sessionId: string;
  clientTs: string;
  properties?: Record<string, unknown>;
  appVersion?: string;
  platform?: string;
}

/** One validated event, shaped as a `public.events` row (user_id added by the caller). */
export interface EventRow {
  event_name: string;
  install_id: string;
  session_id: string;
  client_ts: string;
  properties: Record<string, unknown>;
  app_version: string | null;
  platform: string | null;
}

export interface Rejection {
  index: number;
  reason: string;
}

export type BatchResult =
  | { ok: true; rows: EventRow[]; rejected: Rejection[] }
  | { ok: false; status: number; error: string };

const NAME = /^[a-z][a-z0-9_]{1,63}$/;
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const SESSION = /^[A-Za-z0-9_-]{8,64}$/;
const PROPERTY_KEY = /^[a-zA-Z][a-zA-Z0-9_]{0,63}$/;
const SHORT_TEXT = /^[\x20-\x7E]{1,32}$/;
const MINUTE_MS = 60 * 1000;
const DAY_MS = 24 * 60 * MINUTE_MS;

function isPlainObject(v: unknown): v is Record<string, unknown> {
  return typeof v === "object" && v !== null && !Array.isArray(v);
}

/** A property value: a string, finite number, boolean, null, or a short array of those. */
function validValue(v: unknown, cfg: EventsConfig, depth = 0): boolean {
  if (v === null || typeof v === "boolean") return true;
  if (typeof v === "number") return Number.isFinite(v);
  if (typeof v === "string") return v.length <= cfg.maxPropertyStringChars;
  if (Array.isArray(v) && depth === 0) return v.length <= 50 && v.every((x) => validValue(x, cfg, 1));
  return false;
}

/** Why one event is invalid, or null when it is valid. */
export function eventProblem(e: unknown, now: Date, cfg: EventsConfig = CONFIG.events): string | null {
  if (!isPlainObject(e)) return "not_an_object";
  const { name, installId, sessionId, clientTs, properties, appVersion, platform } = e as Record<string, unknown>;
  if (typeof name !== "string" || !NAME.test(name)) return "bad_name";
  if (!cfg.catalog.includes(name)) return "unknown_event";
  if (typeof installId !== "string" || !UUID.test(installId)) return "bad_install_id";
  if (typeof sessionId !== "string" || !SESSION.test(sessionId)) return "bad_session_id";
  if (typeof clientTs !== "string") return "bad_client_ts";
  const ts = Date.parse(clientTs);
  if (!Number.isFinite(ts)) return "bad_client_ts";
  if (ts < now.getTime() - cfg.maxClientAgeDays * DAY_MS) return "client_ts_too_old";
  if (ts > now.getTime() + cfg.maxClientSkewMinutes * MINUTE_MS) return "client_ts_in_future";
  if (properties !== undefined) {
    if (!isPlainObject(properties)) return "bad_properties";
    const keys = Object.keys(properties);
    if (keys.length > cfg.maxPropertyKeys) return "too_many_properties";
    for (const key of keys) {
      if (!PROPERTY_KEY.test(key)) return "bad_property_key";
      if (!validValue(properties[key], cfg)) return "bad_property_value";
    }
    if (new TextEncoder().encode(JSON.stringify(properties)).length > cfg.maxPropertiesBytes) return "properties_too_large";
  }
  if (appVersion !== undefined && (typeof appVersion !== "string" || !SHORT_TEXT.test(appVersion))) return "bad_app_version";
  if (platform !== undefined && (typeof platform !== "string" || !SHORT_TEXT.test(platform))) return "bad_platform";
  return null;
}

/** Validate a parsed request body `{ events: [...] }`. */
export function validateBatch(body: unknown, now: Date, cfg: EventsConfig = CONFIG.events): BatchResult {
  if (!isPlainObject(body) || !Array.isArray(body.events)) {
    return { ok: false, status: 400, error: "body must be { events: [...] }" };
  }
  const events = body.events as unknown[];
  if (events.length === 0) return { ok: false, status: 400, error: "no events" };
  if (events.length > cfg.maxBatchEvents) {
    return { ok: false, status: 413, error: `at most ${cfg.maxBatchEvents} events per batch` };
  }
  const rows: EventRow[] = [];
  const rejected: Rejection[] = [];
  events.forEach((e, index) => {
    const problem = eventProblem(e, now, cfg);
    if (problem) {
      rejected.push({ index, reason: problem });
      return;
    }
    const ev = e as IncomingEvent;
    rows.push({
      event_name: ev.name,
      install_id: ev.installId.toLowerCase(),
      session_id: ev.sessionId,
      client_ts: new Date(Date.parse(ev.clientTs)).toISOString(),
      properties: ev.properties ?? {},
      app_version: ev.appVersion ?? null,
      platform: ev.platform ?? null,
    });
  });
  return { ok: true, rows, rejected };
}
