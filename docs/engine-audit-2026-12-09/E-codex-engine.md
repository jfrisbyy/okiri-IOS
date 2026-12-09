# E — Engine accuracy audit of the Codex branches landing on main

Audit date 9 Dec 2026. Read-only: diffs were taken against the fork point `d6bf5f4`; HEAD `claude/p24-engine` is 4 web/docs commits past it. One throwaway worktree (`wt-s02`) was used for a filtered harness run and then removed.

Branches covered:

- **Hub:** `native-ui` 49922b2. `live-class-projector` and `classroom-social` carry the same engine files; their extra work is school and social code, and none of it touches the engine.
- **s02 line:** `s02` afa50e6, `adaptive-material` e75b77a, `learning-loop` ce316dd/e8c6080, and `beginner-feed` (tooling only).
- **`continuous-placement`:** commit 95bcbe0 only.

Status key: **CONFIRMED** = I read the mechanism in code, and a run reproduced it where one was possible. **SUSPECTED** = the mechanism is in the code, but whether it matters depends on data or runtime.

---

## 0. Why the 5 s02 harness tests fail

**Verdict: the tests are now wrong. Engine accuracy has not regressed.** The new guard is a fix: before it, a cross-language write leaked one language's signals into another's taste. The 5 tests were never moved to the new rule, although s02 moved 4 sibling tests to it.

### Mechanism

Each of the 5 tests builds the store with `EngineFixtures.store()`, which is `AppStore(persistence: nil)`. Its active target is French. Each test then runs a `FeedModel(store:, language: language)` over `TargetLanguageConfig.testRuns = [.french, .synthetic()]` (`"xx"`).

s02 adds a guard to every write in `FeedModel`:

```swift
// FeedModel.swift:673 (s02)
private var readsActiveLearningTarget: Bool {
    isCurrentActivation && store.currentTargetLanguage.code == language.code
}
// :1333  func record(_ signal:…) { guard readsActiveLearningTarget else { return } …
```

The same guard covers:

- `markUsefulExposure`, so seen-marking and FE-23 profiling asks stop
- `pruneUpcoming`, `setHidden`, `setStretch` and `resetTaste`
- `preparePracticeCards`, `buildComposeInputs`, `slotPlan`, `mergeMicroPacks`, `offerComprehensionCheck` and `firstOpenLearningCards`

Commit d06a7c6 ("Keep direct feed taste writes on the selected target") swapped `record()`'s guard from activation only to activation plus target.

As a result, nothing is learned for the `"xx"` run, because the store's target is `"fr"`.

### Why each test fails, in its `"xx"` iteration

| Test | What fails |
|---|---|
| `FeedFlowTests.notInterestedKeepsTheMediaShare(xx)` | `record(.notInterested)` is a no-op and `pruneUpcoming()` returns early. The creator stays upcoming, so the last `#expect` fails. |
| `TasteV2Tests.theFeedModelTeachesTasteV2InEveryLanguage` | `nodeValue(rap) > 0`, the bandit successes, and the τ, share and reset expectations all fail for `"xx"`. |
| `TasteV2Tests.theRequestCarriesTasteV2HintsOnceTheTreeIsLoaded` | `toggleLike` is a no-op, so the pool request carries no `rap` topic. |
| `NewsAndOfficialTests.aSignalOnANewsCardTeachesItsBucketThroughTheFeedModel` | `record(.skippedFast)` is a no-op, so `engagement[country]` stays 0. |
| `ProfilingGateTests.g11bTheFeedIsTailoredByDaySeven` | `SimWorld` builds its store with `EngineFixtures.store()` (`FeedSimulationRun.swift:147`). For every `"xx"` archetype, `markUsefulExposure` (which calls `profilingCardAppeared`) and `record` do nothing. Asks are still shown (7 per run), but the effects of the answers and of the exposures are dropped. The harness gave day-7 completeness of 0.25–0.50 for every `xx` run against 0.75–1.00 for every `fr` run: 9 of 18 runs were tailored, 50% against the required share. |

### Evidence that s02 meant this rule

- **355a7e6** changed `FollowsTests` and `TelemetryTests` from `EngineFixtures.store()` to `AppStore(persistence: nil, languageRegistry: testRuns)` plus `switchTargetLanguage(to: language.code)`.
- **c784220** made the same change in `FirstSessionTests`.
- The 5 failing tests were missed.

