// Engine v3 item 2: content-derived priors (`_shared/item_prior.ts`, `_shared/item_prior_store.ts`,
// migration 0072). The backend goldens of docs/engine-v3-design.md §5 item 2: the prior is monotone
// in its inputs, and real data outweighs it after 40 impressions.

import { assert, assertAlmostEquals, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG, ENGINE_V3_CONFIG } from "../_shared/config.ts";
import {
  agePopularity, contentPrior, curationTerm, judgeTerm, likeRatio, likeRatioRows, priorRowForVideo, rateWithPrior, withContentPrior,
  youtubeTerm,
} from "../_shared/item_prior.ts";
import type { PriorInputs, PriorQueueRow } from "../_shared/item_prior.ts";
import { recordLikeRatios, refreshItemPriors } from "../_shared/item_prior_store.ts";
import { parseFeedRequestV2, planRequest, toFeedItemV2 } from "../_shared/feed_v2_select.ts";
import type { PoolCandidateRow } from "../_shared/feed_v2_select.ts";
import { itemPriors } from "../_shared/smoothing.ts";
import type { EngagementCounts } from "../_shared/smoothing.ts";
import { TOPIC_TREE } from "../_shared/topics.ts";
import { fixtureJson } from "./support/fixtures.ts";

const P = ENGINE_V3_CONFIG.itemPrior;
const stats = CONFIG.stats;
const K = stats.smoothingK;
const M = P.pseudoImpressions;

/** A video exactly at its channel's median, in a channel large enough to have one. */
function inputs(over: Partial<PriorInputs> = {}): PriorInputs {
  return {
    kind: "clip", popularity: 8, channelMedianPopularity: 8, channelVideos: 20, likeRatio: 0.03, channelMedianLikeRatio: 0.03,
    channelLikeVideos: 20, approvedChannel: false, learnerFriendly: false, starter: false, appeal: null, ...over,
  };
}
const counts = (impressions: number, completions: number, over: Partial<EngagementCounts> = {}): EngagementCounts => ({
  impressions, completions, fastSkips: 0, likes: 0, saves: 0, shares: 0, notInterested: 0, ...over,
});
/** The device's shrinkage of a wire rate (`FeedScorer.priors`): weight n / (n + 20) on the server's. */
const onDevice = (server: number, n: number, base: number) => (n / (n + 20)) * server + (20 / (n + 20)) * base;

Deno.test("likes per view: a ratio, never the count; hidden likes and thin views give none", () => {
  assertEquals(likeRatio("10000", "312"), 0.0312);
  assertEquals(likeRatio(10_000, 312), 0.0312);
  assertEquals(likeRatio("10000", undefined), null, "likes hidden");
  assertEquals(likeRatio(undefined, "5"), null);
  assertEquals(likeRatio("150", "30"), null, `under ${P.youtube.minViewsForLikes} views is noise`);
  assertEquals(likeRatio("1000", "5000"), 1, "never above 1");
  assertEquals(likeRatio("1000", "-3"), null);
  assertEquals(likeRatio("abc", "3"), null);
  assertEquals(
    likeRatioRows([{ id: "a", statistics: { viewCount: "1000", likeCount: "50" } }, { id: "b", statistics: { viewCount: "1000" } }, { statistics: {} }]),
    [{ id: "a", like_ratio: 0.05 }, { id: "b", like_ratio: null }],
  );
});

Deno.test("age-adjusted popularity: the expression the SQL queue uses (pinned to the same numbers as item_prior_check.sql)", () => {
  assertAlmostEquals(agePopularity(10_000, 10)!, Math.log(10_001) - 0.65 * Math.log(11), 1e-12);
  assertEquals(agePopularity(null, 10), null);
  assertEquals(agePopularity(100, null), null);
  assert(agePopularity(1_000, 5)! > agePopularity(1_000, 50)!, "the same views in less time is more popular");
  assert(agePopularity(2_000, 5)! > agePopularity(1_000, 5)!);
  const sql = Deno.readTextFileSync(new URL("../../../migrations/0072_item_prior.sql", import.meta.url));
  assert(sql.includes(`coalesce((p ->> 'ageExponent')::float8, ${P.youtube.ageExponent})`), "the SQL default is the configured exponent");
});

