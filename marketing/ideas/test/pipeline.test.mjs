import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { SCOUT_REGISTRY } from "../scouts/index.mjs";
import { applyPicks, buildBoard, importPerformance, madeKeys, pitchFinds, prune, runCutoff, runScouts } from "../pipeline.mjs";
import { autofillAllowed, isLowRisk } from "../card.mjs";
import { MARKETING_DIR, slotsFor } from "../config.mjs";
import { validateAgainst } from "../schema.mjs";
import { MemoryStore } from "../store.mjs";
import { cfg, langs, testCtx, NOW } from "./helpers.mjs";

const DAY = "2026-12-09";

// Reviewed French from content/fr (teaching moment + hook already passed REVIEW.md), reused as fixtures.
function reviewedFrFinds(ctx) {
  const dir = path.join(MARKETING_DIR, "content", "fr");
  // short videos only: content/fr/series/ holds long-form episodes (one folder deeper)
  return fs.readdirSync(dir).sort().filter((sub) => fs.existsSync(path.join(dir, sub, "script.json"))).map((sub) => {
    const s = JSON.parse(fs.readFileSync(path.join(dir, sub, "script.json"), "utf8"));
    const hook = s.events.find((e) => e.type === "hook");
    return {
      scout: s.type === "story" ? "discover" : s.type === "phrase" ? "frequency" : s.type === "news" ? "news" : "viral",
      lang: "fr", type: s.type === "song" || s.type === "understand" ? s.type : s.type, source_language: s.source_language ?? "fr",
      key: `fixture:${s.id}`,
      source: { url: null, thumbnail: null, title: s.title, outlet: null, published_at: s.type === "news" ? new Date(ctx.now - 5 * 3_600_000).toISOString() : null, credit: null },
      signal: 0.6, rights_tier: s.type === "phrase" ? "original" : s.type === "song" ? "copyrighted_music" : "clip_commentary",
      audio: s.type === "phrase" ? { third_party: "none", music: "none" } : s.type === "song" ? { third_party: "music", music: "copyrighted" } : { third_party: "speech", music: "none" },
      pitch: { teaching_moment: s.teaching_moment, hook_line: hook.text.replaceAll("**", ""), summary_en: null, sensitivity: [] },
      check: { status: "reviewed", reviews: [], ref: `content/fr/${sub}/REVIEW.md` },
    };
  });
}

SCOUT_REGISTRY.fixture_fr = { name: "fixture_fr", network: false, async find(ctx) { return ctx.lang === "fr" ? reviewedFrFinds(ctx) : []; } };

async function evening(ctx) {
  const s = await runScouts(ctx);
  const p = await pitchFinds(ctx);
  const b = await buildBoard(ctx, { day: DAY });
  return { s, p, b };
}

test("evening run: scouts per language, cards pass the language check, board of ~3x slots for curated languages", async () => {
  const ctx = testCtx();
  const { s, p, b } = await evening(ctx);
  assert.deepEqual(s.errors, []);
  assert.ok(s.added > 40, `${s.added} finds for fr + es`);
  assert.equal(p.pending, 0);
  const ideas = await ctx.store.all("ideas");
  for (const c of ideas) assert.deepEqual(validateAgainst("idea-card.schema.json", c), [], c.id);
  assert.ok(ideas.some((c) => c.lang === "es") && ideas.some((c) => c.lang === "fr"));
  assert.equal(b.board.languages.fr.mode, "curated");
  assert.equal(b.board.languages.fr.card_ids.length, 3 * slotsFor(ctx.cfg, ctx.langs.fr, DAY));
  assert.equal(b.board.languages.es.mode, "autopilot");
  assert.equal(b.board.languages.es.card_ids.length, 0, "long-tail languages are not on the board");
  const perType = {};
  for (const id of b.board.languages.fr.card_ids) perType[b.cards[id].type] = (perType[b.cards[id].type] ?? 0) + 1;
  assert.ok(Math.max(...Object.values(perType)) <= Math.ceil(18 * ctx.cfg.board.max_type_share), JSON.stringify(perType));
  const again = await runScouts(ctx);
  assert.equal(again.added, 0, "a second run the same day adds nothing new");
});

test("new accounts ramp from 3 to 6 TikTok videos over two weeks", () => {
  const c = cfg();
  const es = langs().es; // started 2026-12-05
  assert.equal(slotsFor(c, es, "2026-12-05"), 3);
  assert.equal(slotsFor(c, es, "2026-12-12"), 5);
  assert.equal(slotsFor(c, es, "2026-12-30"), 6);
  assert.equal(slotsFor(c, langs().fr, DAY), 6, "no start date: a mature account");
});