### Why the new guard is correct

`store.feedTaste` is always the *active* target's taste. FE-21 swaps tastes on a language switch. The old code let a model built for `"xx"` write into French's taste, so the old tests asserted a cross-language leak.

In production, `FeedView`/`ProfileView` build `FeedModel(store:)` with `language: nil`, which means the current target. `FeedView` is re-identified with `.id(store.feedActivationID)`, and `feedActivationID` changes on a target switch, a change of account id, and `resetAllState`. So the extra target check only ever bites in tests.

### Fix

Apply the 355a7e6 pattern to the 4 test files and to `SimWorld`:

```swift
let s = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns)
try #require(s.switchTargetLanguage(to: language.code, now: now))
s.probeContent = EngineFixtures.syntheticProbes
```

Alternatively, add an `EngineFixtures.store(target:)` helper.

### Golden expectations to keep

- **GE-0a:** for every L in testRuns, with the store's active target L, a `skippedFast`, `notInterested`, `liked` or news-dwell signal on a `FeedModel(language: L)` changes `store.feedTaste` in the documented direction.
- **GE-0b (the leak guard, new):** with the store active on `fr`, a `FeedModel(language: xx)` signal leaves `store.allFeedTastes["fr"]` and `["xx"]` byte-identical.
- **GE-0c:** after `switchTargetLanguage`, the old model's signals are ignored. A fresh model's signals land on the new target only.

### Harness confirmation

The run went over `wt-s02`, filtered to the 5 tests. Results are in the appendix. The `fr` iterations pass and the `xx` iterations fail, as predicted.

---

## 1. Findings

### E1. The pool request never carries `searchTopics` again, so the server's `search` candidate source is permanently off

**CONFIRMED (code) · Medium · s02 and the hub, independently**

- **s02**, `ios/Okiri/Services/PoolFeedService.swift:591`:
  ```swift
  // The legacy search history has no account or target identity.
  searchTopics: []
  ```
- **native-ui**, `PoolFeedService.swift:546`: `searchTopics: SearchHistoryStore().activeTopicIds(now: now)`. That call now always returns `[]`:
  ```swift
  // SearchHistory.swift:157 (native-ui)
  func activeTopicIds(now: Date = Date()) -> [Int] { [] }
  ```
  The scoped replacement `activeTopicIds(for: SearchHistoryScope, now:)` (`:159`) has **no caller** on native-ui, live-class-projector or classroom-social.
- **Server**, `feed_v2_select.ts:262`: `if (req.searchTopics.length === 0) shares.search = 0;`

**Mechanism.** FE-16's "search → pool" route is cut. The hub's `SmartSearchModel.recordLegacyTaste` still writes topics into the *scoped* history (`historyStore.scoped(to:).update { $0.addTopics … }`). Nothing ever reads them for the feed. Search still nudges `nodeEvidence` through `SearchTaste.apply`, which reaches the request only indirectly through `topics`.

**Failure scenario.** A learner searches "basketball" and opens two results. The next pool request has `searchTopics = []` and the `search` source share is 0. The feed shows no search-sourced cards for the 7-day window FE-16 designed.

**Golden expectation (GE-1).** After a search in scope (account A, target L) that opened results tagged node N:
- the next `PoolFeedRequests.request` for (A, L) has `searchTopics ⊇ {N}`;
- for (A, L′), or for account B, it has `searchTopics = []`;
- after `Tuning.searchHistory…TTL` days, `searchTopics = []`.

**Fix.** Call `activeTopicIds(for: SearchHistoryScope(accountID: lastSignedInUserId, languageCode: language.code))` in `poolFeedInputs`. Drop s02's hard-coded `[]` when merging.

---

### E2. A quick swipe past a video that never rendered a frame now teaches nothing and moves nothing

**SUSPECTED (behaviour change by design) · Medium for taste accuracy · s02 df31e23 / 212c659**

- `FeedView.swift:764` (s02): `model.cardDidAppear(item, awaitingFrame: item.kind.isVideo, …)`
- `FeedModel.cardDidDisappear` (s02 `:1258`): `guard awaitingFirstFrame.remove(item.id) == nil else { return }` runs before the signal, flow, exit telemetry, recompose and profiling steps.
- `FeedTaste.onExit` (`FeedTaste.swift:150`): `if item.kind.isVideo && !usefulFrameConfirmed && !hasPlayback(watchedSeconds) { return nil }`
- `cardPlaybackBecameUseful` resets `appearedAt` to the first-frame time, so a fast skip is now measured from the first frame.

