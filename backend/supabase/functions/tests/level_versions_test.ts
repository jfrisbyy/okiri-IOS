// FE-7: shared level versions for guests and free learners, the judge log, entitlements.
// Every per-language test runs for French and the synthetic "xx".

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { effectiveTier, personalRewriteAllowed } from "../_shared/entitlements.ts";
import { StubLlm } from "../_shared/llm.ts";
import { MeteredLlm } from "../_shared/metered_llm.ts";
import { MemoryCaps, MemoryEntitlements, MemoryJudgeLog, MemoryLevelVersions, MemoryOriginals, MemoryRewriteCache } from "../_shared/originals_memory.ts";
import { judgeThis, levelTailoring, levelVersion, readyForSampledAudits, rewriteOriginal, runLevelVersions } from "../_shared/rewrite_service.ts";
import type { LevelDeps } from "../_shared/rewrite_service.ts";
import { checkRewrite, namesOutlet } from "../_shared/rewrite_checks.ts";
import { GOOD_REWRITE, original, SOURCE_BODY, TAILORING } from "./originals_fixtures.ts";

const NOW = new Date("2026-12-07T10:00:00Z");

async function setup(script: ConstructorParameters<typeof StubLlm>[0] = { rewrite: GOOD_REWRITE }, rowOver = {}) {
  const store = new MemoryOriginals();
  const id = (await store.insert(original(rowOver)))!;
  const caps = new MemoryCaps();
  const stub = new StubLlm(script);
  const levels = new MemoryLevelVersions();
  const judgeLog = new MemoryJudgeLog();
  const deps: LevelDeps = {
    store, cache: new MemoryRewriteCache(), caps, llm: new MeteredLlm(stub, caps, () => "2026-12-07"), now: () => NOW, judgeLog, levels,
    lexProfile: (language) => Promise.resolve(language === "fr" ? { lex: { lemmaIds: [1], counts: [2], bands: [1], forms: { tok: 1 }, wps: null, sps: null }, lexiconVersion: 3 } : null),
  };
  return { store, id, caps, stub, levels, judgeLog, deps };
}

Deno.test("one level version per original per (language, level), written once and shared by every later learner", async () => {
  for (const language of ["fr", "xx"]) {
    const s = await setup();
    const first = await levelVersion(s.deps, { originalId: s.id, language, level: "A2" });
    assert(first.ok && !first.cached);
    if (!first.ok) return;
    assertEquals(first.rewrite.version, "level");
    assertEquals(first.rewrite.nativeLanguage, null);
    assertEquals(first.rewrite.targetLanguage, language);
    const calls = s.stub.calls.length;
    const again = await levelVersion(s.deps, { originalId: s.id, language, level: "A2" });
    assert(again.ok && again.cached);
    assertEquals(s.stub.calls.length, calls, "a stored version costs nothing");
    const other = await levelVersion(s.deps, { originalId: s.id, language, level: "B2" });
    assert(other.ok && !other.cached, "another level is another version");
    assertEquals(s.levels.versions.size, 2);
    const stored = [...s.levels.versions.values()][0];
    assertEquals(stored.lexiconVersion, language === "fr" ? 3 : null, "profiled where the language has a lexicon");
    assertEquals(s.caps.rewrites.size, 0, "level versions never touch a per-learner allowance");
  }
});

Deno.test("wave 2: a level version carries the source's publication date, stored or fresh; null stays null", async () => {
  for (const language of ["fr", "xx"]) {
    const s = await setup();
    const fresh = await levelVersion(s.deps, { originalId: s.id, language, level: "A2" });
    assert(fresh.ok);
    if (!fresh.ok) return;
    assertEquals(fresh.rewrite.publishedAt, "2026-12-07T08:00:00.000Z");
    const stored = await levelVersion(s.deps, { originalId: s.id, language, level: "A2" });
    assert(stored.ok && stored.cached);
    if (!stored.ok) return;
    assertEquals(stored.rewrite.publishedAt, "2026-12-07T08:00:00.000Z");
    const undated = await setup(undefined, { publishedAt: null });
    const u = await levelVersion(undated.deps, { originalId: undated.id, language, level: "A2" });
    assert(u.ok);
    if (!u.ok) return;
    assertEquals(u.rewrite.publishedAt, null);
  }
});

