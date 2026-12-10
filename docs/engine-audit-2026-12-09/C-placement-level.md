# C — Placement and level-tracking accuracy audit

Repo branch `claude/p24-engine`, read-only. Swift is not installed in this container, so I ported `PlacementEngine` (bank construction, `next()`, `record()`, `clearedBand`, stop rule; everything in `ios/Okiri/Services/AssessmentService.swift:145-505` and `:617-627`) to Python line by line. I ran it on the REAL shipped bank, built from `Resources/FoundationContent.json` plus `ConceptTaxonomy.swift` and the 26 hand items. I also ported the θ update (`AppStore.swift:1596-1611`, `ConceptSelector.swift:504-520`), the FE-6 prior curve (`VocabularyModel.swift:173-300`) and the branch's `ContinuousPlacementEstimator`.

Scripts are in `ios/tools/engine-eval/ports/`:
- `placement.py`: the engine port, plus the confusion matrices;
- `traces.py` and `b1.py`: per-run traces and the under-placement mechanism;
- `variants.py` and `miss.py`: the band-skip analysis and a fix experiment;
- `theta.py`: θ drift;
- `vocab.py`: prior coverage;
- `cpe.py`: the continuous-placement estimator.

**The shipped placement bank (computed): 290 items, every item 4 options (guess rate 0.25).**

| Band | Grammar | Vocabulary |
|---|---|---|
| 1 | 63 | 46 |
| 2 | 57 | 24 |
| 3 | 75 | 22 |
| 4 | **2** | **1** |

Hand items kept as fallback: `greetings-politeness` (band-1 vocabulary), `spoken-fillers` (band-3 vocabulary), and `subjunctive-intro`, `imparfait-vs-pc`, `idioms` (band 4). No taxonomy concept at B2 has probes, so B2 rests on 3 hand items.

**Learner model used in the simulations.** P(correct) = k + (1−k)·0.25. Here k = 0.9 (or 0.8) at or below the true band, 0.15 one band above and 0.03 two or more above. "By band" reads an item's difficulty as its placement band; "by concept" reads it as its concept's taxonomy level. N = 3,000–10,000 runs per cell.

---

## Summary table

| ID | Severity | Status | One line |
|---|---|---|---|
| C1 | **Critical** | CONFIRMED | A guessing true beginner is placed A2 in ~9% of runs. 59% of those runs MISSED the only band-1 vocabulary item, because a lower band with fewer than 3 items is skipped, not failed. |
| C2 | **High** | CONFIRMED | Confusion matrix is poor. True A1 → A2 in 29–30%. True B1 → ≤A2 in 15% (k=0.9) to 40% (k=0.8), half of them never shown a B1 item. True B2 → B2 only 44%. |
| C3 | **High** | CONFIRMED | Band 4 (B2) is cleared by 2 hand items that test B1 taxonomy concepts. A learner who knows B1 subjunctive/imparfait-vs-PC is placed B2 (43.7% of B1 runs under "by concept" difficulty). |
| C4 | **Critical** | CONFIRMED (mechanism), SUSPECTED (magnitude) | θ has a fixed point at exactly item b + 1.0 for anyone answering ≥69.4% correct. The flow controller targets 85%, and FSRS reviews run ~90%. So `learnerLevel` = served-material band + 1. Captures inherit `learnerLevel`, which makes it a runaway (A2 → C2 in 12 days in the sim). |
| C5 | **High** | CONFIRMED | Demotion is practically impossible. A learner over-placed at B1 must answer <33.6% of B1 items right (near the 25% guess floor) before `learnerLevel` drops. Over-placements from C1–C3 stick. The displayed floor (`assessedLevel`) never drops by design. |
| C6 | **High** | CONFIRMED | An unplaced learner (guest, θ = 0.2) reads as **A2** everywhere the engine reads `learnerLevel`. That covers the first-session starter band (spec: "beginner starter band"), pool requests, level fit, zones, speak prompts and the capture level. A "None yet" self-report cannot lower it. |
| C7 | **High** | CONFIRMED | A declared beginner ("Let Okiri figure it out") gets the A1 vocabulary prior: P(known band-1 token) = 0.96, so ~82% predicted coverage of average spoken French. An unplaced guest gets the day-one prior: 0.74, about 62%. Declaring "I'm a beginner" makes the engine assume MORE knowledge. |
| C8 | Medium | CONFIRMED (documented open question) | On-device coverage drops out-of-lexicon tokens from the denominator. The wire `lex` carries only resolved, kept lemmas, so coverage is inflated by the OOV share, the tokens most likely unknown. |
| C9 | Medium | CONFIRMED | The zone shift ignores a negative τ on the target-only tier. A struggling B1+ learner's comfort/stretch thresholds never tighten (`FeedScorer.swift:309-313`). |
| C10 | Medium | CONFIRMED | Branch `continuous-placement`, unwired: "figure it out" leaves `hasCompletedAssessment = false`, so θ stays 0.2 (A2). The committed starting point has no consumer. |
| C11 | High (for the branch) | CONFIRMED by simulation | The branch estimator's conservative floor (70% survival on BOTH skills) places true A2 → A1 in 69–96% of runs and true B1 → B1 in only 10–28% after 60 first-exposure items. The first commit is permanent. |
| C12 | Medium | CONFIRMED (arithmetic) | Branch: `nextProbe`'s 65–85% band rejects every A1 item at the prior (predicted 0.625), so probes cannot start cold. It also uses `Tuning.irtDifficulty` (A1 −0.8) while the main engine uses `foundationIrtDifficulty` (A1 −1.1) for the same items. |
| C13 | Low (latent) | CONFIRMED (code path) | Placement is French-only but not gated by language. `needsPlacementChoice` has no language check, `probeContent` is the French file, and only `[.french]` ships today. `comprehensionBasis` for a non-current feed language uses the active language's level. |
| C14 | Low | CONFIRMED | `ReadingLevelEstimator` splits elisions ("l'homme" → 2 words), which inflates sentence length. Typical French news reads B2 regardless of vocabulary. |
| C15 | Low | CONFIRMED | Comment/code contradictions: `AppStore.swift:1598` says ability is "never LOWERED here", but `:1610` lowers it. `placement-and-progress-measurement.md` says "28 hand-written items"; there are 26. |