**Mechanism.** This tells a stall apart from disinterest, which is good. But it also turns every skip made *before* the first frame into "no event":

- no `skippedFast`
- no flow outcome
- no `recomposeTail`
- no `markSeen`, so the card can come back
- no FE-23 profiling step

On a slow network, or with a learner who flicks quickly, the negative half of video taste learning starves while positives still accrue. Videos the learner rejected stay eligible because they were never marked seen.

**Failure scenario.** On a 3G connection the first frame takes about 1.2 s. A learner flicks past 10 rap clips in under 1 s each. Base: rap evidence goes negative and those clips are marked seen. s02: rap evidence is unchanged, none of the 10 are marked seen, and the same clips can be composed again on the next page.

**Golden expectation (GE-2).**
- (a) Exit before the first frame with dwell < `feedFastSkipSeconds` → no taste change. This part is intended.
- (b) The same card is not composed again in the same session. Today it can be.
- (c) After N ≥ 3 consecutive pre-frame exits on the same node in a session, the session layer (`tasteSession`) down-weights that node.

At minimum, assert (b) and track the pre-frame exit rate as a telemetry metric. Otherwise the feed cannot see that the learner is flicking past unrendered videos.

---

### E3. Recognition-only concepts: a correct typed (recall or production) answer no longer counts toward mastery

**CONFIRMED (code) · Medium · native-ui d320553 (s01 squash; learning-loop carries the same blobs)**

- `Concept.swift:164` (hub): `let proofKinds = productive ? evidence : evidence.intersection([.recognition])`
- `MasteryRule.swift:139` (hub): `let qualifyingDays = productive ? proof.correctDays : Set(proof.recognitionDays)`
- Base `AppStore.recordConceptAnswer` booked every evidence kind (`concept.proof.record(evidence, …)`). `MasteryRule` counted `correctDays`, the union of all kinds.

**Mechanism.** For `productive == false` concepts:
1. A correct typed answer, whose evidence is `[.recall, .productive]` (`Tuning.masteryEvidence(for: .translation/.fillBlank)`), now writes no proof day at all.
2. Legacy records whose second day was a typed answer lose their `anotherDay` credit.

This is because `needs()` is recomputed on read. Hysteresis (`holdsMastery`) protects *displayed* mastery, but `MasteryRule.needs` returns `.anotherDay` again. Those concepts re-enter `feedProvingCandidates` as non-proven targets.

Producing the form is stronger evidence than picking it, so this direction looks wrong for accuracy.

**Failure scenario.** A recognition-only concept gets:
- day 1: 2 correct multiple-choice answers;
- day 2: 1 correct typed translation in a lesson.

Base: mastered on day 2. Hub: not mastered until a *recognition* item lands on a second day. Feed and lessons keep serving it.

**Golden expectation (GE-3).** For a recognition-only concept, a correct recognition on day d and a correct `.translation` on day d+1 give `MasteryRule.needs == []` once the estimate clears the earn line. The alternative is the explicit rule "typed implies recognition": map `{.recall, .productive}` to `.recognition` for non-productive concepts rather than dropping it. Also: a stored record with recognition on d1 and recall on d2 must not lose `provenAt` or re-enter proving targets after upgrade.

---

### E4. Feed recall checks for a concept are withheld until recognition lands on an earlier day, and the slots they used are not refilled

**CONFIRMED (code) · Low–Medium · s02 11dad8a**

- `FeedProving.swift:246` (s02): `recallAllowedToday: concept.proof.days(.recognition).contains { $0 < today }`
- `FeedProving.swift:287–290`: after the round robin has filled up to `limit`, every card of a deferred concept is removed:
  ```swift
  let deferred = Set(targets.filter { !$0.recallAllowedToday && $0.needs.contains(.recall) }.map(\.conceptId))
  if !deferred.isEmpty { out.removeAll { card in card.proving.map { deferred.contains($0.conceptId) } ?? false } }
  ```

