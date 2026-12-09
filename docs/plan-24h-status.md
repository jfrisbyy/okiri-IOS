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

## Session 9: store (`claude/p24-store`)

Scope: plan-24h Revision 1 row 9 = §4 "Session 5: App Store readiness" for Okiri 18+, minus store mode (owner:
store mode stays off live, caption pulls continue; this session changes neither).

- 2026-12-09 17:00 — Started. Branch cut from `claude/okiri-ios-handoff-f2gnkx` @ 506808a. `claude/p24-integrate`
  does not exist yet; Phase B waits for "R6 landed" there.
- 2026-12-09 17:05 — Phase A running: 18+ everywhere (kit, terms, policy, in-app line), privacy-policy gaps,
  server-side training-consent check, speech-worker transcript retention, review notes and demo path, metadata
  without subscription claims, screenshot pipeline (GitHub Actions), privacy labels, submission checklist.
- 2026-12-09 17:45 — Phase A landed on `claude/p24-store` (5 commits, pushed). Checks: iOS Linux harness 1,623/1,623;
  backend node shim 656/656; speech worker pytest 83 passed; `web/test.mjs` 7/7; privacy manifest lint clean.
  - 18+: in-app line at every account entry (`LegalLinks.ageStatement`, also added to `AccountPromptSheet`), terms §1,
    policy §13, kit revision note. "Okiri Beta / thank you for testing" gone (plan reads "Okiri"); the delete sheet
    no longer mentions subscriptions in an all-open build.
  - Privacy policy: Perplexity web search, Rork caption fallback (conditional), newsletter vendor, transcripts deleted
    within 24 h, training consent enforced on the server; no subscription wording in terms, policy, site.
  - Server: `speak-transcribe` keeps audio for training only with a live `user_consents` row (needs a function
    deploy, session 4). Speech worker clears results after delivery and prunes jobs at 24 h (needs a worker redeploy
    and the additive `delivered_at` column in `speech_data.supabase.sql`).
  - Submission sheet `docs/launch-kit/okiri-18-submission.md` (metadata, 18+ answers, review notes for guest + SIWA),
    checklist `docs/launch-kit/submission-checklist.md`, `ios/tools/ipa_secret_scan.py`.
  - Screenshot workflow `.github/workflows/ios-screenshots.yml`: first run was never picked up by a macOS runner
    (GitHub capacity); re-running. Not yet compiled on a Mac.
  - `web/company.json` gained a `newsletter_provider` key (owner fills it with the rest).
- Landing note for session 1: touched non-hot shared files `OkiriApp.swift` (DEBUG-only seed), `AccountPromptSheet.swift`,
  `ProfileView.swift` (comment only), `AccountDeletion.swift`, `Entitlement.swift`, `PaywallPolicy.swift`,
  `LegalLinks.swift`, `_shared/config.ts` (two keys in `speak.transcribe`). No hot files.
- 2026-12-09 18:20 — Screenshot pipeline verified on a GitHub macOS runner (run 48361722690): it compiles, and all 8
  screens were captured at 1320×2868. Known gaps: the word sheet shows the translation error (no LLM for guests),
  and search shows third-party thumbnails. The lesson capture was fixed and is re-running on push. Phase A is done.
  Waiting for "R6 landed" (hub ready was posted on `claude/p24-integrate`) before Phase B.
- 2026-12-09 19:20 — Merged `claude/p24-integrate` (ad6ffef) into `claude/p24-store`. Conflict notes: the speech
  worker keeps session 4's idempotent uploads, and delivery now clears everything except the retry fingerprint (a hash).
  The speak_transcribe test options were unioned; web REQUIRED_KEYS = integrate's list + `newsletter_provider`.
- HANDOVER claude/p24-store @ a344d1a: store phase A (18+ in app/terms/policy, privacy-policy gaps, no beta or
  subscription copy, server-side training consent, speech-worker transcript retention, submission sheet + checklist,
  screenshot workflow, IPA secret scan). Checks on the merged tree: iOS harness 1820 passed (7 known issues come from
  the engine eval suites), Node shim 879/0, speech worker 86 passed, web 12/12, iOS lints clean (foundation, import,
  kids safety, language, privacy manifest), union_registries --check clean, sync_feed_fixtures --check clean.
  No hot files. Phase B (guest sign-in CTA, guest feed fallback) waits for "R6 landed".
