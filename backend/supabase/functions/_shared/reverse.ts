// reverse.ts — wave 5, reverse videos (pass 3 notes, 8 December 2026: "Native-language help: decided",
// "Reverse videos: how they work"). The pure half: which videos are admitted, how big the share of a
// page is, the SQL call's arguments, the wire items and their merge into a response.
//
// A reverse video is familiar content in the learner's NATIVE language (trending charts and searches of
// that language's own region: viral moments, famous scenes, trailers, sports moments, well-known
// creators; never songs) played with TARGET-language subtitles the server made once per video and
// checked (`reverse_subtitles.ts`). The learner sees something they already know and how it would be
// said in the language they learn; every subtitle word taps like any caption; the app shows a small
// "EN → FR" badge and "AI subtitles", and never a native subtitle line.
//
//  • Pool: a reverse video is a `videos` row whose `language` is the NATIVE language and whose
//    `pool_role` is 'reverse' (migration 0030), so one row serves every target language; its subtitles
//    live in `video_ai_subtitles` (video, target, variant). Ordinary target-language pools never see it
//    (they filter on their own language).
//  • Admission: every rule of `youtube.admit` (embeddable, public, not age-restricted, not made for
//    kids, not blocked everywhere, audio tagged in the native language), then the reverse rules here:
//    played whole (≤ REVERSE_CONFIG.maxDurationSeconds), no music category, no song or lyric title,
//    enough views to be familiar.
//  • Feed: `reverse` is a source of its own (`reverse_candidates`, migration 0030), merged after
//    assembly like the official and discover items. Its share of the video slots is the level's
//    (first session ~35%, A1 ~25%, A2 ~15%, B1 ~7.5%, B2+ only through a liked share), or the
//    request's `reverseShare` (the device's per-learner adjustment) inside the configured bounds.
//
// Language-agnostic: native languages come from REVERSE_CONFIG.natives, targets from the request.

import { CEFR_BANDS, CONFIG, REVERSE_CONFIG } from "./config.ts";
import type { CefrBand, ReverseNativeConfig } from "./config.ts";
import { FEED_CONTRACT_VERSION } from "./feed_v2_contract.ts";
import type { CandidateSource, FeedV2Item, FeedV2Request, FeedV2Response } from "./feed_v2_contract.ts";
import type { Quotas } from "./feed_v2_select.ts";
import { itemPriors } from "./smoothing.ts";
import type { SmoothingConfig } from "./smoothing.ts";
import { servedVariants } from "./reverse_captions.ts";
import { admit } from "./youtube.ts";
import type { Admission, AdmitContext } from "./youtube.ts";
import type { FeedTopic, VideoSource, YTVideoItem } from "./types.ts";

/** Widens `as const` literals so tests may pass variants of the same shape. */
type Widened<T> = T extends number ? number : T extends string ? string : T extends boolean ? boolean
  : { readonly [K in keyof T]: Widened<T[K]> };
export type ReverseConfig = Widened<typeof REVERSE_CONFIG>;

const DEFAULT: ReverseConfig = REVERSE_CONFIG;
const round4 = (x: number) => Math.round(x * 1e4) / 1e4;
const clamp = (x: number, lo: number, hi: number) => Math.min(hi, Math.max(lo, x));

/** The reverse source of a native language, or null when it has none. */
export function reverseNative(code: unknown, cfg: ReverseConfig = DEFAULT): ReverseNativeConfig | null {
  if (typeof code !== "string") return null;
  return Object.hasOwn(cfg.natives, code) ? (cfg.natives[code] as ReverseNativeConfig) : null;
}

// ---------------------------------------------------------------------------
// Admission

/** Why a video `admit` accepted is still not a reverse video. */
export type ReverseRejectReason = "music_category" | "song_title" | "too_short" | "too_long" | "too_few_views";

