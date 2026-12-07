import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { parseFeed, parseFeedDate } from "../_shared/rss.ts";

const NOW = new Date("2026-12-07T12:00:00Z");

const RSS = `<?xml version="1.0" encoding="UTF-8"?>
<rss version="2.0" xmlns:media="http://search.yahoo.com/mrss/" xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:content="http://purl.org/rss/1.0/modules/content/">
<channel><title>Harbour Times</title><language>en-GB</language>
<item>
  <title><![CDATA[Port Alder votes &amp; rebuilds]]></title>
  <link>https://harbourtimes.example.test/a1?utm_source=rss</link>
  <description><![CDATA[<p>The council <b>ended</b> a decade&nbsp;of argument.</p><img src="https://img.example.test/in-desc.jpg" width="640" height="360">]]></description>
  <pubDate>Mon, 07 Dec 2026 08:00:00 GMT</pubDate>
  <category>Politics</category><category>World</category>
  <dc:creator>Jo Writer</dc:creator>
  <media:content url="https://img.example.test/big.jpg" medium="image" width="1600" height="900"><media:credit>Reuters</media:credit></media:content>
  <media:content url="https://img.example.test/small.jpg" medium="image" width="300" height="200"/>
</item>
<item>
  <title>Escaped &lt;b&gt;HTML&lt;/b&gt; summary</title>
  <link>https://harbourtimes.example.test/a2</link>
  <description>&lt;p&gt;Text with &amp;amp; and &lt;a href="x"&gt;a link&lt;/a&gt;.&lt;/p&gt;</description>
  <pubDate>not a date</pubDate>
</item>
<item><title>No link here</title></item>
<item><title>Future dated</title><link>https://harbourtimes.example.test/a3</link><pubDate>Mon, 07 Dec 2027 08:00:00 GMT</pubDate></item>
</channel></rss>`;

Deno.test("RSS: CDATA, entities, categories, image choice, credit and tracking-free link kept raw", () => {
  const feed = parseFeed(RSS, { now: NOW });
  assertEquals(feed.format, "rss");
  assertEquals(feed.title, "Harbour Times");
  assertEquals(feed.language, "en");
  assertEquals(feed.items.length, 3); // the linkless item is dropped
  const a = feed.items[0];
  assertEquals(a.title, "Port Alder votes & rebuilds");
  assertEquals(a.excerpt, "The council ended a decade of argument.");
  assertEquals(a.publishedAt, "2026-12-07T08:00:00.000Z");
  assertEquals(a.categories, ["politics", "world"]);
  assertEquals(a.author, "Jo Writer");
  assertEquals(a.image?.url, "https://img.example.test/big.jpg");
  assertEquals(a.image?.credit, "Reuters");
});

Deno.test("RSS: bad and future dates become null; escaped HTML in summaries is stripped; missing image is null", () => {
  const feed = parseFeed(RSS, { now: NOW });
  assertEquals(feed.items[1].publishedAt, null);
  assertEquals(feed.items[1].excerpt, "Text with & and a link.");
  assertEquals(feed.items[1].title, "Escaped HTML summary");
  assertEquals(feed.items[1].image, null);
  assertEquals(feed.items[2].publishedAt, null);
});

Deno.test("Atom: alternate link, summary, updated date, media thumbnail", () => {
  const atom = `<feed xmlns="http://www.w3.org/2005/Atom" xml:lang="es"><title>Diario</title>
  <entry><title>Un titular</title><link rel="self" href="https://d.example.test/self"/><link rel="alternate" href="https://d.example.test/n1"/>
  <updated>2026-12-06T10:00:00Z</updated><summary type="html">&lt;p&gt;Resumen&lt;/p&gt;</summary><author><name>Ana</name></author>
  <media:thumbnail xmlns:media="http://search.yahoo.com/mrss/" url="https://d.example.test/t.jpg" width="800" height="450"/></entry></feed>`;
  const feed = parseFeed(atom, { now: NOW });
  assertEquals(feed.format, "atom");
  assertEquals(feed.language, "es");
  assertEquals(feed.items[0].link, "https://d.example.test/n1");
  assertEquals(feed.items[0].excerpt, "Resumen");
  assertEquals(feed.items[0].publishedAt, "2026-12-06T10:00:00.000Z");
  assertEquals(feed.items[0].author, "Ana");
  assertEquals(feed.items[0].image?.width, 800);
});

Deno.test("RDF (RSS 1.0) and garbage input", () => {
  const rdf = `<rdf:RDF xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#" xmlns="http://purl.org/rss/1.0/" xmlns:dc="http://purl.org/dc/elements/1.1/">
  <channel><title>Old feed</title></channel>
  <item><title>Alt</title><link>https://o.example.test/1</link><description>Body</description><dc:date>2026-12-05T09:00:00Z</dc:date></item></rdf:RDF>`;
  assertEquals(parseFeed(rdf, { now: NOW }).items.length, 1);
  assertEquals(parseFeed("<html><body>not a feed</body></html>").items, []);
  assertEquals(parseFeed("").items, []);
});

Deno.test("maxItems and parseFeedDate", () => {
  const many = `<rss><channel>${Array.from({ length: 10 }, (_, i) => `<item><title>T${i}</title><link>https://x.example.test/${i}</link></item>`).join("")}</channel></rss>`;
  assertEquals(parseFeed(many, { maxItems: 4 }).items.length, 4);
  assertEquals(parseFeedDate("Mon, 07 Dec 2026 08:00:00 EST", NOW), "2026-12-07T13:00:00.000Z");
  assert(parseFeedDate("1970-01-01", NOW) === null);
  assertEquals(parseFeedDate(undefined), null);
});
