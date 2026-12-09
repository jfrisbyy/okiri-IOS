# Audit: codex-learning-0912 (9 Dec 2026)

Scope:
- `origin/codex/okiri-20261209/{beginner-feed, learning-loop, adaptive-material, continuous-placement, script-teaching, script-language-runtime, voice-provider, content-intake}`
- `origin/codex/okiri-website-redesign`

The pass was read-only. Nothing was merged or pushed except this file.

## 1. Summary

**Lineage.** None of the eight 9 Dec learning branches is independent. Each one is `origin/main~2` (d6bf5f4) plus the whole of an 8 Dec s-branch (the s-branch tip is a strict ancestor) plus a small unique delta:

| Parent | 9 Dec branches on it |
|---|---|
| s02 | beginner-feed, learning-loop, adaptive-material |
| s05 | script-teaching, script-language-runtime |
| s01 | continuous-placement |
| s03 | voice-provider |
| s06 | content-intake |

So none of them can merge before its parent s-branch is accepted. Their verdicts are on the unique delta only; the parents belong to the codex-learner-0812 and codex-school-kids-0812 audits. The website branch is the exception: two commits directly on main (a3355e0).

**Verdicts.** No branch in this area is merge-ready.
- **Closest:** script-language-runtime (about 3–4 h of fixes, then a dormant code path) and content-intake (docs and tooling only, 0.5 h).
- **Clean code, but its own experiment rejected the change:** beginner-feed. Its own write-up says "Decision: retain the shipping scorer", so its product hooks should not ship.
- **Copied code:** learning-loop and voice-provider copy many files byte-for-byte from s01, s04 and s07 instead of building on them, so they collide with those branches.
- **User-facing regressions:**
  - continuous-placement leaves "figure it out" learners unplaced forever.
  - script-teaching caps every Korean and Russian learner at A1 through a hook that is never set.
- **Unapproved third party:** voice-provider adds Deepgram, which is not in the privacy policy and is excluded for Kids by `docs/kid-safe-voice-stack.md:274`.
- **Website:** the build and tests are fine, but it needs work on unreviewed Spanish and French copy, an unexplained photorealistic hero image, and a lost Support link.

**What a user would see.** Almost none of this reaches users today. Most features ship off by default or with no caller: the adaptive-material resolver, the continuous-placement estimate, the script-teaching UI, the Deepgram transport, and active target packs (`active_target_packs.json` is empty). Most remaining value is engine code plus large evidence and record documents.

**Tests.**
- **Branches with no failures of their own:** the Linux harness passed on continuous-placement, script-teaching and script-language-runtime.
- **The five shared failures come from s02:** beginner-feed, learning-loop and adaptive-material each fail the same 5 tests as s02 itself, so their deltas add no failures.
- **voice-provider:** one wall-clock-timing test was flaky under CPU load.
- **Backend:** Deno passes everywhere with `--no-check`. With type checking there are 3 existing TS errors in `apple_auth.ts`, `apple_auth_test.ts` and `support/fixtures.ts`.

**Supabase.** The Supabase MCP was available and used read-only (function list only). `speak-assist`, which voice-provider and s04 add, is not deployed.

## 2. Items

Harness = `bash ios/tools/linuxbuild/run.sh` in a worktree (Docker, swift:6.2-noble). CPU contention made runs take 10–15 minutes.

### beginner-feed (5265702, +8 over s02) — **reject the product hooks; keep as research**

**What it adds.** An opt-in `BeginnerDifficultyPolicy.gradedCoverage` (`ios/Okiri/Services/BeginnerCoverageEvidence.swift`, plus 78 lines in `FeedModel.swift`) and a paired-simulation evaluator.

**Size.** 131 lines of product Swift, 1288 of tests and simulator, 180 of docs/TSV evidence. Commits 7009378 and 5265702 are records only.