Deno.test("golden: the YouTube term is monotone in views and likes, and stays inside the channel", () => {
  let last = -Infinity;
  for (let pop = 2; pop <= 14; pop += 0.25) {
    const t = youtubeTerm(inputs({ popularity: pop }));
    assert(t >= last, `more views never lowers the term (popularity ${pop})`);
    last = t;
  }
  last = -Infinity;
  for (const ratio of [0, 0.001, 0.005, 0.01, 0.02, 0.03, 0.05, 0.1, 0.3, 1]) {
    const t = youtubeTerm(inputs({ likeRatio: ratio }));
    assert(t >= last, `more likes per view never lowers the term (${ratio})`);
    last = t;
  }
  last = Infinity;
  for (let med = 2; med <= 14; med += 0.5) {
    const t = youtubeTerm(inputs({ channelMedianPopularity: med }));
    assert(t <= last, "a stronger channel median never raises the term");
    last = t;
  }
  assertEquals(youtubeTerm(inputs()), 0, "a video at its channel's median gets nothing");
  // Inside the channel: a huge channel's median video and a small channel's median video are equal,
  // and a video one unit above its own median gets the same lift in both.
  const big = youtubeTerm(inputs({ popularity: 15, channelMedianPopularity: 14 }));
  const small = youtubeTerm(inputs({ popularity: 5, channelMedianPopularity: 4 }));
  assertAlmostEquals(big, small, 1e-12);
  assert(big > 0);
});

Deno.test("golden: the YouTube term is capped, and absent without a channel reference", () => {
  const top = youtubeTerm(inputs({ popularity: 100, likeRatio: 1 }));
  const bottom = youtubeTerm(inputs({ popularity: -100, likeRatio: 0 }));
  assert(top <= P.youtube.cap + 1e-12 && top > 0.9 * P.youtube.cap, `capped at ${P.youtube.cap}: ${top}`);
  assert(bottom >= -P.youtube.cap - 1e-12 && bottom < -0.9 * P.youtube.cap);
  assertEquals(youtubeTerm(inputs({ popularity: 100, likeRatio: 1, channelVideos: P.youtube.minChannelVideos - 1, channelLikeVideos: 1 })), 0,
    "too few videos in the channel: no median, no term (never a comparison across channels)");
  assertEquals(youtubeTerm(inputs({ popularity: null, likeRatio: null })), 0);
  assertEquals(youtubeTerm(inputs({ popularity: 12, channelMedianPopularity: null, likeRatio: 0.2, channelMedianLikeRatio: null })), 0);
  // Likes alone still count when the channel has a like median.
  assert(youtubeTerm(inputs({ popularity: null, likeRatio: 0.09 })) > 0);
});

