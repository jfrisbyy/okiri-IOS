// source_page.ts — wave 5, source pages (pass 3 notes, 8 December 2026: "Source pages", "Moments inside
// episodes", "On demand, not mirrored", "Every source gets a page; only checked content shows").
// The pure half: the request, the page's episodes and articles, the level order ("Easy for you", then
// Latest, then Popular), the layout by source kind, the header facts, and the on-demand uploads' rules.
// No Deno or npm imports, so the unit tests import it.
//
// What a page is:
//  • A YouTube channel (kind `video`): its videos in the checked pool (playable, captioned or queued,
//    the same safety, region and reported-unplayable rules as the feed) shown as FULL videos with our
//    moments (the pool's clip windows) as chapters, plus its other uploads fetched on demand from
//    YouTube (1 unit per 50; the latest ~30 and the most popular ~20 first, more on scroll; cached
//    24 h, refreshed on open when stale). An upload is listed only when it passes the feed's own
//    admission (`youtube.admit`: embeddable, public, not age-restricted, not made for kids, not blocked
//    everywhere, not live, in the target language, in the pool's length bands), is playable in the
//    learner's country, and is neither rejected nor reported unplayable. Until it is first played it
//    has no level ("level appears after first watch"). A rejected channel gets no page.
//  • A news outlet (kind `news`, its domain): its stories as Okiri's shared level versions at the
//    learner's level (`newsItemV2`, the headline sandwich fields when the news package fills them).
//  • Okiri's own accounts (kinds `story` and `official`, their reserved follow refs): the account's
//    official videos, and Okiri's discover pieces (okiri.app) or stories (stories.okiri.app).
//
// Paid work (transcript, level, moments, reverse subtitles) never runs because a page was opened: a
// page video enters the shared pool only when it is first PLAYED (`playDecision`), and the existing
// pipeline (captions on demand, enrich) does the rest once, for everyone.
//
// Language-agnostic: everything is keyed by the request's target language; no text is generated here
// (titles, names and descriptions are the platform's or the pool's own).

import { CEFR_BANDS, SOURCE_PAGE_CONFIG } from "./config.ts";
import type { CefrBand, Config } from "./config.ts";
import type { FeedV2Item } from "./feed_v2_contract.ts";
import { resolveLanguage } from "./languages.ts";
import { admit, isValidChannelId, isValidVideoId, topicForCategory } from "./youtube.ts";
import type { AdmitContext } from "./youtube.ts";
import type { RejectReason, VideoRow, YTVideoItem } from "./types.ts";

/** Widens `as const` literals so tests may pass variants of the same shape. */
type Widened<T> = T extends number ? number : T extends string ? string : T extends boolean ? boolean
  : T extends readonly (infer U)[] ? Widened<U>[] : { [K in keyof T]: Widened<T[K]> };
export type SourcePageConfig = Widened<typeof SOURCE_PAGE_CONFIG>;

export const SOURCE_PAGE_KINDS = ["video", "news", "story", "official"] as const;
export type SourcePageKind = typeof SOURCE_PAGE_KINDS[number];

/** How a page is laid out, worked out from its content (owner: "the layout follows the kind of source"). */
export const SOURCE_LAYOUTS = ["shorts", "shows", "podcast", "music", "news", "articles"] as const;
export type SourceLayout = typeof SOURCE_LAYOUTS[number];

export type SectionId = "easy" | "latest" | "popular";

const OUTLET_ID = /^[a-z0-9][a-z0-9.-]{0,98}[a-z0-9]$/;
const COUNTRY = /^[A-Z]{2}$/;
const NATIVE = /^[a-z]{2,3}$/;

// MARK: - Request

export interface SourcePageRequest {
  kind: SourcePageKind;
  /** Channel id (`UC…`), outlet domain, or an official follow ref (okiri.app, stories.okiri.app …). */
  id: string;
  language: string;
  level: CefrBand;
  /** The learner's native language (reverse videos on a page); null when not sent. */
  native: string | null;
  /** ISO 3166 alpha-2 (region availability); null when unknown. */
  country: string | null;
  /** "more on scroll": fetch the next uploads page (channels only). */
  more: boolean;
  paging?: { cursor: string | null; scope: "public" | "personal" };
}

export type Parsed<T> = { ok: true; value: T } | { ok: false; error: string };

