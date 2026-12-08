import test from "node:test";
import assert from "node:assert/strict";
import { qualityGate, untraced, jaccard, shingles } from "../lib/quality.mjs";
import { cfg, fullWaysPage, langs, seeds } from "./helpers.mjs";

const C = cfg();
const marker = C.site.quality.placeholder_marker;

test("seeds trace to reviewed French (no invented target-language text)", () => {
  for (const p of seeds()) assert.deepEqual(untraced(p, marker).map((u) => `${u.where}: ${u.text}`), [], p.id);
});

test("untraced target text is caught", () => {
  const p = fullWaysPage();
  p.body.ways[0].t = "Une phrase inventée qui n'existe nulle part";
  assert.equal(untraced(p, marker).length, 1);
});

test("a complete page passes the quality gate", () => {
  const r = qualityGate(fullWaysPage(), { cfg: C, langCfg: langs().fr });
  assert.equal(r.status, "pass", r.reasons.join("; "));
  assert.equal(r.owner_review_required, false);
});

test("placeholders, thin pages and missing substance fail", () => {
  const ways = seeds().find((p) => p.id === "fr-ways-were-going");
  const r = qualityGate(ways, { cfg: C, langCfg: langs().fr });
  assert.equal(r.status, "fail");
  assert.ok(r.reasons.some((x) => x.startsWith("placeholder text")));
  const thin = fullWaysPage();
  thin.body.ways = thin.body.ways.slice(0, 2);
  thin.body.intro_en = "Short.";
  const t = qualityGate(thin, { cfg: C, langCfg: langs().fr });
  assert.ok(t.reasons.some((x) => /^thin page/.test(x)));
  assert.ok(t.reasons.some((x) => /^ways: 2, needs 5/.test(x)));
});

test("every seed type fails without real content, games are checked for length", () => {
  const r = Object.fromEntries(seeds().map((p) => [p.id, qualityGate(p, { cfg: C, siblings: seeds(), langCfg: langs().fr })]));
  assert.equal(r["fr-discover-just-fontaine"].status, "fail");
  assert.ok(r["fr-discover-just-fontaine"].reasons.some((x) => /placeholder|levels/.test(x)));
  assert.equal(r["fr-game-2026-12-08"].status, "pass");
  const g = { ...seeds().find((p) => p.type === "game"), body: { day: "2026-12-11", answer: "on", hint_en: "x" } };
  assert.ok(qualityGate(g, { cfg: C }).reasons.some((x) => /answer length/.test(x)));
});

test("duplicates: slug, title and near-duplicate content", () => {
  const a = fullWaysPage("fr-ways-a"), b = { ...fullWaysPage("fr-ways-b"), slug: "other-slug", title: "Another title for the same content" };
  assert.ok(jaccard(shingles(a), shingles(b)) > 0.9);
  const r = qualityGate(b, { cfg: C, siblings: [a] });
  assert.ok(r.reasons.some((x) => /identical content|near-duplicate/.test(x)), r.reasons.join("; "));
  const s = qualityGate({ ...fullWaysPage("fr-ways-c"), body: { ...a.body, intro_en: "different" } }, { cfg: C, siblings: [a] });
  assert.ok(s.reasons.some((x) => /duplicate slug/.test(x)));
});

test("never-auto topics need the owner; blocked topics fail", () => {
  const p = fullWaysPage();
  p.body.intro_en += " The president spoke after the election.";
  const r = qualityGate(p, { cfg: C });
  assert.equal(r.owner_review_required, true);
  assert.ok(r.topics.includes("politics"));
  const q = fullWaysPage();
  q.body.intro_en += " It mentions self-harm.";
  assert.ok(qualityGate(q, { cfg: C }).reasons.some((x) => /blocked topic/.test(x)));
});

test("per-language sensitive terms from languages/<code>.json apply to target text", () => {
  const p = fullWaysPage();
  const r = qualityGate(p, { cfg: C, langCfg: { ...langs().fr, sensitive_terms: { crime: ["ciné"] } } });
  assert.ok(r.topics.includes("crime"));
});
