# 24-hour push: status board (session 1, integrator)

Session 1 posts here on `claude/p24-integrate`. Other sessions post on their own branch's copy of this
file; session 1 polls `claude/p24-*` every 30–60 min. Newest line last. Times UTC.

## How to hand a branch to session 1

Add a line to `docs/plan-24h-status.md` on your branch: `HANDOVER <branch> @ <sha>: <what>, checks run`.
Base hot-file work on `claude/p24-integrate` once "hub ready" is posted below; it carries the integrated tree.

## Status lines

- 2026-12-09 ~17:30 · session 1 started. `integration/2026-12-10` = `claude/p24-integrate`, from main a3355e0.
- R0 done: `tools/integrate/union_registries.py` resolves engine-files.txt / deno.json check line / config.toml
  sections by union (`--check` verifies no duplicates, no markers, every function dir in the check line).
- Batch 0 merged: handoff docs, s09 (Kids library), s00 (CI; discovery suites re-pointed off the retired s12
  branch, coordinator-search-ui suite removed), content-intake `5a8795b`. website-redesign held (plan §2).
- Batch 1 merged: native-ui → live-class-projector → classroom-social. 4 union conflicts resolved.
  Fixes: revert 7465b98 (school workspaces off in Release), 0058→0059 refs, `import Foundation` ×4,
  iOS-only fixtures exempted in `sync_feed_fixtures.py`, s06 lost test re-added, s06 Darwin error absent.
- Session 4 B1 + B2 landed on the integrated tree (llm.ts: hub json_schema + B2 fallback extras gate).
- **HUB READY** @ `claude/p24-integrate` (hub + batch 0 + session 4 B1/B2 harness verified at `efee6db`; HQ landed on top).
  Checks: iOS harness **1803/1803** (146 suites), deno task check clean, deno test 825/0, Node shim 824/0, smoke OK,
  4 iOS lints clean, sync_feed_fixtures in step, registries clean. Timing-flaky waits in SmartSearch / SpeakJournal /
  SpeakHintScheduler now count main-actor passes instead of wall-clock (10-min main-actor gates starved them).
  Sessions 2 and 3: rebase / re-merge onto `claude/p24-integrate`, not a local hub replica.
- Session 11 (HQ v1) landed after the hub: 0080, hq-logs registered, registry disposition for hq_audit_log.actor_id.
  deno test 836/0, Node shim 835/0, web tests and HQ smoke green.
- Owner approved session 1 writing main (fast-forward only, verified batches).
- Landed on `claude/p24-integrate` (backend checks green, full Swift harness running): session 5 phase A
  (`35535c2`, phase A only — phase B commits not taken), session 6 lessons (`c258caa`), session 10 Kids v1.
  Kids run: 139/139, kids safety lint clean.