/** The admission context for a native language's reverse source (only native-audio, whole-play videos pass). */
export function reverseAdmitContext(
  native: ReverseNativeConfig,
  source: VideoSource,
  sourceRef: string | null,
  fallbackTopic: FeedTopic | null,
  rejectedChannels: ReadonlySet<string>,
  now: string,
  cfg: ReverseConfig = DEFAULT,
): AdmitContext {
  return {
    language: native.code,
    source,
    sourceRef,
    fallbackTopic,
    // Only an explicit native audio tag counts: no channel list vouches for reverse audio.
    approvedTargetChannels: new Set<string>(),
    rejectedChannels,
    now,
    admitUncertainAudioClips: false,
    // Everything longer than the reverse maximum falls "between bands": reverse videos are played whole.
    // (AdmitContext types the bands as CONFIG's literals; `admit` only compares them as numbers.)
    durations: { shortMaxSeconds: cfg.maxDurationSeconds, clipSourceMinSeconds: Number.MAX_SAFE_INTEGER, clipSourceMaxSeconds: 0 } as unknown as AdmitContext["durations"],
    descriptionMaxChars: CONFIG.ingest.descriptionMaxChars,
  };
}

/** The reverse rules on top of `admit`; null when the video passes. */
export function reverseRejectReason(item: YTVideoItem, durationSeconds: number, native: ReverseNativeConfig, cfg: ReverseConfig = DEFAULT): ReverseRejectReason | null {
  const category = (item.snippet?.categoryId ?? "").trim();
  if (cfg.excludedCategoryIds.includes(category)) return "music_category";
  const title = (item.snippet?.title ?? "").toLowerCase();
  if (native.songTitleMarkers.some((m) => m !== "" && title.includes(m.toLowerCase()))) return "song_title";
  if (durationSeconds < cfg.minDurationSeconds) return "too_short";
  if (durationSeconds > cfg.maxDurationSeconds) return "too_long";
  const views = Number(item.statistics?.viewCount);
  if (!Number.isFinite(views) || views < cfg.minViewCount) return "too_few_views";
  return null;
}

export type ReverseAdmission = Admission | { ok: false; id: string | null; reason: ReverseRejectReason };

/** Whether a fetched video becomes a reverse video of `native`, and its row when it does. */
export function admitReverse(item: YTVideoItem, ctx: AdmitContext, native: ReverseNativeConfig, cfg: ReverseConfig = DEFAULT): ReverseAdmission {
  const a = admit(item, ctx);
  if (!a.ok) return a;
  const reason = reverseRejectReason(item, a.row.duration_seconds, native, cfg);
  if (reason) return { ok: false, id: a.row.id, reason };
  return a;
}

// ---------------------------------------------------------------------------
// Feed: the share and the slots

/** The subtitle variant a level reads: simple up to `simpleUpTo` (A2), natural above. */
export function variantForLevel(level: CefrBand, cfg: ReverseConfig = DEFAULT): string {
  const simple = CEFR_BANDS.indexOf(level) <= CEFR_BANDS.indexOf(cfg.subtitles.simpleUpTo as CefrBand);
  return simple ? cfg.subtitles.variants[0] : cfg.subtitles.variants[cfg.subtitles.variants.length - 1];
}

/** The level's (or first-open stage's) default share of the video slots. */
export function defaultReverseShare(req: Pick<FeedV2Request, "level" | "starter" | "starterStage">, cfg: ReverseConfig = DEFAULT): number {
  if (req.starter) {
    const stages = cfg.feed.starterStageShares;
    const stage = clamp(Number.isInteger(req.starterStage) ? req.starterStage as number : 0, 0, Math.max(0, stages.length - 1));
    return stages[stage] ?? 0;
  }
  return cfg.feed.levelShares[req.level] ?? 0;
}

/**
 * The share this request gets: none without a reverse source for the native language or without
 * Shorts asked for (reverse cards play whole); else the request's `reverseShare` bounded to
 * [0, max(default × maxMultiplier, likedShare at B2+)] and `maxShare`; else the default.
 */
