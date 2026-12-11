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
- 9 Dec 20:47 · **`main` → `a23d9e8`** (fast-forward from `14d5604`): everything in the entry above. macOS build
  gate run 48398972056 green on `92a2adb` (Okiri, Okiri with school workspaces, Okiri Kids); `a23d9e8` adds only this
  file. Backend CI green on `92a2adb`. Still no simulator or device run of this commit: the simulator tests are
  running on `main`.
  - **Deploy session:** new on `main` and not deployed: migrations 0069 and 0070 and the engine B1 backend changes
    (`feed`, `events`, `lexicon`, news and official paths); store A's `speak-transcribe` consent check and the speech
    worker change (needs the additive `delivered_at` column); lessons' `difficulty` v2 and the writer/judge keys
    (both null, so no behaviour change). Kids `0044`, the school range and `typed-search` (until session 4's fix) stay
    undeployed. No generation runs while OpenRouter is unfunded.
- 9 Dec 21:40 · **Simulator tests on `main`** (`native-ui-candidate.yml`, two groups). Both commits compiled and ran.
  - `14d5604`: home-and-playback 60 of 60; speech 17 of 18.
  - `a23d9e8`: home-and-playback 59 of 60; speech 17 of 18.
  - `TalkReplayUITests.testTalkReplayLanguageSwitchClosesFrenchCapture` failed on both. Cause: the DEBUG test host
    `TalkReplayLaunchView` built its store without `allowsSyntheticLanguages`, so since the script line the store
    refused the test's switch to its synthetic language. Fixed in `ca5898e` (DEBUG-only view). Not yet re-run.
  - `ReaderSelectionUITests.testTapAndForwardAndReversePhraseDragOpenTheirGlosses` failed on `a23d9e8` only (the gloss
    header did not appear within 8 s after the tap or drag); it passed on `14d5604`. The failed jobs are re-running to
    tell a flake from a regression. Result to follow here.
- 9 Dec 21:40 · Landed on `claude/p24-integrate` (docs and evaluation results; no product code besides the test host
  fix): session 6 Q1 (`ff5e805`), session 7 Q2 (`97cc66e`), session 8 Q2 (`6de1b64`). deno test 923/0, registries
  clean, acceptance report regenerated (gates unchanged).
- 9 Dec 21:40 · **BOUNCED: session 4's typed-search fix (`claude/p24-backend` @ `11c5a1e`, tip `8fd3c12`).** Reasons:
  1. `deno task test` fails with it: `typed-search edge: guest request, class denial, and empty or unavailable
     transport` (`tests/typed_search_test.ts:357`) expects a signed-out request to get 200 with hits and now gets
     401 "sign in required". The Node shim skips this test (it is Deno-only), which is why 886/886 looked clean.
  2. It is a product change, not only a hardening: the app sends signed-out catalogue searches to `typed-search`
     (`SmartSearchService.swift`: "signed-out learners search too"), guest mode is the App Review demo path, and
     the audit asked for "a per-install/IP rate limiter like `search`" next to the verified-user gate for personal
     access. As written, a guest's catalogue search returns 401.
  To re-hand over: either keep guests served under a per-install and per-IP limit (as `search` does) with the
  personal scope reserved for verified users, or get the owner's decision that guests lose catalogue search and
  change the test and the app's guest path with it. Run `deno task test` (Deno 2.5.6) before handing over. The two
  deploy-record commits on that branch are docs and will land with the re-handover. `typed-search` and `0036` stay
  undeployed meanwhile.
- 9 Dec 22:10 · Simulator re-run on `a23d9e8` (same commit, second attempt): the Reader phrase-drag test passed;
  `NativeClipPlayerUITests.testLocalClipWindowCaptionAndPause` failed instead (Play/Pause label at lines 57 and 59).
  One different timing-sensitive UI test failed in each attempt and each passes in the other, so I read both as
  flaky, not as regressions. The Talk language-switch test failed again, as expected before `ca5898e`.
- 9 Dec 22:10 · macOS build gate run 48411803765 green on `5e8c1a4` (batch 4). **`main` was NOT fast-forwarded to it:**
- 9 Dec 22:03 · **`main` was written by another session.** `a23d9e8..1509803`: `063c6ea` "Add the native UI design
  kit" and `1509803` "Native kit, slice 1 (work in progress)", from the session "F7 Native UI full pass to the kit"
  (branch `claude/p24-native-ui`; no handover line). 34 files, +6054/−1068, including the hot files `FeedModel.swift`,
  `FeedView.swift` and `Tuning.swift`, and a behaviour change (Today is no longer pinned first in the feed). That
  session's own summary says it pushed to `main` to get the full compile ("full compile running, then fast-forward
  or fix"). It had no harness, gate or simulator result when it was pushed.
  - What session 1 did: nothing was reverted and nothing was force-pushed. `main`'s two commits are merged into the
    integrated tree in a scratch worktree (clean merge), lints and the closure-ternary check are clean, and the Linux
    harness is running on the merge. The gate on `main` for `1509803` is running (session 1 cancelled it by mistake
    as a duplicate of its own run, then re-ran it).
  - **F7 session: do not push to `main`.** Push to `claude/p24-native-ui` and add a HANDOVER line; the build gate
    runs on `claude/p24-integrate` when session 1 lands it, or ask session 1 to add your branch to the gate's
    triggers. A second writer makes every fast-forward a race, and `main` is what Rork and the deploy session read.
  - **Owner:** `main` at `1509803` carries a work-in-progress UI rewrite that nobody has verified. If that push was
    your instruction, say so and session 1 keeps merging `main` back; if not, decide whether slice 1 stays on `main`
    (session 1 will not remove it without your word).
- 9 Dec 22:30 · Update on `main`. It moved again at 22:10: `1509803..090938a` (native kit slice 2, the class
  workspace, the Speak journal and Talk call restyles, Kids style, a screenshot workflow and test; 19 files,
  +5003/−1860). Session F3's status section, now on `main`, says the owner asked it to push to `main` so they can
  test on a phone. Session 1 takes that as given: it does not undo those pushes, and from here it merges `main` into
  the integrated tree before each fast-forward. The gate on `main` was green for `1509803` (all three builds, second
  attempt) and is running for `090938a`. F3's own notes say the commits after `1509803` had not been through Xcode
  when `main` was pushed.
  - Merge of `main` (`090938a`) into the integrated tree: one conflict, this file (session 1's lines kept, F3's
    section appended). Lints, fixtures, registries and the closure-ternary check are clean; every changed Swift file
    parses. Linux harness running.
  - Session 9, store phase B (`8c67ad0`) is staged on top of that merge. Conflicts with the kit: `Tuning.swift`
    (both blocks kept) and `FeedSceneCards.swift` (the kit's type and spacing, phase B's guest sign-in line).
    Linux harness running.
  - Both go to `claude/p24-integrate` when their harness runs are green, then through the gate, then to `main`
    together with batch 4.

## Session F3 (native UI, `claude/p24-native-ui`)

- 9 Dec ~22:05 UTC · **Owner asked this session to push to `main` so they can test on a phone.** `main` fast-forwarded
  `a23d9e8 → 1509803` (non-force) by this session at the owner's request, outside the usual integrator path.
  Session 1: `claude/p24-integrate` no longer contains `main`; merge `origin/main` before the next fast-forward.
- HANDOVER claude/p24-native-ui @ 1509803: native kit slice 1 (feed opens on a post, Today un-pinned via
  `FeedModel.pinsTodayCard`; post chrome with caption, byline, Follow, bookmark, Show again; toolbar with avatar
  disclosure, centred selector, one Search; account menu, feed picker, My learning, creator page on the kit's paper;
  guest Following empty state). Checks run: Apple build gate `okiri-school-workspaces` green on `1509803` (run
  48411451843; the `okiri` and `okiri-kids` jobs of that run were cancelled by this session to free a runner and have
  NOT been built); Linux harness 84/84 in FeedSelection, FeedPassTwo, FeedCardDesign, FeedEngine; 4 iOS lints clean;
  sync_feed_fixtures in step. NOT yet run on this SHA: simulator tests and screenshots (native-kit-screenshots run
  48411892686 in progress on `0be41b4`), the full harness (running).
- Known gaps at `1509803`: Show again later stores a scoped request (`FeedSelectionScope.toggleShowAgain`) that the
  ranker does not consume yet (session F2: please bind); no like control on store-mode video pages.
- `71fe162` (card families, native player, Talk call, Speak journal, class workspace, Kids style): Apple build gate
  green on all three configurations (run 48415269806). It is on `main` (`090938a`, pushed at the owner's request).
- 10 Dec ~00:20 UTC · HANDOVER claude/p24-native-ui @ dfe4ff8: the owner's second round (store mode off).
  Video posts carry the line being spoken on the picture in a stable per-post look (`Services/FeedLooks.swift`,
  `Views/FeedCaptionViews.swift`: caption, quote, cover, words, lyrics, podcast), a wide post lists the next lines and
  opens a transcript sheet, a phone on its side puts the line on the picture. The Talk call and the Speak prompt run
  inside their post (no cover): `FeedTalkSceneCard(isActive:)` hosts `ConverseCallView` inline and leaves through the
  existing `leaveCall()`; `FeedSpeakPromptCard(isActive:)` hosts `SpeakView(embeddedPrompt:)` and finishes a recording
  through `finishRecording(reason: .swipe)`. Search, the full player, the word sheet, the reader, Learn and the
  lesson stages are on the kit's paper and forest. More looks: news quote-led report and three-line brief, lesson
  "listen and respond" and "match the pairs", text-scenario picture opening, an audio post card awaiting a source.
  Checks run on `dfe4ff8`: Apple build gate green on `okiri`, `okiri-school-workspaces`, `okiri-kids` (run
  48430731835); simulator UI tests 11 of 12 passed (run 48430733774: all ten `NativeKitScreenshotTests` and
  `NativeHomeUITests.testGuestHomeMenusAndLearning`); Linux harness 1935 tests, exit 0, on `f512504` (models
  unchanged since); foundation, import, language, privacy-manifest and Kids safety lints clean; feed fixtures in step.
  FAILING: `NativeHomeUITests.testGuestSlowDragAndSwipe`. Its recording shows the feed snapping back after a short
  drag and then moving one post on about a third of a second later while the starting post stays current. Cause not
  yet found; a DEBUG-only state trail (`-okiri-feed-debug`) is in the next run. Not verified on a device.
- For session F2 (engine): (1) the English line under captions asks `TranslationService` per line and is off until
  the learner turns it on (`Tuning.feedCaptionTranslationDefaultOn`); only French and English are translated today.
  (2) "Match the pairs" only shows when every pair tap maps onto an item's own options, which real lessons rarely
  allow; making it common needs lesson items that share distractors. (3) `FeedAudioPost` (`Views/FeedAudioCards.swift`)
  is a plain value type for an audio-only song or episode; nothing produces one yet. (4) Still open from before:
  Show again later is stored but not consumed by the ranker.
- For session F4 (store): the in-feed Speak card shows the same privacy disclosure as the Speak screen before a
  recording; the in-feed call and recording stop when a sheet covers the feed or the app leaves the foreground.
- 9 Dec 23:15 · **`main` → `155b039`** (fast-forward from `090938a`). It now holds, on top of F3's native kit commits:
  batch 4 (session 6 Q1, sessions 7 and 8 Q2, the Talk replay test-host fix `ca5898e`) and session 9's store phase B
  (`8c67ad0`).
  - macOS build gate run 48425307848 green on `155b039` (Okiri, Okiri with school workspaces, Okiri Kids). The gate on
    `main` was also green for F3's `1509803` and `090938a`.
  - Linux harness on the same tree: **1940 tests in 167 suites passed** (7 known issues, EngineEval). With `main`'s
    kit commits merged and before store phase B: 1932 in 167. Lints, fixtures, registries clean; Kids 139/139. No
    backend file changed in this step (deno test 923/0 stands from batch 4).
  - Simulator tests on `main` at `090938a` (F3's tip, before this fast-forward), both groups failed, three tests:
    `TalkReplayUITests.testTalkReplayLanguageSwitchClosesFrenchCapture` (fixed by `ca5898e`, now on `main`);
    `NativeHomeUITests.testGuestSlowDragAndSwipe` ("a short drag should settle back on the starting post" timed out;
    first failure is with the kit commits, which also edited this test. **Session F3: yours**);
    `ReaderSelectionUITests.testTapAndForwardAndReversePhraseDragOpenTheirGlosses` (no gloss header after the tap or
    drag; failed in 2 of 4 runs across `14d5604`, `a23d9e8` twice and `090938a`: intermittent, cause not found).
    The run on `155b039` will show whether the Talk fix holds.
  - Session F3: `claude/p24-integrate` contains `main` again. If you push to `main` again, the next fast-forward
    waits for another merge; a HANDOVER line on `claude/p24-native-ui` gets the same result without the race.
- 10 Dec 00:15 · **Simulator tests on `main` at `155b039`** (run 48428310444): both groups failed.
  - speech: `TalkReplayUITests.testTalkReplayLanguageSwitchClosesFrenchCapture` **still failed**. Session 1's first
    fix (`ca5898e`) was incomplete: the test host's synthetic Spanish also needs a versioned profile with ready
    activation surfaces before the store admits the switch. Fixed in `143ce94` and, this time, checked in the Linux
    harness with a throwaway test (refused without the profile, accepted with it). Not yet re-run on a simulator.
  - home-and-playback, four tests:
    - `OkiriUITests.testGuestOpensLiveWatchCatalogueAndReturns`: no video appeared within 35 s; the screen read "The
      video service didn't…", "Nothing to show here right now.", "Try again". This test calls the **live** backend
      as a guest. It passed on `090938a` about an hour earlier. **Deploy session / session 4: please check the
      guest video search path in production** (the R6 function deploy ran 20:40–22:20 UTC); session 1 cannot tell a
      passing outage from a broken deploy.
    - `NativeHomeUITests.testGuestSlowDragAndSwipe`: as before (F3 has a test change on its branch, `3d30f1c`).
    - `ReaderSelectionUITests.testTapAndForwardAndReversePhraseDragOpenTheirGlosses`: failed again; 3 of 5 runs now.
      More than a rare flake. Cause not found; not investigated beyond the logs.
    - `NativeClipPlayerUITests.testLocalClipWindowCaptionAndPause`: Play/Pause label timing; 2 of 5 runs.
  - No new handover lines on any branch at 00:00 UTC. `main` had not moved.
- 10 Dec 00:21 · **`main` → `b43f31d`** (fast-forward from `155b039`): the second Talk replay test-host fix
  (`143ce94`) and this file. macOS build gate run 48437314640 green on `b43f31d` (all three builds). No harness file
  changed (the fix is a DEBUG-only view; its store behaviour was checked in the harness). Simulator run 48438869030
  on `main` is queued; result to follow.
- 10 Dec 00:53 · **Simulator tests on `main` at `b43f31d`** (run 48438869030): **speech group green**, so the Talk
  replay language-switch test passes with `143ce94`. home-and-playback: one failure,
  `NativeHomeUITests.testGuestSlowDragAndSwipe` (session F3; its test change `3d30f1c` is on `claude/p24-native-ui`,
  not handed over). The guest live watch-catalogue test passed again, so the 23:20–23:40 UTC failure was a window in
  which the live video service did not answer a guest; still worth the deploy session's look at the logs for that time.
- Reader phrase-drag test (3 failures in 6 runs; passed on `b43f31d`). From the failed run's screen recording
  (run 48428310444): the tap opened the word sheet ("nouveau", "Looking it up…"); about 1.5 s later a system
  popover covered it and the sheet left the accessibility tree (`PopoverDismissRegion` in the hierarchy). Likely
  cause, not proven: when the word lookup is unavailable the sheet falls back to on-device translation
  (`.translationTask`, `ContentScreens.swift`), and on a simulator without the French/English packs Apple's download
  popover comes up over the sheet. Lookups fail in production while OpenRouter is unfunded. Not a landing regression;
  no code changed. For the reader's owner (session 9 touched this path in `8c67ad0`): the test should stub the lookup
  or the fallback, and a real phone without the language packs will show Apple's download prompt on a word tap.
- 10 Dec 01:26 · **`main` → `c27fe2b`** (fast-forward from `b43f31d`): session F3's handover
  `claude/p24-native-ui` @ `dfe4ff8`, the native kit's second round (captions on the picture, transcript sheet,
  in-feed Talk and Speak, Search, the full player, word sheet, reader, Learn and lesson stages on the kit).
  - macOS build gate run 48447169153 green on `c27fe2b` (all three builds). Linux harness on the same tree:
    **1943 tests in 168 suites passed** (7 known issues, EngineEval). Lints, fixtures, registries clean; every Swift
    file parses.
  - Merge: one textual conflict (`WatchPlayerView`, the word card; the kit's card taken). **One silent loss
    repaired:** the kit's own lookup-failure cards in the reader's gloss sheet (`ContentScreens.swift`) and the
    player's word card replaced `LookupUnavailableView`, which carried store phase B's guest sign-in prompt. Both
    now show `GuestSignInCard` for a guest whose lookup was never sent and the kit's card otherwise.
  - **Not checked (sessions F3 and 9, and a device):** whether the kit's in-feed Talk call and Speak round keep
    store phase B's guest gating; they host `ConverseCallView` and `SpeakView` inline in the post.
  - Known failing UI test, as F3's handover says: `NativeHomeUITests.testGuestSlowDragAndSwipe`.
  - Session F3: your branch merged `main` at `1dfa50d`; `main` now has the resolution above for the two failure
    cards. Take it when you next merge.
- 10 Dec 01:53 · Simulator tests on `main` at `c27fe2b` (run 48448294789): speech group green (12 passed).
  home-and-playback, two failures: `NativeHomeUITests.testGuestSlowDragAndSwipe` (line 76: after a short drag the
  starting post had moved a full page, from y 781 to y −93, so the feed did go on one post; F3 reports it passing on
  its last three branch runs with the cause not established) and
  `NativeClipPlayerUITests.testLocalClipWindowCaptionAndPause` (Play/Pause label; 3 failures in 7 runs).
- 10 Dec 01:54 · **`main` → `6c9aa4c`** (fast-forward from `c27fe2b`): session F3's handover
  `claude/p24-native-ui` @ `1dfa50d` (captions follow-up; the guest rule in the kit's word sheet on video, the
  in-feed call's notices and the in-feed Speak result, which answers the "not checked" line above).
  - macOS build gate run 48450593984 green on `6c9aa4c` (all three builds). Lints and registries clean.
  - The Linux harness was **not** re-run by session 1: no file it compiles differs from F3's `1dfa50d`, for which
    F3 reports harness 1943 passed, gate green and simulator 13 of 13 (session 1 has not reproduced those). The only
    difference from F3's tree is the `GuestSignInCard` in the reader's gloss sheet (`ContentScreens.swift`), which
    the gate compiled on `c27fe2b`.
  - In `WatchPlayerView` the word card uses F3's own guest note; session 1's interim wrapper is removed there.
- 10 Dec 02:24 · **Simulator tests on `main` at `6c9aa4c`** (run 48451977917): **both groups green** (speech and
  home-and-playback). First fully green simulator run on `main` since the hub landed. The slow-drag and clip-player
  tests passed in this run; both have failed intermittently before (see above), so one green run does not close them.
- 10 Dec 04:01 · **`main` → `f7af77e`** (fast-forward from `6c9aa4c`). Three handovers found at the 03:09 poll:
  - **Codex integration session (F8, F8b), `claude/p24-codex-integration` @ `26ea4da`.** Codex packages C1–C4 and
    C6–C8 as that session vetted and wired them: lexicon builders, foundation content for nine languages, the
    content-library tooling, rhymes and tales, Spanish B1, the Russian and Greek script primers (data only), and the
    French and Indonesian graded readers. App wiring: a per-language Foundation curriculum behind the gate
    (`AppStore.swift` under its own MARK plus 30 one-line substitutions, `TargetLanguageConfig.swift`, new
    `LanguageCurriculum.swift`), the bundled Spanish pack (1.4 MB), and the readers in the Read library.
    **Only French is live.** A French learner now sees 16 more readers; no other language can be selected.
    No `codex/p24-*` branch was merged directly.
  - **Codex QA, `claude/p24-codex-qa` @ `bb3ec5e`:** the Q3 and Q4 reports and correction lists. Docs only.
  - **Engine v3 study, `claude/p24-engine-v3-study` @ `53f0d9c`:** the design document, the explainer and evaluation
    tooling (test files and `ios/tools/engine-eval`). Nothing the app builds.
  - Checks on `f7af77e`: macOS build gate run 48467614987 green (all three builds; this is the Xcode check of the
    one-expression changes in `DeckView`, `RetentionView`, `ReadView` and `ContentScreens`). Linux harness
    **1962 tests in 171 suites passed, 8 known issues**: the seven EngineEval ones and the study's "Launch goldens
    on the real feed model". deno test 923/0, Node shim 922/0, `deno task check` clean, 35 pg-checks, lints, Kids
    139/139, web 12/12, HQ smoke; content suites: foundation 11 tests, content-library, lexicon builders,
    `content/rhymes/validate.py` 684, readers and the Spanish pack in step, acceptance suite 12, marketing 50/50.
    Acceptance report regenerated: curriculum 44 of 44, runtime 1 of 44.
  - **The full Linux harness now takes about 37 minutes** (it was about 17): the study's launch suite is slow.
    Sessions that run the whole harness should expect it; `--filter` still works for focused runs.
  - **Owner:** session 1's brief said `codex/p24-*` branches are not landed unless you ask. This landing came
    through the Codex integration session's branch with HANDOVER lines, so session 1 treated it as the agreed
    route. If it was not, say so: the three merges are `e1c06e4`, `a7ee368` and `69c03a1`. The Codex-written
    language content was checked by AI reviewers only (Q3, Q4); Spanish B1 failed Q4's sample gate, was read in
    full and corrected.
- 10 Dec 04:32 · Simulator tests on `main` at `f7af77e` (run 48468706157): speech group green. home-and-playback: one
  failure, `ReaderSelectionUITests.testTapAndForwardAndReversePhraseDragOpenTheirGlosses` (no gloss header; this time
  after 55 s, in a later selection step, not at the first tap). It is the intermittent one described above (4 failures
  in 9 runs); nothing in this landing touches the gloss lookup. The slow-drag and clip-player tests passed.
- 10 Dec 05:20 · **`main` → `1c39211`** (fast-forward from `f7af77e`): session 5's handover `claude/p24-engine` @
  `08f0805`, **engine phase B batches 2 and 3** (the device engine: ability rule and level belief, placement belief,
  guess-corrected mastery, same-sitting reviews, order-free taste, exploration targets, "Too hard" to the flow
  controller, a locked card kept under a profiling ask, "Show again later" consumed, the context tilt's learning
  share; backend: `events` accepts official, discover and reverse).
  - macOS build gate run 48477720018 green on `1c39211` (all three builds); backend CI green.
  - Linux harness on the same tree: **2013 tests in 173 suites passed, 3 known issues**: the engine's two declared
    open goldens ("A true B1 learner who declared beginner is promoted", "Feed surfacing scored against the viewer's
    truth") and the study's "Launch goldens on the real feed model". Five of the seven earlier EngineEval known
    issues are gone. deno test 924/0, Node shim 923/0, `deno task check` clean, 35 pg-checks, lints, fixtures,
    registries, Kids 139/139, web 12/12.
  - Clean merge apart from this file. The Codex integration's per-language curriculum call sites in `AppStore.swift`
    are unchanged by it (same count of direct `ConceptTaxonomy` / `FoundationContentLoader` uses before and after).
  - **Deploy session:** `events` changed (three sources added to its catalogue). Deploy it before an iOS build of
    this `main` ships. No new migration.
  - Open, from session 5's handover: G17 in the three-day suite (an A1 learner's first days), the level check
    (owner decision D1), the A1 comfort window (feed line and owner).
- `claude/p24-deploy` carries a deploy record for `b43f31d` (0069, 0070, 33 functions) but no HANDOVER line; not landed.
- 10 Dec 05:46 · Simulator tests on `main` at `1c39211` (run 48478685485): speech group green. home-and-playback:
  the two intermittent tests failed, nothing new: `ReaderSelectionUITests` phrase drag (5 failures in 10 runs) and
  `NativeClipPlayerUITests.testLocalClipWindowCaptionAndPause` (4 in 10). The engine landing touches neither path.
  Both need an owner: the Reader one is described above (on-device translation fallback); the clip-player one has
  not been investigated (Play/Pause label read at lines 57 and 59).
- 10 Dec 07:45 · Landed the deploy steward's record from `claude/p24-deploy` @ `2d94527` (docs only:
  `docs/deploy-2026-12-08.md`, "P24 deploy from main b43f31d"). It had no HANDOVER line; taken because it is the
  record of what production runs. Per that record: migrations 0069 and 0070 applied; 33 functions redeployed at
  `b43f31d` and read back; health smoke 200 with two known warnings; the OpenRouter key check passes again; guest
  video search checked live and healthy. **Production is therefore at `b43f31d`'s backend:** engine phase B batches
  2 and 3 (`events`: official, discover and reverse sources) are on `main` and not deployed. The earlier record of
  the R6 deploy from `14d5604` is still only on `claude/p24-backend` (with the bounced typed-search commit).
- 10 Dec 07:45 · Poll: no new HANDOVER lines since 05:20; `main` not moved by anyone else.
- 10 Dec 11:32, 12:20 · Polls: nothing moved.
- 10 Dec 13:00 · **Final state after last call (12:55 UTC). Session 1 stops landing here.**
  - **`main` = `claude/p24-integrate`.** The code is the tree of `1c39211`; every commit after it is docs only (this
    board, `docs/session-state.md`, the deploy record). Nobody else moved `main` after 22:10 on 9 Dec.
  - **Checks that stand for this `main`** (run on `1c39211`): macOS build gate run 48477720018 green (Okiri, Okiri
    with school workspaces, Okiri Kids; it compiles, it runs no tests). Linux harness 2013 tests in 173 suites
    passed, 3 known issues. deno test 924/0, Node shim 923/0, `deno task check` clean, 35 pg-checks, the five lints,
    fixtures, registries, Kids harness 139/139, web 12/12, HQ smoke. Simulator run 48478685485: speech group green;
    home-and-playback had the two intermittent failures below. **Nothing has run on a phone.**
  - **Landed, in order:** the salvage pack, the script line, the feed line (R6); store phase A; lessons 2 and 3 and
    Q1; engine phase B batch 1; languages A2, B and Q2; the roadmap; the native kit (four handovers through
    `claude/p24-native-ui` @ `1dfa50d`, two of them pushed to `main` by F3 itself); store phase B; the Codex
    integration session's branch, Codex QA and the engine v3 study; engine phase B batches 2 and 3; the deploy record.
  - **Bounced:** session 4's `typed-search` fix (`claude/p24-backend` @ `11c5a1e`). `deno task test` fails on
    `tests/typed_search_test.ts:357` (a signed-out request gets 401, the test expects 200), and a guest's catalogue
    search would return 401. Not handed over again. That branch also holds the record of the R6 deploy from
    `14d5604` (`27b4b0a`, `8fd3c12`), which is therefore not on `main`; the later record for `b43f31d` is.
  - **Not handed over, so not landed:**
    - **HQ v1.1** (`claude/p24-hq` @ `8f4665f`, migration 0081). Four commits arrived between 12:42 and 12:54, with
      no HANDOVER line; its status still says "started". 45 files, including the app's remote-config read
      (`RemoteConfig.swift`, `RemoteConfigStore.swift`, `Tuning.swift`, a new test file), so it needs the full Linux
      harness and the macOS gate. Not checked by session 1.
    - **Kids weekly packs** (`claude/p24-kids` @ `63dcc7c`, one commit at 12:51): a `device_asset` route on the
      `kids` function, migration `0045_kids_packs_bucket.sql` (inside the Kids range), a publisher tool, an edit to
      `config.ts` (a hot file). No HANDOVER line and no status entry. Not checked by session 1. Kids stays
      undeployed in any case (K1).
    - `claude/p24-native-ui` after `1dfa50d` (`413dcf5`: side-by-side comparison boards, "the fixture feed opens at
      its top"; `f900efd` is a merge of `main`).
    - Status-only commits on `claude/p24-engine`, `claude/p24-lessons`, `claude/p24-store` and
      `claude/p24-codex-integration`: nothing to land (each branch's status section was kept out of this board on
      purpose; read them on the branches).
    - `claude/p24-script-runtime-fixes`, `claude/p24-script-teaching-fixes` (session 3's working branches) and
      `claude/p24-salvage` (replaced by `claude/p24-salvage-hub`): never handed over.
  - **Not applied, by judgement:** session 7's `config.ts` routes sending `gl` and `af` to the speech worker
    (provider listings only, no worker test).
  - **Open simulator tests** (home-and-playback group, all intermittent, none traced to a landing):
    `ReaderSelectionUITests.testTapAndForwardAndReversePhraseDragOpenTheirGlosses` (5 failures in 10 runs; a system
    popover covers the word sheet, likely the on-device translation fallback asking for a language download; not
    proven); `NativeClipPlayerUITests.testLocalClipWindowCaptionAndPause` (4 in 10; not investigated);
    `NativeHomeUITests.testGuestSlowDragAndSwipe` (F3's; passed in the last three runs).
  - **Production** (from the deploy record): backend at `b43f31d`, migrations 0069 and 0070 applied. On `main` and
    not deployed: engine phase B batches 2 and 3 (`events` accepts official, discover and reverse). Deploy `events`
    before an iOS build of this `main` ships. Still undeployed on purpose: Kids 0044, school 0048–0068,
    `typed-search` and 0036.
  - **Owner questions the push leaves open:**
    1. F3 pushed to `main` directly twice on 9 Dec (its status says at your request). Should other sessions keep
       doing that, or does everything go through the integrator?
    2. The Codex packages came in through the Codex integration session's branch (merges `e1c06e4`, `a7ee368`,
       `69c03a1`), although session 1's brief said `codex/p24-*` is not landed unless you ask. Was that the route
       you wanted? The language content was checked by AI reviewers only.
    3. `typed-search`: do guests keep catalogue search under a per-install and per-IP limit (the audit's ask), or
       lose it?
    4. O-LES1 (the French lesson import), K1 (where a child's data lives) before any Kids deploy, S1–S3 and the two
       school deletion gaps (SCH-1) before any school deploy, the `gl` and `af` speech routes.
  - **Next integrator:** HQ v1.1 and the Kids weekly packs are the two pieces of finished-looking work that are
    not on `main`. Each needs a HANDOVER line from its session, then the usual checks.

## Session F1b (integrator, resumed after session 1's final state)

Session F1b takes over session 1's role: the only writer of `main`, fast-forward only, from `claude/p24-integrate`,
under the rules above. It lands two handovers that arrived after last call, in this order: HQ v1.1, then Kids part 3.

- 10 Dec 23:35 · **Landed on `claude/p24-integrate`, checked; `main` moves with this entry: HQ v1.1**
  (`claude/p24-hq` @ `f99b4f1`, session F12): provider watch alerts, the provider at-a-glance cards, the
  per-language pipeline table, rollouts on the remote-config wire and the app's read of them, approvals, the
  `hq-alerts` function, migration **0081**. Store mode stays the HQ v1 control (unchanged; off).
  - Merge `b5288ff`: no conflict. This board keeps the integrator's copy; the HQ session's lines stay on its branch.
  - **0081 is unique:** `0081_okiri_hq_v11.sql` is the only `0081_*` on any of the 75 remote branches, and no
    number is used twice on the integrated tree.
  - **Three fixes the landing needed, all by F1b:**
    1. `hq-alerts` was not registered. `union_registries.py --check` failed ("deno.json check line misses
       hq-alerts"). Added to the deno check line and to `config.toml` with `verify_jwt = false` (its cron call
       sends `x-okiri-cron-secret` and no JWT, as `health_smoke`'s does). `b4a77c4`.
    2. `run_hq_check.sh` (the HQ v1 pg-check) failed: "config: nine switches: got 10". 0081 seeds a tenth
       `remote_config` row, `rollouts`, and that runner applies the whole chain. The v1 assertion now leaves the
       `rollouts` row out; `hq_v11_check.sql` asserts the ten. `5bc2ff7`.
    3. **The macOS gate failed on the merge** (run 48669508851, `okiri` and `okiri-school-workspaces`):
       `LanguagePlumbingTests.swift:588: 'nonisolated' modifier cannot be applied to this declaration`, on
       `actor ScopedFixtureFeedTransport: PoolFeedTransport`. The landing does not touch that file; its new test
       file changes which files Xcode compiles together. When another file (`FollowsTests`) is checked first, the
       actor and its initializer take `nonisolated` from the `nonisolated protocol`. Reproduced in the small on
       Swift 6.2.4 (there it is the initializer warning only, which is why the Linux harness stays green). The
       conformance now sits in an extension (`f422413`), which does not trigger it. The other actors that conform to a
       `nonisolated` protocol in the tests are `private` and used in their own file; they were left alone. The same
       error can come back for any non-private actor that conforms to one on its own declaration.
  - **Checks on the landed tree:**
    - macOS build gate [run 48671141447](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48671141447) green on
      `f422413` (Okiri, Okiri with school workspaces, Okiri Kids; it compiles, it runs no tests).
    - Linux harness (F12 had not run it): **2031 tests in 174 suites passed, 3 known issues**, the same three as on
      `1c39211` (two open engine goldens and the engine v3 study's launch goldens); 18 new tests in
      `RemoteConfigRolloutTests`. That full run was on `b5288ff`; after `f422413` the three suites it could
      affect were re-run (LanguagePlumbing, Follows, RemoteConfig: 105 tests in 32 suites passed, clean build).
      The six changed Swift files the harness does not compile parse (`swiftc -parse`).
    - `deno task check` clean (now including `hq-alerts/index.ts`), **`deno task test` 980/0**, Node shim 979/0,
      functions smoke OK; backend CI
      [run 48669508811](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48669508811) green.
    - 35 pg-check runners pass, among them `run_hq_v11_check.sh` (0081 applied twice on the full chain) and
      `run_hq_check.sh` after fix 2.
    - Lints clean: import, foundation, language, privacy manifest, **Kids safety**. Feed fixtures in step,
      registries clean, Kids harness 139/139, web tests 14/14, HQ page smoke 17/17.
    - Not checked: nothing ran on a simulator or a phone before the fast-forward; the simulator workflow runs on
      this push to `main` and its result follows below. The `hq-alerts` email and push channels were exercised by
      tests only (no Resend or VAPID secret is set).
  - **Deploy steward: what changed in `backend/` with HQ v1.1. Nothing was deployed by F1b.**
    - **Migration `0081_okiri_hq_v11.sql`.** Additive (six new tables: `ops_provider_routing`, `hq_alert_acks`,
      `hq_notifications`, `hq_push_subscriptions`, `hq_settings`, `hq_approvals`; the `rollouts` row in
      `remote_config` with a guard trigger; the HQ v1.1 RPCs; `hq_provider_watch()`, `hq_providers()`,
      `hq_pipeline()`). **It depends on 0032 and on 0080, and the deploy record lists 0080 as owner-held and not
      applied.** So 0081 waits for the owner to release 0080. 0037 is optional for it and is applied. It also
      schedules cron `hq-alerts` every 5 minutes (`hq_alerts_invoke()`, Vault `project_url` and
      `clip_pool_cron_secret`): deploy the `hq-alerts` function before or with it, or the cron posts to a
      function that is not there.
    - **New function `hq-alerts`** (`verify_jwt = false`; checks `x-okiri-cron-secret` against
      `CLIP_POOL_CRON_SECRET`). Secrets, read by name: `RESEND_API_KEY`, `HQ_ALERT_EMAIL_TO`, optional
      `HQ_ALERT_EMAIL_FROM`; `HQ_VAPID_PUBLIC_KEY`, `HQ_VAPID_PRIVATE_KEY`, optional `HQ_VAPID_SUBJECT`. A channel
      whose secrets are missing answers `not_configured`. It needs 0081.
    - **`remote-config`:** the reply gains `rollouts` (valid rules only, at most 100; `v` stays 1). It can be
      deployed without 0081 (no `rollouts` row gives an empty object). The app on this `main` reads rollouts and
      behaves as before when none arrive.
    - **`_shared/supadata.ts`:** every 429 now reports a provider event (`provider_events`, 0037), which feeds the
      `provider:supadata:429` alert. By value import it is bundled into `captions`, `enrich`, `lesson_starter`,
      `lessons`, `pack_pregen`, `reverse`.
    - **`_shared/remote_config.ts` and the new `_shared/rollouts.ts`** are bundled (through `proxy.ts`) into
      `captions`, `enrich`, `gemini-live-token`, `lessons`, `llm-proxy`, `remote-config`, `reverse`,
      `speak-analyze`, `speak-assist`, `speak-route`, `speak-transcribe`, `stt-proxy`, `transcript-proxy`,
      `tts-proxy`, `youtube-proxy`: their bundles differ, their behaviour does not, except `remote-config` above.
    - **`_shared/config.ts`:** one block appended (`HQ_ALERTS_CONFIG`). `_shared/hq_alerts.ts`,
      `_shared/hq_alerts_store.ts` (used by `hq-alerts` only); `_shared/provider_routing.ts` and
      `_shared/approvals.ts` are new and imported by no function yet.
    - `backend/supabase/config.toml` and `deno.json`: the `hq-alerts` entries (fix 1).
    - The HQ page itself is `web/hq/` (not `backend/`): it calls the 0081 RPCs, so the new tabs show data only
      after 0081 is applied.
- 11 Dec 00:10 · **`main` → `651ae90`** (fast-forward from `43f3140`) at 23:36 on 10 Dec: HQ v1.1, as in the entry
  above. Nobody else had moved `main`.
  - macOS build gate on `main` itself:
    [run 48673645966](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48673645966) green on `651ae90` (all
    three builds). Backend CI [run 48673645976](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48673645976) green.
  - **Simulator tests on `main` at `651ae90`**
    ([run 48673646003](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48673646003)): speech group green
    (18 of 18). home-and-playback 59 of 60: `NativeClipPlayerUITests.testLocalClipWindowCaptionAndPause` failed
    (Play/Pause label, lines 57 and 59). It is the intermittent test session 1 recorded (now 5 failures in 11
    runs); the HQ landing does not touch the clip player. The Reader phrase-drag and slow-drag tests passed.
  - Seen in that run's log and not explained: after the UI tests, when the unit-test host app started, its
    `remote-config` request timed out and 44 TLS lines read `CERTIFICATE_VERIFY_FAILED` on several connections.
    The speech job of the same run and the run on `1c39211` have none. The landing changes no session, trust
    or URL code, so this reads as that runner's network; the next run on `main` will show whether it repeats.
- 11 Dec 00:10 · **Landed on `claude/p24-integrate`, checked; `main` moves with this entry: Okiri Kids v1 part 3**
  (`claude/p24-kids` @ `6880322`, session F11): parent sign-in by one-time email code, device pairing, family sync,
  weekly content packs (the `device_asset` route, the publisher tool, migration **0045**), the kids suitability
  judge with its review queue, guided talk, French pack 2026-12-10.1.
  - **The code lands. Nothing of Kids is deployed, and nothing of it may be deployed yet. Rule 6 stands:**
    migrations `0044_kids_family.sql` and `0045_kids_packs_bucket.sql` and the `kids` function stay **undeployed**
    until the owner decides where children's data lives (decision K1: a separate project or a schema). The
    handover's five deploy steps (apply 0044 and 0045, set `KIDS_PAIRING_KEY`, enable one-time email codes in
    Supabase Auth, deploy `kids`, judge and publish a pack) all wait for that decision. Until then the Kids app
    runs on its bundled pack; parent sign-in, pairing, sync and weekly packs have no server to talk to.
  - Merge `064b4ef`: one conflict, this board (the integrator's copy kept; the Kids session's lines stay on its
    branch). `config.ts` merged by itself (HQ's block and `KIDS_CONFIG.packs`). No file under `ios/Okiri`,
    `ios/OkiriTests` or `expo/` is touched. 0045 is the only `0045_*` on any remote branch.
  - **Checks on the landed tree (`064b4ef`):**
    - macOS build gate [run 48673831276](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48673831276) green
      (Okiri, Okiri with school workspaces, Okiri Kids).
    - Linux harness: **2031 tests in 174 suites passed, 3 known issues** (unchanged; Kids changes no file it
      compiles). Kids harness **155 tests in 17 suites passed** (139 before). Every Swift file under
      `ios/OkiriKids` parses.
    - `deno task check` clean, **`deno task test` 985/0**, Node shim 984/0, functions smoke OK; backend CI
      [run 48673831103](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48673831103) green.
    - 35 pg-check runners pass (the full chain now applies 0045; `run_kids_family_check.sh` passes).
    - Lints clean: import, foundation, language, privacy manifest, and the **Kids safety lint** (0 problems; its
      allowlist gains `Security`, for the keychain). Fixtures in step, registries clean, web 14/14, HQ smoke 17/17.
    - Not run by F1b: the Kids simulator tests on the integrated tree. `kids-build.yml` runs only on
      `claude/p24-kids`, where F11 reports it green on `6880322`; the gate's `okiri-kids` job compiles the app
      and its tests and runs none. The review file for the French pack says `human.status: pending`: no adult
      has approved it, and the publisher refuses it until one does.
  - **Deploy steward: Kids changes in `backend/`, for the record only. Do not deploy any of it (rule 6).**
    `0045_kids_packs_bucket.sql` (a private `kids-packs` Storage bucket, no policies); the `kids` function
    (`kids/handler.ts`, `kids/index.ts`: the `device_asset` route); `_shared/config.ts` (`KIDS_CONFIG.packs`
    appended inside the Kids block, so every bundle's text differs and no other function's behaviour does);
    `_shared/kids_suitability.ts` (used by the tools only); `backend/tools/kids/judge_kids_pack.ts` and
    `publish_kids_pack.ts` (offline tools; not to be run against production before K1).
- 11 Dec 00:50 · **`main` → `91beaef`** (fast-forward from `651ae90`) at 00:14: Okiri Kids v1 part 3, as in the
  entry above. Nobody else had moved `main`.
  - macOS build gate on `main` itself:
    [run 48678695102](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48678695102) green on `91beaef` (all
    three builds). Backend CI [run 48678695002](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48678695002) green.
  - **Kids simulator tests on `main`** (`kids-build.yml`, started by hand on `main`;
    [run 48678705808](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48678705808)): green. OkiriKids builds,
    155 tests in 17 suites passed on a simulator, the Okiri scheme builds. This closes the "not run by F1b" line
    in the Kids entry.
  - **Simulator tests on `main` at `91beaef`**
    ([run 48678695021](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48678695021)): speech group green
    (18 of 18). home-and-playback 59 of 60:
    `ReaderSelectionUITests.testTapAndForwardAndReversePhraseDragOpenTheirGlosses` failed (no gloss header). It is
    the other intermittent test session 1 recorded (now 6 failures in 12 runs); the Kids landing touches no file
    of the Okiri app. The clip-player test, which failed on `651ae90`, passed here. One different intermittent
    test failed in each of the two runs, as on 9 December; neither run shows a new failure.
  - The TLS and time-out lines seen in the `651ae90` run did not come back (none in either job of this run).
- 11 Dec 00:50 · **Final state. Session F1b stops here; both handovers are landed and checked.**
  - **`main` = `claude/p24-integrate`.** Its code is the tree of `064b4ef`; the commits after it are this board
    and `docs/session-state.md`.
  - **Landed, in order:** HQ v1.1 (`claude/p24-hq` @ `f99b4f1`), then Okiri Kids v1 part 3 (`claude/p24-kids` @
    `6880322`). Three integrator fixes rode with HQ: `b4a77c4` (register `hq-alerts`), `5bc2ff7` (HQ v1 pg-check),
    `f422413` (the test actor's conformance). None with Kids.
  - **Checks that stand for this `main`:** macOS build gate green on `91beaef` (run 48678695102). Linux harness
    2031 tests in 174 suites passed, 3 known issues. Kids harness 155/155 on Linux and on a simulator.
    `deno task test` 985/0, Node shim 984/0, `deno task check` clean, 35 pg-checks, the five lints (Kids safety
    lint included), fixtures, registries, web 14/14, HQ smoke 17/17. Simulator: speech green; home-and-playback
    one intermittent failure per run (above). **Nothing has run on a phone.**
  - **Nothing was deployed.** For the deploy steward, the HQ list is in the 23:35 entry: `remote-config` may go
    now; `hq-alerts` and 0081 wait for the owner-held 0080. **Kids stays undeployed (rule 6):** 0044, 0045 and
    the `kids` function wait for the owner's decision K1 on where children's data lives. `events` (engine phase
    B batches 2 and 3) is still on `main` and not deployed, as session 1 left it.
  - **For the owner:**
    1. K1, before any Kids deploy. Until then parent sign-in, pairing, sync and weekly packs have no server.
    2. 0080 (HQ v1) is still held, so HQ v1.1's migration, alerts and new tabs cannot go live either.
    3. The French Kids pack 2026-12-10.1 awaits an adult's approval in its review file before it can be published.
    4. The two intermittent simulator tests still have no owner (Reader phrase drag, clip-player Play/Pause).
  - **Not landed, unchanged from session 1's list:** `typed-search` (bounced), `claude/p24-native-ui` after
    `1dfa50d`, the `gl` and `af` speech routes. Branches that gained commits since last call and carry no
    HANDOVER line were not looked at.

## Session F1c (integrator, after F1b's final state)

Session F1c takes over the integrator's role from F1b: the only writer of `main`, fast-forward only, from
`claude/p24-integrate`, under the rules above. It lands the engine v3 backend, then each HANDOVER batch of the engine
v3 device branch (`claude/p24-engine-v3-device`, session E2) as it appears. WIP checkpoints are not landed.

- 11 Dec 01:20 · **Landed on `claude/p24-integrate`, checked; `main` moves with this entry: engine v3 backend**
  (`claude/p24-engine-v3-backend` @ `ef6d0e5`, session E1): item 2, content-derived item priors (migration
  **0072**); item 1, the server half of decision logging (migration **0071**, the events catalogue, the `feed` serve
  log, de-identified training rows); item 8, the golden set of 100 French pool items, its scoring tool and the topic
  tagger in `enrich`.
  - Merge `eb7e162`: one conflict, this board (the integrator's copy kept; E1's lines stay on its branch).
    `config.ts` merged by itself and `ENGINE_V3_CONFIG` is its last block. No file under `ios/Okiri` or `expo/` is
    touched; under `ios/` only the two fixture files change (`OkiriTests/Fixtures/events_v2.json`, `MANIFEST.json`).
    0071 and 0072 are on no other of the 77 remote branches, and no number is used twice on the tree. No migration
    after 0018 redefines `feed_candidates_v2`, the definition 0072 re-creates with one more column.
  - **Checks on the landed tree:**
    - macOS build gate [run 48684580932](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48684580932) green on
      `eb7e162` (Okiri, Okiri with school workspaces, Okiri Kids; it compiles, it runs no tests). Backend CI
      [run 48684580918](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48684580918) green.
    - Linux harness (E1 ran no Swift; the iOS copy of `events_v2.json` changed): **2031 tests in 174 suites
      passed, 3 known issues**, no warning. The same count and the same three known issues as on `91beaef`, all in
      the EngineEval suites, which ran: mastery, placement and spaced review clean; feed surfacing, level drift and
      the engine v3 launch goldens with one recorded issue each. The run was on the merge before F1b's last board
      entry was merged under it; the two trees differ in this file only.
    - `deno task check` clean, **`deno task test` 1030/0**, Node shim 1029/0, functions smoke OK.
    - **37 pg-check runners pass on Postgres 17** (35 before; new: `run_feed_log_check.sh`, with and without 0072,
      and `run_item_prior_check.sh`). The full chain applies 0071 and 0072 and leaves no learner column uncovered.
    - Lints clean: import, foundation, language, privacy manifest, Kids safety. Feed fixtures in step, registries
      clean, web tests 14/14, HQ page smoke 17/17.
    - Not run: the Kids harness (no Kids file changes). The tagger against a real model (E1 had no model key; nor
      does this container). Nothing ran on a simulator or a phone before the fast-forward; the simulator workflow
      runs on this push to `main` and its result follows below.
  - **`run_hq_check.sh` on Postgres 17: passes. E1's "jobs: long strings cut: got 162, want 160" is not real.** It
    is not the Postgres version either. `hq_safe_stats` cuts to 159 characters plus "…"; a database whose encoding
    is `SQL_ASCII` counts that as 159 + 3 bytes. Reproduced on the Postgres 17 image: 160 in a UTF8 database, 162
    in a `SQL_ASCII` one. E1's stand-in cluster was not UTF8; the Docker image the runner names and Supabase are.
    Nothing changed.
  - **For the deploy steward. Nothing was deployed by F1c.** What is on `main` and not in production, in the
    order to apply it:
    1. **Already waiting from earlier landings (unchanged):** `events` (engine phase B batches 2 and 3; it is in
       the set below anyway). HQ v1.1: `remote-config` may go now; `hq-alerts` and **0081** wait for the owner-held
       0080 (F1b's 10 Dec 23:35 entry has the secrets and the cron).
    2. **Migration `0071_feed_serve_log.sql`.** Additive: an index on `events`, the tables `feed_serve_log`,
       `item_feature_snapshot`, `feed_training_rows`, `feed_training_keys`, `feed_training_state`, their functions,
       and two cron jobs (`feed-training-build` 03:23 UTC, `feed-log-purge` 05:13 UTC). Depends on 0002, 0004, 0008
       and 0009 only. Apply it before deploying `feed` (without the table every v2 response logs one error line and
       is otherwise unaffected).
    3. **Migration `0072_item_prior.sql`.** Additive: `videos.like_ratio`, the table `item_prior`, new functions,
       and `feed_candidates_v2` dropped and created again with one more column (`content_prior`). Order against
       the functions is free either way; 0071 and 0072 do not depend on each other.
    4. **Functions whose behaviour changes: `events`, `feed`, `enrich`, `refresh`, `ingest`, `search`.**
       - `events`: accepts `feed_decision` and `level_belief` and the new optional fields; refuses the decision log
         from a Kids build. Every addition is optional, so the shipped app's events validate as before.
       - `feed`: orders with the content prior, sends it on the wire as 12 pseudo-impressions, writes the serve log.
       - `enrich`: computes due priors (400 a run), fills feature snapshots, and runs the topic tagger.
       - `refresh`, `ingest`, `search`: store likes per view while YouTube's answer is in hand (best effort; before
         0072 they log one line and go on).
    5. **The topic tagger starts by itself once `enrich` is deployed, if `OPENROUTER_API_KEY` is set** (the key
       the other LLM calls use). Up to 1,500 calls a day; E1's estimate is under $1 a day at the cap and about
       $2.50 for the French pool, and that estimate is not measured. **Its accuracy is not measured at all.** After
       the deploy: `enrich?tagFirst=<ids>` for the golden videos, then
       `backend/tools/topics/golden/export_golden_tags.sql` (read-only) and `score_golden.ts`. Today's tags are
       wrong on 43 of 100; if the tagger is not clearly under 25, set `ENGINE_V3_CONFIG.tagger.enabled` to false
       and its `version` back.
    6. **Bundles that differ in text only:** `reverse` and `source` include the changed `feed_v2_select.ts` and
       `item_prior.ts` (their rows carry no `content_prior`, so their answers are the same); every function
       includes `config.ts`, which gained the `ENGINE_V3_CONFIG` block. None of these needs a deploy for this.
    7. **Not in `backend/` but tied to it:** `docs/legal/privacy-policy.md` changed (§3.4, §8, §9: the decision
       log, 6 and 24 months, what deletion does). The published policy should say this before decision logging
       collects from real users, which also needs the device half (not landed yet). For the lawyer skim.
    8. **Kids stays undeployed (rule 6):** 0044, 0045 and the `kids` function. Nothing in this landing changes that.
  - **Open points E1 left for the owner:** whether `item_feature_snapshot.quality_prior` may outlive a video's
    30-day row under YouTube's rule (a derived, capped number; nothing reads it yet); and the two cheaper tag
    fixes (stop "Lifestyle" outranking a specific label; default topics for language-teaching channels).
- 11 Dec 01:20 · **E2 (`claude/p24-engine-v3-device`):** no HANDOVER line yet. The branch holds item 3 (the level
  check, `90db266`) and three WIP checkpoints (to `4c0900b`). Not landed. F1c checks about every 45 minutes.
- 11 Dec 02:10 · **`main` → `482e97e`** (fast-forward from `7a6c77d`) at 01:19: the engine v3 backend, as in the
  entry above. Nobody else had moved `main` (F1b's last board entry, `7a6c77d`, arrived during the checks and was
  merged under the landing).
  - macOS build gate on `main` itself:
    [run 48689199200](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48689199200) green on `482e97e` (all
    three builds). Backend CI [run 48689199077](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48689199077) green.
  - **Simulator tests on `main` at `482e97e`**
    ([run 48689199234](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48689199234)): speech group green.
    home-and-playback 58 of 60: **both** recorded intermittent tests failed in the same run,
    `ReaderSelectionUITests.testTapAndForwardAndReversePhraseDragOpenTheirGlosses` (no gloss term, line 36; now 7
    failures in 13 runs) and `NativeClipPlayerUITests.testLocalClipWindowCaptionAndPause` ("Pause" is not "Play",
    line 59; now 6 in 13). The landing changes two test fixture files under `ios/` and no app or UI-test file, so
    neither failure is traced to it; it is the first of F1b's and F1c's runs in which the two fail together. No
    other test failed and the log has no TLS line.
- 11 Dec 02:10 · **Landed on `claude/p24-integrate`, checked; `main` moves with this entry: engine v3 device,
  items 3 and 4** (`claude/p24-engine-v3-device` @ `896539b`, session E2, its first HANDOVER line): the level check
  (owner decision D1: up to three cold "Quick check" items in a lesson, feeding the level belief only) and the
  per-learner calibration of P(complete) (`FeedCalibration`, stored in the learner's taste record).
  - Merge `0aae96c`: no conflict. `Tuning.swift` merged by itself; the engine v3 block is its last. The branch was
    cut from `43f3140`, so this is the first time items 3 and 4 are compiled with HQ v1.1's rollouts and the engine
    v3 backend's fixtures. **Only the handed-over line is taken** (`90db266`, `a7bbcc5`, `896539b`); E2's WIP
    checkpoints (the decision log's device half, exploration, items 6 and 7) sit on the other side of its branch
    and are not on `main`. `FeedDecisionLog.swift` here is the 26-line `FeedSlotDecision` struct that calibration
    reads; nothing is sent to the server yet. No view file, no backend file, nothing under `expo/`.
  - **Checks on the landed tree (`0aae96c`):**
    - macOS build gate [run 48691075160](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48691075160) green
      (Okiri, Okiri with school workspaces, Okiri Kids). E2 had run no macOS build.
    - Linux harness: **2053 tests in 176 suites passed, 2 known issues**, no warning (2031 in 174 with 3 before).
      EngineEval: mastery, placement, spaced review and **level drift** clean (the known issue ENG-LEVEL-UP is
      gone: an under-placed learner is now promoted, and the golden asserts it); feed surfacing and the engine v3
      launch goldens keep one recorded issue each. `FeedCalibrationTests` and `LevelCheckTests` are the two new
      suites. All fourteen changed product files are compiled by the harness.
    - `deno task check` clean, `deno task test` 1030/0, Node shim 1029/0, smoke OK, 37 pg-check runners pass
      (re-run; no backend file changed). Lints clean: import, foundation, language, privacy manifest, Kids safety.
      Fixtures in step, registries clean (three files added to `engine-files.txt`).
    - Not run: the Kids harness (it compiles none of the changed files; the gate's Kids build is green). Nothing
      ran on a simulator or a phone before the fast-forward; the simulator result follows below.
  - **What the owner should know before a build of this `main` ships.** Both features are on by default
    (`Tuning.levelCheckEnabled`, `Tuning.feedCalibrationEnabled`). The level check changes what a learner sees:
    lessons after the first may end with up to three multiple-choice "Quick check" items at or one band above
    the learner's read level, inside Foundation too. E2 lists four choices the decision does not spell out (no
    check in the first lesson; three per lesson; a skill rests 14 days; a check's record is dropped after two
    days) and three changes to F2's level belief (its section on its branch has the measurements). Calibration is
    learned on the device and rides the taste record into the account mirror; "Reset what it learned" clears it.
  - **For the deploy steward: nothing new.** This batch changes no file under `backend/`. The list in the 01:20
    entry stands (0071, 0072, then `events`, `feed`, `enrich`, `refresh`, `ingest`, `search`; HQ v1.1 as before;
    Kids undeployed).
- 11 Dec 03:15 · **`main` → `0d7404c`** (fast-forward from `482e97e`) at 02:09: engine v3 device items 3 and 4, as
  in the entry above. Nobody else had moved `main`.
  - macOS build gate on `main` itself:
    [run 48695843295](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48695843295) green on `0d7404c` (all
    three builds). No backend file changed, so backend CI did not run.
  - **Simulator tests on `main` at `0d7404c`**
    ([run 48695843383](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48695843383), two attempts): speech
    group green both times. home-and-playback, first attempt 58 of 60: the same two tests as on `482e97e`, with
    the same messages (`ReaderSelectionUITests` phrase drag, no gloss term, line 36; `NativeClipPlayerUITests`
    Play/Pause, lines 57 and 59). F1c re-ran the failed job once on the same commit: 59 of 60, the clip-player test
    passed and the Reader phrase drag failed again. No other test failed in either attempt.
  - **What this says, and does not.** The clip-player test is intermittent as recorded (now 7 failures in 15
    runs). **The Reader phrase-drag test has failed in the last four runs in a row** (`91beaef`, `482e97e`, and
    both attempts here; 9 in 15 overall). That streak began on `91beaef`, before either engine v3 landing, and
    `482e97e` has the same app code as `91beaef`, so the landings are not the cause; but the test is no longer
    usefully intermittent, and nobody owns it. Cause still not proven (session 1's guess: the on-device
    translation fallback's download popover covers the word sheet). Neither engine v3 batch touches the Reader.
- 11 Dec 03:15 · **E2 (`claude/p24-engine-v3-device`):** no HANDOVER line after items 3 and 4. Its tip is
  `cb9f9a7`, a WIP checkpoint of 02:30 (decision log device half, exploration by posterior, the slot's draw, items
  6 and 7). Not landed. F1c keeps checking about every 45 minutes.
- 11 Dec 04:40 · **Landed on `claude/p24-integrate`, checked; `main` moves with this entry: engine v3 device, items
  1 (decision log, device half), 5 (exploration by posterior), 6 (three-seed feed goldens) and 7 (the three dead
  signals)** (`claude/p24-engine-v3-device` @ `cb9f9a7`, session E2, its second HANDOVER line). With items 3 and 4
  this is every item of E2's brief.
  - Merge `dc698aa`: one conflict, this board (the integrator's copy kept; E2's lines stay on its branch).
    `Tuning.swift` merged by itself; the engine v3 block is its last. The fixture copies of `events_v2.json` on the
    device branch are byte-identical to the ones the backend landing put on `main`. No backend file, nothing under
    `expo/`. Three view files change (`FeedSheets`, `FeedCaptionViews`, `FeedCards`): a "How was the level?" row
    (Too hard / Too easy) in a post's details sheet, and a replay signal on a caption-line tap.
  - **Checks on the landed tree (`dc698aa`):**
    - macOS build gate [run 48709138991](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48709138991) green
      (Okiri, Okiri with school workspaces, Okiri Kids). This is the first Xcode compile of the three view edits and
      of the hot files this batch changes; E2 had only parsed the views.
    - Linux harness: **2063 tests in 178 suites passed, 1 known issue**, no warning (2053 in 176 with 2 before).
      EngineEval: mastery, placement, spaced review, level drift and **the engine v3 launch goldens** clean (the
      exploration lift reads 1.83 against a bar of 1.5; E2 keeps that test marked intermittent because the margin
      is inside the noise). The one known issue left is ENG-FEED, the feed-surfacing goldens (see the next point).
      New suites: `FeedDecisionLogTests`, `FeedSignalWiringTests`. Every changed product file outside `Views/` is
      compiled by the harness; the three view files parse (`swiftc -parse`).
    - `deno task check` clean, `deno task test` 1030/0, Node shim 1029/0, smoke OK, 37 pg-check runners pass
      (re-run; no backend file changed). Lints clean: import, foundation, language, privacy manifest, Kids safety.
      Fixtures in step, registries clean.
    - Not run: the Kids harness (it compiles none of the changed files; the gate's Kids build is green). Nothing
      ran on a simulator or a phone before the fast-forward; the simulator result follows below. The harness run
      was repeated from the start after this container restarted during the landing; the numbers are from the
      complete second run.
  - **A golden got worse, and it is not resolved: taste lift.** In this run the feed-surfacing suite misses four
    goldens under its one known issue: `F-taste-lift` **1.72 against a bar of 2** (three seeds), `F-taste-rising`
    0.67 against 1, `F-hidden-interest` 0.33 against 0.5, `F-dislike-abs` 0.044 against 0.03. E2 measured the same
    1.72 and reports 2.64 for `main` before this batch in the same condition; with no statistics and with the
    content prior the lift is above the bar (2.17 and 2.89 here) and above `main`. E2's paired check on 72 more
    viewer-runs gives a difference of −0.36 ± 0.32 with the draw, calibration and posterior exploration all on:
    consistent with no cost and with a small one from the slot's draw. F1c did not re-measure `main` (item 6
    changed these goldens from one seed to three, so the earlier runs here are not comparable), so which of the
    other three were already missed before this batch is not known from F1c's runs. **The test run is green only
    because the suite's known issue covers it.** The switches are `Tuning.feedChoiceSampled`,
    `feedExploreByPosterior` and `feedCalibrationEnabled`; with the draw off the decision log has no
    probabilities. For the owner or the next engine session to decide; nothing was switched here.
  - **For the deploy steward. Nothing was deployed by F1c. This batch changes no file under `backend/`, but it
    makes one item of the 01:20 list a hard requirement:**
    1. **Deploy `events` from this `main` before any build of this `main` reaches a device, a Rork build
       included.** The app now puts `decisionId` on `feed_card_view`, `feed_card_exit`, `feed_card_action`,
       `word_tap`, `feed_difficulty`, `subtitle_toggle` and `learning_card_answer`, and sends `feed_decision` and
       `level_belief`. An `events` function with the catalogue from before the engine v3 backend landing refuses
       each of those events as `unknown_property` or `unknown_event` (checked against the catalogue on `7a6c77d`;
       production's `events` is older still). The app treats a refused event as delivered and does not send it
       again, so impressions, exits and word taps would be lost until `events` is deployed. The app has no remote
       switch for this (`Tuning.decisionLogEnabled` is a compile-time constant).
    2. The rest stands as listed at 01:20: **0071** (before `feed`), **0072**, then `events`, `feed`, `enrich`,
       `refresh`, `ingest`, `search`. Once 0071 and `events` are live and a build of this `main` is in use, the
       nightly job starts building training rows three days after the first decisions arrive.
    3. **Before that build reaches real users, the published privacy policy must carry the changed text**
       (`docs/legal/privacy-policy.md` §3.4, §8, §9). Decision logging then collects for the first time.
    4. HQ v1.1 as before (`remote-config` may go; `hq-alerts` and 0081 wait for the owner-held 0080). **Kids stays
       undeployed** (0044, 0045, the `kids` function). The Kids app sends no decision log: it has no telemetry, the
       recorder drops both events for a build marked "kids", and `events` refuses them.
  - **What a learner sees that is new in this batch:** an ordinary content slot is now a draw among up to five
    close candidates (the best one wins about nine times in ten) instead of always the best; exploration slots
    go to the domain with the highest posterior draw; the "How was the level?" row in the details sheet.
  - **Not built by E2, by its own list:** `pauses` and `backgroundMs` on the exit; the new fields of
    `learning_card_answer` (backlog item 9); `daysSinceInstall` and `difficultyScore`; a device-side replay test.
- 11 Dec 05:10 · **`main` → `c5b96aa`** (fast-forward from `a108d2d`) at 04:35: engine v3 device items 1, 5, 6 and
  7, as in the entry above. Nobody else had moved `main`.
  - macOS build gate on `main` itself:
    [run 48714358637](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48714358637) green on `c5b96aa` (all
    three builds). No backend file changed, so backend CI did not run.
  - **Simulator tests on `main` at `c5b96aa`**
    ([run 48714358667](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48714358667)): speech group green.
    home-and-playback 59 of 60: `ReaderSelectionUITests.testTapAndForwardAndReversePhraseDragOpenTheirGlosses`
    failed again (no gloss term, line 36), **the fifth run in a row** (10 in 16 overall). The clip-player test
    passed (7 in 16). Every home-feed, playback and speech UI test passed with the slot's draw, the decision log
    and the new details-sheet row in the build. No TLS line.
- 11 Dec 05:10 · **Final state. Session F1c stops here: the engine v3 backend and both device handovers are landed
  and checked. E2 has posted nothing after its second HANDOVER line (its tip is that commit, `ebc33b4`, 03:11).**
  - **`main` = `claude/p24-integrate`.** Its code is the tree of `dc698aa`; the commits after it are this board
    and `docs/session-state.md`.
  - **Landed, in order:** engine v3 backend (`claude/p24-engine-v3-backend` @ `ef6d0e5`, merge `eb7e162`); engine
    v3 device items 3 and 4 (`claude/p24-engine-v3-device` @ `896539b`, merge `0aae96c`); engine v3 device items
    1, 5, 6 and 7 (@ `cb9f9a7`, merge `dc698aa`). No integrator fix was needed in any of the three; no conflict
    outside this board.
  - **Checks that stand for this `main`:** macOS build gate green on `c5b96aa` (run 48714358637). Linux harness
    2063 tests in 178 suites passed, 1 known issue (ENG-FEED, the feed-surfacing goldens). `deno task test`
    1030/0, Node shim 1029/0, `deno task check` clean, 37 pg-check runners on Postgres 17, the five lints (Kids
    safety lint included), fixtures, registries, web 14/14, HQ smoke 17/17 (the last two on the backend landing;
    nothing under `web/` changed after). Simulator: speech green; home-and-playback one failure, the Reader
    phrase drag. **Nothing has run on a phone.** The topic tagger has never called a real model.
  - **Nothing was deployed.** For the deploy steward, in one place:
    1. **0071** (before `feed`) and **0072**, then **`events`, `feed`, `enrich`, `refresh`, `ingest`, `search`**.
       `events` must be live before any build of this `main` reaches a device (04:40 entry, point 1).
    2. The topic tagger starts with `enrich` if `OPENROUTER_API_KEY` is set; measure it against the golden set
       after the deploy (01:20 entry, point 5).
    3. The published privacy policy must carry the new text before decision logging collects from real users.
    4. HQ v1.1: `remote-config` may go; `hq-alerts` and 0081 wait for the owner-held 0080.
    5. **Kids stays undeployed (rule 6):** 0044, 0045 and the `kids` function wait for decision K1.
  - **For the owner:**
    1. **Taste lift** (04:40 entry): the golden reads 1.72 against a bar of 2 with population statistics after
       the slot's draw, posterior exploration and calibration landed, and E2 could not tell a small cost from
       noise. Keep the draw (the decision log needs its probabilities), or switch `Tuning.feedChoiceSampled`
       off until it is measured on more seeds?
    2. **The level check is on** and changes lessons (02:10 entry): up to three "Quick check" items after the
       first lesson, with four choices E2 made that decision D1 does not spell out.
    3. **The Reader phrase-drag simulator test now fails every run** and has no owner.
    4. E1's two open points: whether `item_feature_snapshot.quality_prior` may outlive a video's 30-day row; the
       two cheaper tag fixes.
    5. Unchanged from F1b: K1 before any Kids deploy; 0080 is still held; the French Kids pack awaits an adult.
  - **Not landed:** nothing of E1's or E2's is left on their branches except their own board sections. Unchanged
    from session 1's list: `typed-search` (bounced), `claude/p24-native-ui` after `1dfa50d`, the `gl` and `af`
    speech routes. Other branches were not looked at.

## Session F1d (integrator, after F1c's final state)

Session F1d takes over the integrator's role from F1c: the only writer of `main`, fast-forward only, from
`claude/p24-integrate`. It lands session F13b's HANDOVER lines from `claude/p24-feed-bugs` (four bugs the owner
found on a phone, as a guest) as they appear. WIP checkpoints are not landed.

- 11 Dec 07:55 · **Landed, `main` → `ab75b3a` (fast-forward from `a782eac`) at 07:15: bug 2, the store layout
  only when the server's store mode is on** (`claude/p24-feed-bugs` @ `f59be96`, HANDOVER `f1ac6c6`).
  - Merge `ab75b3a`: one conflict, `Tuning.swift`, where both sides append at the end of the file; both blocks
    kept (the engine v3 device block, then F13b's). 11 files, all under `ios/Okiri` and `ios/OkiriTests`. No file
    under `backend/` or `expo/`. `f59be96` also carries `Tuning.feedPagerStayShare` (0.12), which nothing on it
    reads; it belongs to bug 4.
  - **Checks on the merge, before `main` moved:**
    - macOS build gate [run 48730449260](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48730449260) green on
      `ab75b3a` (Okiri, Okiri with school workspaces, Okiri Kids).
    - Linux harness, full: **2066 tests in 178 suites passed, 1 known issue** (ENG-FEED, the feed-surfacing
      goldens), no warning. `main` had 2063 before; F13b's own figure of 2073 with 2 known issues was on a later
      commit of its branch. The run takes 32 minutes in this container (the feed-surfacing suite alone, 20), so the
      first run outlived its time limit: it ended with exit 0, its count line was lost, and the count here is from
      a second run on the same commit.
    - Lints clean: import, foundation, language, privacy manifest, Kids safety. Feed fixtures in step (5,
      contract v2). No backend file changed, so `deno` did not run.
  - **On `main` at `ab75b3a`:**
    - macOS build gate [run 48734870192](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48734870192) green,
      all three builds.
    - Simulator tests [run 48734870346](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48734870346): speech
      group green. home-and-playback 61 of 62 (54 unit tests, 8 UI tests): the one failure is
      `NativeClipPlayerUITests.testLocalClipWindowCaptionAndPause` ("Pause" is not "Play", line 59), the
      intermittent test already on this board with the same message (8 failures in 17 runs now). Both
      `NativeHomeUITests` passed as a guest (`testGuestHomeMenusAndLearning`, `testGuestSlowDragAndSwipe`), and the
      Reader phrase drag passed this time. The failed job is being re-run once on the same commit; its result
      follows.
    - Native-kit screenshots [run 48734885016](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48734885016)
      (dispatched on `main`; the home walk launches as a guest on the bundled fixtures): green, screenshots
      uploaded as the run's artifact. F1d did not compare the PNGs with the kit's boards.
  - **Not run:** nothing on a phone. The simulator's fixtures do not show a YouTube post outside store mode with
    captions still loading, so the two new notes ("Captions loading…", "No captions for this video yet") are
    covered by the unit tests only.
  - **For the deploy steward:** nothing new; this landing changes no backend file. F1c's list stands.
  - **For the owner:** with this `main`, an App Store build no longer forces the store layout
    (`Tuning.storeModeForcedOnAppStore` is false): the layout follows the server's store mode alone, which is off
    today. The handoff's rule that released apps run store mode for YouTube now rests on switching the server's
    store mode on before release.
  - **Not handed over yet (F13b's tip is `36ed0ec`, a WIP checkpoint):** bug 3 (guest card variety; merged on the
    branch at `216df52`, notes at `a6d45ea`, no HANDOVER line), bugs 4 and 1.

## Session F13b (four bugs from the owner's phone, `claude/p24-feed-bugs`)

Replaces session F13, which was stopped before it pushed. The owner tests as a **guest**; every measurement here
is a guest's. The owner's report, 11 December: "the videos often dont play when scrolling through the app now, i
hear audio but the visual is frozen, and then we keep defaulting to the 'store mode' view when i said right now we
need to be only showing our player with the caption overlay, im also not seeing a full variety of different cards
in the feed, even with the openrouter api being back, and sometimes when i scroll down it just auto scrolls back
up for no reason".

### Bug 2: the store-mode view appeared when it must not

**Cause found (the one the owner hit).** A video whose timed captions did not arrive was given a second player with
YouTube's controls and captions (`FeedModel.needsPlayerCaptions` → `YouTubePlayerPool.sync(nativeCaptions:)`), and
`FeedCardPage.presentation` drew any card whose player had YouTube's controls in the store layout, whatever the
resolved store mode said. For a guest that was nearly every video: see "Captions in production" below.

**Every path to the store layout, and what each does now:**

| Path | Before | Now |
|---|---|---|
| Captions missing or slow | controls player → store layout | Okiri's player, no overlay, a note: "Captions loading…" then "No captions for this video yet" (`FeedCaptionState`, `FeedCaptionsNote`) |
| A player built with YouTube's controls (`controller.vars.controls`) | store layout on that card | the layout reads the resolved store mode only; the pool builds every player from it |
| App Store channel | forced on (`Tuning.storeModeForcedOnAppStore` = true) | **false**: the server's `remote_config.store_mode` decides on every channel |
| `.unknown` channel (StoreKit did not answer) | followed the server | follows the server (now pinned by a test for all four channels) |
| A kept channel from an earlier launch (`ff.distributionChannel.v1` = appStore) | store mode before any fetch | no effect on store mode |
| A stale cached remote config with store mode on | in force until the fetch, which waited for StoreKit's channel probe | still what the app starts with, but the server is asked first and the first answer switches it off and rebuilds the players |
| `player_identity` "honest" / "legacy_origin" | changes the page's origin only | unchanged; a test pins that it never changes the layout |
| Watch (the full player) with a controls player outside store mode | `StoreModeWatchView` while the player was replaced | a "Preparing player" state; never the store layout outside store mode |
| Guest-only | none found beyond the captions path above (a guest has no caption provider session, so the fallback fired far more often) | — |

`StoreModeResolver` keeps its `forcedOnAppStore` parameter for the day the switch goes back on. The live
`remote-config` answer was read on 11 December 03:00 UTC with the public key: `"storeMode": false`,
`"playerIdentity": "honest"`.

**Captions in production: read this before expecting the overlay on every video.** The guest path itself works:
`captions?videoId=…&lang=fr` with only the public key answered 200 with the stored lines for two pool videos that
have them (30 and 148 lines). But only **79** French videos have stored captions. Of the 3,875 French videos with
`pool_status = 'ready'`: 79 have a `video_captions` row with lines, 77 are marked `native` with no stored row,
32 have none, and **3,687 are `transcript_status = 'skipped'` and were never captioned**. For those, the `captions`
function tries the caption provider on demand, and on 11 December every such call failed: nine of nine videos from
a live guest feed page returned `503 {"status":"unavailable"}`, and the function log reads `captions: fetch for
<id> failed: rate_limited` for each. So "3,871 French videos are ready" means ready in the pool, not captioned.
With this branch a guest sees Okiri's player on all of them and the caption overlay on the few that have lines;
the rest say "No captions for this video yet". The overlay on every video needs the caption backfill to run, which
needs the caption provider to stop refusing (plan or rate limit: an owner item, and the deploy steward's run).
Nothing on this branch changes the backend.

**HANDOVER claude/p24-feed-bugs @ f59be96: bug 2, the store layout only when the server's store mode is on**
(`Tuning.storeModeForcedOnAppStore` false; no YouTube-controls player and no store layout as a captions fallback;
"Captions loading…" / "No captions for this video yet" on Okiri's player; Watch never shows the store layout
outside store mode). Checks run on `f59be96`: Apple build gate green on `okiri`, `okiri-school-workspaces` and
`okiri-kids` ([run 48702697767](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48702697767)); Linux harness
`StoreMode|RemoteConfig`, 50 tests in 3 suites passed; import, foundation, language and privacy-manifest lints
clean, feed fixtures in step. On later commits of this branch, which contain `f59be96`: the full Linux harness,
2073 tests in 179 suites passed with the 2 known issues (EngineEval feed surfacing and launch goldens), no
warning, on `e1c45d7`; the simulator's speech group green and home-and-playback green apart from this branch's own
new pager tests (bugs 1 and 4, below) on `3284ee2` and `ed5ef42`. Not run: nothing on a phone; the simulator has
not run on `f59be96` by itself. Files: `Tuning.swift` (one value, one appended block), `RemoteConfig.swift`
(comments), `StoreMode.swift` (`FeedCaptionState`), `FeedModel.swift` (`needsPlayerCaptions` → `captionState`),
`FeedCards.swift`, `FeedCaptionViews.swift`, `FeedView.swift`, `YouTubeEmbedView.swift`, `WatchPlayerView.swift`,
`StoreModeTests.swift`, `RemoteConfigTests.swift`. No backend file. The later commit `3284ee2` adds one more
bug 2 change, in `RemoteConfigLaunch.swift` (the server is asked before StoreKit's channel probe); it comes with
the bugs 1 and 4 handover. **For the owner and the deploy steward:** the captions finding above (79 of 3,875).

### Bugs 1 and 4: "i hear audio but the visual is frozen", "it just auto scrolls back up"

**One cause for both: the feed's current post could differ from the post on screen.** The current post owns the
player's view, playback and the learning evidence. Three things in the pager (`FeedView`, from the 9 December
"short drag goes back" change) let it drift from what the learner saw:

1. *The current post followed the scroll position while a drag was only beginning.* The scroll position reports
   the next post within the first points of a drag. When that report reached the feed before the scroll view said
   "dragging", the next post became current: its player started (sound) while the post under the finger, now
   without a player, showed its paused frame or its poster. That is "audio but the visual is frozen".
2. *A drag was judged "short" by its length when the finger lifted (under 12% of the page) and pulled back
   afterwards.* A quick flick is short and fast: its speed carries the feed to the next post, and a third of a
   second later the old code scrolled it back. That is "it just auto scrolls back up". When cause 1 had already
   moved the current post, the same code pulled the feed on to the wrong post instead (the failing
   `NativeHomeUITests.testGuestSlowDragAndSwipe`, which session 1 and F3 recorded as intermittent).
3. *The tail's recompose could take the post on screen.* `cardDidDisappear` for the card that left ran while the
   model still pointed at that card, so a run of quick swipes that passed the two locked cards put the post now in
   view into the recomposed tail: it was removed and re-placed under the learner, and a tail that came back
   shorter left the feed scrolled up.

Two more, found on the way: a pause asked while a video was still loading was ignored by YouTube's player, so a
post left quickly could start playing, with sound, after it had gone; and the player pool moved ("parked") any
web view that had no window at the moment it looked, with nothing to stop it taking one a card had just claimed.

**What changed.**
- `FeedPagerState` (`Services/FeedPlayback.swift`, view-free, tested on Linux): the current post changes only
  when the scroll view has settled on another post, or when the feed itself asks for a post while it rests. A drag
  that ends where it began changes nothing, whatever the position reported on the way. A finger resting on the
  feed unsettles nothing (the video no longer pauses on touch-down).
- `FeedPagerPlan` and `FeedPagerBehavior`: where a gesture rests is decided once, when the finger lifts, from
  where the scroll view would stop by itself (its speed included): within 22% of a page of its start it goes back
  to its post exactly; otherwise it moves one post on through SwiftUI's own view alignment. Nothing scrolls the
  feed afterwards. The snap-back state (`dragStart`, `dragReturnID`, `snapBack`, `returningTo`) is gone.
- `FeedModel.pageSettled(on:)`: the view tells the model which post is on screen before the post that left is
  accounted for, so a recompose, a dropped card or a comprehension check starts after the post in view. One
  consequence: a comprehension check about the post that left is now placed after the post in view, not in its
  place (it used to replace the post the learner had just landed on).
- The settled post keeps its player through a drag (paused, its own frame under the finger) instead of losing it
  on touch-down and getting it back on release: two fewer moves of the web view per swipe.
- `YouTubePlayerHostView`: the card's view claims the player while it is mounted, takes the web view back if it
  ever finds it elsewhere (as it joins a window or lays out), and hands the player to the pool when it goes. The
  pool parks only a player nothing hosts, and pauses a player a card lets go of. A pooled player that reports
  "playing" while no card shows it is paused; a pause asked during loading is kept by the page (`held`).
- The pager does not need a phase report for every movement. Content can move with none at all (the simulator
  showed it when the feed opens on a saved position: "moved y 10018 with no phase"), so content that moves off its
  resting place unsettles the feed and content that then lies still for 250 ms settles it. The same watch is a
  safeguard should an "idle" report ever go missing; none has been observed.
- **Measured on the simulator: a weak flick "scrolled back up" even without the old snap-back.** SwiftUI's own
  paging (`viewAligned`, one post at most) takes the post nearest to where the flick would come to rest, so a
  flick that would rest less than half a page on goes back. An 87 pt flick would have rested 266 to 410 pt on (30
  to 47% of an 874 pt page) and went back; only the long `swipeUp` (702 pt) moved on. The pager now moves one post
  on from 22% of a page (`Tuning.feedPagerStayShare`), by aiming the scroll view past the midpoint
  (`feedPagerAdvanceReach`) and letting it align. A slow 35 pt nudge (25 pt, or 151 pt when let go with some speed
  left) stays.
- **A fourth cause of "audio but the picture is another post", found in the simulator's trail: the feed reopening
  on a saved position.** The scroll to the saved post went through the same paging rule as a finger, which snaps
  to the nearest post already laid out. A feed left on its second post was asked for offset 96 (the lazy stack's
  first estimate) and was aligned to 0: the first post on screen, the second post current and playing. It was so
  before this branch too. Three changes:
  1. Only a finger's gesture is placed by the paging rule. A lift is told from a scroll the feed asked for by its
     speed (flicks: 250 to 1,030 pt/s; asked scrolls: 0), because the scroll view does not always report
     "interacting" before a quick flick.
  2. Left alone, the scroll to the saved post still rests on the estimate (offset 96), so a post the feed asked
     for is checked against the page geometry (`FeedPagerPlan.page`: the tops are computed from the page shares)
     and asked for again, up to three times. The trail shows one retry landing it ("asked 3b3KhnY but on zlLtp-4
     off by 96, try 1", "jump to 3b3KhnY", "quiet y 874 settles"). If the post still cannot be reached, the post
     that is on screen becomes the current one.
  3. Nothing plays until the post the feed asked for has been seen on screen (`feedIsOnItsPost`).

  What is left: for about half a second a reopened feed can show the top of its first post before it jumps to
  the saved one (silent now). `testGuestFeedReopensOnThePostItWasLeftOn` checks the reopening.
- **The video card was rebuilt every time it gained or lost its player** (`videoSpeedScrub` chose between two
  view trees by whether a player was there), so the player's web view was taken by three successive host views at
  each settle ("host takes" three times in the trail), and before this branch at every touch-down too. The scrub
  is now one view tree either way, chosen by the post's kind; the trail shows one "host takes" per settle.
- **Tests.** Linux: `FeedPagerTests` (21: the pager's state, the rest plan, the page geometry, and the model's
  `pageSettled`). Simulator, `NativeHomeUITests`, all as a guest on the bundled fixture feed:
  `testGuestQuickFlicksKeepTheirPostAndItsPicture` (six quick flicks: each lands one post on, holds for two
  seconds, the pager is settled, and a video post shows exactly one player, in its card, on screen),
  `testGuestTinyFlickLeavesTheFeedLive`, `testGuestFeedReopensOnThePostItWasLeftOn`, and the existing
  `testGuestSlowDragAndSwipe`. `testEvidenceOfNativePagingUnderQuickFlicks` asserts nothing about paging: it
  records what SwiftUI's own paging does with the same flicks (`-okiri-pager-native`), and can be dropped.
  The UI tests read the pager's state trail (`-okiri-feed-debug`, DEBUG only): every phase, each lift with what
  it was given and where it was sent, each change of post, each move of the player's web view.
- **What the simulator cannot show.** It does not play YouTube, so no run here has seen a moving picture or
  heard sound. The tests check that the post that plays is the post on screen and that its player's view sits
  in its card; "audio with a frozen picture" itself needs the owner's phone.

**HANDOVER claude/p24-feed-bugs @ ef3063d: bugs 1 and 4, the post that plays is the post on screen and the feed
stays where a flick leaves it** (`FeedPagerState`, `FeedPagerPlan`, `FeedPagerBehavior`; `FeedModel.pageSettled`;
`YouTubePlayerHostView` and the pool's park and reclaim rules; the kept pause in the player page; a post the feed
asks for checked against the page geometry; `videoSpeedScrub` as one view tree; `RemoteConfigLaunch` asks the
server before StoreKit, the last bug 2 change). `ef3063d` is `ee90f5d` merged with `main` at `60347ed`; the two
have the same files under `ios/` and `backend/`, and the checks below ran on `ee90f5d`.
- Apple build gate green on `okiri`, `okiri-school-workspaces` and `okiri-kids`
  ([run 48741140869](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48741140869)).
- Simulator ([run 48741143997](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48741143997)), as a guest:
  **home-and-playback green, 12 UI tests of 12**, among them `testGuestSlowDragAndSwipe` (the failing test this
  session was given), `testGuestQuickFlicksKeepTheirPostAndItsPicture`, `testGuestTinyFlickLeavesTheFeedLive`,
  `testGuestFeedReopensOnThePostItWasLeftOn`, the Reader phrase drag and the clip player's Play/Pause test.
  **Speech group green.** On the commit before it (`36ed0ec`) the same eleven passed and the clip player's
  Play/Pause test failed (the intermittent one on this board).
- Linux harness, full: **2093 tests in 182 suites passed, 1 known issue** (ENG-FEED, the feed-surfacing goldens),
  no warning. Lints clean: import, foundation, language, privacy manifest, Kids safety. Feed fixtures in step,
  registries clean. No backend file changed.
- Native-kit screenshots: on `e1c45d7` (an earlier commit of this branch) all eleven `NativeKitScreenshotTests`
  passed ([run 48707003348](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48707003348); that run's one
  failure was this branch's own quick-flick test before it was finished). A run on `ee90f5d`
  ([48741147010](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48741147010)) was still going when this
  line was written.
- Not run: nothing on a phone, and the simulator does not play YouTube (see "What the simulator cannot show").
  The DEBUG-only pager trail and the `-okiri-pager-native`, `-okiri-feed-top` launch arguments are compiled out
  of a release build.
- Hot files: `FeedModel.swift` (one new method, `pageSettled`, next to `cardDidAppear`; `needsPlayerCaptions` →
  `captionState` came with bug 2), `Tuning.swift` (this session's block at the end). `FeedComposer.swift` and
  `FeedScorer.swift` are not touched.

### Bug 3: little variety of card kinds for a guest

**Measured (French, English native, a guest).** A live guest `feed` v2 request (11 December, public key only) is
served only shorts, clips, news and discover pieces: three first-open pages with limit 150 returned 56 / 32 / 17
items at A1 and 72 / 34 / 17 at A2 (sources: starter, fresh, trending at A2, news, discover); a plain page with
limit 30 returned 15 (6 shorts, 3 clips, 6 news). There is no guest-only branch in `feed/index.ts` or
`feed_v2_select.ts`, every kill switch is on and store mode is off. The device then composes that pool; the counts
below are the first 30 cards of `GuestFeedVarietyTests` (the Linux harness, a token-only copy of three production
guest pages as the pool), on `f59be96` (before) and on this branch (after).

| Guest | | short | clip | news | discover | micro lesson | quick check | speak prompt | Talk scene | Text scene | Say it | today |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| A1, nothing answered yet | before | 11 | 8 | 0 | 5 | 3 | 0 | 2 | 0 | 0 | 0 | 1 |
| | after | 11 | 8 | 0 | 5 | 3 | 0 | 2 | 0 | 0 | 0 | 1 |
| A1, 3 concepts answered the day before | before | 11 | 8 | 0 | 5 | 0 | 3 | 2 | 0 | 0 | 0 | 1 |
| | after | 11 | 8 | 0 | 5 | 0 | 4 | 0 | 0 | 1 | 0 | 1 |
| A2, nothing answered yet | before | 9 | 9 | 1 | 5 | 3 | 0 | 2 | 0 | 0 | 0 | 1 |
| | after | 9 | 9 | 1 | 5 | 3 | 0 | 2 | 0 | 0 | 0 | 1 |
| A2, 3 concepts answered the day before | before | 9 | 9 | 1 | 5 | 0 | 3 | 2 | 0 | 0 | 0 | 1 |
| | after | 9 | 9 | 1 | 5 | 0 | 4 | 0 | 0 | 1 | 0 | 1 |

Over the first 60 cards, for the guest with 3 concepts answered (learning cards only; content unchanged): A1
before 0 micro lessons, 4 quick checks, 7 speak prompts, 0 Talk, 0 Text; after 3, 4, 2, 1, 1. A2 before 0, 3, 7,
0, 0; after 2, 5, 1, 1, 1.

**What changed.**
- Store phase B's gate is gone: Say-it and scene cards are composed for a guest (`FeedModel.buildComposeInputs`;
  `guestAccessOverride` removed with it). The owner's decision of 11 December: a guest sees every card kind.
- `GuestCardGate` (`FeatureGate.swift`) names the cards whose own action needs a session. On a guest's tap they
  show the existing `GuestSignInCard` and start nothing: "Pick up" on a Talk post (no call opens;
  `unavailability` and `makeOpening` still refuse a guest), a Text scene's "Try a reply", suggestion or typed
  reply (`scenes.start` and `scenes.send` are not called), "Start speaking" on the in-feed Speak prompt (the
  microphone never starts), and the Say-it sheet's mic (nothing is recorded).
- `LearningSlotPlanner.pick`, one switch (`Tuning.feedLVPromptsAloneAreNotFresh`): bundled speaking prompts serve
  no concept, so they always counted as "something else left" and took every learning slot once each concept had
  had its one card (7 speak prompts and no scene or micro lesson in 60 cards). **This changes the planner for
  signed-in learners too.**
- `docs/launch-kit/okiri-18-submission.md`: the line that stated the old guest rule.

**Still starving kinds, measured and left for their owners (nothing here was changed):**
- **News: 0 at A1 and 1 at A2 in the first 30 cards, before and after.** Not a quota: the scorer's comprehension
  hold-back rates nearly every profiled level version ineligible for a learner new to that level (14 of 17 news
  and 12 of 23 discover pieces at A1; 15 of 18 and 12 of 24 at A2), and the composer holds those back. Two fixes
  were tried and dropped because each failed a simulation gate (reading Okiri's own level version by its level
  label as comfort: news 3 and discover 3 in the first 30, G14 fails with 155 of 770; as stretch: G15 fails with
  109 of 126). `FeedScorer`, `FeedComposer` and `Comprehensibility` are untouched. **For the engine session (E2)
  and the owner:** a news card shows the native headline and a short A1 line, so holding it back on the vocabulary
  of its full text may not be what is wanted.
- **Empty on the server** (read-only queries, 11 December): `official_items` 0 rows (no official Okiri items);
  `video_ai_subtitles` 0 rows, so none of the 101 reverse videos is served; `lesson_library` 0 rows, so every core
  word pack answers a guest `no_shared_item` (a guest never triggers generation). For the deploy steward.
- **Stories:** 2 exist with ready French versions; `discoverItemV2` drops any piece without an https source link
  and the device decoder requires one too (the config comment says this is deliberate).
- **A guest who has answered nothing gets no scene, Say-it or quick check**, signed in or not: those cards are
  built on concepts that already have an answer. The first 30 cards of a brand-new guest are therefore unchanged
  by this branch.
- Readers are not feed cards; they are in the Read library (16 French readers since the Codex landing).

**HANDOVER claude/p24-feed-bugs @ ef3063d: bug 3, a guest is shown scene and Say-it cards and their actions ask
to sign in** (the store phase B gate removed from `FeedModel.buildComposeInputs`; `GuestCardGate`; the sign-in
card on the Talk post, the Text scene, the in-feed Speak prompt and the Say-it sheet;
`LearningSlotPlanner.pick` with `Tuning.feedLVPromptsAloneAreNotFresh`). Same commit and same checks as the
bugs 1 and 4 handover above (gate, simulator, the full harness with `GuestFeedVarietyTests`, `PoolFeedTests`,
`FeatureGateTests`, `LearningSlotPlannerTests` and `FeedSimulationFast` in it). **Not verified:** the four
sign-in-on-tap flows have been compiled by Xcode and never run: no UI test reaches them as a guest (the UI tests
of Talk and Speak use replay modes, which bypass the guest path). They need a look on a device: as a guest, tap
"Pick up" on a Talk post, "Try a reply" on a Text scene, "Start speaking" on a Speak prompt and the mic in Say it;
each should show "Sign in…" and start nothing. Hot files: `FeedModel.swift` (the gate's two lines and its
override removed), `LearningSlotPlanner.swift` (6 lines), `Tuning.swift` (one constant in this session's block).
The planner change applies to signed-in learners too; the measured open items above (news held back by the
scorer, the empty server tables) are not fixed by this handover.
