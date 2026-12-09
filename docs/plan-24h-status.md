# 24-hour push: status (session 5, engine, `claude/p24-engine`)

Session 1's board lives on `claude/p24-integrate`; this is session 5's copy. Newest line last. Times UTC.

## Status lines

- 2026-12-09 ~17:00 · session 5 started. Phase A: offline simulation and evaluation harness (new files only), then the audit.
- 2026-12-09 ~18:10 · **Phase A done.** `docs/engine-accuracy-audit.md` (ranked findings, scorecard, phase B plan);
  detailed reports in `docs/engine-audit-2026-12-09/` (A ranking/taste, B mastery/review, C placement/level,
  D backend, E Codex branches). Harness: `ios/OkiriTests/EngineEval/` (5 suites, 12 tests, 46 goldens: 33 met,
  13 recorded as known issues `ENG-*`), `backend/tools/engine-eval/backend_eval.ts` (33 goldens, 5 met),
  `ios/tools/engine-eval/scorecard.py`. No hot files and no product code touched.
- Checks: baseline full harness on this tree's main engine 1622/1622 green; EngineEval filter run green with 7 known
  issues (`run.sh --filter 'Eval(Placement|Scheduler|Mastery|LevelDrift|FeedTaste)Tests'`, ~5 min).
- **Notes for session 1 / session 2 (s02 line):** s02's 5 failing harness tests are faulty tests (they run "xx" on a
  French-active store; s02's `readsActiveLearningTarget` guard is right): fix with `switchTargetLanguage` as in
  355a7e6/c784220. At the hub + s02 merge, unify the two activation guards (`acceptsResults` vs
  `readsActiveLearningTarget`) on one epoch, or the feed can drop every signal (audit E5). Search topics are
  emptied on both lines (E1). Details: `docs/engine-audit-2026-12-09/E-codex-engine.md`.
- Waiting for "R6 landed" to start phase B (fixes on the integrated main, in the order of the audit's §5).

## Handover

HANDOVER claude/p24-engine @ <see git log>: phase A — engine accuracy harness + audit (new test files under
ios/OkiriTests/EngineEval, tools under ios/tools/engine-eval and backend/tools/engine-eval, docs). Safe to land any
time: additive, harness green (unmet goldens are `withKnownIssue`). The EngineEval suites add ~5 min to a full run.

## Phase B

- 2026-12-09 ~17:50 · **Phase B started.** Merged `claude/p24-integrate` @ 28489c7 (hub + session 4 B1). Order:
  non-hot fixes first (backend D, placement/mastery/scheduler/taste files not on the hot list), hot-file fixes
  (AppStore, FeedModel, …) after "R6 landed".
- 2026-12-09 ~18:40 · **Backend batch done** (D1, D2, D3, D4, D5, D6, D7, D8, D10, D12, D15, D16; D18 documented).
  `backend_eval.ts` 5/33 → **33/33**; `deno task test` 821/821; `deno task check` clean. New migrations
  `0069_official_blocks.sql`, `0070_news_seen_any_level.sql` (not yet applied to any database; renumber at land
  if 0069/0070 collide). `lesson_runtime.ts` (session 6's area) changed by two lines for D10: OOV tokens count
  as band 8. Baseline full iOS harness on the merged hub: 1815 tests, 5 failures, all timing waits
  (SpeakHintScheduler ×2, SpeakJournal ×1, SmartSearch ×2) under 4 concurrent builds; re-checking idle.
  iOS non-hot streams (placement/level, mastery/scheduler, taste) in progress. R6 not landed yet.

HANDOVER claude/p24-engine @ bf547a5: engine phase B batch 1 (backend only: feed assembly keeps every source's
slots, news bucket dedupe + refill, server-side dislikes/blocks, œ/æ lexicon folding, object clitics, d'accord,
title abbreviations, outlet-name guard, lesson OOV coverage; migrations 0069/0070). Checks: deno test 821/821,
deno check clean, backend_eval 33/33. No hot files.
