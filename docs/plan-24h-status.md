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
