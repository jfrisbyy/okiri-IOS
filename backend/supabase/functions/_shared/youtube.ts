// youtube.ts — YouTube Data API v3: admission rules (pure) and transport.
//
// The admission rules port ios/Okiri/Services/FeedSourceService.swift
// (`item(from:language:fallbackTopic:)`) and YouTubeService.swift
// (`safeVideos`, age restriction), with the pool's additions:
//  • a Short is an embeddable, public video of 1…shortMaxSeconds whose audio is
//    in the feed language;
//  • a clip source is an embeddable, public video of clipSourceMinSeconds…
//    clipSourceMaxSeconds. Target-language audio is admitted as is; unknown or
//    other audio only when CONFIG.ingest.admitUncertainAudioClips is on, and
//    then flagged `requires_target_transcript` so enrich drops it unless
//    French captions exist (FeedModel.prepareClip's rule);
//  • everything in between, live streams (no duration), age-restricted,
//    private/unlisted and non-embeddable videos are turned away.
//  • A video from an APPROVED channel whose language is the feed language, with
//    no audio tag at all, counts as target audio (curated French channels often
//    leave the tag empty). iOS has no channel list, so it has no such rule.
//
// The API key travels in the `x-goog-api-key` header, never in a URL, so it
// never reaches a log line.

import { CONFIG } from "./config.ts";
import type { AudioMatch, FeedTopic, PoolKind, RejectReason, VideoRow, VideoSource, YTChannelItem, YTVideoItem } from "./types.ts";

// MARK: - Pure rules

const VIDEO_ID = /^[A-Za-z0-9_-]{11}$/;
const CHANNEL_ID = /^UC[A-Za-z0-9_-]{22}$/;

/** YouTubeVideoID.isValid: exactly 11 of [A-Za-z0-9_-]. */
export function isValidVideoId(id: unknown): id is string {
  return typeof id === "string" && VIDEO_ID.test(id);
}

/** A channel id ("UC" + 22 characters). */
export function isValidChannelId(id: unknown): id is string {
  return typeof id === "string" && CHANNEL_ID.test(id);
}

/**
 * Seconds in an ISO-8601 duration ("PT1H2M3S", "P1DT2H"); 0 when absent or
 * unreadable. (YouTubeDuration.seconds ignores days; the backend counts them,
 * which only matters for videos far beyond the clip-source maximum.)
 */
export function isoDurationSeconds(iso: string | undefined | null): number {
  if (!iso) return 0;
  const m = /^P(?:(\d+)D)?(?:T(?:(\d+)H)?(?:(\d+)M)?(?:(\d+)S)?)?$/.exec(iso.trim());
  if (!m) return 0;
  const [d, h, min, s] = m.slice(1).map((x) => (x ? parseInt(x, 10) : 0));
  return d * 86_400 + h * 3_600 + min * 60 + s;
}

/** FeedLanguage.matches: "fr", "fr-FR", "fr_CA" are French; empty is not. */
export function matchesLanguage(tag: string | undefined | null, code: string): boolean {
  const t = (tag ?? "").trim().toLowerCase();
  if (t === "") return false;
  return t === code || t.startsWith(code + "-") || t.startsWith(code + "_");
}

/**
 * FeedLanguage.isAudio, three-valued: the audio tag when present, otherwise the
 * default language; "unknown" when neither is set.
 */
export function audioMatch(item: YTVideoItem, code: string): AudioMatch {
  const audio = item.snippet?.defaultAudioLanguage?.trim();
  if (audio) return matchesLanguage(audio, code) ? "target" : "other";
  const fallback = item.snippet?.defaultLanguage?.trim();
  if (fallback) return matchesLanguage(fallback, code) ? "target" : "other";
  return "unknown";
}

/** FeedTopic(youTubeCategoryId:) — nil for an unknown id. */
export function topicForCategory(id: string | null | undefined): FeedTopic | null {
  switch ((id ?? "").trim()) {
    case "1": return "film";
    case "2": case "15": case "22": case "26": return "lifestyle";
    case "10": return "music";
    case "17": return "sports";
    case "19": return "travel";
    case "20": return "gaming";
    case "23": return "comedy";
    case "24": return "entertainment";
    case "25": return "politics";
    case "27": return "education";
    case "28": return "science";
    case "29": return "society";
    default: return null;
  }
}