**Mechanism.** The deferral itself is a legitimate spacing rule: recall the day after recognition. But removing cards *after* the capped round robin strands slots. Example with `targets = [A (deferred), B]` and `limit = 2`:
- round robin → `[A1, B1]`
- after removal → `[B1]`

B2 was available and is never offered. The code comment says this is deliberate ("so it cannot expand the other review queues"). The effect is still fewer due recall cards than the cap allows on a learner's first day with a concept.

There is also a tension with MasteryRule, which accepts recall on the same day as recognition. The feed now refuses to serve that recall even though lessons can.

**Golden expectation (GE-4).**
- (a) No recall check for concept C is produced on the day of C's first recognition.
- (b) `feedRecallChecks(...).count == min(limit, Σ candidates of non-deferred targets)`. Deferral must not under-fill when other targets have candidates.
- (c) The day after recognition, C's recall check is produced.

---

### E5. Two activation epochs and two scoping guards in `FeedModel` after the hub and s02 merge

**SUSPECTED (merge hazard; 37 conflict hunks in FeedModel) · High for the integrator · native-ui vs s02**

The two lines add different machinery:

| | Hub | s02 |
|---|---|---|
| Activation | `LearnerActivation(languageCode, epoch)` | `feedActivationID` |
| Store guard | `store.isCurrentActivation(_:)` | `isCurrentActivation` and `readsActiveLearningTarget` |
| Model guard | `FeedModel.acceptsResults` | as above |
| View id | `AppHomeView .id(store.learnerActivation)` | `.id(store.feedActivationID)` on AppHomeView and FeedView |

The epochs advance on different events:

| Event | Hub epoch | s02 `feedActivationID` |
|---|---|---|
| Cloud snapshot apply (`apply(snapshot:)`, hub `:2386`) | invalidates | no change |
| `adoptChosenTargetLanguage` relabel | invalidates | no change |
| Any change to `lastSignedInUserId` | — | changes (`didSet`) |

Dwell is measured differently too:
- hub `cardDidDisappear(visibleSeconds:)`: `dwell = visibleSeconds ?? now − appeared`
- s02: `appearedAt` is reset at the first frame

A merge that keeps both guards is conservative, but it can strand a visible model. If either epoch advances without the view identity that keys the model changing, every signal is dropped silently.

**Failure scenario.** After the merge, keep only `.id(store.feedActivationID)` on FeedView and let the hub invalidate its epoch on a cloud pull. The on-screen FeedModel's `acceptsResults` turns false. The feed keeps playing, but likes, skips and answers are discarded until the app restarts.

**Golden expectation (GE-5).** For each event E in {target switch, sign-in (guest→account), account switch, cloud snapshot apply, reset progress, relabel}, after E:
- (a) the *displayed* `FeedModel` instance is new (identity differs);
- (b) one `skippedFast` on a content card changes `store.feedTaste`;
- (c) a signal sent to the pre-E instance changes nothing.

**Recommendation.** Unify on one epoch: derive `feedActivationID` from `learnerActivation`, or the reverse. Keep one guard (`acceptsResults && readsActiveLearningTarget`).

---

### E6. ProfileView caches a FeedModel, so feed settings opened from Profile can be silently ignored

**SUSPECTED · Low · s02 (with the d06a7c6 guards)**

`ProfileView.swift:430`: `ensureFeedModel()` builds `FeedModel(store:)` once and stores it in `@State`. That model is then used by `FeedSettingsSheet(model:)`, which runs `setHidden`, `setStretch` and `resetTaste`, and by `removeSaved`.

Profile offers sign-in (`AccountPromptSheet`). Signing in changes `lastSignedInUserId`, which renews `feedActivationID`. If the cached model was built before sign-in, every later toggle hits `guard readsActiveLearningTarget else { return }`. The toggles look like they work, but nothing changes.

**GE-6.** Open Profile, open feed settings once, sign in from Profile, then toggle "hide news". `store.feedTaste.hiddenKinds` must contain `.news`.

---

### E7. Continuous placement: Foundation-only evidence cannot lift the starting point much above A1, and nothing reads the estimate

**SUSPECTED · Medium (product accuracy) · continuous-placement 95bcbe0**