- 2026-12-09 19:15 — Phase B started on roadmap §10.2 item 13 (hub ready). Merged `claude/p24-integrate` (fea8d7e).
- 2026-12-09 20:00 — Phase B, part 1 on `claude/p24-store`:
  - **Guest sign-in call to action.** New pure gate `FeatureGate.guestAccess(isGuest:surface:backendAvailable:)` and
    `GuestAccessCopy` (in `FeatureGate.swift`); the view `GuestSignInCard` and `AppStore.guestAccess(on:)` (in
    `AccountPromptSheet.swift`). A guest sees "Sign in to …" with a button on cards and screens, and one line with
    no button and no sheet on video surfaces (the YouTube rule). Wired into: Talk (`ConverseView`: the scenario
    list, a failed turn, hints, the mic notice, the feed Talk card), feed Text scenes (`FeedSceneCards`), Speak
    (`SpeakView`: feedback and mic), "Say it" (`FeedSheets`), guides (`ScenariosView`, with its translate helper),
    word lookups (`LookupUnavailableView`, `SmartSearchLookupFailure`, `TranslatorView`, the word sheet opened from
    a video), captions (`WatchPlayerView`: the transcript notice and the coverage footnote), video browse and search
    (`WatchView`), the natural-voice notice (`ListenView`). Copy for no-backend builds is unchanged.
  - **Guest feed fallback** in `PoolFeedService.poolFirst` (`guestRetries`, `hasSession`, `guestStarter`) and
    `GuestFeedFallback`: a guest never takes the direct path (its proxies need a session, which gave the "no key"
    notice), asks the pool once more after a timeout, network error or 5xx, then gets the fallback with an honest
    reason; the pool rests 30 s for a guest (`Tuning.feedPoolGuestRetryAfterSeconds`, one block at the end of
    `Tuning.swift`). Checked live: the `feed` function answers a guest starter request (30 items).
  - **Finding:** with no content at all the feed composes only the Today card; mini lessons, quick checks and
    speaking prompts join only between content cards. So the "bundled starter set" is thin until a `FeedModel.swift`
    edit composes Okiri's own cards alone (checklist A15b). Nothing third-party is bundled: `WatchCatalog` is empty,
    and a snapshot of YouTube metadata or dated news should not ship in the binary.
  - **Waiting for "R6 landed"** (both in `FeedModel.swift`): A14b scene and Say-it cards not composed for guests;
    A15b the starter set composing Okiri's own cards alone.
  - Not changed: signed-in learners who declined the AI permission still read "… isn't available in this build".
  - Other: review notes §5.2 and §5.3 updated; `ios-screenshots.yml` uploads `Package.resolved` (A18).
  - Hot files touched: `Tuning.swift` (one appended block). No `FeedModel.swift`, no `project.pbxproj` (no new files).
  - Checks (phase B part 1): Linux harness full run 1881 tests, the only failures were the two new tests (a copy
    slip and the starter-set assumption above), both fixed; re-run of the touched suites (PoolFeed, FeatureGate,
    MediaSurface) 87/87; 7 known issues in the engine eval suites as before. `swiftc -parse` clean on the 12 changed
    view files. Lints clean: import, foundation, language, kids safety, privacy manifest; `sync_feed_fixtures --check`
    and `union_registries --check` clean. **Not yet proven:** the views in an Xcode build (macOS run 48391195329 on
    `3bf5355` is queued) and the "Sign in" button on a device. No handover line until the macOS build is green.
- 2026-12-09 20:30 — **Xcode compile errors in hub code, also on `main` (efee6db). Session 1, please carry these.**
  The Linux harness does not compile views, so only the macOS screenshot workflow on this branch caught them:
  1. `NativeClassroomStaffVerification.swift:67,84` (already fixed on integrate as `afb67e9`; cherry-picked here).
  2. `ContextualCaptureText.swift:56`: "unable to type-check this expression in reasonable time". Fixed in `4c2fed7`
     by splitting the token flow into typed helpers.
  3. `ContextualCaptureText.swift:66`: `.gesture(_:including:)` needs a SwiftUI `Gesture`, but `ReaderPhrasePress` is
     a `UIGestureRecognizerRepresentable`. Fixed in `ca9a426` with a modifier that attaches it only to plain text
     (the old mask). The compile check of this fix is waiting for a macOS runner (two runs not picked up).
  `.github/workflows/ios-screenshots.yml` now runs on any `ios/Okiri/**` change on this branch as a compile check.
