// source_page_handler.ts — the `source` function's request handling over injected ports (pure: no Deno or
// npm imports, so the unit tests run it over fakes). The ports' real implementations are in
// source_page_store.ts; the rules are in source_page.ts.
//
//   GET  /source?kind=video|news|story|official&id=&lang=&level=&native=&country=&more=1
//        Add pageVersion=2 and use cursor instead of more for a scoped continuation.
//        → 200 SourcePageResponse · 400 bad request · 404 {status:"no_page"} (a rejected channel, or
//          nothing checked to show) · 429 {status:"rate_limited"} · 503 {status:"unavailable"}
//   GET  /source?...&pageVersion=2&entryId=episode:<id>|article:<id>[&start=&end=]
//        → 200 {status:"available"} · 404 {status:"unavailable"}; no provider fetch or catalogue writes.
//   POST /source {action:"play", videoId, channelId, language}   (the first play of a page video)
//        → 200 {status:"in_pool"|"added"} · 400 · 422 {status:"refused", reason} · 429 · 503
//
// Works signed out: the public project key is enough. Page opens are limited per IP (and per install
// when the app sends `x-okiri-install`); anything that spends — a YouTube fetch (the day's
// `source_page` reserve, ledger kind `source_page`) or adding a video to the shared pool on its first
// play — needs a well-formed install id and its own per-install, per-IP and global caps, and fails
// closed. A refused fetch never blocks the page: it is served from the cache or the pool alone.

import { CONFIG, NEWS_QUALITY_CONFIG, OFFICIAL_CONFIG, SOURCE_PAGE_CONFIG } from "./config.ts";
import type { CefrBand, Config } from "./config.ts";
import type { FeedV2Item } from "./feed_v2_contract.ts";
import { newsItemV2, toFeedItemV2 } from "./feed_v2_select.ts";
import type { NewsCandidateRow, PoolCandidateRow } from "./feed_v2_select.ts";
import { discoverItemV2 } from "./first_open.ts";
import type { DiscoverCandidateRow } from "./first_open.ts";
import { refProblem } from "./follows.ts";
import { officialItemV2 } from "./official_accounts.ts";
import type { OfficialCandidateRow } from "./official_accounts.ts";
import { consumeWindows, installIdFrom, installSubject, ipSubject, windows } from "./anon_limits.ts";
import type { AnonLimiter, Window } from "./anon_limits.ts";
import { clientIp } from "./anon_limits.ts";
import {
  buildPage, fetchPlan, isFresh, judgeUpload, mergeEpisodes, mergeUploads, pageItem, parsePlayRequest, parseSourcePageRequest,
  playDecision, poolEpisode, profileFrom, uploadContext, uploadEpisode,
} from "./source_page.ts";
import type {
  SourceEpisode, SourcePageCacheRow, SourcePageConfig, SourcePageRequest, SourcePageResponse, SourcePagination, SourceProfile, SourceVideoRow,
} from "./source_page.ts";
import { readSourceCursor, sourceCursorContext, writeSourceCursor } from "./source_page_cursor.ts";
import type { SourcePagePosition } from "./source_page_cursor.ts";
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
  /** Compare and replace the provider frontier without overwriting a concurrent append. */
  advanceCache?(prior: SourcePageCacheRow, row: SourcePageCacheRow): Promise<SourcePageCacheRow | null>;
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
  cursorKey?(): Promise<CryptoKey>;
  viewer?(req: Request): Promise<string | null>;
  // First play.
  /** Whether the video is currently public and playable in the pool. Throws when the read fails. */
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
  const params = new URL(req.url).searchParams;
  if (classScopeRequested(req, params)) return reply({ status: "unavailable" }, 403);
  if (req.method === "GET") return await getPage(req, deps);
  if (req.method === "POST") return await postPlay(req, deps);
  return reply({ error: "method not allowed" }, 405);
}

function classScopeRequested(req: Request, params: URLSearchParams): boolean {
  return params.getAll("scope").some((scope) => scope !== "public" && scope !== "personal") ||
    params.getAll("workspaceId").some((workspace) => workspace !== "personal") ||
    ["classId", "class_id", "class"].some((key) => params.has(key)) || req.headers.has("x-okiri-class-id");
}

