// availability.ts — never serve a video the learner cannot play (0026,
// docs/unavailable-videos.md). Pure: no Deno APIs.
//
// Three pieces, each mirrored by SQL in migration 0026 and pinned by
// tests/availability_test.ts:
//  • the learner's country (`learnerCountry`): the v2 request's optional `country`,
//    else `news.countryCode` (the device region the app already sends), else a
//    country header the platform may add (`cf-ipcountry`, …), else none — and
//    none means no region filtering at all;
//  • the region rule (`playableIn`): a video with a blocked list naming the country,
//    or an allowed list not naming it, is not served there (`feed_v2_eligible`);
//  • the report rule (`excludedByReports`): `playback_unavailable` events become
//    rows of `unplayable_reports`; a video is excluded for a country once
//    `reportMinInstalls` distinct installs there reported a country code, and
//    everywhere once that many installs (any country) reported a global code.

import { CONFIG } from "./config.ts";
import type { EventRow } from "./events_validation.ts";

/** CONFIG.availability, widened (CONFIG is `as const`). */
export interface AvailabilityConfig {
  reportMinInstalls: number;
  reportWindowDays: number;
  globalCodes: readonly number[];
  countryCodes: readonly number[];
  knownCodes: readonly number[];
  countryHeaders: readonly string[];
  maxReportsPerBatch: number;
  backfillMaxVideos: number;
}

const COUNTRY = /^[A-Z]{2}$/;
const VIDEO_ID = /^[A-Za-z0-9_-]{11}$/;
/** Cloudflare's "unknown" and "Tor" pseudo-countries. */
const NOT_A_COUNTRY = new Set(["XX", "T1"]);

/** An ISO 3166-1 alpha-2 code, upper-cased; null for anything else (and for XX/T1). */
export function countryCode(raw: unknown): string | null {
  if (typeof raw !== "string") return null;
  const c = raw.trim().toUpperCase();
  return COUNTRY.test(c) && !NOT_A_COUNTRY.has(c) ? c : null;
}

/** The first country a platform header carries, in `cfg.countryHeaders` order. */
export function headerCountry(headers: Headers, cfg: AvailabilityConfig = CONFIG.availability): string | null {
  for (const name of cfg.countryHeaders) {
    const c = countryCode(headers.get(name));
    if (c) return c;
  }
  return null;
}

/**
 * The learner's country for region filtering, in the order the brief sets: the
 * request's explicit `country`, the news country the app sends (the device region),
 * then a platform header. Null = unknown: no region filtering.
 */
export function learnerCountry(
  request: { country?: string | null; news?: { countryCode?: string | null } },
  headers: Headers | null,
  cfg: AvailabilityConfig = CONFIG.availability,
): string | null {
  return countryCode(request.country) ?? countryCode(request.news?.countryCode) ?? (headers ? headerCountry(headers, cfg) : null);
}

/** The region columns of a pool video. */
export interface RegionColumns {
  region_allowed: readonly string[] | null;
  region_blocked: readonly string[] | null;
}

/**
 * Whether a video may be served to a learner in `country` (the SQL clause of
 * `feed_v2_eligible`). An empty allow-list plays nowhere, whatever the country;
 * otherwise an unknown country is never filtered.
 */
export function playableIn(v: RegionColumns, country: string | null): boolean {
  if (v.region_allowed !== null && v.region_allowed.length === 0) return false;
  if (country === null) return true;
  if (v.region_blocked !== null && v.region_blocked.includes(country)) return false;
  if (v.region_allowed !== null && !v.region_allowed.includes(country)) return false;
  return true;
}

/** One row of `unplayable_reports` as `record_unplayable_reports` takes it. */
export interface UnplayableReport {
  video_id: string;
  install_id: string;
  /** "" when unknown. */
  country: string;
  code: number;
}

/** A stored report with its last occurrence (the SQL rule's input). */
export interface StoredReport extends UnplayableReport {
  last_at: Date;
}

/**
 * The reports a batch of validated, NEWLY inserted events carries: every
 * `playback_unavailable` with a well-formed video id and a known code. The
 * country is the event's own (`properties.country`), else the request's header
 * country. At most `cfg.maxReportsPerBatch` rows; one per (video, install, country, code).
 */
export function unplayableReports(
  rows: readonly Pick<EventRow, "event_name" | "install_id" | "properties">[],
  fallbackCountry: string | null,
  cfg: AvailabilityConfig = CONFIG.availability,
): UnplayableReport[] {
  const out: UnplayableReport[] = [];
  const keys = new Set<string>();
  for (const r of rows) {
    if (r.event_name !== "playback_unavailable") continue;
    const p = r.properties ?? {};
    const videoId = typeof p.videoId === "string" && VIDEO_ID.test(p.videoId) ? p.videoId : null;
    const code = typeof p.code === "number" && Number.isInteger(p.code) && cfg.knownCodes.includes(p.code) ? p.code : null;
    if (!videoId || code === null) continue;
    const country = countryCode(p.country) ?? fallbackCountry ?? "";
    const key = `${videoId}|${r.install_id}|${country}|${code}`;
    if (keys.has(key)) continue;
    keys.add(key);
    out.push({ video_id: videoId, install_id: r.install_id, country, code });
    if (out.length >= cfg.maxReportsPerBatch) break;
  }
  return out;
}

/**
 * Whether a video's reports exclude it for a learner in `country` at `now` (the
 * SQL `not exists` of `feed_v2_eligible`): `reportMinInstalls` distinct installs
 * within `reportWindowDays` with a global code (any country), or with a country
 * code from the learner's own country.
 */
export function excludedByReports(
  reports: readonly StoredReport[],
  country: string | null,
  now: Date,
  cfg: AvailabilityConfig = CONFIG.availability,
): boolean {
  const since = now.getTime() - cfg.reportWindowDays * 86_400_000;
  const recent = reports.filter((r) => r.last_at.getTime() > since);
  const global = new Set(recent.filter((r) => cfg.globalCodes.includes(r.code)).map((r) => r.install_id));
  if (global.size >= cfg.reportMinInstalls) return true;
  if (country === null) return false;
  const local = new Set(recent.filter((r) => r.country === country && cfg.countryCodes.includes(r.code)).map((r) => r.install_id));
  return local.size >= cfg.reportMinInstalls;
}

/** The availability fields of `feed_candidates_v2`'s parameter (read by `feed_v2_eligible`). */
export function availabilityParams(country: string | null, cfg: AvailabilityConfig = CONFIG.availability) {
  return {
    country,
    unplayableMinInstalls: cfg.reportMinInstalls,
    unplayableDays: cfg.reportWindowDays,
    unplayableGlobalCodes: [...cfg.globalCodes],
    unplayableCountryCodes: [...cfg.countryCodes],
  };
}