- 2026-12-09 21:20 — Phase B, part 2 (after "R6 landed"): merged `claude/p24-integrate` (cdffcc1). Conflicts: the
  guest path in `PoolFeedService` now sits on the feed line's scoped circuit and eligibility filter
  (`failed(at:scope:restFor:)`; the starter batch carries `fallbackLanguageCode`); `ContextualCaptureText` takes the
  integrated fix; this file keeps session 1's text plus this section.
  - **A14b** `FeedModel.buildComposeInputs`: no scene or Say-it cards for a guest (`guestAccessOverride` lets a
    test on an account-less store keep them; one fixture in `MasteryRegressionTests` sets it).
  - **A15b** `FeedModel.compose`: when the first page's pool failed and nothing stood in, the page is Today plus
    Okiri's own practice cards (`composePracticeOnly`). It applies to signed-in learners in the same state too.
  - Checks on the merged tree: full Linux harness 1936 tests, one failure (the fixture above), fixed; re-run of
    PoolFeed, MasteryRegression, FeatureGate, FeedScene, FeedProving 71/71; 7 known issues (engine eval) as before;
    `union_registries --check` clean; Backend tests workflow green on `3ff974d`. macOS build 48402999453 on
    `3ff974d` is running: **no handover line until it is green.**
- 2026-12-09 22:40 — (session 9, phase A owner) macOS screenshot run 48409003207 on `49fc97f` is **green**: the app
  with phase B compiles in Xcode and all 8 screens are captured at 1320×2868, light and dark (artifact
  `screenshots-iphone`). Talk shows the guest prompt "Sign in to talk with Kiri".
  For the phase B session, still in the captures:
  1. The word sheet (03) as a guest still reads "Couldn't reach the translation service" with "Try again", not a
     sign-in prompt. Either the guest word lookup is not routed through `FeatureGate.guestAccess`, or the error comes
     from a different path than `.noKey`.
  2. Search (07) shows third-party YouTube thumbnails with real people's faces. That is not usable as a store
     screenshot; choose another query, or crop before upload.
- 2026-12-09 22:25 — (phase B session) On the two capture findings above: (1) fixed in `8c67ad0`: the reader's word
  sheet tried the on-device translation after the lookup failed and reported a generic error when that failed too
  (it does in the simulator); it now keeps the lookup's own reason, so a guest gets "Sign in to look up words". On a
  phone the on-device translation normally answers and the guest sees a meaning. (2) Search screenshots: not a code
  change; checklist A16 says to pick another query or crop, and to capture 03 and 06 signed in.
  Also: review notes §5.2 follow the integrated Home (account button → Settings / Learn / Talk / Speak), guest lines
  say "Sign in under Settings in the account menu", and `Package.resolved` is committed (A18).
- HANDOVER claude/p24-store @ 8c67ad0: store phase B on the integrated tree (merged `claude/p24-integrate` cdffcc1).
  Guest sign-in call to action through `FeatureGate.guestAccess` (Talk, Speak, Say it, guides, word lookups,
  captions, video search, voice notice); guest feed fallback (one more ask, then Today plus Okiri's own practice
  cards, honest notice, 30 s rest); scene and Say-it cards not composed for guests; review notes and screenshot
  notes follow the integrated Home; `Package.resolved` committed.
  Hot files: `FeedModel.swift` (two edits: `buildComposeInputs`, `compose`, plus `guestAccessOverride`),
  `Tuning.swift` (one appended block), `PoolFeedService.swift` (on the feed line's scoped circuit). No new source
  files, so no `project.pbxproj` change; `ios/.gitignore` un-ignores the one `Package.resolved`.
  Checks: Linux harness full run 1936 tests on the merged tree with one failure (a fixture that expected scene cards
  on an account-less store), fixed; touched suites re-run green (PoolFeed, MasteryRegression, FeatureGate, FeedScene,
  FeedProving 71/71; FeatureGate, MediaSurface 59/59); 7 known issues (engine eval). macOS run 48409003207 green on
  `49fc97f` (Xcode build plus 8 screens × 2). `8c67ad0` adds one view edit (`ContentScreens.swift`) and
  `Package.resolved` after that run; its macOS run is the one triggered by this push. Lints and
  `union_registries --check` clean at the merge. Not verified: anything on a phone, including the "Sign in" button
  opening the account sheet. Owner-only rows O1–O12 are unchanged.
- 2026-12-09 23:57 — (phase B session) macOS run 48417828286 (attempt 2; attempt 1 never got a runner) is **green on
  `dbdd9d0`**, the handover commit: Xcode build with the reader word-sheet edit and the committed `Package.resolved`,
  and 8 screens × 2 captured. Phase B has nothing unconfirmed on macOS. Still not run on a phone.
