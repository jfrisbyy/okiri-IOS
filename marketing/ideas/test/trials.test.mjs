import { test } from "node:test";
import assert from "node:assert/strict";
import { emptyStats, planTrials, ranked, updateTrialStats, variantsFor } from "../trials.mjs";
import { cfg } from "./helpers.mjs";

const C = cfg();
const entry = (i) => ({ idea_id: `fr-viral-${i}`, card: { hook_line: "[test] reviewed hook" }, trial: null });

test("each idea gets 2-3 variants; only A keeps the reviewed hook; one narration track", () => {
  const v3 = variantsFor(entry(1), emptyStats(C), C, 3, "2026-12-09");
  assert.deepEqual(v3.map((v) => v.label), ["A", "B", "C"]);
  assert.equal(v3[0].hook_line, "[test] reviewed hook");
  assert.equal(v3[1].hook_line, null);
  assert.ok(v3[1].hook_brief);
  assert.notEqual(v3[1].dims.hook, v3[0].dims.hook);
  assert.ok(v3.every((v) => v.narration === "shared" && v.channel === "instagram_trial"));
  for (const v of v3) for (const [dim, val] of Object.entries(v.dims)) assert.ok(C.trial.dimensions[dim].includes(val), `${dim}=${val} is renderable`);
  const changed = Object.keys(v3[2].dims).filter((d) => v3[2].dims[d] !== v3[0].dims[d]);
  assert.ok(changed.length >= 1 && changed.every((d) => v3[2].changes.includes(d)));
  assert.equal(variantsFor(entry(2), emptyStats(C), C, 2, "2026-12-09").length, 2);
});

test("plan caps trial ideas per account and gives the top share three variants", () => {
  const order = { languages: { fr: { ideas: Array.from({ length: 14 }, (_, i) => entry(i)) }, es: { ideas: [entry(99)] } } };
  planTrials(order, null, C, "2026-12-09");
  const fr = order.languages.fr.ideas;
  const withTrial = fr.filter((e) => e.trial);
  assert.equal(withTrial.length, C.trial.ideas_per_day);
  assert.equal(withTrial.filter((e) => e.trial.variants.length === 3).length, Math.ceil(C.trial.ideas_per_day * C.trial.top_share));
  assert.equal(fr.at(-1).trial, null);
  assert.equal(order.languages.es.ideas[0].trial.variants.length, 3);
});

test("trial stats converge: a hook style that keeps winning becomes the control", () => {
  let stats = emptyStats(C);
  assert.equal(ranked(stats, "hook", C)[0], "question");
  const results = [];
  for (let i = 0; i < 20; i++) {
    results.push([
      { dims: { hook: "question", cut: "fast", format: "clip_first", ending: "loop" }, label: 0.3 },
      { dims: { hook: "cold_open", cut: "fast", format: "clip_first", ending: "loop" }, label: 0.8 },
      { dims: { hook: "question", cut: "fast", format: "clip_first", ending: "question" }, label: 0.5 },
    ]);
  }
  stats = updateTrialStats(stats, results, C);
  assert.equal(ranked(stats, "hook", C)[0], "cold_open");
  assert.equal(ranked(stats, "ending", C)[0], "loop");
  assert.equal(stats.ideas, 20);
  assert.equal(stats.dims.cut.fast.a, 1, "untested axes are not counted");
  const v = variantsFor(entry(5), stats, C, 2, "2026-12-10");
  assert.equal(v[0].dims.hook, "cold_open");
});