Deno.test("golden: the prior is monotone in every input and never leaves its bounds", () => {
  const base = contentPrior(inputs(), stats).prior;
  assertAlmostEquals(base, stats.kindPriors.clip.complete, 1e-4, "nothing known: the kind default");
  assertAlmostEquals(contentPrior(inputs({ kind: "short" }), stats).prior, stats.kindPriors.short.complete, 1e-4);
  const flags: Array<Partial<PriorInputs>> = [{ approvedChannel: true }, { learnerFriendly: true }, { starter: true }];
  for (const f of flags) assert(contentPrior(inputs(f), stats).prior > base, `curation raises it: ${JSON.stringify(f)}`);
  let last = 0;
  for (let appeal = 0; appeal <= 1.0001; appeal += 0.1) {
    const p = contentPrior(inputs({ appeal }), stats).prior;
    assert(p >= last, "a higher judged appeal never lowers it");
    last = p;
  }
  assertAlmostEquals(contentPrior(inputs({ appeal: 0.5 }), stats).prior, base, 1e-4, "a neutral judgement changes nothing");
  // A sweep over every input at once: raising any single input never lowers the prior.
  const pops = [null, 4, 8, 12], likes = [null, 0.005, 0.03, 0.2], appeals = [null, 0.1, 0.5, 0.9], bools = [false, true];
  for (const popularity of pops) for (const likeR of likes) for (const appeal of appeals) for (const approvedChannel of bools) for (const starter of bools) {
    const here = inputs({ popularity, likeRatio: likeR, appeal, approvedChannel, starter });
    const p = contentPrior(here, stats).prior;
    assert(p >= P.minPrior && p <= P.maxPrior, `inside the bounds: ${p}`);
    if (popularity !== null) assert(contentPrior({ ...here, popularity: popularity + 1 }, stats).prior >= p);
    if (likeR !== null) assert(contentPrior({ ...here, likeRatio: Math.min(1, likeR * 2) }, stats).prior >= p);
    if (appeal !== null) assert(contentPrior({ ...here, appeal: Math.min(1, appeal + 0.1) }, stats).prior >= p);
    if (!approvedChannel) assert(contentPrior({ ...here, approvedChannel: true }, stats).prior >= p);
    if (!starter) assert(contentPrior({ ...here, starter: true }, stats).prior >= p);
  }
  // The total is capped too: every term at its maximum moves the logit by at most totalCap.
  const best = contentPrior(inputs({ popularity: 100, likeRatio: 1, appeal: 1, approvedChannel: true, learnerFriendly: true, starter: true }), stats);
  const logit = (x: number) => Math.log(x / (1 - x));
  assert(logit(best.prior) - logit(stats.kindPriors.clip.complete) <= P.totalCap + 1e-3);
  assertEquals(best.terms.youtube, P.youtube.cap);
  assertEquals(curationTerm(inputs({ approvedChannel: true, learnerFriendly: true, starter: true })), P.curation.approvedChannel + P.curation.learnerFriendly + P.curation.starter);
  assertEquals(judgeTerm(null), 0);
});

Deno.test("the prior travels as 12 pseudo-impressions: with no data the wire carries the prior itself", () => {
  const p = withContentPrior(null, null, "clip", stats, 0.5, M)!;
  assertEquals(p.n, 12);
  assertEquals(p.complete, 0.5);
  const base = stats.kindPriors.clip;
  assertEquals([p.like, p.save, p.share, p.fastSkip, p.notInterested], [base.like, base.save, base.share, base.fastSkip, base.notInterested],
    "the prior says nothing about the other rates: they stay at the kind defaults");
  // The device's own shrinkage then gives exactly the server's ordering rate (0072's SQL expression).
  assertAlmostEquals(onDevice(p.complete, p.n, base.complete), rateWithPrior(0, 0, 0.5, M, base.complete, K), 1e-12);
  assertAlmostEquals(rateWithPrior(0, 0, 0.5, M, base.complete, K), (12 * 0.5 + 20 * 0.35) / 32, 1e-12);
});

Deno.test("no prior, or the switch off: the existing rule, unchanged", () => {
  assertEquals(withContentPrior(counts(10, 5), null, "clip", stats, null, M), null);
  assertEquals(withContentPrior(counts(10, 5), null, "clip", stats, 0.5, 0), null);
  assertEquals(withContentPrior(null, null, "clip", stats, Number.NaN, M), null);
  assertEquals(rateWithPrior(6, 10, null, M, 0.3, 20), (6 + 20 * 0.3) / 30, "without a prior: (s + k·p)/(n + k)");
  assertEquals(rateWithPrior(6, 10, 0.9, 0, 0.3, 20), (6 + 20 * 0.3) / 30, "with the switch off too");
});

