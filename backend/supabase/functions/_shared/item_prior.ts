// item_prior.ts — content-derived priors (engine v3 backlog item 2; design §2.3 C2), the pure half.
//
// With no users, `item_stats` is empty and every item of a kind starts from the same completion
// rate, so the server's orders (trending, fresh, interest, the starter set) cannot tell a good item
// from a poor one. A content-derived prior gives each item its own starting rate from what is known
// about the CONTENT, before anyone has watched it:
//
//   logit(prior) = logit(kind default) + youtube + curation + judge        (each term capped, then the sum)
//
// - `youtube` (owner decision D3): the video's age-adjusted views and its likes per view, each against
//   the MEDIAN OF ITS OWN CHANNEL's pool videos. Nothing is compared across channels, so a large channel
//   gains nothing over a small one; a channel with too few videos to have a median contributes 0.
// - `curation`: what Okiri already decided about the item (approved channel, learner-friendly, starter set).
// - `judge`: a learner-appeal score for Okiri's own items, when one exists.
//
// The prior enters every rate as `pseudoImpressions` impressions at that rate (design: 12, against the
// smoothing's k = 20), so real impressions take over by themselves: `withContentPrior` below for the
// wire `priors`, and the same arithmetic in `feed_candidates_v2` (migration 0072) for the server's orders.
//
// Only the derived number is stored (`item_prior`, 0072). The like count is never stored: `likeRatio`
// turns it into likes per view when YouTube's answer is in hand, and that ratio lives on the video row,
// on the same 30-day refresh clock as every other YouTube field.
//
// No learner data is read here: every input describes an item.

import { ENGINE_V3_CONFIG } from "./config.ts";
import type { FeedItemPriors } from "./feed_v2_contract.ts";
import { kindPrior, smoothedRates } from "./smoothing.ts";
import type { EngagementCounts, KindPrior, SmoothingConfig } from "./smoothing.ts";

/** Widens `as const` literals so tests may pass other values of the same shape. */
type Widened<T> = T extends number ? number : T extends string ? string : T extends boolean ? boolean
  : { readonly [K in keyof T]: Widened<T[K]> };
export type ItemPriorConfig = Widened<typeof ENGINE_V3_CONFIG.itemPrior>;

const finite = (x: unknown): x is number => typeof x === "number" && Number.isFinite(x);
const clamp = (x: number, lo: number, hi: number) => Math.min(hi, Math.max(lo, x));
const logit = (p: number) => Math.log(p / (1 - p));
const sigmoid = (x: number) => 1 / (1 + Math.exp(-x));
const round = (x: number, places: number) => Math.round(x * 10 ** places) / 10 ** places;

/** What is known about one item's content when its prior is computed. */
export interface PriorInputs {
  /** short, clip, news… (the kind default is the starting point). */
  kind: string;
  /** The video's age-adjusted popularity (`agePopularity`), null without a view count or a publish date. */
  popularity: number | null;
  /** The median of the same over the channel's pool videos, and how many videos it was taken over. */
  channelMedianPopularity: number | null;
  channelVideos: number;
  /** Likes per view (`likeRatio`), null when YouTube hides the likes or the views are too few. */
  likeRatio: number | null;
  channelMedianLikeRatio: number | null;
  channelLikeVideos: number;
  approvedChannel: boolean;
  learnerFriendly: boolean;
  starter: boolean;
  /** A judge's learner-appeal score for Okiri's own items, 0…1; null when the item was not judged. */
  appeal: number | null;
}

/** The terms of one prior, in logit units, and the rate they give. Derived numbers only. */
export interface ContentPrior {
  prior: number;
  terms: { youtube: number; curation: number; judge: number };
}

/**
 * Likes per view from YouTube's own numbers, or null: hidden or missing likes, or fewer than
 * `minViewsForLikes` views. Four decimals; never above 1. The like count itself is not kept.
 */
export function likeRatio(
  viewCount: unknown,
  likeCount: unknown,
  cfg: Pick<ItemPriorConfig["youtube"], "minViewsForLikes"> = ENGINE_V3_CONFIG.itemPrior.youtube,
): number | null {
  const views = typeof viewCount === "string" && viewCount.trim() !== "" ? Number(viewCount) : viewCount;
  const likes = typeof likeCount === "string" && likeCount.trim() !== "" ? Number(likeCount) : likeCount;
  if (!finite(views) || !finite(likes) || likes < 0 || views < Math.max(1, cfg.minViewsForLikes)) return null;
  return round(clamp(likes / views, 0, 1), 4);
}