---

## C1 — A guessing beginner is placed A2: a failed lower band is skipped, not failed

**Severity:** Critical. **Status:** CONFIRMED.

**Evidence** (`AssessmentService.swift:482-501`):

```swift
for b in minBand...maxBand {
    let pool = asked.filter { $0.category == category && $0.band == b }
    let hit = pool.filter { !missed.contains($0) }.count
    guard pool.count >= probesPerConcept else {
        if b <= vouchedBand { cleared = b }
        else if bankSupply(...) < probesPerConcept, hit == pool.count, hit >= Tuning.placementThinBandMinItems { cleared = b }
        continue                                                    // otherwise untested / thin — skip, keep going
    }
    if Double(hit) / Double(pool.count) >= Tuning.placementBandClearRatio || b <= vouchedBand { cleared = b } else { break }
}
```

The clear ratio is `placementBandClearRatio = 0.5` (`Tuning.swift:699`).

**Mechanism.**
- A band asked fewer than 3 times is `continue`d past even when every one of its items was MISSED.
- The next band then clears at ≥50%. On 3 items that is 2/3, which a pure guesser gets with probability 3·0.25²·0.75 + 0.25³ = **15.6%**.
- The staircase starts at band 2 and alternates categories, so a guesser typically sees one or two band-1 vocabulary items and three band-2 vocabulary items.

**Failure scenario (traced, real bank):**

| Item | Band | Category | Concept | Outcome | Band after |
|---|---|---|---|---|---|
| 1 | 2 | vocabulary | health-vocab | OK | 2 |
| 2 | 2 | vocabulary | health-vocab | OK | 2 |
| 3 | 2 | vocabulary | health-vocab | miss | 1 |
| 4 | 1 | grammar | modal-verbs | miss | 1 |
| 5–7 | 1 | grammar | present-irregular | OK ×3 | 1, 1, 2 |
| 8 | 2 | vocabulary | daily-routine | miss | stop |

The result is vocabulary band 2 and grammar band 1, so the learner is placed **A2**. The stop comes from `hasStabilized`: the last 4 distinct concepts sit in bands {2,1,1,2}.

