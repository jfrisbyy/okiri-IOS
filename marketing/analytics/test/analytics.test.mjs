import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { validateAgainst } from "../../ideas/schema.mjs";
import { enqueue, publishDay, syncStatus } from "../../publish/publisher.mjs";
import { testCtx, req, DAY, T0 } from "../../publish/test/helpers.mjs";
import { normalize, scoredRows } from "../metrics.mjs";
import { collectMetrics } from "../collect.mjs";
import { computeWinners, routeWinners } from "../winners.mjs";
import { trialCapacity, bestTimes } from "../tuning.mjs";
import { formatWeekly, postPerformance, writePostPerformance } from "../formats.mjs";
import { promotability, proposePromotions } from "../promotion.mjs";
import { weeklyReport, monthlyReport } from "../report.mjs";
import { main as analyticsMain } from "../run.mjs";

const dims = (hook, ending = "loop") => ({ hook, cut: "standard", format: "clip_first", ending });

function m(views, { comp = 0.3, shares = 0.01, saves = 0.01, follows = 0.002 } = {}) {
  return { views, full_video_watched_rate: comp, shares: Math.round(views * shares), saves: Math.round(views * saves), new_followers: Math.round(views * follows), likes: Math.round(views * 0.05), comments: 3 };
}

/** Trial variants for two ideas, TikTok and Instagram posts; published, then measured two days later. */
async function scenario(cfg = {}) {
  const t = testCtx({ cfg });
  const { ctx, mock, clock } = t;
  const trial = (idea, n, d) => req({ id: `${idea}-v${n}`, item_id: `${idea}-v${n}`, idea_id: idea, variant_id: `${idea}-v${n}`, platform: "instagram_trial", dims: d, order_day: DAY });
  const reqs = [
    trial("ideaA", 1, dims("cold_open")), trial("ideaA", 2, dims("question")), trial("ideaA", 3, dims("bold_claim", "question")),
    trial("ideaB", 1, dims("cold_open")), trial("ideaB", 2, dims("question")),
    req({ id: "tt1", item_id: "tt1", idea_id: "ideaC", type: "phrase" }),
    req({ id: "tt2", item_id: "tt2", idea_id: "ideaD", type: "song", report: { status: "pass", publishable: true, promotable: false, rights_tier: "copyrighted_music", mode: "live" }, music: "licensed" }),
    req({ id: "tt3", item_id: "tt3", idea_id: "ideaE", type: "viral", music: null }),
    req({ id: "tt4", item_id: "tt4", idea_id: "ideaF", type: "story" }),
    req({ id: "ig1", item_id: "ig1", idea_id: "ideaG", platform: "instagram", type: "story", duration_s: 120 }),
    req({ id: "ig2", item_id: "ig2", idea_id: "ideaH", platform: "instagram", type: "phrase" }),
    req({ id: "es1", item_id: "es1", idea_id: "ideaI", lang: "es", type: "phrase" }),
  ];
  await enqueue(ctx, reqs);
  const sched = await publishDay(ctx, DAY);
  assert.equal(sched.scheduled.length, reqs.length);
  clock.t = T0 + 20 * 3_600_000; // after every account's posting window
  mock.runDue();
  await syncStatus(ctx);
  const metrics = {
    "ideaA-v1": m(1200), "ideaA-v2": m(1500, { comp: 0.6, shares: 0.04, saves: 0.04, follows: 0.008 }), "ideaA-v3": m(1100, { comp: 0.25 }),
    "ideaB-v1": m(1000), "ideaB-v2": m(1000, { comp: 0.31 }),
    tt1: m(5000, { comp: 0.5, shares: 0.03, saves: 0.03, follows: 0.006 }), tt2: m(9000, { comp: 0.6, shares: 0.05, saves: 0.03, follows: 0.008 }),
    tt3: m(3000, { comp: 0.45, shares: 0.03, saves: 0.02, follows: 0.004 }), tt4: m(800, { comp: 0.1, shares: 0.002, saves: 0.002, follows: 0.0005 }),
    ig1: m(4000, { shares: 0.03, saves: 0.04, follows: 0.006 }), ig2: m(2000, { shares: 0.02, saves: 0.03, follows: 0.004 }),
    es1: m(700),
  };
  const posts = await ctx.store.all("publisher/posts");
  for (const p of posts) {
    const api = ctx.pcfg.platforms[p.platform].api_platform;
    const raw = { ...metrics[p.item_id] };
    if (api === "instagram") delete raw.full_video_watched_rate; // Instagram has no completion rate
    mock.setMetrics(p.job_id, api, raw);
  }
  clock.t = T0 + 2 * 86_400_000;
  return t;
}

