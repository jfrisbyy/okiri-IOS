// The whole dry-run day, fast mode (no media rendering), for fr plus the es fixture language.
// Uses a tiny generated video as a "rendered example" so scheduling and analytics run too.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { MARKETING_DIR, assembleLanguages, reviewedCaption, runDay } from "../daily.mjs";

const hasFfmpeg = spawnSync("ffmpeg", ["-version"]).status === 0;

function listState() {
  const out = [];
  const walk = (d) => { for (const f of fs.readdirSync(d, { withFileTypes: true })) f.isDirectory() ? walk(path.join(d, f.name)) : out.push(path.join(d, f.name)); };
  walk(path.join(MARKETING_DIR, "state"));
  return out.sort();
}

test("fixture languages are added only when asked, and never shadow a real language", () => {
  const out = fs.mkdtempSync(path.join(os.tmpdir(), "okiri-langs-"));
  const cfg = JSON.parse(fs.readFileSync(path.join(MARKETING_DIR, "config", "pipeline.json"), "utf8")).pipeline;
  const a = assembleLanguages({ marketingDir: MARKETING_DIR, cfg, outDir: out, codes: ["fr", "es"] });
  assert.deepEqual(fs.readdirSync(a.dir).sort(), ["es.json", "fr.json"]);
  assert.deepEqual(a.fixtureCodes, ["es"]);
  assert.equal(JSON.parse(fs.readFileSync(path.join(a.dir, "fr.json"), "utf8")).handle, "@okirifr");
  assert.throws(() => assembleLanguages({ marketingDir: MARKETING_DIR, cfg, outDir: out, codes: ["zz"] }), /no languages\/zz.json/);
});

test("the caption is the reviewed hook line, never the unreviewed script title", () => {
  const cap = reviewedCaption(path.join(MARKETING_DIR, "content", "fr", "04-phrase", "script.json"));
  const s = JSON.parse(fs.readFileSync(path.join(MARKETING_DIR, "content", "fr", "04-phrase", "script.json"), "utf8"));
  assert.equal(cap, s.events.find((e) => e.type === "hook").text.replace(/\*\*/g, "").trim());
  assert.notEqual(cap, s.title);
});

test("a full dry-run day: every stage runs, nothing reaches the network, committed state is untouched", { skip: !hasFfmpeg && "ffmpeg missing", timeout: 300_000 }, async () => {
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), "okiri-day-"));
  const examples = path.join(tmp, "examples");
  fs.mkdirSync(examples);
  const video = path.join(examples, "04-phrase.mp4");
  const r = spawnSync("ffmpeg", ["-v", "error", "-y", "-f", "lavfi", "-i", "testsrc=size=108x192:rate=30:duration=1", "-f", "lavfi", "-i", "anullsrc=r=48000:cl=stereo", "-shortest", "-pix_fmt", "yuv420p", "-c:v", "libx264", "-c:a", "aac", video]);
  assert.equal(r.status, 0);
  fs.writeFileSync(path.join(examples, "review-queue.json"), JSON.stringify({ items: [
    { id: "fr-04-phrase", type: "phrase", lang: "fr", script: "content/fr/04-phrase/script.json", video, duration: 20 },
    { id: "fr-01-viral", type: "viral", lang: "fr", script: "content/fr/01-viral/script.json", video: path.join(examples, "missing.mp4") },
  ] }));
  const before = listState();
  const logs = [];
  const s = await runDay({ day: "2026-12-09", langs: ["fr", "es"], examples, fast: true, out: path.join(tmp, "day"), log: (m) => logs.push(m) });

  assert.deepEqual(s.errors, [], JSON.stringify(s.errors));
  assert.equal(s.network.attempts, 0, JSON.stringify(s.network));
  assert.equal(s.ok, true);
  assert.deepEqual(s.languages.sort(), ["es", "fr"]);
  assert.deepEqual(s.fixture_languages, ["es"]);
  for (const st of ["evening", "picks", "cutoff", "studio", "checks:videos", "variants", "carousels", "schedule", "site", "pins", "newsletter", "fastlane", "posts", "analytics", "weekly"]) assert.ok(s.stages[st] && !s.stages[st].error, st);

  // ideas: a curated board for fr, autopilot (no board) for es, both in the order
  assert.match(s.stages.evening.board_cards.fr, /curated/);
  assert.match(s.stages.evening.board_cards.es, /^0 cards .*autopilot/);
  assert.ok(s.stages.cutoff.languages.fr.lanes.picked > 0);
  assert.ok(!s.stages.cutoff.languages.es.lanes.picked);
  // studio: fr produced from examples, es has none (no reviewed Spanish exists)
  assert.equal(s.stages.studio.languages.fr.produced.length, 2);
  assert.equal(s.stages.studio.languages.es.produced.length, 0);
  // checks ran for real (python), mock judges
  assert.ok(s.stages["checks:videos"].results.every((x) => x.mode === "mock"));
  // the phrase item passed its gates and was scheduled on the mock Upload-Post, then published and measured
  assert.ok(s.stages.schedule.scheduled >= 2, JSON.stringify(s.stages.schedule));
  // approvals go through the review page: batch + page written, simulated owner, captions from the copy sidecar
  const rv = s.stages.schedule.review;
  assert.ok(rv && fs.existsSync(path.join(s.out, rv.page)), JSON.stringify(rv));
  assert.equal(rv.approved, rv.approvable);
  const batch = JSON.parse(fs.readFileSync(path.join(s.out, "review", "batch-2026-12-09.json"), "utf8"));
  const phrase = batch.accounts.fr.entries.find((e) => e.id === "fr-04-phrase");
  assert.ok(phrase.approvable && phrase.caption.hashtags.length, JSON.stringify(phrase));
  assert.ok(Object.keys(s.stages.schedule.by_account).every((k) => k.startsWith("fr/")));
  assert.ok(s.stages.analytics.collected.measured >= 2);
  assert.ok(s.stages.analytics.post_performance >= 1);
  assert.ok(s.stages.analytics.taste_model.records >= 1);
  assert.equal(s.stages.weekly.week, "2026-W50");
  assert.ok(s.stages.weekly.report.every((f) => !f.startsWith("..")), "reports stay inside the day folder");
  // site + newsletter never publish or send in a dry run
  assert.equal(s.stages.site.languages.fr.would_publish, 0);
  assert.equal(s.stages.newsletter.languages.fr.sent, false);
  assert.ok(fs.existsSync(path.join(s.out, "summary.json")));
  assert.deepEqual(listState(), before, "dry run must not write committed state");
  // env restored
  assert.notEqual(process.env.OKIRI_OFFLINE, "1");
});