**Rates** (N = 20,000 pure-guesser runs):
- 9.0–9.3% are placed A2 and 0.1–0.2% B1.
- 1,345 runs cleared vocabulary band 2. In **790 (59%)** of them the learner missed the only band-1 vocabulary item asked (1 asked, 0 hit). In 130 more they missed both of 2.
- Only 41.5% of guessers get `isTrueBeginner`. The rest clear band 1 by chance and are seeded inferred head starts on every A1 base concept (`applyPlacement` → `seedInferred`).

**Consequence.** `assessedLevel = A2` becomes the displayed floor, and it never drops (`AppStore.swift:2601`, `:4185`). θ is set to 0.0 (`placementTheta(.A2)`), and C5 keeps it there.

**Existing tests.** None. `PlacementFlowTests.aTrueBeginnerBottomsOutInEveryCategory` (`:480`) uses a deterministic all-wrong learner, which never guesses. No test answers at 25%.

**Fix experiment** (`variants.py`). Raising the clear ratio to 2/3 drops guesser → A2 from 9.0% to 2.3% and A1 → A2 from 30.3% to 9.3%, at a cost of A2 → A1 rising from 1.7% to 4.7%. The real fix is to treat an asked-and-failed lower band as a fail (break), and to guess-correct the clear rule.

**Golden expectations** (pure guesser, k = 0, 4 options; 2,000 seeded runs):
- placed ≥ A2 in **≤ 2%** of runs;
- `isTrueBeginner` in **≥ 90%**;
- **never** `vocabBand > 0` when every vocabulary item at band 1 was missed.

## C2 — Confusion matrix of the shipped staircase

**Severity:** High. **Status:** CONFIRMED by simulation of the exact algorithm.

Placed level, % of runs, difficulty "by band":

| True level | k | A1 | A2 | B1 | B2 |
|---|---|---|---|---|---|
| Beginner (guess) | – | 90.5 | 9.3 | 0.1 | 0 |
| A1 | 0.9 | 69.7 | **29.5** | 0.8 | 0 |
| A2 | 0.9 | 1.8 | 79.5 | 18.6 | 0.1 |
| B1 | 0.9 | 1.9 | 13.0 | 81.3 | 3.8 |
| B2 | 0.9 | 1.6 | 11.2 | 43.5 | **43.7** |
| A1 | 0.8 | 70.8 | 28.6 | 0.6 | 0 |
| A2 | 0.8 | 7.3 | 78.3 | 14.4 | 0 |
| B1 | 0.8 | **7.8** | **31.1** | 59.2 | 1.9 |
| B2 | 0.8 | 7.2 | 29.6 | 44.7 | 18.4 |

A deterministic learner (no guessing, no slips) is placed perfectly at every level. The errors come entirely from noise against a 6–12-item stop rule.

**Mechanisms.**
1. **The staircase is asymmetric** (`record`, `:341-345`). It steps DOWN on one missed item and UP only after a concept's 3 items are all clean. Climbing needs P(3 clean) = k³. At an item success of 0.85 that is 0.61, so the staircase settles where per-item success is about 0.79, and noise drags it down.
2. **The stop rule is stability, not precision** (`:267`, `:369-373`). It stops once ≥ 6 items are asked and the last 4 distinct concepts span ≤ 1 band. A B1 learner who slips on two A2 items is stopped at band 1–2.
   - With k = 0.9, 15.3% of true-B1 runs are placed ≤ A2, and 48.9% of those **never saw a band-3 item**.
   - With k = 0.8: 39.9% and 59.6%.
3. **The 12-item cap is too low to reach B2.** Reaching B2 means start at band 2, one clean concept (3 items), band 3, one clean concept (3 items), band 4, and then both band-4 grammar items clean, interleaved with vocabulary. Even a perfect learner uses all 12 items, and 6 of 2,000 perfect runs needed 11.
4. **Over-placement of A1 learners** has two sources. Band 2 clears at 2/3 with a 36% per-item chance one band up (P(≥2 of 3) ≈ 0.29), and `estimatedLevel = max(vocabBand, grammarBand)` (`:387`) gives two chances.

**Existing tests.** None assert `estimatedLevel` against a known true level under noise.
- `PlacementFlowTests.anA2LearnerOnTheShippedBankReadsTheirVocabularyAndIsSeeded` (`:166`) runs a 0.9/0.25 noisy learner but asserts only `vocabZero` and `seeded` counts.
- `aPerfectRunReachesTheTopBandInsteadOfCappingAtB1` (`:395`) uses perfect answers only.
- `simulatedFalseBeginnerIsPlacedAsAKnowerAcrossSeeds` (`:534`) asserts only "not a true beginner".