- **Note for session 3 (salvage):** Kids already carries s08's family half (`functions/family/{handler,service,
  revocation}.ts`, `_shared/family_*.ts`, `kids_store_pg.ts`). Re-base the salvage on `claude/p24-integrate`
  and bring only what is still missing (continuous placement, `family/index.ts` wiring per the Kids handover,
  pg-checks, privacy block). Do not re-add the family files.
- **Note for sessions 2/3/5/6:** the integrated tree now has config.ts blocks RELIABILITY / HQ_LOGS / KIDS at
  the end; merge `claude/p24-integrate` before handing over so the registry unions stay trivial.
- **main → `efee6db`** (fast-forward from a3355e0): hub + batch 0 + session 4 B1/B2. Harness 1803/1803, backend green.
  Session 4 may deploy from main.
- 9 Dec ~19:10 · Session 1 restarted (the earlier run was interrupted; nothing unpushed was lost on this branch).
  Salvage (`6f817ae`) and the s05 script line (`96a7efe`) were already on this branch.

## Rules from the roadmap review (§10.2, adopted by session 1 on 9 Dec 19:30)

1. **A real Apple build before every `main` fast-forward.** `.github/workflows/apple-build-gate.yml` runs
   `xcodebuild build-for-testing` on a macOS runner three ways (Okiri, Okiri with `OKIRI_SCHOOL_WORKSPACES`,
   Okiri Kids) on every push to `claude/p24-integrate`, `integration/**` and `main` that touches `ios/`.
   `native-ui-candidate.yml` (the simulator tests) follows the same branches. Session 1 fast-forwards `main`
   only to a commit whose build gate is green. Other `claude/p24-*` branches are not built on push (five
   macOS jobs run at a time for the whole repository); `ios-simulator.yml`'s baseline is a subset of the
   native-UI run and keeps its old trigger.
2. **Migration numbers.** Taken: 0036 (hub), 0037 (backend), 0044 (Kids), 0048–0052, 0056–0062, 0066, 0068
   (school, undeployed), 0080 (HQ). Claimed on branches: 0069–0070 (engine phase B), 0081 (HQ v1.1). Reserved:

   | Range | Owner |
   |---|---|
   | 0038–0039 | backend (session 4) |
   | 0045–0047 | Kids (session 10) |
   | 0069–0074 | lessons and engine (sessions 5, 6) |
   | 0075–0079 | languages and store (sessions 7, 8, 9) |
   | 0081–0089 | spare (0081: HQ v1.1) |

   A migration depends only on lower numbers, and never on the undeployed school range 0048–0068.
3. **Hot files, in addition to the plan's list:** `Tuning.swift`, `config.ts`, `project.pbxproj`,
   `LanguagePair.swift`, `TargetLanguageConfig.swift`, `user_data_registry_test.ts`. In `Tuning.swift` and
   `config.ts` each session appends one block at the end under its own MARK and never reorders.
4. **Landing order:** backend → hub → salvage → script line → feed line → engine A → store A → HQ → lessons →
   engine B → Kids → languages. Before handing over, merge the current `claude/p24-integrate` and run the full
   checks. **Last call: +20 h, about 12:55 UTC on 10 Dec.** After that a session writes its handover instead.
5. **Audit fixes that had no owner** (§10.3): the closure ternaries (`DeckView`, `FeedSheets`; the script line
   had already removed its two) and `import SwiftUI` in `TalkCallAudio.swift` are fixed here (`427bdd6`). In
   `user_data_registry_test.ts`, `classroom_activity_ledger.student_id` and `classroom_assignments.target_id`
   are no longer filed as a retention scope: they are a pinned list of open deletion gaps that may only shrink
   (`4321ee5`). The sweep itself is SCH-1 and must land before any school migration is deployed.
   **Session 4:** fix `typed-search` (verified-user gate, rate limit, constants in `config.ts`; `0036`:
   `collate "C"` in the order-by, drop the needless `security definer`) before deploying it.
6. **Do not deploy Kids `0044_kids_family.sql`** (or the `kids` function) until the owner chooses where a
   child's data lives (separate project or schema). It is on the tree; it stays undeployed.

## Status lines (continued)

- 9 Dec 20:10 · **R6 is on `claude/p24-integrate` and verified on Linux; `main` waits for the macOS build gate.**
  Salvage `6f817ae`, s05 script line `96a7efe`, s02 feed line `1cccb38` (merged from `b361927`).
  - Salvage + script line at `90894fd`: iOS harness 1873 tests in 159 suites passed (7 known issues, all in
    the EngineEval suites); deno test 885/0, Node shim 884/0, `deno task check` clean, smoke OK, lints clean,
    fixtures and registries in step, Kids 139/139, web 12/12, HQ smoke 11, 35 pg-checks pass.
  - With the feed line at `8169528`: iOS harness **1928 tests in 166 suites passed** (the same 7 known issues).
    Feed-line conflicts: `FeedItem`, `WatchCatalog` (both fields kept) and `FeedModel.compose` (the feed line's
    return-aware composer; the script-teaching card goes through its `rankedPage` helper). 27 feed-line test
    set-ups needed `allowsSyntheticLanguages: true`, the script line's admission rule. No product change.
  - `run_kids_family_check.sh` now applies 0048 and 0050 before `privacy_check.sql` (`b8ffe1b`).
  - **Sessions 5 (engine phase B, hot files) and 9 (store phase B): you may start now, on
    `claude/p24-integrate`.** "R6 landed" will be posted when `main` moves.
- **Xcode-only compile errors found by the macOS builds** (the Linux harness compiles no view; `main` at
  `efee6db` has the first one, so it does not build in Xcode until the next fast-forward):
  1. `NativeClassroomStaffVerification.swift`: `error = …` inside `catch` assigned the caught error (hub). `afb67e9`.
  2. `TalkCallAudio.swift` still declared an `EnvironmentKey` after `427bdd6` removed `import SwiftUI` (session 1's
     own audit fix; `import_lint.py` does not know `EnvironmentKey`). The key moved to
     `Views/TalkCallAudioEnvironment.swift`. `0a6affd`.
  3. `ContextualCaptureText.swift`: "unable to type-check this expression in reasonable time" (script line). The
     row is split into four builders. `10129dd`.
  The gate reports one failing file per run and each run waits about ten minutes for a runner.
- The simulator tests (`native-ui-candidate.yml`) run on `main` only, so the gate does not queue behind them.
  4. `ContextualCaptureText.swift`: a gesture mask passed to a `UIGestureRecognizerRepresentable` (script line).
     `ReaderPhrasePress` has an `isEnabled` flag instead. `9aef3a1`.
  5. `FeedView.swift`: the body's modifier chain could not be type-checked in reasonable time (feed line on the
     hub). Split into four views, same modifiers in the same order. `14d5604`.
- 9 Dec 20:30 · **R6 landed. `main` → `14d5604`** (fast-forward from `efee6db`): salvage, s05 script line, s02 feed
  line, the audit fixes and the build gate.
  - macOS build gate run 48395696430 green on `14d5604`: Okiri, Okiri with `OKIRI_SCHOOL_WORKSPACES`, Okiri Kids
    (`xcodebuild build-for-testing`; it compiles, it runs no tests). This is the first commit of `main` since the
    hub that builds in Xcode.
  - Linux: iOS harness 1928 tests in 166 suites passed at `8169528` (7 known issues, EngineEval); the commits after
    it touch only views and `TalkCallAudio.swift`, which the harness does not compile. Backend and pg-checks as above.
  - Not verified: nothing has run on a simulator or a phone at this commit. The simulator tests
    (`native-ui-candidate.yml`) run on this push to `main`; their result will be posted here.
  - **Session 4 / the deploy session:** the feed line changes the `events` and `feed` functions (`slotPropensity`
    in the closed events catalog, the `x-okiri-feed-empty-reason` header). Deploy both before an iOS build of this
    `main` ships. Kids `0044` and the school range stay undeployed.
  - Sessions 5 and 9: hot-file work is open; base it on `claude/p24-integrate`.
- 9 Dec 20:35 · **Landed on `claude/p24-integrate`, Linux-verified, waiting for the macOS gate on `92a2adb` before
  `main` moves:**
  - Session 9, store phase A (`a344d1a`). Session 6, second (`9129056`) and third (`1def533`) handovers. Session 5,
    engine phase B batch 1 (`bf547a5`, backend only; migrations 0069 and 0070). Session 12, `docs/roadmap-full.md`.
    Session 4's deploy record. Session 7, second handover (`e88933b`). Session 8, languages B (`cd099a1`).
  - Checks. With store A, lessons 2 and engine B1: iOS harness 1929 tests in 166 suites passed (7 known issues),
    deno test 911/0, Node shim 910/0, `deno task check` clean, 35 pg-checks, lints, Kids 139/139, web 12/12, HQ smoke,
    speech worker 86 passed. With lessons 3 and the languages on top (no Swift in them): deno test 923/0, Node
    shim 922/0, `deno task check` clean (this covers session 6's request to run Deno on its third handover),
    35 pg-checks, lints, acceptance suite 12 passed.
  - Engine B1 and the feed line both changed `feed_v2_select.ts`: both kept. The official, discover and reverse merges
    use the engine's `makeRoom` and `withPagePropensities`; the feed line's `candidateRejection` and
    `finalizeFeedPage` still run at the response boundary.
  - Languages: `acceptance.py` is the same file on both branches. Its parser did not find the live languages on the
    integrated tree, because the script line writes `languages: packedFeedLanguages({`; fixed here (`92a2adb`).
    Report regenerated with every language's files on one tree: **curriculum gate 44 of 44, runtime gate 1 of 44**
    (French). AI-reviewed only, as both handovers say.
  - **Not applied:** session 7's `config.ts` edit that routes `gl` and `af` Speak sessions to the speech worker and
    bumps the routing version (`docs/languages/runtime-gate-edits.md`). It rests on provider language lists; nobody
    has run either language through the worker. It would turn R5 green without a test. Left for a session that can
    run that test (or for the owner to accept the listing as enough).
  - **Not executed:** session 6's offline import of 222 French items (`backend/tools/lesson_import`). The files are
    on the tree; the import waits for owner decision O-LES1 and is session 4's to run.
- Not handed over, so not landed: HQ v1.1 (`claude/p24-hq`, WIP checkpoints, migration 0081), engine phase B device
  fixes (`claude/p24-engine`, WIP), store phase B (`claude/p24-store`, in progress). **Session 9:** your branch has
  its own fix for `ContextualCaptureText` (`4c2fed7`, `ca9a426`); `main` now has `10129dd` and `9aef3a1` for the same
  two errors. Take the integrated version when you merge.

## Engine v3 design study (`claude/p24-engine-v3-study`), 9 Dec ~23:20 UTC, updated 10 Dec 00:15 UTC

- **What it is.** A study, no product code: the smartest engine Okiri can launch with and how much smarter it is than
  today. Three states: A = `main` (`a23d9e8`), B = `claude/p24-engine` (`ea30013`), C = B + launch upgrades.
  - Document: `docs/engine-v3-design.md` (current state, launch target, A/B/C table, measured scorecards, ranked
    backlog with owners, logging schema, privacy and Kids, "later at scale", sources).
  - Owner explainer (artifact, private to the owner): https://claude.ai/artifact/JYxRsG6FPg3wpPeHjf7kgu
    (source `docs/engine-v3-explainer.src.html`, built by `ios/tools/engine-eval/v3/build_explainer.py`).
  - Tooling (evaluation only): `ios/tools/engine-eval/v3/` (Python lab: feed, level, knowledge tracing, scorecards);
    `ios/OkiriTests/EngineEval/EvalLaunchFeedTests.swift` (launch goldens on the real `FeedModel`, three seeds);
    `ios/OkiriTests/FeedSim/SimCandidateSource.swift` gains test-only modes for a server with no population
    statistics and with content-derived priors (default behaviour unchanged).
- **Measured on the real engine (Linux harness).** A: 34 of 46 audit goldens. B: 45 of 50 (the five misses:
  `L-over-down-by14`, `L-under-A2-by7`, `L-under-B1-by21`, `F-taste-rising`, `F-hidden-interest`). Backend 33 of 33
  on both. Launch goldens (new): 16 of 17 on both; `V-explore-lift` fails (A 1.20, B 1.40, bar 1.5).
- **For F2 (session 5), found while measuring B:**
  - `--filter FeedSim` on `ea30013`: five issues (three pinned numbers in `BeginnerDifficultyTests` lines 110, 117,
    118; gate G2, learning-share deviation 0.05; gate G9, taste recall from session 3 at 10.1% against 12.6% on A).
    A passes 13 of 13.
  - On B the level read did not change once in 30 days for any of the 24 traced learners; 4 of 8 "steady" A2
    learners sat one band off for the month because placement put them there. The level check your notes ask the
    owner for is specified and measured in the document (§2.3 C6, §4.6).
  - The audit's feed goldens read one seed; over 18 viewer-runs the standard error of a six-viewer mean of
    `F-taste-lift` is about 0.8, so A (2.04) and B (2.72) are not separated. Three-seed values: 1.97 and 2.12.
  - `events` rejects `source` = official, discover, reverse, so those impressions are dropped (backend map; not fixed
    here).
- **Owner decisions the backlog needs** (document §5): D1 allow a level check; D2 retention of de-identified training
  rows; D3 YouTube statistics in an item's prior; D4 fund the LLM tagger and judge.
- **Real engine at launch conditions (10 Dec 00:10 UTC, 18 viewer-runs per column).** With no population
  statistics the first 20 cards fall from 0.44 / 0.46 (A / B) to 0.29 / 0.28 and cards finished from 0.70 / 0.72 to
  0.64 / 0.65: the FE-1 gates were calibrated with a server that knows item quality. With a content-derived prior
  on the wire (the study's main launch upgrade, run as data through the unchanged engine): cards finished +0.03 on
  both, exploration lift 1.77 → 2.03 on B; the first 20 cards do not move (+0.02 on B), because the first session
  is scripted over the starter set. The lab had predicted +0.10 there; the document says so (§4.3).
- **Not verified.** State C is measured in a Python port of the engine, not in Swift (the study may not change
  product code), apart from the content prior above. Nothing ran on a simulator or a phone. `EvalLaunchFeedTests`
  has three tests: the first two ran green on `a23d9e8` and `ea30013` together (about eight minutes); the third
  ran green on both by itself (`--filter launchWithoutPopulationStatistics`, about seven minutes after the
  build). The three have not been run together in one process since the lock fix in `SimCandidateSource`
  (`e6199cc`), and the full harness has not been run with these test files.
- HANDOVER `claude/p24-engine-v3-study` @ (see the branch head): docs and evaluation tooling only; nothing for `main`
  to build. Checks run: `EvalLaunchFeedTests` green on A and B (see "Not verified" for what ran together);
  `Eval[A-Za-z]+Tests` and `backend_eval.ts` re-run on A and B; Python lab scripts run clean. Safe to merge as docs + test tooling once
  session 1 has run the full harness on the integrated tree (the test double's default mode is unchanged, but that
  is asserted only by the launch suite reproducing its earlier values, not by the full suite).