interface PagingContext {
  position: SourcePagePosition | null;
  next(position: SourcePagePosition): Promise<SourcePagination>;
  unavailable: SourcePagination;
}

// MARK: - GET

interface EntryRequest {
  kind: "episode" | "article";
  id: string;
  moment?: { start: number; end: number };
}

function parseEntryRequest(params: URLSearchParams, request: SourcePageRequest): EntryRequest | null {
  const entry = /^(episode|article):([A-Za-z0-9._:-]{1,180})$/.exec(params.get("entryId") ?? "");
  if (!request.paging || request.paging.cursor !== null || !entry) return null;
  const [, rawKind, id] = entry;
  const kind = rawKind === "episode" ? "episode" : "article";
  const start = params.get("start");
  const end = params.get("end");
  if (start === null && end === null) return { kind, id };
  if (kind !== "episode" || start === null || end === null || start.trim() === "" || end.trim() === "") return null;
  const bounds = { start: Number(start), end: Number(end) };
  if (!Number.isFinite(bounds.start) || !Number.isFinite(bounds.end) || bounds.start < 0 || bounds.end <= bounds.start) return null;
  return { kind, id, moment: bounds };
}

async function getPage(req: Request, deps: SourcePageDeps): Promise<Response> {
  const params = new URL(req.url).searchParams;
  const parsed = parseSourcePageRequest(params, deps.cfg, officialRefs());
  if (!parsed.ok) return reply({ error: parsed.error }, 400);
  const request = parsed.value;
  const entry = params.has("entryId") ? parseEntryRequest(params, request) : undefined;
  if (entry === null) return reply({ error: "invalid entryId or moment bounds" }, 400);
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
    let paging: PagingContext | undefined;
    if (request.paging) {
      const key = await deps.cursorKey?.();
      if (!key) return reply({ status: "unavailable" }, 503);
      const actor = await deps.viewer?.(req);
      const viewer = actor ? `user:${actor}` : who.install ?? "public";
      const context = sourceCursorContext(request, request.paging.scope, viewer);
      const token = request.paging.cursor;
      const position = token === null ? null : await readSourceCursor(key, context, now, token);
      if (token !== null && !position) return reply({ status: "invalid_cursor" }, 400);
      paging = {
        position,
        next: async (next) => ({ state: "more", cursor: await writeSourceCursor(key, context, now, next) }),
        unavailable: token === null ? { state: "unavailable" } : { state: "unavailable", cursor: token },
      };
    }
    let page: SourcePageResponse | null;
    switch (request.kind) {
      case "video":
        page = await channelPage(request, deps, who, now, paging, entry);
        break;
      case "news":
        page = await outletPage(request, deps, paging, entry);
        break;
      case "story":
      case "official":
        page = await officialPage(request, deps, paging, entry);
        break;
    }
    if (entry) {
      const bounds = entry.moment;
      const episode = entry.kind === "episode" ? page?.episodes.find((item) => item.videoId === entry.id) : undefined;
      const available = entry.kind === "article" ? page?.articles.some((item) => item.id === entry.id) :
        episode && (!bounds || episode.moments.some((moment) => moment.start === bounds.start && moment.end === bounds.end));
      return available ? reply({ status: "available" }) : reply({ status: "unavailable" }, 404);
    }
    if (!page) return reply({ status: "no_page" }, 404);
    if (paging) {
      const followKind = request.kind === "video" ? "channel" : "outlet";
      if (!refProblem(followKind, request.id, deps.tree)) page.followHandle = { kind: followKind, ref: request.id };
      return reply(page);
    }
    return reply(page, 200, { "cache-control": "private, max-age=60" });
  } catch (e) {
    console.error(`source: page failed: ${e instanceof Error ? e.message : String(e)}`);
    return reply({ status: "unavailable" }, 503);
  }
}

type PageProfile = Omit<SourceProfile, "covers" | "levelRange">;

interface CatalogueEntry {
  id: string;
  publishedAt: string | null;
}

interface CatalogueItem extends CatalogueEntry {
  episode?: SourceEpisode;
  article?: FeedV2Item;
}