**Golden expectations** (k = 0.9 at/below the true band, 0.15 + guess above, 4 options, ≥ 2,000 seeds):

| True level | Expectation |
|---|---|
| A1 | → A1 ≥ 85%; ≥ B1 never (< 0.5%) |
| A2 | → A2 ≥ 80%; ≤ A1 ≤ 5% |
| B1 | → B1 ≥ 75%; ≤ A1 ≤ 1% (today 1.9–7.8%) |
| B2 | → B2 ≥ 60%; ≤ A2 ≤ 5% (today 12.8–36.8%) |

Also: no run stops without at least one item at the band above the placed band, unless 12 items are used.

## C3 — B2 is certified by two items that test B1 concepts

**Severity:** High. **Status:** CONFIRMED.

**Evidence.**
- The hand items at band 4: `q(4, .grammar, "Subjunctive: “Il faut que tu ___.”…", …, "subjunctive-intro")` and `q(4, .grammar, "Imparfait vs passé composé…", …, "imparfait-vs-pc")` (`AssessmentService.swift:835-843`).
- In `ConceptTaxonomy.swift`, both concepts are **B1**, and so are `idioms`/`spoken-fillers` (phrasing).
- The thin-band rule (`:488-497`) clears band 4 on 2 clean answers, because `bankSupply(grammar, 4) = 2 < 3`.
- The concept follow-up picks the concept's highest-band unasked item (`:289-292`). So after one correct B1 subjunctive probe (band 3), the next item IS the band-4 hand item.

**Failure scenario.** A learner who knows the B1 subjunctive and B1 imparfait-vs-passé composé, and nothing at B2, is placed **B2**.
- 43.7% of true-B1 runs under "by concept" difficulty, k = 0.9.
- It then displays B2 forever (the floor), with θ = 1.5.
- A B1 learner who does not know them can still guess both: 1/16 per pair.

**Existing test.** `oneLuckyAnswerAtAThinBandStillDoesNotClearIt` (`PlacementFlowTests.swift:418`) covers only the 1-item case.

**Golden expectation.** A learner who knows exactly the A1–B1 taxonomy concepts (k = 0.9) is placed B2 in ≤ 5% of runs. No band is cleared by items whose concept's taxonomy level is below that band.

## C4 — θ (`learnerLevel`) converges to "difficulty served + 1 band", and runs away through captures

**Severity:** Critical. **Status:** CONFIRMED (mechanism); SUSPECTED (real-world magnitude depends on the capture source-level mix).

**Evidence.**
- `AppStore.swift:1600-1610`: a correct answer adds `0.06·(1−p)`, capped at `irtDifficulty + 1.0`. A miss subtracts `0.05·p`.
- `CaptureBuilder.swift:57-58`: `sourceLevel ?? learnerLevel`.
- `AppStore.swift:1852`: `let level = cefrLevel ?? learnerLevel`.
- `Tuning.irtDifficulty`: A2 = 0.0, B1 = 0.8, B2 = 1.5.
- `levelThetaFloor`: B1 = 0.4, B2 = 1.2, C1 = 2.0, with a 0.1 hysteresis.

**Arithmetic.**
- At equilibrium, r·0.06·(1−p) = (1−r)·0.05·p.
- At the cap, θ − b = 1, so p = σ(1) = 0.731 and r = **0.694**.
- So any learner who answers ≥ 69.4% of items at difficulty b correctly ends at θ = b + 1.0 **regardless of true ability**.
- The FE-12 flow controller targets 85% success (`feedFlowTargetSuccess`), and FSRS reviews run around 90% recall by design.
- A2 captures (b = 0.0) cap at 1.0 → **B1**. B1 captures (b = 0.8) cap at 1.8 → **B2**. B2 (1.5) caps at 2.5 → **C1**.
- Captures with no source level take `learnerLevel`, so each promotion raises the next captures' b. That is a ratchet.

**Simulation** (`theta.py`: placed A2, 5 captures/day at `learnerLevel`, 30 reviews/day uniformly over captures):

| Review accuracy | First day at B1 | B2 | C1 | C2 |
|---|---|---|---|---|
| 90% | 2 | 4 | 8 | 12 |
| 80% | 2 | 7 | 16 | 28 |
| 70% | 2 | 10 | 30 | – |

