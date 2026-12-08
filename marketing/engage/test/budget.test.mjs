// The Instagram hashtag budget (30 unique hashtags per rolling 7 days, minus a spare) and the
// Graph API adapter: it asks the budget before every query, records every query, makes no call
// when credentials are missing, and only official read-only Graph API endpoints are called.
import test from "node:test";
import assert from "node:assert/strict";
import { HashtagBudget, loadBudget, logName } from "../budget.mjs";
import instagram, { hashtagsFor } from "../sources/instagram.mjs";
import { makeHttp } from "../../ideas/http.mjs";
import { MemoryStore } from "../../ideas/store.mjs";
import { NOW, allCfg, langs, testCtx } from "./helpers.mjs";

const B = allCfg().engage.sources.instagram.budget;
const H = 3_600_000;
const rows = (tags, hoursAgo) => tags.map((t) => ({ at: new Date(NOW - hoursAgo * H).toISOString(), lang: "fr", hashtag: t, call: "search" }));

test("30 unique hashtags per rolling 7 days, keeping a spare; re-querying a hashtag in the window is free", () => {
  const b = new HashtagBudget({ lang: "fr", cfg: B, now: NOW, rows: rows(Array.from({ length: 27 }, (_, i) => `tag${i}`), 24) });
  assert.equal(B.unique_hashtags, 30);
  assert.equal(b.limit, 30 - B.keep_spare);
  assert.equal(b.used.size, 27);
  assert.ok(b.canQuery("tag3"), "already in the window: free");
  assert.ok(b.canQuery("new1"));
  b.record("new1", "search");
  assert.equal(b.used.size, 28);
  assert.equal(b.canQuery("new2"), false, "28 = 30 minus the spare");
  assert.throws(() => b.record("new2", "search"), /hashtag budget/);
  b.record("tag5", "top_media"); // still free
  assert.equal(b.used.size, 28);
});

test("the window rolls: hashtags older than 7 days stop counting", () => {
  const b = new HashtagBudget({ lang: "fr", cfg: B, now: NOW, rows: [...rows(Array.from({ length: 20 }, (_, i) => `old${i}`), 7 * 24 + 1), ...rows(["recent"], 2)] });
  assert.equal(b.used.size, 1);
  assert.ok(b.canQuery("anything"));
});

test("plan: free hashtags first, then new ones while the budget allows; the rest are refused", () => {
  const b = new HashtagBudget({ lang: "fr", cfg: B, now: NOW, rows: rows(Array.from({ length: 26 }, (_, i) => `t${i}`), 5) });
  const p = b.plan(["#New1", "t1", "new2", "new3", "t2"], 6);
  assert.deepEqual(p.hashtags, ["t1", "t2", "new1", "new2"]);
  assert.deepEqual(p.refused, ["new3"]);
});

test("the adapter enforces the budget across days and records every query (dry-run fixture)", async () => {
  const store = new MemoryStore();
  const cfg = allCfg((c) => { c.engage.sources.instagram.hashtags.fr = Array.from({ length: 40 }, (_, i) => `h${i}`); c.engage.sources.instagram.hashtags_per_run = 8; });
  let total = 0;
  for (let d = 0; d < 6; d++) {
    const ctx = testCtx({ allCfg: cfg, store, now: NOW + d * 24 * H });
    const r = await instagram.find(ctx, { lang: "fr", langCfg: langs().fr });
    total += r.hashtags.length;
    assert.ok(r.budget.used <= r.budget.limit, JSON.stringify(r.budget));
    const b = await loadBudget(store, "fr", cfg.engage.sources.instagram.budget, ctx.now);
    assert.ok(b.used.size <= 28, `day ${d}: ${b.used.size} unique hashtags in the window`);
  }
  assert.ok(total >= 28, "the budget was used up");
  const log = await store.readLog(logName("fr"));
  assert.ok(log.length > 0 && log.every((r) => ["search", "top_media", "recent_media"].includes(r.call)));
  // the 7th day: hashtags from day 0 left the window, so new ones are allowed again
  const ctx7 = testCtx({ allCfg: cfg, store, now: NOW + 7 * 24 * H + H });
  const r7 = await instagram.find(ctx7, { lang: "fr", langCfg: langs().fr });
  assert.ok(r7.hashtags.length > 0);
});

test("live without credentials makes no call; with them, only official Graph API hashtag endpoints, token in a header", async () => {
  const calls = [];
  const fetchImpl = async (u, init) => {
    calls.push({ url: String(u), auth: init.headers.authorization, method: init.method });
    const url = new URL(String(u));
    const body = url.pathname.endsWith("/ig_hashtag_search")
      ? { data: [{ id: `hid-${url.searchParams.get("q")}` }] }
      : { data: [{ id: `m-${url.pathname}`, caption: "3 years of French class and I froze at the bakery", media_type: "IMAGE", media_url: "https://cdn.example/x.jpg", permalink: `https://www.instagram.com/p/${url.pathname.split("/")[2]}${url.pathname.split("/")[3]}/`, timestamp: new Date(NOW - 3 * H).toISOString(), like_count: 100, comments_count: 4 }] };
    return { ok: true, status: 200, json: async () => body };
  };
  const cfg = allCfg();
  const http = makeHttp({ mode: "live", fetchImpl, env: { OKIRI_IG_GRAPH_TOKEN: "t0k" } });
  const noCreds = testCtx({ mode: "live", http, env: {}, drafterImpl: { draft: async () => null } });
  const r0 = await instagram.find(noCreds, { lang: "fr", langCfg: langs().fr });
  assert.match(r0.note, /not configured/);
  assert.equal(calls.length, 0);

  const store = new MemoryStore();
  const ctx = testCtx({ mode: "live", http, store, env: { OKIRI_IG_GRAPH_TOKEN: "t0k" }, drafterImpl: { draft: async () => null } });
  const langCfg = { ...langs().fr, accounts: { instagram: { ig_user_id: "17841400000000000" } } };
  const r = await instagram.find(ctx, { lang: "fr", langCfg });
  const c = cfg.engage.sources.instagram;
  assert.equal(r.hashtags.length, c.hashtags_per_run);
  assert.ok(calls.every((x) => x.method === "GET" && x.url.startsWith(`${c.graph_base}/`)));
  assert.ok(calls.every((x) => /\/(ig_hashtag_search|hid-[a-z]+\/(top_media|recent_media))\?/.test(x.url)), calls.map((x) => x.url).join("\n"));
  assert.ok(calls.every((x) => x.auth === "Bearer t0k" && !x.url.includes("t0k")), "token in the header, never the URL");
  assert.equal(calls.filter((x) => x.url.includes("ig_hashtag_search")).length, c.hashtags_per_run);
  assert.equal(r.posts[0].platform, "instagram");
  assert.equal(r.posts[0].thumbnail, "https://cdn.example/x.jpg");
  // hashtag ids are cached: a second run makes no search calls
  calls.length = 0;
  await instagram.find(ctx, { lang: "fr", langCfg });
  assert.equal(calls.filter((x) => x.url.includes("ig_hashtag_search")).length, 0);
  assert.deepEqual(hashtagsFor(c, "es", { name: "Spanish" }).slice(0, 2), ["learnspanish", "spanishlearning"]);
});

test("dry-run never reaches the network", async () => {
  const ctx = testCtx();
  await instagram.find(ctx, { lang: "fr", langCfg: langs().fr });
  assert.equal(ctx.http.calls.length, 0);
});