function catalogueOrder(a: CatalogueEntry, b: CatalogueEntry): number {
  // Date.parse truncates to milliseconds. PostgreSQL can distinguish rows below that precision.
  const date = (entry: CatalogueEntry) => entry.publishedAt === null ? -Infinity : Date.parse(entry.publishedAt) * 1000 +
    Number((/\.(\d+)/.exec(entry.publishedAt)?.[1] ?? "").padEnd(6, "0").slice(3, 6));
  const left = date(a);
  const right = date(b);
  return (left === right ? 0 : right - left) || (a.id < b.id ? -1 : a.id > b.id ? 1 : 0);
}

function catalogueAfter(paging: PagingContext): CatalogueEntry | undefined {
  const position = paging.position;
  return position?.kind === "catalogue" ? { id: position.id, publishedAt: position.publishedAt } : undefined;
}

async function readCatalogueWindow<T>(
  read: (params: Record<string, unknown>) => Promise<T[]>, params: Record<string, unknown>,
  size: number, cap: number, key: (row: T) => CatalogueEntry,
): Promise<T[]> {
  if (size < 1) return [];
  const limit = Math.min(size + 1, cap);
  const rows = await read({ ...params, limit });
  if (limit !== size || rows.length !== limit) return rows;
  // At a cap equal to the requested page size, probe beyond the last row for lookahead.
  return [...rows, ...await read({ ...params, limit: 1, after: key(rows[limit - 1]) })];
}

async function pageCatalogue(
  request: SourcePageRequest, profile: PageProfile, items: CatalogueItem[], paging: PagingContext,
  cfg: SourcePageConfig, size: number, complete: boolean,
): Promise<SourcePageResponse> {
  items.sort(catalogueOrder);
  const last = items[size - 1];
  const pagination = items.length > size
    ? await paging.next({ kind: "catalogue", id: last.id, publishedAt: last.publishedAt })
    : complete ? { state: "end" } as const : paging.unavailable;
  const shown = items.slice(0, size);
  return { ...buildPage(request, profile, shown.flatMap((i) => i.episode ? [i.episode] : []),
    shown.flatMap((i) => i.article ? [i.article] : []), "none", pagination.state === "more", cfg), pagination };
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
  request: SourcePageRequest, deps: SourcePageDeps, who: { install: string | null; ip: string | null }, now: Date, paging?: PagingContext,
  entry?: EntryRequest,
): Promise<SourcePageResponse | null> {
  const p = deps.page;
  if (entry?.kind === "article") return null;
  const channel = await deps.channel(request.id);
  // "Rejected" means blocked by the owner: no page.
  if (channel?.status === "rejected") return null;
  const poolParams = {
    channelId: request.id, language: request.language, native: request.native, country: request.country,
    unplayableMinInstalls: deps.cfg.availability.reportMinInstalls,
    unplayableDays: deps.cfg.availability.reportWindowDays, unplayableGlobalCodes: [...deps.cfg.availability.globalCodes],
    unplayableCountryCodes: [...deps.cfg.availability.countryCodes], metadataDays: deps.cfg.feedV2.metadataMaxAgeDays,
    variants: request.level === "A1" || request.level === "A2" ? ["simple", "natural"] : ["natural", "simple"],
  };
  const cap = Math.min(p.maxPoolVideos, 400);
  const size = Math.min(p.latestCount, cap);
  let poolRows: SourceVideoRow[] = [];
  if (entry) {
    poolRows = await deps.poolVideos({ ...poolParams, catalogue: true, entryId: entry.id, limit: cap });
  } else if (!paging) {
    poolRows = await deps.poolVideos({ ...poolParams, limit: p.maxPoolVideos });
  } else if (paging.position?.kind !== "uploads") {
    poolRows = await readCatalogueWindow(deps.poolVideos, { ...poolParams, catalogue: true, after: catalogueAfter(paging) },
      size, cap, (row) => ({ id: row.id, publishedAt: row.published_at }));
  }
  const pool = poolEpisodes(poolRows, request, deps);

  if (entry) {
    const poolMatch = mergeEpisodes(pool, []).find((episode) => episode.videoId === entry.id);
    if (poolMatch) return buildPage(request, channelProfile(null, channel, poolRows), [poolMatch], [], "none", false, p);
    if (entry.moment) return null;
    const cache = await deps.cached(request.id);
    if (!cache || !isFresh(cache, now, p.cacheHours) || cache.profile.staleUploadIds?.includes(entry.id)) return null;
    const upload = cache.uploads.find((item) => item.id === entry.id);
    if (!upload) return null;
    const ctx = uploadContext(request.language, request.id, channel?.status ?? null, channel?.language ?? null, deps.cfg, now);
    const result = judgeUpload(upload, ctx, request.country, await deps.exclusions([entry.id], request.country));
    return result.ok && catalogueUploadAllows(request, result.row)
      ? buildPage(request, channelProfile(cache, channel, poolRows), [uploadEpisode(result.row)], [], "none", false, p)
      : null;
  }
  // On demand: the uploads list (cached 24 h, refreshed on open when stale, more on scroll).
  let cache = await deps.cached(request.id);
  if (paging) return await pagedChannel(request, deps, who, now, paging, channel, poolRows, pool, size, cache);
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

  const uploads: SourceEpisode[] = [];
  if (cache && cache.uploads.length > 0 && isFresh(cache, now, deps.cfg.feedV2.metadataMaxAgeDays * 24)) {
    const poolIds = new Set(pool.map((e) => e.videoId));
    const stale = new Set(cache.profile.staleUploadIds);
    const candidates = cache.uploads.filter((u) => typeof u.id === "string" && !poolIds.has(u.id) && !stale.has(u.id));
    const excluded = candidates.length > 0 ? await deps.exclusions(candidates.map((u) => u.id!), request.country) : new Set<string>();
    const ctx = uploadContext(request.language, request.id, channel?.status ?? null, channel?.language ?? null, deps.cfg, now);
    for (const item of candidates) {
      const outcome = judgeUpload(item, ctx, request.country, excluded);
      if (outcome.ok) uploads.push(uploadEpisode(outcome.row));
    }
  }
  const episodes = mergeEpisodes(pool, uploads);
  // Every source gets a page, but only checked content shows: nothing checked → no page.
  if (episodes.length === 0 && !channel) return null;

  const more = !!cache?.next_page_token && (cache?.uploads.length ?? 0) < p.maxCachedUploads;
  return buildPage(request, channelProfile(cache, channel, poolRows), episodes, [], uploadsState, more, p);
}