**Own result.** The branch's own `docs/beginner-feed-experiment.md:3` says "Decision: retain the shipping scorer": the candidate missed the G17b band in 6 of 6 evaluations.

**Test results.**
- Harness: 1672 tests, 5 failures, all identical to s02 (1657 tests, same 5 failing):
  - `notInterestedKeepsTheMediaShare`
  - `theFeedModelTeachesTasteV2InEveryLanguage`
  - `theRequestCarriesTasteV2HintsOnceTheTreeIsLoaded`
  - `aSignalOnANewsCardTeachesItsBucketThroughTheFeedModel`
  - `g11bTheFeedIsTailoredByDaySeven`
- `language_lint` fails with 2 hard-coded `"fr"` literals, at `FeedModel.swift:713` and `:739`. It is clean on s02.

**Rule issues.** Magic numbers outside Tuning (2, 1...8, 0.5, 1.0, 8, −0.08). No privacy issue: the policy defaults to `.control` and nothing is persisted.

**Conflicts.** It shares `FeedModel.swift` and `engine-files.txt` with its siblings and merges cleanly as text. There is a semantic overlap with learning-loop's `readsActiveLearningTarget` guards in the same answer functions.

### learning-loop (e8c6080, +4 over s02) — **needs-work**

**What it adds.** A saved Library expression becomes a Speak-journal event, then a feed "need", then typed recall plus FSRS and proof.

**Size.** +5161/−281 lines. Commit ce316dd carries all the code; e8c6080 is a doc record.

**Copied code.** 20 files (about 1,950 lines) are byte-identical copies of s01, s04 and s07 files, for example `SpeakHintScheduler`, `SpeakAssistClient`, `CodeSwitchSegmenter`, `MediaSupport` and `Concept`. Only about 800 product lines are new.

**Missing pieces.**
- The client calls `speak-analyze` and `speak-assist`, but those edge functions are not on this branch.
- No view mounts it, so users cannot reach it.

**Test results.** Harness: 1669 tests, the same 5 s02 failures. Lints are clean.

**Conflicts.**
- With s01: `SpeakAnalysisParser.swift`, `SpeakEvidence.swift`, `AppStore.swift`.
- With s04: `SpeakArchive`, `SpeakJournal`, `SpeakJournalEvidenceAdapter`.
- With s07: `Gloss`, `CaptureBuilder`.
- With adaptive-material: two hunks in `FeedModel.swift` (`answerMicroLesson*`).

### adaptive-material (e75b77a, +1 over s02) — **needs-work**

**What it adds.** `ios/Okiri/Services/AdaptiveMaterial.swift` picks editorially approved clip or article versions based on proven learner gaps.

**Size.** 356 lines of product code, plus 59 view lines (not compiled by the harness).

**Reachability.** It is dormant: the provider is `.unavailable` and no resolver exists. One side effect does reach users: a non-prepared article is now silently dropped when the activation changes. It also adds new UI strings.

**Test results.** Harness: 1667 tests, the same 5 s02 failures. Lints are clean.

**Rule issues.**
- Magic numbers outside Tuning: `0.5`, `32_000`, `-10`, `2...3`, `0...100`.
- Invented French sentences in `AdaptiveMaterialTests.swift` ("Le jardin ouvre demain…"). `language_lint` does not scan tests.

**Conflicts.** `FeedModel.swift` with learning-loop.

### continuous-placement (95bcbe0, +1 over s01) — **needs-work**

**What it adds.**
- "Let Okiri figure it out" now calls `startContinuousPlacement()`.
- `ContinuousPlacementEstimator.swift` (a 6-skill Gaussian 2PL model) and `ContinuousPlacementStore.swift` (a UserDefaults ledger).

**Size.** 834 lines of product code, 421 of tests.

**Regression.** These learners never get `hasCompletedAssessment`, so they stay "unplaced" everywhere:
- ListenView's "Easiest first until you're placed"
- Home and Profile
- `CloudSync.holdsNoLearnerActivity`