Even with fixed-level content (no ratchet), an A2 learner practising A2 material at 85% reads **B1 within ~25 answers**: net drift +0.022 per answer from θ = 0, against a latch at 0.5.

**Consequence.** `learnerLevel` drives the FE-6 prior (`vocabularyPriorLevel`), the support tier and coverage window, level fit, the capture level and difficulty, the starter band, the MC option count and the slot planner. Inflation compounds: harder content and fewer supports.

**Existing tests.**
- `HeadlessDriverTests.expectAnA1LockedPhase` (`:620-628`) only requires a declared beginner not to exceed **A2** while in Foundation, which tolerates the +1 drift.
- Nothing simulates capture-driven drift.

**Golden expectations.**
- A simulated true-A2 learner (fixed true θ = 0.0) who answers per the Rasch model on whatever the engine serves, over 30 days of mixed feed, lessons and captures, has `learnerLevel` = A2 on ≥ 90% of days and **never ≥ B2**.
- A learner who answers 90% correct on A2-level items for 14 days may be promoted to B1 only if the evidence includes B1-difficulty items answered at ≥ 60%. Reviews of the learner's own already-correct cards should not count, or count at ≤ 0.2 weight.

## C5 — Level falling (practically) never happens

**Severity:** High. **Status:** CONFIRMED (arithmetic).

**Evidence.**
- The same update rule as C4.
- The retake path only raises: `abilityTheta = max(abilityTheta, theta(for:))` (`AppStore.swift:2608`).
- `assessedLevel` only rises (`:2609`). That is the intended floor of the displayed level.

**Mechanism.** Take a learner over-placed at B1 (θ = 0.8) who is truly A2 and is served B1 captures (b = 0.8).
- `learnerLevel` latches down to A2 only when θ + 0.1 < 0.4, that is θ < 0.3.
- That needs p = σ(−0.5) = 0.378, which in the equilibrium equation means r < **0.336**. That is a 34% success rate, barely above the 4-option guess floor.
- At 50% success θ settles at b + 0.18 = 0.98, which still reads B1.
- The flow controller eases difficulty to keep success near 85%, so the learner never gets that low.
- The 0.06 gain vs 0.05 loss asymmetry also biases θ upward by +0.18 logits even at 50%.
- So every over-placement from C1–C3 is effectively permanent in the engine's own level. The doc's design for silent easing (`placement-and-progress-measurement.md` §3.6) is not implemented.

**Golden expectation.** A learner placed B1 whose true θ = 0.0 (A2), answering per the Rasch model, has `learnerLevel` ≤ A2 within 3 sessions (≈ 60 graded answers) in ≥ 80% of seeds.

## C6 — Unplaced learners are treated as A2

**Severity:** High. **Status:** CONFIRMED.

**Evidence.**
- `Tuning.swift:169-170`: `defaultAbilityTheta = 0.2` ("θ ≈ A2 band").
- `AppStore.swift:80`: `latchedLevel = level(forTheta: 0.2)` = A2, and `learnerLevel` returns it.
- `FeedModel.swift:1801`: `FirstSessionState(band: FirstSessionBand(level: store.learnerLevel))` gives `.a2` (`FirstSession.swift:36-41`).
- `PoolFeedService.swift:535`: `level: learnerLevel`.
- `FeedProfiling.swift:73-81`: the self-report "raises the request's level (never lowers it)", so "None yet" (A1) cannot lower a guest's A2.
- Further reads of `learnerLevel`: `FeedModel.swift:468`, `:507`, `:591`, `:609`, `:742`, `:885`.

**Spec.** `feed-engine-build-plan.md:619-622`: "Level is unknown … The engine starts at the **beginner starter band**".

**Consequence.**
- A brand-new guest's first session asks the A2 starter set, A2 speak prompts and the A2 reverse variant.
- Level fit is centred on A2 and captures are filed at A2. Captures also get b = 0.0, which feeds the C4 drift: an A1 guest climbs to B1.
- The FE-6 vocabulary snapshot meanwhile uses the day-one prior (`vocabularyPriorLevel = nil`), so the two halves of the engine disagree.

