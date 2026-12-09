import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { coldStartBuckets, pieceGenreFor, runDiscover, usableBuckets } from "../_shared/discover_agent.ts";
import type { DiscoverDeps } from "../_shared/discover_agent.ts";
import { StubLlm } from "../_shared/llm.ts";
import { MeteredLlm } from "../_shared/metered_llm.ts";
import { MemoryCaps, MemoryOriginals } from "../_shared/originals_memory.ts";
import { StubResearch } from "../_shared/research.ts";
import { StubStockProvider } from "../_shared/stock_images.ts";

const NOW = new Date("2026-12-07T10:00:00Z");

const PIECE = JSON.stringify({
  headline: "How the crêpe came to be",
  excerpt: "A thin pancake with a long story.",
  paragraphs: [
    "Long before cafés sold them on street corners, cooks in coastal kitchens poured thin batter onto hot stones.",
    "Stories say the first pale circle was an accident on a cold morning, and neighbours soon asked for more.",
    "Today the dish is folded, rolled or stacked, and every family guards a favourite filling.",
  ],
});
const STORY = JSON.stringify({
  headline: "The Last Lighthouse on Mars",
  excerpt: "A keeper waits for a ship.",
  paragraphs: Array.from({ length: 6 }, (_, i) => `Paragraph ${i} of the tale has ${"many quiet words about the red dust and the lonely lamp ".repeat(6)}`),
});

function setup(over: Partial<DiscoverDeps> = {}, script: ConstructorParameters<typeof StubLlm>[0] = {}) {
  const store = new MemoryOriginals();
  store.buckets = [
    { topic: "food", storyGenre: null, learners: 40, weight: 0.9 },
    { topic: "technology", storyGenre: "sci-fi", learners: 25, weight: 0.5 },
    { topic: "music", storyGenre: null, learners: 10, weight: 0.3 }, // three real buckets: the cold-start seed stays off
    { topic: "history", storyGenre: null, learners: 3, weight: 1 }, // below the k-anonymity floor
  ];
  const caps = new MemoryCaps();
  const stub = new StubLlm({ piece: PIECE, story: STORY, ideate: (_r, n) => JSON.stringify({ subjects: [`Crêpes of Brittany ${n}`, `Galettes ${n}`] }), ...script });
  const research = new StubResearch();
  const stock = new StubStockProvider();
  const d: DiscoverDeps = { store, research, llm: new MeteredLlm(stub, caps, () => "2026-12-07"), stock: [stock], resolveImages: (hints) => Promise.resolve(hints), caps, now: () => NOW, random: () => 0.1, ...over };
  return { d, store, caps, stub, research, stock };
}

Deno.test("buckets under the k-anonymity floor are ignored; unknown topics and genres are dropped", () => {
  const { usable, ignored } = usableBuckets([
    { topic: "food", storyGenre: null, learners: 5, weight: 0.2 },
    { topic: "food", storyGenre: null, learners: 4, weight: 0.9 },
    { topic: "not_a_topic", storyGenre: null, learners: 99, weight: 1 },
    { topic: "science", storyGenre: "made-up", learners: 99, weight: 1 },
    { topic: "music", storyGenre: null, learners: 50, weight: 0.8 },
  ]);
  assertEquals(usable.map((b) => b.topic), ["music", "food"]);
  assertEquals(ignored, 1);
});

