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

### Handover

**What the branch is.** `claude/p24-feed-line` = `claude/p24-integrate` (hub) + one merge of the pre-combined s02 line + learning-loop's own changes ported onto the hub. Land it with a normal merge (it already contains the hub). Pre-hub history is kept (`930af3c` is the s02-line tip before the hub merge).

**Contents.**
- s02 (`afa50e6`) with its 5 failing harness tests fixed. Cause: since `b7394da` the feed only reads and writes taste, asks, follows and the news mix for the store's active target; the tests built a feed for a language the store was not on. Fix in the tests (`EngineFixtures.store(selecting:)`) and in the profiling gate's simulation (`SimRunConfig.selectsTarget`), not in the product.
- adaptive-material (`e75b77a`), with the audit fixes: 5 constants to Tuning, synthetic tokens instead of invented French in its tests, a non-prepared article opens as before.
- beginner-feed: research only (5 docs, the baseline and inventory diagnostics, generic simulator support). Its scorer hooks and paired evaluator stay on `codex/okiri-20261209/beginner-feed`, per its own "retain the shipping scorer" result.
- learning-loop (`e8c6080`): its ~20 byte-copies of s01/s04/s07 files are dropped; its own changes (≈400 lines over 14 files + 5 test files + 1 doc) are applied against the branch each file was copied from.
- codex-learner-0812 extras: the 128-byte id cap, the 1-day scoped-signal lifetime and the 60 s source-open lifetime moved to Tuning.

**Design decisions taken in the merge (please read before touching these files).**
1. **One activation token** (codex-learner-0812 blocker 1). s01's `LearnerActivation` is canonical. `AppStore.feedActivationID` is now computed (`learnerActivation.epoch`); account change, active-target change (any route) and `resetAllState` call `invalidateLearnerActivation()`. `FeedModel.activationID`/`isCurrentActivation` derive from the hub's `activation`.
2. **FeedModel**: the hub's `acceptsResults` (selection scope, deactivate) guards everything; s02's playback generation is layered on as `acceptsPlayback(g) = acceptsResults && g == playbackGeneration`. The hub's filtered-selection fetch (`fetchEligiblePages`, examined ids) and s02's failed-video memory and scoped return both live in `fetchPage`/`compose`. One `emptyInventoryMessage`: the hub's for a filtered selection, s02's for For You.
3. **FeedView**: hub structure kept (scroll-phase settling, dwell, position save/restore, Talk, practice advance). From s02: player ownership by generation (`claim`/`relinquish`), impressions only after a useful frame (`visibleItemID` + `measureImpression`; replaces the hub's `ImpressionActivation` task), missing-frame recovery, offline pause and reconnect, scoped return seek, prepared articles, the "Check unavailable" page.
4. **FollowStore** takes both the hub's `accountID` and s02's `allowsPersonalScope`.
5. **Speak journal**: learning-loop's booking origin is bound at close and archived. `SpeakJournalContext.activation` (hub) is never archived; an archived context is re-authorized by owner, target, consent and pack. `recordClosed(booking:)` is optional; without it the adapter books against the current store (the hub's path and tests).