/** GET /source?kind=&id=&lang=&level=&native=&country=&more=1 */
export function parseSourcePageRequest(
  params: URLSearchParams,
  cfg: Pick<Config, "languages" | "defaultLanguage">,
  officialRefs: ReadonlySet<string>,
): Parsed<SourcePageRequest> {
  const kind = (params.get("kind") ?? "").trim() as SourcePageKind;
  if (!(SOURCE_PAGE_KINDS as readonly string[]).includes(kind)) return { ok: false, error: "kind must be video, news, story or official" };
  const rawId = (params.get("id") ?? "").trim();
  const id = kind === "video" ? rawId : rawId.toLowerCase();
  switch (kind) {
    case "video":
      if (!isValidChannelId(id)) return { ok: false, error: "id must be a YouTube channel id" };
      break;
    case "news":
      if (!OUTLET_ID.test(id) || officialRefs.has(id)) return { ok: false, error: "id must be an outlet domain" };
      break;
    case "story":
    case "official":
      if (!officialRefs.has(id)) return { ok: false, error: "id must be an official Okiri account" };
      break;
  }
  const language = resolveLanguage(params.get("lang") ?? undefined, cfg);
  if (!language.ok) return { ok: false, error: language.error };
  const levelRaw = (params.get("level") ?? "A2").trim().toUpperCase();
  if (!(CEFR_BANDS as readonly string[]).includes(levelRaw)) return { ok: false, error: "level must be a CEFR band" };
  const nativeRaw = (params.get("native") ?? "").trim().toLowerCase();
  const native = NATIVE.test(nativeRaw) && nativeRaw !== language.value.code ? nativeRaw : null;
  const countryRaw = (params.get("country") ?? "").trim().toUpperCase();
  const more = params.get("more") === "1" || params.get("more") === "true";
  const version = params.get("pageVersion");
  const cursor = params.get("cursor");
  if ((version !== null && version !== "1" && version !== "2") || (version !== "2" && cursor !== null)) {
    return { ok: false, error: "cursor requires pageVersion=2" };
  }
  if (version === "2" && more) return { ok: false, error: "pageVersion=2 uses cursor" };
  const scope = params.get("scope") ?? (params.get("workspaceId") === "personal" ? "personal" : "public");
  if (scope !== "public" && scope !== "personal") return { ok: false, error: "scope unavailable" };
  return {
    ok: true,
    value: {
      kind, id, language: language.value.code, level: levelRaw as CefrBand, native,
      country: COUNTRY.test(countryRaw) ? countryRaw : null, more: more && kind === "video",
      ...(version === "2" ? { paging: { cursor, scope } } : {}),
    },
  };
}

export interface PlayRequest {
  videoId: string;
  channelId: string;
  language: string;
}

/** POST /source {action:"play", videoId, channelId, language} — the first play of a page video. */
export function parsePlayRequest(body: unknown, cfg: Pick<Config, "languages" | "defaultLanguage">): Parsed<PlayRequest> {
  if (typeof body !== "object" || body === null || Array.isArray(body)) return { ok: false, error: "body must be an object" };
  const b = body as Record<string, unknown>;
  if (b.action !== "play") return { ok: false, error: "action must be play" };
  if (!isValidVideoId(b.videoId)) return { ok: false, error: "videoId must be an 11-character YouTube id" };
  if (!isValidChannelId(b.channelId)) return { ok: false, error: "channelId must be a YouTube channel id" };
  const language = resolveLanguage(b.language, cfg);
  if (!language.ok) return { ok: false, error: language.error };
  return { ok: true, value: { videoId: b.videoId, channelId: b.channelId, language: language.value.code } };
}

// MARK: - Levels

/** A1 = 1 … C2 = 6; 0 for null. */
export function bandRank(band: CefrBand | null | undefined): number {
  return band ? CEFR_BANDS.indexOf(band) + 1 : 0;
}

/**
 * How far an item sits from the learner's level for "Easy for you": a band below counts 1, a band
 * above counts `aboveWeight` (harder is further than easier), the learner's own band 0.
 */
export function easeDistance(item: CefrBand, learner: CefrBand, aboveWeight: number = SOURCE_PAGE_CONFIG.aboveWeight): number {
  const d = bandRank(item) - bandRank(learner);
  return d > 0 ? d * aboveWeight : Math.abs(d);
}

