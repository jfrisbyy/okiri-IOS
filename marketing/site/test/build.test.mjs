import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { build } from "../lib/build.mjs";
import { cfg, copyPages, fullWaysPage, langs, tmp } from "./helpers.mjs";
import { savePage } from "../lib/model.mjs";

const read = (out, p) => fs.readFileSync(path.join(out, p), "utf8");
const ldTypes = (html) => {
  const m = /<script type="application\/ld\+json">(.*?)<\/script>/s.exec(html);
  return JSON.parse(m[1])["@graph"].map((n) => n["@type"]);
};

async function buildBoth({ mode = "preview", publish = false } = {}) {
  const frDir = copyPages("fr");
  if (publish) savePage(frDir, { ...fullWaysPage(), status: "published", published_on: "2026-12-08" });
  const esDir = copyPages("es");
  const out = tmp("okiri-out-");
  const m = await build({ cfg: cfg(), langs: langs(), out, mode, base: "https://example.test", pagesDir: (c) => (c === "fr" ? frDir : esDir), raster: false });
  return { out, m };
}

test("preview build: one folder per language, every page type, nothing indexable", async () => {
  const { out, m } = await buildBoth();
  for (const p of m.pages) assert.ok(fs.existsSync(path.join(out, p.url, "index.html")), p.url);
  assert.ok(m.pages.some((p) => p.url.startsWith("/french/")) && m.pages.some((p) => p.url.startsWith("/spanish/")));
  for (const f of ["index.html", "404.html", "robots.txt", "sitemap.xml", "_headers", "french/index.html", "spanish/index.html", "french/rss.xml", "spanish/rss.xml", "french/search/index.html", "french/search-index.json", "assets/site.css", "assets/site.js", "assets/search-core.js", "assets/game-core.js", "subscribed/index.html", "manifest.json"]) assert.ok(fs.existsSync(path.join(out, f)), f);
  assert.match(read(out, "robots.txt"), /Disallow: \//);
  assert.doesNotMatch(read(out, "sitemap.xml"), /<url>/);
  const ways = read(out, "french/how-to-say/how-to-say-were-going/index.html");
  assert.match(ways, /<meta name="robots" content="noindex,nofollow">/);
  assert.match(ways, /class="preview-banner"/);
  assert.match(ways, /class="ph"/, "placeholders render visibly");
});

test("every page has canonical, structured data, the email form and the tracked footer link", async () => {
  const { out, m } = await buildBoth();
  for (const p of m.pages) {
    const html = read(out, path.join(p.url, "index.html"));
    assert.match(html, new RegExp(`<link rel="canonical" href="https://example.test${p.url}">`), p.url);
    assert.ok(ldTypes(html).includes("BreadcrumbList"), p.url);
    assert.match(html, /<form class="subscribe" action="\/api\/subscribe"/);
    assert.match(html, new RegExp(`href="/go/${p.lang}-site/\\?from=${p.id}"`), p.url);
    assert.match(html, p.lang === "fr" ? /Learn French on Okiri/ : /Learn Spanish on Okiri/);
    assert.match(html, /<meta property="og:title"/);
  }
  const types = (u) => ldTypes(read(out, `${u}index.html`));
  assert.ok(types("/french/how-to-say/how-to-say-were-going/").includes("FAQPage"));
  assert.ok(types("/french/words/toujours-always-or-still/").includes("DefinedTerm"));
  assert.ok(types("/french/words/toujours-always-or-still/").includes("Quiz"));
  assert.ok(types("/french/stories/just-fontaine-13-goals/").includes("Article"));
  assert.ok(types("/french/teachers/just-fontaine-reading-worksheet/").includes("LearningResource"));
  assert.ok(types("/french/data/what-english-speakers-ask-in-french/").includes("Dataset"));
  assert.ok(types("/french/quizzes/which-french-catchphrase-are-you/").includes("Quiz"));
});

test("type templates carry their interactive parts", async () => {
  const { out } = await buildBoth();
  const story = read(out, "french/stories/just-fontaine-13-goals/index.html");
  assert.match(story, /class="lvl" data-level="A2" aria-selected="true"/);
  assert.match(story, /data-level="native"[^>]*disabled/);
  assert.match(story, /data-bilingual/);
  assert.match(story, /<button type="button" class="w" data-k="marque">marque<\/button>/);
  assert.match(story, /<script type="application\/json" id="glossary">/);
  assert.match(story, /class="audio-slot"/);
  assert.match(story, /Georges Biard/);
  const clip = read(out, "french/clips/non-mais-allo-quoi/index.html");
  assert.match(clip, /data-src="https:\/\/www\.dailymotion\.com\/embed\/video\/xy7vfy\?start=5&amp;autoplay=1"/);
  assert.match(clip, /data-seek="7.75"/);
  const game = read(out, "french/daily/2026-12-08/index.html");
  assert.match(game, /data-game/);
  assert.doesNotMatch(game.replace(/<noscript>[\s\S]*?<\/noscript>/, "").replace(/<template[\s\S]*?<\/template>/, ""), />lapin</, "answer only in noscript/template");
  assert.match(read(out, "french/daily/index.html"), /url=\/french\/daily\/2026-12-10\//);
  assert.match(read(out, "french/quizzes/french-words-you-already-know/index.html"), /data-cognates/);
  assert.match(read(out, "french/teachers/just-fontaine-reading-worksheet/index.html"), /class="answer-key"/);
  assert.match(read(out, "french/search/index.html"), /data-search-page data-index="\/french\/search-index.json"/);
});

test("Spanish pages carry no French and use the Spanish config", async () => {
  const { out } = await buildBoth();
  const es = read(out, "spanish/how-to-say/placeholder-ways/index.html");
  assert.match(es, /lang="es"/);
  assert.doesNotMatch(es, /French/);
  const idx = JSON.parse(read(out, "spanish/search-index.json"));
  assert.deepEqual(idx.stop, ["Spanish", "spanish"]);
});

test("go pages exist for every language × channel with the App Store campaign token", async () => {
  const { out, m } = await buildBoth();
  assert.ok(m.campaigns.includes("fr-tiktok") && m.campaigns.includes("es-newsletter"));
  for (const c of m.campaigns) {
    const html = read(out, `go/${c}/index.html`);
    assert.match(html, /noindex,nofollow/);
    assert.match(html, new RegExp(`ct=${c}`));
    assert.match(html, /\/api\/click/);
  }
});

test("production build: only published pages, indexed, in the sitemap and RSS", async () => {
  const { out, m } = await buildBoth({ mode: "production", publish: true });
  assert.deepEqual(m.pages.map((p) => p.id), ["fr-ways-test-full"]);
  assert.equal(m.pages[0].indexable, true);
  assert.match(read(out, "robots.txt"), /Sitemap: https:\/\/example.test\/sitemap.xml/);
  assert.match(read(out, "sitemap.xml"), /<loc>https:\/\/example.test\/french\/how-to-say\/test-full-ways\/<\/loc><lastmod>2026-12-08<\/lastmod>/);
  assert.match(read(out, "french/rss.xml"), /<item><title>Test: a complete ways page/);
  const html = read(out, "french/how-to-say/test-full-ways/index.html");
  assert.doesNotMatch(html, /name="robots"/);
  assert.doesNotMatch(html, /preview-banner/);
});