/**
 * ln(views + 1) − ageExponent · ln(ageDays + 1): views with the usual growth by age taken out, so a
 * week-old video and a year-old one of the same channel can be compared. The SQL function
 * `item_prior_queue` (0072) computes the same expression for the video and for its channel's median.
 */
export function agePopularity(
  views: number | null,
  ageDays: number | null,
  cfg: Pick<ItemPriorConfig["youtube"], "ageExponent"> = ENGINE_V3_CONFIG.itemPrior.youtube,
): number | null {
  if (!finite(views) || !finite(ageDays) || views < 0) return null;
  return Math.log(views + 1) - cfg.ageExponent * Math.log(Math.max(0, ageDays) + 1);
}

/** The YouTube-statistics term: views and likes against the item's own channel, capped (D3). */
export function youtubeTerm(inputs: PriorInputs, cfg: ItemPriorConfig = ENGINE_V3_CONFIG.itemPrior): number {
  const y = cfg.youtube;
  let term = 0;
  if (finite(inputs.popularity) && finite(inputs.channelMedianPopularity) && inputs.channelVideos >= y.minChannelVideos) {
    term += y.viewsWeight * Math.tanh((inputs.popularity - inputs.channelMedianPopularity) / y.viewsScale);
  }
  if (
    finite(inputs.likeRatio) && finite(inputs.channelMedianLikeRatio) && inputs.channelLikeVideos >= y.minChannelVideos &&
    inputs.channelMedianLikeRatio > 0
  ) {
    // A log ratio, with a small floor so a video with no likes at all is low but finite.
    const floor = 1e-4;
    term += y.likesWeight * Math.tanh(Math.log((inputs.likeRatio + floor) / (inputs.channelMedianLikeRatio + floor)) / y.likesScale);
  }
  return clamp(term, -y.cap, y.cap);
}

/** What Okiri already decided about the item. */
export function curationTerm(inputs: PriorInputs, cfg: ItemPriorConfig = ENGINE_V3_CONFIG.itemPrior): number {
  const c = cfg.curation;
  return (inputs.approvedChannel ? c.approvedChannel : 0) + (inputs.learnerFriendly ? c.learnerFriendly : 0) + (inputs.starter ? c.starter : 0);
}

/** A judge's appeal score, 0.5 neutral, −judgeWeight at 0 and +judgeWeight at 1. */
export function judgeTerm(appeal: number | null, cfg: ItemPriorConfig = ENGINE_V3_CONFIG.itemPrior): number {
  return finite(appeal) ? cfg.judgeWeight * (2 * clamp(appeal, 0, 1) - 1) : 0;
}

/** The item's content-derived completion prior and the terms behind it. */
export function contentPrior(
  inputs: PriorInputs,
  smoothing: Pick<SmoothingConfig, "kindPriors"> & Partial<SmoothingConfig>,
  cfg: ItemPriorConfig = ENGINE_V3_CONFIG.itemPrior,
): ContentPrior {
  const base = clamp(kindPrior(inputs.kind, smoothing as SmoothingConfig).complete, cfg.minPrior, cfg.maxPrior);
  const terms = {
    youtube: round(youtubeTerm(inputs, cfg), 4),
    curation: round(curationTerm(inputs, cfg), 4),
    judge: round(judgeTerm(inputs.appeal, cfg), 4),
  };
  const shift = clamp(terms.youtube + terms.curation + terms.judge, -cfg.totalCap, cfg.totalCap);
  return { prior: round(clamp(sigmoid(logit(base) + shift), cfg.minPrior, cfg.maxPrior), 4), terms };
}

// ---------------------------------------------------------------------------
// The prior as pseudo-impressions

/**
 * A rate with the content prior counted in: `(s + m·prior + k·population) / (n + m + k)`. This is
 * the server's ordering rate (the SQL in 0072 is the same expression) and, with k = 20, the rate the
 * device reaches after its own shrinkage of the wire value below.
 */
export function rateWithPrior(successes: number, trials: number, prior: number | null, m: number, population: number, k: number): number {
  const n = Math.max(0, finite(trials) ? trials : 0);
  const s = clamp(finite(successes) ? successes : 0, 0, n);
  const mm = finite(prior) && m > 0 ? m : 0;
  const kk = Math.max(0, k);
  const p = finite(prior) ? clamp(prior, 0, 1) : 0;
  if (n + mm + kk === 0) return clamp(population, 0, 1);
  return clamp((s + mm * p + kk * clamp(population, 0, 1)) / (n + mm + kk), 0, 1);
}

