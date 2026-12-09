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
- Later commits on the branch (card families, native player, Talk call, Speak journal, class workspace, Kids style;
  head `71fe162`) have not been through Xcode yet: build gate run 48415269806 in progress. `main` follows once green.

## Codex integration session (`claude/p24-codex-integration`, from main `a23d9e8`)

Lands the four Codex packages C1–C4 (`docs/codex-handoff-2026-12-09.md`) and wires them. Newest line last.

- 9 Dec 21:50 · All four branches merged, one `--no-ff` merge each, no conflicts. Path check
  (`git diff --name-only origin/main...origin/codex/p24-<x>` against the package's allowed paths): every branch
  touches only its own paths. No Swift, no `backend/supabase`, no migration, no hot file in any of them.
- HANDOVER claude/p24-codex-integration @ 35ec58af: C3 content-library tooling (`backend/tools/content-library/**`,
  `docs/codex/C3-*`). Checks: `python3 -m unittest discover -s backend/tools/content-library/tests` 14/14.
  Tooling only: the SQL is a draft under `sql-draft/`, nothing installs or connects.
- HANDOVER claude/p24-codex-integration @ c0053978: C4 rhymes and tales (`content/rhymes/**`,
  `marketing/ideas/data/rhymes/**`, `docs/codex/C4-*`). Checks: `python3 content/rhymes/validate.py` →
  684 checked dossiers; 43 of 44 targets have files (pcm has none; ln has 1, id has 6).
- HANDOVER claude/p24-codex-integration @ b36ea14e: C1 lexicon builders (`backend/tools/lexicon/languages/**`,
  `build_lexicon.py`, `tests/**`, `docs/codex/C1-*`). Checks: `python3 -m unittest discover
  backend/tools/lexicon/tests` 19/19. Builders and pinned manifests only; no word list is in git. Real-source
  rebuild from this tree: see the next lines.
- HANDOVER claude/p24-codex-integration @ 78239d18: C2 foundation content for es de it pt-BR nl sv pl tr id
  (`content/foundation/**`, `ios/tools/validate_language_content.py`, `docs/codex/C2-*`). Checks:
  `python3 -m unittest discover -s content/foundation/tests` 8/8; `validate_language_content.py … --full`
  passes for all 18 language × level pairs (930 skills, 9,300 practice items, 2,790 probes). **Data only: nothing
  in the app reads `content/foundation/` yet, and the vocabulary-level gate is open for 8 of the 9 languages**
  (Spanish closed by Codex). Both follow on this branch.
- Note for anyone rebuilding a lexicon here: `build_lexicon.py` downloads with `urllib`, which this
  environment's proxy answers with 403. Fetch each manifest resource with `curl` into a directory named by
  SHA-256 and pass `--source-cache`; the builder still verifies every digest.
- 9 Dec 22:10 · **Lexicons to production (for the deploy steward): `docs/codex/lexicon-load-commands.md`.** Exact
  build, registration and load commands per language, following the French path. Nothing was loaded. Load order:
  es, de, nl, sv, pl, tr, id (rebuilt here from the pinned sources; digests in the file). Held: `it` (C1 holds its
  form tables pending a licensing decision) and `pt-BR` (the loader refuses the code; a one-line proposal is in
  the file). Each load needs the owner's yes on that source's rights (C1 lists the open questions) and a
  `public.languages` row with `band_edges` (statements given; the row is not enabled and not feed-ready).
  After a load: `lexiconVersion: 1` in that language's `CONFIG.gatedLanguages` block (turns R3 green, serves nothing).
- **C2 vocabulary-level checks for the 8 languages: done as a review, not closed as a gate.**
  `docs/codex/C2-vocabulary-level-review.md`. 7,783 word-in-lesson pairs outside their band were each decided:
  2,409 taught by the lesson, 681 names, 2,752 in band in context, **1,941 flagged and left open**
  (de 274, it 250, pt-BR 204, nl 254, sv 349, pl 251, tr 165, id 194). Registers:
  `content/foundation/reviews/<code>-context-review.tsv`. Sonnet reviewers also rewrote the flagged sentences;
  I reverted every rewrite (they removed colour words from colour lessons, the practised sound from sound
  lessons, and the C1 tables lack or misrank everyday words such as "müde", "treno", "fiets") and kept them as
  unapplied drafts (`<code>-proposed-rewrites.jsonl`, with `apply_review_patches.py`). Pack text is Codex's.
  Needs an owner or languages-lead decision on whether the band is a screen or a hard gate.
- **Q3 corrections applied** (`claude/p24-codex-qa` @ `6fc80626`, `docs/codex/Q3-corrections.md`): every listed
  lesson and rhyme correction except the one Q3 marks optional (`ro/snow-indoors`). Validators 18/18,
  `content/rhymes/validate.py` 684. I re-check that branch about every 45 minutes.
- **C4 in the product.**
  - Marketing: `marketing/ideas/data/rhymes/` verified: 44 files, 708 items (684 new, 24 inherited, none
    removed), every item has the fields the rhymes scout reads. **C4 broke one marketing test**
    (`ideas/test/scouts.test.mjs`, "rhymes: verified public-domain items only"): its 15 new Haitian proverbs had
    no `modern_spelling` block. Fixed: they carry `text: null` and a "native review required" status.
    `node --test ideas/test/*.test.mjs` 50/50.
  - Kids: the Kids pack is French-only and its build takes only rhymes with an empty `sensitivity` list.
    Under that rule and the Kids English denylist, **41 of 684 pieces are eligible (en 13, ha 13, sw 15), none
    French, so nothing enters the Kids app.** All 684 are staged in the Kids rhyme format with the reason each
    is held: `ios/tools/kids/rhyme-candidates.json` (built and checked by `build_rhyme_candidates.py`; not bundled).
    Most holds are style notes ("spoken delivery", "figurative language", "historical spelling"), which the Kids
    rule treats like any other flag: loosening that is the Kids owner's call, not made here.
- HANDOVER claude/p24-codex-integration @ c25b897d: content slices on top of the four landings: the C2 vocabulary
  registers and drafts, the Q3 corrections, the Haitian marketing fix, the Kids staging catalogue, the lexicon
  load commands. No Swift, no `backend/supabase`. Checks: 18/18 `validate_language_content.py --full`,
  `content/foundation/tests` 8/8, `content/rhymes/validate.py` 684, `build_rhyme_candidates.py --check`,
  `build_kids_content.py --check`, `kids_safety_lint` 0, marketing `node --test ideas/test/*.test.mjs` 50/50.
- HANDOVER claude/p24-codex-integration @ 1a76b03e: **per-language Foundation curriculum, behind the gate**
  (`docs/languages/pack-languages.md`). **Hot files touched, minimal and marked:**
  - `AppStore.swift`: one stored-state block and one extension under `MARK: - Codex integration: per-language
    curriculum`, and one-line substitutions at 30 call sites (`ConceptTaxonomy.…` and
    `FoundationContentLoader.…` → the `curriculum…` helpers). French takes the old path at every site; a
    language with no pack behaves as before.
  - `TargetLanguageConfig.swift`: `gatedConfig` gains `capabilities` and `profile`; Spanish declares
    `conceptMap` with its pack profile; `codexGated` adds pl, tr, id.
  - `config.ts`: pl, tr, id blocks in `gatedLanguages` only.
  - `engine-files.txt`: one line (`Services/LanguageCurriculum.swift`).
  - Not touched: `FeedModel`, `Tuning`, `LanguagePair`, `project.pbxproj` (Resources is a synchronised group).
  New: `LanguageCurriculum.swift`, `LanguageCurriculumTests.swift`,
  `Resources/FoundationContent.es.latin-american-general.json` (0.8 MB), `content/foundation/tools/`
  `build_target_pack.py` and `bundle_pack.py`. C2 packs go through the script line's target-pack pipeline
  (manifest → `import_pack.py` → `import_foundation_pack.py`); `active_target_packs.json` stays empty.
  Checks on this branch (from main `a23d9e8`): iOS harness **1938 tests in 167 suites passed, 7 known issues**
  (EngineEval; Swift 6.2 toolchain run directly, no Docker here); `deno test` 923/0; `deno task check` clean;
  `acceptance.py` tests 12/12; `bundle_pack.py es --check`; the five iOS lints clean; `sync_feed_fixtures --check`.
  **Not verified:** nothing compiled on macOS: `DeckView.swift` and `RetentionView.swift` each change one
  expression the Linux harness cannot see, so this needs the Xcode build gate. The full harness ran just before
  the Spanish pack was rebuilt for Q3's Spanish probe fix; the language suites (LanguageCurriculum, GatedLanguages,
  TargetAdmission, MultiLanguage: 32 tests) were re-run on the final tree and pass. No device run.
  Trial merge onto `claude/p24-integrate` @ `f51b08c3`: clean except this status file. **F1:** please regenerate
  `docs/languages/acceptance-report.*` on the integrated tree (I did not commit mine): es gains R7, pl/tr/id gain
  R1 and R2. **F2 and F4** (hot-file work in flight): the `AppStore` substitutions are single lines; if one of
  yours rewrites a line that calls `ConceptTaxonomy.seed()`, `.baseConceptIds`, `.refreshed(…)`,
  `foundationContent(now)` or `probeContent(…)`, keep the `curriculum…` form.