/** YouTubeService.safeVideos: YouTube rated the video age-restricted. */
export function isAgeRestricted(item: YTVideoItem): boolean {
  return item.contentDetails?.contentRating?.ytRating === CONFIG.youtube.ageRestrictedRating;
}

// MARK: - Region restriction (0026, unavailable videos)

const COUNTRY_CODE = /^[A-Z]{2}$/;

/** Upper-cased, de-duplicated, sorted ISO 3166-1 alpha-2 codes; anything else dropped. */
function countryList(raw: unknown): string[] {
  if (!Array.isArray(raw)) return [];
  const codes = raw.filter((c): c is string => typeof c === "string").map((c) => c.trim().toUpperCase());
  return [...new Set(codes.filter((c) => COUNTRY_CODE.test(c)))].sort();
}

/**
 * `contentDetails.regionRestriction` as the pool's columns: `region_allowed` (the only
 * countries it plays in) and `region_blocked` (countries it does not play in), each
 * null when YouTube sets no such list. An `allowed` list YouTube sends EMPTY means
 * "nowhere" and stays an empty array (never null), so it is never read as unrestricted.
 */
export function regionColumns(item: YTVideoItem): { region_allowed: string[] | null; region_blocked: string[] | null } {
  const r = item.contentDetails?.regionRestriction;
  const allowed = r && Array.isArray(r.allowed) ? countryList(r.allowed) : null;
  const blocked = r && Array.isArray(r.blocked) ? countryList(r.blocked) : null;
  return { region_allowed: allowed, region_blocked: blocked && blocked.length > 0 ? blocked : null };
}

/** An allow-list with no country: the video plays nowhere. */
export function isBlockedEverywhere(item: YTVideoItem): boolean {
  return regionColumns(item).region_allowed?.length === 0;
}

export interface AdmitContext {
  /** Feed language code ("fr"). */
  language: string;
  /** Where the video came from. */
  source: VideoSource;
  /** Query-bank id, chart category or channel id, for the record. */
  sourceRef: string | null;
  /** Topic to use when the category maps to none (the query's or chart's topic). */
  fallbackTopic: FeedTopic | null;
  /** Channel ids approved with the feed language (unknown audio counts as target). */
  approvedTargetChannels: ReadonlySet<string>;
  /** Channel ids the owner rejected (their videos never enter). */
  rejectedChannels: ReadonlySet<string>;
  /** When the metadata was fetched (ISO). */
  now: string;
  /** Admission switches and bands. */
  admitUncertainAudioClips: boolean;
  durations: typeof CONFIG.durations;
  descriptionMaxChars: number;
}

export type Admission =
  | { ok: true; row: VideoRow; requiresTargetTranscript: boolean }
  | { ok: false; id: string | null; reason: RejectReason };

