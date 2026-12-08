// source_page_handler.ts — the `source` function's request handling over injected ports (pure: no Deno or
// npm imports, so the unit tests run it over fakes). The ports' real implementations are in
// source_page_store.ts; the rules are in source_page.ts.
//
//   GET  /source?kind=video|news|story|official&id=&lang=&level=&native=&country=&more=1
//        → 200 SourcePageResponse · 400 bad request · 404 {status:"no_page"} (a rejected channel, or
//          nothing checked to show) · 429 {status:"rate_limited"} · 503 {status:"unavailable"}
//   POST /source {action:"play", videoId, channelId, language}   (the first play of a page video)
//        → 200 {status:"in_pool"|"added"} · 400 · 422 {status:"refused", reason} · 429 · 503
//
// Works signed out: the public project key is enough. Page opens are limited per IP (and per install
// when the app sends `x-okiri-install`); anything that spends — a YouTube fetch (the day's
// `source_page` reserve, ledger kind `source_page`) or adding a video to the shared pool on its first
// play — needs a well-formed install id and its own per-install, per-IP and global caps, and fails
// closed. A refused fetch never blocks the page: it is served from the cache or the pool alone.

import { CONFIG, OFFICIAL_CONFIG, SOURCE_PAGE_CONFIG } from "./config.ts";
import type { CefrBand, Config } from "./config.ts";
import type { FeedV2Item } from "./feed_v2_contract.ts";
import { newsItemV2, toFeedItemV2 } from "./feed_v2_select.ts";
import type { NewsCandidateRow, PoolCandidateRow } from "./feed_v2_select.ts";
import { discoverItemV2 } from "./first_open.ts";
import type { DiscoverCandidateRow } from "./first_open.ts";
import { officialItemV2 } from "./official_accounts.ts";
import type { OfficialCandidateRow } from "./official_accounts.ts";
import { consumeWindows, installIdFrom, installSubject, ipSubject, windows } from "./anon_limits.ts";
import type { AnonLimiter, Window } from "./anon_limits.ts";
import { clientIp } from "./anon_limits.ts";
import {
  buildPage, fetchPlan, judgeUpload, mergeEpisodes, mergeUploads, pageItem, parsePlayRequest, parseSourcePageRequest,
  playDecision, poolEpisode, profileFrom, uploadContext, uploadEpisode,
} from "./source_page.ts";
import type {
  CachedProfile, SourceEpisode, SourcePageCacheRow, SourcePageConfig, SourcePageRequest, SourcePageResponse, SourceVideoRow,
} from "./source_page.ts";
import type { TopicTree } from "./topics.ts";
import type { VideoRow, YTVideoItem } from "./types.ts";

/** A channel's curation row (`channels`), or null when the channel was never seen by ingest. */
export interface ChannelInfo {
  status: "approved" | "pending" | "rejected";
  language: string;
  title: string | null;
  subscriber_count: number | null;
  description: string | null;
}

/** A YouTube call's outcome as the ports report it. */
export type YTOutcome<T> = { ok: true; value: T } | { ok: false; quotaExceeded: boolean; reason: string };

