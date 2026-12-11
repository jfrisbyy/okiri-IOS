// events_validation.ts — measurement events, validated before insert (pure).
//
// A batch is accepted event by event: a bad event is rejected with its index
// and reason while the good ones are inserted. The whole request is refused
// only when it is not a batch at all (wrong shape, too many events).
//
// The user id NEVER comes from the body: the events function takes it from the
// verified JWT. Anonymous installs (before sign-in, e.g. the first session) are
// identified by `installId` alone.
//
// Two shapes are accepted (FE-3):
//   • v2 — an event with an `eventId` (UUID): checked against the frozen v2
//     catalogue (`EVENTS_V2`, the runtime copy of events_v2.json): closed,
//     typed properties, `targetLanguage` on every event and configured on the
//     server, search text refused, owner-gated properties refused until the
//     owner allows them (`CONFIG.eventsV2.allowGated`). The id makes a retried
//     batch idempotent (unique `events.event_id`, inserted ON CONFLICT DO NOTHING).
//   • v1 — no `eventId`: the original loose rules (names from
//     CONFIG.events.catalog, flat scalar values), kept so older builds and the
//     four existing dashboard views keep working. Search text is refused here too.

import { CONFIG } from "./config.ts";
import type { Config } from "./config.ts";
import { EVENTS_V2, SEARCH_TEXT_PROPERTIES } from "./events_v2_catalog.ts";
import { matchesType } from "./events_v2_contract.ts";
import type { EventSpec } from "./events_v2_contract.ts";
import { DECISION_LOG_EVENTS, decisionProblems, levelBeliefProblems, namesKidsBuild } from "./feed_decision.ts";

export type EventsConfig = typeof CONFIG.events;

/** What the v2 path needs beyond the v1 limits: the configured languages and the owner's gates. */
export interface EventsV2Options {
  /** Target languages the server is configured for (CONFIG.languages keys). */
  languages: readonly string[];
  /** Gated properties ("event.property" / "event.*") the owner allows. */
  allowGated: readonly string[];
}

/** The v2 options of a configuration. */
export function eventsV2Options(cfg: Pick<Config, "languages" | "eventsV2">): EventsV2Options {
  return { languages: Object.keys(cfg.languages), allowGated: cfg.eventsV2.allowGated };
}

