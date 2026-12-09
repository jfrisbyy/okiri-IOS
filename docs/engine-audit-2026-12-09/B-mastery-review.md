# B — Mastery, proof and spaced-review accuracy audit

Repo: branch `claude/p24-engine`. Read-only review. Paths below are relative to `ios/Okiri/` unless they start with `ios/` or `docs/`.
Scratch simulations (Python ports of the Swift maths, not app code):
- `ios/tools/engine-eval/ports/fsrs.py`: an exact port of `FSRS.swift` with the Tuning constants.
- `ios/tools/engine-eval/ports/mastery.py` and `ios/tools/engine-eval/ports/mastery2.py`: the Beta estimator, the proof ledger and the hysteresis from `Concept.swift`, `MasteryRule.swift` and `AppStore.recordConceptAnswer`. They model the lesson and feed answer flow in simplified form, so the numbers they give are model-based.

## What the FSRS code claims to be

`Models/FSRS.swift:5` says "Lightweight FSRS-style spaced-repetition scheduler… mirrors the Expo app's fsrs.ts". It is **not** a published FSRS version:

- The forgetting curve is **FSRS-4.5**: `decay = -0.5`, `factor = 19/81`, `R = (1 + F·t/S)^-0.5`. This part is correct.
- The interval formula `S/F · (r^(1/decay) − 1)` gives interval = S at r = 0.9. This is correct.
- The initial stabilities `0.4 / 1.2 / 2.6 / 5.8` (`Services/Tuning.swift:279-286`) are close to the FSRS-v4 defaults (0.4 / 0.6 / 2.4 / 5.8).
- The difficulty update, the success growth and the lapse formula are **bespoke**:
  - **Success growth:** `S·(1 + 0.1·e^{0.4(11−D)}·(1+2(1−R))·hard·easy)`.
    - Published FSRS uses `S·(1 + e^{w8}(11−D)S^{−w9}(e^{w10(1−R)}−1)·…)`.
    - The bespoke form has no `S^{−w9}` saturation term.
    - Its R term does **not** go to 0 at R = 1.
  - **Difficulty:** it steps 0.1 per grade (FSRS w6 ≈ 0.9). Mean reversion toward 4.0 happens **only on `.good`**; FSRS reverts on every review.
  - **Lapse:** `S·min(0.7, 0.5·0.95^{D−5}·(1+0.3(1−R)))`, capped at 3 days.
  - No interval fuzz, no maximum interval, and no short-term or same-day model (FSRS-5 has one).

**Trace with the real constants.** A real gap starts from `makeUnseenState` (S 0.4, D 7, reps 0) and each review lands on its due date:

| step | R before | S after | D after | next interval |
|---|---|---|---|---|
| Good (multiple choice, first answer, reps 0) | – | 2.600 | 6.700 | 2.60 d |
| Good at +2.60 d | 0.900 | 4.541 | 6.430 | 4.54 d |
| Again at +4.54 d | 0.900 | 2.151 | 6.630 | 2.15 d |
| Good at +2.15 d | 0.900 | 3.798 | 6.367 | 3.80 d |

For comparison, FSRS-4.5 with default weights gives roughly 3.7 → 14.1 → 3.1 days for Good, Good, Again (my hand calculation, approximate). Okiri grows more slowly at low S. Because the bespoke formula has no saturation term, it then keeps compounding about ×1.9–2.2 per success at any S:
- a multiple-choice Good chain reaches 651 days by the 9th review;
- a typed Easy chain reaches 296 days by the 7th review.

---

## Findings

### B1 — HIGH — CONFIRMED: answers seconds apart compound stability (several FSRS reviews of the same item on the same day)

**Evidence**
- `Models/FSRS.swift:137-140`:
  ```swift
  let headroom = exp(Tuning.fsrsGrowthScale * (Tuning.fsrsGrowthDifficultyCeiling - difficulty))
  let recallBoost = 1 + (1 - retrievability) * Tuning.fsrsGrowthRetrievabilityWeight
  let growth = headroom * recallBoost
  return stability * (1 + growth * Tuning.fsrsGrowthRate * hardPenalty * easyBonus)
  ```
  At R = 1, `recallBoost` = 1 and growth is still about 0.4–0.8 × S. In published FSRS the factor is `e^{w10(1−R)} − 1`, which is **0** at R = 1: a review with no elapsed time adds no stability. Okiri multiplies S by about 1.4–1.8 per correct answer whatever the elapsed time.