/** "Mostly A2–B1": the bands holding the central `share` of the levelled items; null with none. */
export function levelRange(bands: readonly (CefrBand | null)[], share: number = SOURCE_PAGE_CONFIG.levelRangeShare): { low: CefrBand; high: CefrBand } | null {
  const ranks = bands.map(bandRank).filter((r) => r > 0).sort((a, b) => a - b);
  if (ranks.length === 0) return null;
  const cut = Math.floor((ranks.length * (1 - Math.min(1, Math.max(0, share)))) / 2 + 1e-9);
  const low = ranks[Math.min(cut, ranks.length - 1)];
  const high = ranks[Math.max(ranks.length - 1 - cut, 0)];
  return { low: CEFR_BANDS[Math.min(low, high) - 1], high: CEFR_BANDS[Math.max(low, high) - 1] };
}

// MARK: - Episodes (full videos, our moments as chapters)

/** One of our moments inside a full video (a pool clip window), seconds. */
export interface SourceMoment {
  start: number;
  end: number;
  level: CefrBand | null;
}

/** A full video on a page. */
export interface SourceEpisode {
  videoId: string;
  title: string;
  thumbnailUrl: string;
  durationSeconds: number;
  isShort: boolean;
  publishedAt: string | null;
  viewCount: number | null;
  /** The episode's level (an estimate); null until it is processed. */
  level: CefrBand | null;
  levelIsEstimate: boolean;
  /** Not processed yet: the app says "level appears after first watch". */
  levelPending: boolean;
  /** In the shared pool (captions served; processed or queued). False: the first play adds it. */
  inPool: boolean;
  /** A native-audio video with checked target subtitles (reverse videos). */
  reverse: boolean;
  /** FeedTopic raw value (level-1 topic), or null. */
  topic: string | null;
  /** Our moments in it, easiest first. */
  moments: SourceMoment[];
  /** The pool's card for it (the feed's own item shape), or null for an upload not yet played. */
  item: FeedV2Item | null;
}

/** One row of `source_videos(p)` (migration 0031): a channel's pool video. */
export interface SourceVideoRow {
  id: string;
  kind: "short" | "clip";
  topic: string;
  title: string;
  channel_id: string | null;
  channel_title: string | null;
  duration_seconds: number;
  thumbnail_url: string | null;
  published_at: string | null;
  view_count: number | null;
  audio_match: "target" | "other" | "unknown";
  requires_target_transcript: boolean;
  clip_start: number | null;
  clip_end: number | null;
  estimated_band: CefrBand | null;
  difficulty_score: number | null;
  words_per_second: number | null;
  starter_band: CefrBand | null;
  learner_friendly: boolean | null;
  topics: { id: number; w: number }[] | null;
  pool_status: "ready" | "candidate";
  pool_role: "target" | "reverse";
}

const thumbFor = (id: string) => `https://img.youtube.com/vi/${id}/mqdefault.jpg`;

/** A pool row as a page episode; `item` is the feed's card for it (built by the caller, may be null). */
export function poolEpisode(row: SourceVideoRow, item: FeedV2Item | null): SourceEpisode {
  const isShort = row.kind === "short";
  const moments: SourceMoment[] = [];
  if (!isShort && row.clip_start !== null && row.clip_end !== null && row.clip_start >= 0) {
    const end = Math.min(row.clip_end, row.duration_seconds);
    if (end > row.clip_start) moments.push({ start: row.clip_start, end, level: row.estimated_band });
  }
  const reverse = row.pool_role === "reverse";
  return {
    videoId: row.id,
    title: row.title,
    thumbnailUrl: row.thumbnail_url ?? thumbFor(row.id),
    durationSeconds: row.duration_seconds,
    isShort,
    publishedAt: row.published_at,
    viewCount: row.view_count,
    level: reverse ? null : row.estimated_band,
    levelIsEstimate: !reverse && row.estimated_band !== null,
    levelPending: !reverse && row.estimated_band === null && row.pool_status === "candidate",
    inPool: true,
    reverse,
    topic: row.topic ?? null,
    moments,
    item,
  };
}

/** The page's own origin on a pool item (never a feed source). */
export function pageItem(item: FeedV2Item | null, score = 0): FeedV2Item | null {
  if (!item) return null;
  return { ...item, origin: { source: "source_page", score: Number.isFinite(score) ? score : 0, propensity: 1 } };
}