Deno.test("the agent writes credited pieces and stories as shared originals with provenance", async () => {
  const { d, store } = setup();
  const stats = await runDiscover(d);
  assertEquals(stats.buckets, 3);
  assertEquals(stats.ignoredSmallBuckets, 1);
  assertEquals(stats.seedBuckets, 0);
  assert(stats.pieces >= 1);
  assertEquals(stats.stories, 1);
  const rows = [...store.rows.values()];
  const piece = rows.find((r) => r.kind === "discover")!;
  assertEquals(piece.provenance.origin, "web_research");
  assert(piece.provenance.sources.length >= CONFIG.discover.minSources);
  assert(piece.provenance.sources.some((s) => s.host === "en.wikipedia.org" && s.shareAlike));
  assertEquals(piece.provenance.outletName, null); // never attributed to an outlet
  assertEquals(piece.language, "en");
  assertEquals(piece.fullText, true);
  assertEquals(piece.images[0].origin, "wikimedia"); // freely licensed research image with credit
  assert(piece.images[0].credit.length > 0 && piece.images[0].license);
  assertEquals(piece.topics, ["food"]);
  assert(piece.expiresAt && Date.parse(piece.expiresAt) > NOW.getTime() + 300 * 86_400_000);
  const story = rows.find((r) => r.kind === "story")!;
  assertEquals(story.provenance.origin, "okiri_story");
  assertEquals(story.genre, "sci-fi");
  assertEquals(story.provenance.sources, []);
  assertEquals(story.images[0].origin, "stock");
});

Deno.test("interest data reaching the model carries no identifiers: only topics, genres and counts", async () => {
  const { d, stub } = setup();
  await runDiscover(d);
  for (const c of stub.calls) assert(!/learners|weight|user|install/i.test(c.user), c.task);
});

Deno.test("research with too few sources is dropped", async () => {
  const { d, store } = setup({ research: new StubResearch(1) });
  const stats = await runDiscover(d);
  assertEquals(stats.pieces, 0);
  assert(stats.droppedFewSources >= 1);
  assert(![...store.rows.values()].some((r) => r.kind === "discover"));
});

Deno.test("a piece that copies the research notes is dropped; an unsupported piece is dropped", async () => {
  const research = new StubResearch();
  const notes = (await research.research({ topic: "Crêpes", genre: "recipe", language: "en" })).facts;
  const copied = JSON.stringify({ headline: "Copied piece", paragraphs: [notes.join(" "), notes.join(" ")] });
  const a = setup({}, { piece: copied });
  const sa = await runDiscover(a.d);
  assertEquals(sa.pieces, 0);
  assert(sa.droppedOverlap >= 1);
  const b = setup({}, { judge: JSON.stringify({ supported: false }) });
  const sb = await runDiscover(b.d);
  assertEquals(sb.pieces, 0);
  assert(sb.droppedUnsupported >= 1);
});

Deno.test("duplicates of existing titles are not written again", async () => {
  const s = setup({}, { ideate: JSON.stringify({ subjects: ["Crêpes of Brittany", "Crêpes of Brittany"] }) });
  const first = await runDiscover(s.d);
  const second = await runDiscover(s.d);
  assert(first.pieces >= 1);
  assertEquals(second.pieces, 0);
  assert(second.droppedDuplicate >= 1);
});

Deno.test("daily piece cap and LLM budget stop the run; research cap is honoured", async () => {
  const capped = setup();
  capped.caps.globals.set("discover_piece|2026-12-07", CONFIG.costCaps.discoverDailyPieces);
  const s1 = await runDiscover(capped.d);
  assertEquals(s1.pieces + s1.stories, 0);
  assertEquals(s1.stopped, "piece_cap");
  const broke = setup();
  broke.caps.spent = CONFIG.costCaps.llmDailyBudgetMicroUsd;
  const s2 = await runDiscover(broke.d);
  assertEquals(s2.stopped, "budget");
  assertEquals(broke.stub.calls.length, 0);
  const noResearch = setup();
  noResearch.caps.globals.set("research|2026-12-07", CONFIG.costCaps.researchDailyCalls);
  const s3 = await runDiscover(noResearch.d);
  assertEquals(s3.stopped, "research_cap");
  assertEquals(noResearch.research.calls.length, 0);
});