Deno.test("golden: real data outweighs the prior after 40 impressions", () => {
  const base = stats.kindPriors.clip.complete;
  // In the rate the server orders by and the device reaches: (s + 12·prior + 20·base) / (n + 32).
  const weightOfData = (n: number) => n / (n + M + K);
  const weightOfPrior = (n: number) => M / (n + M + K);
  assert(weightOfData(40) > weightOfPrior(40) + K / (40 + M + K), "at 40 impressions the item's own data outweighs the prior and the population default together");
  assert(weightOfData(8) < weightOfPrior(8), "at 8 impressions the prior still leads the item's data");

  // The lowest and highest priors a clip can be given (every term at its cap).
  const lowest = contentPrior(inputs({ popularity: -100, likeRatio: 0, appeal: 0 }), stats).prior;
  const highest = contentPrior(inputs({ popularity: 100, likeRatio: 1, appeal: 1, approvedChannel: true, learnerFriendly: true, starter: true }), stats).prior;
  assert(lowest < 0.2 && highest > 0.55, `${lowest} … ${highest}`);
  // An item with the lowest prior whose 40 impressions went well beats the highest prior with no data…
  const worstPriorGoodData = rateWithPrior(32, 40, lowest, M, base, K);
  const bestPriorNoData = rateWithPrior(0, 0, highest, M, base, K);
  assert(worstPriorGoodData > bestPriorNoData, `${worstPriorGoodData} > ${bestPriorNoData}`);
  // …and an item with the highest prior whose 40 impressions went badly falls below an unknown item.
  const bestPriorBadData = rateWithPrior(4, 40, highest, M, base, K);
  assert(bestPriorBadData < base, `${bestPriorBadData} < ${base}`);
  // With the same prior the observed rate decides, and the smoothed rate is nearer the observed rate than the prior.
  const observed = 32 / 40;
  const smoothed = rateWithPrior(32, 40, 0.2, M, base, K);
  assert(Math.abs(smoothed - observed) < Math.abs(smoothed - 0.2));
  // Before there is data the prior decides.
  assert(rateWithPrior(0, 0, 0.5, M, base, K) > rateWithPrior(0, 0, 0.25, M, base, K));
  assert(rateWithPrior(2, 2, 0.25, M, base, K) < rateWithPrior(0, 0, 0.6, M, base, K), "two lucky impressions do not beat a clearly better prior");

  // The same on the wire: the device's shrinkage of the wire value equals the ordering rate at every n.
  for (const [n, s] of [[0, 0], [5, 4], [40, 32], [40, 4], [400, 100]]) {
    for (const prior of [P.minPrior, 0.35, P.maxPrior]) {
      const wire = withContentPrior(counts(n, s), null, "clip", stats, prior, M)!;
      assertEquals(wire.n, n + M);
      assertAlmostEquals(onDevice(wire.complete, wire.n, base), rateWithPrior(s, n, prior, M, base, K), 1e-12);
    }
  }
  // The prior's pull fades: at 4,000 impressions two opposite priors differ by under half a point.
  const a = withContentPrior(counts(4_000, 2_000), null, "clip", stats, P.minPrior, M)!.complete;
  const b = withContentPrior(counts(4_000, 2_000), null, "clip", stats, P.maxPrior, M)!.complete;
  assert(Math.abs(a - b) < 0.005);
});

Deno.test("a channel's evidence joins the prior in proportion to how much there is", () => {
  const none = withContentPrior(null, null, "clip", stats, 0.5, M)!;
  const empty = withContentPrior(null, counts(0, 0), "clip", stats, 0.5, M)!;
  assertEquals(empty, none, "a channel with no impressions adds nothing");
  const strong = withContentPrior(null, counts(5_000, 4_000), "clip", stats, 0.5, M)!;
  assert(strong.complete > 0.5 && strong.complete < 0.8, "a channel that completes at 80% pulls the rate up, the prior holds it back");
  assertEquals(strong.n, 12, "the channel's evidence is not the item's: n stays the item's own plus the prior's");
  const weak = withContentPrior(null, counts(10, 10), "clip", stats, 0.5, M)!;
  assert(weak.complete > 0.5 && weak.complete < strong.complete);
});

function poolRow(over: Partial<PoolCandidateRow> = {}): PoolCandidateRow {
  return {
    source: "interest", source_score: 0.5, id: "AAAAAAAAB01", kind: "clip", topic: "sports", title: "FIXTURE CLIP TITLE B01",
    channel_id: "UCfixtureChannel00000001", channel_title: "Fixture Channel One", duration_seconds: 612, thumbnail_url: null,
    published_at: "2026-12-06T12:00:00Z", audio_match: "target", requires_target_transcript: false, clip_start: 104.5, clip_end: 146.0,
    estimated_band: "A2", difficulty_score: 0.31, words_per_second: 2.1, lemma_ids: null, lemma_counts: null, lemma_bands: null,
    form_map: null, syllables_per_second: null, lex_stats: null, starter_band: null, learner_friendly: false, topics: [{ id: 1203, w: 1 }],
    item_counts: null, channel_counts: null, ...over,
  };
}