**Missing pieces.**
- The estimate and the starting point have no product callers.
- There is no sync, so a reinstall asks the question again.

**Rule issues.** About 25 magic numbers in the estimator and store. One force-unwrap in `Gaussian.belief`.

**Test results.** Harness passed: 1657 tests in 124 suites, 0 warnings. Lints are clean.

### script-teaching (216b409, +3 over s05) — **needs-work**

**What it adds.** A Korean and Russian script course: engine, progress, a Feed slot every 3 videos, an A1 gate, and a SwiftUI Learn panel and trace pad.

**Not mounted.**
- The mounts for FeedView, LearnView and OkiriApp exist only in `docs/evidence/script-teaching-native.patch` (1229 lines of patches in docs).
- `scriptTeachingCard` and `scriptTeachingMilestone` are never set.

**Live regression.** `AppStore.scriptTeachingMilestoneMet` returns false for `.hangul` and `.cyrillic` when the hook is nil, so every ko/ru learner is capped at A1.

**Rule issues.**
- The `#if DEBUG` fixture sits in the app target. It holds Korean and Russian words, a sentence and stroke medians, with source "Okiri authored test fixture" and no citation.
- `foundation_lint` fails on `ScriptTeachingUI.swift`.
- An `@Observable` service class with AVFoundation lives in the view file.
- Hard-coded `"ko"` and `"ru"`.
- Magic numbers, including `clips < 2`, which disagrees with `Tuning.feedScriptTeachingEvery = 3`.

**Test results.** Harness passed: 1664 tests in 123 suites, 0 warnings.

**Conflicts.** With script-language-runtime: `AppStore.swift` (trivial: both add stored properties).

### script-language-runtime (12abfc5, +3 over s05) — **needs-work (small)**

**What it adds.**
- **Backend:** a `reviewedScript` operation on `/lessons` that serves an exact cue analysis from `active_target_packs.json`. That file is empty, so every request returns `inactive_pack`.
- **iOS:** reviewed-cue selection and capture tied to the cue's identity, wired into Reader, Watch and typed grading.
- **Tools:** a pack importer, 956 lines of Python with no tests.
- Commit 12abfc5 is docs only.

**Rule violations.**
- **Closure ternaries in views:** `onTermTap: selection == nil ? {…} : nil` at `ios/Okiri/Views/ContentScreens.swift:1304` and `ios/Okiri/Views/WatchPlayerView.swift:1378` (verified).
- **`foundation_lint` fails:** `ReviewedScriptParagraph.swift` is missing `import Foundation`.
- **Magic number:** `timeout: 8`.

**Target-language text.** Clean: the strings are only in tests and docs.

**Test results.**
- Harness passed: 1655 tests, 0 warnings.
- Deno `--no-check`: 660 passed. The node shim also passed 660.
- `deno check lessons/index.ts lesson_starter/index.ts` is clean.
- `sync_feed_fixtures.py --check` exits 1 here (`source-text-span-v1.json` exists only in the iOS copy). It also exits 1 on s05, so this predates the branch.

**Conflicts.** With content-intake (the s06 lineage): `_shared/captions.ts`, `starter_transforms.ts`, `target_pack.ts`, `lessons/index.ts`, `backend/tools/target-pack/manifest.py`.

### voice-provider (c53675d, +1 over s03) — **needs-work + owner decision**

**Copied code.** 13 files are byte-identical to s04, including `speak_assist.ts`, `speak_contract.ts`, `SpeakSession`, `ProxyClient`, `Tuning.swift` and their tests.

**New code.**
- `ios/Okiri/Services/DeepgramStreamingClient.swift`: a direct device-to-`wss://api.deepgram.com` socket using nova-3, with `mip_opt_out=true`.
- `VoiceProxyTransport` and `TalkScopedProxy`.
- An `aiConsentGate` on tts-proxy.
- `ios/tools/voice-provider/qualify.sh` and a loopback harness.
- The edge function `speak-assist` (OpenRouter; `verify_jwt=false` with its own user check). It is not deployed.