- `AppStore.continuousLessonItem` (95bcbe0 `:4414`, `:4449`): `difficulty: Tuning.irtDifficulty(for: level)`. Difficulty depends on the level alone. Only first-exposure Foundation items (`gap.sourceType == .foundation`, `reviewCount == 0`) qualify, and `startContinuousPlacement` seeds only the base (A1) slice.
- `ContinuousPlacementEstimator.startingBand`: the band is committed only when `survival ≥ 0.7` for both grammar and vocabulary at the band cut.

**Mechanism.** Almost every eligible item sits at A1 difficulty. A 2PL item gives little information about θ well above its difficulty, so a B1 learner who answers every Foundation item correctly moves the posterior slowly. By the 7-day deadline the conservative band is likely A1 or A2. On top of that, `continuousPlacementStartingPoint` has **no product caller**, and `hasCompletedAssessment` is never set (the prior audit's regression, still present). The learner stays "unplaced" and learns from A1.

The estimator's mathematics check out:
- 24-point probabilists' Gauss–Hermite table, weights sum to 1
- the rank-one update to the correlated Gaussian
- Plackett's integral with Simpson weights 1-4-2-…-4-1

The weakness is in the evidence that feeds it, not in the model.

**GE-7.** A simulated learner with true θ at the B1 floor + 0.5, answering eligible items by the 2PL with the item's stated difficulty for 7 days of normal use, must get `continuousPlacementStartingPoint(now: day7) ≥ A2`. A true A1 learner gives A1. A learner with no grammar *or* no vocabulary evidence gives A1 at day 7 and nil before.

---

### E8. Adaptive-material prepared checks: dormant, but they would grade at the learner's level and drop the save action

**SUSPECTED · Low (dormant: the provider is `.unavailable`) · adaptive-material e75b77a**

- `FeedModel.prepareArticle` stamps `prepared.level = choice.scope.level`, the *learner's* level, not the rendition's own levels.
- `adaptiveNeeds` uses the hard-coded threshold `gapWeight >= 0.5`. This is a Tuning violation and it changes which concepts count as needs.
- `toggleSave` now returns silently for prepared clips (`canSaveCurrentMaterial`), with no learner feedback.

Grading is sound: a "word"-role reviewed question books `recordConceptCheck(.multipleChoice)` (recognition), and other roles count only as activity. This matches the D6 rule for quick checks. The **no-provider** path is identical to s02.

**GE-8.** With `AdaptiveMaterialProvider.unavailable`, a full sim run gives item order, flow outcomes and taste equal to s02 (a byte-equal `SimMetrics` digest).

---

### E9. `beginner-feed`: the experiment tooling cannot land without its product hook

**CONFIRMED · Process / Low**

Four test files reference `FeedModel.beginnerDifficultyPolicy`, `recordsBeginnerEvidence`, `unadjustedPageVocabulary`, `experimentalCoverageSnapshot` or `BeginnerCoverageEvidence`:
- `BeginnerDifficultyEvaluationTests`
- `BeginnerPairedBatchRankingTests`
- `BeginnerCoverageEvidenceTests`
- `BeginnerCoverageReviewTests`

Those names exist only in the product hook: `FeedModel.swift` +81 and `BeginnerCoverageEvidence.swift`.

**Can land alone:**
- `FeedSimulationRun` (the `preparePlacement` / `inspectBeforeDisplay` hooks)
- `SimCandidateSource` (a correct offset-vs-index fix for inventory subsets)
- `SyntheticCatalogue.withInventory`
- `BeginnerInventoryTests`
- `BeginnerBaselineDiagnosticTests`
- the docs

**Other notes.**
- With `.control` and `recordsBeginnerEvidence == false`, the hook is behaviour-neutral: `rankingBasis` returns raw, and `observeBeginnerReview` is guarded.
- `eligibleForBeginnerCoverage` hard-codes `language.code == "fr"`. This is the `language_lint` failure.
- The branch's own decision was "retain the shipping scorer".

**GE-9.** With the hook absent, the landed sim tooling compiles, and `FeedSimulationTests` metrics are byte-equal to s02.

---

## 2. Engine changes that look correct

**s02**

- **`FeedScorer` init.** The vocabulary snapshot and comprehension context are used only when their `languageCode` matches the feed language. Otherwise the scorer uses the level prior. `Comprehensibility.assess` also checks that `snapshot.languageCode == context.languageCode`. This stops cross-language coverage.
- **`FeedComprehensionCache`.** The key is now (target, itemID) and an entry is invalidated when the own or supplied lex profile changes. This fixes stale coverage after `adoptLexProfiles`.
- **`FeedValueZoneEstimator`** now refuses a snapshot or context from a different language.
- **Composer exploration accounting.** A card counts as exploration only when the explore pass picked it (`slotPropensity != nil`). Base counted any explorable card in an exploration slot. The new rule is more honest and lets the next exploration slot retry. `slotPropensity = 1/tied` is telemetry only and is valid only as far as the ranker's seeded jitter really randomizes ties.
- **Declared-interest tie-break.** It only reorders *exactly tied* candidates (same kind, zone, class, followed/sensitive flags and value total), only while the taste has fewer than 3 engagements and no explicit preferences, and never during the scripted first session. It is safe.
- **`FollowShare.choose` + `nextChoice`.** The propensity capture across multiple `pick` calls is correct, because each successful pick returns at once.
- **Locked-card protection.** `recordFlow`, `repairTail`, `pruneUpcoming`, `recomposeTail` and `placeProfilingCard` now never touch a card at or before `lastShownIndex`. This fixes cards rearranged after they had been on screen.
- **`fetchPage` and `prepareClip` generation guards** drop stale async results after a refresh or activation change.
- **Unplayable videos:** `failedVideoIDs` keeps a failed video out of later pages.
- **`flushWatchCredit`** adds up time across cards and no longer credits the time of a failed card.
- **Pool decode** drops items with an unknown or `packs` origin, a non-finite score, or a propensity outside 0…1. `FeedCandidateSource` already includes `official`, `discover` and `reverse`, so legitimate extras survive.
- **Client-side `eligible()`** re-applies exclude, seen, taste allows, kind and creator/topic blocks, including ancestors. The server `exclude` already carries `recentlySeen`, so the extra `hasSeen` filter is consistent. The circuit breaker is now per scope.
- **`FeedTaste.recordQualified`** is idempotent per event id, persisted with the taste (`qualifiedEventIDs`, union-merged), bounded (≤ 24 h validity, ≤ 128-byte id), and requires the content target to equal the scope target. `receiveFeedTasteSignal` writes the taste before acknowledging.
- **`recordCreatorFollow`** only teaches creator taste when the handle belongs to the card. It no longer teaches a creator from a follow of an unrelated handle.
- **Backend `feed/index.ts` + `finalizeFeedPage`.** The official, discover and reverse extras are validated (language, origin, kind, exclude, blocked creator/topic) before they take a slot, and again on the merged page. Propensity is recomputed as the page share per source, the same definition `withOfficialItems`, `withDiscoverItems` and `withReverseItems` already use. The `x-okiri-feed-empty-reason` header is diagnostic only.
- **`LearningSlotPlanner.pick`.** The net change from the fork is comment-only. The "owed recall leads" rule was added and then removed inside s02.

**Hub (native-ui)**

- **`recordReview(independentAnswer:)`.** A correct *retry* (`firstTry == false`) keeps its FSRS grade but is booked `untested` on the concept: alpha moves, there is no proof, the tested-observation floor is not credited, there is no vocabulary sample, and the check-in is not passed. Base let a correct retry pass a check-in, so this fixes an inflation bug.
  - **GE-H1:** a missed check-in item answered correctly on retry leaves `nextCheckInAt` and `checkInIntervalDays` as the miss left them, and `proof` unchanged.
- **`PlacementEngine.record`** now ignores questions that are duplicates, outside the bank, past `maxItems`, or answered after a declared beginner. Missed-gap category and level come from the pack taxonomy only for a non-bundled pack. Bundled French behaviour is unchanged.
- **`Concept.applyMasteryAnswer` extraction and `recordConceptAnswer(originalDayKey:)`.**
  - It is a faithful move, with two changes: `lastTestedAt = max(…)` for out-of-order replays, and empty day keys are ignored in `append`.
  - `mergingEvidence` unions proof and takes the newer estimate as one unit, which is reasonable without observation IDs.
  - Caveat: replayed old answers still pass through the λ-recency decay in arrival order, not occurrence order. That is minor.
- **Backend `target_pack.ts` / `active_target_packs.json`.** The pack list ships empty (`"targets": []`), so `packedFeedLanguages`, `packedStarterConcepts` and the lessons and starter gates are no-ops today.
  - Footgun: a future pack entry for an existing code with `capabilities.feed == false` *deletes* that language from `CONFIG.languages` (for example French).
  - **GE-H2:** with `active_target_packs.json` empty, `CONFIG.languages` deep-equals the fork's.
- **`Tuning.swift`** gains only `speakAssistFunction`, a function name with no engine constant.

**learning-loop (ce316dd)**

- **`pendingSpeakPractice` → `feedConceptTargets`.** A guarded "assisted" Speak use adds one gap signal per (concept, origin). This raises the planner priority without booking proof. The need resolves when a later recall day, or an independent recall of the exact card, follows the occurrence. This is coherent.
- **`feedRecallChecks` exact-card queues.**
  - The exact owed card is served first.
  - It requires recognition on an earlier day, a productive, non-provisional concept within the certified band, and `nextReviewAt <= now`.
  - A concept that is already proven gets a synthetic recall target.
  - Note: such a card is tagged as a proving card (`requirement: .recall`) even though the concept needs nothing, so the ranker's proving preference applies. That is acceptable for an owed expression, but worth a test.
  - **GE-LL:** a proven concept with one owed assisted expression gets exactly one recall card for that gap and no other cards for the concept.

---

## 3. Files and lines quoted

| Branch | File:line |
|---|---|
| s02 | `ios/Okiri/Services/FeedModel.swift:673, 1210, 1258, 1263, 1333, 1381–1389, 1809, 1822, 1871` |
| s02 | `ios/Okiri/Models/FeedTaste.swift:150` |
| s02 | `ios/Okiri/Services/PoolFeedService.swift:591` |
| s02 | `ios/Okiri/Services/FeedProving.swift:246, 287` |
| s02 | `ios/Okiri/Views/FeedView.swift:764`, `ProfileView.swift:430` |
| s02 | `backend/supabase/functions/_shared/feed_v2_select.ts:262, 856–894`, `feed/index.ts:115–139` |
| native-ui | `ios/Okiri/Models/Concept.swift:164`, `Services/MasteryRule.swift:139` |
| native-ui | `Services/SearchHistory.swift:157–159`, `Services/PoolFeedService.swift:546` |
| native-ui | `State/AppStore.swift:1660, 1692, 2386, 5137–5146` |
| 95bcbe0 | `ios/Okiri/State/AppStore.swift:4414, 4449`, `Services/ContinuousPlacementEstimator.swift:117` |
| tests | `ios/OkiriTests/FeedFlowTests.swift:396`, `TasteV2Tests.swift:426, 476`, `NewsAndOfficialTests.swift:138`, `FeedSim/ProfilingGateTests.swift:87`, `EngineFixtures.swift:21`, `SyntheticLanguage.swift:47` |

---

## Appendix: harness confirmation (s02 afa50e6, filtered to the 5 tests)

`bash ios/tools/linuxbuild/run.sh --filter '<5 names>'` in worktree `wt-s02` (removed afterwards). The build took 385 s; exit 1 with 14 issues.

- `notInterestedKeepsTheMediaShare`: 1 issue, the **xx** case only (FeedFlowTests.swift:413, the creator is still upcoming). The `fr` case passes.
- `theFeedModelTeachesTasteV2InEveryLanguage`: 9 issues. Lines 450–472 each fail once, which is one language's pass. Every value is 0.0, so nothing was learned.
- `theRequestCarriesTasteV2HintsOnceTheTreeIsLoaded`: 1 issue (line 497, no `rap` topic). It fails once, for one language.
- `aSignalOnANewsCardTeachesItsBucketThroughTheFeedModel`: 2 issues (lines 151 and 154; engagement 0.0, count 0). One language.
- `g11bTheFeedIsTailoredByDaySeven`: `FE-23 G11b: FAIL — 9 of 18 runs tailored (50.0%); 1fr:1.00 2fr:0.75 … 9fr:0.75 | 1xx:0.50 2xx:0.50 3xx:0.25 … 9xx:0.25`. Every `fr` run meets the bar and every `xx` run misses it. Asks shown: 7 per run in both languages.

This bears out §0: the failures are exactly the `xx` iterations, where the store's active target (`fr`) differs from the model's language. The fix is in the tests.