- `State/AppStore.swift:1583` runs `gap.fsrs = FSRS.review(state: gap.fsrs, grade: g, now: now)` on **every** answer. There is no same-day or minimum-elapsed guard.
- How often one gap is asked in a day:
  - `LessonScheduler.build` asks every gap `masteryTarget = 2` rounds (`Services/LessonScheduler.swift:239-255`, `Tuning.masteryTarget = 2`).
  - It adds a match interstitial, which books one answer per row (`LessonSession.swift:419-447`).
  - The feed's micro lessons may ask **not-due** reviewed items (`FeedPractice.microCandidates` sorts due → reviewed → new; it never filters on due).
  - The lesson spine and the top-up are "weakest first" with **no due filter** (`ConceptSelector.swift:555-561`, 645-656).
  - The review pool admits items up to `dueWindowDays = 3` days **early** (`ConceptSelector.swift:617-620`).

**Failure scenario (traced with the port)**
- A brand-new word is taught by its word card. Then, seconds apart, it gets: MC Good, match Hard, reversed MC Good. S goes 2.60 → 3.72 → **5.95 d**.
- The same evening the feed asks a micro-lesson MC (Good) and a typed recall (Easy). S goes → 9.94 → **18.87 d**.
- So a word met for the first time today is next shown in about 19 days, and FSRS claims 90% recall then.
- Six typed Easy answers within one minute give S = **96.9 d**. Six MC Good answers within one minute give 42 d.
- The gap's 5-correct streak also sets `masteredAt` on day 0 (B11).

**Existing tests:** none. Every `FSRSTests` case advances the clock to `dueAt`, or by at least 1 day, before reviewing. HeadlessDriver models concept-level truth only, with no item memory, so it cannot see this.

**Golden expectations**
- `FSRS.review(s, grade: g ≥ .hard, now: s.lastReviewAt + 60 s).stability ≤ s.stability · 1.1` for every reachable state.
- In a known-truth simulation with an item-level exponential-forgetting learner: among items first met on day d and scheduled for day d+k, the observed recall at their first due review must be ≥ 0.8 (target 0.9 ± 0.1). It must not fall below 0.6 the way massed-practice inflation would make it.
- An item answered N times on its first day must have interval(N) ≤ 1.5 × interval(1).

### B2 — HIGH — CONFIRMED mechanism; model-based numbers: the concept estimate does not discount guessing, and the earn line can be met by answers given seconds after teaching

**Evidence**
- `State/AppStore.swift:946-949` adds the full weight for any correct answer:
  ```swift
  concept.alpha = 1 + (concept.alpha - 1) * lambda ...
  if correct { concept.alpha += applied } else { concept.beta += applied }
  ```
  - A correct 3-option multiple choice, a true/false (`Tuning.formatEvidenceWeight` 0.5) and a typed answer all count as "knows it". The weights scale both outcomes, so they do not discount guessing.
  - The earn line `masteryEarnThreshold = 0.85` (`Tuning.swift:403`) is compared with the posterior **mean** of P(correct), not of P(knows).
  - Compare the vocabulary model, which **does** correct for guessing (`VocabularyModel.guessCorrected`, `Services/VocabularyModel.swift:613`). The two models are inconsistent.
- Answers on words the lesson **just taught** count in full. `LessonSession.swift:598-606` only excludes them from the release streak ("Such an answer neither builds the streak"). They still go to `recordAnswer`, which books concept evidence and recognition proof.
  - For a new concept: spine of 3 items × (MC 0.8, match 0.6, reversed MC 0.8) at item weight 1.0 gives alpha = 6.03 and an estimate of **0.858**, with 6.6 observations. That is at the earn line **in the first lesson**, on answers given seconds after the word cards printed the meanings.
  - The rule then only needs `recall` and `anotherDay`. The feed proving targets serve these the next day (`FeedProving.targets`). One typed answer the next day proves a vocabulary concept, or a grammar concept (typed = recall + productive).