export function reverseShare(req: FeedV2Request, cfg: ReverseConfig = DEFAULT): number {
  if (!reverseNative(req.nativeLanguage, cfg) || !req.kinds.includes("short")) return 0;
  const base = defaultReverseShare(req, cfg);
  const asked = req.reverseShare;
  if (typeof asked !== "number" || !Number.isFinite(asked)) return clamp(base, 0, cfg.feed.maxShare);
  const advanced = CEFR_BANDS.indexOf(req.level) >= CEFR_BANDS.indexOf("B2");
  const ceiling = Math.min(cfg.feed.maxShare, Math.max(base * cfg.feed.maxMultiplier, advanced ? cfg.feed.likedShare : 0));
  return clamp(asked, 0, ceiling);
}

/** Reverse slots of a planned request: the share of its video slots (the page less news and discover). */
export function reverseSlots(req: FeedV2Request, quotas: Quotas, cfg: ReverseConfig = DEFAULT): number {
  const share = reverseShare(req, cfg);
  if (share <= 0) return 0;
  const videoSlots = Math.max(0, req.limit - (quotas.news ?? 0) - (quotas.discover ?? 0));
  return Math.max(0, Math.min(cfg.feed.maxPerResponse, Math.round(videoSlots * share)));
}

// ---------------------------------------------------------------------------
// Feed: the SQL call

/** The single jsonb argument of `reverse_candidates` (migration 0030). */
export interface ReverseParams {
  /** The native language: the reverse videos' `language`. */
  native: string;
  /** The target language: the subtitles' language and the seen list's. */
  language: string;
  variant: string;
  /** The variants a card may be served with: the requested one, then its fallbacks (`servedVariants`). */
  variants: string[];
  userId: string | null;
  exclude: string[];
  blockedCreators: string[];
  seenDays: number;
  metadataDays: number;
  seed: number;
  limit: number;
  country: string | null;
  unplayableMinInstalls: number;
  unplayableDays: number;
  unplayableGlobalCodes: number[];
  unplayableCountryCodes: number[];
}

/** The SQL arguments, or null when the request has no room for reverse cards. */
export function reverseParams(
  req: FeedV2Request,
  quotas: Quotas,
  userId: string | null,
  availability: { country: string | null; unplayableMinInstalls: number; unplayableDays: number; unplayableGlobalCodes: number[]; unplayableCountryCodes: number[] },
  seenDays: number,
  metadataDays: number,
  cfg: ReverseConfig = DEFAULT,
): ReverseParams | null {
  const slots = reverseSlots(req, quotas, cfg);
  const native = reverseNative(req.nativeLanguage, cfg);
  if (slots <= 0 || !native) return null;
  const variant = variantForLevel(req.level, cfg);
  return {
    native: native.code,
    language: req.language,
    variant,
    variants: servedVariants(variant, cfg.subtitles.variants),
    userId,
    exclude: req.exclude.filter((id) => id.startsWith("yt:")).map((id) => id.slice(3)),
    blockedCreators: [...req.blocked.creators],
    seenDays,
    metadataDays,
    seed: req.seed,
    limit: slots * Math.max(1, cfg.feed.overFetch),
    // Only the availability fields (the caller may pass its whole pool parameters).
    country: availability.country,
    unplayableMinInstalls: availability.unplayableMinInstalls,
    unplayableDays: availability.unplayableDays,
    unplayableGlobalCodes: [...availability.unplayableGlobalCodes],
    unplayableCountryCodes: [...availability.unplayableCountryCodes],
  };
}

/** One row of `reverse_candidates`. */
export interface ReverseCandidateRow {
  id: string;
  title: string;
  topic: string;
  channel_id: string | null;
  channel_title: string | null;
  duration_seconds: number;
  thumbnail_url: string | null;
  published_at: string | null;
  source_score: number;
}

const VIDEO_ID = /^[A-Za-z0-9_-]{11}$/;

