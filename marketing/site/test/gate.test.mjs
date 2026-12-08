import test from "node:test";
import assert from "node:assert/strict";
import { runGate } from "../lib/gate.mjs";
import { languageGate } from "../lib/langgate.mjs";
import { MemoryStore } from "../lib/store.mjs";
import { cfg, fullWaysPage, langs, runner, seeds } from "./helpers.mjs";

const C = cfg();

test("live reviews that both pass make a complete page publishable", async () => {
  const store = new MemoryStore();
  const run = runner();
  const r = await runGate(fullWaysPage(), { cfg: C, langCfg: langs().fr, store, runner: run });
  assert.equal(r.status, "pass", r.reasons.join("; "));
  assert.equal(r.publishable, true);
  assert.equal((await store.readLog("reports")).length, 1);
  const b = run.seen[0];
  assert.equal(b.type, "site-ways");
  assert.ok(b.texts.length > 10 && b.author_review.includes("Accuracy pass"));
  assert.equal(b.lang_cfg.name, "French");
});

test("reviewer disagreement or a failed review fails the page", async () => {
  const r = await runGate(fullWaysPage(), { cfg: C, langCfg: langs().fr, runner: runner({ verdicts: ["pass", "fail"] }) });
  assert.equal(r.status, "fail");
  assert.ok(r.reasons.some((x) => /disagree/.test(x)));
});

test("mock reviews are never publishable, even when everything else passes", async () => {
  const r = await runGate(fullWaysPage(), { cfg: C, langCfg: langs().fr, runner: runner({ live: false }) });
  assert.equal(r.status, "pass");
  assert.equal(r.publishable, false);
  assert.ok(r.warnings.some((w) => /offline stand-ins/.test(w)));
});

test("bridge topics feed owner review", async () => {
  const r = await runGate(fullWaysPage(), { cfg: C, langCfg: langs().fr, runner: runner({ topics: ["war"] }) });
  assert.equal(r.owner_review_required, true);
});

test("the real bridge runs the checks package's mock reviewers (no network)", () => {
  const page = seeds().find((p) => p.id === "fr-grammar-dropping-ne");
  const r = languageGate(page, langs().fr, { mode: "mock" });
  assert.equal(r.mode, "mock");
  assert.equal(r.live, false);
  assert.equal(r.reviews.length, 2);
  assert.deepEqual(r.reviews.map((x) => x.reviewer).sort(), ["a", "b"]);
  const es = languageGate({ ...fullWaysPage(), lang: "es", review: [] }, langs().es, { mode: "mock" });
  assert.equal(es.reviews.find((x) => x.reviewer === "a").verdict, "fail", "no author review → reviewer A fails");
});