test("videos already made (content/<lang>) are never pitched again", async () => {
  const keys = madeKeys(path.join(MARKETING_DIR, "content"), "fr");
  assert.ok(keys.has("https://dailymotion.com/video/xy7vfy"));
  SCOUT_REGISTRY.dup_test = { name: "dup_test", async find(ctx) {
    return [{ scout: "viral", lang: ctx.lang, type: "viral", source_language: ctx.lang, source: { url: "https://www.dailymotion.com/video/xy7vfy" }, signal: 0.9, rights_tier: "clip_commentary", audio: { third_party: "speech", music: "none" } }];
  } };
  const ctx = testCtx({ langs: { fr: langs().fr } });
  const s = await runScouts(ctx, { scouts: ["dup_test"] });
  assert.equal(s.added, 0);
  assert.equal(s.duplicates, 1);
  delete SCOUT_REGISTRY.dup_test;
});

test("reviewed French from content/fr flows through as cards without new generation", async () => {
  const ctx = testCtx({ langs: { fr: langs().fr } });
  await runScouts(ctx, { scouts: ["fixture_fr"] });
  const { cards } = await pitchFinds(ctx);
  assert.equal(cards, 7);
  const all = await ctx.store.all("ideas");
  const phrase = all.find((c) => c.type === "phrase");
  assert.equal(phrase.language_check.status, "reviewed");
  assert.match(phrase.language_check.ref, /REVIEW\.md$/);
  assert.equal(phrase.promotable, true, "original narration, no third-party audio");
  assert.equal(all.find((c) => c.type === "song").promotable, false, "song clips are never promotable");
  assert.equal(all.find((c) => c.type === "news").freshness, "news");
});

test("failed or missing reviews keep text off the board", async () => {
  const llm = {
    reviewers: ["a", "b"],
    async pitch(find) { return find.source.title.includes("find 1 ") ? { skip: "unsure" } : { teaching_moment: "[t] m", hook_line: "[t] h", sensitivity: [] }; },
    async review(name, find) { if (find.scout === "news") return name === "a" ? { verdict: "fail", notes: "calque" } : { verdict: "pass" }; if (find.scout === "dubs") return name === "a" ? { verdict: "pass" } : null; return { verdict: "pass" }; },
  };
  const ctx = testCtx({ llmImpl: llm, langs: { es: langs().es } });
  await runScouts(ctx);
  const out = await pitchFinds(ctx);
  const ideas = await ctx.store.all("ideas");
  assert.ok(!ideas.some((c) => c.scout === "news"), "one failed review rejects");
  assert.ok(!ideas.some((c) => c.scout === "dubs"), "one review is not enough");
  assert.ok(out.pending >= 3, "dubs wait for the second review");
  assert.ok(out.rejected.some((r) => r.reason.includes("calque")));
  assert.ok(out.rejected.some((r) => r.reason.includes("pitcher skipped")));
  const again = await runScouts(ctx);
  assert.equal(again.added, 0, "rejected finds are remembered and not re-scouted");
});