Deno.test("the wire item: `priors` carries the content prior; a row without one is exactly as before", () => {
  const withPrior = toFeedItemV2(TOPIC_TREE, poolRow({ content_prior: 0.52 }), "interest", 0.4, "fr");
  assertEquals(withPrior.priors?.n, 12);
  assertEquals(withPrior.priors?.complete, 0.52);
  const data = { impressions: 180, completions: 74, fastSkips: 40, likes: 9, saves: 4, shares: 2, notInterested: 1 };
  for (const row of [poolRow(), poolRow({ content_prior: null }), poolRow({ item_counts: data }), poolRow({ item_counts: data, content_prior: null })]) {
    assertEquals(toFeedItemV2(TOPIC_TREE, row, "interest", 0.4, "fr").priors, itemPriors(row.item_counts, row.channel_counts, "clip", stats));
  }
  const off = toFeedItemV2(TOPIC_TREE, poolRow({ content_prior: 0.52 }), "interest", 0.4, "fr", stats, 0);
  assertEquals(off.priors, itemPriors(null, null, "clip", stats), "pseudoImpressions 0 switches it off");
  const both = toFeedItemV2(TOPIC_TREE, poolRow({ item_counts: data, content_prior: 0.2 }), "interest", 0.4, "fr");
  assertEquals(both.priors?.n, 192);
  assertAlmostEquals(both.priors!.complete, (74 + 12 * 0.2) / 192, 1e-12);
});

Deno.test("the request plan tells the SQL how much the prior counts for", () => {
  const parsed = parseFeedRequestV2(fixtureJson("feed_v2_request.json"), CONFIG.languages);
  assert(parsed.ok);
  if (!parsed.ok) return;
  assertEquals(planRequest(TOPIC_TREE, parsed.value, CONFIG.languages.fr, null).params.contentPriorN, 12);
  assertEquals(
    planRequest(TOPIC_TREE, parsed.value, CONFIG.languages.fr, null, CONFIG.feedV2, CONFIG.feed, CONFIG.stats, { pseudoImpressions: 0 }).params.contentPriorN,
    0,
  );
});

function queueRow(over: Partial<PriorQueueRow> = {}): PriorQueueRow {
  return {
    id: "AAAAAAAAB01", kind: "clip", language: "fr", popularity: 9, like_ratio: 0.04, channel_videos: 12, channel_median_popularity: 8,
    channel_like_videos: 12, channel_median_like_ratio: 0.03, approved_channel: true, learner_friendly: false, starter: false, ...over,
  };
}

Deno.test("a queued video becomes a stored row of derived numbers only", () => {
  const row = priorRowForVideo(queueRow(), stats);
  assertEquals(row.item_id, "yt:AAAAAAAAB01");
  assertEquals([row.language, row.kind, row.version], ["fr", "clip", P.version]);
  assert(row.prior_complete > stats.kindPriors.clip.complete, "above its channel's median, approved channel");
  assertEquals(Object.keys(row.terms).sort(), ["curation", "judge", "youtube"]);
  assertEquals(Object.keys(row).sort(), ["item_id", "kind", "language", "prior_complete", "terms", "version"], "no count, no view number, no like number");
  // Numbers that arrive as strings (bigint, numeric) are read; nulls are no information.
  const asStrings = priorRowForVideo(queueRow({ popularity: "9" as unknown as number, channel_median_popularity: "8" as unknown as number }), stats);
  assertEquals(asStrings.prior_complete, row.prior_complete);
  const unknown = priorRowForVideo(queueRow({ popularity: null, like_ratio: null, approved_channel: null, channel_videos: null }), stats);
  assertEquals(unknown.prior_complete, stats.kindPriors.clip.complete);
});

/** A fake of the two RPCs: records the calls. */
function fakeDb(queue: PriorQueueRow[], failOn?: string) {
  const calls: Array<{ name: string; args: Record<string, unknown> }> = [];
  return {
    calls,
    rpc(name: string, args: Record<string, unknown>) {
      calls.push({ name, args });
      if (name === failOn) return Promise.resolve({ data: null, error: { message: "boom" } });
      if (name === "item_prior_queue") return Promise.resolve({ data: queue, error: null });
      if (name === "upsert_item_priors") return Promise.resolve({ data: (args.p_rows as unknown[]).length, error: null });
      if (name === "record_video_like_ratios") return Promise.resolve({ data: (args.p_rows as unknown[]).length, error: null });
      return Promise.resolve({ data: null, error: { message: `unexpected rpc ${name}` } });
    },
  };
}