- The level counts `provenAt != nil` for ever (`AppStore.swift:4203-4205`), so a false positive is permanent at level scope.

**Failure scenario** (`mastery2.py`, grammar concept, 6 gaps, lessons plus feed micro lessons, MC with 3 options)

| true P(knows) | P(proven within 14 d) | 30 d | 60 d |
|---|---|---|---|
| 0.5 | 1.8% | 2.3% | 3.1% |
| 0.6 | 11.9% | 19.1% | **32.4%** |
| 0.7 | 49.8% | 73.2% | **91.9%** |
| 0.8 | 90.8% | 99.2% | 100% |

If the owner's "≈ 85%" means knowledge, a learner who truly knows 60–70% of a concept is certified about a third to nine times in ten within 60 days. That certification counts toward their level for ever.

**Existing tests:** `MasteryRuleTests` checks the rule's structure only. There is no false-positive-rate test. HeadlessDriver's `SyntheticLearner` cannot measure this (see B15).

**Golden expectations**
- Learner with true P(knows) = 0.6 on concept X, answering in the app's real format mix (MC with 3 options, true/false at 0.5, typed with no guess): **P(X ever proven within 60 days) < 5%**.
- With P(knows) = 0.5: < 1%.
- With P(knows) = 0.9: ≥ 90% within 14 days.
- Answers given within 10 minutes of the item's teaching card must not, on their own, take the estimate past the earn line.

### B3 — MEDIUM-HIGH — CONFIRMED: hysteresis holds "mastered" indefinitely at about 61% observed accuracy

**Evidence**
- `Models/Concept.swift:166-172` lets a held concept slip only when `mastery < masterySlipThreshold (0.6)` after 4 answers.
- The steady state of the decayed Beta at observed accuracy q and weight w is `(1 + wq/0.07)/(2 + w/0.07)`. At w = 1 it stays ≥ 0.6 whenever **q ≥ 0.614**.
- With MC-only evidence on 3 options, q = 0.614 corresponds to true P(knows) ≈ **0.42**.
- Meanwhile the engine's own belief (`masteryThreshold` 0.75) marks the concept lapsed and re-teaches it (`AppStore.swift:972-976`). So the Library says "Mastered" while the selector is re-teaching it as a lapse.

**Scenario:** after a lucky streak (B2), a learner answering 65% right keeps the "Mastered" label for months.

**Existing tests:** `itSlipsOnlyBelowTheSlipLineAfterEnoughAnswers…` tests only the mechanics.

**Golden expectation:** a concept whose observed accuracy over its last 20 graded answers is ≤ 0.65 must read "Needs a refresh" within 20 answers, P ≥ 95%.

### B4 — MEDIUM — CONFIRMED: accent-only errors that carry grammar are graded correct and write recall and productive proof

**Evidence**
- `Services/AnswerGrader.swift:68-74`: a diacritic-insensitive match returns `.closeAccents` unless it swaps a "strict homophone".
- `Services/GraderLanguageRules.swift:67`: `strictHomophones: [["a", "à"], ["ou", "où"], ["la", "là"]]`. Only these three pairs are protected.
- `countsAsCorrect` is true for `.closeAccents` (`Models/LessonQuestion.swift:153`). The grade is `.hard`, a success.
- `Tuning.masteryEvidence(.fillBlank)` = `[.recall, .productive]`.

**Scenario:** for the passé-composé concept, the fill-blank "J'ai ___ avec lui" expects "parlé". The learner types "parle" (present tense). It is booked correct, FSRS success, recall and **productive** proof for a grammar concept. The same applies to mangé/mange, fermé/ferme, acheté/achète, dû/du, sûr/sur and des/dès.

**Existing tests:** grader tests cover the a/à, ou/où and la/là pairs only.

