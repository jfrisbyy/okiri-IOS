# Continuous placement acceptance

The branch starts at Learner Progress `500458ed33a74362ac493e7cdcace086b7cb72df`. The checked native integration tree `c659ec5a824692a2c707baefde1f8332d1f0323c` had the same choice action and no independent assessment path there. The feed comparison at `afa50e60b05dcd5faec4ba48a87944b529af0527` and the current-pack eligibility decisions at `0d19055578be35a8f4bad5be8c12d103cec221ca` informed the boundary. The branch uses the base checkout’s placement inventory interface.

## Entry and runtime

The native change is in `PlacementChoiceView.figureItOut()`.

```diff
-        store.placeAsDeclaredBeginner()
+        store.startContinuousPlacement()
```

The signed-in entry router reads the persisted no-test decision independently of completed explicit placement. Today's lesson → Start practice → Check captures the opened question and records the ordinary lesson grader's first result before the existing lesson evidence write. The Reveal action consumes exposure with no placement likelihood. The lesson adapter checks the active authoring revision, stable item ID and matching answer key, and excludes generated tasks, previously reviewed or taught material, and visible assistance. Bundled French Foundation tasks and authored blind-spot questions use the provisional existing band difficulty at seed weight. Explicit beginner declaration and restored placement continue using the existing placed floor.

`AppStore.continuousPlacementEstimate(now:)` supplies Personal beliefs and `workingBand(for:)` returns a band only where the skill has direct observations. `continuousPlacementStartingPoint(now:)` supplies a separate, once-committed starting estimate. Before commit, the placement presentation can show “Finding your level.” Estimates cannot seed mastery or change the certified ring. Native placement presentation and feed-specific choice of clips, rewrites and subtitles can consume these read APIs.

A host with verified learner and workspace authority can use `ContinuousPlacementStore` directly. Activate a learner, workspace, language and variety at each transition, with the host’s activation epoch where available. Supply a fresh eligibility inventory at presentation and grading. An exact committed retry is idempotent. A changed payload, elapsed attempt, stale activation, unavailable pack, changed revision or invalidated item cannot supply a likelihood. Already exposed IDs remain consumed across revisions. The ledger stores identifiers, scope, timing and result metadata on device. This change adds no hosted sync for the new estimates.

`nextProbe` accepts the current approved inventory and the host’s actual pacing counters. It chooses the maximum expected variance reduction within the 65–85% predicted-success band. It respects the four-card gap, easing after a miss, the 50% learning-slot ceiling and the 70% media floor. After commit it requires renewed uncertainty and permits a lower dose. The feed owns presenting and ranking the returned item. Rechecking the inventory at grading preserves a later withdrawal. Uncalibrated items have seed parameters and do not establish calibrated difficulty.

## Measurement model

The estimator starts from the roadmap’s wide A1 population prior and six correlated Gaussian skills. It moment-matches the weighted 2PL likelihood with the guessing floor and grows uncertainty across days. Borrowed information retains a zero direct-observation count. Seed items, testlets, active taps and explicit skip signals contribute less than independent calibrated answers. Watching alone, absence of a tap, an unanswered question and visible assistance contribute no signal. Weak interactions do not establish the starting band. Grammar and vocabulary jointly determine the conservative starting estimate at confidence or the seven-day deadline.

The retention result travels separately from ability and mastery. The scheduler supplies an existing proof reference and an unseen variant on a distinct stimulus. The branch accepts the 7-, 30- or 90-day measurement within the roadmap’s ±20% window. One anchor and window can produce one result. The local day-seven fixture uses `proof-item` and `unseen-retention-variant`, records one incorrect first response, and leaves the original estimate’s observation count unchanged. This synthetic 0/1 result demonstrates the measurement plumbing.

## Replay and remaining evidence

```sh
HARNESS_IMAGE=swift:6.2-noble bash ios/tools/linuxbuild/run.sh --jobs 6 \
  --filter 'ContinuousPlacementTests|PlacementFlowTests|ScopedMasteryRuleTests'
python3 ios/tools/import_lint.py
python3 ios/tools/foundation_lint.py
```

The fixtures use matched reading and listening inventory, French `fixture-v1`, a synthetic second target with colliding item IDs, and a separate class scope. They check crossed skills at identical raw accuracy, different eligible follow-up actions, misleading early evidence and recovery, persistence after reopening, French → Spanish → French, Class → Personal, and preserved historical explicit placement behavior. The native action and lesson view can be parsed on Linux, while native app execution needs an approved macOS runner or device.

Editorial’s minimum additions per target and variety are matched reading passages and transcript-grounded native listening windows at the same anchor bands, vocabulary recognition with checked distractors, grammar form selection across concept clusters, typed recall for writing, and guarded speaking prompts with validated rubrics. Reserve unseen matched retention variants independently of lesson inventory. Collect response counts and fit, check exposure and differential item functioning, and validate band cuts before using calibrated or real-learner language. The current synthetic fixtures establish estimator behavior, isolation and recovery.
