import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { runNewsIngest } from "../_shared/news_ingest.ts";
import type { HttpFetcher, HttpResult, NewsIngestDeps } from "../_shared/news_ingest.ts";
import { MemoryCaps, MemoryOriginals } from "../_shared/originals_memory.ts";
import { StubLlm } from "../_shared/llm.ts";
import { StubStockProvider } from "../_shared/stock_images.ts";
import { outlet, SOURCE_PARAGRAPHS } from "./originals_fixtures.ts";

const NOW = new Date("2026-12-07T10:00:00Z");

const FEED = `<rss version="2.0" xmlns:media="http://search.yahoo.com/mrss/"><channel><title>Harbour Times</title>
<item><title>Port Alder votes to rebuild its harbour market</title><link>https://harbourtimes.example.test/a1?utm_source=rss</link>
<description>The council ended a decade of argument.</description><pubDate>Mon, 07 Dec 2026 08:00:00 GMT</pubDate><category>Politics</category>
<media:content url="https://img.harbourtimes.example.test/lead.jpg" medium="image" width="1600" height="900"/></item>
<item><title>Port Alder votes to rebuild harbour market</title><link>https://harbourtimes.example.test/a1-dup</link><pubDate>Mon, 07 Dec 2026 06:30:00 GMT</pubDate></item>
<item><title>Local team wins the cup final</title><link>https://harbourtimes.example.test/sport/a2</link><description>Goal in extra time.</description><pubDate>Mon, 07 Dec 2026 07:00:00 GMT</pubDate></item>
<item><title>Old story from last month</title><link>https://harbourtimes.example.test/a3</link><pubDate>Mon, 02 Nov 2026 07:00:00 GMT</pubDate></item>
<item><title>Something odd happened somewhere</title><link>https://harbourtimes.example.test/a4</link><pubDate>Mon, 07 Dec 2026 06:00:00 GMT</pubDate></item>
</channel></rss>`;

const ARTICLE = (n: number) => `<html lang="en"><head><meta property="og:image" content="https://img.harbourtimes.example.test/og${n}.jpg"></head><body><article>${
  SOURCE_PARAGRAPHS.map((p) => `<p>${p}</p>`).join("")
}</article></body></html>`;

class FakeHttp implements HttpFetcher {
  requests: string[] = [];
  robots = "User-agent: *\nDisallow: /sport/\n";
  get(url: string): Promise<HttpResult> {
    this.requests.push(url);
    if (url.endsWith("/robots.txt")) return Promise.resolve({ ok: true, status: 200, text: this.robots, url });
    if (url.endsWith("rss.xml")) return Promise.resolve({ ok: true, status: 200, text: FEED, url });
    if (url.includes("a4")) return Promise.resolve({ ok: false, status: 404, text: "", url });
    return Promise.resolve({ ok: true, status: 200, text: ARTICLE(this.requests.length), url });
  }
}

function deps(over: Partial<NewsIngestDeps> = {}) {
  const store = new MemoryOriginals();
  store.outlets = [outlet()];
  const http = new FakeHttp();
  const stock = new StubStockProvider();
  const caps = new MemoryCaps();
  const d: NewsIngestDeps = { store, http, stock: [stock], llm: null, caps, now: () => NOW, sleep: () => Promise.resolve(), timeLeft: () => 100_000, ...over };
  return { d, store, http, stock, caps };
}

Deno.test("ingest: dedupes, skips stale items, extracts text and images where allowed, expires in 7 days", async () => {
  const { d, store, http } = deps();
  const stats = await runNewsIngest(d);
  assertEquals(stats.outlets, 1);
  assertEquals(stats.duplicates, 1);
  assertEquals(stats.inserted, 3); // a1, sport a2, a4 (a3 is a month old and dropped)
  const rows = [...store.rows.values()];
  const a1 = rows.find((r) => r.headline.startsWith("Port Alder votes to rebuild its"))!;
  assertEquals(a1.fullText, true);
  assert(a1.body.includes("old harbour market"));
  assertEquals(a1.canonicalUrl, "https://harbourtimes.example.test/a1");
  assertEquals(a1.images[0].lead, true);
  assertEquals(a1.images[0].origin, "article"); // og:image of the page, outlet allowed images
  assertEquals(a1.topics[0], "politics");
  assertEquals(a1.expiresAt, "2026-12-14T08:00:00.000Z");
  assertEquals(a1.provenance.outletName, "Harbour Times");
  assertEquals(a1.language, "en");
  assert(http.requests.some((u) => u.endsWith("/robots.txt")));
  assertEquals(store.polls, [{ id: "harbour-times", ok: true }]);
});

