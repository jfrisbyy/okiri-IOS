import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { pieceGenreFor, runDiscover, usableBuckets } from "../_shared/discover_agent.ts";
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
    { topic: "history", storyGenre: null, learners: 3, weight: 1 }, // below the k-anonymity floor
  ];
  const caps = new MemoryCaps();
  const stub = new StubLlm({ piece: PIECE, story: STORY, ideate: (_r, n) => JSON.stringify({ subjects: [`Crêpes of Brittany ${n}`, `Galettes ${n}`] }), ...script });
  const research = new StubResearch();
  const stock = new StubStockProvider();
  const d: DiscoverDeps = { store, research, llm: new MeteredLlm(stub, caps, () => "2026-12-07"), stock: [stock], caps, now: () => NOW, random: () => 0.1, ...over };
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
  assertEquals(stats.buckets, 2);
  assertEquals(stats.ignoredSmallBuckets, 1);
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

Deno.test("max pieces per run, dry run and empty interest", async () => {
  const many = setup();
  many.store.buckets = Array.from({ length: 12 }, (_, i) => ({ topic: CONFIG.newsTagging.topics[i], storyGenre: null, learners: 50, weight: 0.5 }));
  const stats = await runDiscover(many.d);
  assert(stats.pieces + stats.stories <= CONFIG.discover.maxPiecesPerRun);
  const dry = setup({ dry: true });
  await runDiscover(dry.d);
  assertEquals(dry.store.rows.size, 0);
  const none = setup();
  none.store.buckets = [];
  assertEquals((await runDiscover(none.d)).pieces, 0);
  assertEquals(none.stub.calls.length, 0);
});

Deno.test("piece genres follow the topic", () => {
  assertEquals(pieceGenreFor("food", 0), "recipe");
  assertEquals(pieceGenreFor("sports", 0), "sport_history");
  assert(CONFIG.discover.pieceGenres.includes(pieceGenreFor("world", 3)));
});