function catalogueUploadAllows(request: SourcePageRequest, row: VideoRow): boolean {
  return row.channel_id === request.id &&
    (request.country !== null || (row.region_allowed === null && !row.region_blocked?.length));
}

function channelProfile(cache: SourcePageCacheRow | null, channel: ChannelInfo | null, poolRows: SourceVideoRow[]): PageProfile {
  const profile = cache?.profile;
  return {
    name: profile?.title ?? channel?.title ?? poolRows.find((r) => r.channel_title)?.channel_title ?? "",
    pictureUrl: profile?.pictureUrl ?? null, platform: "youtube",
    followerCount: profile?.subscriberCount ?? channel?.subscriber_count ?? null,
    description: profile?.description ?? channel?.description?.slice(0, 300) ?? null,
  };
}

async function pagedChannel(
  request: SourcePageRequest, deps: SourcePageDeps, who: { install: string | null; ip: string | null }, now: Date,
  paging: PagingContext, channel: ChannelInfo | null, poolRows: SourceVideoRow[], pool: SourceEpisode[], size: number,
  cache: SourcePageCacheRow | null,
): Promise<SourcePageResponse | null> {
  const cfg = deps.page;
  const position = paging.position?.kind === "uploads" ? paging.position : null;
  const entries = mergeEpisodes(pool, []).map((episode) => ({
    id: episode.videoId, publishedAt: episode.publishedAt, episode,
  })).sort(catalogueOrder);
  const episodes = entries.slice(0, size).map((entry) => entry.episode);
  let uploads: SourcePageResponse["uploads"] = isFresh(cache, now, cfg.cacheHours) ? "fresh" : cache ? "stale" : "unavailable";
  const response = (pagination: SourcePagination) => ({
    ...buildPage(request, channelProfile(cache, channel, poolRows), episodes, [], uploads, pagination.state === "more", cfg),
    pagination,
  });
  if (size < 1) return response(paging.unavailable);
  if (entries.length > size) {
    const { id, publishedAt } = entries[size - 1];
    return response(await paging.next({ kind: "catalogue", id, publishedAt }));
  }
  if (position && (position.revision !== cache?.fetched_at || uploads !== "fresh")) {
    // The caller has to reopen when this cache revision has been replaced or expired.
    return response({ state: "unavailable" });
  }
  let offset = position?.offset ?? 0;
  const canFetch = deps.youtube && who.install !== null;
  const continuing = position !== null && offset >= (cache?.uploads.length ?? 0);
  const plan = fetchPlan(cache, continuing, now, cfg);
  const needsFetch = plan.kind !== "none";
  if (needsFetch && canFetch) {
    const fetched = await fetchUploads(request.id, cache, plan, deps, who, now, true);
    if (fetched) {
      cache = fetched;
      if (position && position.revision !== cache.fetched_at) return response({ state: "unavailable" });
      uploads = "fresh";
    } else {
      return response(paging.unavailable);
    }
  } else if (needsFetch) {
    if (!channel && pool.length === 0 && !cache) return null;
    return response(paging.unavailable);
  }
  if (!cache?.fetched_at) return response(paging.unavailable);

  const end = cache.profile.uploadPageEnds?.find((boundary) => boundary > offset) ?? cache.uploads.length;
  const candidates = cache.uploads.slice(offset, end);
  const excluded = candidates.length > 0 ? await deps.exclusions(candidates.flatMap((item) => item.id ? [item.id] : []), request.country) : new Set<string>();
  const ctx = uploadContext(request.language, request.id, channel?.status ?? null, channel?.language ?? null, deps.cfg, now);
  const poolIds = new Set(pool.map((episode) => episode.videoId));
  const seen = new Set(cache.uploads.slice(0, offset).map((item) => item.id));
  for (const item of candidates) {
    if (episodes.length >= size) break;
    offset++;
    if (seen.has(item.id)) continue;
    seen.add(item.id);
    if (!item.id || poolIds.has(item.id) || cache.profile.staleUploadIds?.includes(item.id)) continue;
    const result = judgeUpload(item, ctx, request.country, excluded);
    if (!result.ok) continue;
    if (!catalogueUploadAllows(request, result.row)) continue;
    episodes.push(uploadEpisode(result.row));
  }
  const cachedContinuation = offset < cache.uploads.length;
  const providerContinuation = cache.next_page_token && cache.uploads.length < cfg.maxCachedUploads;
  if (cachedContinuation || (providerContinuation && canFetch)) {
    return response(await paging.next({ kind: "uploads", revision: cache.fetched_at, offset }));
  }
  const incomplete = Boolean(cache.next_page_token);
  return response(incomplete ? paging.unavailable : { state: "end" });
}