**Unreachable.** It has no callers and no grant-issuer function.

**Rule issues.**
- Deepgram is missing from `docs/legal/privacy-policy.md` §3.6 (verified: no Deepgram mention in `docs/legal`).
- The Deepgram path has no Kids gate.
- Magic numbers in TS and Swift.
- Ungrammatical invented French in the `loopback.py` fixture ("Hier je vais au…").

**Test results.**
- Harness: 1669 tests, 1 failure: `SpeakHintSchedulerTests.swift:148`, which uses a 2 s wall-clock deadline. It is likely flaky under load.
- `qualify.sh`: 118 tests passed; turn-end to audio p50 is 94 ms.
- Deno `--no-check`: 656 passed.

### content-intake (5a8795b, +1 over s06) — **merge-ready as reference after 1 fix**

**What it adds.** Docs and tooling only, in 12 files under `backend/tools/content-intake/`:
- READMEs
- three read-only Node scripts
- evidence JSON for the CC BY 3.0 story-7292 editions in French and Amharic
- a 918-line inventory snapshot

Nothing is activated, and nothing changes in iOS or the product backend.

**Test results.**
- The inventory script reports `SNAPSHOT-MATCH`.
- The replay exits 0.
- `import_pack.py` dry-run reports `status: valid`.

**Fix needed.** `video/fr-gdajFlDZ3B4.json` lists `caption_overlay` and `annotation` as future rights to obtain for a YouTube video. Store mode forbids these, so they should be marked as barred.

### okiri-website-redesign (3bdd60f, +2 on main) — **needs-work**

**What it adds.**
- A new homepage.
- Five pages in `web/product.mjs`: how-it-works, features, languages, demo and faq.
- Two `<details>` sample lessons, in Spanish and French.
- `web/static/market-lesson.webp`.

**Test results.**
- `node web/test.mjs`: 8/8 pass (main: 7/7).
- The `--landing` build writes 7 pages.
- Playwright at 1280 px and 390 px: no console errors and no overflow.

**Issues.**
- **Unreviewed text:** the Spanish and French lines and grammar notes have no source or review.
- **Hero image:** photorealistic, apparently AI-generated, with no provenance. It is captioned as if it were real native-speaker footage.
- **Language mismatch:** Spanish leads the homepage although only French is wired.
- **Missing caveat:** the "AI can make mistakes" line is gone from the homepage.
- **Regressions from main's 0abc9c2:**
  - The landing header's `mailto:` Support link is gone (`build.mjs:233` now always uses `productNav`).
  - The full-build header no longer links Privacy and Terms.
- **Layout bugs:** the hero popover overlaps text, and at 390 px the "?" is clipped.
- **Missing pages:** there are no `/kids` or `/teacher` pages.

### Cross-branch trial merges (scratch worktree from origin/main, all aborted)

**Each branch alone on origin/main.** All 8 merge cleanly.

**Merged in sequence.** Order: content-intake, continuous-placement, voice-provider, script-language-runtime, script-teaching, adaptive-material, learning-loop, beginner-feed. Results:

| Branch | Conflicts in the sequential merge |
|---|---|
| voice-provider | `engine-files.txt` |
| script-language-runtime | 5 backend files (s06 vs s05 lineage), `AppStore.swift`, `LessonViewModel.swift`, `engine-files.txt` |
| script-teaching | `AppStore.swift`, `LessonViewModel.swift`, `engine-files.txt` |
| adaptive-material | `AppStore.swift` |
| learning-loop | `SpeakAnalysisParser.swift`, `SpeakEvidence.swift`, `AppStore.swift`, `engine-files.txt` |
| beginner-feed | `AppStore.swift` |

**Pairs within a stack.**