- **Which languages pass the gate: French only.** No language was switched on. Spanish passes R1, R2, R4–R7 and
  fails R3 (lexicon not loaded); after that it is still blocked by `TargetAdmission`, because its pack profile
  holds no device-measured evidence (and `content` and `sourceSelection` cannot be `ready` without starter media
  under the target-pack rules: an owner decision, see the reference page). de, it, pt-BR, nl, sv, pl, tr, id fail
  R3 and R7: their packs are not bundled while their vocabulary review has open rows.

### Codex wave 2 (session F8b, same branch; main `090938a` merged first)

Only the wave-2 parts that passed their own package gates. Drafts stay on the Codex branches. Newest line last.

- 9 Dec 22:20 UTC · `origin/main` merged (`e84fb94`; one conflict, this file, both sides kept). Every correction
  in `docs/codex/Q3-corrections.md` re-checked by script against the content files: all present, including the
  Dutch, Hindi and Korean fixes and the probe `mode` contract in the nine packs (0 violations).
- HANDOVER claude/p24-codex-integration @ 76f0092: **C6 Spanish B1** (`codex/p24-content-b1` @ `d95f371`):
  `content/foundation/es-b1.json` (49 skills, 490 items, 147 probes), the validator's B1 support and its test,
  the Spanish C6 review records. The German and Italian B1 drafts were not taken. Loaded through the
  per-language pack after A2: `build_target_pack.py` appends a language's B1 file only when it is named in
  `B1_PACKS`, so the bundled Spanish pack is content version 2 with 152 concepts in the order A1, A2, B1.
  Every B1 prerequisite resolves to an authored skill (42 of 49 name an A1 or A2 skill directly, 7 reach one
  through another B1 skill). **Q4 corrections applied in this SHA** (`claude/p24-codex-qa` @ `24afda5`): the five
  Latin American wording fixes, the map's B1 prerequisites on 16 skills, and the validator rule relaxed as Q4
  asked. Q4's optional items (Peninsular perfects, minor notes) are not applied. Hot file touched:
  `TargetLanguageConfig.swift`, two lines of `spanishPackProfile` (config hash and `packVersion: "2"`, content
  reason). Checks: `validate_language_content.py` es A1 55/55, A2 48/48, **B1 49/49 `--full`**;
  `content/foundation/tests` 11/11; `bundle_pack.py es --check` in step; `acceptance.py --lang es` unchanged
  (R3 fails, lexicon not loaded; R7 passes); acceptance tests 12/12. Reference: `docs/languages/pack-languages.md`.