/** The admission context for one channel's uploads in one target language. */
export function uploadContext(
  language: string,
  channelId: string,
  channelStatus: "approved" | "pending" | "rejected" | null,
  channelLanguage: string | null,
  cfg: Pick<Config, "ingest" | "durations">,
  now: Date,
): AdmitContext {
  return {
    language,
    source: "channel",
    sourceRef: channelId,
    fallbackTopic: null,
    approvedTargetChannels: new Set(channelStatus === "approved" && channelLanguage === language ? [channelId] : []),
    rejectedChannels: new Set(channelStatus === "rejected" ? [channelId] : []),
    now: now.toISOString(),
    admitUncertainAudioClips: false,
    durations: cfg.durations,
    descriptionMaxChars: cfg.ingest.descriptionMaxChars,
  };
}

/** Whether a fetched upload plays in `country` (the `feed_v2_eligible` region clause). */
export function uploadPlayableIn(row: Pick<VideoRow, "region_allowed" | "region_blocked">, country: string | null): boolean {
  if (row.region_allowed !== null && row.region_allowed.length === 0) return false;
  if (country === null) return true;
  if (row.region_blocked !== null && row.region_blocked.includes(country)) return false;
  return row.region_allowed === null || row.region_allowed.includes(country);
}

export type UploadOutcome = { ok: true; row: VideoRow; requiresTargetTranscript: boolean } | { ok: false; reason: RejectReason | "region" | "excluded" };

/**
 * An upload of the channel judged by the feed's own checks for this language and country (`admit`,
 * uncertain audio never admitted on a page), minus ids the pool rejected or learners reported unplayable.
 */
export function judgeUpload(item: YTVideoItem, ctx: AdmitContext, country: string | null, excluded: ReadonlySet<string>): UploadOutcome {
  const a = admit(item, ctx);
  if (!a.ok) return { ok: false, reason: a.reason };
  if (excluded.has(a.row.id)) return { ok: false, reason: "excluded" };
  if (!uploadPlayableIn(a.row, country)) return { ok: false, reason: "region" };
  return { ok: true, row: a.row, requiresTargetTranscript: a.requiresTargetTranscript };
}

/** An admitted upload not in the pool yet: no level until it is first played. */
export function uploadEpisode(row: VideoRow): SourceEpisode {
  return {
    videoId: row.id,
    title: row.title,
    thumbnailUrl: row.thumbnail_url ?? thumbFor(row.id),
    durationSeconds: row.duration_seconds,
    isShort: row.is_short,
    publishedAt: row.published_at,
    viewCount: row.view_count,
    level: null,
    levelIsEstimate: false,
    levelPending: true,
    inPool: false,
    reverse: false,
    topic: row.topic ?? topicForCategory(row.category_id),
    moments: [],
    item: null,
  };
}

const time = (iso: string | null) => (iso ? Date.parse(iso) || 0 : 0);

/** Pool episodes and admitted uploads, one per video (the pool's wins), newest first. */
export function mergeEpisodes(pool: readonly SourceEpisode[], uploads: readonly SourceEpisode[]): SourceEpisode[] {
  const byId = new Map<string, SourceEpisode>();
  for (const e of pool) {
    const existing = byId.get(e.videoId);
    if (!existing) {
      byId.set(e.videoId, e);
      continue;
    }
    const moments = new Map(existing.moments.map((m) => [`${m.start}:${m.end}`, m]));
    for (const moment of e.moments) {
      const key = `${moment.start}:${moment.end}`;
      if (!moments.has(key)) moments.set(key, moment);
    }
    byId.set(e.videoId, { ...existing, moments: [...moments.values()].sort((a, b) => a.start - b.start || a.end - b.end) });
  }
  for (const e of uploads) if (!byId.has(e.videoId)) byId.set(e.videoId, e);
  return [...byId.values()].sort((a, b) => time(b.publishedAt) - time(a.publishedAt) || a.videoId.localeCompare(b.videoId));
}

// MARK: - Order: "Easy for you", Latest, Popular

export interface PageSection {
  id: SectionId;
  /** Video ids (episodes) or item ids (articles), in order. */
  ids: string[];
}

/**
 * The page's sections. "Easy for you": levelled items within `easyMaxDistance` of the learner, nearest
 * first (then most viewed, then newest); Latest: newest first; Popular: most viewed first (videos with a
 * view count only). A section with nothing in it is left out.
 */