Deno.test("max pieces per run and dry run", async () => {
  const many = setup();
  many.store.buckets = Array.from({ length: 12 }, (_, i) => ({ topic: CONFIG.newsTagging.topics[i], storyGenre: null, learners: 50, weight: 0.5 }));
  const stats = await runDiscover(many.d);
  assert(stats.pieces + stats.stories <= CONFIG.discover.maxPiecesPerRun);
  const dry = setup({ dry: true });
  await runDiscover(dry.d);
  assertEquals(dry.store.rows.size, 0);
});

Deno.test("piece genres follow the topic", () => {
  assertEquals(pieceGenreFor("food", 0), "recipe");
  assertEquals(pieceGenreFor("sports", 0), "sport_history");
  assert(CONFIG.discover.pieceGenres.includes(pieceGenreFor("world", 3)));
});

// MARK: Cold-start seed (beta: too few learners for any bucket to pass the k-anonymity floor).

const SEED_TOPICS = new Set(Object.values(CONFIG.discover.coldStartSeed).flat().map((b) => b.topic));
const seedOpts = (over: Partial<Parameters<typeof coldStartBuckets>[2] & object> = {}) => ({
  whenBelow: 3, topUpTo: 4, weight: 0.01, languages: ["xx"],
  seed: { xx: [
    { topic: "food", storyGenre: null }, { topic: "history", storyGenre: null }, { topic: "places", storyGenre: null },
    { topic: "sports", storyGenre: null }, { topic: "music", storyGenre: null }, { topic: "science", storyGenre: "sci-fi" },
  ] },
  ...over,
});

Deno.test("seed config: every enabled language has a seed of known topics and genres", () => {
  assert(CONFIG.discover.coldStartWhenBucketsBelow > 0);
  assert(CONFIG.discover.coldStartTopUpTo >= CONFIG.discover.coldStartWhenBucketsBelow);
  for (const lang of Object.keys(CONFIG.languages)) {
    const seed = CONFIG.discover.coldStartSeed[lang];
    assert(seed && seed.length >= CONFIG.discover.coldStartTopUpTo, lang);
    for (const b of seed) {
      assert(CONFIG.newsTagging.topics.includes(b.topic), b.topic);
      assert(b.storyGenre === null || CONFIG.discover.storyGenres.includes(b.storyGenre), String(b.storyGenre));
    }
  }
});

Deno.test("no real buckets: the run uses the cold-start seed and writes pieces and stories", async () => {
  const { d, store, stub } = setup();
  store.buckets = [];
  const stats = await runDiscover(d);
  assertEquals(stats.buckets, 0);
  assertEquals(stats.seedBuckets, CONFIG.discover.coldStartTopUpTo);
  assert(stats.pieces + stats.stories > 0);
  assert(stub.calls.length > 0);
  const rows = [...store.rows.values()];
  assert(rows.length > 0);
  for (const r of rows) {
    assertEquals(r.provenance.params.interest, "cold_start_seed");
    assert(SEED_TOPICS.has(r.topics[0]), r.topics[0]);
  }
  // Small (sub-floor) buckets still never drive anything, seed or not.
  const small = setup();
  small.store.buckets = [{ topic: "animals", storyGenre: null, learners: 4, weight: 1 }];
  const s2 = await runDiscover(small.d);
  assertEquals(s2.ignoredSmallBuckets, 1);
  assertEquals(s2.seedBuckets, CONFIG.discover.coldStartTopUpTo);
});

Deno.test("enough real buckets: the seed is not used", async () => {
  const { d, store } = setup();
  const stats = await runDiscover(d);
  assertEquals(stats.seedBuckets, 0);
  assert([...store.rows.values()].every((r) => r.provenance.params.interest === "learners"));
  const real = Array.from({ length: 3 }, (_, i) => ({ topic: ["food", "music", "places"][i], storyGenre: null, learners: 9, weight: 0.5 }));
  assertEquals(coldStartBuckets(real, NOW), []);
  assertEquals(coldStartBuckets([], NOW, seedOpts({ whenBelow: 0 })), []); // 0 turns the seed off
});

