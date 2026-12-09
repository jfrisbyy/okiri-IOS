import assert from "node:assert/strict";
import { execFileSync } from "node:child_process";
import { readFileSync } from "node:fs";
import { register } from "node:module";
import { fileURLToPath } from "node:url";
import * as db from "../../node-test-shim/fake_supabase.mjs";

const s06 = "0d19055578be35a8f4bad5be8c12d103cec221ca";
const root = new URL("../../../../", import.meta.url);
const git = (...args) => execFileSync("git", args, {
  cwd: fileURLToPath(root), encoding: "utf8", maxBuffer: 16 * 1024 * 1024,
});
const pinned = (path) => git("show", `${s06}:${path}`);
const histogram = (rows, label) => {
  const counts = new Map();
  for (const row of rows) {
    const key = label(row);
    counts.set(key, (counts.get(key) ?? 0) + 1);
  }
  return Object.fromEntries([...counts.entries()].sort(([left], [right]) => left.localeCompare(right)));
};

const cataloguePaths = git("ls-tree", "-r", "--name-only", s06, "backend/seed/catalogue")
  .trim().split("\n").filter((path) => path.endsWith(".jsonl"));
const editions = new Set();
const catalogue = {};
let globalStorybooks;
for (const path of cataloguePaths) {
  const rows = pinned(path).trim().split("\n").map((line) => JSON.parse(line));
  const french = rows.filter(({ language }) => language === "fr");
  if (path.endsWith("/global_storybooks.jsonl")) {
    globalStorybooks = { allLanguages: rows.length, french: french.length,
      amharic: rows.filter(({ language }) => language === "am").length };
  }
  if (!french.length) continue;
  const distinct = french.filter(({ collection, id }) => {
    const key = `${collection}/${id}`;
    if (editions.has(key)) return false;
    editions.add(key);
    return true;
  });
  catalogue[path] = {
    rows: french.length,
    distinct: distinct.length,
    byFormatSet: histogram(distinct, ({ formats }) => formats.join("+")),
    byCatalogueReadingLevel: histogram(distinct, ({ notes }) => notes.match(/(?:^|; )Level (\d+)(?:;|$)/i)?.[1] ?? "unknown"),
    byStorefrontBlockClaim: histogram(distinct, ({ storefront_blocks }) => storefront_blocks.join("+") || "none listed"),
    byAudienceHint: histogram(distinct, ({ kids_suitable }) => kids_suitable),
    byStrictPublicDomainClaim: histogram(distinct, ({ strict_pd_pass }) => String(strict_pd_pass)),
  };
}
assert.deepEqual(globalStorybooks, { allLanguages: 326, french: 29, amharic: 29 });
assert.equal(editions.size, 4575);

const frenchSeed = (name, property) => JSON.parse(pinned(`backend/seed/content_seeds/${name}.json`))[property]
  .filter(({ language }) => language === "fr");
const channels = frenchSeed("channels", "channels");
const outlets = frenchSeed("news", "outlets");
const collections = frenchSeed("texts", "collections");
const seedHints = {
  channelsByAudience: histogram(channels, ({ audience }) => audience),
  outletsByReuseHint: histogram(outlets, ({ reuse }) => reuse),
  collectionsByFormat: histogram(collections, ({ media }) => media),
};

// Read the checked-in Swift literals and verify the gate and first page category.
const newsService = pinned("ios/Okiri/Services/NewsService.swift");
const sampleRows = [...newsService.matchAll(/NewsArticle\(id: "(n\d+)".*?region: \.(\w+),.*?level: \.(\w+)\)/g)]
  .map(([, id, region, level]) => ({ id, region, level }));
