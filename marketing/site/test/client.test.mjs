import test from "node:test";
import assert from "node:assert/strict";
import { spawnSync } from "node:child_process";
import path from "node:path";
import { nextStreak, scoreGuess, shareText } from "../static/game-core.js";
import { HERE } from "./helpers.mjs";

test("game scoring: Wordle rules for repeated letters, accent-insensitive", () => {
  assert.deepEqual(scoreGuess("lapin", "lapin"), ["hit", "hit", "hit", "hit", "hit"]);
  assert.deepEqual(scoreGuess("nipal", "lapin"), ["near", "near", "hit", "near", "near"]);
  assert.deepEqual(scoreGuess("aaxxx", "abcde"), ["hit", "miss", "miss", "miss", "miss"]);
  assert.deepEqual(scoreGuess("cine", "ciné"), ["hit", "hit", "hit", "hit"]);
});

test("the share grid never spoils the answer", () => {
  const t = shareText({ langName: "French", number: 3, guesses: ["jambo", "jambe"], answer: "jambe", max: 6, won: true });
  assert.match(t, /^Okiri French #3 2\/6\n/);
  assert.doesNotMatch(t, /jamb/i);
  assert.equal(t.split("\n").length, 3);
});

test("streaks continue on consecutive days and reset on a miss or a gap", () => {
  let s = { streak: 0, best: 0, last: null };
  s = nextStreak(s, "2026-12-08", true);
  s = nextStreak(s, "2026-12-09", true);
  assert.equal(s.streak, 2);
  assert.equal(nextStreak(s, "2026-12-11", true).streak, 1);
  assert.equal(nextStreak(s, "2026-12-10", false).streak, 0);
  assert.equal(nextStreak(s, "2026-12-10", false).best, 2);
});

test("client scripts parse", () => {
  for (const f of ["site.js", "search-core.js", "game-core.js"]) {
    const r = spawnSync(process.execPath, ["--check", path.join(HERE, "..", "static", f)], { encoding: "utf8" });
    assert.equal(r.status, 0, `${f}: ${r.stderr}`);
  }
});
