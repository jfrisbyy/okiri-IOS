// source_page_store.ts — the `source` function's real ports (Deno only; not imported by the unit tests).
//
// Reads: `channels`, `videos`, `source_videos` / `source_news_items` / `source_upload_exclusions`
// (migration 0031), `official_candidates` (0023), `discover_candidates_v2` (0029), and source
// catalogue keyset RPCs (0036). Writes: the
// on-demand cache `source_pages` (0031), the pool on a first play (`upsert_pool_videos`, 0026) and
// `videos.first_played_at` (0031). Spend: `try_reserve_youtube_units` (kind `source_page`, 0002),
// `consume_daily_counter` (0011), `consume_anon_allowance` (0027). Secrets: YOUTUBE_API_KEY (optional:
// without it pages are served from the pool and the cache), ANON_LIMIT_SALT (optional).

import { SOURCE_PAGE_CONFIG } from "./config.ts";
import { anonIpSalt, supabaseAnonLimiter } from "./anon_limits_runtime.ts";
import { quotaDay, utcDay } from "./quota.ts";
import { adminClient, callerUserId, config } from "./runtime.ts";
import type { NewsCandidateRow } from "./feed_v2_select.ts";
import type { DiscoverCandidateRow } from "./first_open.ts";
import type { OfficialCandidateRow } from "./official_accounts.ts";
import type { ChannelInfo, SourcePageDeps, YTOutcome } from "./source_page_handler.ts";
import type { SourcePageCacheRow, SourceVideoRow } from "./source_page.ts";
import { sourceCursorKey } from "./source_page_cursor.ts";
import { TOPIC_TREE } from "./topics.ts";
import { channelsByIds, playlistPage, videosByIds } from "./youtube.ts";
import type { YouTubeClient, YTResult } from "./youtube.ts";
import type { YTVideoItem } from "./types.ts";

function outcome<T, U>(r: YTResult<T>, map: (v: T) => U): YTOutcome<U> {
  return r.ok ? { ok: true, value: map(r.value) } : { ok: false, quotaExceeded: r.quotaExceeded, reason: r.reason };
}

