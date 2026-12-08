import test from "node:test";
import assert from "node:assert/strict";
import { importSearchLog, rematch, unanswered } from "../lib/questions.mjs";
import { normQuery, rank } from "../static/search-core.js";
import { MemoryStore } from "../lib/store.mjs";

const ENTRIES = [
  { url: "/french/how-to-say/how-to-say-were-going/", title: "How to say “we're going” in French (on va vs nous allons)", keys: ["how do you say we are going in french", "how to say lets go in french"] },
  { url: "/french/words/poser-un-lapin/", title: "Poser un lapin: to stand someone up", keys: ["what does poser un lapin mean", "how do you say stand someone up in french"] },
];

test("search matches the answering page, ignoring the question frame and the language name", () => {
  const best = rank("How do you say 'stand someone up' in French?", ENTRIES, { stop: ["French", "french"] })[0];
  assert.equal(best.entry.url, "/french/words/poser-un-lapin/");
  assert.ok(best.score >= 0.34);
  assert.equal(rank("how do you say", ENTRIES).length, 0);
  assert.equal(normQuery("  Où   ÇA ?! "), "ou ca");
});

test("search log → questions with counts; answered ones are skipped", async () => {
  const store = new MemoryStore();
  await importSearchLog(store, [
    { q: "how do you say I miss you", lang: "fr", matched: null, at: "2026-12-08T10:00:00Z" },
    { q: "How do you say I miss you?", lang: "fr", matched: null, at: "2026-12-08T11:00:00Z" },
    { q: "how do you say stand someone up", lang: "fr", matched: "/french/words/poser-un-lapin/" },
    { q: "a", lang: "fr" },
  ]);
  const open = await unanswered(store, "fr");
  assert.equal(open.length, 1);
  assert.equal(open[0].count, 2);
  assert.equal((await unanswered(store, "es")).length, 0);
});

test("a new page answers old questions", async () => {
  const store = new MemoryStore();
  await importSearchLog(store, [{ q: "how to say lets go in french", lang: "fr" }]);
  const changed = await rematch(store, "fr", ENTRIES, { threshold: 0.34, stop: ["french"] });
  assert.equal(changed.length, 1);
  assert.equal((await unanswered(store, "fr")).length, 0);
});
