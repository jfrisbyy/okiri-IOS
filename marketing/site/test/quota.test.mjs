import test from "node:test";
import assert from "node:assert/strict";
import { allocate, dailyTotal, quotaFor } from "../lib/quota.mjs";
import { cfg } from "./helpers.mjs";

const Q = cfg().site.quota;
const sum = (m) => Object.values(m).reduce((a, b) => a + b, 0);

test("a new language ramps from start to target", () => {
  assert.equal(dailyTotal(Q, null, "2026-12-08"), Q.start);
  assert.equal(dailyTotal(Q, "2026-12-08", "2026-12-08"), Q.start);
  const mid = dailyTotal(Q, "2026-12-01", "2026-12-15");
  assert.ok(mid > Q.start && mid < Q.target);
  assert.equal(dailyTotal(Q, "2026-11-01", "2026-12-15"), Q.target);
  assert.ok(Q.start >= 5 && Q.start <= 10 && Q.target === 20);
});

test("a full day matches the plan's mix (section 10)", () => {
  const tue = allocate(Q, 20, "2026-12-08"); // Tuesday: weekly slot goes to the fallback type
  assert.equal(sum(tue), 20);
  assert.deepEqual(tue, { game: 1, discover: 2, ways: 7, word: 3, scenario: 2, clip: 2, grammar: 1, culture: 1, quiz: 1 });
  const mon = allocate(Q, 20, "2026-12-07"); // Monday: teacher or data, alternating by ISO week
  assert.equal(sum(mon), 20);
  assert.equal(mon.ways, 6);
  const next = allocate(Q, 20, "2026-12-14");
  assert.ok((mon.teacher ?? 0) + (mon.data ?? 0) === 1 && (next.teacher ?? 0) + (next.data ?? 0) === 1);
  assert.notDeepEqual(Boolean(mon.teacher), Boolean(next.teacher));
});

test("small days keep the daily game and an article, and sum to the total", () => {
  for (const total of [5, 6, 8, 10, 13]) {
    const m = allocate(Q, total, "2026-12-09");
    assert.equal(sum(m), total, `total ${total}`);
    assert.equal(m.game, 1);
    assert.ok(m.discover >= 1);
  }
});

test("quotaFor bundles total and mix", () => {
  const q = quotaFor(Q, null, "2026-12-08");
  assert.equal(q.total, Q.start);
  assert.equal(sum(q.mix), Q.start);
});