/** Fetches the uploads (refresh or next page) inside the caps and the reserve; null when it could not. */
async function fetchUploads(
  channelId: string, cache: SourcePageCacheRow | null, plan: Exclude<ReturnType<typeof fetchPlan>, { kind: "none" }>,
  deps: SourcePageDeps, who: { install: string | null; ip: string | null }, now: Date, strictRefresh = false,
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
  const append = plan.kind === "more" && cache !== null;
  const uploads = mergeUploads(items, strictRefresh && !append ? [] : cache?.uploads ?? [], append, p.maxCachedUploads);
  const previousEnds = append ? cache.profile.uploadPageEnds ?? [cache.uploads.length] : [];
  const freshIds = new Set(items.map((item) => item.id));
  const staleUploadIds = append ? cache.profile.staleUploadIds : uploads.flatMap((item) => item.id && !freshIds.has(item.id) ? [item.id] : []);
  const row: SourcePageCacheRow = {
    kind: "video",
    source_id: channelId,
    profile: {
      ...(profile ?? { title: null, pictureUrl: null, subscriberCount: null, description: null }),
      uploadPageEnds: [...new Set([...previousEnds, uploads.length])], staleUploadIds,
    },
    uploads,
    next_page_token: list.value.next,
    fetched_at: plan.kind === "more" && cache?.fetched_at ? cache.fetched_at : now.toISOString(),
  };
  if (append && uploads.length === cache.uploads.length && list.value.next === cache.next_page_token) return null;
  if (append && deps.advanceCache) return await deps.advanceCache(cache, row);
  await deps.store(row);
  return row;
}

type ArticleRow = NewsCandidateRow | DiscoverCandidateRow;