export interface SourcePageDeps {
  cfg: Config;
  page: SourcePageConfig;
  tree: TopicTree;
  now(): Date;
  // Reads (each throws when the read fails).
  channel(id: string): Promise<ChannelInfo | null>;
  /** The channel's pool videos in the language (and reverse videos with ready subtitles in it), `source_videos`. */
  poolVideos(p: Record<string, unknown>): Promise<SourceVideoRow[]>;
  /** Of `ids`, those rejected by the pool or reported unplayable (`source_upload_exclusions`). */
  exclusions(ids: string[], country: string | null): Promise<Set<string>>;
  /** An outlet's stories with their level version (`source_news_items`). */
  newsItems(p: Record<string, unknown>): Promise<NewsCandidateRow[]>;
  /** The official accounts' items (`official_candidates`, migration 0023). */
  officialItems(p: Record<string, unknown>): Promise<OfficialCandidateRow[]>;
  /** Okiri's discover pieces or stories (`discover_candidates_v2`, migration 0029). */
  discoverItems(p: Record<string, unknown>): Promise<DiscoverCandidateRow[]>;
  /** Stories or pieces whose level version is missing: queued once (never throws). */
  queueVersions(language: string, level: CefrBand, originalIds: string[]): Promise<void>;
  // The on-demand cache (`source_pages`).
  cached(channelId: string): Promise<SourcePageCacheRow | null>;
  /** Upserts the row and counts the open; never throws (a failed write costs only the cache). */
  store(row: SourcePageCacheRow): Promise<void>;
  // YouTube (null when no key is configured: pages are served from the pool and the cache).
  youtube: {
    channel(id: string): Promise<YTOutcome<unknown | null>>;
    uploads(playlistId: string, pageToken: string | null, max: number): Promise<YTOutcome<{ ids: string[]; next: string | null }>>;
    videos(ids: string[]): Promise<YTOutcome<YTVideoItem[]>>;
  } | null;
  /** Reserves `units` of the day's source-page YouTube reserve (`try_reserve_youtube_units`); false when it is spent. Throws on failure. */
  reserveUnits(units: number): Promise<boolean>;
  /** One unit of a global daily counter (`consume_daily_counter`); throws when the counter fails. */
  consumeDaily(kind: string, cap: number): Promise<boolean>;
  limiter: AnonLimiter;
  ipSalt: string;
  // First play.
  /** Whether the video is in the pool (any state). Throws when the read fails. */
  inPool(videoId: string): Promise<boolean>;
  /** Adds the row to the pool (`upsert_pool_videos`); false when the pool refused it (a rejected id). Throws on failure. */
  addToPool(row: VideoRow & { requires_target_transcript: boolean }): Promise<boolean>;
  /** Marks the video played (`videos.first_played_at`, enrich's priority); never throws. */
  markPlayed(videoId: string): Promise<void>;
}

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info, x-okiri-install",
  "access-control-allow-methods": "GET, POST, OPTIONS",
};

function reply(body: unknown, status = 200, extra: Record<string, string> = {}): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS, ...extra },
  });
}

const SERVICE_OPEN = "source_open";
const SERVICE_FETCH = "source_fetch";
const SERVICE_PLAY = "source_play";
/** The global daily counter of first plays that add a video to the pool. */
export const PLAY_COUNTER = "source_page_plays";

/** The reserved follow refs of the official accounts (okiri.app, news.okiri.app …). */
export function officialRefs(cfg: { accounts: Record<string, { followRef: string }> } = OFFICIAL_CONFIG): Set<string> {
  return new Set(Object.values(cfg.accounts).map((a) => a.followRef));
}

/** The account key of an official follow ref, or null. */
export function accountOf(ref: string, cfg: { accounts: Record<string, { followRef: string }> } = OFFICIAL_CONFIG): string | null {
  return Object.entries(cfg.accounts).find(([, a]) => a.followRef === ref)?.[0] ?? null;
}

async function subjects(req: Request, salt: string): Promise<{ install: string | null; ip: string | null }> {
  const id = installIdFrom(req);
  const ip = clientIp(req);
  return { install: id ? installSubject(id) : null, ip: ip ? await ipSubject(ip, salt) : null };
}

/** Every window of every subject must have room; the first refusal wins. */
async function allowed(
  deps: SourcePageDeps, service: string, list: { subject: string | null; windows: Window[] }[], now: Date,
): Promise<{ ok: true } | { ok: false; status: number; retryAfter: number }> {
  for (const s of list) {
    if (s.subject === null) continue;
    const r = await consumeWindows(deps.limiter, s.subject, service, s.windows, now);
    if (!r.ok) return { ok: false, status: r.reason === "limited" ? 429 : 503, retryAfter: r.retryAfterSeconds };
  }
  return { ok: true };
}

/** The `source` function: GET a page, POST a first play. */
export async function handleSourcePage(req: Request, deps: SourcePageDeps): Promise<Response> {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });
  if (req.method === "GET") return await getPage(req, deps);
  if (req.method === "POST") return await postPlay(req, deps);
  return reply({ error: "method not allowed" }, 405);
}

// MARK: - GET

async function getPage(req: Request, deps: SourcePageDeps): Promise<Response> {
  const parsed = parseSourcePageRequest(new URL(req.url).searchParams, deps.cfg, officialRefs());
  if (!parsed.ok) return reply({ error: parsed.error }, 400);
  const request = parsed.value;
  const now = deps.now();
  const p = deps.page;
  const who = await subjects(req, deps.ipSalt);
  // Opening a page is cheap but not free (database reads): limited per IP, and per install when sent.
  const open = await allowed(deps, SERVICE_OPEN, [
    { subject: who.install, windows: windows(p.opensPerMinute, p.opensPerDay) },
    { subject: who.ip, windows: windows(p.ipOpensPerMinute, p.ipOpensPerDay) },
  ], now);
  if (!open.ok) return reply({ status: open.status === 429 ? "rate_limited" : "unavailable" }, open.status, { "retry-after": String(open.retryAfter) });

  try {
    let page: SourcePageResponse | null;
    switch (request.kind) {
      case "video":
        page = await channelPage(req, request, deps, who, now);
        break;
      case "news":
        page = await outletPage(request, deps);
        break;
      case "story":
      case "official":
        page = await officialPage(request, deps);
        break;
    }
    if (!page) return reply({ status: "no_page" }, 404);
    return reply(page, 200, { "cache-control": "private, max-age=60" });
  } catch (e) {
    console.error(`source: page failed: ${e instanceof Error ? e.message : String(e)}`);
    return reply({ status: "unavailable" }, 503);
  }
}

