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

## Session 3 — salvage pack, posted on `claude/p24-salvage-hub`

- **Land `claude/p24-salvage-hub`, not `claude/p24-salvage`.** The older `claude/p24-salvage` sits on a local hub
  replica and is superseded; this branch is the same four commits rebuilt on `claude/p24-integrate` @ 28489c7
  (hub + session 4 B1). voice-provider/Deepgram not salvaged (owner decision).
- **continuous-placement `95bcbe0`** + fix: "Let Okiri figure it out" now places the learner as a declared beginner
  (Foundation at A1, `hasCompletedAssessment`), so Home/Profile/ListenView/CloudSync see a placed learner. The
  continuous estimator runs on top; its first committed starting point only raises the level (D8). A taken test
  discards the ledger. ~38 constants into Tuning; force-unwrap removed. Open: the ledger is device-local (no
  CloudSync), so a reinstall restarts the estimate (not the placement).
- **s08 family/Kids half by path**: functions/family, _shared/family_*, 3 tests, tools/family-local-check, 5 school
  pg-checks + fixtures, privacy_check school-retention block, docs/school-workspace-authorization.md.
  New `family/index.ts` fails closed (503 family_not_configured) until session 6 wires the Main/Kids store adapters
  (owner decision K1); `[functions.family]` + deno check entry added. Deploying it changes nothing for users.

HANDOVER claude/p24-salvage-hub @ 35f94af (+ this status commit): continuous-placement + s08 family half on the hub.
Checks: iOS harness full 1815 tests, 2 failures (SmartSearch accountSwitch…/rapidSearch…, hub timing-flaky; 70/70
alone with ContinuousPlacement); `deno task check` clean; deno --no-check 824/0; run_privacy_check.sh OK;
family-local-check/run.sh PASS (GoTrue + two Postgres stores); lints clean; fixtures in step; union_registries --check clean.
