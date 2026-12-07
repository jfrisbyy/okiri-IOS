// smoothing.ts — empirical-Bayes engagement rates for candidates (FE-3, pure).
//
// An item's raw rate (completions / impressions) is noise until it has been
// shown many times, so every rate the server sends (`priors` on a v2 feed item,
// build plan §2.3) and every trending score is smoothed toward a prior:
//
//     rate = (s + k·prior) / (n + k)
//
// with k = CONFIG.stats.smoothingK. No data gives the prior; lots of data gives
// the observed rate. The prior is hierarchical: an item is smoothed toward its
// CHANNEL's rate, and the channel's rate toward the kind's population default
// (CONFIG.stats.kindPriors). Everything here is per (language, learner band):
// the caller passes the counts of that cell (item_stats / channel_stats rows).
//
// Aggregates across learners only, never per user (§2.12).

import type { FeedItemPriors } from "./feed_v2_contract.ts";

/** The engagement counts of one item or channel in one (language, band) cell. */
export interface EngagementCounts {
  impressions: number;
  completions: number;
  fastSkips: number;
  likes: number;
  saves: number;
  shares: number;
  notInterested: number;
}

/** Population rates an item starts from (one kind). */
export interface KindPrior {
  complete: number;
  like: number;
  save: number;
  share: number;
  fastSkip: number;
  notInterested: number;
}

/** The smoothing knobs (CONFIG.stats). */
export interface SmoothingConfig {
  smoothingK: number;
  kindPriors: Record<string, KindPrior>;
  trendingWeights: { completion: number; share: number; save: number };
}

const clamp01 = (x: number) => Math.min(1, Math.max(0, x));
const finiteOr = (x: number, fallback: number) => (Number.isFinite(x) ? x : fallback);

/**
 * `(s + k·prior)/(n + k)`, clamped to 0…1. Negative or non-finite counts count
 * as none; successes never exceed trials; k ≤ 0 means "no smoothing" (the raw
 * rate, or the prior with no trials).
 */
export function smoothedRate(successes: number, trials: number, prior: number, k: number): number {
  const p = clamp01(finiteOr(prior, 0));
  const n = Math.max(0, finiteOr(trials, 0));
  const s = Math.min(n, Math.max(0, finiteOr(successes, 0)));
  const kk = Math.max(0, finiteOr(k, 0));
  if (n + kk === 0) return p;
  return clamp01((s + kk * p) / (n + kk));
}

/** The kind's population prior; an unknown kind takes the clip default, else zeros. */
export function kindPrior(kind: string, cfg: SmoothingConfig): KindPrior {
  return cfg.kindPriors[kind] ?? cfg.kindPriors.clip ??
    { complete: 0, like: 0, save: 0, share: 0, fastSkip: 0, notInterested: 0 };
}

/** Every rate of one set of counts smoothed toward `prior`. */
export function smoothedRates(counts: EngagementCounts, prior: KindPrior, k: number): KindPrior {
  const n = counts.impressions;
  return {
    complete: smoothedRate(counts.completions, n, prior.complete, k),
    like: smoothedRate(counts.likes, n, prior.like, k),
    save: smoothedRate(counts.saves, n, prior.save, k),
    share: smoothedRate(counts.shares, n, prior.share, k),
    fastSkip: smoothedRate(counts.fastSkips, n, prior.fastSkip, k),
    notInterested: smoothedRate(counts.notInterested, n, prior.notInterested, k),
  };
}

/**
 * The `priors` a v2 feed item carries for the learner's band: the item's counts
 * smoothed toward its channel's (itself smoothed toward the kind default), else
 * toward the kind default. `n` is the item's own evidence count.
 */
export function itemPriors(
  item: EngagementCounts | null,
  channel: EngagementCounts | null,
  kind: string,
  cfg: SmoothingConfig,
): FeedItemPriors {
  const base = kindPrior(kind, cfg);
  const k = cfg.smoothingK;
  const prior = channel ? smoothedRates(channel, base, k) : base;
  const rates = item ? smoothedRates(item, prior, k) : prior;
  return { ...rates, n: Math.max(0, Math.floor(finiteOr(item?.impressions ?? 0, 0))) };
}

/**
 * The trending score of an item over the trending window (hourly stats summed):
 * smoothed completion + 2·share + 1.5·save (build plan §2.2), each toward the kind
 * default, so an item shown twice cannot top the chart on luck.
 */
export function trendingScore(window: EngagementCounts, kind: string, cfg: SmoothingConfig): number {
  const r = smoothedRates(window, kindPrior(kind, cfg), cfg.smoothingK);
  const w = cfg.trendingWeights;
  return w.completion * r.complete + w.share * r.share + w.save * r.save;
}