/** The pool row as `toFeedItemV2` reads it (no lex or engagement on a page: they are the feed's). */
function asCandidate(row: SourceVideoRow): PoolCandidateRow {
  return {
    ...row, source: "explore", source_score: 0, item_counts: null, channel_counts: null,
  } as unknown as PoolCandidateRow;
}

function poolEpisodes(rows: readonly SourceVideoRow[], request: SourcePageRequest, deps: SourcePageDeps): SourceEpisode[] {
  return rows.map((row) => {
    let item = pageItem(toFeedItemV2(deps.tree, asCandidate(row), "explore", 1, request.language, deps.cfg.stats));
    if (item && row.pool_role === "reverse" && item.video) {
      // A reverse video's audio is the native language: it plays only with its target subtitles.
      item = { ...item, level: null, levelIsEstimate: false, video: { ...item.video, isTargetLanguageAudio: false, requiresTargetTranscript: true } };
    }
    return poolEpisode(row, item);
  });
}

async function channelPage(
  req: Request, request: SourcePageRequest, deps: SourcePageDeps, who: { install: string | null; ip: string | null }, now: Date,
): Promise<SourcePageResponse | null> {
  const p = deps.page;
  const channel = await deps.channel(request.id);
  // "Rejected" means blocked by the owner: no page.
  if (channel?.status === "rejected") return null;
  const poolRows = await deps.poolVideos({
    channelId: request.id, language: request.language, native: request.native, country: request.country,
    limit: p.maxPoolVideos, unplayableMinInstalls: deps.cfg.availability.reportMinInstalls,
    unplayableDays: deps.cfg.availability.reportWindowDays, unplayableGlobalCodes: [...deps.cfg.availability.globalCodes],
    unplayableCountryCodes: [...deps.cfg.availability.countryCodes], metadataDays: deps.cfg.feedV2.metadataMaxAgeDays,
    variants: request.level === "A1" || request.level === "A2" ? ["simple", "natural"] : ["natural", "simple"],
  });
  const pool = poolEpisodes(poolRows, request, deps);

  // On demand: the uploads list (cached 24 h, refreshed on open when stale, more on scroll).
  let cache = await deps.cached(request.id);
  let uploadsState: SourcePageResponse["uploads"] = cache ? "stale" : "unavailable";
  const plan = fetchPlan(cache, request.more, now, p);
  if (plan.kind === "none") {
    uploadsState = "fresh";
  } else if (deps.youtube && who.install !== null) {
    const fetched = await fetchUploads(request.id, cache, plan, deps, who, now);
    if (fetched) {
      cache = fetched;
      uploadsState = "fresh";
    }
  }

  let uploads: SourceEpisode[] = [];
  if (cache && cache.uploads.length > 0) {
    const poolIds = new Set(pool.map((e) => e.videoId));
    const candidates = cache.uploads.filter((u) => typeof u.id === "string" && !poolIds.has(u.id));
    const excluded = candidates.length > 0 ? await deps.exclusions(candidates.map((u) => u.id!), request.country) : new Set<string>();
    const ctx = uploadContext(request.language, request.id, channel?.status ?? null, channel?.language ?? null, deps.cfg, now);
    for (const item of candidates) {
      const outcome = judgeUpload(item, ctx, request.country, excluded);
      if (outcome.ok) uploads.push(uploadEpisode(outcome.row));
    }
  }
  const episodes = mergeEpisodes(pool, uploads);
  uploads = [];
  // Every source gets a page, but only checked content shows: nothing checked → no page.
  if (episodes.length === 0 && !channel) return null;

  const profile: CachedProfile = cache?.profile ?? { title: null, pictureUrl: null, subscriberCount: null, description: null };
  const name = profile.title ?? channel?.title ?? poolRows.find((r) => r.channel_title)?.channel_title ?? "";
  const more = !!cache?.next_page_token && (cache?.uploads.length ?? 0) < p.maxCachedUploads;
  return buildPage(request, {
    name, pictureUrl: profile.pictureUrl, platform: "youtube",
    followerCount: profile.subscriberCount ?? channel?.subscriber_count ?? null,
    description: profile.description ?? channel?.description?.slice(0, 300) ?? null,
  }, episodes, [], uploadsState, more, p);
}