/** Whether a fetched video enters the pool, and its row when it does. */
export function admit(item: YTVideoItem, ctx: AdmitContext): Admission {
  const id = isValidVideoId(item.id) ? item.id : null;
  if (!id || !item.snippet) return { ok: false, id, reason: "invalid_id" };
  const channelId = item.snippet.channelId ?? null;
  if (channelId && ctx.rejectedChannels.has(channelId)) return { ok: false, id, reason: "channel_rejected" };
  if (item.status?.embeddable !== true) return { ok: false, id, reason: "not_embeddable" };
  const privacy = item.status.privacyStatus;
  if (privacy !== "public") return { ok: false, id, reason: "not_public" };
  if (isAgeRestricted(item)) return { ok: false, id, reason: "age_restricted" };
  // AS-7 Y9 (YouTube Developer Policies III.E.4.j): made-for-kids videos never enter the pool, at ingest or in live search.
  if (item.status?.madeForKids === true) return { ok: false, id, reason: "made_for_kids" };
  if (isBlockedEverywhere(item)) return { ok: false, id, reason: "blocked_everywhere" };
  const live = item.snippet.liveBroadcastContent;
  const duration = isoDurationSeconds(item.contentDetails?.duration);
  if (duration <= 0 || (live !== undefined && live !== "none")) return { ok: false, id, reason: "live_or_no_duration" };

  let audio = audioMatch(item, ctx.language);
  if (audio === "unknown" && channelId && ctx.approvedTargetChannels.has(channelId)) audio = "target";

  const d = ctx.durations;
  let kind: PoolKind;
  let requiresTargetTranscript = false;
  if (duration <= d.shortMaxSeconds) {
    if (audio !== "target") return { ok: false, id, reason: "short_not_target_audio" };
    kind = "short";
  } else if (duration >= d.clipSourceMinSeconds) {
    if (duration > d.clipSourceMaxSeconds) return { ok: false, id, reason: "too_long" };
    if (audio !== "target") {
      if (!ctx.admitUncertainAudioClips) return { ok: false, id, reason: "uncertain_audio_not_admitted" };
      requiresTargetTranscript = true;
    }
    kind = "clip";
  } else {
    return { ok: false, id, reason: "between_bands" };
  }

  const s = item.snippet;
  const categoryId = s.categoryId ?? null;
  const thumb = s.thumbnails?.medium?.url ?? s.thumbnails?.high?.url ?? s.thumbnails?.default?.url ??
    `https://img.youtube.com/vi/${id}/mqdefault.jpg`;
  const views = Number(item.statistics?.viewCount);
  const row: VideoRow = {
    id,
    channel_id: channelId,
    channel_title: s.channelTitle ?? null,
    title: (s.title ?? "").trim() || "Untitled",
    description: s.description ? s.description.slice(0, ctx.descriptionMaxChars) : null,
    language: ctx.language,
    default_language: s.defaultLanguage ?? null,
    default_audio_language: s.defaultAudioLanguage ?? null,
    audio_match: audio,
    duration_seconds: duration,
    is_short: kind === "short",
    kind,
    category_id: categoryId,
    topic: topicForCategory(categoryId) ?? ctx.fallbackTopic ?? "entertainment",
    topic_categories: item.topicDetails?.topicCategories ?? [],
    thumbnail_url: thumb,
    published_at: s.publishedAt ?? null,
    view_count: Number.isFinite(views) ? views : null,
    is_embeddable: true,
    privacy_status: privacy,
    is_age_restricted: false,
    made_for_kids: item.status?.madeForKids ?? null,
    ...regionColumns(item),
    source: ctx.source,
    source_ref: ctx.sourceRef,
    metadata_refreshed_at: ctx.now,
  };
  return { ok: true, row, requiresTargetTranscript };
}

/**
 * Whether a stored video is still allowed after a refresh fetch: still
 * returned, public, embeddable, not age-restricted. (Duration and language do
 * not change in practice and are not re-judged.)
 */
export function stillAllowed(item: YTVideoItem | undefined): { ok: true } | { ok: false; reason: RejectReason | "incomplete_status" } {
  if (!item) return { ok: false, reason: "gone" };
  if (item.status?.embeddable === false) return { ok: false, reason: "not_embeddable" };
  const privacy = item.status?.privacyStatus;
  if (privacy !== undefined && privacy !== "public") return { ok: false, reason: "not_public" };
  if (isAgeRestricted(item)) return { ok: false, reason: "age_restricted" };
  if (item.status?.madeForKids === true) return { ok: false, reason: "made_for_kids" }; // AS-7 Y9: dropped at the refresh
  if (isBlockedEverywhere(item)) return { ok: false, reason: "blocked_everywhere" };
  // Incomplete metadata cannot renew eligibility. Keep it out of the delete batch so it can be retried.
  if (!item.snippet || item.status?.embeddable !== true || privacy !== "public") {
    return { ok: false, reason: "incomplete_status" };
  }
  return { ok: true };
}