Deno.test("mixed: real buckets go first, the seed tops up behind them without repeating a real bucket", async () => {
  const real = [{ topic: "food", storyGenre: null, learners: 12, weight: 0.4 }];
  for (let slot = 0; slot < 6; slot++) {
    const at = new Date(NOW.getTime() + slot * CONFIG.discover.runEveryHours * 3_600_000);
    const seed = coldStartBuckets(real, at, seedOpts());
    assertEquals(seed.length, 3);
    assert(seed.every((b) => b.learners === 0 && b.weight < real[0].weight));
    assert(!seed.some((b) => b.topic === "food" && b.storyGenre === null));
  }
  const { d, store } = setup();
  store.buckets = [{ topic: "animals", storyGenre: null, learners: 20, weight: 0.2 }];
  const stats = await runDiscover(d);
  assertEquals(stats.buckets, 1);
  assertEquals(stats.seedBuckets, CONFIG.discover.coldStartTopUpTo - 1);
  const rows = [...store.rows.values()];
  assertEquals(rows[0].topics, ["animals"]); // the real bucket is served first
  assertEquals(rows[0].provenance.params.interest, "learners");
  assert(rows.slice(1).every((r) => r.provenance.params.interest === "cold_start_seed"));
});

Deno.test("the seed rotates between runs, drops unknown ids and is keyed by language data only", () => {
  const a = coldStartBuckets([], NOW, seedOpts());
  const b = coldStartBuckets([], new Date(NOW.getTime() + CONFIG.discover.runEveryHours * 3_600_000), seedOpts());
  assertEquals(a.length, 4);
  assertEquals(b.length, 4);
  assert(a.map((x) => x.topic).join() !== b.map((x) => x.topic).join());
  // Over a few runs every seed topic gets a turn.
  const covered = new Set<string>();
  for (let slot = 0; slot < 3; slot++) {
    for (const x of coldStartBuckets([], new Date(NOW.getTime() + slot * CONFIG.discover.runEveryHours * 3_600_000), seedOpts())) covered.add(x.topic);
  }
  assertEquals(covered.size, 6);
  const bad = coldStartBuckets([], NOW, seedOpts({ seed: { xx: [{ topic: "not_a_topic", storyGenre: null }, { topic: "food", storyGenre: "made-up" }] } }));
  assertEquals(bad, []);
  assertEquals(coldStartBuckets([], NOW, seedOpts({ languages: ["yy"] })), []); // a language with no seed adds nothing
});

Deno.test("seeded runs respect max pieces per run, the daily piece cap and the LLM budget", async () => {
  const many = setup({}, { ideate: (_r, n) => JSON.stringify({ subjects: [`Subject A ${n}`, `Subject B ${n}`] }), piece: (_r, n) => JSON.stringify({ ...JSON.parse(PIECE), headline: `Piece number ${n} about something new` }) });
  many.store.buckets = [];
  const s0 = await runDiscover(many.d);
  assert(s0.pieces + s0.stories > 0);
  assert(s0.pieces + s0.stories <= Math.min(CONFIG.discover.maxPiecesPerRun, CONFIG.costCaps.discoverDailyPieces));
  const capped = setup();
  capped.store.buckets = [];
  capped.caps.globals.set("discover_piece|2026-12-07", CONFIG.costCaps.discoverDailyPieces);
  const s1 = await runDiscover(capped.d);
  assertEquals(s1.pieces + s1.stories, 0);
  assertEquals(s1.stopped, "piece_cap");
  assertEquals(capped.store.rows.size, 0);
  const broke = setup();
  broke.store.buckets = [];
  broke.caps.spent = CONFIG.costCaps.llmDailyBudgetMicroUsd;
  const s2 = await runDiscover(broke.d);
  assertEquals(s2.stopped, "budget");
  assertEquals(broke.stub.calls.length, 0);
  const dry = setup({ dry: true });
  dry.store.buckets = [];
  await runDiscover(dry.d);
  assertEquals(dry.store.rows.size, 0);
});