/** Fetches the uploads (refresh or next page) inside the caps and the reserve; null when it could not. */
async function fetchUploads(
  channelId: string, cache: SourcePageCacheRow | null, plan: Exclude<ReturnType<typeof fetchPlan>, { kind: "none" }>,
  deps: SourcePageDeps, who: { install: string | null; ip: string | null }, now: Date,
): Promise<SourcePageCacheRow | null> {
  const p = deps.page;
  const yt = deps.youtube!;
  const fetchOk = await allowed(deps, SERVICE_FETCH, [
    { subject: who.install, windows: windows(0, p.fetchesPerDay) },
    { subject: who.ip, windows: windows(0, p.ipFetchesPerDay) },
  ], now);
  if (!fetchOk.ok) return null;
  try {
    if (!(await deps.reserveUnits(plan.units))) return null;
  } catch (e) {
    console.error(`source: quota reservation failed: ${e instanceof Error ? e.message : String(e)}`);
    return null;
  }
  let profile = cache?.profile ?? null;
  if (plan.kind === "refresh") {
    const ch = await yt.channel(channelId);
    if (ch.ok && ch.value) profile = profileFrom(ch.value);
  }
  const playlist = "UU" + channelId.slice(2);
  const list = await yt.uploads(playlist, plan.kind === "more" ? plan.pageToken : null, p.uploadsPageSize);
  if (!list.ok) {
    console.error(`source: uploads of ${channelId} failed: ${list.reason}`);
    return null;
  }
  let items: YTVideoItem[] = [];
  if (list.value.ids.length > 0) {
    const details = await yt.videos(list.value.ids.slice(0, 50));
    if (!details.ok) {
      console.error(`source: video details for ${channelId} failed: ${details.reason}`);
      return null;
    }
    // Keep the playlist's order (newest first).
    const byId = new Map(details.value.filter((v) => typeof v.id === "string").map((v) => [v.id!, v]));
    items = list.value.ids.map((id) => byId.get(id)).filter((v): v is YTVideoItem => !!v);
  }
  const row: SourcePageCacheRow = {
    kind: "video",
    source_id: channelId,
    profile: profile ?? { title: null, pictureUrl: null, subscriberCount: null, description: null },
    uploads: mergeUploads(items, cache?.uploads ?? [], plan.kind === "more", p.maxCachedUploads),
    next_page_token: list.value.next,
    fetched_at: plan.kind === "more" && cache?.fetched_at ? cache.fetched_at : now.toISOString(),
  };
  await deps.store(row);
  return row;
}

async function outletPage(request: SourcePageRequest, deps: SourcePageDeps): Promise<SourcePageResponse | null> {
  const rows = await deps.newsItems({ outletId: request.id, language: request.language, level: request.level, limit: deps.page.maxArticles });
  const articles = rows
    .map((r) => pageItem(newsItemV2(deps.tree, r, 1, request.language, request.level, deps.cfg.stats, deps.cfg.feedV2), r.source_score))
    .filter((i): i is FeedV2Item => i !== null);
  const missing = rows.filter((r) => !r.version_headline).map((r) => r.original_id).slice(0, deps.cfg.levelVersions.maxQueuePerRequest);
  if (missing.length > 0) await deps.queueVersions(request.language, request.level, missing);
  const name = rows.find((r) => r.outlet_name)?.outlet_name?.trim() ?? "";
  if (rows.length === 0 || name === "") return null;
  return buildPage(request, { name, pictureUrl: null, platform: "news", followerCount: null, description: null },
    [], articles, "none", false, deps.page);
}

