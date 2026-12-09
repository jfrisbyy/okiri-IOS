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

---

## Session 2, the s02 feed line (`claude/p24-feed-line`)

Times are UTC, 9–10 Dec 2026. Newest last.

### Status lines

- **16:50** Started. Read the handoff, plan Revision 1, merge-map and codex-learning-0912. codex-learner-0812 is not published yet. Branch cut from `codex/okiri-20261208/s02` (afa50e6). The hub (`claude/p24-integrate`) does not exist yet, so the s02 fixes and the pre-combine run first.
- **17:00** s02's 5 failing tests diagnosed: all five build a `FeedModel` for a language the store is not on. Since b7394da, taste, asks, follows and the news mix are scoped to the active learner activation, so those writes were (correctly) skipped. The fix is in the tests and the simulator, not the product: a new `EngineFixtures.store(selecting:)` selects the language first. adaptive-material merged with the audit fixes; beginner-feed's research (docs, diagnostics, simulator support) taken without its product hooks.
- **17:35** WIP checkpoint (unverified): the line is merged onto the hub (`claude/p24-integrate` @ 31b1010). One activation token: s01's `LearnerActivation`; `feedActivationID` is its epoch. FeedModel 37 hunks, FeedView 17 hunks resolved (hub structure kept, s02's playback generation, player ownership, useful-frame impressions, reconnect, returns and adaptive material layered on). learning-loop's own changes ported onto the hub's Speak journal (its ~20 copied files dropped). Harness on the hub merge next.
