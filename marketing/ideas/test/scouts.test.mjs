import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { SCOUT_REGISTRY } from "../scouts/index.mjs";
import { upcoming } from "../scouts/calendar.mjs";
import { makeHttp, DryRunError } from "../http.mjs";
import { MemoryStore } from "../store.mjs";
import { cfg, fixtureScoutCfg, langs, NOW, tmpDir } from "./helpers.mjs";
import { MARKETING_DIR } from "../config.mjs";

function ctxFor(lang, over = {}) {
  return {
    cfg: over.cfg ?? cfg(), lang, langCfg: langs()[lang], day: "2026-12-08", now: NOW, mode: over.mode ?? "dry-run",
    http: over.http ?? makeHttp({ mode: "dry-run" }), store: over.store ?? new MemoryStore(), env: over.env ?? {},
    marketingDir: MARKETING_DIR, llm: over.llm,
  };
}

function stubFetch(routes) {
  const seen = [];
  const impl = async (url, init) => {
    seen.push({ url: String(url), headers: init.headers });
    const u = new URL(url);
    const body = routes(u);
    return { ok: body !== null, status: body === null ? 500 : 200, json: async () => body };
  };
  return { impl, seen };
}

test("every scout yields valid mock finds in dry-run for fr and es, without touching the network", async () => {
  for (const lang of ["fr", "es"]) {
    const http = makeHttp({ mode: "dry-run" });
    for (const [name, scout] of Object.entries(SCOUT_REGISTRY)) {
      const finds = await scout.find(ctxFor(lang, { http, cfg: cfg({ scouts: { frequency: { file: "nope/{lang}.json" }, calendar: { file: "nope/{lang}.json" }, comments: { file: "nope/{lang}.jsonl" }, rhymes: { file: "nope/{lang}.json" } } }) }));
      assert.ok(finds.length > 0, `${name} ${lang}`);
      for (const f of finds) {
        assert.equal(f.lang, lang);
        assert.equal(f.scout, name);
        assert.ok(f.mock, "dry-run finds are marked mock");
        assert.match(f.source.title, /^\[mock\]/, "mock text is an English placeholder, never target-language text");
        assert.ok(f.rights_tier && f.audio);
      }
    }
    assert.equal(http.calls.length, 0);
  }
});

test("English-source modes exist for viral and sports", async () => {
  const viral = await SCOUT_REGISTRY.viral.find(ctxFor("fr"));
  assert.ok(viral.some((f) => f.source_language === "en"));
  const sports = await SCOUT_REGISTRY.sports.find(ctxFor("es"));
  assert.ok(sports.some((f) => f.source_language === "en"));
});

test("dry-run http refuses every call", async () => {
  const http = makeHttp({ mode: "dry-run" });
  await assert.rejects(() => http.getJson("https://api.dailymotion.com/videos"), DryRunError);
});

test("viral live: Dailymotion trending in the target language plus English-source searches", async () => {
  const { impl, seen } = stubFetch((u) => ({ list: [{ id: `x${u.searchParams.get("languages")}`, title: "T", url: `https://www.dailymotion.com/video/x${u.searchParams.get("search") ?? "t"}`, thumbnail_360_url: "https://img/x.jpg", created_time: 1765000000, views_total: 120000 }] }));
  const finds = await SCOUT_REGISTRY.viral.find(ctxFor("es", { mode: "live", http: makeHttp({ mode: "live", fetchImpl: impl }) }));
  assert.ok(seen.some((s) => s.url.includes("languages=es") && s.url.includes("sort=trending")));
  assert.ok(seen.some((s) => s.url.includes("languages=en")));
  const en = finds.filter((f) => f.source_language === "en");
  assert.ok(en.length >= 1);
  assert.equal(finds[0].source.thumbnail, "https://img/x.jpg");
  assert.ok(finds[0].signal > 0.6 && finds[0].signal < 0.8);
});

test("news live: backend search with a bearer token from env, NewsAPI-shaped answer", async () => {
  const { impl, seen } = stubFetch((u) => ({ articles: [{ source: { name: "Outlet" }, title: `Story ${u.searchParams.get("q")}`, description: "d", url: `https://news.example/${u.searchParams.get("q")}`, urlToImage: "https://img/n.jpg", publishedAt: "2026-12-08T10:00:00Z" }] }));
  const c = ctxFor("fr", { mode: "live", http: makeHttp({ mode: "live", fetchImpl: impl, env: { OKIRI_NEWS_SEARCH_URL: "https://backend.example/news", OKIRI_NEWS_SEARCH_TOKEN: "tok" } }), env: { OKIRI_NEWS_SEARCH_URL: "https://backend.example/news" } });
  const finds = await SCOUT_REGISTRY.news.find(c);
  assert.ok(finds.length > 0);
  assert.equal(seen[0].headers.authorization, "Bearer tok");
  assert.ok(seen.every((s) => s.url.includes("language=en")), "fr.json has no news_queries, so only the English-source mode runs");
  assert.equal(finds[0].source.published_at, "2026-12-08T10:00:00Z");
  assert.equal(finds[0].source_language, "en");
  await assert.rejects(() => SCOUT_REGISTRY.news.find({ ...c, env: {} }), /OKIRI_NEWS_SEARCH_URL/);
});

test("discover live parses the backend's items (no token needed when none is set)", async () => {
  const { impl } = stubFetch(() => ({ items: [{ id: "d1", title: "A legend", url: "https://d.example/1", image: "https://img/d.jpg", summary_en: "x" }] }));
  const finds = await SCOUT_REGISTRY.discover.find(ctxFor("es", { mode: "live", http: makeHttp({ mode: "live", fetchImpl: impl }), env: { OKIRI_DISCOVER_URL: "https://backend.example/discover" } }));
  assert.equal(finds[0].key, "discover:d1");
  assert.equal(finds[0].type, "story");
});