/** One event as the app sends it (`eventId` only on v2 events). */
export interface IncomingEvent {
  eventId?: string;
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
  /** The client's idempotency key (v2), null for v1 events. */
  event_id: string | null;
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

/** Why one event is invalid, or null when it is valid (v2 when it carries `eventId`, else v1). */
export function eventProblem(
  e: unknown,
  now: Date,
  cfg: EventsConfig = CONFIG.events,
  v2: EventsV2Options = eventsV2Options(CONFIG),
): string | null {
  if (!isPlainObject(e)) return "not_an_object";
  if (Object.hasOwn(e, "eventId")) return eventV2Problem(e, now, cfg, v2);
  const { name, properties } = e;
  if (typeof name !== "string" || !NAME.test(name)) return "bad_name";
  if (!cfg.catalog.includes(name)) return "unknown_event";
  const envelope = envelopeProblem(e, now, cfg);
  if (envelope) return envelope;
  if (properties !== undefined) {
    if (!isPlainObject(properties)) return "bad_properties";
    for (const key of Object.keys(properties)) {
      if (!PROPERTY_KEY.test(key)) return "bad_property_key";
      if (!validValue(properties[key], cfg)) return "bad_property_value";
    }
    if (name === "search_submit" && SEARCH_TEXT_PROPERTIES.some((k) => Object.hasOwn(properties, k))) return "forbidden_property";
  }
  return null;
}

/**
 * The limits every event meets, v1 or v2: ids, timestamp window, property count
 * and size, app version and platform. Null when they hold.
 */
function envelopeProblem(e: Record<string, unknown>, now: Date, cfg: EventsConfig): string | null {
  const { installId, sessionId, clientTs, properties, appVersion, platform } = e;
  if (typeof installId !== "string" || !UUID.test(installId)) return "bad_install_id";
  if (typeof sessionId !== "string" || !SESSION.test(sessionId)) return "bad_session_id";
  if (typeof clientTs !== "string") return "bad_client_ts";
  const ts = Date.parse(clientTs);
  if (!Number.isFinite(ts)) return "bad_client_ts";
  if (ts < now.getTime() - cfg.maxClientAgeDays * DAY_MS) return "client_ts_too_old";
  if (ts > now.getTime() + cfg.maxClientSkewMinutes * MINUTE_MS) return "client_ts_in_future";
  if (properties !== undefined) {
    if (!isPlainObject(properties)) return "bad_properties";
    if (Object.keys(properties).length > cfg.maxPropertyKeys) return "too_many_properties";
    if (new TextEncoder().encode(JSON.stringify(properties)).length > cfg.maxPropertiesBytes) return "properties_too_large";
  }
  if (appVersion !== undefined && (typeof appVersion !== "string" || !SHORT_TEXT.test(appVersion))) return "bad_app_version";
  if (platform !== undefined && (typeof platform !== "string" || !SHORT_TEXT.test(platform))) return "bad_platform";
  return null;
}

/**
 * A v2 event against the frozen catalogue. Checked in this order, so the
 * reason is the most useful one: fields, name, language, privacy (search text,
 * owner gates), then each property's presence and type.
 */
function eventV2Problem(e: Record<string, unknown>, now: Date, cfg: EventsConfig, v2: EventsV2Options): string | null {
  const fields = EVENTS_V2.common.fields;
  const known = new Set([...fields.required, ...fields.optional]);
  for (const f of fields.required) if (!Object.hasOwn(e, f)) return f === "properties" ? "bad_properties" : `missing_${snake(f)}`;
  for (const f of Object.keys(e)) if (!known.has(f)) return "unknown_field";
  if (typeof e.eventId !== "string" || !UUID.test(e.eventId)) return "bad_event_id";
  const name = e.name;
  if (typeof name !== "string" || !NAME.test(name)) return "bad_name";
  if (!Object.hasOwn(EVENTS_V2.catalog, name)) return "unknown_event";
  const spec: EventSpec = EVENTS_V2.catalog[name];
  const envelope = envelopeProblem(e, now, cfg);
  if (envelope) return envelope;
  const props = e.properties;
  if (!isPlainObject(props)) return "bad_properties";

  const language = props.targetLanguage;
  if (language === undefined) return "missing_target_language";
  if (!matchesType("language", language)) return "bad_target_language";
  if (!v2.languages.includes(language as string)) return "unknown_language";

  const forbidden = new Set([...(spec.forbidden ?? []), ...(name === "search_submit" ? SEARCH_TEXT_PROPERTIES : [])]);
  for (const key of Object.keys(props)) {
    if (!PROPERTY_KEY.test(key)) return "bad_property_key";
    if (forbidden.has(key)) return "forbidden_property";
  }
  for (const gate of Object.keys(spec.gated ?? {})) {
    const allowed = v2.allowGated.includes(`${name}.${gate}`);
    if (allowed) continue;
    if (gate === "*") return "gated_event";
    if (Object.hasOwn(props, gate)) return "gated_property";
  }

  const common = EVENTS_V2.common.properties;
  const required = { ...common.required, ...(spec.required ?? {}) };
  const optional = { ...common.optional, ...(spec.optional ?? {}) };
  for (const [key, type] of Object.entries(required)) {
    if (!Object.hasOwn(props, key)) return "missing_property";
    if (!matchesType(type, props[key])) return "bad_property_value";
  }
  for (const [key, value] of Object.entries(props)) {
    if (Object.hasOwn(required, key)) continue;
    const type = Object.hasOwn(optional, key) ? optional[key] : undefined;
    if (type === undefined) {
      if (!spec.open) return "unknown_property";
      if (!validValue(value, cfg)) return "bad_property_value";
      continue;
    }
    if (!matchesType(type, value)) return "bad_property_value";
  }
  // Engine v3 (design §6, §7.2): the decision log is never a Kids build's, and a decision's probabilities,
  // alternatives and maps obey `_shared/feed_decision.ts`.
  if ((DECISION_LOG_EVENTS.includes(name) || Object.hasOwn(props, "decisionId")) && namesKidsBuild(e)) return "kids_not_logged";
  if (name === "feed_decision" && decisionProblems(props).length > 0) return "bad_decision";
  if (name === "level_belief" && levelBeliefProblems(props).length > 0) return "bad_level_belief";
  return null;
}

/** `installId` → `install_id` (reason codes). */
function snake(field: string): string {
  return field.replace(/[A-Z]/g, (c) => `_${c.toLowerCase()}`);
}

/**
 * Validate a parsed request body `{ events: [...] }`. A v2 event whose `eventId`
 * already appeared earlier in the same batch is rejected as `duplicate_event_id`
 * (the first copy is kept); across batches the database ignores repeats.
 */
export function validateBatch(
  body: unknown,
  now: Date,
  cfg: EventsConfig = CONFIG.events,
  v2: EventsV2Options = eventsV2Options(CONFIG),
): BatchResult {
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
  const seenIds = new Set<string>();
  events.forEach((e, index) => {
    const problem = eventProblem(e, now, cfg, v2);
    if (problem) {
      rejected.push({ index, reason: problem });
      return;
    }
    const ev = e as IncomingEvent;
    const eventId = ev.eventId?.toLowerCase() ?? null;
    if (eventId !== null) {
      if (seenIds.has(eventId)) {
        rejected.push({ index, reason: "duplicate_event_id" });
        return;
      }
      seenIds.add(eventId);
    }
    rows.push({
      event_id: eventId,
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
