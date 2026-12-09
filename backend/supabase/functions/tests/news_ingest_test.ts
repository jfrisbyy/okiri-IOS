// FE-7: news from Perplexity search (news_ingest.ts). The search model is a stub;
// every reply here is placeholder English, never target-language text.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { StubLlm } from "../_shared/llm.ts";
import type { LlmRequest, StubReply } from "../_shared/llm.ts";
import { MeteredLlm } from "../_shared/metered_llm.ts";
import { parseNewsSearch, planNewsSearches, resultImage, runNewsIngest } from "../_shared/news_ingest.ts";
import type { NewsIngestDeps } from "../_shared/news_ingest.ts";
import { MemoryCaps, MemoryOriginals } from "../_shared/originals_memory.ts";
import type { NewsSearchDesk } from "../_shared/prompts.ts";
import { StubStockProvider } from "../_shared/stock_images.ts";

const NOW = new Date("2026-12-07T10:00:00Z");
const FACTS = ["The council voted on Tuesday.", "The vote was eight to three.", "Work starts next spring.", "A fund will protect old shops."];

function story(n: number, over: Record<string, unknown> = {}) {
  return {
    headline: `Placeholder story ${n} about a harbour market`, url: `https://www.harbourtimes.test/news/story-${n}`, outlet: "Harbour Times",
    publishedAt: "2026-12-07T08:00:00Z", countries: ["it"], language: "en", topics: ["politics"], facts: FACTS, ...over,
  };
}

function reply(stories: unknown[], cite = true, images: { imageUrl: string; originUrl: string | null; width: number | null; height: number | null }[] = []): StubReply {
  return {
    text: JSON.stringify({ stories }),
    citations: cite ? stories.map((s) => (s as { url: string }).url) : [],
    images,
  };
}

const INTL: NewsSearchDesk = { kind: "intl", country: null, topicLabel: null, domains: [] };

function setup(research: StubReply | ((req: LlmRequest, n: number) => StubReply), over: Partial<NewsIngestDeps> = {}) {
  const store = new MemoryOriginals();
  const caps = new MemoryCaps();
  const stub = new StubLlm({ research });
  const stock = new StubStockProvider();
  const deps: NewsIngestDeps = {
    store, llm: new MeteredLlm(stub, caps, () => "2026-12-07"), stock: [stock], caps, now: () => NOW, timeLeft: () => 100_000, ...over,
  };
  return { store, caps, stub, stock, deps };
}

Deno.test("a cited story becomes one shared original: notes as body, outlet = its domain, tree topics, 7-day expiry", async () => {
  const s = setup(reply([story(1)], true, [{ imageUrl: "https://img.harbourtimes.test/lead.jpg", originUrl: "https://www.harbourtimes.test/news/story-1", width: 1200, height: 800 }]));
  const stats = await runNewsIngest(s.deps);
  assertEquals(stats.inserted, 1);
  const row = [...s.store.rows.values()][0];
  assertEquals(row.kind, "news");
  assertEquals(row.body, FACTS.join("\n"));
  assertEquals(row.provenance.origin, "web_search");
  assertEquals(row.provenance.outletId, "harbourtimes.test");
  assertEquals(row.provenance.outletName, "Harbour Times");
  assertEquals(row.provenance.url, "https://www.harbourtimes.test/news/story-1");
  assertEquals(row.topics, ["politics"]);
  assertEquals(row.topicIds, [31]);
  assertEquals(row.countries, ["IT"]);
  assertEquals(row.expiresAt, new Date(Date.parse("2026-12-07T08:00:00Z") + CONFIG.originals.newsMaxAgeDays * 86_400_000).toISOString());
  assertEquals(row.images[0].origin, "search_result");
  assertEquals(row.images[0].credit, "Image: Harbour Times");
  assertEquals(stats.resultImages, 1);
  assertEquals([...s.store.newsSources.keys()], ["harbourtimes.test"], "the outlet is recorded as seen");
});

Deno.test("never invent: an uncited story, a malformed URL or thin notes are dropped", async () => {
  const s = setup({
    text: JSON.stringify({ stories: [story(1), story(2, { url: "not a url" }), story(3, { facts: ["one"] })] }),
    citations: ["https://www.harbourtimes.test/news/story-3"],
  });
  const stats = await runNewsIngest(s.deps);
  assertEquals(stats.inserted, 0);
  assertEquals(stats.uncited, CONFIG.newsSearch.intlSearchesPerRun);
  assertEquals(stats.tooFewFacts, CONFIG.newsSearch.intlSearchesPerRun);
});