const distinctSamples = [...new Map(sampleRows.map((row) => [row.id, row])).values()];
const reading = pinned("ios/Okiri/Models/ReadingContent.swift");
const readingRows = [...reading.matchAll(/ReadingPiece\(id: "(r\d+)"[^\n]*?category: \.(\w+), region: \.(\w+),[^\n]*?level: \.(\w+)/g)]
  .map(([, id, format, region, level]) => ({ id, format, region, level }));
const distinctReading = [...new Map(readingRows.map((row) => [row.id, row])).values()];
const bridgeMax = pinned("ios/Okiri/Services/Tuning.swift").match(/readingBridgeMaxLevel: CEFRLevel = \.(\w+)/)?.[1];
assert.equal(bridgeMax, "A2");
const readingBridge = distinctReading.filter(({ level }) => level === "A1" || level === bridgeMax);
assert.equal(distinctReading.length, 9);
assert.equal(readingBridge.length, 3);
assert.match(newsService, /feedMayUseSamples: Bool \{ !ProxyClient\.isAvailable \}/);
assert.match(newsService, /case all, politics/);
assert.match(pinned("ios/Okiri/Models/TargetLanguageConfig.swift"), /newsCategories: NewsCategory\.allCases/);
assert.match(pinned("ios/Okiri/Models/WatchCatalog.swift"), /curatedEntries: \[String: \[CuratedEntry\]\] = \[:\]/);
assert.equal(distinctSamples.length, 8);

// Run the real S06 reader and feed handler with an empty database port. This uses
// the checked-in registry and never contacts the deployed project or a provider.
git("diff", "--exit-code", s06, "--", "backend/supabase/functions");
register("../../node-test-shim/hooks.mjs", import.meta.url);
const environment = { SUPABASE_URL: "https://fixture.invalid", SUPABASE_SERVICE_ROLE_KEY: "fixture" };
let feed;
globalThis.Deno = { serve: (handler) => { feed = handler; }, env: { get: (name) => environment[name] } };
globalThis.fetch = () => { throw new Error("unexpected network call during the checked-in replay"); };
db.setRpcResolver(() => ({ data: [], error: null }));
await import("../../../supabase/functions/feed/index.ts");
const baseRequest = JSON.parse(readFileSync(new URL("../../../supabase/functions/tests/fixtures/feed_v2_request.json", import.meta.url)));
const request = (starter) => new Request("https://fixture.invalid/feed", {
  method: "POST",
  body: JSON.stringify({ ...baseRequest, level: "A1", starter, country: "FR", news: { ...baseRequest.news, countryCode: "FR" } }),
});
const feedReplay = [];
for (const starter of [true, false]) {
  db.log.length = 0;
  const response = await feed(request(starter));
  const page = await response.json();
  assert.equal(response.status, 200, JSON.stringify(page));
  assert.equal(page.items.length, 0);
  const rpcNames = [...new Set(db.log.flatMap(({ rpc }) => rpc ? [rpc] : []))].sort();
  assert.deepEqual(rpcNames, [
    "discover_candidates_v2", "feed_candidates_v2", "news_candidates_v2", "official_candidates", "reverse_candidates",
  ]);
  const pool = db.log.find(({ rpc }) => rpc === "feed_candidates_v2").args.p;
  const news = db.log.find(({ rpc }) => rpc === "news_candidates_v2").args.p;
  assert.equal(pool.language, "fr");
  assert.equal(pool.starter, starter);
  assert.equal(pool.country, "FR");
  assert.equal(news.countryCode, "FR");
  feedReplay.push({ starter, items: page.items.length, rpcNames });
}
const controlVideo = {
  id: "XXXXXXXXXXX", title: "Synthetic supply control", topic: "culture", kind: "short",
  channel_id: null, channel_title: "Synthetic fixture", duration_seconds: 20,
  thumbnail_url: null, published_at: null, audio_match: "target", requires_target_transcript: false,
  clip_start: null, clip_end: null, estimated_band: "A1", difficulty_score: null, starter_band: null,
  learner_friendly: null, topics: [], item_counts: null, channel_counts: null, source_score: 1,
};
db.setRpcResolver((name) => ({
  data: name === "feed_candidates_v2" ? ["fresh", "trending"].map((source) => ({ ...controlVideo, source })) : [],
  error: null,
}));
const control = await feed(request(true));
assert.equal(control.status, 200);
const { items: controlItems } = await control.json();
assert.deepEqual(controlItems.map(({ id, level }) => [id, level]), [[`yt:${controlVideo.id}`, "A1"]]);
assert(["fresh", "trending"].includes(controlItems[0].origin.source));
const registry = JSON.parse(pinned("backend/supabase/functions/_shared/active_target_packs.json"));
assert.equal(registry.targets.length, 0);
const { packedStarterMediaTarget } = await import("../../../supabase/functions/_shared/target_pack.ts");
const { readActiveStarterMediaExcerpt } = await import("../../../supabase/functions/_shared/starter_transforms.ts");
const scope = { targetLanguage: "fr", audience: "personal", storefront: "FR", playbackCountry: "FR" };
assert.equal(packedStarterMediaTarget("fr"), undefined);
assert.equal(readActiveStarterMediaExcerpt({ ...scope, itemId: "fr/0008" }, scope), null);

const fourUses = (ordinaryPlayOrRead) => ({ ordinaryPlayOrRead, captions: 0, annotation: 0, exactReturn: 0 });
console.log(JSON.stringify({
  pinnedRevision: s06,
  checkedInCatalogueDistinctFrenchEditions: editions.size,
  globalStorybooks,
  catalogue,
  seedHints,
  checkedInActiveRegistryEntries: registry.targets.length,
  replayScope: scope,
  isolatedEmptyDatabaseFeed: feedReplay,
  isolatedSupplyControl: { rows: 2, distinctItems: controlItems.length, level: controlItems[0].level, starterRows: 0 },
  checkedInConfiguredPersonalSupply: fourUses(0),
  deployedPersonalSupply: "unknown; this replay uses an empty local port",
  separateNativeReadShelf: {
    locked: fourUses(0),
    foundation: fourUses(readingBridge.length),
    unlocked: fourUses(distinctReading.length),
    byLevel: histogram(distinctReading, ({ level }) => level),
    byRegion: histogram(distinctReading, ({ region }) => region),
    byFormat: histogram(distinctReading, ({ format }) => format),
  },
  unconfiguredOnly: {
    sampleSource: "Okiri (sample)",
    ...fourUses(distinctSamples.length),
    byLevel: histogram(distinctSamples, ({ level }) => level),
    byArticleRegion: histogram(distinctSamples, ({ region }) => region),
    curatedVideos: 0,
  },
}, null, 2));