test("calendar: entries in the look-ahead window, wrapping the year, expiring the day after", async () => {
  const up = upcoming([{ id: "a", date: "12-12" }, { id: "b", date: "06-01" }, { id: "c", date: "01-02" }, { id: "d", date: "2026-12-20" }], "2026-12-08", 30);
  assert.deepEqual(up.map((e) => e.on), ["2026-12-12", "2026-12-20", "2027-01-02"]);
  const finds = await SCOUT_REGISTRY.calendar.find(ctxFor("es", { cfg: fixtureScoutCfg() }));
  assert.deepEqual(finds.map((f) => f.key), ["cal:2026-12-12:soon"]);
  assert.equal(finds[0].expires_at, "2026-12-13T00:00:00Z");
});

test("frequency: walks the list with a stored cursor and wraps", async () => {
  const store = new MemoryStore();
  const c = ctxFor("es", { cfg: fixtureScoutCfg(), store });
  const a = await SCOUT_REGISTRY.frequency.find(c);
  const b = await SCOUT_REGISTRY.frequency.find(c);
  assert.deepEqual(a.map((f) => f.frequency_rank), [1, 2, 3, 4]);
  assert.deepEqual(b.map((f) => f.frequency_rank), [5]);
  assert.equal((await store.getDoc("frequency-cursor-es")).next, 0);
});

test("comments: reads the Listener's file, recent questions only, most liked first", async () => {
  const dir = tmpDir("comments");
  const file = path.join(dir, "es.jsonl");
  const rows = [
    { id: "1", platform: "tiktok", text: "q1", text_en: "what does it mean?", likes: 3, at: "2026-12-07T10:00:00Z" },
    { id: "2", platform: "instagram", text: "q2", text_en: "how do you say it?", likes: 40, at: "2026-12-08T10:00:00Z" },
    { id: "3", platform: "tiktok", text: "old", likes: 99, at: "2026-10-01T10:00:00Z" },
    { id: "4", platform: "tiktok", text: "not a question", is_question: false, likes: 9, at: "2026-12-08T10:00:00Z" },
  ];
  fs.writeFileSync(file, rows.map((r) => JSON.stringify(r)).join("\n") + "\n");
  const finds = await SCOUT_REGISTRY.comments.find(ctxFor("es", { cfg: cfg({ scouts: { comments: { file: path.join(dir, "{lang}.jsonl") } } }) }));
  assert.deepEqual(finds.map((f) => f.key), ["comment:instagram:2", "comment:tiktok:1"]);
  assert.equal(finds[0].summary_en, "how do you say it?");
});

test("pronunciation live asks the LLM adapter for traps", async () => {
  const llm = { proposeTraps: async ({ count }) => Array.from({ length: count }, (_, i) => ({ key: `t${i}`, title_en: `Trap ${i}`, summary_en: "s" })) };
  const finds = await SCOUT_REGISTRY.pronunciation.find(ctxFor("es", { mode: "live", llm, http: makeHttp({ mode: "live", fetchImpl: async () => { throw new Error("no"); } }) }));
  assert.equal(finds.length, cfg().scouts.pronunciation.per_run);
  assert.equal(finds[0].rights_tier, "original");
});

test("rhymes: verified public-domain items only, a wrapping cursor, sensitivity flags carried", async () => {
  const store = new MemoryStore();
  const c = ctxFor("fr", { store });
  const data = JSON.parse(fs.readFileSync(path.join(MARKETING_DIR, "ideas", "data", "rhymes", "fr.json"), "utf8"));
  const { pitchable } = await import("../scouts/rhymes.mjs");
  const ok = pitchable(data.items);
  assert.ok(ok.length >= 8, "French has 8-12 verified candidates");
  for (const it of data.items) {
    assert.match(it.source.url ?? "", /^https:\/\//, it.id);
    assert.match(it.source.license ?? "", /public domain/, it.id);
  }
  const seen = new Set();
  const first = (await SCOUT_REGISTRY.rhymes.find(c)).map((f) => f.key);
  assert.deepEqual((await SCOUT_REGISTRY.rhymes.find(c)).map((f) => f.key), first, "same day, same items");
  for (let i = 0; i < Math.ceil(ok.length / c.cfg.scouts.rhymes.per_run) + 1; i++) {
    c.day = `2026-12-${String(10 + i).padStart(2, "0")}`;
    for (const f of await SCOUT_REGISTRY.rhymes.find(c)) {
      assert.equal(f.type, "rhyme");
      assert.equal(f.freshness, "evergreen");
      assert.ok(!f.mock);
      assert.ok(!/[«»]/.test(f.source.title), "English title only before the language check");
      seen.add(f.rhyme.id);
      if (f.rhyme.id === "loup-agneau") assert.deepEqual(f.flags, ["violence"]);
    }
  }
  assert.equal(seen.size, ok.length, "the cursor walks every item and wraps");
  const ht = JSON.parse(fs.readFileSync(path.join(MARKETING_DIR, "ideas", "data", "rhymes", "ht.json"), "utf8"));
  assert.ok(ht.items.some((it) => it.source.verified === false), "unverified items stay in the file");
  assert.ok(pitchable(ht.items).every((it) => it.source.verified === true));
  assert.ok(ht.items.filter((it) => it.kind === "proverb").every((it) => /native review/.test(it.modern_spelling.status)));
});