Deno.test("wave 2: verdicts are kept 180 days, and the housekeeping job prunes at the same age", () => {
  assertEquals(CONFIG.judgeLog.retentionDays, 180);
  const job = Deno.readTextFileSync(new URL("../../../migrations/0015_feed_v2_schedules.sql", import.meta.url));
  const m = job.match(/delete from public\.judge_verdicts where created_at < now\(\) - interval '(\d+) days'/);
  assert(m, "the housekeeping job prunes judge_verdicts");
  assertEquals(Number(m![1]), CONFIG.judgeLog.retentionDays);
});

Deno.test("a level version's prompt is about the level only: no native language, no learner data", async () => {
  const s = await setup();
  await levelVersion(s.deps, { originalId: s.id, language: "fr", level: "B1" });
  const p = s.stub.calls.find((c) => c.task === "rewrite")!;
  assert(p.system.includes("every learner at this level"));
  assert(!p.system.includes("own language is"), "no native language");
  assert(!p.system.includes("target words") && !p.system.includes("weak on"));
  assertEquals(levelTailoring("xx", "C1"), { targetLanguage: "xx", nativeLanguage: null, level: "C1", weakConceptIds: [], targetWords: [], styleHints: [] });
});

Deno.test("the judge runs on every version and every verdict is recorded (no user id, tailoring hash for personal ones)", async () => {
  const s = await setup();
  await levelVersion(s.deps, { originalId: s.id, language: "fr", level: "A2" });
  await rewriteOriginal(s.deps, { originalId: s.id, tailoring: TAILORING, subject: "u:11111111-1111-1111-1111-111111111111" });
  assertEquals(s.judgeLog.verdicts.map((v) => v.task), ["level_version", "personal_rewrite"]);
  const [lv, pr] = s.judgeLog.verdicts;
  assertEquals(lv.supported, true);
  assertEquals(lv.tailoringHash, null);
  assert(/^[0-9a-f]{64}$/.test(pr.tailoringHash!));
  assertEquals(lv.sourceText, SOURCE_BODY);
  assert(lv.candidateText.length > 0);
  assertEquals(lv.sampled, false, "sample rate 1: every rewrite is judged, none is a sampled audit");
  assert(!JSON.stringify(s.judgeLog.verdicts).includes("11111111"), "no user id in any verdict");
});

Deno.test("an unsupported verdict drops the version, is recorded, and the queue retries it", async () => {
  const s = await setup({ rewrite: GOOD_REWRITE, judge: JSON.stringify({ supported: false, issues: ["adds a date"] }) });
  const r = await levelVersion(s.deps, { originalId: s.id, language: "fr", level: "A2" });
  assert(!r.ok && r.error === "unsupported");
  assertEquals(s.levels.versions.size, 0);
  assertEquals(s.judgeLog.verdicts[0].supported, false);
  assertEquals(s.judgeLog.verdicts[0].issues, ["adds a date"]);
  assertEquals(s.levels.queued[0].attempts, 1);
});

Deno.test("text that names the outlet is never stored (the app builds the credit label)", async () => {
  const naming = JSON.stringify({ headline: "Le marché", paragraphs: ["Selon Harbour Times, le conseil a voté. Les travaux commencent au printemps."] });
  const s = await setup({ rewrite: naming });
  const r = await levelVersion(s.deps, { originalId: s.id, language: "fr", level: "A2" });
  assert(!r.ok);
  assertEquals(checkRewrite({ headline: "h", paragraphs: ["harbour times dit"] }, SOURCE_BODY, "A2", "Harbour Times").problems.includes("names_outlet"), true);
  assert(namesOutlet("AP said so.", "AP") && namesOutlet("selon  le monde,", "Le Monde"));
  assert(!namesOutlet("It could happen.", "AP"), "whole words only");
  assert(!namesOutlet("anything", "A"), "a one-letter name never matches");
});

