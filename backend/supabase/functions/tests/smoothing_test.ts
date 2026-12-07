// FE-3: empirical-Bayes smoothing of engagement rates and the trending score.

import { assert, assertAlmostEquals, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { itemPriors, kindPrior, smoothedRate, smoothedRates, trendingScore } from "../_shared/smoothing.ts";
import type { EngagementCounts } from "../_shared/smoothing.ts";

const cfg = CONFIG.stats;
const K = cfg.smoothingK;
const counts = (impressions: number, completions: number, over: Partial<EngagementCounts> = {}): EngagementCounts => ({
  impressions, completions, fastSkips: 0, likes: 0, saves: 0, shares: 0, notInterested: 0, ...over,
});

Deno.test("the formula: (s + k·prior)/(n + k)", () => {
  assertAlmostEquals(smoothedRate(6, 10, 0.3, 20), (6 + 20 * 0.3) / 30, 1e-12);
  assertEquals(smoothedRate(0, 0, 0.35, K), 0.35, "no data gives the prior");
  assertAlmostEquals(smoothedRate(800_000, 1_000_000, 0.35, K), 0.8, 1e-4, "lots of data gives the observed rate");
  assertEquals(smoothedRate(3, 4, 0.5, 0), 0.75, "k = 0 is the raw rate");
});

Deno.test("bad counts are tamed: negatives, NaN, more successes than trials, priors outside 0…1", () => {
  assertEquals(smoothedRate(-5, -2, 0.4, K), 0.4);
  assertEquals(smoothedRate(Number.NaN, 10, 0.4, K), (0 + K * 0.4) / (10 + K));
  assertEquals(smoothedRate(50, 10, 0.4, 0), 1, "successes never exceed trials");
  assertEquals(smoothedRate(0, 0, 7, K), 1);
  assertEquals(smoothedRate(0, 0, Number.POSITIVE_INFINITY, K), 0);
});

Deno.test("an item is smoothed toward its channel, the channel toward the kind default", () => {
  const base = kindPrior("clip", cfg);
  assertEquals(itemPriors(null, null, "clip", cfg), { ...base, n: 0 }, "nothing known: the kind default");
  const channel = counts(1_000, 700);
  const fromChannel = itemPriors(null, channel, "clip", cfg);
  assertAlmostEquals(fromChannel.complete, smoothedRate(700, 1_000, base.complete, K), 1e-12);
  const item = counts(5, 5);
  const p = itemPriors(item, channel, "clip", cfg);
  assertAlmostEquals(p.complete, smoothedRate(5, 5, fromChannel.complete, K), 1e-12);
  assertEquals(p.n, 5);
  assert(p.complete < 1 && p.complete > fromChannel.complete, "5 of 5 moves it up, but not to 1");
  const noChannel = itemPriors(item, null, "short", cfg);
  assertAlmostEquals(noChannel.complete, smoothedRate(5, 5, cfg.kindPriors.short.complete, K), 1e-12);
});

Deno.test("every rate is smoothed, each toward its own prior", () => {
  const r = smoothedRates(counts(40, 10, { likes: 4, saves: 2, shares: 1, fastSkips: 20, notInterested: 1 }), kindPrior("news", cfg), K);
  const prior = cfg.kindPriors.news;
  assertAlmostEquals(r.like, (4 + K * prior.like) / 60, 1e-12);
  assertAlmostEquals(r.fastSkip, (20 + K * prior.fastSkip) / 60, 1e-12);
  assertAlmostEquals(r.notInterested, (1 + K * prior.notInterested) / 60, 1e-12);
  assertEquals(kindPrior("podcast", cfg), cfg.kindPriors.clip, "an unknown kind takes the clip default");
});

Deno.test("trending: completion + 2·share + 1.5·save, and luck cannot top the chart", () => {
  const w = cfg.trendingWeights;
  const popular = counts(2_000, 1_400, { shares: 100, saves: 120 });
  const r = smoothedRates(popular, kindPrior("short", cfg), K);
  assertAlmostEquals(trendingScore(popular, "short", cfg), w.completion * r.complete + w.share * r.share + w.save * r.save, 1e-12);
  const lucky = counts(2, 2, { shares: 2, saves: 2 });
  assert(trendingScore(popular, "short", cfg) > trendingScore(lucky, "short", cfg), "2 of 2 is mostly prior");
});