export function episodeSections(episodes: readonly SourceEpisode[], learner: CefrBand, cfg: SourcePageConfig = SOURCE_PAGE_CONFIG): PageSection[] {
  const easy = episodes
    .filter((e) => e.level !== null && easeDistance(e.level, learner, cfg.aboveWeight) <= cfg.easyMaxDistance)
    .sort((a, b) =>
      easeDistance(a.level!, learner, cfg.aboveWeight) - easeDistance(b.level!, learner, cfg.aboveWeight) ||
      (b.viewCount ?? 0) - (a.viewCount ?? 0) || time(b.publishedAt) - time(a.publishedAt) || a.videoId.localeCompare(b.videoId))
    .slice(0, cfg.easyCount)
    .map((e) => e.videoId);
  const latest = [...episodes]
    .sort((a, b) => time(b.publishedAt) - time(a.publishedAt) || a.videoId.localeCompare(b.videoId))
    .slice(0, cfg.latestCount)
    .map((e) => e.videoId);
  const popular = episodes
    .filter((e) => (e.viewCount ?? 0) > 0)
    .sort((a, b) => (b.viewCount ?? 0) - (a.viewCount ?? 0) || a.videoId.localeCompare(b.videoId))
    .slice(0, cfg.popularCount)
    .map((e) => e.videoId);
  const out: PageSection[] = [];
  if (easy.length > 0) out.push({ id: "easy", ids: easy });
  if (latest.length > 0) out.push({ id: "latest", ids: latest });
  if (popular.length > 0) out.push({ id: "popular", ids: popular });
  return out;
}

/** An outlet's or Okiri's articles: all are at the learner's level, so "Easy for you" leads and Latest follows. */
export function articleSections(items: readonly FeedV2Item[]): PageSection[] {
  const sorted = [...items].sort((a, b) => time(b.publishedAt) - time(a.publishedAt) || a.id.localeCompare(b.id));
  if (sorted.length === 0) return [];
  return [{ id: "latest", ids: sorted.map((i) => i.id) }];
}

// MARK: - Layout and header

function median(xs: number[]): number {
  if (xs.length === 0) return 0;
  const s = [...xs].sort((a, b) => a - b);
  const m = Math.floor(s.length / 2);
  return s.length % 2 ? s[m] : (s[m - 1] + s[m]) / 2;
}

/**
 * The layout by kind of source, from its content: outlets → news; Okiri's own article accounts with no
 * videos → articles; a channel (or account) whose videos are mostly Shorts → a Shorts grid; mostly
 * music → songs; long median length → podcasts and interviews (episodes with topics); else a long-form
 * show (best moments, then episodes).
 */
export function inferLayout(kind: SourcePageKind, episodes: readonly SourceEpisode[], articles: number, cfg: SourcePageConfig = SOURCE_PAGE_CONFIG): SourceLayout {
  if (kind === "news") return "news";
  if (episodes.length === 0) return kind === "video" ? "shows" : "articles";
  const n = episodes.length;
  const shorts = episodes.filter((e) => e.isShort).length;
  if (shorts / n >= cfg.shortsShare) return "shorts";
  const music = episodes.filter((e) => e.topic === "music").length;
  if (music / n >= cfg.musicShare) return "music";
  if (kind !== "video" && articles > episodes.length) return "articles";
  const long = episodes.filter((e) => !e.isShort).map((e) => e.durationSeconds);
  if (median(long) >= cfg.podcastMedianSeconds) return "podcast";
  return "shows";
}

/** "What it covers": the most frequent level-1 topics of its content (FeedTopic raw values). */
export function coverTopics(topics: readonly (string | null)[], max: number = SOURCE_PAGE_CONFIG.coverTopics): string[] {
  const counts = new Map<string, number>();
  for (const t of topics) if (t) counts.set(t, (counts.get(t) ?? 0) + 1);
  return [...counts.entries()].sort((a, b) => b[1] - a[1] || a[0].localeCompare(b[0])).slice(0, Math.max(0, max)).map(([t]) => t);
}

// MARK: - The on-demand cache (`source_pages`, migration 0031)