**Existing test.** `FirstSessionTests.theFirstSessionAsksTheStarterSetAndHoldsLearningBack` (`:85-99`) reads `FirstSessionBand(level: store.learnerLevel)` and never asserts it is `.beginner` for an unplaced store.

**Golden expectation.** For a fresh, unplaced store:
- `FirstSessionBand(level:)` is `.beginner`;
- the pool request level is ≤ A1 unless the learner self-reported "Some" or "A lot";
- a "None yet" self-report yields A1 requests.

## C7 — A declared beginner gets a stronger vocabulary prior than an unplaced guest

**Severity:** High. **Status:** CONFIRMED (code + numbers). Whether it is intended is a design question; it contradicts "Start from the first words".

**Evidence.**
- `AppStore.swift:4372`: `vocabularyPriorLevel = hasCompletedAssessment ? learnerLevel : nil`.
- `placeAsDeclaredBeginner` gives `assessedLevel = A1`, θ = −0.8 and `hasCompletedAssessment = true`, so the prior level is A1.
- The A1 midpoint is 0.5 × 1,000 = rank 500. Day one is 0.1 × 1,000 = rank 100 (`Tuning.swift:1350-1353`, `VocabularyModel.swift:270-276`).

**Numbers** (`vocab.py`: in-text P(known) per band, bands 1–3):

| Prior level | Band 1 | Band 2 | Band 3 |
|---|---|---|---|
| Day one | 0.74 | 0.01 | 0.00 |
| A1 | 0.96 | 0.31 | 0.08 |
| A2 | 0.99 | 0.69 | 0.31 |
| B1 | 1.00 | 0.86 | 0.53 |

Band 1 (top 500) is 83% of spoken French tokens (`vocabulary-frequency-plan.md:47-56`). So predicted coverage of average speech is:
- **~0.82** for a declared beginner, which sits on the dual-subtitle plateau (0.80–0.95);
- ~0.62 for an unplaced guest.

The same mapping applies to a placement `isTrueBeginner` (A1). The prior is worth 4 pseudo-observations per band, so roughly 20 graded lemmas are needed to override it.

**Existing tests.** `FeedSim/ComprehensibilityGateTests` uses archetype truths whose R50 is near each level's prior: A1 learner R50 = 250 vs prior 500, and the "true beginner" is level nil, not placed A1. No archetype is "declared beginner, R50 = 60, placed A1", and the sim never runs placement.

**Golden expectation.** A learner placed via `placeAsDeclaredBeginner` or `isTrueBeginner` uses the day-one prior (or lower). Estimated coverage of a typical native A2 clip for that learner is ≤ 0.65 until graded evidence says otherwise.

## C8 — Coverage ignores out-of-lexicon tokens

**Severity:** Medium. **Status:** CONFIRMED. It is also listed as an open question in `feed-engine-build-plan.md:2644-2651`.

**Evidence.**
- `Comprehensibility.swift:65-75`: coverage = Σ count·p / `lex.tokenCount`.
- `FeedWireV2.swift:97`: `tokenCount = counts.reduce(0,+)`, over the **kept lemmas only**.
- Backend `_shared/lemmatise.ts:256-258`: OOV tokens, names and numbers are counted in `stats` but never enter `lemmaIds/counts`. Lemmas past `maxLemmasPerItem` (300) are truncated, rarest first.

**Mechanism.** OOV tokens (rare, foreign or slang, almost surely unknown) are removed from both the numerator and the denominator. If a clip has 5% OOV tokens, a true coverage of 0.90 reads as 0.947. That one effect moves an item from "stretch" to "comfort" on the target tier (thresholds 0.95/0.85).

**Golden expectation.** For a synthetic item with 100 tokens (90 known lemmas, 10 OOV), estimated coverage is ≤ 0.90.

## C9 — Negative difficulty tolerance is dropped for the target-only tier's zones

**Severity:** Medium. **Status:** CONFIRMED.

**Evidence** (`FeedScorer.swift:308-314`):

```swift
let reference = Comprehensibility.window(for: .target, config: language)
let shift = max(0, reference.plateauLow - context.window.plateauLow) * max(0, Tuning.feedZoneSupportShiftShare)
```

`context.window` is already τ-shifted.
- For the target tier with τ = −0.05, `context.window.plateauLow` = 0.97 and the shift = max(0, −0.05) = **0**. The thresholds stay at 0.95/0.85 instead of 1.00/0.90.
- `Comprehensibility.zone(coverage:tolerance:)` (`:125-130`) applies τ both ways, but `FeedScorer.assess` overrides its zone.
- The dual and native-on-tap tiers keep τ, because their shift stays positive.