Deno.test("a followed outlet narrows the search to its domain, and results off that domain are dropped", async () => {
  const s = setup((req) => reply(req.search?.domains?.length
    ? [story(1, { url: "https://sports.espn.com/a-1", outlet: "ESPN" }), story(2, { url: "https://other.example.com/b" })]
    : []));
  s.store.demand.outlet.set("espn.com", 9);
  s.store.approvedOutlets.add("espn.com"); // H5: demand alone never narrows a search
  const stats = await runNewsIngest(s.deps);
  const outletCall = s.stub.calls.find((c) => c.search?.domains?.length);
  assertEquals(outletCall?.search?.domains, ["espn.com"]);
  assertEquals(outletCall?.search?.recency, CONFIG.newsSearch.recency);
  assertEquals(outletCall?.model, CONFIG.newsSearch.model);
  assertEquals(stats.offDomain, 1);
  assertEquals([...s.store.rows.values()].map((r) => r.provenance.outletId), ["espn.com"]);
});

Deno.test("the plan: international first, then requested countries, outlets (batched) and domains, capped", async () => {
  const store = new MemoryOriginals();
  store.demand.country.set("US", 10).set("FR", 3).set("bad", 99);
  for (const [i, d] of ["a.com", "b.com", "c.com", "d.com", "e.com"].entries()) {
    store.demand.outlet.set(d, 10 - i);
    store.approvedOutlets.add(d); // H5: only approved (or organically cited) outlets become desks
  }
  store.demand.topic.set("12", 5).set("999999", 4);
  const desks = await planNewsSearches(store, NOW);
  assertEquals(desks.slice(0, CONFIG.newsSearch.intlSearchesPerRun).every((d) => d.kind === "intl"), true);
  assertEquals(desks.filter((d) => d.kind === "country").map((d) => d.country), ["US", "FR"]);
  const outlets = desks.filter((d) => d.kind === "outlet");
  assertEquals(outlets.map((d) => d.domains), [["a.com", "b.com", "c.com"], ["d.com", "e.com"]]);
  assertEquals(desks.filter((d) => d.kind === "topic").map((d) => d.topicLabel), ["Sports"]);
  assert(desks.length <= CONFIG.newsSearch.maxSearchesPerRun);
});

Deno.test("duplicates by URL and by near-identical headline are skipped across searches", async () => {
  const s = setup(reply([story(1), story(1), story(2, { headline: "Placeholder story 1 about a harbour market!" })]));
  const stats = await runNewsIngest(s.deps);
  assertEquals(stats.inserted, 1);
  assertEquals(stats.duplicates, 2 + 3 * (CONFIG.newsSearch.intlSearchesPerRun - 1));
});

Deno.test("no exact article image: leave the photo open for publisher lookup; stale stories and the daily search cap", async () => {
  const s = setup(reply([story(1), story(2, { publishedAt: "2026-11-20T00:00:00Z" })]));
  const stats = await runNewsIngest(s.deps);
  assertEquals(stats.inserted, 1);
  assertEquals(stats.stale, CONFIG.newsSearch.intlSearchesPerRun);
  const row = [...s.store.rows.values()][0];
  assertEquals(row.images, []);
  assertEquals(stats.stockImages, 0);

  const capped = setup(reply([story(1)]));
  capped.caps.globals.set("news_search|2026-12-07", CONFIG.newsSearch.dailySearchCap);
  const st = await runNewsIngest(capped.deps);
  assertEquals(st.stopped, "search_cap");
  assertEquals(capped.stub.calls.length, 0);
});

Deno.test("the daily budget stops the run cleanly; a dry run searches but writes nothing", async () => {
  const s = setup(reply([story(1)]));
  s.caps.spent = CONFIG.costCaps.llmDailyBudgetMicroUsd;
  assertEquals((await runNewsIngest(s.deps)).stopped, "budget");
  const d = setup(reply([story(1)]), { dry: true });
  const stats = await runNewsIngest(d.deps);
  assertEquals(stats.inserted, 1);
  assertEquals(d.store.rows.size, 0);
  assertEquals(d.store.newsSources.size, 0);
});