async function officialPage(request: SourcePageRequest, deps: SourcePageDeps): Promise<SourcePageResponse | null> {
  const account = accountOf(request.id);
  if (!account) return null;
  const officialRows = await deps.officialItems({
    language: request.language, levels: ["A1", "A2", "B1", "B2", "C1", "C2"], kinds: ["short", "clip"], accounts: [account],
    followed: [], rights: [...OFFICIAL_CONFIG.inAppRightsTiers], exclude: [], userId: null, seenDays: 0, limit: deps.page.maxOfficialItems,
  });
  const episodes: SourceEpisode[] = officialRows.flatMap((r) => {
    const item = pageItem(officialItemV2(deps.tree, r, 1, request.language));
    if (!item || !item.video) return [];
    const level = (r.level as CefrBand | null) ?? null;
    return [{
      videoId: r.video_id, title: item.title, thumbnailUrl: item.video.thumbnailUrl, durationSeconds: r.duration_seconds,
      isShort: r.is_short, publishedAt: r.published_at, viewCount: null, level, levelIsEstimate: false, levelPending: false,
      inPool: true, reverse: false, topic: item.topic, moments: [], item,
    }];
  });
  // Okiri's own pieces: discover (okiri.app) or stories (stories.okiri.app) at the learner's level.
  const pieceKind = account === "okiri" ? "discover" : account === "stories" ? "story" : null;
  let articles: FeedV2Item[] = [];
  if (pieceKind) {
    const rows = await deps.discoverItems({
      language: request.language, level: request.level, kinds: [pieceKind], userId: null, exclude: [], interestTopics: [],
      blockedTopics: [], seenDays: 0, seed: 0, limit: deps.page.maxArticles,
    });
    articles = rows.map((r) => pageItem(discoverItemV2(deps.tree, r, 1, request.language, request.level, deps.cfg.stats), r.source_score))
      .filter((i): i is FeedV2Item => i !== null);
    const missing = rows.filter((r) => !r.version_headline).map((r) => r.original_id).slice(0, deps.cfg.levelVersions.maxQueuePerRequest);
    if (missing.length > 0) await deps.queueVersions(request.language, request.level, missing);
  }
  const name = OFFICIAL_CONFIG.accounts[account]?.name ?? "Okiri";
  return buildPage(request, { name, pictureUrl: null, platform: "okiri", followerCount: null, description: null },
    mergeEpisodes(episodes, []), articles, "none", false, deps.page);
}

// MARK: - POST (first play)

async function postPlay(req: Request, deps: SourcePageDeps): Promise<Response> {
  const length = Number(req.headers.get("content-length") ?? 0);
  if (length > 4_096) return reply({ error: "body too large" }, 413);
  let body: unknown;
  try {
    body = await req.json();
  } catch {
    return reply({ error: "body must be JSON" }, 400);
  }
  const parsed = parsePlayRequest(body, deps.cfg);
  if (!parsed.ok) return reply({ error: parsed.error }, 400);
  const { videoId, channelId, language } = parsed.value;
  const now = deps.now();
  const who = await subjects(req, deps.ipSalt);
  try {
    // Already shared: nothing is spent; enrich is only told it was played.
    if (await deps.inPool(videoId)) {
      await deps.markPlayed(videoId);
      return reply({ status: "in_pool" });
    }
    // Adding to the pool is the start of paid work (captions, level, moments): an install id and caps.
    if (who.install === null) return reply({ status: "refused", reason: "install_required" }, 422);
    const channel = await deps.channel(channelId);
    const cached = await deps.cached(channelId);
    const ctx = uploadContext(language, channelId, channel?.status ?? null, channel?.language ?? null, deps.cfg, now);
    const excluded = await deps.exclusions([videoId], null);
    const decision = playDecision(videoId, false, cached, ctx, excluded);
    if (decision.kind === "refused") return reply({ status: "refused", reason: decision.reason }, 422);
    if (decision.kind === "in_pool") return reply({ status: "in_pool" });
    const p = deps.page;
    const ok = await allowed(deps, SERVICE_PLAY, [
      { subject: who.install, windows: windows(0, p.playsPerDay) },
      { subject: who.ip, windows: windows(0, p.ipPlaysPerDay) },
    ], now);
    if (!ok.ok) return reply({ status: ok.status === 429 ? "rate_limited" : "unavailable" }, ok.status, { "retry-after": String(ok.retryAfter) });
    if (!(await deps.consumeDaily(PLAY_COUNTER, p.globalPlaysPerDay))) return reply({ status: "cap_reached" }, 503);
    if (!(await deps.addToPool(decision.row))) return reply({ status: "refused", reason: "rejected" }, 422);
    await deps.markPlayed(videoId);
    return reply({ status: "added" });
  } catch (e) {
    console.error(`source: play failed: ${e instanceof Error ? e.message : String(e)}`);
    return reply({ status: "unavailable" }, 503);
  }
}

/** The configuration the handler reads by default (tests pass variants). */
export const SOURCE_PAGE_DEFAULTS = { cfg: CONFIG, page: SOURCE_PAGE_CONFIG };