/** The part of a channel's `channels.list` item a page keeps. */
export interface CachedProfile {
  title: string | null;
  pictureUrl: string | null;
  subscriberCount: number | null;
  description: string | null;
  /** Cumulative upload offsets at provider page boundaries, within this cache revision. */
  uploadPageEnds?: number[];
  /** Old entries carried by a legacy refresh, without fresh provider metadata. */
  staleUploadIds?: string[];
}

/** One `source_pages` row (YouTube channels only). `uploads` are the raw items the checks read, newest first. */
export interface SourcePageCacheRow {
  kind: "video";
  source_id: string;
  profile: CachedProfile;
  uploads: YTVideoItem[];
  next_page_token: string | null;
  fetched_at: string | null;
}

/** Fresh when fetched within `cacheHours`. */
export function isFresh(row: Pick<SourcePageCacheRow, "fetched_at"> | null, now: Date, hours: number = SOURCE_PAGE_CONFIG.cacheHours): boolean {
  if (!row?.fetched_at) return false;
  const at = Date.parse(row.fetched_at);
  return Number.isFinite(at) && now.getTime() - at < hours * 3_600_000;
}

/** What one open does about YouTube: nothing (fresh, no "more"), a refresh, or the next page. */
export type FetchPlan = { kind: "none" } | { kind: "refresh"; units: number } | { kind: "more"; units: number; pageToken: string };

export function fetchPlan(
  row: SourcePageCacheRow | null, more: boolean, now: Date, cfg: SourcePageConfig = SOURCE_PAGE_CONFIG,
): FetchPlan {
  if (!isFresh(row, now, cfg.cacheHours)) return { kind: "refresh", units: cfg.unitsPerRefresh };
  if (more && row && row.next_page_token && row.uploads.length < cfg.maxCachedUploads) {
    return { kind: "more", units: cfg.unitsPerMore, pageToken: row.next_page_token };
  }
  return { kind: "none" };
}

/** Uploads after a fetch: the new page first, older cached items kept behind (one per id), capped. */
export function mergeUploads(fresh: readonly YTVideoItem[], cached: readonly YTVideoItem[], append: boolean, max: number = SOURCE_PAGE_CONFIG.maxCachedUploads): YTVideoItem[] {
  const ordered = append ? [...cached, ...fresh] : [...fresh, ...cached];
  const seen = new Set<string>();
  const out: YTVideoItem[] = [];
  for (const item of ordered) {
    if (!isValidVideoId(item.id) || seen.has(item.id)) continue;
    seen.add(item.id);
    out.push(slimItem(item));
    if (out.length >= max) break;
  }
  return out;
}

/** The fields the checks and the page read (descriptions are cut; nothing else of the item is kept). */
export function slimItem(item: YTVideoItem): YTVideoItem {
  const s = item.snippet ?? {};
  return {
    id: item.id,
    snippet: {
      title: s.title, channelId: s.channelId, channelTitle: s.channelTitle, categoryId: s.categoryId,
      defaultAudioLanguage: s.defaultAudioLanguage, defaultLanguage: s.defaultLanguage, publishedAt: s.publishedAt,
      liveBroadcastContent: s.liveBroadcastContent, description: s.description ? s.description.slice(0, 300) : undefined,
      thumbnails: s.thumbnails ? { medium: s.thumbnails.medium, high: s.thumbnails.high, default: s.thumbnails.default } : undefined,
    },
    contentDetails: item.contentDetails,
    statistics: item.statistics ? { viewCount: item.statistics.viewCount } : undefined,
    status: item.status,
    topicDetails: item.topicDetails,
  };
}

/** A `channels.list` item's profile (picture: the largest thumbnail; description cut). */
export function profileFrom(raw: unknown): CachedProfile {
  const item = (typeof raw === "object" && raw !== null ? raw : {}) as {
    snippet?: { title?: string; description?: string; thumbnails?: Record<string, { url?: string } | undefined> };
    statistics?: { subscriberCount?: string; hiddenSubscriberCount?: boolean };
  };
  const t = item.snippet?.thumbnails ?? {};
  const picture = t.high?.url ?? t.medium?.url ?? t.default?.url ?? null;
  const subs = Number(item.statistics?.subscriberCount);
  return {
    title: item.snippet?.title?.trim() || null,
    pictureUrl: picture && picture.startsWith("https://") ? picture : null,
    subscriberCount: item.statistics?.hiddenSubscriberCount || !Number.isFinite(subs) ? null : subs,
    description: item.snippet?.description?.trim().slice(0, 300) || null,
  };
}