**Golden expectation:** for a gap of a grammar concept whose answer differs from the typed answer only by a grammar-bearing diacritic (a participle é, or a circumflex that changes the word), the verdict must be `.incorrect`, or at least book no `.productive` or `.recall` proof.

### B5 — MEDIUM — CONFIRMED: after a miss, the same gap's planned round 2 (answer already shown) counts as correct evidence and proof

**Evidence**
- `LessonSession.swift:318-320`: `firstTry = !q.isRemedial && missCount == 0`.
- On round 2 after a miss, `firstTry` is false, but `outcome.evidence` is still booked (`LessonSession.swift:557-562`). Only the FSRS grade drops one step.
- `recordAnswer` books full concept weight and `Tuning.masteryEvidence` proof whatever `firstTry` is.
- The remedial was correctly made evidence-free (lesson-7-2). The planned second round of the same gap, asked moments after the feedback showed its answer, was not.

**Scenario**
- Round 1: MC wrong. The feedback shows the meaning.
- Round 2: the reversed MC is right. That books β += 0.8, then α += 0.8, plus recognition proof for today.
- FSRS: .again (S 0.4), then .hard at R ≈ 1, giving S = **0.54**. The miss is partly undone within seconds.

**Existing tests:** none for this path.

**Golden expectation:** a correct answer on a gap missed earlier in the same session books no proof and no positive concept evidence (or it is down-weighted to ≤ 0.25). The gap's next interval after "miss, then right in the same lesson" must equal that after a bare miss (0.4 d).

### B6 — MEDIUM — CONFIRMED: never-answered gaps carry a fake decaying retrievability, so they sort as "weakest", and Home counts them as "reviews due"

**Evidence**
- `Models/FSRS.swift:53-58`: `makeUnseenState` → `makeInitialState(.again, now)` sets `lastReviewAt: now` and `stability 0.4`.
- `FSRS.retrievability` only short-circuits when `lastReviewAt == nil` (`FSRS.swift:63`). An unseen item seeded 7 days ago therefore reads R = (1 + 0.2346·17.5)^−0.5 = **0.43**, although nobody has ever answered it.
- `ConceptSelector.weakestFirst` (`ConceptSelector.swift:902-909`) sorts by this R. It is used by the spine, the step-4 top-up, the provisional check-in vehicle and **scoped review** (`selectScoped`, `ConceptSelector.swift:807-809`).
- Home's "Review" button opens a scoped lesson over `dueNow` (`Services/LearnHome.swift:77`, `AppStore.swift:660-666`). `dueNow` and `dueNowCount` (`AppStore.swift:3138-3142`, `3202-3214`) count every unmastered gap with `nextReviewAt <= now`, unseen seeded items included (`nextReviewAt = createdAt`).

**Scenario:** 40 seeded unseen Foundation items plus 10 genuinely overdue reviews (R ≈ 0.85). Home shows "50 reviews due". The 7-item "Review" lesson takes the 7 unseen items, whose fake R is 0.43, and none of the 10 real reviews. The Library swipe deck excludes unseen items (`LibraryCatalog.hasMet`), so the surfaces disagree.

**Existing tests:** none assert that R or the due counts exclude reps == 0.

**Golden expectations**
- `retrievability` of a reps == 0 state is undefined (nil) or never used for ordering.
- With 50 overdue reviewed items and any number of unseen items, a "Review" session draws ≥ 80% of its items from reviewed overdue cards.
- "Reviews due" counts only `reviewCount > 0` items.

### B7 — MEDIUM — CONFIRMED (code); magnitude depends on content: lesson review slots are starved by new items of mastered concepts, and practised items of mastered concepts return only 2 per lesson

**Evidence**
- Lesson size 7 → spine `max(1, min(round(7×0.65)=5, 7−(2+2)))` = **3**, check-ins 2, review slots 2 (`Tuning.swift:134-145`, `ConceptSelector.swift:600-605`).
- `ConceptSelector.swift:635-644`:
  ```swift
  let unasked = review.filter { $0.isNew && belongsToMasteredConcept($0) }
  for gap in unasked.prefix(config.reviewSlots) { ... take(gap, role: .review) }
  ```
  The cap is `reviewSlots` = 2, which is **all** the review slots once the spine and 2 check-ins are placed. So while any never-answered item of a mastered concept exists, an overdue review of a non-target learning concept gets **zero** lesson slots. The code comment itself says such queues "never drained" in 60-day runs.
