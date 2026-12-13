// search — a learner's video search: the pool first, then live YouTube
// (owner decision: per-user daily cap and a shared cache; results join the pool).
//
// POST /functions/v1/search  { "q": "recette crêpes" }      (GET ?q=… also works)
//      optional "language": a configured target-language code (default CONFIG.defaultLanguage);
//      an unconfigured one is refused with 400 (FE-21).
// Answer: { query, items: [FeedItem JSON, pool first then live], live: { status, … } }
//
// Order of work:
//   1. normalise the query (search_normalize.ts); refuse empty / too long;
//   2. pool full-text search (the language's stemming) — free;
//   3. shared cache by the folded query — free, counted as a hit;
//   4. only when the pool and cache are not enough: a SIGNED-IN learner's
//      per-user daily cap (consume_search_allowance), or — smart search, learners
//      start signed out — a signed-out install's per-install and per-IP daily caps
//      (anon_limits.ts; the install id in `x-okiri-install`, CONFIG.smartSearch.anonVideo*;
//      no install id, or the switch off, gets pool + cache only); then an atomic reservation
//      of 101 units from the day's user-search reserve (try_reserve_youtube_units),
//      then search.list (safeSearch strict, relevanceLanguage and regionCode from
//      the request language's CONFIG.languages entry, FE-21)
//      and videos.list for details;
//   5. the hits go through the pool's admission rules; admitted videos join the
//      pool as candidates (enrich will transcribe them) and are cached.
// Privacy: the normalised query is stored only in the shared cache, with no
// user id; `search_usage` counts searches per user without their text.
//
// Secrets: YOUTUBE_API_KEY; ANON_LIMIT_SALT (optional, salts the IP hash of signed-out limits).

import { normaliseQuery } from "../_shared/search_normalize.ts";
import { quotaDay, utcDay } from "../_shared/quota.ts";
import { toFeedItem } from "../_shared/feed_select.ts";
import type { CandidateRow } from "../_shared/feed_select.ts";
import { adminClient, callerUserId, config, json, preflight } from "../_shared/runtime.ts";
import type { Db } from "../_shared/runtime.ts";
import { admitAndStore, channelSetsFor } from "../_shared/pool_store.ts";
import { searchVideoIds, videosByIds } from "../_shared/youtube.ts";
import { resolveLanguage } from "../_shared/languages.ts";
import type { YouTubeClient } from "../_shared/youtube.ts";
import { clientIp, consumeWindows, installIdFrom, installSubject, ipSubject } from "../_shared/anon_limits.ts";
import { anonIpSalt, supabaseAnonLimiter } from "../_shared/anon_limits_runtime.ts";
import type { Config } from "../_shared/config.ts";

const CANDIDATE_COLUMNS =
  "id, kind, topic, title, channel_id, channel_title, duration_seconds, thumbnail_url, published_at, audio_match, " +
  "requires_target_transcript, clip_start, clip_end, clip_method, estimated_band, band_rank, difficulty_score, words_per_second";

type LiveStatus =
  | "cache" | "live" | "pool_sufficient" | "sign_in_required" | "daily_cap" | "quota" | "no_key" | "error";