test("normalize maps Upload-Post fields and keeps absent metrics null", () => {
  assert.deepEqual(normalize({ views: 10, full_video_watched_rate: 0.5, new_followers: 2 }), { views: 10, likes: null, comments: null, shares: null, saves: null, reach: null, follows: 2, profile_visits: null, completion_rate: 0.5, avg_watch_s: null });
  assert.equal(normalize({ average_view_percentage: 80 }).completion_rate, 0.8);
  assert.equal(normalize({ impressions: 5 }).views, 5);
});

test("collect pulls every published post's metrics (cached endpoint first)", async () => {
  const { ctx } = await scenario();
  const r = await collectMetrics(ctx);
  assert.equal(r.posts, 12);
  assert.equal(r.measured, 12);
  assert.equal(r.live_reads, 0);
  const rows = await scoredRows(ctx);
  const a2 = rows.find((x) => x.item_id === "ideaA-v2");
  assert.ok(a2.score > 1.3, `A-v2 scores ${a2.score}`);
  assert.equal(rows.find((x) => x.item_id === "ig1").m.completion_rate, null);
});

test("collect turns a 'removed' analytics answer into a takedown incident", async () => {
  const { ctx, mock, alerts } = await scenario({ analytics: { collect: { prefer_cached: false } } });
  mock.fail = (q) => (q.path.includes("post-analytics") && q.query?.platform === "tiktok" ? { status: 404, json: { success: false, message: "Post removed by platform" } } : null);
  const r = await collectMetrics(ctx);
  assert.ok(r.removed.length >= 1);
  assert.equal(alerts.at(-1).kind, "takedown");
  assert.equal((await ctx.store.getDoc("publisher/accounts")).accounts["fr/tiktok"].status, "paused");
});

test("winners per idea: a clear winner gets routes; a close call gets none; Shorts candidates 1-2 days later", async () => {
  const { ctx } = await scenario();
  await collectMetrics(ctx);
  const { doc } = await computeWinners(ctx);
  const a = doc.ideas.ideaA;
  assert.equal(a.winner.variant_id, "ideaA-v2");
  assert.deepEqual(a.routes, ["instagram", "tiktok", "youtube_shorts", "promotion"]);
  assert.equal(doc.ideas.ideaB.winner, null);
  assert.deepEqual(doc.ideas.ideaB.routes, []);
  assert.deepEqual(validateAgainst("winners.schema.json", doc), []);
  const fr = doc.shorts.fr.map((s) => s.item_id);
  assert.equal(fr.length, 2, "at most 2 Shorts per account per day");
  assert.ok(fr.includes("ideaA-v2") || fr.includes("tt2"));
  // decided ideas are not re-decided
  assert.equal((await computeWinners(ctx)).decided, 0);
});

test("route winners: the winning trial Reel is queued for the grid and TikTok, once", async () => {
  const { ctx } = await scenario();
  await collectMetrics(ctx);
  await computeWinners(ctx);
  const r = await routeWinners(ctx);
  assert.deepEqual(r.enqueued.sort(), ["ideaA-v2>instagram", "ideaA-v2>tiktok"]);
  const q = await ctx.store.get("publisher/queue", "ideaA-v2>tiktok");
  assert.equal(q.platform, "tiktok");
  assert.equal(q.status, "queued");
  assert.equal(q.priority, 10);
  assert.equal((await routeWinners(ctx)).enqueued.length, 0);
});

test("trial capacity: holds below the minimum sample, steps up on winners, capped at 35", async () => {
  const { ctx } = await scenario();
  await collectMetrics(ctx);
  await computeWinners(ctx);
  assert.match((await trialCapacity(ctx)).languages.fr.reason, /^hold/);
  const t2 = await scenario({ analytics: { trial_capacity: { min_trials: 3 } } });
  await collectMetrics(t2.ctx);
  await computeWinners(t2.ctx);
  const c = await trialCapacity(t2.ctx);
  assert.equal(c.languages.fr.cap, 15);
  await t2.ctx.store.setDoc("analytics/trial_capacity", { languages: { fr: { cap: 35 } } });
  assert.equal((await trialCapacity(t2.ctx)).languages.fr.cap, 35);
});

test("best times are learned per account", async () => {
  const { ctx } = await scenario({ analytics: { best_times: { min_posts_per_hour: 1 } } });
  await collectMetrics(ctx);
  const b = await bestTimes(ctx);
  assert.ok(b.languages.fr.tiktok.length >= 1);
  assert.match(b.languages.fr.tiktok[0], /^\d\d:00$/);
});