- Practised gaps of a concept the engine believes mastered (estimate ≥ 0.75) are excluded from review (`isReviewEligible`, `ConceptSelector.swift:269-274`). They return only as check-ins, `Tuning.checkInsPerLesson = 2` per lesson across **all** mastered concepts. Example: 30 mastered concepts × 10 items at a mean interval of about 10 d is about 30 items due a day, against 6 served by 3 lessons.
- The feed's swipe review stack, Library swipe and Home "Review" (B6) can serve them, but only if the learner chooses those surfaces.

**Existing tests:** `HeadlessDriverTests` and `ConceptSelectorTests` check the ordering of the slots, not backlog growth.

**Golden expectation:** in a 60-day lessons-only run with 3 lessons a day, the overdue backlog of reviewed items (overdue > 3 d) stays ≤ 1 day of throughput, and ≥ 90% of reviewed items are re-asked within 2× their interval.

### B8 — LOW-MEDIUM — CONFIRMED: the review-reminder count drops items overdue by more than 24 h, so reminders fade as the backlog grows

**Evidence**
- `State/AppStore.swift:1366-1368`:
  ```swift
  func dueGaps(at now: Date) -> [GapItem] {
      visibleGaps.filter { $0.nextReviewAt <= now && $0.nextReviewAt >= now.addingTimeInterval(-86_400) }
  ```
- This feeds `PlannerState.dueCount` (`Services/RetentionNotifications.swift:130`). `NotificationPlanner.reviewQualifies` needs `dueCount >= notifyReviewDueMin (5)` (`Services/NotificationPlanner.swift:123`).

**Scenario:** a learner idle 4 days has 30 overdue cards, of which 3 fell due in the last 24 h. The count is 3, so there is no review reminder. The reminder disappears precisely when the backlog is largest.

**Golden expectation:** the reminder `dueCount` is ≥ the number of reviewed items with `nextReviewAt <= now`.

### B9 — LOW-MEDIUM — CONFIRMED: "two different days" is two calendar strings, which can be minutes apart

**Evidence**
- `MasteryProof.record(... dayKey:)` and `MasteryRule.missingProof` count `correctDays` as distinct "yyyy-MM-dd" keys (`Services/MasteryRule.swift:92,133`).
- The vocabulary model does the same with `VocabularyDay` ordinals.
- No minimum spacing is enforced.

**Scenario:** typed answers at 23:55 and a true/false at 00:05 satisfy both "two days" and recognition. At 50% guess on the true/false, the spacing intent ("consolidation over a sleep") is met by luck.

**Golden expectation:** proof days must be separated by ≥ 12 h of wall-clock time (or require an overnight gap). A simulation that answers only between 23:30 and 00:30 should prove nothing faster than one answering at noon.

### B10 — LOW-MEDIUM — CONFIRMED: check-ins on gaps that cannot be blanked are true/false; placement-seed verification passes on guessing

**Evidence**
- Check-in kind = `kinds(for:at: min(.recall, …))[0]`, which is `.trueFalse` when the gap is not blankable (`LessonScheduler.swift:131`, `226-231`).
- Seed verification needs 3 consecutive passes (`Tuning.seedVerificationPasses = 3`).
- A zero-knowledge learner passes 3 true/false check-ins with P = 0.125.
- A P(knows) = 0.5 learner passes each with 0.75, so the check-in ladder grows on average (E[ln ratio] = 0.75·ln1.5 + 0.25·ln0.5 = +0.13). The interval drifts toward 60 days.
- The Beta estimate does pull such a concept back eventually, so the main harm is the check-in schedule and the governor's pass rate.

