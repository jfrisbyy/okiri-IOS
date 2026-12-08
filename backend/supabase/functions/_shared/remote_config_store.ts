// remote_config_store.ts — the remote config's real dependencies (Deno only; not imported by the unit tests).
//
//   • remoteConfigDeps(): wires the `remote-config` function (remote_config.ts) to `remote_config_snapshot()`
//     (migration 0032), with a short per-instance cache (REMOTE_CONFIG.instanceCacheSeconds).
//   • storeModeCaptionsGuard(db): the `allowsCaptions` check `captions` and `transcript-proxy` ask before serving
//     or fetching a YouTube video's caption text (`store_mode_allows_captions`, 0032), cached per video id for the
//     same short time.

import { REMOTE_CONFIG } from "./config.ts";
import type { RemoteConfigDeps, RemoteConfigSnapshot } from "./remote_config.ts";
import { adminClient } from "./runtime.ts";
import type { Db } from "./runtime.ts";

let cachedSnapshot: { at: number; value: RemoteConfigSnapshot } | null = null;
const allowCache = new Map<string, { at: number; allowed: boolean }>();
const ALLOW_CACHE_MAX = 2_000;

async function readSnapshot(db: Db): Promise<RemoteConfigSnapshot> {
  const now = Date.now();
  if (cachedSnapshot && now - cachedSnapshot.at < REMOTE_CONFIG.instanceCacheSeconds * 1000) return cachedSnapshot.value;
  const { data, error } = await db.rpc("remote_config_snapshot");
  if (error) throw new Error(`remote_config_snapshot failed: ${error.message}`);
  const raw = (data ?? {}) as { version?: unknown; values?: unknown };
  const values = raw.values && typeof raw.values === "object" && !Array.isArray(raw.values)
    ? raw.values as Record<string, unknown>
    : {};
  const value: RemoteConfigSnapshot = { version: Number(raw.version) || 0, values };
  cachedSnapshot = { at: now, value };
  return value;
}

export function remoteConfigDeps(): RemoteConfigDeps {
  const db = adminClient();
  return { snapshot: () => readSnapshot(db) };
}

/** The store-mode caption check for one database client. Throws when the check cannot be made. */
export function storeModeCaptionsGuard(db: Db): { allowsCaptions(videoId: string): Promise<boolean> } {
  return {
    async allowsCaptions(videoId: string): Promise<boolean> {
      const now = Date.now();
      const hit = allowCache.get(videoId);
      if (hit && now - hit.at < REMOTE_CONFIG.instanceCacheSeconds * 1000) return hit.allowed;
      const { data, error } = await db.rpc("store_mode_allows_captions", { p_video_id: videoId });
      if (error) throw new Error(`store_mode_allows_captions failed: ${error.message}`);
      const allowed = data !== false;
      if (allowCache.size >= ALLOW_CACHE_MAX) allowCache.clear();
      allowCache.set(videoId, { at: now, allowed });
      return allowed;
    },
  };
}