- HANDOVER claude/p24-codex-integration @ 843496a: **C7 Russian and Modern Greek script primers**
  (`codex/p24-scripts` @ `d94c2ea`) as data: `content/scripts/{ru,el,tools,README.md}`, C7 report and the ru/el
  review records. ja, ko, zh, ar, hi and the Amharic survey were not taken. Checks: primer tests 9/9;
  `validate_primer.py` structural and **`--strict` against lexicons rebuilt here from the pinned sources**: both
  exit 0 with no holds, and the rebuilt tables match the digests in each `SOURCE.md`. No Swift. Nothing in the app
  reads a primer. **`docs/script-primers-integration.md`** says what the app needs: the script course engine and
  views are on main with no host and no reviewed pack; a primer needs a converter with reviewed distractors (the
  engine wants two choices, a drill has one answer), concept ids per unit, and Greek needs a grading rule before
  the engine will start. Q4: no corrections required.
- HANDOVER claude/p24-codex-integration @ 26ea4da: **C8 graded readers** (`codex/p24-readers` @ `9d62b47`):
  the 32 verified French and Indonesian A1/A2 readers, the validator and the fr/id review records. The 20 draft
  manuscripts (`C8-reviews/checkpoint/`) were not taken. `content/readers/tools/bundle_readers.py` writes
  `ios/Okiri/Resources/GradedReaders.json` (111 KB) and refuses any other language or level. In the app:
  `GradedReaderLibrary.swift` (new, in `engine-files.txt`), `ReadingLibrary.pieces(for:)` returns the active
  language's curated pieces then its readers, and the Read library (`ReadView.swift`, one expression) asks for
  the active language. **French learners now see 16 more pieces in the library** (8 A1, 8 A2; the A1 and A2
  ones also on the bridge shelf); the Indonesian 16 are bundled and shown to nobody, because Indonesian cannot be
  the active language while it is gated. The reader's footer prints the source credit ("Okiri retelling of …",
  author, edition) and links the edition (`ContentScreens.swift`, `ReaderView` only). `ReadRegion` gains
  `indonesia` and `ReadRegionGroup` gains `asia`. The glossary, questions and discussion prompt are bundled and
  not shown yet. Q4: no corrections required; its four optional wording notes are not applied.
  Checks: `validate_reader.py` 32 valid, reader tool tests 2/2, `bundle_readers.py --check`; iOS harness
  **127 tests in 6 suites passed** (GradedReader, LanguageCurriculum, ReadCapture, GatedLanguages, TargetAdmission, MultiLanguage) and the full run on `26ea4da` (Docker, `swift:6.2-noble`): **1948 tests in 169 suites passed, 7 known issues** (EngineEval, as before), one warning that is already on main (`LanguagePlumbingTests.swift:592`); the four iOS lints clean, `kids_safety_lint` 0, `sync_feed_fixtures --check`.
  **Not verified:** nothing compiled on macOS. `ReadView.swift` and `ContentScreens.swift` each change one
  expression the Linux harness cannot see (`swiftc -parse` passes on both): this needs the Xcode build gate, and
  the credit footer needs one look on a device. Trial merge onto `claude/p24-integrate` @ `f51b08c`: clean
  except this status file.
- **Q4 is complete** (`claude/p24-codex-qa` @ `bb3ec5e`): Spanish B1 corrections applied above; primers and
  readers stand with no required corrections. **Which languages pass the gate: still French only.**