| Merge | Conflicts |
|---|---|
| learning-loop + adaptive-material | `FeedModel.swift` |
| + beginner-feed | clean |
| script-language-runtime + script-teaching | `AppStore.swift` |
| learning-loop + voice-provider | `SpeakAssistClient.swift`, `SpeakChunkedCapture.swift`, `engine-files.txt` |

**Summary.** `ios/Okiri/State/AppStore.swift` and `ios/tools/linuxbuild/engine-files.txt` are the hot spots.

**Migrations.** No migrations anywhere in this area; the latest is still `0035_privacy_retention.sql`. The only new edge function is `speak-assist` (voice-provider, duplicated from s04).

## 3. Launch blockers (from this area), most severe first

1. **Do not merge the voice-provider Deepgram path as-is.** It brings an undisclosed third-party voice processor with no Kids gate, against the policy and `kid-safe-voice-stack.md`. Merging it would make the privacy labels and policy inaccurate.
2. **Do not merge script-teaching without fixing the A1 cap.** As soon as a ko or ru target ships, every Korean and Russian learner is stuck at A1.
3. **Do not merge continuous-placement without fixing the unplaced state.** The primary onboarding option, "figure it out", would leave learners permanently unplaced.
4. **The s02 parent has 5 failing harness tests.** beginner-feed, learning-loop and adaptive-material inherit them, so all three are blocked until s02 is fixed (codex-learner-0812 area).
5. **The website hero image and the unreviewed Spanish and French copy** are an honesty and content-rule risk if deployed to okiri.app. There is also an App Store review risk if the marketing URL shows it.
6. **No non-Latin script support is launch-ready.** The 8 script languages (ja, ko, zh, ar, hi, ru, el, am) have no approved pack, analyzer, readings, IME qualification, fonts or RTL on any branch. ko and ru get grading and a course skeleton only.

## 4. Owner decisions needed

1. **Deepgram:** allow it as an adult-only Talk transcription provider (with policy and label updates), or keep it out? The launch rules name ElevenLabs.
2. **beginner-feed:** accept that its experimental feed scorer is dropped from product, keeping the research docs on a side branch? Recommended: yes.
3. **Website hero:** use Spanish, which is not in the app, or French? Keep the photorealistic image (provenance unknown) or replace it with a licensed photo or illustration?
4. **Script course:** is a Korean and Russian script course in launch scope? If so, someone must supply reviewed packs and audio with citations. Codex used an uncited fixture.
5. **Content-intake:** OK to keep evidence-only tooling (918-line snapshots, record docs) in the main repo, or move it to a docs or research branch?

## 5. Recommended work

