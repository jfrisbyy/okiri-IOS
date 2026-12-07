import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { extractArticle, robotsAllows } from "../_shared/article_extract.ts";

const PAGE = `<!doctype html><html lang="en-GB"><head><title>Port Alder | Harbour Times</title>
<meta property="og:title" content="Port Alder votes to rebuild">
<meta property="og:image" content="/img/lead.jpg"><meta property="og:image:width" content="1600"><meta property="og:image:height" content="900">
<meta name="author" content="Jo Writer"><meta property="article:published_time" content="2026-12-07T08:00:00Z">
<link rel="canonical" href="https://harbourtimes.example.test/a1">
<script>var x = "<p>this paragraph is inside a script and must never be read</p>";</script></head>
<body><nav><p>Home news sport and a long navigation paragraph that should be ignored entirely</p></nav>
<article><h1>Port Alder votes to rebuild</h1>
<p>The city council of Port Alder voted on Tuesday to rebuild the old harbour market.</p>
<figure><img src="https://img.example.test/arches.jpg" width="1200" height="800" alt="Arches"><figcaption>The arches in 2019. Photo: A. Camera</figcaption></figure>
<p>Fishermen and shop owners packed the public gallery, and many of them cheered.</p>
<p>Subscribe to our newsletter for more stories every morning in your inbox.</p>
<img src="https://img.example.test/tracking-pixel.gif" width="1" height="1">
<p>Short.</p>
<p>Building work should start next spring and the first stalls open the year after.</p>
</article><footer><p>All rights reserved by the Harbour Times and its many partners worldwide</p></footer></body></html>`;

Deno.test("extracts article paragraphs, lead image, inline image with caption and metadata", () => {
  const a = extractArticle(PAGE, "https://harbourtimes.example.test/news/a1");
  assertEquals(a.paragraphs.length, 3);
  assert(a.paragraphs[0].startsWith("The city council"));
  assert(!a.paragraphs.join(" ").includes("script"));
  assert(!a.paragraphs.join(" ").toLowerCase().includes("newsletter"));
  assertEquals(a.leadImage?.url, "https://harbourtimes.example.test/img/lead.jpg");
  assertEquals(a.leadImage?.width, 1600);
  assertEquals(a.inlineImages.length, 1);
  assertEquals(a.inlineImages[0].afterParagraph, 0);
  assertEquals(a.inlineImages[0].credit, "The arches in 2019. Photo: A. Camera");
  assertEquals(a.language, "en");
  assertEquals(a.author, "Jo Writer");
  assertEquals(a.canonicalUrl, "https://harbourtimes.example.test/a1");
  assertEquals(a.title, "Port Alder votes to rebuild");
});

Deno.test("a page with no article text yields no paragraphs (the item stays excerpt-only)", () => {
  const a = extractArticle("<html><body><div>Loading…</div></body></html>", "https://x.example.test/");
  assertEquals(a.paragraphs, []);
  assertEquals(a.leadImage, null);
});

Deno.test("JSON-LD image is used when there is no og:image", () => {
  const html = `<html><head><script type="application/ld+json">{"@graph":[{"@type":"NewsArticle","image":{"url":"https://img.example.test/ld.jpg"}}]}</script></head><body></body></html>`;
  assertEquals(extractArticle(html, "https://x.example.test/").leadImage?.url, "https://img.example.test/ld.jpg");
});

Deno.test("robots.txt: specific agent group, longest match, allow beats disallow on ties", () => {
  const txt = `User-agent: *\nDisallow: /private\nAllow: /private/public\n\nUser-agent: OkiriNewsBot\nDisallow: /archive/\n`;
  assert(!robotsAllows(txt, "OkiriNewsBot/1.0", "/archive/2020"));
  assert(robotsAllows(txt, "OkiriNewsBot/1.0", "/private/x")); // the bot's own group has no /private rule
  assert(!robotsAllows(txt, "OtherBot/2", "/private/secret"));
  assert(robotsAllows(txt, "OtherBot/2", "/private/public/page"));
  assert(robotsAllows("", "OkiriNewsBot/1.0", "/anything"));
  assert(!robotsAllows("User-agent: *\nDisallow: /", "OkiriNewsBot/1.0", "/news"));
  assert(!robotsAllows("User-agent: *\nDisallow: /*.pdf$", "OkiriNewsBot/1.0", "/a/b.pdf"));
  assert(robotsAllows("User-agent: *\nDisallow: /*.pdf$", "OkiriNewsBot/1.0", "/a/b.pdf.html"));
});
