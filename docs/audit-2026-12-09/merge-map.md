# Merge map: 26 Codex branches + `claude/okiri-ios-handoff-f2gnkx` → main

Audit date 9 Dec 2026 · area key `merge-map` · read-only (trial merges ran only in a throwaway worktree, `/home/user/wt-merge`)
origin/main = `a3355e0`. Codex 8 Dec branches and most 9 Dec branches fork from `d6bf5f4` (main~2; main has since added `0abc9c2` / `a3355e0`, web-only).

## 1. Summary

The 27 branches are not 27 independent pieces of work. They form **five lineages**. The most important is a **"native hub"**: `native-ui`, `live-class-projector` and `classroom-social` all sit on a shared 9-commit base (`a3355e0..76ed969`). That base is a **squash-integration** of s01, s03, s04, s06, s07 and s12, made at 09:09–09:44, after every s-branch tip (07:32–07:44). On top of it, `school-services` (which contains s10 and re-implements s11) is merged into both school branches.

Every branch merges onto main cleanly **on its own**. Combining them is a different story: **77 of 190 branch pairs conflict**.

- If all 21 leaf branches are merged naively, hub first, there are 130 conflicted files.
- If the superseded originals are dropped, about 57 conflicted files remain.
- The hub itself (native-ui → live-class-projector → classroom-social) has **4 conflicted files**, all mechanical. I resolved them by union.

My recommendation:

1. Merge the hub first.
2. **Drop 8 branches outright**, all fully superseded: s01, s03, s04, s07, s10, s11, s12, school-services. Salvage the small leftovers listed below.
3. Merge three pre-combined "lines" onto the hub in sequence: the s02 feed line, the s05 script line, and the voice tail.

No migration-number clash reaches production: production is at 0035. One duplicate **does** exist between branches. `0058_native_classroom_directory.sql` (native-ui, live-class-projector) and `0059_native_classroom_directory.sql` (classroom-social) are byte-identical. Git folds them into 0059 as a rename, but two pg-check scripts still reference 0058.

The scan found no duplicate Swift types and no conflicting Tuning or config values. The edge-function registries (`config.toml`, the one-line `deno.json` check task, `engine-files.txt`) conflict on almost every merge but are always a union. The hub candidate passes all backend tests when run without type-checking: 804 passed. The type-check errors it does have also appear on main and come from the Deno version. It has 8 iOS test failures, all timed-out waits in new tests that pass when run alone. It also has 4 Foundation-lint violations and 3 fixtures missing from the backend copy, all small fixes.

## 2. Items

### 2a. Lineage and containment

`A ⊂ B` means A is an ancestor of B (`git merge-base --is-ancestor`). "Squashed into hub" means the content was re-committed into native base `76ed969`, so the history is not shared.