Deno.test("the queue job writes the most requested first, within the daily cap, and stops at the budget", async () => {
  const s = await setup();
  s.levels.queued.push({ originalId: s.id, language: "fr", level: "A1", attempts: 0, error: null }, { originalId: s.id, language: "xx", level: "B1", attempts: 0, error: null });
  const stats = await runLevelVersions(s.deps, () => 100_000);
  assertEquals(stats.written, 2);
  assertEquals(s.levels.queued.length, 0);

  const c = await setup();
  c.levels.queued.push({ originalId: c.id, language: "fr", level: "A1", attempts: 0, error: null });
  c.caps.globals.set("level_version|2026-12-07", CONFIG.levelVersions.dailyCap);
  assertEquals((await runLevelVersions(c.deps, () => 100_000)).stopped, "global_cap");
  assertEquals(c.stub.calls.length, 0);

  const b = await setup();
  b.caps.spent = CONFIG.costCaps.llmDailyBudgetMicroUsd;
  assertEquals(await levelVersion(b.deps, { originalId: b.id, language: "fr", level: "A1" }), { ok: false, error: "budget" });
});

Deno.test("a lookup without generation, unknown and expired originals", async () => {
  const s = await setup();
  assertEquals(await levelVersion(s.deps, { originalId: s.id, language: "fr", level: "A1" }, { generate: false }), { ok: false, error: "not_found" });
  assertEquals(await levelVersion(s.deps, { originalId: "nope", language: "fr", level: "A1" }), { ok: false, error: "not_found" });
  const old = await setup(undefined, { expiresAt: "2026-12-01T00:00:00Z" });
  assertEquals(await levelVersion(old.deps, { originalId: old.id, language: "fr", level: "A1" }), { ok: false, error: "expired" });
});

Deno.test("the free beta only serves shared rewrites, including for a legacy verified paid account", async () => {
  assert(personalRewriteAllowed("paid"));
  assert(!personalRewriteAllowed("free") && !personalRewriteAllowed("guest"));
  assertEquals(effectiveTier("paid", "free"), "free", "an unconfirmed paid claim is free");
  assertEquals(effectiveTier("paid", "guest"), "guest");
  assertEquals(effectiveTier("free", "paid"), "free", "a paid learner may preview the free experience");
  for (const claim of [null, "paid", "free", "guest"] as const) {
    assert(!personalRewriteAllowed(effectiveTier(claim, "paid")), "a past purchase cannot authorize private data in generation");
  }
  const e = new MemoryEntitlements();
  e.tiers.set("u1", "paid");
  assertEquals(await e.tierOf(null), "guest");
  assertEquals(await e.tierOf("u2"), "free");
  assertEquals(await e.tierOf("u1"), "paid");
});

Deno.test("judge sampling: every rewrite at rate 1, none when off, a share when sampled; the switch needs ≥ 90% over enough verdicts", () => {
  assert(judgeThis(() => 0.99));
  assertEquals(CONFIG.judgeLog.sampleRate, 1, "owner decision: the judge runs on every rewrite at first");
  assert(!judgeThis(() => 0, { enabled: false, sampleRate: 1 }));
  assert(judgeThis(() => 0.01, { enabled: true, sampleRate: 0.05 }));
  assert(!judgeThis(() => 0.5, { enabled: true, sampleRate: 0.05 }));
  assert(readyForSampledAudits(600, 0.93));
  assert(!readyForSampledAudits(600, 0.85));
  assert(!readyForSampledAudits(100, 0.99));
});
