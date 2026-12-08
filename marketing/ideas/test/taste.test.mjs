import { test } from "node:test";
import assert from "node:assert/strict";
import { TasteModel, featurize, hookShape, performanceLabel } from "../taste.mjs";
import { cfg } from "./helpers.mjs";

const T = cfg().taste;

// A deterministic PRNG so the test is stable.
function rng(seed) {
  let s = seed >>> 0;
  return () => ((s = (s * 1664525 + 1013904223) >>> 0) / 2 ** 32);
}

const TYPES = ["viral", "news", "story", "phrase", "dub", "sports", "pronunciation"];
function randomCard(r) {
  const type = TYPES[Math.floor(r() * TYPES.length)];
  return {
    type, scout: type === "story" ? "discover" : type === "phrase" ? "frequency" : type === "dub" ? "dubs" : type,
    lang: r() < 0.5 ? "fr" : "es", source_language: r() < 0.25 ? "en" : "x",
    freshness: type === "news" ? "news" : r() < 0.3 ? "trend" : "evergreen",
    rights_tier: ["original", "licensed", "clip_commentary"][Math.floor(r() * 3)],
    sensitivity: r() < 0.15 ? ["politics"] : [], promotable: r() < 0.5,
    hook_line: ["Is this real?", "13 goals in one cup", "plain hook"][Math.floor(r() * 3)], signal: r(),
  };
}

// The hidden owner: loves stories and English-source adaptations, dislikes news and sensitive items.
const TRUE = { "type:story": 1.6, "dir:en_source": 1.2, "type:news": -1.5, "sensitive:yes": -2.0, "hook:question": 0.8, "type:phrase": 0.4, bias: -0.3 };
const trueP = (card) => 1 / (1 + Math.exp(-featurize(card, T).reduce((z, f) => z + (TRUE[f] ?? 0), 0)));
// The owner posts 70% and stars 30% of the cards they like, so the expected soft label is:
const expected = (card) => trueP(card) * (0.7 * T.labels.post + 0.3 * T.labels.star);

function auc(scores, labels) {
  let pos = 0, neg = 0, wins = 0;
  for (let i = 0; i < scores.length; i++) for (let j = 0; j < scores.length; j++) {
    if (labels[i] === 1 && labels[j] === 0) { pos++; if (scores[i] > scores[j]) wins += 1; else if (scores[i] === scores[j]) wins += 0.5; }
  }
  void neg;
  return wins / pos;
}

test("taste model converges on the owner's hidden preferences from swipes", () => {
  const r = rng(7);
  const model = new TasteModel(T);
  const test = Array.from({ length: 400 }, () => randomCard(r));
  const testLabels = test.map((c) => (r() < trueP(c) ? 1 : 0));
  const before = auc(test.map((c) => model.predict(c)), testLabels);
  const lossAt = [];
  for (let i = 1; i <= 1500; i++) {
    const c = randomCard(r);
    const p = trueP(c);
    const action = r() < p ? (r() < 0.7 ? "post" : "star") : "skip";
    model.learnPick(c, action);
    if (i % 500 === 0) {
      const ll = test.reduce((s, c2) => s + Math.abs(model.predict(c2) - expected(c2)), 0) / test.length;
      lossAt.push(ll);
    }
  }
  const after = auc(test.map((c) => model.predict(c)), testLabels);
  assert.ok(before <= 0.55, `untrained AUC ${before}`);
  assert.ok(after > 0.75, `trained AUC ${after}`);
  assert.ok(lossAt[2] < lossAt[0], `mean |p - expected| shrinks: ${lossAt.map((x) => x.toFixed(3))}`);
  assert.ok(lossAt[2] < 0.1, `close to the owner's true probabilities: ${lossAt[2]}`);
  const w = model.toJSON().weights;
  // type and scout (and news freshness) are collinear, so the model may split a preference across them: check the sums
  const sum = (...fs) => fs.reduce((s, f) => s + (w[f] ?? 0), 0);
  assert.ok(sum("type:story", "scout:discover") > 0.8, JSON.stringify(w));
  assert.ok(sum("type:news", "scout:news", "fresh:news") < -0.8, JSON.stringify(w));
  assert.ok(sum("sensitive:yes") - sum("sensitive:no") < -1, JSON.stringify(w));
  assert.ok(sum("dir:en_source") - sum("dir:target") > 0.5, JSON.stringify(w));
  // explainable: a sensitive news card's explanation names what pulls it down
  const ex = model.explain({ ...randomCard(rng(1)), type: "news", scout: "news", freshness: "news", sensitivity: ["war"] });
  assert.ok(ex.some((e) => e.feature === "sensitive:yes" && e.weight < 0));
});

test("score blends the scout signal while the model is young, then trusts the model", () => {
  const model = new TasteModel(T);
  const card = { ...randomCard(rng(3)), signal: 0.9 };
  assert.equal(model.score(card).score, 90, "no data: the signal decides");
  for (let i = 0; i < 400; i++) model.learnPick(card, "skip");
  const s = model.score(card);
  assert.ok(s.alpha > 0.9);
  assert.ok(s.score < 30, `the owner keeps skipping this kind of card: ${s.score}`);
});

test("performance labels are percentiles against the language's recent posts", () => {
  const baseline = {};
  const labels = [];
  for (let i = 0; i < 20; i++) labels.push(performanceLabel({ views: 1000, completion_rate: i / 20, shares: i, saves: i, follows: i }, baseline, T));
  assert.ok(labels[19] > 0.9, "the best post so far scores near 1");
  const mid = performanceLabel({ views: 1000, completion_rate: 0.5, shares: 10, saves: 10, follows: 10 }, baseline, T);
  assert.ok(mid > 0.4 && mid < 0.65, String(mid));
  assert.ok(baseline.completion_rate.length <= T.baseline_window);
});

test("performance feedback moves the model too", () => {
  const model = new TasteModel(T);
  const card = randomCard(rng(9));
  const f = featurize(card, T);
  for (let i = 0; i < 50; i++) model.learnPerformance(f, 1);
  assert.ok(model.predict(card) > 0.8);
  assert.equal(model.toJSON().n_perf, 50);
});

test("hook shapes", () => {
  assert.equal(hookShape("Can you understand this?"), "question");
  assert.equal(hookShape("France has been quoting this since **2013**"), "number");
  assert.equal(hookShape("The internet's favourite excuse"), "plain");
});