test("picks, cutoff and auto-fill: picked first, then starred, then evergreen low-risk; never news or sensitive", async () => {
  const ctx = testCtx({ cfgOverrides: { scouts: { mock_per_scout: 6 } } });
  const { b } = await evening(ctx);
  const ids = b.board.languages.fr.card_ids;
  const cards = ids.map((id) => b.cards[id]);
  const news = cards.filter((c) => c.type === "news");
  const sensitive = cards.filter((c) => c.sensitivity.length);
  assert.ok(news.length > 0 && sensitive.length > 0, "the mock includes news and a sensitive card");
  const toPost = cards.filter((c) => c.type !== "news").slice(0, 2);
  const picks = [
    ...toPost.map((c) => ({ idea_id: c.id, action: "post" })),
    ...news.map((c) => ({ idea_id: c.id, action: "star" })),
    { idea_id: "not-on-board", action: "post" },
  ];
  const res = await applyPicks(ctx, { schema: "okiri.picks/1", board_id: DAY, picks });
  assert.equal(res.applied, toPost.length + news.length);
  assert.deepEqual(res.ignored, ["not-on-board"]);
  assert.equal((await ctx.store.getDoc("taste")).n, res.applied);
  assert.equal((await ctx.store.readLog("picks")).length, res.applied);

  const order = await runCutoff(ctx, { day: DAY });
  assert.deepEqual(validateAgainst("production-order.schema.json", order), []);
  const fr = order.languages.fr;
  assert.deepEqual(fr.ideas.slice(0, 2).map((e) => e.lane), ["picked", "picked"]);
  assert.equal(fr.filled, fr.slots);
  assert.equal(fr.spares, Math.ceil(fr.slots * ctx.cfg.autofill.spare_ratio));
  for (const e of fr.ideas.filter((x) => x.lane !== "picked")) {
    assert.ok(autofillAllowed(e.card, ctx.cfg), `${e.idea_id} ${e.card.type}`);
    assert.notEqual(e.card.type, "news");
    assert.deepEqual(e.card.sensitivity, []);
    if (e.lane === "autofill-evergreen") assert.ok(e.card.freshness === "evergreen" && isLowRisk(e.card, ctx.cfg));
  }
  const es = order.languages.es;
  assert.equal(es.mode, "autopilot");
  assert.ok(es.ideas.length > 0);
  for (const e of es.ideas) assert.ok(e.card.freshness === "evergreen" && isLowRisk(e.card, ctx.cfg), `autopilot takes evergreen low-risk only: ${e.card.type}`);
  assert.ok(es.ideas.every((e) => e.lane !== "picked"));
  // trial plan rides on the order
  assert.ok(fr.ideas[0].trial.variants.length >= 2);
  // unactioned board cards: high scorers kept for the backlog, the rest dropped
  const after = await ctx.store.all("ideas");
  const unactioned = ids.filter((id) => !picks.some((p) => p.idea_id === id));
  for (const id of unactioned) {
    const c = after.find((x) => x.id === id);
    if (c) assert.ok(["kept", "ordered"].includes(c.status));
  }
  assert.ok(after.filter((c) => c.status === "starred").every((c) => c.type === "news"), "starred news stays in the backlog, never auto-filled");
});

test("nothing picked by the cutoff: curated languages auto-fill entirely from the backlog", async () => {
  const ctx = testCtx({ langs: { fr: langs().fr } });
  await evening(ctx);
  const order = await runCutoff(ctx, { day: DAY });
  const fr = order.languages.fr;
  assert.ok(fr.ideas.length > 0);
  assert.ok(fr.ideas.every((e) => e.lane.startsWith("autofill") || e.lane === "spare"));
  assert.ok(fr.ideas.every((e) => autofillAllowed(e.card, ctx.cfg)));
  assert.equal(fr.short_by, Math.max(0, fr.slots - fr.filled));
});

test("midday fast lane: news and trends only; picks go straight into today's order", async () => {
  const ctx = testCtx({ langs: { fr: langs().fr }, now: NOW - 6 * 3_600_000 });
  await runScouts(ctx);
  await pitchFinds(ctx);
  const today = ctx.today;
  const { board, cards } = await buildBoard(ctx, { day: today, fast: true });
  assert.equal(board.id, `${today}-fast`);
  const ids = board.languages.fr.card_ids;
  assert.ok(ids.length > 0 && ids.length <= ctx.cfg.fastlane.max_cards);
  assert.ok(ids.every((id) => ["news", "trend"].includes(cards[id].freshness)));
  await applyPicks(ctx, { schema: "okiri.picks/1", board_id: board.id, picks: [{ idea_id: ids[0], action: "post" }] });
  const order = await ctx.store.getDoc(`orders/${today}`);
  assert.equal(order.languages.fr.ideas[0].lane, "fast");
  assert.equal(order.revision, 1);
  assert.deepEqual(validateAgainst("production-order.schema.json", order), []);
});

test("post performance trains the taste model and the trial stats, once per post", async () => {
  const ctx = testCtx({ langs: { fr: langs().fr } });
  await evening(ctx);
  const order = await runCutoff(ctx, { day: DAY });
  const e = order.languages.fr.ideas[0];
  const records = [
    { idea_id: e.idea_id, order_day: DAY, platform: "tiktok", metrics: { views: 5000, completion_rate: 0.6, shares: 40, saves: 30, follows: 12 } },
    ...e.trial.variants.map((v, i) => ({ idea_id: e.idea_id, variant_id: v.variant_id, order_day: DAY, platform: "instagram_trial", metrics: { views: 1000, completion_rate: 0.2 + i * 0.2, shares: i, saves: i, follows: i } })),
  ];
  const payload = { schema: "okiri.post-performance/1", records };
  assert.deepEqual(validateAgainst("post-performance.schema.json", payload), []);
  const out = await importPerformance(ctx, payload);
  assert.equal(out.learned, 1);
  assert.equal(out.trial_ideas, 1);
  assert.equal((await ctx.store.getDoc("taste")).n_perf, 1);
  assert.equal((await ctx.store.getDoc("trial-stats")).ideas, 1);
  assert.equal((await ctx.store.get("ideas", e.idea_id)).status, "posted");
  const again = await importPerformance(ctx, payload);
  assert.equal(again.records, 0, "the same posts are not learned twice");
});