Deno.test("ingest: robots.txt Disallow keeps an article page from being fetched (excerpt only)", async () => {
  const { d, store, http } = deps();
  const stats = await runNewsIngest(d);
  assertEquals(stats.robotsBlocked, 1);
  assert(!http.requests.includes("https://harbourtimes.example.test/sport/a2"));
  const sport = [...store.rows.values()].find((r) => r.headline.startsWith("Local team"))!;
  assertEquals(sport.fullText, false);
  assertEquals(sport.body, "");
  assertEquals(sport.excerpt, "Goal in extra time.");
  assertEquals(sport.topics, ["sports"]);
});

Deno.test("ingest: outlets without extraction permission store headline + excerpt only and never fetch article pages", async () => {
  const { d, store, http } = deps();
  store.outlets = [outlet({ extractionAllowed: false })];
  await runNewsIngest(d);
  assert(http.requests.every((u) => u.endsWith("rss.xml")));
  assert([...store.rows.values()].every((r) => r.body === "" && !r.fullText));
});

Deno.test("ingest: when the outlet's images are not allowed, a licensed stock photo leads (with credit), never the outlet's image", async () => {
  const { d, store, stock } = deps();
  store.outlets = [outlet({ imagesAllowed: false })];
  const stats = await runNewsIngest(d);
  assertEquals(stats.stockImages, stats.inserted);
  for (const r of store.rows.values()) {
    assertEquals(r.images.length, 1);
    assertEquals(r.images[0].origin, "stock");
    assert(r.images[0].credit.startsWith("Photo:"));
    assert(r.images[0].creditUrl);
  }
  assert(stock.calls.includes("scenic landscape") === false); // topic-specific queries, not a fixed one
  assert(stock.calls.length >= 1);
});

Deno.test("ingest: an item with no usable image falls back to stock even when outlet images are allowed", async () => {
  const { d, store } = deps();
  const stats = await runNewsIngest(d);
  const sport = [...store.rows.values()].find((r) => r.headline.startsWith("Local team"))!;
  assertEquals(sport.images[0].origin, "stock");
  assert(stats.stockImages >= 1);
});

Deno.test("ingest: the classifier handles items the rules cannot tag, within its cap", async () => {
  const llm = new StubLlm({ classify: JSON.stringify({ topics: ["science", "bogus"] }) });
  const { d, store, caps } = deps({ llm });
  const stats = await runNewsIngest(d);
  const odd = [...store.rows.values()].find((r) => r.headline.startsWith("Something odd"))!;
  assertEquals(odd.topics, ["science"]);
  assert(stats.classified >= 1);
  assertEquals(caps.globals.get("classifier|2026-12-07"), llm.calls.length);
});

Deno.test("ingest: a failing feed is recorded and counted; a second run adds nothing new", async () => {
  const bad = deps();
  bad.http.get = () => Promise.resolve({ ok: false, status: 500, text: "", url: "" });
  const stats = await runNewsIngest(bad.d);
  assertEquals(stats.feedErrors, 1);
  assertEquals(bad.store.polls, [{ id: "harbour-times", ok: false }]);
  const { d } = deps();
  const first = await runNewsIngest(d);
  const second = await runNewsIngest(d);
  assert(first.inserted > 0);
  assertEquals(second.inserted, 0);
});

Deno.test("ingest: dry run writes nothing; expired items are purged after a real run", async () => {
  const dry = deps({ dry: true });
  const stats = await runNewsIngest(dry.d);
  assert(stats.inserted > 0);
  assertEquals(dry.store.rows.size, 0);
  assertEquals(dry.store.polls.length, 0);
  const real = deps();
  await real.store.insert({ ...(await import("./originals_fixtures.ts")).original({ canonicalUrl: "https://old.example.test/x", expiresAt: "2026-11-01T00:00:00Z" }) });
  await runNewsIngest(real.d);
  assert(![...real.store.rows.values()].some((r) => r.canonicalUrl === "https://old.example.test/x"));
});
