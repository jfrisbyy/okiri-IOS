import test from "node:test";
import assert from "node:assert/strict";
import { metrics, pageTexts, pageUrl, validatePage, pageClaims } from "../lib/model.mjs";
import { cfg, fullWaysPage, langs, seeds } from "./helpers.mjs";

test("text convention: target keys vs English keys", () => {
  const p = fullWaysPage();
  const texts = pageTexts(p);
  assert.ok(texts.some((t) => t.lang === "target" && t.text === "On va au ciné." && t.where === "page:body.ways[0].t"));
  assert.ok(texts.some((t) => t.lang === "target" && t.where.endsWith("mistakes[0].wrong")));
  assert.ok(texts.some((t) => t.lang === "en" && t.where.endsWith("faq[0].q_en")));
  assert.ok(!texts.some((t) => t.lang === "target" && /fixture/.test(t.text)), "English never counted as target");
  assert.ok(pageClaims(p).some((c) => /sounds like a subtitle/.test(c)));
});

test("metrics per type", () => {
  const m = metrics(fullWaysPage());
  assert.equal(m.ways, 5);
  assert.equal(m.registers, 4);
  assert.equal(m.mistakes, 2);
  assert.equal(m.examples_ok, true);
  const d = metrics(seeds().find((p) => p.type === "discover"));
  assert.equal(d.image_credit, true);
  assert.ok(d.levels >= 1 && d.word_list >= 6);
});

test("validatePage catches structural errors", () => {
  assert.deepEqual(validatePage(fullWaysPage()), []);
  const bad = { ...fullWaysPage(), slug: "Bad Slug", type: "nope", status: "live" };
  const errs = validatePage(bad).join(";");
  assert.match(errs, /bad slug/);
  assert.match(errs, /unknown type/);
  assert.match(errs, /bad status/);
  assert.match(validatePage({ ...seeds().find((p) => p.type === "game"), body: {} }).join(), /body.day/);
});

test("URLs use the language folder from the language config", () => {
  const c = cfg().site, L = langs();
  assert.equal(pageUrl(c, L.fr, fullWaysPage()), "/french/how-to-say/test-full-ways/");
  assert.equal(pageUrl(c, L.es, { ...fullWaysPage(), lang: "es" }), "/spanish/how-to-say/test-full-ways/");
  assert.equal(pageUrl(c, L.fr, seeds().find((p) => p.type === "game")), "/french/daily/2026-12-08/");
});

test("every seed is valid, French, and never published", () => {
  const all = seeds();
  assert.ok(all.length >= 15);
  const types = new Set(all.map((p) => p.type));
  for (const t of ["discover", "ways", "word", "scenario", "clip", "grammar", "culture", "game", "quiz", "teacher", "data"]) assert.ok(types.has(t), `seed for ${t}`);
  for (const p of all) {
    assert.deepEqual(validatePage(p), [], p.id);
    assert.equal(p.status, "seed");
    assert.equal(p.lang, "fr");
  }
});
