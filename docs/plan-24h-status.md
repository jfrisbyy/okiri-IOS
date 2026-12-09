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
  Full checks running.

## Session 3 (script line + salvage) — posted on `claude/p24-script-line`

- 2026-12-09 · session 3 started; built both lines on a local hub replica, then moved them onto
  `claude/p24-integrate` (28489c7, hub + session 4 B1). voice-provider not salvaged (owner decision).
- **s05 line** (`claude/p24-script-line`): script-language-runtime + script-teaching squashed onto the hub
  (16 files / 73 hunks). Backend: the s05 side was a superset of the hub's target_pack/captions/starter_transforms/
  lessons/manifest.py; `deno task check` is clean, no `TargetAdmissionProfile` clash remains.
  Fixes on top of Codex:
  - ko/ru learners no longer capped at A1 (gate open when no reviewed pack host; tests for ko and ru).
  - Declared beginners need no placement pack (`applyPlacement`): any offered target can start at A1.
    Before, every non-fr target was stuck at the placement choice.
  - No closure ternaries (GlossSheet, WordCaptureSheet → `termTapAction`); `import Foundation` ×2;
    duplicate `selectableTranscript` removed; `resetAllState` keeps the host's contextual save policy.
  - Views read the target label from `currentTargetLanguage.displayName` (LanguagePair holds `targetCode`).
  - Hub tests that switch to synthetic targets opt in with `allowsSyntheticLanguages: true` (tests only).
  - Script teaching: uncited ko/ru fixture moved to the test target; constants in Tuning (script card every
    `feedScriptTeachingEvery` = 3 clips, was 2); no "ko"/"ru" literals; AVFoundation player and the
    presentation model moved out of the view file.
  - target-pack: 85 pytest cases for import_pack.py/manifest.py; reviewed-script timeout in Tuning.
- Not mounted (unchanged from Codex): the script-teaching UI and Learn panel have no host; `active_target_packs.json`
  is empty, so `/lessons` `reviewedScript` returns `inactive_pack`. Dormant until a reviewed ko/ru pack exists.

HANDOVER claude/p24-script-line @ e8758ec (+ this status commit): s05 line on the hub (+ session 4 B1), checks run:
iOS harness full run 1844 tests, 7 timing failures under CPU load (SmartSearch/SpeakJournal/hint scheduler/
classroom social) which pass 83/83 when run alone; filtered ScriptTeaching|Feed|LessonLibrary|TargetAdmission|
Placement 351/351 after the last fixes; `deno task check` clean; deno --no-check 812/0; pytest target-pack 85/0;
lints clean; fixtures in step; union_registries --check clean. Not verified: Xcode compile of SwiftUI views.
- Salvage handover is on `claude/p24-salvage-hub` (not `claude/p24-salvage`, superseded).