**Golden expectation.** For τ = −0.05 on the target tier, an item with c = 0.96 is "stretch", not "comfort".

## C10 — Branch `codex/okiri-20261209/continuous-placement`: the estimate is never applied

**Severity:** Medium (the branch is unmerged). **Status:** CONFIRMED.

**Evidence** (branch `AppStore.swift`):
- `startContinuousPlacement` never sets `hasCompletedAssessment`, θ or `assessedLevel`.
- `continuousPlacementStartingPoint` and `continuousPlacementEstimate` have no caller (git grep).
- `nextProbe` is called only inside the store.

**Consequence.** A "figure it out" learner on the branch keeps θ = 0.2, so `learnerLevel` = A2 (C6). The vocabulary prior stays at day one, and the levelFloor stays A1 forever.

## C11 — Branch estimator: the conservative floor systematically under-places, and the commit is permanent

**Severity:** High for the branch. **Status:** CONFIRMED by simulating the ported estimator.

**Evidence** (branch `ContinuousPlacementEstimator.swift`):
- `floorProbability = 0.7` (`:33`).
- `conservativeBand` requires BOTH grammar and vocabulary to survive at 0.7 (`:107-109`).
- The commit (modal ≥ 0.75) returns `conservativeBand`, not the modal band (`:117`).
- `ContinuousPlacementStore.startingPoint` keeps the first commit forever.
- Seed items carry weight 0.5 (`gradedWeight`, uncalibrated).

**Monte Carlo** (`cpe.py`, 400 runs, 60 first-exposure 4-option items alternating grammar/vocabulary, true θ at band centre, band at the deadline):

| True level | A1 items (b −0.8) | A2 items (b 0) | B1 items (b 0.8) |
|---|---|---|---|
| A2 (θ 0) | A1 69%, A2 31% | A1 83% | A1 96% |
| B1 (θ 0.8) | A2 63%, B1 28% | A2 66%, B1 22% | A1 33%, A2 57%, B1 10% |
| B2 (θ 1.6) | B1 67%, B2 15% | B1 63%, B2 25% | B1 63%, B2 20% |

Even 200 A1 items leave a true B1 at B1 in only 61% of runs.

**Golden expectation.** After 60 informative graded answers, true band placed ≥ 70%, one band low ≤ 25%, two bands low never.

## C12 — Branch: probes cannot start at the prior, and the difficulty scales disagree

**Severity:** Medium. **Status:** CONFIRMED (arithmetic).

**Evidence.**
- The prior is N(−0.8, 1.5²).
- `nextProbe` requires predicted success in 0.65…0.85 (branch `ContinuousPlacementStore.swift:321-322`).
- The predicted success of an A1 item (b = −0.8, g = 0.25) under the prior is **0.625**, so it is rejected. With g = 0 it is 0.50.
- No item is easier than −0.8 on `Tuning.irtDifficulty`, so `nextProbe` returns nil until lesson evidence moves the mean.
- `continuousLessonItem` uses `Tuning.irtDifficulty(for: level)` (A1 −0.8), while the same Foundation items use `foundationIrtDifficulty` (A1 −1.1) in the θ engine.

## C13 — Per-language placement leakage (latent)

**Severity:** Low (only French ships: `TargetLanguageConfig.shipped = [.french]`). **Status:** CONFIRMED (code path).

**Evidence.**
- `AppStore.needsPlacementChoice` (`:4154-4156`) has no language check.
- `makePlacementTest` and `AssessmentView` (`:518`) use `store.probeContent`, which is `FoundationContentLoader.probes` (the French file), plus the French hand bank.
- `FeedModel.comprehensionBasis` (`:574-577`) builds another language's prior from `store.vocabularyPriorLevel`, the ACTIVE language's level.

The branch partly fixes the placement bank (`targetLanguageCode`, empty bank for non-authored languages).

**Checked and correct:** θ, `latchedLevel`, `assessedLevel` and `hasCompletedAssessment` are parked and restored per language (`makeLanguageRecord`/`installLanguageRecord`, `:4806-4850`). `VocabularyModel` is keyed per language (`LanguageKeyed`).

