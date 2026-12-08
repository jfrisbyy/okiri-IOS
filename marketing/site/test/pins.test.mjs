import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { pinFromDeck, pinFromPage, writePins } from "../lib/pins.mjs";
import { Raster } from "../lib/raster.mjs";
import { cfg, langs, seeds, tmp } from "./helpers.mjs";

const C = cfg();
const deck = {
  id: "fr-04-phrase~carousel", lang: "fr", type: "carousel", parent: "fr-04-phrase", parent_type: "phrase", group: "fr-04-phrase", size: [1080, 1350], review: "content/fr/04-phrase/REVIEW.md",
  slides: [
    { role: "hook", elements: [{ role: "title", text: "How French people **actually** say « we »", kind: "title", lang: "en", box: [0, 0, 1, 1], size: 80 }] },
    { role: "swap", elements: [{ role: "real", text: "On va au ciné.", kind: "phrase", lang: "fr", box: [0, 0, 1, 1], size: 90 }] },
    { role: "reveal", elements: [{ role: "en", text: "We're going to the movies.", kind: "body", lang: "en", box: [0, 0, 1, 1], size: 40 }] },
  ],
};

test("pin from a page: 2:3 card text, limits, tracked https link to the page", () => {
  const page = seeds().find((p) => p.id === "fr-ways-better-things-to-do");
  const s = pinFromPage(page, { cfg: C, lang: langs().fr, base: "https://okiri.app" });
  assert.equal(s.type, "pin");
  assert.ok(s.title.length <= 100 && s.description.length <= 500 && s.alt.length <= 500);
  assert.match(s.link, /^https:\/\/okiri\.app\/french\/how-to-say\/how-to-say-ive-got-better-things-to-do\/\?utm_source=pinterest/);
  assert.equal(s.card.phrase, "J'ai pas que ça à faire !");
});

test("pin from a carousel deck reuses the deck's reviewed text", () => {
  const s = pinFromDeck(deck, { cfg: C, lang: langs().fr, base: "https://okiri.app" });
  assert.equal(s.card.phrase, "On va au ciné.");
  assert.equal(s.card.sub, "We're going to the movies.");
  assert.doesNotMatch(s.title, /\*\*/);
  assert.equal(s.group, "fr-04-phrase");
});

test("pins are written as check items (contracts/check-item.schema.json, format pin)", async () => {
  const out = tmp();
  const specs = [pinFromDeck(deck, { cfg: C, lang: langs().fr, base: "https://okiri.app" })];
  const items = await writePins(specs, { cfg: C, lang: langs().fr, outDir: out, raster: null });
  const item = JSON.parse(fs.readFileSync(items[0].file, "utf8"));
  for (const k of ["id", "lang", "type", "format", "pin"]) assert.ok(item[k], k);
  assert.equal(item.format, "pin");
  for (const k of ["image", "title", "description", "link", "alt"]) assert.ok(item.pin[k], k);
  assert.ok(fs.existsSync(path.resolve(out, item.review)), "review path resolves from the item file");
  assert.ok(path.isAbsolute(item.pin.image));
  assert.ok(fs.existsSync(item.pin.image.replace(/\.png$/, ".html")));
  assert.equal(item.sources[0].own, true);
});

test("rendered pin PNG is 1000×1500 (when Chromium is available)", async (t) => {
  const r = await Raster.open();
  if (!r) return t.skip("Playwright not installed");
  try {
    const out = tmp();
    const items = await writePins([pinFromDeck(deck, { cfg: C, lang: langs().fr, base: "https://okiri.app" })], { cfg: C, lang: langs().fr, outDir: out, raster: r });
    const png = fs.readFileSync(items[0].pin.image);
    assert.equal(png.readUInt32BE(16), 1000);
    assert.equal(png.readUInt32BE(20), 1500);
  } finally {
    await r.close();
  }
});
