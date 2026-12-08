import test from "node:test";
import assert from "node:assert/strict";
import { isoWeek, weekStart, localToUtc, localMinutes, dayInZone, kindFor, profileFor, loadConfig } from "../config.mjs";
import { main } from "../run.mjs";
import { testCtx, req, DAY } from "./helpers.mjs";

test("ISO weeks", () => {
  assert.equal(isoWeek("2026-12-09"), "2026-W50");
  assert.equal(isoWeek("2026-01-01"), "2026-W01");
  assert.equal(isoWeek("2027-01-01"), "2026-W53");
  assert.equal(isoWeek("2025-12-29"), "2026-W01");
  assert.equal(weekStart("2026-W50"), "2026-12-07");
});

test("local wall time to UTC, both sides of DST", () => {
  const tz = "America/New_York";
  assert.equal(new Date(localToUtc("2026-07-01", 12 * 60, tz)).toISOString(), "2026-07-01T16:00:00.000Z");
  assert.equal(new Date(localToUtc("2026-12-01", 12 * 60, tz)).toISOString(), "2026-12-01T17:00:00.000Z");
  assert.equal(new Date(localToUtc("2026-03-08", 12 * 60, tz)).toISOString(), "2026-03-08T16:00:00.000Z");
  const t = localToUtc("2026-11-01", 9 * 60 + 30, tz);
  assert.equal(localMinutes(t, tz), 570);
  assert.equal(dayInZone(t, tz), "2026-11-01");
});

test("kinds and profiles are per language, nothing French-specific", () => {
  const pcfg = loadConfig().publish;
  assert.equal(kindFor("tiktok", "carousel"), "carousel");
  assert.equal(kindFor("instagram_trial", "video"), "trial_reel");
  assert.equal(profileFor(pcfg, { lang: "es" }), "okiri-es");
  assert.equal(profileFor(pcfg, { lang: "es", publish: { profile: "custom" } }), "custom");
});

test("CLI: enqueue, schedule, status, kill, pause/resume, incident (dry-run)", async () => {
  const { ctx } = testCtx();
  const fs = await import("node:fs");
  const path = await import("node:path");
  const file = path.join(ctx.outDir, "reqs.json");
  fs.writeFileSync(file, JSON.stringify([req({ id: "cli1" })]));
  assert.deepEqual((await main(["enqueue", file], { ctx })).added, ["cli1"]);
  const s = await main(["schedule", "--day", DAY], { ctx });
  assert.equal(s.scheduled.length, 1);
  const st = await main(["status", "--day", DAY], { ctx });
  assert.equal(st.caps["fr/tiktok"].video.used, 1);
  assert.equal(st.caps["fr/tiktok"].video.cap, 6);
  assert.equal((await main(["pause", "fr", "tiktok", "test"], { ctx })).paused[0], "fr/tiktok");
  assert.deepEqual((await main(["resume", "fr", "tiktok"], { ctx })).resumed, ["fr/tiktok"]);
  const inc = await main(["incident", "copyright", s.scheduled[0].post, "claim"], { ctx });
  assert.equal(inc.kind, "copyright");
  assert.equal((await main(["kill", "on", "test"], { ctx })).on, true);
  assert.equal((await main(["kill", "off"], { ctx })).on, false);
});