## C14 — Reading-level estimate bias

**Severity:** Low. **Status:** CONFIRMED.

`SentenceExtractor.tokens` splits on `'`, so every elision counts as an extra word and inflates words per sentence by roughly 5–10% in French. The thresholds are 8/13/20 words per sentence (`Tuning.swift:764-768`), so ordinary news paragraphs (20+) read B2 regardless of vocabulary. The estimate is used only by Smart Search (`SmartSearchService.swift:218`), so the impact is small.

## C15 — Minor contradictions

- `AppStore.swift:1598`: "Ability is never LOWERED here: a learner placed high keeps their placement." Line 1610 lowers θ on every miss. The behaviour is right; the comment is wrong.
- `placement-and-progress-measurement.md` §1.1 says "28 hand-written French items"; the bank has 26.

---

## What I checked and found correct

- **CEFR ordering and mapping.** `level(forBand:)` and `bandForLevel` are inverse for bands 1–6. `placementTheta` sits at the centre of each `levelThetaFloor` band (A1 −0.8, A2 0.0 ∈ [−0.4, 0.4), B1 0.8, B2 1.5, C1 2.2, C2 2.8). `irtDifficulty` matches. There is no off-by-one.
- **Hysteresis latch** (`ConceptSelector.level(forTheta:previous:)`). It is symmetric, and placement θ values latch correctly from any previous band. The A2-Foundation ceiling: θ − 0.1 = 0.4 ≥ 0.4 reaches B1 exactly (IEEE `0.5−0.1 == 0.4`).
- **Bank construction** (`placementBank`). The per-(category, band) coverage fallback works as documented. Band-2 vocabulary has 24 content probes. C1/C2 probes are excluded (`band <= placementMaxBand`).
- **Bottom-out.** It is per category, resets on a correct answer, and needs every category in the bank.
- **Seeding.** Mastery seeds require 3 clean items AND a concept level ≤ its category's cleared band. Missed concepts are never seeded. Probe misses seed real content items, never cloze stems.
- **Retakes** only raise θ and `assessedLevel` (D8, intended).
- **`LevelProgress.certifiedLevel`.**
  - It climbs only past bands whose counted, teachable concepts are all proven.
  - Pronunciation is excluded.
  - A band with nothing authored stops the climb.
  - The vocabulary gate never blocks while "not measured".
- **Division by zero.** It is guarded in coverage (`tokenCount > 0`), `fit` (`max(1e-9, …)`), `clearedBand` (`pool.count ≥ 3` before dividing), flow rates, `BandProgress.fraction`, the band posteriors and `guessCorrected`.
- **FE-6 guess correction.** P(known | right) = p/(p + (1−p)·0.25) is applied to recognition-only answers, and taps never move a band.
- **Coverage windows** in `Tuning.feedCoverageWindows` match the build-plan §2.4 table exactly (dual 0.80/0.95/0.65/0.7; native-on-tap 0.88/0.97/0.75/0.6; target 0.92/0.98/0.82/0.5). The zone thresholds of 0.95/0.85 match "8 December". The support-tier shift matches the "decisions taken while building" note (except for τ < 0, C9).
- **Flow controller.**
  - "Cruising" needs 8/8 in the window (7/8 = 0.875 < 0.95); "struggling" means ≤ 5/8.
  - A fast skip of comfort or unknown content is not a failure.
  - Ease-off spans the locked cards.
  - Flow outcomes never touch θ or the level, which is consistent with "watching proves nothing".
- **Function words in coverage.** They are token-weighted, as in the coverage research (not an inflation defect). Names are removed server-side (`nameMinBand` 4) and counted as known by omission.

## Suggested simulation harness (one target, every golden above)

Add a `PlacementAccuracyTests` target that does the following:
1. Builds the shipped bank (`placementBank` on the real JSON).
2. Defines Rasch learners with fixed true θ at each band centre, slip 0.1 and guess 1/options.
3. Runs ≥ 2,000 seeded placements per level and asserts the confusion-matrix bounds in C1, C2 and C3.
4. Then drives `HeadlessDriver` for 30 days with the same fixed-θ learner answering every engine-served item by Rasch probability. It asserts the `learnerLevel` stability (C4) and demotion (C5) bounds, and checks that an unplaced or declared-beginner learner starts at the beginner band and day-one prior (C6, C7).