**Not verified here.** SwiftUI views (FeedView, ContentScreens, FeedCards, AppHomeView) only pass `swiftc -parse`; they need a real iOS compile (Rork or the owner's Mac). The feed's playback behaviour needs a device check.

**Deploy note.** The `events` and `feed` edge functions change (s02: `slotPropensity` in the closed events catalog, the `x-okiri-feed-empty-reason` header, server re-filtering of official/discover/reverse extras). Production's closed catalog rejects `slotPropensity`, so **deploy `events` and `feed` before an iOS build with this line ships** (session 4).

**For session 5 (engine).** With the store really on the synthetic target, the fast simulation moves G12 (175 pack/word cards for `xx`, the gate counts every micro lesson as a "concept card") and G14 (32/572 content cards above comfort in ease-off windows, limit 5%). The gates were calibrated with the store on its default target; the sim keeps that by default (`selectsTarget: false`). Recalibrate, or decide whether word packs count as concept cards.

**Left open.** `LanguagePlumbingTests.swift:592` warns that `nonisolated` on an actor's synchronous init becomes an error in Swift 6 (test-only; not reproducible in isolation). `FeedHomeActions.scopedReturn` and the qualified impression/return callbacks have no producer in the hub's AppHomeView yet (dormant, as on s02). The adaptive-material resolver is `.unavailable` (dormant). learning-loop's journal → need → recall path has no mounted view (as on its branch).

**What a user would see (behaviour changes against the hub).**
1. **Switching language or account restarts For You cleanly.** The cached cards, taste, follows, news mix, comprehension estimate and players belong to one learner and one target; nothing from the previous language or account shows or is learned into the new one. The device feed cache is keyed by owner (account or guest record).
2. **An empty For You says why**: "There are no videos or stories available for this feed right now", or "temporarily unavailable, try again in a moment", instead of the generic settings hint.
3. **A video that fails, or shows no frame within `Tuning.feedFirstFrameMaxMilliseconds`, is skipped** to the next playable card, and that video does not come back in the same feed.
4. **Offline**: the current video pauses; when the connection returns, the card retries, the players reset, and an empty offline feed refreshes itself.
5. **"Seen" and impressions count only once a video actually shows a frame** (no taste penalty for a card that stalled); a watched time spanning several cards is credited when the feed goes away.
6. **Feed settings: interests for a newly added language** can be declared up front (broad topics), scoped to that language.
7. **Follows** are stamped on the account's clock and acknowledged only after their effect is saved; following from a source page or a card affects only the current language.
8. **Answers on a card from a stale feed** (after a switch) book nothing.
9. **Learning loop** (no mounted entry point yet, as on its branch): an expression saved to the Library that the learner later needed help with in a Speak journal comes back in the feed as a typed recall of that exact card, graded only while the need is open.
10. **Adaptive material** is dormant (no resolver). When wired, a prepared clip window or article version can open, with its own reviewed check and no Library save for the prepared window.
11. No change to the filtered feeds (formats, Following, search) or the native Home beyond the above.

**Checks run (on the tip of this branch, i.e. the hub @ 28489c7 + this line).**
- iOS harness `bash ios/tools/linuxbuild/run.sh`: **1858 tests in 153 suites; 1856 pass**. The 2 failures are 30-second waits that time out only under full-run load (`SpeakJournalTests.liveMixedLanguageReplayClosesAndReopensUnderOriginalScope`, `SmartSearchTests.revokedClassDropsAnOutstandingPageAndRejectsSubmission`, the latter is hub code this line does not touch). Re-run alone: `--filter "SpeakJournalTests|SmartSearch"` 68/68 pass in 1.4 s. The touched suites (`SpeakJournal|PoolFeedTests|SpeakHintScheduler|SmartSearch|LearningLoop|DurableSpeak|SpeakEvidence|FeedProving`) 151/151. Same flake class as the hub's 8 timing tests; worth a longer deadline or an injected clock.
- s02's 5 previously failing tests all pass; g11b: 18 of 18 runs tailored.
- `deno task check` (Deno 2.5.6, the pinned `.dvmrc`): clean. `deno task test`: 805 passed, 0 failed. Node shim `run.mjs`: 804/0; `smoke.mjs`: all passed.
- Lints: `foundation_lint`, `import_lint`, `language_lint`, `privacy_manifest_lint` clean. `sync_feed_fixtures.py --check`: 5 fixtures in step. `tools/integrate/union_registries.py --check`: clean.
- Views: `swiftc -parse` clean on FeedView, ContentScreens, AppHomeView, FeedCards (not a type check).

HANDOVER claude/p24-feed-line @ b361927 (the handover commit; code identical to its parent): s02 feed line (s02 fixed + adaptive-material + beginner-feed research + learning-loop's own deltas) merged onto the hub, one activation token, checks above.

