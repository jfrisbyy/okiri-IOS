// Thin-page guard for hubs (integration fix): a language or section hub that lists fewer than
// site.quality.min_hub_pages indexable pages is noindex and stays out of the sitemap, in production too.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { build } from "../lib/build.mjs";
import { cfg, copyPages, fullWaysPage, langs, tmp } from "./helpers.mjs";
import { savePage } from "../lib/model.mjs";

const read = (out, p) => fs.readFileSync(path.join(out, p), "utf8");

async function production(n) {
  const frDir = copyPages("fr");
  for (let i = 0; i < n; i++) {
    const p = fullWaysPage();
    savePage(frDir, { ...p, id: `${p.id}-${i}`, slug: `${p.slug}-${i}`, status: "published", published_on: "2026-12-08" });
  }
  const out = tmp("okiri-hubs-");
  const c = cfg();
  await build({ cfg: c, langs: langs(), out, mode: "production", base: "https://example.test", pagesDir: (code) => (code === "fr" ? frDir : copyPages("es")), raster: false });
  return { out, min: c.site.quality.min_hub_pages };
}

test("one published page: the page is indexed, its hubs and the root are not", async () => {
  const { out } = await production(1);
  const sm = read(out, "sitemap.xml");
  assert.match(sm, /test-full-ways-0\//);
  assert.doesNotMatch(sm, /<loc>https:\/\/example.test\/<\/loc>/);
  assert.doesNotMatch(sm, /<loc>https:\/\/example.test\/french\/<\/loc>/);
  assert.match(read(out, "french/index.html"), /<meta name="robots" content="noindex">/);
  assert.match(read(out, "index.html"), /<meta name="robots" content="noindex">/);
});

test("enough published pages: the language hub, the section hub and the root are indexed", async () => {
  const { out, min } = await production(3);
  assert.equal(min, 3);
  const sm = read(out, "sitemap.xml");
  assert.match(sm, /<loc>https:\/\/example.test\/<\/loc>/);
  assert.match(sm, /<loc>https:\/\/example.test\/french\/<\/loc>/);
  assert.match(sm, /<loc>https:\/\/example.test\/french\/how-to-say\/<\/loc>/);
  assert.doesNotMatch(read(out, "french/index.html"), /name="robots"/);
});