function cursorSecret(): string | undefined {
  const explicit = Deno.env.get("SOURCE_PAGE_CURSOR_SECRET")?.trim();
  if (explicit) return explicit;
  const keys = Deno.env.get("SUPABASE_SECRET_KEYS");
  if (keys) {
    try {
      const key = JSON.parse(keys)?.default;
      if (typeof key === "string" && key) return key;
    } catch { /* Use the legacy service-role key. */ }
  }
  return Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")?.trim();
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
  const cacheColumns = "kind, source_id, profile, uploads, next_page_token, fetched_at";
  async function cached(channelId: string): Promise<SourcePageCacheRow | null> {
    const { data, error } = await db.from("source_pages").select(cacheColumns)
      .eq("kind", "video").eq("source_id", channelId).maybeSingle();
    if (error) throw new Error(`source_pages read failed: ${error.message}`);
    return (data as SourcePageCacheRow | null) ?? null;
  }
  async function uploadExclusions(ids: string[], country: string | null): Promise<Set<string>> {
    const rows = await rpc<{ id: string }[] | string[] | null>("source_upload_exclusions", {
      p: {
        ids, country, unplayableMinInstalls: cfg.availability.reportMinInstalls, unplayableDays: cfg.availability.reportWindowDays,
        unplayableGlobalCodes: [...cfg.availability.globalCodes], unplayableCountryCodes: [...cfg.availability.countryCodes],
      },
    });
    return new Set((rows ?? []).map((row) => typeof row === "string" ? row : row.id));
  }
  // Service-role reads bypass RLS. Recheck the same public floor on legacy pages and
  // on first play, including the row that wins a concurrent add.
  function publicPoolIds() {
    return db.from("videos").select("id")
      .eq("visibility", "all").eq("privacy_status", "public").not("made_for_kids", "is", true)
      .eq("is_embeddable", true).eq("is_age_restricted", false).or("region_allowed.is.null,region_allowed.neq.{}")
      .gt("metadata_refreshed_at", new Date(Date.now() - cfg.feedV2.metadataMaxAgeDays * 86_400_000).toISOString())
      .in("pool_status", ["ready", "candidate"]);
  }
  async function inPool(videoId: string) {
    const { data, error } = await publicPoolIds().eq("id", videoId).maybeSingle();
    if (error) throw new Error(`videos read failed: ${error.message}`);
    return data !== null;
  }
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
    async poolVideos(p) {
      const rows = (await rpc<SourceVideoRow[] | null>(p.catalogue === true ? "source_video_catalogue" : "source_videos", { p })) ?? [];
      // The catalogue RPC applies visibility and availability before selecting the window.
      if (p.catalogue === true || rows.length === 0) return rows;
      const ids = rows.map((row) => row.id);
      const [publicRows, excluded] = await Promise.all([
        publicPoolIds().in("id", ids),
        uploadExclusions(ids, typeof p.country === "string" ? p.country : null),
      ]);
      if (publicRows.error) throw new Error(`source visibility read failed: ${publicRows.error.message}`);
      const publicIds = new Set(publicRows.data.map((row) => row.id));
      return rows.filter((row) => publicIds.has(row.id) && !excluded.has(row.id));
    },
    async exclusions(ids, country) {
      if (ids.length === 0) return new Set();
      // A known pool row must enter through the checked pool read. Raw cache data cannot
      // restore a pool row that failed visibility, language, freshness or another policy gate.
      const [known, excluded] = await Promise.all([
        db.from("videos").select("id").in("id", ids), uploadExclusions(ids, country),
      ]);
      if (known.error) throw new Error(`source upload visibility read failed: ${known.error.message}`);
      for (const row of known.data) excluded.add(row.id);
      return excluded;
    },
    newsItems: async (p) => (await rpc<NewsCandidateRow[] | null>(p.catalogue === true ? "source_news_catalogue" : "source_news_items", { p })) ?? [],
    officialItems: async (p) =>
      (await rpc<OfficialCandidateRow[] | null>(p.catalogue === true ? "source_official_catalogue" : "official_candidates", { p })) ?? [],
    discoverItems: async (p) =>
      (await rpc<DiscoverCandidateRow[] | null>(p.catalogue === true ? "source_article_catalogue" : "discover_candidates_v2", { p })) ?? [],
    async queueVersions(language, level, ids) {
      const { error } = await db.rpc("queue_level_versions", { p_language: language, p_level: level, p_original_ids: ids });
      if (error) console.error(`queue_level_versions failed: ${error.message}`);
    },
    cached,
    async store(row) {
      const { error } = await db.from("source_pages").upsert({ ...row, opened_at: new Date().toISOString() }, { onConflict: "kind,source_id" });
      if (error) console.error(`source_pages upsert ${row.source_id} failed: ${error.message}`);
    },
    async advanceCache(prior, row) {
      if (!prior.fetched_at || !prior.next_page_token) return null;
      const { data, error } = await db.from("source_pages").update({ ...row, opened_at: new Date().toISOString() })
        .eq("kind", prior.kind).eq("source_id", prior.source_id).eq("fetched_at", prior.fetched_at).eq("next_page_token", prior.next_page_token)
        .select(cacheColumns).maybeSingle();
      if (error) throw new Error(`source_pages continuation failed: ${error.message}`);
      return data ? data as SourcePageCacheRow : await cached(prior.source_id);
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
    cursorKey() {
      const secret = cursorSecret();
      if (!secret) throw new Error("missing source cursor secret");
      return sourceCursorKey(secret);
    },
    viewer(req) {
      const auth = req.headers.get("authorization");
      const apikey = req.headers.get("apikey");
      return auth && auth !== `Bearer ${apikey}` ? callerUserId(req, db) : Promise.resolve(null);
    },
    inPool,
    async addToPool(row) {
      const inserted = await rpc<number>("upsert_pool_videos", { p_rows: [row] });
      if (Number(inserted) > 0) return true;
      // Not inserted: a rejected id (never re-admitted), or a concurrent first play that won the race.
      return await inPool(row.id);
    },
    async markPlayed(videoId) {
      const { error } = await db.from("videos").update({ first_played_at: new Date().toISOString() })
        .eq("id", videoId).is("first_played_at", null);
      if (error) console.error(`first_played_at ${videoId} failed: ${error.message}`);
    },
  };
}