/**
 * The wire `priors` of an item that has a content prior. The device shrinks the server's rate
 * toward its own kind default with weight n / (n + 20) (`FeedScorer.priors`), so the wire carries
 * the item's evidence WITHOUT the population pseudo-count: `m` impressions at the content prior, the
 * item's real counts, and the channel's rate with as much weight as the channel has evidence
 * (none at launch). `n` is the real impressions plus `m`. With no content prior (or m = 0) the
 * existing rule (`smoothing.itemPriors`) is unchanged.
 */
export function withContentPrior(
  item: EngagementCounts | null,
  channel: EngagementCounts | null,
  kind: string,
  cfg: SmoothingConfig,
  prior: number | null,
  m: number,
): FeedItemPriors | null {
  if (!finite(prior) || !(m > 0)) return null;
  const base: KindPrior = kindPrior(kind, cfg);
  const k = cfg.smoothingK;
  const nCh = Math.max(0, finite(channel?.impressions) ? channel!.impressions : 0);
  const chRates = channel ? smoothedRates(channel, base, k) : base;
  const kCh = nCh > 0 && k > 0 ? k * nCh / (nCh + k) : 0;
  const n = Math.max(0, finite(item?.impressions) ? item!.impressions : 0);
  const rate = (successes: number | undefined, pseudoRate: number, channelRate: number) => {
    const s = clamp(finite(successes) ? successes : 0, 0, n);
    return clamp((s + m * clamp(pseudoRate, 0, 1) + kCh * channelRate) / (n + m + kCh), 0, 1);
  };
  return {
    complete: rate(item?.completions, prior, chRates.complete),
    like: rate(item?.likes, base.like, chRates.like),
    save: rate(item?.saves, base.save, chRates.save),
    share: rate(item?.shares, base.share, chRates.share),
    fastSkip: rate(item?.fastSkips, base.fastSkip, chRates.fastSkip),
    notInterested: rate(item?.notInterested, base.notInterested, chRates.notInterested),
    n: Math.floor(n + m),
  };
}

// ---------------------------------------------------------------------------
// Rows (the queue the SQL returns, the rows it stores)

/** One row of `item_prior_queue` (0072): a pool video whose prior is due, with its channel's medians. */
export interface PriorQueueRow {
  id: string;
  kind: string;
  language: string;
  popularity: number | null;
  like_ratio: number | null;
  channel_videos: number | null;
  channel_median_popularity: number | null;
  channel_like_videos: number | null;
  channel_median_like_ratio: number | null;
  approved_channel: boolean | null;
  learner_friendly: boolean | null;
  starter: boolean | null;
}

/** One row of `upsert_item_priors` (0072). `terms` holds derived logit terms, never a count. */
export interface ItemPriorRow {
  item_id: string;
  language: string;
  kind: string;
  prior_complete: number;
  terms: ContentPrior["terms"];
  version: number;
}

/** The stored prior of a queued pool video. */
export function priorRowForVideo(
  row: PriorQueueRow,
  smoothing: Pick<SmoothingConfig, "kindPriors"> & Partial<SmoothingConfig>,
  cfg: ItemPriorConfig = ENGINE_V3_CONFIG.itemPrior,
): ItemPriorRow {
  const num = (x: unknown) => (finite(x) ? x : typeof x === "string" && x.trim() !== "" && Number.isFinite(Number(x)) ? Number(x) : null);
  const p = contentPrior({
    kind: row.kind,
    popularity: num(row.popularity),
    channelMedianPopularity: num(row.channel_median_popularity),
    channelVideos: num(row.channel_videos) ?? 0,
    likeRatio: num(row.like_ratio),
    channelMedianLikeRatio: num(row.channel_median_like_ratio),
    channelLikeVideos: num(row.channel_like_videos) ?? 0,
    approvedChannel: row.approved_channel === true,
    learnerFriendly: row.learner_friendly === true,
    starter: row.starter === true,
    appeal: null,
  }, smoothing, cfg);
  return { item_id: `yt:${row.id}`, language: row.language, kind: row.kind, prior_complete: p.prior, terms: p.terms, version: cfg.version };
}

/** `[{id, like_ratio}]` for `record_video_like_ratios` (0072), from YouTube's `videos.list` items. */
export function likeRatioRows(
  items: ReadonlyArray<{ id?: string; statistics?: { viewCount?: string; likeCount?: string } }>,
  cfg: Pick<ItemPriorConfig["youtube"], "minViewsForLikes"> = ENGINE_V3_CONFIG.itemPrior.youtube,
): Array<{ id: string; like_ratio: number | null }> {
  const out: Array<{ id: string; like_ratio: number | null }> = [];
  for (const it of items) {
    if (typeof it.id !== "string" || it.id === "") continue;
    out.push({ id: it.id, like_ratio: likeRatio(it.statistics?.viewCount, it.statistics?.likeCount, cfg) });
  }
  return out;
}
