// source_page_store.ts — the `source` function's real ports (Deno only; not imported by the unit tests).
//
// Reads: `channels`, `videos`, `source_videos` / `source_news_items` / `source_upload_exclusions`
// (migration 0031), `official_candidates` (0023), `discover_candidates_v2` (0029). Writes: the
// on-demand cache `source_pages` (0031), the pool on a first play (`upsert_pool_videos`, 0026) and
// `videos.first_played_at` (0031). Spend: `try_reserve_youtube_units` (kind `source_page`, 0002),
// `consume_daily_counter` (0011), `consume_anon_allowance` (0027). Secrets: YOUTUBE_API_KEY (optional:
// without it pages are served from the pool and the cache), ANON_LIMIT_SALT (optional).

import { SOURCE_PAGE_CONFIG } from "./config.ts";
import { anonIpSalt, supabaseAnonLimiter } from "./anon_limits_runtime.ts";
import { quotaDay, utcDay } from "./quota.ts";
import { adminClient, config } from "./runtime.ts";
import type { NewsCandidateRow } from "./feed_v2_select.ts";
import type { DiscoverCandidateRow } from "./first_open.ts";
import type { OfficialCandidateRow } from "./official_accounts.ts";
import type { ChannelInfo, SourcePageDeps, YTOutcome } from "./source_page_handler.ts";
import type { SourcePageCacheRow, SourceVideoRow } from "./source_page.ts";
import { TOPIC_TREE } from "./topics.ts";
import { channelsByIds, playlistPage, videosByIds } from "./youtube.ts";
import type { YouTubeClient, YTResult } from "./youtube.ts";
import type { YTVideoItem } from "./types.ts";

function outcome<T, U>(r: YTResult<T>, map: (v: T) => U): YTOutcome<U> {
  return r.ok ? { ok: true, value: map(r.value) } : { ok: false, quotaExceeded: r.quotaExceeded, reason: r.reason };
}

export function sourcePageDeps(): SourcePageDeps {
  const db = adminClient();
  const cfg = config();
  const page = SOURCE_PAGE_CONFIG;
  const key = Deno.env.get("YOUTUBE_API_KEY")?.trim();
  const yt: YouTubeClient | null = key ? { key, timeoutMs: page.youtubeTimeoutMs } : null;
  const rpc = async <T>(name: string, args: Record<string, unknown>): Promise<T> => {
    const { data, error } = await db.rpc(name, args);
    if (error) throw new Error(`${name} failed: ${error.message}`);
    return data as T;
  };
  return {
    cfg,
    page,
    tree: TOPIC_TREE,
    now: () => new Date(),
    async channel(id) {
      const { data, error } = await db.from("channels").select("status, language, title, subscriber_count, description").eq("id", id).maybeSingle();
      if (error) throw new Error(`channels read failed: ${error.message}`);
      return (data as ChannelInfo | null) ?? null;
    },
    poolVideos: async (p) => (await rpc<SourceVideoRow[] | null>("source_videos", { p })) ?? [],
    async exclusions(ids, country) {
      const rows = await rpc<{ id: string }[] | string[] | null>("source_upload_exclusions", {
        p: {
          ids, country, unplayableMinInstalls: cfg.availability.reportMinInstalls, unplayableDays: cfg.availability.reportWindowDays,
          unplayableGlobalCodes: [...cfg.availability.globalCodes], unplayableCountryCodes: [...cfg.availability.countryCodes],
        },
      });
      return new Set((rows ?? []).map((r) => (typeof r === "string" ? r : r.id)));
    },
    newsItems: async (p) => (await rpc<NewsCandidateRow[] | null>("source_news_items", { p })) ?? [],
    officialItems: async (p) => (await rpc<OfficialCandidateRow[] | null>("official_candidates", { p })) ?? [],
    discoverItems: async (p) => (await rpc<DiscoverCandidateRow[] | null>("discover_candidates_v2", { p })) ?? [],
    async queueVersions(language, level, ids) {
      const { error } = await db.rpc("queue_level_versions", { p_language: language, p_level: level, p_original_ids: ids });
      if (error) console.error(`queue_level_versions failed: ${error.message}`);
    },
    async cached(channelId) {
      const { data, error } = await db.from("source_pages").select("kind, source_id, profile, uploads, next_page_token, fetched_at")
        .eq("kind", "video").eq("source_id", channelId).maybeSingle();
      if (error) throw new Error(`source_pages read failed: ${error.message}`);
      return (data as SourcePageCacheRow | null) ?? null;
    },
    async store(row) {
      const { error } = await db.from("source_pages").upsert({ ...row, opened_at: new Date().toISOString() }, { onConflict: "kind,source_id" });
      if (error) console.error(`source_pages upsert ${row.source_id} failed: ${error.message}`);
    },
    youtube: yt
      ? {
        channel: async (id) => outcome(await channelsByIds(yt, [id]), (v) => (v.items ?? [])[0] ?? null),
        uploads: async (playlistId, token, max) => outcome(await playlistPage(yt, playlistId, token, max), (v) => v),
        videos: async (ids) => outcome(await videosByIds(yt, ids), (v) => (v.items ?? []) as YTVideoItem[]),
      }
      : null,
    async reserveUnits(units) {
      return await rpc<boolean>("try_reserve_youtube_units", {
        p_day: quotaDay(new Date(), cfg.quota.resetTimeZone), p_kind: "source_page", p_units: units,
        p_kind_cap: page.dailyYouTubeUnits, p_day_ceiling: cfg.quota.dailyUnits - cfg.quota.safetyMarginUnits,
      }) === true;
    },
    async consumeDaily(kind, cap) {
      return await rpc<boolean>("consume_daily_counter", { p_kind: kind, p_day: utcDay(new Date()), p_cap: cap }) === true;
    },
    limiter: supabaseAnonLimiter(db),
    ipSalt: anonIpSalt(),
    async inPool(videoId) {
      const { data, error } = await db.from("videos").select("id").eq("id", videoId).maybeSingle();
      if (error) throw new Error(`videos read failed: ${error.message}`);
      return data !== null;
    },
    async addToPool(row) {
      const inserted = await rpc<number>("upsert_pool_videos", { p_rows: [row] });
      if (Number(inserted) > 0) return true;
      // Not inserted: a rejected id (never re-admitted), or a concurrent first play that won the race.
      const { data } = await db.from("videos").select("id").eq("id", row.id).maybeSingle();
      return data !== null;
    },
    async markPlayed(videoId) {
      const { error } = await db.from("videos").update({ first_played_at: new Date().toISOString() })
        .eq("id", videoId).is("first_played_at", null);
      if (error) console.error(`first_played_at ${videoId} failed: ${error.message}`);
    },
  };
}