/**
 * A reverse row as a v2 wire item: a whole-play video card (kind `short`) in the request's target
 * language, its audio NOT in it (`isTargetLanguageAudio: false`) and only playable with target
 * subtitles (`requiresTargetTranscript: true`), from source `reverse`. No level (the app's badge and
 * subtitles carry it), no lexical profile yet.
 */
export function reverseItemV2(row: ReverseCandidateRow, req: FeedV2Request, propensity: number, smoothing: SmoothingConfig = CONFIG.stats): FeedV2Item | null {
  if (!VIDEO_ID.test(row.id) || !(row.duration_seconds > 0)) return null;
  return {
    v: FEED_CONTRACT_VERSION,
    id: `yt:${row.id}`,
    kind: "short",
    language: req.language,
    topic: row.topic || "entertainment",
    topics: [],
    level: null,
    levelIsEstimate: false,
    title: row.title,
    source: { creator: row.channel_title ?? "Unknown channel", platform: "youtube", url: `https://www.youtube.com/watch?v=${row.id}` },
    publishedAt: row.published_at,
    video: {
      videoId: row.id,
      durationSeconds: row.duration_seconds,
      clipStart: null,
      clipEnd: null,
      isShort: true,
      thumbnailUrl: row.thumbnail_url ?? `https://img.youtube.com/vi/${row.id}/mqdefault.jpg`,
      isTargetLanguageAudio: false,
      requiresTargetTranscript: true,
    },
    difficulty: null,
    lex: null,
    priors: itemPriors(null, null, "short", smoothing),
    origin: { source: "reverse", score: Number.isFinite(row.source_score) ? round4(row.source_score) : 0, propensity: round4(propensity) },
    starterBand: null,
    sensitive: false,
    channelId: row.channel_id,
    learnerFriendly: true,
  };
}

/**
 * The response with up to `reverseSlots` reverse cards added (never one already present), spread
 * through the page rather than stacked at its end: the k-th reverse card goes after every
 * `1/share`-th item. When the page is full the last items make room. Propensities and
 * `countsBySource` are recomputed, as `withOfficialItems` does.
 */
export function withReverseItems(response: FeedV2Response, rows: readonly ReverseCandidateRow[], req: FeedV2Request, quotas: Quotas, cfg: ReverseConfig = DEFAULT): FeedV2Response {
  const slots = reverseSlots(req, quotas, cfg);
  if (slots <= 0 || rows.length === 0) return response;
  const present = new Set(response.items.map((i) => i.id));
  const blocked = new Set(req.blocked.creators);
  const picked: FeedV2Item[] = [];
  for (const row of rows) {
    if (picked.length >= slots) break;
    if (row.channel_id && blocked.has(row.channel_id)) continue;
    const item = reverseItemV2(row, req, 0);
    if (!item || present.has(item.id)) continue;
    present.add(item.id);
    picked.push(item);
  }
  if (picked.length === 0) return response;
  const kept = response.items.slice(0, Math.max(0, req.limit - picked.length));
  const total = kept.length + picked.length;
  const step = total / picked.length;
  // Spread: the n-th reverse card at floor(n·step + step/2), strictly increasing because step ≥ 1.
  const at = new Set(picked.map((_, n) => Math.min(total - 1, Math.floor(n * step + step / 2))));
  const items: FeedV2Item[] = [];
  let next = 0, k = 0;
  for (let index = 0; index < total; index++) items.push(at.has(index) || k >= kept.length ? picked[next++] : kept[k++]);
  const counts: Partial<Record<CandidateSource, number>> = {};
  for (const it of items) counts[it.origin.source] = (counts[it.origin.source] ?? 0) + 1;
  return {
    ...response,
    countsBySource: counts,
    items: items.map((it) => ({ ...it, origin: { ...it.origin, propensity: round4((counts[it.origin.source] ?? 0) / items.length) } })),
  };
}
