import test from "node:test";
import assert from "node:assert/strict";
import { findHits, tapHtml } from "../lib/tokens.mjs";

const G = { "poser un lapin": { en: "stand up" }, lapin: { en: "rabbit" }, "t'es": { en: "you are" }, "rendez-vous": { en: "date" }, "Coupe du monde": { en: "World Cup" } };

test("longest glossary match wins, case-insensitively", () => {
  const hits = findHits("Je peux pas lui poser un lapin…", G, "fr");
  assert.equal(hits.length, 1);
  assert.equal(hits[0].key, "poser un lapin");
  assert.equal(findHits("pour la coupe du monde.", G, "fr")[0].key, "Coupe du monde");
});

test("elided and hyphenated words stay whole", () => {
  assert.equal(findHits("T'es une fille", G, "fr")[0].key, "t'es");
  assert.equal(findHits("j'ai un rendez-vous.", G, "fr")[0].key, "rendez-vous");
});

test("no partial-word matches", () => {
  assert.equal(findHits("lapinou", G, "fr").length, 0);
});

test("tapHtml escapes and wraps", () => {
  const html = tapHtml("<b>Je peux pas lui poser un lapin…</b>", G, "fr");
  assert.match(html, /^&lt;b&gt;Je peux pas lui <button type="button" class="w" data-k="poser un lapin">poser un lapin<\/button>…&lt;\/b&gt;$/);
});

test("works for another language code without changes", () => {
  assert.equal(findHits("abc def-ghi", { "def-ghi": { en: "x" } }, "es")[0].key, "def-ghi");
});