Deno.serve(async (req) => {
  const pre = preflight(req);
  if (pre) return pre;
  if (req.method !== "GET" && req.method !== "POST") return json({ error: "method not allowed" }, 405);
  const cfg = config();

  let raw = "";
  let requestedLanguage: unknown = undefined;
  let bodyInstallId: unknown = undefined;
  if (req.method === "GET") {
    const params = new URL(req.url).searchParams;
    raw = params.get("q") ?? "";
    requestedLanguage = params.get("language") ?? undefined;
  } else {
    try {
      const body = await req.json();
      raw = typeof body?.q === "string" ? body.q : "";
      requestedLanguage = body?.language;
      bodyInstallId = body?.installId;
    } catch {
      return json({ error: "body must be JSON { q }" }, 400);
    }
  }
  // FE-21: the search's target language; a request naming none gets the default.
  const language = resolveLanguage(requestedLanguage, cfg);
  if (!language.ok) return json({ error: language.error }, 400);
  if (raw.length > 1_000) return json({ error: "query too long" }, 400);
  const normalised = normaliseQuery(raw, cfg.search.minQueryChars, cfg.search.maxQueryChars);
  if (!normalised.ok) return json({ error: `query ${normalised.reason}` }, 400);
  const { query, cacheKey } = normalised.value;
  const lang = language.value;
  const db = adminClient();

  // 2. Pool.
  const { data: poolRows, error: poolErr } = await db.rpc("search_pool", {
    p_language: lang.code, p_query: query, p_limit: cfg.search.poolLimit,
  });
  if (poolErr) console.error(`search_pool failed: ${poolErr.message}`);
  const pool = (poolRows ?? []) as CandidateRow[];
  const respond = (liveRows: CandidateRow[], live: Record<string, unknown> & { status: LiveStatus }) => {
    const poolIds = new Set(pool.map((r) => r.id));
    const items = [
      ...pool.map((r) => toFeedItem(r, "pool")),
      ...liveRows.filter((r) => !poolIds.has(r.id)).map((r) => toFeedItem(r, "live")),
    ];
    return json({ query, items, live });
  };

  // 3. Shared cache.
  const { data: cached } = await db.from("search_cache").select("video_ids")
    .eq("cache_key", cacheKey).eq("language", lang.code).gt("expires_at", new Date().toISOString())
    .maybeSingle();
  if (cached) {
    await db.rpc("touch_search_cache", { p_cache_key: cacheKey, p_language: lang.code });
    return respond(await rowsInOrder(db, cached.video_ids as string[], lang.code, cfg), { status: "cache" });
  }
  if (pool.length >= cfg.search.poolSufficientCount) return respond([], { status: "pool_sufficient" });

  // 4. Live: signed-in learners only, within their cap and the day's reserve.
  const key = Deno.env.get("YOUTUBE_API_KEY")?.trim();
  if (!key) return respond([], { status: "no_key" });
  const userId = await callerUserId(req, db);
  const now = new Date();
  if (!userId) {
    const anon = await anonAllowance(req, bodyInstallId, db, cfg, now);
    if (anon !== "ok") return respond([], anon === "daily_cap" ? { status: anon, cap: cfg.smartSearch.anonVideoInstallDailyCap } : { status: anon });
  } else {
    const { data: allowed, error: capErr } = await db.rpc("consume_search_allowance", {
      p_user_id: userId, p_day: utcDay(now), p_cap: cfg.search.perUserDailyCap,
    });
    if (capErr) {
      console.error(`consume_search_allowance failed: ${capErr.message}`);
      return respond([], { status: "error" });
    }
    if (!allowed) return respond([], { status: "daily_cap", cap: cfg.search.perUserDailyCap });
  }

  const units = cfg.quota.searchCost + cfg.quota.listCost;
  const { data: reserved, error: qErr } = await db.rpc("try_reserve_youtube_units", {
    p_day: quotaDay(now, cfg.quota.resetTimeZone),
    p_kind: "user_search",
    p_units: units,
    p_kind_cap: cfg.quota.userSearchReserveUnits,
    p_day_ceiling: cfg.quota.dailyUnits - cfg.quota.safetyMarginUnits,
  });
  if (qErr || !reserved) {
    if (qErr) console.error(`try_reserve_youtube_units failed: ${qErr.message}`);
    return respond([], { status: "quota" });
  }

  const yt: YouTubeClient = { key, timeoutMs: cfg.youtube.requestTimeoutMs };
  const hits = await searchVideoIds(yt, {
    q: query,
    regionCode: lang.regionCode,
    relevanceLanguage: lang.relevanceLanguage,
    safeSearch: cfg.ingest.safeSearch,
    maxResults: cfg.search.livePageSize,
  });
  if (!hits.ok) {
    console.error(`live search: ${hits.reason}`);
    return respond([], { status: "error" });
  }
  let liveIds: string[] = [];
  if (hits.value.length > 0) {
    const details = await videosByIds(yt, hits.value.slice(0, cfg.quota.listBatchSize));
    if (!details.ok) {
      console.error(`live details: ${details.reason}`);
      return respond([], { status: "error" });
    }
    const items = details.value.items ?? [];
    const channels = await channelSetsFor(db, items.map((i) => i.snippet?.channelId ?? "").filter(Boolean), lang.code);
    const nowIso = now.toISOString();
    // 5. Admission; admitted hits join the pool as candidates. No query text is stored with them.
    const stored = await admitAndStore(db, items.map((item) => ({
      item,
      ctx: {
        language: lang.code,
        source: "user_search" as const,
        sourceRef: null,
        fallbackTopic: null,
        approvedTargetChannels: channels.approvedTarget,
        rejectedChannels: channels.rejected,
        now: nowIso,
        admitUncertainAudioClips: cfg.ingest.admitUncertainAudioClips,
        durations: cfg.durations,
        descriptionMaxChars: cfg.ingest.descriptionMaxChars,
      },
    })));
    const admittedIds = new Set(stored.admitted.map((r) => r.id));
    liveIds = hits.value.filter((id) => admittedIds.has(id)); // YouTube's relevance order
  }
  await db.from("search_cache").upsert({
    cache_key: cacheKey,
    language: lang.code,
    query,
    video_ids: liveIds,
    created_at: now.toISOString(),
    expires_at: new Date(now.getTime() + cfg.search.cacheTtlHours * 3_600_000).toISOString(),
    hit_count: 0,
  }, { onConflict: "cache_key,language" });
  return respond(await rowsInOrder(db, liveIds, lang.code, cfg), { status: "live" });
});