**Golden expectation:** a learner with P(knows) = 0.5 on a verified concept must have check-in intervals ≤ 14 d in steady state. A zero-knowledge seed must verify with P < 2%.

### B11 — LOW — CONFIRMED: the gap "Mastered!" badge (5 in a row) can be earned within one day and is reported as "words proven"

**Evidence**
- `AppStore.swift:1609-1611` sets `gap.masteredAt` at `consecutiveCorrect >= 5`. B1's flow gives 5 correct answers on day 0.
- `Services/RetentionNotifications.swift:122` sets `figures.wordsProven = gaps.filter { ($0.masteredAt ?? .distantPast) >= weekStart }.count`. The weekly recap copy says "N words proven" (`Services/NotificationCopy.swift:62`).
- The real word proof needs 2 days plus recognition and recall (`VocabularyModel.updateProof`).
- The badge also removes the gap from practice until its inflated due date (`GapItem.isPracticable`).

**Golden expectation:** "words proven" equals `VocabularyModel` proven lemmas in the week. No gap's `masteredAt` is earlier than 1 day after its first answer.

### B12 — LOW (accuracy risk) — SUSPECTED: the bespoke success formula has no stability saturation, so long intervals likely overshoot 90% retention

**Evidence:** `FSRS.swift:134-141` (no `S^{−w9}`). The growth ratio is constant at a given D: about ×1.85–2.2 per on-time success at D 5–7, from S = 3 to S = 300. Published FSRS damps growth at high S (S^{−0.14}: about 0.53× at S = 100).

**Scenario:** a typed Easy chain reaches 146 d → 296 d. A multiple-choice Good chain reaches 291 d → 651 d. These cannot be verified without review logs, but they exceed FSRS's own schedule at the same R.

**Also:**
- Difficulty barely moves: a lapse adds only +0.2 (`fsrsDifficultyStep 0.1`).
- Mean reversion applies only to `.good` (`FSRS.swift:124-126`), so a recognition-only item (always `.hard`) drifts up 0.1 per success for ever: D 7.1 → 7.9 over 9 TF/match passes.
- There is no maximum interval.

**Golden expectation:** with an item-level learner whose true forgetting follows FSRS-4.5 defaults, the observed recall at scheduled reviews after the 5th success is in [0.85, 0.95].

### B13 — LOW — CONFIRMED: the review pool is ordered by absolute due date, not by retrievability, and admits 3-day-early items (feeding B1)

**Evidence**
- `mostOverdueFirst` (`ConceptSelector.swift:912-919`) sorts by `nextReviewAt`.
- The pool uses `gap.nextReviewAt <= dueBy` with `dueWindowDays = 3` (`ConceptSelector.swift:617-620`).

**Scenario:** with 2 slots, a card due 10 days ago with S = 30 (R = 0.87) is shown before a card due 3 days ago with S = 0.6 (R = 0.65). When nothing is overdue, cards due up to 3 days ahead are reviewed at R ≈ 1, which B1 then inflates.

**Golden expectation:** among overdue items, those with lower R are served no later than those with higher R (allowing 1 slot of tie-breaking). No item is reviewed while R > 0.97 unless it is the target concept's new material.

### B14 — LOW — SUSPECTED: day boundaries come from `Calendar.current` captured at store init

**Evidence:** `AppStore.swift:347` `var calendar: Calendar = .current`. `DayKey.key` builds "yyyy-MM-dd" from that calendar's components (`AppStore.swift:52-55`). `VocabularyDay` uses `ordinality(of: .day, in: .era)`.

**Effects**
- A time-zone change during a session is ignored until relaunch.
- On a Japanese-calendar device an era change resets years and ordinals, so string comparisons such as `ConceptTargets` `recognitionDays.contains { $0 < today }` and the distinct-day counts break.
- A user switching the calendar system mixes key spaces.

**Golden expectation:** day keys are computed in the Gregorian calendar with the current time zone, and proof and streak counts survive a time-zone change and a calendar-setting change.

### B15 — MEDIUM (test accuracy) — CONFIRMED: the existing simulators cannot detect B1–B3 or B10