function articleKey(row: ArticleRow, request: SourcePageRequest): CatalogueEntry {
  return { id: `article:news:${row.original_id}:${request.language}:${request.level}`, publishedAt: row.published_at };
}

async function pendingVersions<T extends ArticleRow>(
  read: (params: Record<string, unknown>) => Promise<T[]>, params: Record<string, unknown>,
  request: SourcePageRequest, deps: SourcePageDeps, cap: number,
): Promise<T[]> {
  const queueLimit = deps.cfg.levelVersions.maxQueuePerRequest;
  const rows = await read({ ...params, catalogue: true, pending: true, limit: Math.min(cap, Math.max(1, queueLimit)) });
  const ids = rows.slice(0, queueLimit).map((row) => row.original_id);
  if (ids.length > 0) await deps.queueVersions(request.language, request.level, ids);
  return rows;
}

async function outletPage(
  request: SourcePageRequest, deps: SourcePageDeps, paging?: PagingContext, entry?: EntryRequest,
): Promise<SourcePageResponse | null> {
  if (entry?.kind === "episode") return null;
  const cfg = deps.page;
  const params = { outletId: request.id, language: request.language, level: request.level };
  const article = (row: NewsCandidateRow) =>
    pageItem(newsItemV2(deps.tree, row, 1, request.language, request.level, deps.cfg.stats, deps.cfg.feedV2), row.source_score) ?? undefined;
  const profile = (name: string): PageProfile => ({ name, pictureUrl: null, platform: "news", followerCount: null, description: null });
  if (!paging) {
    const rows = await deps.newsItems({ ...params, limit: cfg.maxArticles });
    const missing = rows.filter((row) => !row.version_headline).map((row) => row.original_id).slice(0, deps.cfg.levelVersions.maxQueuePerRequest);
    if (missing.length > 0) await deps.queueVersions(request.language, request.level, missing);
    const name = rows.find((row) => row.outlet_name)?.outlet_name?.trim();
    if (!name) return null;
    const articles = rows.map(article).filter((item): item is FeedV2Item => item !== undefined);
    return buildPage(request, profile(name), [], articles, "none", false, cfg);
  }
  const catalogueParams = { ...params, catalogue: true, blockedOutlets: NEWS_QUALITY_CONFIG.outlets.blockedDomains };
  if (entry) {
    const [row] = await deps.newsItems({ ...catalogueParams, entryId: entry.id, limit: 1 });
    const item = row && article(row);
    return item ? buildPage(request, profile(row.outlet_name ?? request.id), [], [item], "none", false, cfg) : null;
  }
  const cap = Math.min(cfg.maxArticles, 100);
  const size = Math.min(cfg.latestCount, cap);
  const key = (row: NewsCandidateRow) => articleKey(row, request);
  const [rows, pending] = await Promise.all([
    readCatalogueWindow(deps.newsItems, { ...catalogueParams, after: catalogueAfter(paging) }, size, cap, key),
    pendingVersions(deps.newsItems, catalogueParams, request, deps, cap),
  ]);
  const name = (rows.find((row) => row.outlet_name) ?? pending.find((row) => row.outlet_name))?.outlet_name?.trim();
  if (!name && !paging.position) return null;
  return await pageCatalogue(request, profile(name ?? request.id),
    rows.map((row) => ({ ...key(row), article: article(row) })), paging, cfg, size, pending.length === 0);
}

function officialEpisode(row: OfficialCandidateRow, request: SourcePageRequest, deps: SourcePageDeps): SourceEpisode | undefined {
  const item = pageItem(officialItemV2(deps.tree, row, 1, request.language));
  if (!item || !item.video) return undefined;
  return {
    videoId: row.video_id, title: item.title, thumbnailUrl: item.video.thumbnailUrl, durationSeconds: row.duration_seconds,
    isShort: row.is_short, publishedAt: row.published_at, viewCount: null, level: (row.level as CefrBand | null) ?? null,
    levelIsEstimate: false, levelPending: false, inPool: true, reverse: false, topic: item.topic, moments: [], item,
  };
}