test("format performance rows and the post-performance file match their contracts", async () => {
  const { ctx } = await scenario();
  await collectMetrics(ctx);
  const rows = await formatWeekly(ctx, "2026-W50");
  assert.ok(rows.length > 5);
  for (const r of rows) assert.deepEqual(validateAgainst("format-weekly.schema.json", r), []);
  assert.ok(rows.some((r) => r.platform === "instagram_trial" && r.format === "hook:question"));
  const again = await formatWeekly(ctx, "2026-W50");
  assert.equal((await ctx.store.readLog("analytics/format_weekly")).length, again.length, "a week is replaced, not appended twice");
  const perf = postPerformance(await scoredRows(ctx));
  assert.deepEqual(validateAgainst("post-performance.schema.json", perf), []);
  assert.equal(perf.records.length, 12);
  const f = await writePostPerformance(ctx, ctx.outDir);
  assert.ok(fs.existsSync(f.file));
});

test("promotion: only promotable posts, the music restriction, platform minimums, within budget", async () => {
  const { ctx } = await scenario();
  await collectMetrics(ctx);
  const rows = await scoredRows(ctx);
  const why = (id) => promotability(ctx, rows.find((r) => r.item_id === id)).reasons.join("; ");
  assert.match(why("tt2"), /not promotable/);
  assert.match(why("tt2"), /organic-only/);
  assert.match(why("tt2"), /music licensed/);
  assert.match(why("tt3"), /music unknown/);
  assert.match(why("ig1"), /120s > 90s/);
  assert.match(why("ideaA-v2"), /trial Reel/);
  assert.equal(promotability(ctx, { ...rows.find((r) => r.item_id === "ig2"), shared_to_facebook: true }).ok, false);
  const p = await proposePromotions(ctx, "2026-W50", rows);
  const ids = p.proposals.map((x) => x.item_id);
  assert.ok(ids.includes("tt1"));
  for (const bad of ["tt2", "tt3", "ig1"]) assert.ok(!ids.includes(bad), `${bad} not proposed`);
  assert.ok(p.proposed_daily_usd <= p.daily_budget_usd);
  for (const x of p.proposals) {
    assert.ok(x.daily_usd >= ctx.acfg.promotion.platforms[x.platform].min_daily_usd);
    assert.equal(x.status, "proposed");
    assert.equal(x.expected.cpi_usd, null);
  }
  assert.deepEqual(validateAgainst("promotion-proposals.schema.json", p), []);
});

test("weekly report: per account, type and hook, funnel placeholders, promotion, health (Markdown + HTML)", async () => {
  const { ctx } = await scenario();
  await collectMetrics(ctx);
  await computeWinners(ctx);
  const r = await weeklyReport(ctx, "2026-W50");
  for (const f of r.files) assert.ok(fs.existsSync(f));
  for (const h of ["## Per account", "## Per type", "## Per hook and variant", "## Funnel", "Not connected yet", "## Promotion proposals", "## Account health", "## Trial winners"]) assert.ok(r.md.includes(h), h);
  assert.ok(r.md.includes("fr/tiktok") && r.md.includes("es/tiktok"));
  assert.ok(r.html.startsWith("<!doctype html>") && r.html.includes("<table>") && r.html.includes("prefers-color-scheme"));
  // the funnel fills in once the app's analytics writes its doc
  const funnel = { week: "2026-W50", languages: { fr: { store_page_views: 321, installs: 45 } } };
  assert.deepEqual(validateAgainst("funnel-weekly.schema.json", funnel), []);
  await ctx.store.setDoc("analytics/funnel/2026-W50", funnel);
  const r2 = await weeklyReport(ctx, "2026-W50");
  assert.ok(r2.md.includes("| fr | – | – | 321 | 45 |"));
  assert.ok(!r2.md.includes("Not connected yet: App Store"));
});

test("monthly one-pager and the CLI daily run", async () => {
  const { ctx } = await scenario();
  const d = await analyticsMain(["daily"], { ctx });
  assert.equal(d.collected.measured, 12);
  assert.equal(d.decided, 2);
  const r = await monthlyReport(ctx, "2026-12");
  assert.ok(r.md.includes("## What grew, what didn't") && r.md.includes("## Recommendations") && r.md.includes("## Cost per install by channel"));
  assert.ok(r.md.split("\n").length < 80, "one page");
});