**Evidence**
- `ios/OkiriTests/HeadlessDriver.swift:59,91-93` applies `guessRate = 0.20` to **every** answer of a concept: true/false (real 0.5), MC with 3 options (0.33) and typed (real 0).
- Truth is per concept with no item-level memory, so FSRS scheduling errors never affect correctness.
- `answer()` raises truth by 0.175·(1−t) per answer, so truth converges to about 1 within about 12 answers and false positives have no time to show.
- `truthAtEngineMasteryStandard` uses `masteryThreshold` (0.75), not the rule's earn line (0.85).
- `ios/OkiriTests/FeedSim/SyntheticViewer.swift:216,426`: `SimBehaviour.guessRate = 0.20` for all tap answers.

**Golden expectation (harness):**
- The learner model has format-specific guess rates (MC 1/k, TF 0.5, typed 0).
- It has an item-level forgetting curve driven by the actual elapsed time between exposures.
- It has a fixed-truth mode (learning rate 0) for false-positive gates.

### B16 — LOW — CONFIRMED: the vocabulary level gate counts the whole band that straddles the target rank

**Evidence:** `LevelProgress.provenWithin` (`Services/LevelProgress.swift`) adds all proven words of the band containing `target` (`guard lower < target` is checked before adding a band whose upper edge exceeds target).

**Scenario:** with target 1500 and band 1000–2000, proven words ranked 1501–2000 count toward the 1500-word gate.

**Golden expectation:** proven words above rank `target` do not count, or the count is prorated by rank.

---

## Checked and found correct (or consistent with the stated intent)

**FSRS**
- Retrievability `(1 + 19/81·t/S)^−0.5`, with elapsed time clamped ≥ 0 (a clock moved back gives R = 1, no crash).
- Interval = S at retention 0.9. The requested retention comes from Tuning. Minimum interval 0.4 d.
- A lapse always shortens (ratio ≤ 0.7, cap 3 d, floor 0.1). Difficulty is clamped to 1…10.
- The first-answer path (reps == 0) orders intervals by grade.
- The grade mapping gives recognition ≤ production. A retry steps one grade down.

**Proof and evidence**
- Remedials send no evidence (lesson-7-2).
- A match row's forced last pairing and its post-miss pairing book nothing.
- Swipe answers and answers with no format never write proof. Untested speech evidence cannot pay the observation floor.
- Speak and Converse can never be check-ins (`checkInRole`).
- Misses never write proof. The proof ledger dedupes per day.
- `minObservations` reads the raw, undecayed tested weight.
- Every shipped weight clears `masteryReachableWeightFloor` (≈ 0.33 vs lowest 0.40).
- A check-in miss counts double; a provisional seed holds nothing.
- `provenAt` stamps once and the level never drops (by owner design).
- Recognition-only concepts skip recall and productive use.

**Vocabulary model**
- Recognition is guess-corrected. Proof is revoked after 2 graded misses in a row. A tap is never proof.

**Per-language state**
- `LanguageRecord` parks gaps, concepts, errors, θ, `checkInHistory` and `fullLessonPasses` per language. Vocabulary models and speak ledgers are `LanguageKeyed`. The streak (`masteryDays`) is global by design.

**Selection**
- The feed's proving targets also serve the `.estimate` requirement, so concepts the lesson path freezes between 0.75 and 0.85 can still be earned through the feed. In a lessons-only path they advance only through check-ins: my model showed P(proven within 30 d) of only 49% even at P(knows) = 0.9 without the feed. This is a liveness gap worth a gate, not a false positive.
- Mastery does not decay with time by design. Retention is meant to come from check-ins and the planned 7/30/90-day measurement probes (`docs/placement-and-progress-measurement.md` §5), so I did not count it as a defect. A gate is suggested: a proven concept untouched for 60 days must have had ≥ 1 check-in.

**No integer-division or comparison bugs** found in `MasteryRule`, `ConceptTargets` (the day-key string comparison is valid for zero-padded Gregorian keys), `LevelProgress.certifiedLevel`, `EngineMetrics`, `ActivityCredit` or `SelectionLog`.