Deno.test("parse: model topics are validated; unknown language falls back; result images must be on the story's page or host", () => {
  const { hits } = parseNewsSearch(reply([story(1, { topics: ["made_up", "sports"], language: "zz-ZZ" })]) as never, INTL, NOW);
  assertEquals(hits[0].topics, ["sports"]);
  assertEquals(hits[0].topicIds, [12]);
  assertEquals(hits[0].language, CONFIG.newsSearch.defaultSourceLanguage);
  const leftover = parseNewsSearch(reply([story(1, { topics: ["health"] })]) as never, INTL, NOW).hits[0];
  assertEquals(leftover.topicIds, [CONFIG.newsTopicTree.fallbackNode], "a leftover slug falls back to the News domain");
  assertEquals(resultImage([{ imageUrl: "https://i.example.com/x.jpg", originUrl: "https://elsewhere.example.org/p", width: 1200, height: 600 }], "https://www.harbourtimes.test/a", "H"), null);
  assertEquals(resultImage([{ imageUrl: "https://i.example.com/x.jpg", originUrl: "https://www.harbourtimes.test/a", width: 100, height: 60 }], "https://www.harbourtimes.test/a", "H"), null, "too small");
});

Deno.test("the search prompt carries no learner data and asks for cited URLs only", async () => {
  const s = setup(reply([story(1)]));
  s.store.demand.country.set("US", 3);
  await runNewsIngest(s.deps);
  for (const c of s.stub.calls) {
    assert(c.system.includes("never invent a URL"));
    assert(!/u:|install|user/i.test(c.user));
  }
  assert(s.stub.calls.some((c) => c.user.includes("ISO 3166 code US")));
});

Deno.test("wave 2: the outlet's own photo is the default lead, credited 'Image: <outlet>'; stock only without one", async () => {
  assertEquals(CONFIG.newsSearch.returnImages, true, "outlet photos are on by default");
  const s = setup(reply([story(1)], true, [{ imageUrl: "https://img.harbourtimes.test/lead.jpg", originUrl: "https://www.harbourtimes.test/news/story-1", width: 1200, height: 800 }]));
  await runNewsIngest(s.deps);
  assertEquals(s.stub.calls[0].search?.images, true, "the search is asked for its result images");
  const row = [...s.store.rows.values()][0];
  assertEquals(row.images.length, 1, "no stock photo when the outlet's exists");
  assertEquals(row.images[0].credit, "Image: Harbour Times");
  assertEquals(row.images[0].license, "source");
  assertEquals(row.images[0].lead, true);
});

Deno.test("wave 2: the story's own publication date is kept, and an undated story stays undated (never the fetch time)", async () => {
  const s = setup(reply([
    story(1, { headline: "Alpha placeholder: the council approves a budget" }),
    story(2, { headline: "Bravo placeholder: a museum opens a new wing", publishedAt: undefined }),
    story(3, { headline: "Charlie placeholder: rail workers end a strike", publishedAt: "not a date" }),
  ]));
  await runNewsIngest(s.deps);
  const rows = [...s.store.rows.values()].sort((a, b) => a.headline.localeCompare(b.headline));
  assertEquals(rows.length, 3);
  assertEquals(rows[0].publishedAt, "2026-12-07T08:00:00.000Z");
  assertEquals(rows[1].publishedAt, null);
  assertEquals(rows[2].publishedAt, null);
  for (const r of rows) assertEquals(r.fetchedAt, NOW.toISOString(), "the fetch time is kept apart");
});

Deno.test("another article on the same outlet cannot supply this story's photo", () => {
  assertEquals(resultImage([{ imageUrl: "https://cdn.example.com/photo.jpg", originUrl: "https://publisher.test/other", width: 1200, height: 800 }], "https://publisher.test/story", "Publisher"), null);
});

Deno.test("a cited URL whose search title describes a different story is rejected", () => {
  const hit = story(1);
  const data = { text: JSON.stringify({ stories: [hit] }), citations: [hit.url],
    searchResults: [{ url: hit.url, title: "Election results from a different country", date: null }] };
  assertEquals(parseNewsSearch(data, INTL, NOW).hits.length, 0);
  data.searchResults[0].title = hit.headline + " | Harbour Times";
  assertEquals(parseNewsSearch(data, INTL, NOW).hits.length, 1);
});