| # | Title | Detail | Hours | Depends on | Files / dirs |
|---|---|---|---|---|---|
| 1 | script-language-runtime fixes | Remove the two closure ternaries (`ContentScreens.swift:1304`, `WatchPlayerView.swift:1378`). Add `import Foundation` to `ReviewedScriptParagraph.swift`. Move `timeout: 8` to Tuning. Add pytest for `backend/tools/target-pack`. Re-run the harness, `foundation_lint` and Deno. | 3–4 | s05 merged | `ios/Okiri/Views/`, `ios/Okiri/Services/ReviewedSourceAnalysis.swift`, `backend/tools/target-pack/` |
| 2 | script-teaching fixes | Treat the A1 gate as met when no reviewed pack or hook is set. Move the fixture to `OkiriTests` or cite its sources. Constants to Tuning. Fix `foundation_lint`. Move `ScriptTeachingPresentation` out of the view file. Apply the mount patch from `docs/evidence` and compile it on Rork. | 6–10 | #1, s05 | `ios/Okiri/Services/ScriptTeaching*`, `ios/Okiri/Views/`, `ios/Okiri/State/AppStore.swift` |
| 3 | continuous-placement fixes | Commit the starting point into the placement and level record, or keep the declared-beginner placement until the estimate commits. Wire one consumer (feed level or Home). Sync through CloudSync. Move about 25 constants to Tuning. Remove the force-unwrap. | 4–6 | s01 merged | `ios/Okiri/Services/ContinuousPlacement*`, `AppStore.swift`, `PlacementChoiceView`, `CloudSync` |
| 4 | learning-loop rebase | Rebuild onto merged s01, s04 and s07, dropping the 20 copied files. Keep the ~800 new lines and the tests. Ship it with the s04 `speak-analyze` and `speak-assist`. Mount it in SpeakView and the capture flow. | 6–10 | s01, s02, s04, s07 merged | `ios/Okiri/Services/Speak*`, `FeedProving`, `ConceptTargets`, `AppStore.swift` |
| 5 | adaptive-material fixes | Move 5 constants to Tuning. Replace the invented French in the tests with placeholder tokens. Do an iOS compile check of the FeedView, FeedCards and ContentScreens edits. Restore the old behaviour for non-prepared articles. Resolve the `FeedModel.swift` conflict with #4. | 2–3 | s02 fixed | `ios/Okiri/Services/AdaptiveMaterial.swift`, `FeedModel.swift`, `ios/OkiriTests/AdaptiveMaterialTests.swift` |
| 6 | voice-provider split | Rebase onto s04, dropping the 13 duplicates. Put Deepgram behind a debug or qualification flag with a hard Kids exclusion, pending decision 1. Move constants to Tuning and `config.ts`. Make the `SpeakHintSchedulerTests` deadline independent of wall-clock time. Fix the fixture French. | 6–8 | s03, s04, owner decision 1 | `ios/Okiri/Services/Deepgram*`, `VoiceProxyTransport`, `backend/supabase/functions/tts-proxy`, `speak-assist`, `docs/legal/` |
| 7 | beginner-feed: research only | Move the docs, simulator and evaluator to a research branch. Do not merge `BeginnerCoverageEvidence.swift` or the FeedModel hooks. If they are kept anyway: Tuning constants and replace the `"fr"` literals (language_lint). | 0.5–1 | decision 2 | `ios/Okiri/Services/BeginnerCoverageEvidence.swift`, `FeedModel.swift`, `docs/beginner-feed-*` |
| 8 | content-intake store-mode fix | Mark `caption_overlay` and `annotation` as barred for YouTube in `video/fr-gdajFlDZ3B4.json`, then merge with s06. | 0.5 | s06 | `backend/tools/content-intake/` |
| 9 | Website fixes | Get two language reviews of the sample lines, or swap them for reviewed French pipeline lines. Use a no-break space before "?". Replace or credit the hero image. Restore the homepage AI caveat and the landing `mailto:` Support link. Fix the popover position and the 390 px clipping. Add tests for mailto and `no-transform`. Then build `/kids` and `/teacher` (separate task). | 1.5–2.5 (+ /kids, /teacher pages) | decision 3 | `web/build.mjs`, `web/product.mjs`, `web/static/`, `web/test.mjs` |
| 10 | Integrator for this area | After the parents merge, merge in this order: content-intake, continuous-placement, script-language-runtime, script-teaching, adaptive-material, beginner-feed (docs only), learning-loop, voice-provider. Expect conflicts in `AppStore.swift`, `engine-files.txt` and `FeedModel.swift`. Run the harness after each batch. | 3–4 | 1–8 | as above |

**Parallelism.**
- #1, #3, #8 and #9 can start now, in parallel.
- #2 and #5 can start in parallel, but #2's merge must follow #1's.
- #4 and #6 wait for s04 and s07 to land.

**Not verified.**
- Native iOS compile of any SwiftUI view change, and simulator or device behaviour.
- The native patches in `docs/evidence`.
- Live Deepgram, OpenRouter or ElevenLabs behaviour.
- Native correctness of the web copy.
- The image licence.
- The 33-pair sealed holdout for beginner-feed.