async function officialPage(
  request: SourcePageRequest, deps: SourcePageDeps, paging?: PagingContext, entry?: EntryRequest,
): Promise<SourcePageResponse | null> {
  const cfg = deps.page;
  const account = accountOf(request.id);
  if (!account) return null;
  const profile: PageProfile = {
    name: OFFICIAL_CONFIG.accounts[account]?.name ?? "Okiri", pictureUrl: null, platform: "okiri", followerCount: null, description: null,
  };
  const videoParams = {
    language: request.language, levels: ["A1", "A2", "B1", "B2", "C1", "C2"], kinds: ["short", "clip"], accounts: [account],
    followed: [], rights: [...OFFICIAL_CONFIG.inAppRightsTiers], exclude: [], userId: null, seenDays: 0,
  };
  const pieceKind = account === "okiri" ? "discover" : account === "stories" ? "story" : null;
  const articleParams = {
    language: request.language, level: request.level, kinds: pieceKind ? [pieceKind] : [], userId: null, exclude: [], interestTopics: [],
    blockedTopics: [], seenDays: 0, seed: 0,
  };
  const episode = (row: OfficialCandidateRow) => officialEpisode(row, request, deps);
  const article = (row: DiscoverCandidateRow) =>
    pageItem(discoverItemV2(deps.tree, row, 1, request.language, request.level, deps.cfg.stats), row.source_score) ?? undefined;

  if (!paging) {
    const rows = await deps.officialItems({ ...videoParams, limit: cfg.maxOfficialItems });
    const episodes = rows.map(episode).filter((item): item is SourceEpisode => item !== undefined);
    let articles: FeedV2Item[] = [];
    if (pieceKind) {
      const pieces = await deps.discoverItems({ ...articleParams, limit: cfg.maxArticles });
      articles = pieces.map(article).filter((item): item is FeedV2Item => item !== undefined);
      const missing = pieces.filter((row) => !row.version_headline).map((row) => row.original_id).slice(0, deps.cfg.levelVersions.maxQueuePerRequest);
      if (missing.length > 0) await deps.queueVersions(request.language, request.level, missing);
    }
    return buildPage(request, profile, mergeEpisodes(episodes, []), articles, "none", false, cfg);
  }

  if (entry?.kind === "episode") {
    const [row] = await deps.officialItems({ ...videoParams, catalogue: true, entryId: entry.id, limit: 1 });
    const item = row && episode(row);
    return item ? buildPage(request, profile, [item], [], "none", false, cfg) : null;
  }
  if (entry?.kind === "article") {
    if (!pieceKind) return null;
    const [row] = await deps.discoverItems({ ...articleParams, catalogue: true, entryId: entry.id, limit: 1 });
    const item = row && article(row);
    return item ? buildPage(request, profile, [], [item], "none", false, cfg) : null;
  }

  const officialCap = Math.min(cfg.maxOfficialItems, 200);
  const articleCap = Math.min(cfg.maxArticles, 200);
  const size = Math.min(cfg.latestCount, officialCap, pieceKind ? articleCap : Infinity);
  const after = catalogueAfter(paging);
  const videoKey = (row: OfficialCandidateRow) => ({ id: `episode:${row.video_id}`, publishedAt: row.published_at });
  const pieceKey = (row: DiscoverCandidateRow) => articleKey(row, request);
  const [videos, pieces, pending] = await Promise.all([
    readCatalogueWindow(deps.officialItems, { ...videoParams, catalogue: true, after }, size, officialCap, videoKey),
    pieceKind ? readCatalogueWindow(deps.discoverItems, { ...articleParams, catalogue: true, after }, size, articleCap, pieceKey) : [],
    pieceKind ? pendingVersions(deps.discoverItems, articleParams, request, deps, articleCap) : [],
  ]);
  return await pageCatalogue(request, profile, [
    ...videos.map((row) => ({ ...videoKey(row), episode: episode(row) })),
    ...pieces.map((row) => ({ ...pieceKey(row), article: article(row) })),
  ], paging, cfg, size, pending.length === 0);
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
  if (body && typeof body === "object" && ("classId" in body || "class_id" in body || "class" in body ||
    ("workspaceId" in body && body.workspaceId !== "personal") ||
    ("scope" in body && body.scope !== "public" && body.scope !== "personal"))) {
    return reply({ status: "unavailable" }, 403);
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
    if (!isFresh(cached, now, deps.page.cacheHours)) return reply({ status: "refused", reason: "not_on_page" }, 422);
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