/** The source-page YouTube units still unspent today (ingest keeps its hands off them). */
export function sourcePageReserveLeft(spent: Record<string, number | undefined>, cfg: Pick<SourcePageConfig, "dailyYouTubeUnits"> = SOURCE_PAGE_CONFIG): number {
  return Math.max(0, cfg.dailyYouTubeUnits - Math.max(0, Number(spent.source_page ?? 0) || 0));
}

// MARK: - First play

export type PlayDecision =
  | { kind: "in_pool" }
  | { kind: "add"; row: VideoRow & { requires_target_transcript: boolean } }
  | { kind: "refused"; reason: string };

/**
 * The first play of a page video: already in the pool → nothing to add (enrich is told it was played);
 * else the cached upload must still pass the checks for this language, and is then added to the shared
 * pool as a candidate (captions on demand and enrich do the paid work once, for everyone).
 */
export function playDecision(
  videoId: string, inPool: boolean, cached: SourcePageCacheRow | null, ctx: AdmitContext, excluded: ReadonlySet<string>,
): PlayDecision {
  if (inPool) return { kind: "in_pool" };
  const item = cached?.uploads.find((u) => u.id === videoId);
  if (!item || cached?.profile.staleUploadIds?.includes(videoId)) return { kind: "refused", reason: "not_on_page" };
  const outcome = judgeUpload(item, ctx, null, excluded);
  if (!outcome.ok) return { kind: "refused", reason: outcome.reason };
  return { kind: "add", row: { ...outcome.row, requires_target_transcript: outcome.requiresTargetTranscript } };
}

// MARK: - Response

export interface SourceProfile {
  name: string;
  pictureUrl: string | null;
  platform: "youtube" | "news" | "okiri";
  /** Followers on the platform (YouTube subscribers); null when unknown or hidden. */
  followerCount: number | null;
  /** FeedTopic raw values. */
  covers: string[];
  levelRange: { low: CefrBand; high: CefrBand } | null;
  description: string | null;
}

export interface SourcePageResponse {
  v: number;
  kind: SourcePageKind;
  id: string;
  language: string;
  level: CefrBand;
  profile: SourceProfile;
  layout: SourceLayout;
  episodes: SourceEpisode[];
  articles: FeedV2Item[];
  sections: PageSection[];
  /** The on-demand uploads: fresh, stale (served from an old fetch), unavailable (none could be fetched), none (not a channel). */
  uploads: "fresh" | "stale" | "unavailable" | "none";
  /** More uploads can be fetched ("more on scroll"). */
  more: boolean;
  pagination?: SourcePagination;
  followHandle?: { kind: "channel" | "outlet"; ref: string };
}

export type SourcePagination =
  | { state: "more"; cursor: string }
  | { state: "end" }
  | { state: "unavailable"; cursor?: string };

/** Assembles the page: sections and layout from the content, the level range from every levelled item. */
export function buildPage(
  req: SourcePageRequest,
  profile: Omit<SourceProfile, "covers" | "levelRange">,
  episodes: SourceEpisode[],
  articles: FeedV2Item[],
  uploads: SourcePageResponse["uploads"],
  more: boolean,
  cfg: SourcePageConfig = SOURCE_PAGE_CONFIG,
): SourcePageResponse {
  const levels = [...episodes.map((e) => e.level), ...articles.map((a) => a.level)];
  const sections = [...episodeSections(episodes, req.level, cfg), ...articleSections(articles)];
  // Two lists of the same kind would repeat "latest": keep the first of each id.
  const merged: PageSection[] = [];
  for (const s of sections) {
    const existing = merged.find((m) => m.id === s.id);
    if (existing) existing.ids.push(...s.ids.filter((id) => !existing.ids.includes(id)));
    else merged.push({ id: s.id, ids: [...s.ids] });
  }
  return {
    v: cfg.version,
    kind: req.kind,
    id: req.id,
    language: req.language,
    level: req.level,
    profile: {
      ...profile,
      covers: coverTopics([...episodes.map((e) => e.topic), ...articles.map((a) => a.topic)], cfg.coverTopics),
      levelRange: levelRange(levels, cfg.levelRangeShare),
    },
    layout: inferLayout(req.kind, episodes, articles.length, cfg),
    episodes,
    articles,
    sections: merged,
    uploads,
    more,
  };
}