/** The metadata columns a refresh rewrites for a video YouTube still serves (apply_video_refresh). */
export function refreshColumns(item: YTVideoItem, now: string, descriptionMaxChars: number) {
  const s = item.snippet ?? {};
  const views = Number(item.statistics?.viewCount);
  return {
    id: item.id!,
    channel_title: s.channelTitle ?? null,
    title: (s.title ?? "").trim() || "Untitled",
    description: s.description ? s.description.slice(0, descriptionMaxChars) : null,
    thumbnail_url: s.thumbnails?.medium?.url ?? s.thumbnails?.high?.url ?? s.thumbnails?.default?.url ?? null,
    view_count: Number.isFinite(views) ? views : null,
    is_embeddable: item.status?.embeddable !== false,
    privacy_status: item.status?.privacyStatus ?? null,
    made_for_kids: item.status?.madeForKids ?? null,
    ...regionColumns(item),
    metadata_refreshed_at: now,
  };
}

/** A discovered channel, as a `public.channels` row proposed for review. */
export function channelRow(item: YTChannelItem, language: string, discoveredVia: VideoSource | "owner", now: string) {
  const num = (v: string | undefined) => (v !== undefined && Number.isFinite(Number(v)) ? Number(v) : null);
  return {
    id: item.id!,
    title: item.snippet?.title ?? null,
    description: item.snippet?.description?.slice(0, 2_000) ?? null,
    custom_url: item.snippet?.customUrl ?? null,
    country: item.snippet?.country ?? null,
    default_language: item.snippet?.defaultLanguage ?? null,
    language,
    subscriber_count: item.statistics?.hiddenSubscriberCount ? null : num(item.statistics?.subscriberCount),
    video_count: num(item.statistics?.videoCount),
    view_count: num(item.statistics?.viewCount),
    uploads_playlist_id: item.contentDetails?.relatedPlaylists?.uploads ?? null,
    discovered_via: discoveredVia,
    metadata_refreshed_at: now,
  };
}

/** The uploads playlist of a channel id: "UC…" → "UU…" (YouTube's documented convention). */
export function uploadsPlaylistFor(channelId: string): string | null {
  return isValidChannelId(channelId) ? "UU" + channelId.slice(2) : null;
}

/** Split ids into list-call batches. */
export function batches<T>(items: T[], size: number = CONFIG.quota.listBatchSize): T[][] {
  const out: T[][] = [];
  for (let i = 0; i < items.length; i += size) out.push(items.slice(i, i + size));
  return out;
}

// MARK: - Request parameters (pure, tested)

export function chartParams(categoryId: string | null, regionCode: string, maxResults: number, pageToken?: string | null) {
  const p: Record<string, string> = {
    part: CONFIG.youtube.videoParts,
    chart: "mostPopular",
    regionCode,
    maxResults: String(maxResults),
  };
  if (categoryId) p.videoCategoryId = categoryId;
  if (pageToken) p.pageToken = pageToken;
  return p;
}

export interface SearchSpec {
  q: string;
  regionCode: string;
  relevanceLanguage: string;
  safeSearch: "strict" | "moderate";
  maxResults: number;
  videoDuration?: "any" | "short" | "medium" | "long" | null;
}

/** search.list parameters: always type=video, the safe-search level and the relevance language. */
export function searchParams(spec: SearchSpec) {
  const p: Record<string, string> = {
    part: "id",
    type: "video",
    q: spec.q,
    maxResults: String(spec.maxResults),
    regionCode: spec.regionCode,
    relevanceLanguage: spec.relevanceLanguage,
    // YouTubeService.safeSearch: anything but "moderate" reads as strict.
    safeSearch: spec.safeSearch === "moderate" ? "moderate" : "strict",
    videoEmbeddable: "true",
  };
  if (spec.videoDuration && spec.videoDuration !== "any") p.videoDuration = spec.videoDuration;
  return p;
}

// MARK: - Transport

export interface YouTubeClient {
  key: string;
  timeoutMs: number;
  fetchFn?: typeof fetch;
}

export type YTResult<T> = { ok: true; value: T } | { ok: false; status: number; reason: string; quotaExceeded: boolean };