| Lineage | Branches (tip) | Base | Notes |
|---|---|---|---|
| **Hub** | native base `d320553..76ed969` (9 commits) → `native-ui` 49922b2 (+6) | a3355e0 | `d320553` = squash of s01 (tree differs from s01 tip only in `SpeakAnalysisParser.swift` and main's `web/build.mjs`). `a7a8eeb` (238 files) and `9d8c9af` (51 files) squash s03, s04, s06, s07 and s12 plus the iOS parts of s08 and s10. |
| | `live-class-projector` 5e7d910 = merge(`school-services`, 76ed969) `e73ed1e` + 22 | a3355e0 | Contains school-services and s10. |
| | `classroom-social` 69e0528 = merge(`school-services`, 76ed969) `53903a3` + 7 | a3355e0 | Contains school-services and s10. Shares 50 commits with live-class-projector (the base plus school-services) but **not** each other's tip work. |
| School | `s10` ⊂ `school-services` 10a952a ⊂ live-class-projector, classroom-social | d6bf5f4 | `school-services` `f97b8dc` re-implements s11 (35 of 48 files byte-identical) and copies 6 s08 files. |
| s02 feed line | `s02` ⊂ `beginner-feed`, `learning-loop`, `adaptive-material` | d6bf5f4 | 42 shared commits, three divergent tips. |
| s05 script line | `s05` ⊂ `script-teaching`, `script-language-runtime` | d6bf5f4 | 28 shared commits. |
| Children of squashed branches | `s01` ⊂ `continuous-placement`; `s03` ⊂ `voice-provider`; `s06` ⊂ `content-intake` | d6bf5f4 | Each child adds one commit made *after* the squash (95bcbe0, c53675d, 5a8795b). That commit is **not** in the hub. |
| Independent | s00, s08, s09, s11, website-redesign, handoff | d6bf5f4 / a3355e0 | s00 is CI plumbing for s12's typed-search (`.github/workflows/ios-simulator.yml` plus the `[functions.typed-search]` section). The hub already has that section. |

There are no cherry-picks between branches (checked by patch-id). The only shared patch-ids belong to 3 empty commits on the s02 line: `05b669b`, `0e52e43` and `909552d`, "Record … verification".

**Commits that only touch docs ("Record … evidence").** Not working code; harmless to merge, but don't count them as features:

- 5e7d910, 5265702, 12abfc5, e8c6080, 10a952a, 7009378, 61cef41, fb7bb0e, 3dec1c6, 94d6d65, 0615000, d06e6bd
- empty: 05b669b, 0e52e43, 909552d

Each 9 Dec tip ends with one of these.

### 2b. Pairwise file-overlap matrix

Shared changed files (vs merge-base with main), for all 27 refs:

```
             s00 s01 s02 s03 s04 s05 s06 s07 s08 s09 s10 s11 s12 lcp  cs  ss  nui  bf  ll  am  cp  st  slr  vp  ci  web hnd
files         3  24  55  37  70  49  38  22  39  12  60  48  37 408 407 122 276  70  96  64  30  64  79  70  50   5   2
native-ui     1  24  11  37  70  16  38  22  13   0  13   2  37 276 275  20   -  12  45  15  25  18  32  56  38   0   0
live-class    1  24  11  37  70  16  38  22  13   0  60  47  37   - 377 122 276  12  45  15  25  18  32  56  38   0   0
school-svc    1   0   0   1   3   1   0   1  10   0  60  47   0 122 122   -  20   1   1   1   1   1   1   2   0   0   0
beginner-fd   0   1  55   2   2   3   0   2   1   0   1   0   2  12  12   1  12   -  56  56   2   5   7   2   0   0   0
learning-lp   0   9  55   3  22   6   1   6   1   0   1   0   2  45  45   1  45  56   -  57  10   9  12  13   1   0   0
adaptive      0   1  55   2   3   4   0   3   1   0   1   0   2  15  15   1  15  56  57   -   2   6  10   2   0   0   0
script-tch    0   2   4   1   3  49   2   5   1   0   1   0   0  18  18   1  18   5   9   6   3   -  48   3   2   0   0
script-rt     0   2   6   1   3  48  12  10   1   0   1   0   1  32  32   1  32   7  12  10   3  48   -   2  12   0   0
voice-prov    1   0   1  37  26   2   1   1   2   0   2   1   2  56  56   2  56   2  13   2   1   3   2   -   1   0   0
```

The full 27×27 matrix is reproducible with the script in §5 (R0). s09, website-redesign and handoff overlap with **nothing**.

### 2c. Trial merges

Each branch alone onto origin/main: **27 of 27 clean** (`git merge --no-commit --no-ff`, aborted after each).

Pairwise, with leaf A merged and then leaf B: **77 of 190 pairs conflict**. Hot files:

- `ios/Okiri/State/AppStore.swift`
- `ios/tools/linuxbuild/engine-files.txt`
- `FeedModel.swift`
- `Gloss.swift`
- `MediaSupport.swift`
- `SpeakChunkedCapture.swift`
- `backend/supabase/config.toml`
- `functions/deno.json`
- `tests/user_data_registry_test.ts`

The full list is in scratch `pairwise.txt`.

Sequential orders. On each conflict the run kept the integrated side so it could continue, so these are counts of conflicted files, not a buildable tree.

| Order | Conflicted files |
|---|---|
| A. Independents → hub → all 18 originals and lines | 130 |
| B. All originals and lines first → hub last | 119, of which 72 come at the hub merges |
| **C. Independents → hub → s02 line → s05 line → s07** (originals dropped) | **57** |

**Hub, built for real** (`tHUBr`): s09, s00, website-redesign, handoff, native-ui, live-class-projector and classroom-social. It has 4 conflicts, all resolved by union in a few minutes:

- `config.toml`: keep both `[functions.live-class]` and `[functions.class-social]`, plus typed-search.
- `deno.json`: add `class-social/index.ts` to the check line.
- `user_data_registry_test.ts`: the two sides are the same expression with the operands in a different order.
- `AppHomeView.swift`: keep both `.id(ClassroomSocialOrigin…)` and the `LiveClassInvitation` inset, and both the "Teach live" and "Verify staff access" menu actions.

**Lines onto the resolved hub**, each pre-combined among its own branches first. Hunk counts come from conflict markers:

| Merge onto hub | Pre-combine conflicts | Files | Hunks | Conflict lines | Worst files |
|---|---|---|---|---|---|
| s02 line (beginner-feed + adaptive + learning-loop) | 1 (`FeedModel.swift`) | 17 | 112 | 1385 | FeedModel 37, FeedView 17, SpeakJournal 13, SpeakEvidence 10, AppStore 8 |
| s05 line (script-teaching + script-language-runtime) | 1 (`AppStore.swift`) | 16 | 73 | 1129 | MediaSupport 11, WatchPlayerView 9, AppStore 9, ContentScreens 8, `_shared/captions.ts` 5, plus `target_pack.ts` / `starter_transforms.ts` / `lessons/index.ts` / `manifest.py` |
| voice-provider + s04 | 6 | 25 | 67 | 932 | VoiceRecorder 15, SpeakView 12, SpeakChunkedCapture 5 |
| s08 + s11 | 2 | 31 | 216 | 3083 | `_shared/class_discussion.ts` 32, `class-export-check/journey.ts` 29 |
| continuous-placement | – | 3 | 6 | 142 | AppStore, AssessmentService, engine-files |
| content-intake | – | 1 | 1 | 9 | FoundationContentLoader |
| s07 | – | 12 | 28 | 290 | DeckView 7 |
| s12 | – | 5 | 34 | 366 | SourcePageView 29 |

The last four rows show what happens if the originals are *not* dropped. Merging only the missing commit or files instead (§5) leaves voice-provider, s08, continuous-placement and content-intake with very few conflicts.

### 2d. Migrations, functions, types

**Migrations added on branches (production has through 0035; verified read-only with the Supabase MCP `list_migrations`):**

- **0036–0057:** the same blob on every branch that has the file. No content clashes.
  - 0036_source_catalogue_paging
  - 0048_school_organizations, 0049_classrooms, 0050_school_roster, 0051_classroom_assignments_activity
  - 0052_class_discussion
  - 0056_classroom_join_codes, 0057_classroom_gradebook_delegation
- **0058 collision:**
  - `0058_classroom_join_enrollment` is on school-services, live-class-projector and classroom-social.
  - `0058_native_classroom_directory` (blob 085c87f) is on native-ui and live-class-projector.
  - classroom-social renamed the same blob to `0059_native_classroom_directory`.
  - After merging all three, git applies the rename and the tree has 0058_classroom_join_enrollment plus 0059_native_classroom_directory. That's correct, but these still apply `0058_native_classroom_directory` and must be updated to 0059:
    - `backend/tools/pg-check/run_combined_school_versions_check.sh:25`
    - `backend/tools/pg-check/run_native_classroom_directory_check.sh:18`
    - `docs/live-class-verification.md:12`
- **Single-branch migrations:** 0060_class_discussion_controls, 0062_class_social, 0066_school_staff_workspace_directory and 0068_class_media_review (classroom-social); 0061_live_class (live-class-projector).
- **Gaps:** 0037–0047, 0053–0055, 0063–0065 and 0067 are unused and no branch reserves them. Harmless, because migrations apply in name order.

**Edge functions.**

- New functions:
  - `class-discussion`, `class-export`, `class-media`, `class-moderation`: s11 / school-services
  - `classroom-join`, `classroom-progress`: s10
  - `school-scope`: s08
  - `speak-assist`, `speak-analyze`: s04
  - `typed-search`: s12
  - `live-class`: live-class-projector
  - `class-social`: classroom-social
  - `family`: s08 only
- The scan found no function name used for two different things. Same-name directories with different content:
  - `class-export`: s11 vs school-services (s11's `progress.ts` adapter was deliberately replaced by the 0057 gradebook delegation).
  - `speak-assist/index.ts`: s04 vs voice-provider, one line.
- s08's `family` has **no** `config.toml` section and **no** `deno.json` check entry. Add both when salvaging it.
- **Production has none of the 12 new functions.** Each needs a deploy after merge.

**Swift types.** No duplicate top-level or nested type declarations across files.

The risk is in conflict resolution inside the same file. For example, Gloss.swift's `LibraryAccess` / `ReviewedSense` / `ReviewedCaptureGloss` is edited by s07, learning-loop, the hub and script-language-runtime. "Keep both sides" there produces an "invalid redeclaration" error, so pick one side per type.

The Xcode project uses `PBXFileSystemSynchronizedRootGroup` (objectVersion 77), so new files compile automatically and leftover duplicate files would too. Only classroom-social edits `project.pbxproj`: it adds `OKIRI_SCHOOL_WORKSPACES` to the app and test configs. s10, school-services, live-class-projector and native-ui use that flag but don't define it.

**Constants.** The Tuning.swift and config.ts values that appear on more than one branch are identical: `speakAssistFunction`, `CONFIG.speak.assist`, `CONFIG.llm.*.speakAnalyze`.

There is one structural clash. s05 and script-teaching add `TargetAdmissionProfile` / `TargetSurface` / `SurfaceEvidence` to config.ts. script-language-runtime removes them in favour of `target_pack.ts`, the same file s06 and the hub add, but with a different design. After the s05-line merge, re-run `deno task check` on `_shared/languages.ts`.

**engine-files.txt.** 17 branches edit it, always by appending. It is unsorted, and order doesn't matter because `run.sh` copies files by basename. Union and de-duplicate by path, ignoring trailing `# comments`: learning-loop adds 9 Speak* paths without comments, so a raw union would list them twice.

### 2e. Per-branch merge verdicts

These verdicts cover merge mechanics only. Code-quality verdicts come from the codex-* audit reports and override these.

| Branch | Status | Evidence | Conflicts / dependencies |
|---|---|---|---|
| s00 | merge-ready (mechanically) | 3 files, CI plus the config section; clean onto main and onto the hub | The CI pins S12; check the workflow still points at a valid ref after s12 is dropped |
| s01 | **reject: superseded** | Hub `d320553` is a full squash; 0 lines missing | – |
| s02 | absorbed into its children | ⊂ beginner-feed / learning-loop / adaptive-material | – |
| s03 | **reject: superseded**, with one salvage | Hub has evolved Talk / Converse. Lost: Speak-tab `SpeechCaptureScope` wiring from `33792e4` (`SpeakView.swift`, `SpeakChunkedCapture.swift` per-chunk uploads / `canContinue`) | Owner decision D3 |
| s04 | **reject: superseded** | Hub `VoiceRecorder.swift` is a superset of s03 + s04; journal archive moved to `MyLearningView.swift` | – |
| s05 | absorbed into its children | ⊂ script-teaching / script-language-runtime | – |
| s06 | **reject: superseded**, with one salvage | Re-add test `qualifiedFoundationFilesKeepDuplicateConceptsAndProbeMissesInTheirTarget` (`3b40735`, `PlacementFlowTests.swift`) | – |
| s07 | **reject: superseded** | ≤4 small lines missing per file; hub is an evolution | If merged anyway: 12 files, 28 hunks |
| s08 | **needs-work: salvage by path** | Migrations, school-scope and iOS parts are already in the hub. Unique: family / Kids backend (`_shared/family_*.ts`, `functions/family/**`, 3 tests, `tools/family-local-check`), 5 school pg-checks, the `privacy_check.sql` school-retention block, `docs/school-workspace-authorization.md` | Path-limited checkout of those files (commits dd0218a, f47fa1e, 4fe9283, 8daeed9, 6f9dfc6, 8b4d52d, dcbf80b, e996693, 9da8c10, 0169aac, d6a8a6e); add the `family` config and deno entries; relevant to the Kids app |
| s09 | merge-ready (mechanically) | Kids service, 12 files, overlaps nothing | Pairs with the s08 family backend |
| s10 | **reject: superseded** | Ancestor of school-services | – |
| s11 | **reject: superseded** | Re-implemented in school-services `f97b8dc`, then extended by classroom-social; 216 conflict hunks if merged | – |
| s12 | **reject: superseded** | Hub has the restyled SourcePageView and typed-search; `0036` identical | – |
| native-ui | merge-ready (mechanically), batch 1 | Clean onto main; carries the squashed learner work | Base of everything |
| school-services | absorbed | ⊂ live-class-projector and classroom-social | – |
| live-class-projector | merge-ready (mechanically), batch 1 | Clean after native-ui | 0058 / 0059 script fix |
| classroom-social | merge-ready (mechanically), batch 1 | 4 union conflicts after live-class-projector; resolved in `tHUBr` | Adds `OKIRI_SCHOOL_WORKSPACES` to pbxproj |
| beginner-feed / adaptive-material / learning-loop | needs-work: pre-combine, then merge onto hub | Combine with 1 conflict, then 17 files / 112 hunks onto the hub | learning-loop also carries its own Speak journal / evidence versions that collide with the hub's squashed s04 |
| script-teaching / script-language-runtime | needs-work: pre-combine, then merge onto hub | Combine with 1 conflict, then 16 files / 73 hunks | `target_pack.ts` design clash with the hub (s06 lineage); config.ts structural clash |
| continuous-placement | needs-work: take commit `95bcbe0` only | New estimator / store / tests / doc; edits AppStore, LessonViewModel, PlacementChoiceView | 3 files / 6 hunks |
| voice-provider | needs-work: take `c53675d` minus the parts already in the hub | Missing from hub: DeepgramStreamingClient, FrenchVoiceCaptureBindings, TalkScopedProxy, VoiceProxyTransport, 3 test files, `ios/tools/voice-provider/`, `docs/french-voice-qualification.md`, small edits to SpeakAssistClient / ElevenLabsTTS / ConverseService / tts-proxy | Merging the whole branch gives 16 conflicted files |
| content-intake | merge-ready as a single commit | Take `5a8795b` (`backend/tools/content-intake/**`, 12 new files); no conflicts | – |
| website-redesign | merge-ready (mechanically) | `web/` only, 5 files, clean on top of main's `0abc9c2` | – |
| claude/okiri-ios-handoff-f2gnkx | merge-ready | 2 doc commits (deploy record, audit brief) | – |

**Hub tests.** Run on `tHUBr` @ 039a983 and on origin/main a3355e0, with Deno 2.9.9 installed from npm and the `swift:6.2-noble` Docker image.

| Check | Hub (`tHUBr`) | origin/main |
|---|---|---|
| `deno task test` / `deno task check` | FAIL: type check, 2 errors | FAIL: type check, 3 errors |
| `deno test --no-check` | **804 passed, 0 failed** | 652 passed, 0 failed |
| Node shim `run.mjs` | 803 passed, 0 failed | 652 passed, 0 failed |
| Node shim `smoke.mjs` | 35 ok, 1 FAIL | 35 ok, 1 FAIL (same test) |
| iOS `run.sh` | 1802 tests, **8 failed** in the full run; all pass when run alone | 1622 passed |
| `foundation_lint.py` | **FAIL: 4 files** | clean |
| `import_lint.py`, `language_lint.py`, `privacy_manifest_lint.py` | clean | clean |
| `sync_feed_fixtures.py --check` | **FAIL: 3 fixtures** | clean |

- **The type-check failure is not caused by the merge.** The same errors appear on main: TS2769 at `_shared/apple_auth.ts:81` and TS2345 at `tests/apple_auth_test.ts:76`, from the TypeScript 6 that ships in this Deno. The `smoke.mjs` failure (`ingest: allowance net of today's ledger`) is also on main.
- **iOS failures look like timing problems.** The 8 failures are timed-out waits in tests that main doesn't have:
  - `SmartSearchTests.swift`: 4 tests, including `rapidSearchAcrossTargetsRejectsLateResultsAndPriorActions`.
  - `SpeakJournalTests`: 2 tests, at line 432.
  - `SpeakHintSchedulerTests`: 2 tests, at line 148.

  Run on their own, those three suites gave 26 of 26 passing in 1.3 s. They still need tolerant waits before landing, because they fail in a normal full run.
- **Two problems the merge introduces:**
  - **Foundation lint:** `NativeClassroomReview.swift`, `NativeClassroomSocialActions.swift`, `NativeClassroomComposer.swift` and `NativeClassroomStaffVerification.swift` (in `ios/Okiri/Views/`, from classroom-social commit `3de708c`) are missing `import Foundation`.
  - **Fixture sync:** `discovery_matrix_v1.json`, `typed_catalogue_v1.json` (`a7a8eeb`) and `source-text-span-v1.json` (`9d8c9af`) exist in `ios/OkiriTests/Fixtures/` but not in `backend/supabase/functions/tests/fixtures`.

  Both are fixes of about 15 minutes each, and belong in R2.
- **Not covered:** iOS views, audio and sign-in code, which the Linux test run doesn't compile.

## 3. Launch blockers (merge-related, most severe first)

1. **No integrated tree exists.** All feature work (Kids, schools, live class, native UI, learning loop) is spread over branches that conflict with each other, and the learner lines need about 1,000–1,400 conflict lines each resolved by hand in the hottest files (`AppStore.swift`, `FeedModel.swift`, Speak*). Until the hub plus the two lines are integrated and green, nothing new can ship or be deployed.
2. **Duplicate implementations land silently if superseded branches are merged "for completeness".** Merging s03, s04, s07, s11 or s12 on top of the hub reintroduces older versions of the same files. That gives 12–29 conflicts each and real risk of regressions or redeclarations.
3. **Migration 0058 / 0059 duplicate.** The same SQL lives under two numbers across branches. The pg-check scripts still reference 0058_native. If someone deploys from live-class-projector and later from classroom-social, the directory migration runs twice under two version numbers. Deploy only from the merged tree.
4. **12 new edge functions and migrations 0036–0068 are not in production.** They need one ordered deploy after the merge. Production is at 0035, with 38 functions live including a leftover `tmp_lexicon_load`.
5. **s08's family / Kids consent backend exists on no 9 Dec branch.** If s08 is dropped wholesale, Kids parent consent and revocation are lost.

## 4. Owner decisions

- **D1. Trunk choice.** Accept the native hub (a Codex squash of s01, s03, s04, s06, s07 and s12) as the trunk and drop the originals. Recommended. The alternative is merging the originals first with real history, which costs about 72 extra hub conflicts.
- **D2. History.** Merge the hub with `--no-ff` to keep its history (recommended: it has meaningful commits), but **squash** the s02 and s05 lines. Each has 40–50 small commits, including empty and documentation-only "Record" commits.
- **D3. s03 Speak-tab capture scope.** Is the per-call `SpeechCaptureScope` on the Speak tab (from `33792e4`) still wanted, given the hub's `SpeakJournalScope` design? If yes, about 2 h to re-port.
- **D4. Which feed-line tips to keep.** beginner-feed, adaptive-material and learning-loop diverge from s02. Confirm all three are wanted (the codex-learning-0912 audit should say) before spending about 6 h resolving them.
- **D5. Voice provider (Deepgram).** voice-provider adds a Deepgram streaming client: a new vendor, with privacy-label and legal impact. Take it now or park it?

## 5. Recommended work

Integrators can work in parallel: **4 in phase 1** (separate branches, no shared files), then **serial** onto main in phase 2, because every line touches `AppStore.swift` and `FeedModel.swift`. Hours are AI-agent hours.

| # | Title | Detail | Hours | Depends on | Files / dirs |
|---|---|---|---|---|---|
| R0 | Integration branch and tooling | Create `integration/2026-12-10` from main. Add a `.gitattributes`-free union helper for `engine-files.txt` (de-duplicate by path), `deno.json` check line and `config.toml` sections. Re-run the overlap scripts. | 1 | – | `ios/tools/linuxbuild/engine-files.txt`, `backend/supabase/{config.toml,functions/deno.json}` |
| R1 | **Batch 0: independents** | Merge s09, s00, website-redesign and handoff. Zero conflicts (verified). | 0.5 | R0 | `backend/**` (kids), `.github/`, `web/`, `docs/` |
| R2 | **Batch 1: hub** (integrator A) | Merge native-ui → live-class-projector → classroom-social. Resolve the 4 union conflicts as in `tHUBr`. Fix the 0058→0059 references in the 2 pg-check scripts and the doc. Add `import Foundation` to the 4 `NativeClassroom*` views, copy the 3 fixtures to the backend fixtures directory, and make the 8 timing-sensitive tests (SmartSearch, SpeakJournal, SpeakHintScheduler) wait longer. Run deno tests, the linuxbuild harness, the lints and the pg-checks. | 4 | R1 | `ios/Okiri/Views/AppHomeView.swift`, `backend/tools/pg-check/*`, `docs/live-class-verification.md` |
| R3 | Phase 1 (parallel, integrator B): s02 line | On a side branch, merge beginner-feed + adaptive-material + learning-loop (1 conflict, FeedModel). Squash. Then merge or rebase onto R2: 17 files, 112 hunks. Keep the hub's Speak journal / evidence (the s04 lineage) and port learning-loop deltas onto it. | 7 | R2 for the second half | FeedModel, FeedView, FeedSourceService, FollowSync, AppStore, Gloss, CaptureBuilder, Speak* |
| R4 | Phase 1 (parallel, integrator C): s05 line | Combine script-teaching + script-language-runtime (1 conflict, AppStore). Squash. Onto the hub: 16 files, 73 hunks. Reconcile `_shared/target_pack.ts` / `starter_transforms.ts` / `captions.ts` / `lessons/index.ts` / `manifest.py` with the hub's s06 design, and the config.ts `TargetAdmissionProfile` removal. | 6 | R2 | MediaSupport, WatchPlayerView, ContentScreens, `backend/supabase/functions/_shared/*`, `backend/tools/target-pack/` |
| R5 | Phase 1 (parallel, integrator D): salvage pack | Onto the hub: cherry-pick `5a8795b` (content-intake), `95bcbe0` (continuous-placement: 3 files / 6 hunks), the hub-missing files of `c53675d` (voice-provider, if D5 = yes), path-checkout of s08's family backend, pg-checks, privacy block and doc (add `[functions.family]` and the deno entry), and the s06 lost test. | 5 | R2 | `backend/tools/content-intake/`, `ios/Okiri/Services/ContinuousPlacement*`, `ios/Okiri/Services/{Deepgram*,VoiceProxy*,TalkScopedProxy,FrenchVoiceCaptureBindings}.swift`, `backend/supabase/functions/{family,_shared/family_*}`, `backend/tools/{family-local-check,pg-check}` |
| R6 | Phase 2: serial landing | Land onto the integration branch in order R5 (smallest) → R4 → R3, running the full harness after each. Integration conflicts between R3, R4 and R5 are expected in AppStore and FeedModel. | 3 | R3, R4, R5 | as above |
| R7 | s03 Speak-tab scope re-port | Only if D3 = yes. | 2 | R6 | `SpeakView.swift`, `SpeakChunkedCapture.swift` |
| R8 | Ordered prod deploy plan | Migrations 0036 → 0068 in name order, then the 12 new functions; remove `tmp_lexicon_load`. Owner-approved; not part of this audit. | 1 (plan) | R6 | `docs/deploy-*.md` |
| R9 | Retire branches | After R6 is on main, mark the 8 superseded branches (s01, s03, s04, s07, s10, s11, s12, school-services) as superseded in `docs/session-state.md`. Don't delete them until the owner agrees. | 0.25 | R6 | docs |

Total is about 30 h of agent work. Wall-clock is about 12–14 h: R0–R2 (about 4.5 h) are serial, then R3, R4 and R5 run in parallel (about 7 h), then R6 (about 3 h).

**Reproduce.** Scratch scripts are in this session's scratchpad: `seq.sh` (sequential trials), `pairwise.txt`, `files/` (per-branch file lists), `migs.txt` and `dup/`. The commands are plain `git merge --no-commit --no-ff` from origin/main in a detached worktree. `tHUBr`, `tHUB`, `tL2`, `tL5`, `tLV` and `tLS` are local-only trial refs and were not pushed.