Deno.test("the enrich step: reads the due videos, stores their priors in chunks, never throws", async () => {
  const queue = Array.from({ length: 450 }, (_, i) => queueRow({ id: `V${String(i).padStart(10, "0")}`, popularity: 6 + (i % 7) }));
  const db = fakeDb(queue);
  const out = await refreshItemPriors(db, "fr", CONFIG);
  assertEquals(out, { due: 450, stored: 450 });
  assertEquals(db.calls.map((c) => c.name), ["item_prior_queue", "upsert_item_priors", "upsert_item_priors", "upsert_item_priors"]);
  const p = db.calls[0].args.p as Record<string, unknown>;
  assertEquals(p, { language: "fr", version: P.version, ageExponent: P.youtube.ageExponent, recomputeDays: P.recomputeAfterDays, limit: P.maxPerRun });
  const first = (db.calls[1].args.p_rows as Array<Record<string, unknown>>)[0];
  assertEquals(first.item_id, "yt:V0000000000");

  const failing = fakeDb(queue, "item_prior_queue");
  const failed = await refreshItemPriors(failing, "fr", CONFIG);
  assertEquals([failed.due, failed.stored], [0, 0]);
  assert(failed.error?.includes("item_prior_queue failed: boom"), "before 0072 is applied the step reports and the job goes on");

  const off = fakeDb(queue);
  assertEquals(await refreshItemPriors(off, "fr", CONFIG, () => 1, { ...P, pseudoImpressions: 0 }), { due: 0, stored: 0 });
  assertEquals(off.calls.length, 0, "switched off: no database call");

  const noTime = fakeDb(queue);
  assertEquals((await refreshItemPriors(noTime, "fr", CONFIG, () => 0)).stored, 0, "no time left: nothing written, nothing thrown");
});

Deno.test("ingest and refresh store likes per view, never the like count", async () => {
  const db = fakeDb([]);
  const n = await recordLikeRatios(db, [
    { id: "AAAAAAAAB01", statistics: { viewCount: "20000", likeCount: "700" } },
    { id: "AAAAAAAAB02", statistics: { viewCount: "20000" } },
  ]);
  assertEquals(n, 2);
  assertEquals(db.calls[0].args.p_rows, [{ id: "AAAAAAAAB01", like_ratio: 0.035 }, { id: "AAAAAAAAB02", like_ratio: null }]);
  assert(!JSON.stringify(db.calls).includes("700"), "the count itself is not sent to the database");
  assertEquals(await recordLikeRatios(fakeDb([], "record_video_like_ratios"), [{ id: "AAAAAAAAB01", statistics: {} }]), 0, "a failure is logged, not thrown");
});

Deno.test("migration 0072: additive, service role only, and the prior dies with its video", () => {
  const sql = Deno.readTextFileSync(new URL("../../../migrations/0072_item_prior.sql", import.meta.url));
  assert(!/\bdrop\s+table\b/i.test(sql.replace(/--.*$/gm, "")), "no table is dropped");
  assert(!/\bdrop\s+column\b/i.test(sql.replace(/--.*$/gm, "")), "no column is dropped");
  assert(!/\blike_count\b/.test(sql.replace(/--.*$/gm, "")), "the like count has no column");
  assert(sql.includes("alter table public.item_prior enable row level security"));
  assert(sql.includes("revoke all on public.item_prior from public, anon, authenticated"));
  assert(sql.includes("after delete on public.videos"));
  for (const fn of ["record_video_like_ratios(jsonb)", "item_prior_queue(jsonb)", "upsert_item_priors(jsonb)", "feed_candidates_v2(jsonb)"]) {
    assert(sql.includes(`revoke execute on function public.${fn} from public, anon, authenticated`), fn);
    assert(sql.includes(`grant execute on function public.${fn} to service_role`), fn);
  }
});