async function ytGet<T>(client: YouTubeClient, path: string, params: Record<string, string>): Promise<YTResult<T>> {
  const url = new URL(`${CONFIG.youtube.baseUrl}/${path}`);
  for (const [k, v] of Object.entries(params)) url.searchParams.set(k, v);
  const doFetch = client.fetchFn ?? fetch;
  try {
    const res = await doFetch(url, {
      headers: { "x-goog-api-key": client.key, accept: "application/json" },
      signal: AbortSignal.timeout(client.timeoutMs),
    });
    if (!res.ok) {
      let reason = `http_${res.status}`;
      try {
        const body = await res.json();
        reason = body?.error?.errors?.[0]?.reason ?? reason;
      } catch { /* not JSON */ }
      const quotaExceeded = res.status === 403 && /quota|rateLimit/i.test(reason);
      return { ok: false, status: res.status, reason, quotaExceeded };
    }
    return { ok: true, value: (await res.json()) as T };
  } catch (e) {
    return { ok: false, status: 0, reason: e instanceof Error ? e.name : "network", quotaExceeded: false };
  }
}

interface ListResponse<T> {
  items?: T[];
  nextPageToken?: string;
}

/** One trending-chart page (1 unit); items carry every part the rules read. */
export function chartPage(client: YouTubeClient, categoryId: string | null, regionCode: string, maxResults: number, pageToken?: string | null) {
  return ytGet<ListResponse<YTVideoItem>>(client, "videos", chartParams(categoryId, regionCode, maxResults, pageToken));
}

/** Details for up to 50 ids (1 unit). */
export function videosByIds(client: YouTubeClient, ids: string[]) {
  return ytGet<ListResponse<YTVideoItem>>(client, "videos", { part: CONFIG.youtube.videoParts, id: ids.join(","), maxResults: "50" });
}

/** Details for up to 50 channels (1 unit). */
export function channelsByIds(client: YouTubeClient, ids: string[]) {
  return ytGet<ListResponse<YTChannelItem>>(client, "channels", { part: CONFIG.youtube.channelParts, id: ids.join(","), maxResults: "50" });
}

interface PlaylistItem {
  contentDetails?: { videoId?: string; videoPublishedAt?: string };
}

/** The newest uploads of a playlist (1 unit): video ids, newest first. */
export async function playlistVideoIds(client: YouTubeClient, playlistId: string, maxResults: number): Promise<YTResult<{ ids: string[]; newest: string | null }>> {
  const r = await ytGet<ListResponse<PlaylistItem>>(client, "playlistItems", {
    part: "contentDetails",
    playlistId,
    maxResults: String(maxResults),
  });
  if (!r.ok) return r;
  const items = r.value.items ?? [];
  const ids = items.map((i) => i.contentDetails?.videoId).filter(isValidVideoId);
  const dates = items.map((i) => i.contentDetails?.videoPublishedAt).filter((d): d is string => !!d).sort();
  return { ok: true, value: { ids, newest: dates.length ? dates[dates.length - 1] : null } };
}

interface SearchItem {
  id?: { videoId?: string };
}

/** search.list (100 units): the hits' video ids, in YouTube's order. */
export async function searchVideoIds(client: YouTubeClient, spec: SearchSpec): Promise<YTResult<string[]>> {
  const r = await ytGet<ListResponse<SearchItem>>(client, "search", searchParams(spec));
  if (!r.ok) return r;
  return { ok: true, value: (r.value.items ?? []).map((i) => i.id?.videoId).filter(isValidVideoId) };
}

/** Wave 5 (source pages): one page of a playlist (1 unit), with the token of the next page. */
export async function playlistPage(
  client: YouTubeClient, playlistId: string, pageToken: string | null, maxResults: number,
): Promise<YTResult<{ ids: string[]; next: string | null }>> {
  const params: Record<string, string> = { part: "contentDetails", playlistId, maxResults: String(Math.min(50, Math.max(1, maxResults))) };
  if (pageToken) params.pageToken = pageToken;
  const r = await ytGet<ListResponse<PlaylistItem>>(client, "playlistItems", params);
  if (!r.ok) return r;
  const ids = (r.value.items ?? []).map((i) => i.contentDetails?.videoId).filter(isValidVideoId);
  return { ok: true, value: { ids, next: r.value.nextPageToken ?? null } };
}