test("prune keeps committed state small: expired ideas, old skips, old orders and logs go", async () => {
  const store = new MemoryStore();
  const ctx = testCtx({ store });
  await evening(ctx);
  await runCutoff(ctx, { day: DAY });
  const before = (await store.all("ideas")).length;
  const later = testCtx({ store, now: NOW + 20 * 86_400_000 });
  const res = await prune(later);
  assert.ok(res.removed > 0);
  const left = await store.all("ideas");
  assert.ok(left.length < before);
  assert.ok(left.every((c) => c.expires_at == null || Date.parse(c.expires_at) > later.now));
  assert.deepEqual(await store.listDocs("orders"), []);
  assert.ok((await store.all("seen")).length > 0, "pruned ideas are remembered for de-duplication");
});

test("live run with the file adapter: finds wait for the session's pitches and two reviews", async () => {
  const { makeHttp } = await import("../http.mjs");
  const { FileLlm } = await import("../llm.mjs");
  const { makeContext } = await import("../pipeline.mjs");
  const { tmpDir } = await import("./helpers.mjs");
  assert.throws(() => makeContext({ mode: "live", llm: "mock", cfg: cfg(), langs: { es: langs().es }, store: new MemoryStore() }), /never mock/);
  const fetchImpl = async (url) => {
    const u = new URL(url);
    if (u.host !== "api.dailymotion.com") return { ok: false, status: 503, json: async () => ({}) };
    return { ok: true, status: 200, json: async () => ({ list: [{ id: `v${u.searchParams.get("languages")}${u.searchParams.get("search") ?? ""}`.replace(/\W/g, ""), title: "Clip", created_time: 1700000000, views_total: 5000 }] }) };
  };
  const dir = tmpDir("live-llm");
  const store = new MemoryStore();
  const make = () => testCtx({ mode: "live", store, langs: { es: langs().es }, http: makeHttp({ mode: "live", fetchImpl }), llmImpl: new FileLlm({ dir }), env: {} });
  const s = await runScouts(make(), { scouts: ["viral", "news", "dubs"] });
  assert.ok(s.errors.some((e) => e.scout === "news" && /OKIRI_NEWS_SEARCH_URL/.test(e.error)), "a scout failing does not stop the others");
  assert.ok(s.added > 0);
  const first = await pitchFinds(make());
  assert.equal(first.cards, 0);
  assert.equal(first.pending, s.added);
  const finds = await store.all("finds");
  fs.writeFileSync(path.join(dir, "pitches.json"), JSON.stringify(Object.fromEntries(finds.map((f) => [f.id, { teaching_moment: "[session] tm", hook_line: "[session] hook", summary_en: "a clip", sensitivity: [] }]))));
  for (const r of ["r1", "r2"]) fs.writeFileSync(path.join(dir, `review-${r}.json`), JSON.stringify({ reviewer: r, verdicts: Object.fromEntries(finds.map((f) => [f.id, { verdict: "pass" }])) }));
  const second = await pitchFinds(make());
  assert.equal(second.cards, s.added);
  const ideas = await store.all("ideas");
  assert.ok(ideas.every((c) => !c.mock && c.language_check.reviews.length === 2));
});

test("rebuilding a board keeps the cards an earlier page showed and tops up", async () => {
  const ctx = testCtx({ langs: { fr: langs().fr }, cfgOverrides: { scouts: { mock_per_scout: 2 } } });
  await runScouts(ctx);
  await pitchFinds(ctx);
  const first = await buildBoard(ctx, { day: DAY });
  const firstIds = first.board.languages.fr.card_ids;
  await applyPicks(ctx, { schema: "okiri.picks/1", board_id: DAY, picks: [{ idea_id: firstIds[0], action: "post" }] });
  const later = testCtx({ store: ctx.store, langs: { fr: langs().fr }, now: NOW + 3_600_000, cfgOverrides: { scouts: { mock_per_scout: 6 } } });
  await runScouts(later);
  await pitchFinds(later);
  const second = await buildBoard(later, { day: DAY });
  const ids = second.board.languages.fr.card_ids;
  assert.deepEqual(ids.slice(0, firstIds.length), firstIds, "earlier cards stay, in order");
  assert.equal(ids.length, 18);
  assert.equal(new Set(ids).size, ids.length);
  const res = await applyPicks(later, { schema: "okiri.picks/1", board_id: DAY, picks: [{ idea_id: firstIds[1], action: "skip" }] });
  assert.equal(res.applied, 1, "a pick from the old page still applies");
});