/**
 * A signed-out install's live search allowance (smart search): the install's and the IP's
 * daily caps, each counted in `anon_usage` under the service `video_search`. No install id,
 * or CONFIG.smartSearch.anonVideoLive off, keeps the old answer: pool + cache only.
 */
async function anonAllowance(req: Request, bodyInstallId: unknown, db: Db, cfg: Config, now: Date): Promise<"ok" | LiveStatus> {
  const installId = installIdFrom(req, bodyInstallId);
  if (!installId || cfg.smartSearch.anonVideoLive <= 0) return "sign_in_required";
  const limiter = supabaseAnonLimiter(db);
  const day = [{ windowSeconds: 86_400, max: cfg.smartSearch.anonVideoInstallDailyCap }];
  const byInstall = await consumeWindows(limiter, installSubject(installId), "video_search", day, now);
  if (!byInstall.ok) return byInstall.reason === "limited" ? "daily_cap" : "error";
  const ip = clientIp(req);
  if (ip) {
    const ipDay = [{ windowSeconds: 86_400, max: cfg.smartSearch.anonVideoIpDailyCap }];
    const byIp = await consumeWindows(limiter, await ipSubject(ip, anonIpSalt()), "video_search", ipDay, now);
    if (!byIp.ok) return byIp.reason === "limited" ? "daily_cap" : "error";
  }
  return "ok";
}

/** A cache hit preserves relevance order only. Recheck the current row even for newly admitted ids. */
async function rowsInOrder(db: Db, ids: string[], language: string, cfg: Config): Promise<CandidateRow[]> {
  if (ids.length === 0) return [];
  const { data, error } = await db.from("videos").select(CANDIDATE_COLUMNS).in("id", ids.slice(0, 50))
    .in("pool_status", ["ready", "candidate"]).eq("pool_role", "target").eq("language", language)
    .eq("visibility", "all").eq("privacy_status", "public").not("made_for_kids", "is", true)
    .eq("is_embeddable", true).eq("is_age_restricted", false).or("region_allowed.is.null,region_allowed.neq.{}")
    .gt("metadata_refreshed_at", new Date(Date.now() - cfg.feedV2.metadataMaxAgeDays * 86_400_000).toISOString());
  if (error) {
    console.error(`videos read failed: ${error.message}`);
    return [];
  }
  const byId = new Map(((data ?? []) as unknown as CandidateRow[]).map((r) => [r.id, r]));
  return ids.map((id) => byId.get(id)).filter((r): r is CandidateRow => !!r);
}
