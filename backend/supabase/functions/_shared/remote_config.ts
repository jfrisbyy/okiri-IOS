// remote_config.ts — FE-19 remote config, kill switches and the YouTube store mode (wave 5; owner, 8 December 2026:
// "YouTube compliance stance"). Pure: the unit tests import it with fakes; remote_config_store.ts wires the database.
//
// GET (or POST) /functions/v1/remote-config   (anyone: signed in or not, the public project key is enough)
//   → 200 {"v": 1, "version", "switches": {kiri_chat, speech, smart_search, news, reverse_videos, captions_overlay},
//          "storeMode", "playerIdentity": "honest"|"legacy_origin", "features": {name: bool}, "maxAgeSeconds",
//          "rollouts": {name: rule}}   (HQ v1.1, docs/okiri-hq-v11.md §1: only valid rules, at most 100; `v` stays 1)
//   → 503 {"error"} when the rows cannot be read: the app keeps its cached answer, or its own defaults.
//
// The rows (`remote_config`, migration 0032) are read tolerantly: an unknown key is ignored, a value of the wrong type
// leaves the default, a bad feature name is dropped. Store mode forces the honest player identity (the legacy origin
// is a rollback for the full experience only). The reply carries nothing about the caller.
//
// Store mode on the server (defence in depth; the app already stops asking): `captions` and `transcript-proxy` refuse
// caption text for a YouTube video unless `store_mode_allows_captions` says the video is Okiri's own (see
// `storeModeRefusal`).

import { REMOTE_CONFIG } from "./config.ts";
import { sanitizeRollouts } from "./rollouts.ts";
import type { RolloutRule } from "./rollouts.ts";

export interface RemoteConfigRow {
  key: string;
  value: unknown;
}

export interface RemoteConfigSnapshot {
  version: number;
  values: Record<string, unknown>;
}

export interface RemoteConfigWire {
  v: number;
  version: number;
  switches: Record<string, boolean>;
  storeMode: boolean;
  playerIdentity: string;
  features: Record<string, boolean>;
  maxAgeSeconds: number;
  /** HQ v1.1 rollouts: the `rollouts` row's rules that pass validation, rule by rule (rollouts.ts). */
  rollouts: Record<string, RolloutRule>;
}

/** The configuration this file reads (tests pass variants of the same shape). */
export interface RemoteConfigSettings {
  version: number;
  switches: Record<string, boolean>;
  storeMode: boolean;
  playerIdentities: readonly string[];
  featureNamePattern: RegExp;
  maxFeatures: number;
  maxAgeSeconds: number;
  httpCacheSeconds: number;
}

const DEFAULT: RemoteConfigSettings = REMOTE_CONFIG;

/** The reply for a snapshot: the defaults, overridden by every well-typed known value. */
export function buildRemoteConfig(snapshot: RemoteConfigSnapshot, cfg: RemoteConfigSettings = DEFAULT): RemoteConfigWire {
  const values = snapshot.values && typeof snapshot.values === "object" && !Array.isArray(snapshot.values) ? snapshot.values : {};
  const switches: Record<string, boolean> = {};
  for (const [name, fallback] of Object.entries(cfg.switches)) {
    const raw = values[name];
    switches[name] = typeof raw === "boolean" ? raw : fallback;
  }
  const storeMode = typeof values.store_mode === "boolean" ? values.store_mode : cfg.storeMode;
  const identityRaw = values.player_identity;
  let playerIdentity = typeof identityRaw === "string" && cfg.playerIdentities.includes(identityRaw)
    ? identityRaw
    : cfg.playerIdentities[0];
  if (storeMode) playerIdentity = cfg.playerIdentities[0];
  const features: Record<string, boolean> = {};
  const rawFeatures = values.features;
  if (rawFeatures && typeof rawFeatures === "object" && !Array.isArray(rawFeatures)) {
    for (const [name, on] of Object.entries(rawFeatures as Record<string, unknown>)) {
      if (Object.keys(features).length >= cfg.maxFeatures) break;
      if (typeof on === "boolean" && cfg.featureNamePattern.test(name)) features[name] = on;
    }
  }
  const version = Number.isFinite(snapshot.version) && snapshot.version > 0 ? Math.floor(snapshot.version) : 0;
  const rollouts = sanitizeRollouts(values.rollouts);
  return { v: cfg.version, version, switches, storeMode, playerIdentity, features, maxAgeSeconds: cfg.maxAgeSeconds, rollouts };
}

/** Rows (`key`, `value`) as a snapshot (the store reads `remote_config_snapshot()`; tests pass rows). */
export function snapshotOf(rows: readonly RemoteConfigRow[], version: number): RemoteConfigSnapshot {
  const values: Record<string, unknown> = {};
  for (const row of rows) if (typeof row.key === "string") values[row.key] = row.value;
  return { version, values };
}

/** Whether store mode is on in a snapshot (a missing or ill-typed row: the default). */
export function storeModeOn(snapshot: RemoteConfigSnapshot | null, cfg: RemoteConfigSettings = DEFAULT): boolean {
  if (!snapshot) return cfg.storeMode;
  const raw = snapshot.values?.store_mode;
  return typeof raw === "boolean" ? raw : cfg.storeMode;
}

export interface RemoteConfigDeps {
  /** The current snapshot. Throws when the database cannot be read. */
  snapshot(): Promise<RemoteConfigSnapshot>;
}

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info",
  "access-control-allow-methods": "GET, POST, OPTIONS",
};

function respond(body: unknown, status: number, cacheSeconds: number): Response {
  const cache = status === 200 && cacheSeconds > 0 ? `public, max-age=${cacheSeconds}` : "no-store";
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": cache, ...CORS },
  });
}

/** GET or POST /functions/v1/remote-config. The body, if any, is ignored (nothing about the caller is read). */
export async function handleRemoteConfig(req: Request, deps: RemoteConfigDeps, cfg: RemoteConfigSettings = DEFAULT): Promise<Response> {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });
  if (req.method !== "GET" && req.method !== "POST") return respond({ error: "method not allowed" }, 405, 0);
  let snapshot: RemoteConfigSnapshot;
  try {
    snapshot = await deps.snapshot();
  } catch (e) {
    console.error(`remote-config read failed: ${e instanceof Error ? e.message : String(e)}`);
    return respond({ error: "unavailable" }, 503, 0);
  }
  return respond(buildRemoteConfig(snapshot, cfg), 200, cfg.httpCacheSeconds);
}

/**
 * The store-mode guard `captions` and `transcript-proxy` share: true when caption text for `videoId` must NOT be
 * served or fetched (store mode is on and the video is not Okiri's own). If the check is unavailable, withhold caption text until ownership or permission can be verified.
 */
export async function storeModeRefusal(
  videoId: string,
  deps: { allowsCaptions(videoId: string): Promise<boolean> },
): Promise<boolean> {
  try {
    return !(await deps.allowsCaptions(videoId));
  } catch (e) {
    console.error(`store mode check failed for ${videoId}: ${e instanceof Error ? e.message : String(e)}`);
    return true;
  }
}
