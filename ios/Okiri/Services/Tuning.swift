//
//  Tuning.swift
//  Okiri
//
//  Live-tuning knobs gathered in ONE place. These are deliberately NOT final —
//  the right values only reveal themselves once the loop runs on a real learner,
//  so they live here, clearly labeled, rather than scattered through the engines.
//
//  Rule (engine passes): every constant the engine uses is named here with a
//  one-line comment. No magic numbers in selection / assembly / planning logic.
//

import Foundation

nonisolated enum Tuning {
    // MARK: Lesson trigger (Prompt F)
    /// New + due material that must accumulate before a consolidated lesson is
    /// offered in the daily plan.
    static let consolidatedLessonThreshold: Int = 6

    // MARK: Capstone cadence (Prompt G)
    /// Lessons completed before a capstone milestone quiz appears.
    static let capstoneEveryNLessons: Int = 4
    /// How many items the capstone pulls from recent material.
    static let capstoneSize: Int = 12
    /// Extra mastery weight applied to capstone answers (delayed mixed test = strong signal).
    static let capstoneWeight: Double = 1.6

    // MARK: Capstone selection (Pass 2 — one ranker, two modes)
    /// Days back that count as "recent material" when the capstone gathers candidates.
    static let capstoneRecencyDays: Double = 14
    /// A learning concept at or above this mastery is "trending toward mastered".
    static let capstoneTrendingMasteryFloor: Double = 0.6
    /// Highest score `ConceptSelector.score` can give a concept, computed from its
    /// component maxima so a bonus added later can never silently outgrow the capstone
    /// tiers (engine-11-4): the larger of urgency + frontier fit and the governor's
    /// multiplied urgency (it zeroes frontier), plus leverage, confusion, the stall
    /// bonus and the larger of the lapsed / unfinished bonuses (a concept earns one).
    /// 6.3 today. The tiers were once hand-sized against 4.8, and the lapsed bonus
    /// (engine-8-3) quietly took a lapsed prerequisite of a stalled skill past them.
    static let rankerScoreCeiling: Double = {
        let w = ConceptSelectionWeights.tuning
        let fit = max(w.urgency + w.frontier, w.urgency * governorUrgencyMultiplier)
        return fit + w.leverage + w.confusion + stallPrerequisiteBonus
            + max(lapsedConceptBonus, unfinishedConceptBonus)
    }()
    /// Lowest score `ConceptSelector.score` can give: the repeat damp at its full
    /// penalty, every other term zero (-0.5 today, engine-11-4).
    static let rankerScoreFloor: Double = -ConceptSelectionWeights.tuning.repeatDamp * repeatDampSameSessionPenalty
    /// How far each capstone tier clears the ranker's full spread (engine-11-4).
    static let capstoneTierMargin: Double = 0.2
    /// Capstone tier bonus for any learning concept — sized above the ranker's full
    /// score SPREAD (`rankerScoreCeiling` − `rankerScoreFloor`, 6.8 today) so learning
    /// concepts always outrank mastered ones (engine-11-4).
    static let capstoneLearningWeight: Double = rankerScoreCeiling - rankerScoreFloor + capstoneTierMargin
    /// Extra capstone tier bonus for learning concepts at/above the trending floor
    /// (same sizing rule, so trending concepts always come first).
    static let capstoneTrendingWeight: Double = rankerScoreCeiling - rankerScoreFloor + capstoneTierMargin

    // MARK: Concept ranking (Pass 2 — frontier fit)
    /// CEFR bands BELOW the learner's own level at which frontier fit falls to zero.
    /// Material below the learner is merely easy, so the taper down is gentle.
    static let frontierLevelSpanBelow: Double = 3.0
    /// CEFR bands ABOVE the learner's own level at which frontier fit falls to zero.
    /// Material above the learner is material they cannot yet answer, so the taper up
    /// is steep: at 1.0 a concept one whole band above the learner earns no frontier
    /// credit at all (engine-8-1 — the term used to be one-sided, so a declared
    /// beginner was taught B1 grammar in week two while a third of the core A1 skills
    /// were never a lesson target in sixty days).
    static let frontierLevelSpanAbove: Double = 1.0

    // MARK: Engine — level, probes, confusion (round 10)
    /// Highest CEFR band a blind-spot probe may open while reading is still locked.
    /// A probe answer seeds the probed skill's whole curriculum, so probing above A1
    /// inside Foundation taught B1 grammar to a declared beginner and inflated θ to
    /// B1 on that material (engine-10-1). A2 arrives through the bridge at unlock.
    static let foundationProbeMaxLevel: CEFRLevel = .A1
    /// Lowest ability θ that reads as each CEFR band (A1 has no floor). The θ → band
    /// map lived as literals in `ConceptSelector.level(forTheta:)` (engine-10-2 / engine-10-7).
    static func levelThetaFloor(for level: CEFRLevel) -> Double {
        switch level {
        case .A1: return -.infinity
        case .A2: return -0.4
        case .B1: return 0.4
        case .B2: return 1.2
        case .C1: return 2.0
        case .C2: return 2.6
        }
    }
    /// How far θ must clear a band edge before the REPORTED band moves across it, in
    /// either direction. θ settles near an edge for a steady learner, and a bare
    /// threshold flipped the level badge between A2 and B1 every few days (engine-10-2).
    static let levelHysteresis: Double = 0.1
    /// Correct answers in a row, all given after the last mix-up, that retire a
    /// confusion link: it stops ranking its concept and stops naming the partner (engine-10-3).
    static let confusionClearStreak: Int = 3
    /// Mix-ups with the same partner before the reason may say "you keep confusing";
    /// a single one reads as having mixed them up before (engine-10-3).
    static let confusionRepeatPicksFloor: Int = 2
    /// Share of a skill's content items a learner must already hold before items
    /// added to that skill later are delivered to them at launch; below it (one
    /// placement-miss item, say) the skill waits for its own seeding path (engine-10-6).
    /// The same share is the line below which a concept does NOT yet hold its
    /// curriculum, so its first evidence or a probe seeds the rest (engine-11-1).
    static let foundationTopUpSeededShare: Double = 0.5

    // MARK: Engine — ranker and scheduler literals (round 11, engine-11-6)
    /// Days overdue at which a concept's urgency saturates at 1.0 (`ConceptSelector.urgencyScore`).
    static let urgencySaturationDays: Double = 7
    /// Repeat-damp penalty for a concept taught this very session (multiplies the repeatDamp weight).
    static let repeatDampSameSessionPenalty: Double = 1.0
    /// Repeat-damp penalty for a concept taught in the previous session (none after that).
    static let repeatDampPreviousSessionPenalty: Double = 0.5
    /// Recall probability the FSRS scheduler aims for when it sets the next review.
    static let fsrsRequestRetention: Double = 0.9
    /// Floor on stability (days) inside the retrievability curve, so a tiny stability never divides by ~0.
    static let fsrsRetrievabilityStabilityFloor: Double = 0.1
    /// Shortest interval (days) the FSRS scheduler ever sets (about ten hours).
    static let fsrsMinIntervalDays: Double = 0.4
    /// Lowest and highest card difficulty on the FSRS 1…10 scale.
    static let fsrsDifficultyRange: ClosedRange<Double> = 1...10
    /// Recall estimate of a gap with no FSRS state and no correct streak (legacy records).
    static let legacyRecallBase: Double = 0.4
    /// Recall estimate added per consecutive correct answer on a gap with no FSRS state.
    static let legacyRecallPerCorrect: Double = 0.12
    /// Ceiling on the recall estimate of a gap with no FSRS state.
    static let legacyRecallCeiling: Double = 0.95
    /// IRT difficulty of the inline fallback curriculum's items (A1, `diff: okay`),
    /// used only when the content file is missing.
    static let fallbackCurriculumIrtDifficulty: Double = -0.9

    // MARK: Lesson shape (Pass 2 — request-level sizes)
    /// Items in a smart (Home "Learn") lesson.
    static let lessonSize: Int = 7
    /// Floor applied to any requested lesson size so a lesson is never degenerate.
    static let minLessonSize: Int = 3
    /// Items when the learner scopes a lesson themselves (deck, category, review set, pattern).
    static let scopedLessonSize: Int = 8
    /// Share of smart-lesson slots reserved for the target concept's own gaps.
    static let targetRatio: Double = 0.65
    /// Slots a smart lesson holds back for interleaved review of OTHER concepts, so
    /// spine + check-ins can never consume the whole lesson (blocked practice only).
    static let reviewSlotsPerLesson: Int = 2
    /// How far ahead (days) a gap still counts as "due" for interleaved review.
    static let dueWindowDays: Double = 3.0
    /// Blind-spot probe cadence in sessions (0 disables probes).
    static let probeEveryNSessions: Int = 3
    /// Cap on teaching skill cards shown before practice.
    static let maxConceptCards: Int = 4
    /// Misses (FSRS lapses — wrong answers, not reviews) an overdue item needs
    /// before its reason reads "you've missed this N×".
    static let repeatedMissReasonFloor: Int = 2

    // MARK: Instrumentation (Pass 2)
    /// Most recent selections kept in the in-memory SelectionLog.
    static let selectionLogCapacity: Int = 200

    // MARK: Activity time crediting (Prompt E)
    /// Minimum seconds in an activity surface before any minute is credited.
    static let minActivitySeconds: Double = 20

    // MARK: Store persistence & data safety (Package A)
    /// Seconds a `save()` waits for further mutations before writing to disk (coalesced writes).
    static let saveCoalesceInterval: TimeInterval = 0.25
    /// Most recent error records kept; older ones are dropped.
    static let errorHistoryCap: Int = 500
    /// Days of per-day activity / lesson minute history kept (lifetime totals are kept separately).
    static let activityHistoryDays: Int = 90
    /// Starting IRT ability before placement: the centre of A1 (Home shows "Not placed"
    /// until placement). It was 0.2, so an unplaced learner read as A2 everywhere the
    /// engine reads the level: the first-session starter band, pool requests, level fit
    /// (engine audit C6; the spec starts an unknown level at the beginner band).
    static let defaultAbilityTheta: Double = -0.8
    /// Quiet period after the last local change before the cloud snapshot is uploaded.
    /// Well above the gap between two answers, so a lesson uploads once at the end
    /// (`AppStore.flushToCloud`) instead of re-sending the whole record per answer (store-2-2).
    static let cloudPushDebounce: TimeInterval = 20
    /// Seconds a reconcile waits for an upload that is already in flight before it
    /// reads the row anyway. Reading past a live upload gets the pre-upload row
    /// while that upload's sync markers describe the post-upload one (store-7-1).
    static let cloudPushSettleTimeout: TimeInterval = 5
    /// Seconds between polls while one cloud operation waits for another to finish.
    static let cloudPushSettlePoll: TimeInterval = 0.05
    /// How far apart two sync-marker timestamps may sit and still count as the same
    /// instant. A marker round-trips through `timeIntervalSince1970` on its way to
    /// `UserDefaults`, which loses ~1e-7 s; a millisecond absorbs that while staying
    /// far below the gap between two real learner actions (store-8-1).
    static let markerInstantTolerance: TimeInterval = 0.001
    /// Seconds a foreground reconcile is skipped for after the last one finished (store-10-4).
    static let cloudForegroundReconcileMinInterval: TimeInterval = 60
    /// Total attempts for one reconcile read of the cloud row before it is reported as failed (store-10-4).
    static let cloudFetchAttempts: Int = 3
    /// Seconds before the second cloud read attempt; doubles on each further attempt (store-10-4).
    static let cloudFetchRetryBaseDelay: TimeInterval = 0.5
    /// Lowest IRT ability a missed answer can push the learner's estimate down to (store-10-4).
    static let abilityThetaFloor: Double = -3
    /// Highest IRT ability a correct answer can raise the learner's estimate to (store-10-4).
    static let abilityThetaCeiling: Double = 3
    /// Starting IRT ability a placement result sets for each CEFR band (store-10-4).
    static func placementTheta(for level: CEFRLevel) -> Double {
        switch level {
        case .A1: return -0.8
        case .A2: return 0.0
        case .B1: return 0.8
        case .B2: return 1.5
        case .C1: return 2.2
        case .C2: return 2.8
        }
    }
    /// Fewest multiple-choice options, shown to a learner below the first threshold (store-10-4).
    static let mcOptionCountMin: Int = 3
    /// Ability thresholds, ascending; each one crossed adds one multiple-choice option (store-10-4).
    static let mcOptionCountThresholds: [Double] = [-0.5, 0.8, 1.6]

    // MARK: XP (Package A16 / C25)
    /// XP awarded per correct answer.
    static let xpPerCorrect: Int = 10
    /// XP awarded when a lesson is completed (not abandoned).
    static let xpPerLessonComplete: Int = 20
    /// Extra XP awarded on top of `xpPerLessonComplete` for a finished capstone.
    static let xpCapstoneBonus: Int = 50

    // MARK: Hearts (Package A16 / C5 — hearts are real)
    /// Hearts a lesson starts with; the lesson ends with a recap when they reach zero.
    /// A scheduled lesson runs ~14 questions, so this has to survive a normal
    /// beginner's miss rate — at three, a lesson at 80 % first-try accuracy ended
    /// early more often than it finished, and an ended lesson counts for nothing.
    static let lessonHearts: Int = 5
    /// Whether the stepped-down remedial retry costs a heart too (it does not: the
    /// miss it comes from already cost one, and charging twice ends the lesson on
    /// the very item the learner is being given a second look at).
    static let remedialMissCostsHeart: Bool = false
    /// The capstone quiz is a delayed mixed test, not a drill: it never ends early on hearts.
    static let capstoneHasHearts: Bool = false

    // MARK: Captured-gap difficulty (Package A16 / E7)
    /// IRT difficulty a learner-captured item gets from its CEFR level (a learner placed
    /// at that level has ≈50 % success on it).
    static func irtDifficulty(for level: CEFRLevel) -> Double {
        switch level {
        case .A1: return -0.8
        case .A2: return 0.0
        case .B1: return 0.8
        case .B2: return 1.5
        case .C1: return 2.2
        case .C2: return 2.8
        }
    }
    /// IRT difficulty bump applied on top of the level for a `.hard` capture tag.
    static let irtHardBump: Double = 0.4
    /// IRT difficulty bump (negative) for an `.easy` capture tag.
    static let irtEasyBump: Double = -0.3
    /// IRT difficulty of a Foundation content item of each band (`diff: okay`), before
    /// the `irtHardBump` / `irtEasyBump` tag. Teaching items sit below a capture of the
    /// same band (`irtDifficulty(for:)`), 0.6 θ apart per band. Every non-A1 skill
    /// used to get the A2 value, so B1 grammar was scored easier than an A2 capture
    /// while the same concept's probe was scored as B1 (engine-10-7). B1's `okay`
    /// ceiling (b + `thetaEvidenceCeiling`) stays inside B1; only `hard` B1 items
    /// can carry ability past it.
    static func foundationIrtDifficulty(for level: CEFRLevel) -> Double {
        switch level {
        case .A1: return -1.1
        case .A2: return -0.5
        case .B1: return 0.1
        case .B2: return 0.7
        case .C1: return 1.3
        case .C2: return 1.9
        }
    }

    // MARK: FSRS memory model (Package B1 / B2)
    /// Difficulty a card starts at after a `.good` first answer (the neutral point; 1…10 scale).
    static let fsrsNeutralDifficulty: Double = 5.0
    /// Difficulty moved per grade step away from `.good` in `FSRS.makeInitialState` (again +2 steps,
    /// hard +1, easy −1). Every real gap starts from the `.again` value (`makeUnseenState`, difficulty 7);
    /// its first answer then steps by `fsrsDifficultyStep` like any review (engine-10-8).
    static let fsrsInitialDifficultyStep: Double = 1.0
    /// Difficulty moved per grade step away from `.good` (again +2 steps, hard +1, easy −1).
    static let fsrsDifficultyStep: Double = 0.1
    /// Stability (days) a card starts with after its first answer, by grade — the
    /// first answer on an unseen gap (`FSRS.review` with zero reps, engine-10-8).
    static func fsrsInitialStability(for grade: ReviewGrade) -> Double {
        switch grade {
        case .again: return 0.4
        case .hard: return 1.2
        case .good: return 2.6
        case .easy: return 5.8
        }
    }
    /// Stability growth multiplier for a `.hard` success (below 1: a hard hit grows less).
    static let fsrsHardPenalty: Double = 0.8
    /// Stability growth multiplier for an `.easy` success (above 1: an easy hit grows more).
    static let fsrsEasyBonus: Double = 1.3
    /// Exponential scale of the growth term per point of difficulty headroom below the ceiling.
    static let fsrsGrowthScale: Double = 0.4
    /// Difficulty at which the growth term's headroom reaches zero (one above the 1…10 scale).
    static let fsrsGrowthDifficultyCeiling: Double = 11
    /// How much a success at LOW retrievability (a hard-won recall) boosts growth: 1 + w·(1 − r).
    static let fsrsGrowthRetrievabilityWeight: Double = 2
    /// Overall rate the growth term is applied to stability on a success.
    static let fsrsGrowthRate: Double = 0.1
    /// Difficulty a card drifts toward on every `.good` answer (below neutral so cards ease over time).
    static let fsrsDifficultyMeanReversion: Double = 4.0
    /// Fraction of the distance to `fsrsDifficultyMeanReversion` closed per `.good` answer.
    static let fsrsDifficultyReversionRate: Double = 0.1
    /// Base multiplier applied to stability on a lapse (`.again`) — a miss always shortens the interval.
    static let fsrsLapseFactorBase: Double = 0.5
    /// Per difficulty point above neutral the lapse multiplier shrinks by this fraction (harder cards lose more).
    static let fsrsLapseDifficultyShape: Double = 0.05
    /// A lapse when recall was already unlikely (low retrievability) is expected: the multiplier grows by up to this fraction.
    static let fsrsLapseRetrievabilityShape: Double = 0.3
    /// Hard cap on the lapse multiplier so post-lapse stability is always strictly below the previous value.
    static let fsrsLapseMaxRatio: Double = 0.7
    /// Absolute ceiling (days) on post-lapse stability. The multiplicative lapse is a
    /// fraction of the OLD stability, so a card drilled past ~10 reviews came back
    /// months later even though the learner had just proved they had forgotten it
    /// (engine-8-2). A miss puts an item back inside a few days, whatever it was worth.
    static let fsrsPostLapseMaxDays: Double = 3
    /// Floor on stability (days) so the curve never collapses to zero.
    static let fsrsMinStability: Double = 0.1

    // MARK: Gap mastery and evidence (Package B2 / B3)
    /// Consecutive correct answers that mark a gap mastered (the badge; it stays on the FSRS schedule).
    static let gapMasteryStreak: Int = 5
    /// A mastered gap is practicable again once its recall probability drops below this (or it is due).
    static let masteredRecallFloor: Double = 0.85
    /// IRT ability gain per correct answer, scaled by (1 − P(success)).
    static let thetaGainOnCorrect: Double = 0.06
    /// IRT ability loss per miss, scaled by P(success).
    static let thetaLossOnMiss: Double = 0.05
    /// How far above an ITEM's own IRT difficulty a correct answer on it may push ability.
    /// Answering easy items forever is not evidence of a higher level, so the gain stops
    /// at `item.irtDifficulty + this`; only harder material can carry the learner further.
    static let thetaEvidenceCeiling: Double = 1.0
    /// Concept-evidence multiplier for an item tagged `.hard` at capture.
    static let hardItemEvidenceWeight: Double = 1.3
    /// Concept-evidence multiplier for an item tagged `.easy` at capture.
    static let easyItemEvidenceWeight: Double = 0.8

    /// FSRS grade derived from HOW an answer was produced: recognition formats earn at
    /// most `.hard`, multiple choice `.good`, first-try production `.easy`; a retry of
    /// any format steps one grade down; every miss is `.again`.
    static func gradeMapping(format: AnswerFormat, correct: Bool, firstTry: Bool) -> ReviewGrade {
        guard correct else { return .again }
        switch format {
        case .match, .trueFalse:
            return .hard
        case .multipleChoice, .probe, .converse:
            return firstTry ? .good : .hard
        case .fillBlank, .arrange, .translation, .speaking:
            return firstTry ? .easy : .good
        }
    }

    /// Whether an answer in this format may stand as a CHECK-IN on a mastered concept.
    /// A check-in is a deliberate probe of a skill the engine believes is held, so its
    /// outcome is trusted twice over: a miss weighs `checkInMissWeight`, shortens the
    /// concept's check-in interval, and enters the retention governor's window. Free
    /// speech and conversation are improvisation under pressure — a learner slips there
    /// on things they would never miss on a graded item — so that evidence is too noisy
    /// to carry a check-in's authority, and booking it as one let a chatty session trip
    /// the governor and stop new material entirely (talkmedia-6-2). Listed exhaustively
    /// so a new format has to make this choice on purpose.
    static func isCheckInFormat(_ format: AnswerFormat) -> Bool {
        switch format {
        case .speaking, .converse: return false
        case .multipleChoice, .fillBlank, .trueFalse, .translation, .arrange, .match, .probe: return true
        }
    }

    /// How much concept evidence one answer in a format carries (production > recognition).
    static func formatEvidenceWeight(_ format: AnswerFormat) -> Double {
        switch format {
        case .trueFalse: return 0.5
        case .match: return 0.6
        case .multipleChoice: return 0.8
        case .fillBlank: return 1.0
        case .translation, .arrange: return 1.2
        case .probe: return 1.0
        case .speaking: return 1.0
        case .converse: return 0.8
        }
    }

    // MARK: Concept estimator (Pass 3 F3/F2 — Package B5)
    /// Recency λ: before every observation the Beta evidence decays toward the (1, 1)
    /// prior — alpha = 1 + (alpha − 1)·λ — so old answers count less than new ones.
    ///
    /// Wave 2 (owner, 8 December 2026): 0.85 → 0.93. Earning now asks for an estimate of
    /// `masteryEarnThreshold` (0.85); at the old λ a streak at weight w topped out below
    /// that for every w under 0.7, so a concept answered only in true/false, match or an
    /// easy item could never be mastered (`masteryReachableWeightFloor`,
    /// `EvidenceWeightFloorTests`). At 0.93 the floor is ≈ 0.33 (lowest shipped weight
    /// 0.40), the steady state of "recent accuracy p" is (0.07 + p)/1.14 — earning wants
    /// ≈ 90% recent accuracy, slipping (`masterySlipThreshold`) sets in below ≈ 61% —
    /// and the estimator remembers about the last 14 answers.
    static let evidenceRecency: Double = 0.93
    /// Mastery (alpha / (alpha + beta)) at or above which the ENGINE believes a concept
    /// is mastered (`Concept.state`): what drives selection, check-ins and the readiness
    /// gates. Never shown: what the learner sees as "mastered" is the rule's
    /// (`MasteryRule`, `masteryEarnThreshold` with hysteresis), so two quick misses that
    /// flip this belief only make the engine re-check the skill quietly.
    static let masteryThreshold: Double = 0.75
    /// The estimate at or above which a concept EARNS mastery under the rule (wave 2,
    /// owner, 8 December 2026: "roughly 85%"), with the observation floor and the proof.
    static let masteryEarnThreshold: Double = 0.85
    /// Hysteresis (wave 2): mastery the rule has counted is HELD (`Concept.holdsMastery`)
    /// until the estimate falls below this line…
    static let masterySlipThreshold: Double = 0.6
    /// …after at least this many graded answers since the estimate last stood at the
    /// earn line. One or two misses never take mastery away. Once slipped ("needs a
    /// refresh"), the concept is mastered again as soon as the estimate is back at
    /// `masteryEarnThreshold`: its proof is kept, so no fresh second day is asked.
    static let masterySlipMinAnswers: Int = 4
    /// Raw, undecayed observations a concept needs before it can read as mastered.
    static let minObservations: Double = 4
    /// The evidence weight below which a concept can NEVER be mastered, however many
    /// perfect answers it receives. `recordConceptAnswer` decays before it adds, so an
    /// unbroken correct streak at weight w drives alpha to its fixed point
    /// 1 + w/(1 − `evidenceRecency`) with beta at 1, and mastery converges to a
    /// CEILING rather than climbing to 1. Setting that ceiling equal to
    /// `masteryEarnThreshold` and solving gives this floor; a weight at or under it makes
    /// mastery unreachable in principle.
    ///
    /// Derived, never a literal, so it tracks the two constants it depends on. Every
    /// shipped weight product clears it today (the lowest, true/false on an item
    /// tagged easy, is 0.40 against a floor of ≈ 0.33) — but the margin is small and
    /// invisible at the call site. It matters most for any future rule that would
    /// SCALE evidence by how much the source is trusted: discounting a captured or
    /// self-saved item by a factor is exactly what pushes a weak format under the
    /// floor and makes that concept permanently unmasterable. Spend trust on
    /// certification, selection and counting; never on this weight.
    /// `EvidenceWeightFloorTests` holds the line.
    static var masteryReachableWeightFloor: Double {
        (1 - evidenceRecency) * (2 * masteryEarnThreshold - 1) / (1 - masteryEarnThreshold)
    }

    // MARK: Check-ins on mastered concepts (Pass 3 F4/F6 — Package B6/B7)
    /// Evidence multiplier for a MISS on a check-in (an answer on a concept that was mastered when selected).
    static let checkInMissWeight: Double = 2
    /// A mastered concept is due for a check-in once any reviewed core gap's recall drops below this.
    static let checkInRetrievability: Double = 0.8
    /// Days until the first check-in after a concept is mastered (the adaptive interval's start).
    static let checkInInitialDays: Double = 7
    /// Interval multiplier after a passed check-in.
    static let checkInGrowth: Double = 1.5
    /// Interval divisor after a missed check-in.
    static let checkInMissDivisor: Double = 2
    /// Shortest check-in interval (days) a run of misses can produce.
    static let checkInMinDays: Double = 1
    /// Longest check-in interval (days) a run of passes can produce.
    static let checkInMaxDays: Double = 60
    /// Days until a placement-seeded (provisional) mastery is first verified by a check-in —
    /// and between its verification check-ins until it has passed enough of them.
    static let seedVerificationDays: Double = 3
    /// Consecutive passed check-ins a provisional seed needs before it counts as verified
    /// and joins the normal check-in ladder (one lucky multiple-choice answer is not proof).
    static let seedVerificationPasses: Int = 3
    /// Check-in items a smart lesson carries at most (one item per mastered concept).
    static let checkInsPerLesson: Int = 2

    // MARK: Retention governor (Pass 3 F6 — Package B8)
    /// Rolling window of check-in outcomes the governor judges.
    static let governorWindow: Int = 12
    /// Check-in pass rate below which the governor engages.
    static let governorPassFloor: Double = 0.6
    /// Check-ins the window must hold before the governor can engage at all.
    static let governorMinSamples: Int = 6
    /// Urgency weight multiplier while the governor is active (frontier weight goes to 0).
    static let governorUrgencyMultiplier: Double = 2

    // MARK: Placement seeding (Pass 3 F5 — Package B9)
    /// Items the adaptive placement asks per concept before it trusts a "knows it" read.
    static let placementProbesPerConcept: Int = 3
    /// Fewest placement items asked before the staircase may stop.
    static let placementMinItems: Int = 6
    /// Most placement items asked before the staircase stops regardless.
    static let placementMaxItems: Int = 12
    /// Alpha evidence a placement seed adds to a concept the learner answered every
    /// probe on (`placementProbesPerConcept`, no miss) — blended, never hard-set; reads
    /// as provisional mastery.
    static let placementSeedAlpha: Double = 4
    /// Ceiling on alpha a placement seed can raise a concept to (repeat placements stop stacking here).
    static let placementSeedAlphaCap: Double = 9
    /// Alpha evidence a band-INFERRED seed adds to a never-observed concept (at or below
    /// a cleared band but not fully probed). It reads as `.learning` — a head start,
    /// never mastery: the weight is booked as `Concept.inferredObservations`, so it
    /// never pays toward the `minObservations` floor (engine-9-3).
    static let placementInferredAlpha: Double = 2
    /// Real Foundation items seeded per concept the placement missed a probe on. The
    /// probe itself is a cloze stem, never a headword, so it can't become a card.
    static let placementMissSeedItems: Int = 1

    // MARK: Foundation pacing (Pass 3 F1 — Package B10)
    /// Short lessons the daily plan asks of a learner whose reading is still locked.
    static let foundationLessonsPerDay: Int = 3

    // MARK: In-session concept release (Pass 3 F7 — Package B11)
    /// Consecutive first-try correct answers on one concept after which the lesson
    /// drops that concept's remaining items and backfills from review. Answers on
    /// words the lesson just taught do not count (lesson-11-3).
    static let conceptReleaseStreak: Int = 3

    // MARK: Stalls (Package B14/B15)
    /// Consecutive lessons a concept can be the target without its mastery state
    /// changing before it counts as stalled.
    static let stallAttempts: Int = 3
    /// Score bonus the selector adds to the unmastered prerequisites of a stalled concept.
    static let stallPrerequisiteBonus: Double = 1.5
    /// Score bonus for a taught, never-mastered concept left unfinished, until mastered or stalled (engine-8-3).
    static let unfinishedConceptBonus: Double = 0.5
    /// Days without any evidence after which a taught, unmastered concept counts as left unfinished (engine-8-3).
    static let unfinishedReturnDays: Double = 3
    /// Days without any evidence after which a STALLED, unmastered concept comes back with `unfinishedConceptBonus` (engine-12-1).
    static let stalledReturnDays: Double = 7
    /// Score bonus for a concept that lost practice-earned mastery, until it is re-earned or stalls (engine-8-3).
    static let lapsedConceptBonus: Double = 1.5

    // MARK: Engine metrics (Package B14)
    /// Most recent per-lesson metric snapshots kept in the MetricsLog.
    static let metricsLogCapacity: Int = 180

    // MARK: Retention analytics (Package B4)
    /// Recall probability at or above which a reviewed gap reads as "fresh".
    static let retentionFreshFloor: Double = 0.8
    /// Recall probability at or above which a reviewed gap reads as "fading" (below: "at risk").
    static let retentionFadingFloor: Double = 0.5
    /// Average recall (0…100) at or above which gap health reads "Healthy".
    static let gapHealthHealthyFloor: Int = 70
    /// Average recall (0…100) at or above which gap health reads "Needs attention" (below: "At risk").
    static let gapHealthAttentionFloor: Int = 50
}

// MARK: - Selection weights (Prompt 4) — NOT FINAL, tune live during testing

/// All concept-ranking weights live here, deliberately exposed and deliberately not
/// final. Adjust these against a real learner; do not bury them in the engine.
/// Injectable so tests and the headless driver can pin them.
nonisolated struct ConceptSelectionWeights {
    var urgency: Double = 1.0       // overdue-ness of the concept's gaps
    var leverage: Double = 0.6      // how many other concepts it unlocks
    var frontier: Double = 0.8      // fit to the edge of current ability
    var confusion: Double = 0.7     // pressure from active confusion links
    var repeatDamp: Double = 0.5    // damp concepts taught very recently

    static let tuning = ConceptSelectionWeights()
}

/// Lesson shape knobs the selector and assembler share. Defaults come from the
/// named `Tuning` constants above; the struct exists so tests can override them.
nonisolated struct LessonAssemblyConfig {
    var lessonSize: Int = Tuning.lessonSize
    var targetRatio: Double = Tuning.targetRatio
    var reviewSlots: Int = Tuning.reviewSlotsPerLesson
    var dueWindowDays: Double = Tuning.dueWindowDays
    var probeEveryNSessions: Int = Tuning.probeEveryNSessions
    var maxConceptCards: Int = Tuning.maxConceptCards

    static let tuning = LessonAssemblyConfig()
}

// MARK: - Per-package extension blocks (concurrent editing: each package edits ONLY its own block)

nonisolated extension Tuning {
    // MARK: Package C — lesson loop constants
    /// Correct answers a gap needs inside one lesson to count as "mastered" for the session (questions per ordinary gap).
    static let masteryTarget: Int = 2
    /// Consecutive correct answers (gap evidence) from which a gap is asked in production formats (translation / arrange).
    static let productionEvidenceFloor: Int = 3
    /// Stepped-down remedial questions a gap can get in one lesson after misses (capstones get none).
    static let maxRemedialsPerGap: Int = 2
    /// Seconds the AI question writer may take before the lesson falls back to the local scheduler.
    static let lessonGenerationTimeout: TimeInterval = 10
    /// "Show me" reveals a lesson allows before the button is spent (C12).
    static let hintsPerLesson: Int = 3
    /// Fewest non-probe gaps with distinct English a lesson needs before a match-the-pairs interstitial is added.
    static let matchInterstitialMinGaps: Int = 3
    /// Pairs in a match-the-pairs interstitial.
    static let matchGroupSize: Int = 4
    /// Fewest tokens an example sentence needs to be offered as arrange-the-words.
    static let arrangeMinTokens: Int = 3
    /// Most tokens an example sentence may have to be offered as arrange-the-words.
    static let arrangeMaxTokens: Int = 9
    /// Floor on multiple-choice options regardless of the ability-flexed count.
    static let minMultipleChoiceOptions: Int = 3
    /// Combo length from which a correct answer earns `comboMidMultiplier` XP.
    static let comboMidStreak: Int = 3
    /// Combo length from which a correct answer earns `comboHighMultiplier` XP.
    static let comboHighStreak: Int = 5
    /// XP multiplier at `comboMidStreak`.
    static let comboMidMultiplier: Double = 1.5
    /// XP multiplier at `comboHighStreak`.
    static let comboHighMultiplier: Double = 2.0
    /// A "Show me" reveal is an admitted "I don't know": recorded as a miss, never a lost heart (C12).
    static let revealCostsHeart: Bool = false
    /// A missed blind-spot probe diagnoses an untaught concept; it never costs a heart (C19).
    static let probeMissCostsHeart: Bool = false
    /// Questions between a miss and its stepped-down remedial (C6); never past the trailing probes.
    static let remedialSpacing: Int = 2
    /// Word cards shown in the teaching stage before practice (never-reviewed items first).
    /// Never below the largest lesson: a lesson item without a card is a word the
    /// learner first meets as a question, so the cap tracks the lesson sizes.
    static let teachingWordCards: Int = max(Tuning.lessonSize, Tuning.scopedLessonSize)
    /// A stored concept description shorter than this is "thin": the AI summary may replace it only when the content has no teaching block (C17).
    static let thinExplanationLength: Int = 40
    /// Seconds a "Mastered!" / "moving on" flash stays on screen during practice.
    static let lessonFlashSeconds: Double = 1.4
    /// First-attempt accuracy (percent) from which the completion screen praises the lesson.
    static let lessonPraiseAccuracy: Int = 80
    /// First-attempt accuracy (percent) from which the completion screen calls it solid work (below: "keep going").
    static let lessonEncourageAccuracy: Int = 50
    /// Every lesson that ended at zero hearts counts toward the day's lesson count and earns the finishing XP (it does not — see `heartsOutCompletionFraction` for the one that does).
    static let outOfHeartsCountsAsComplete: Bool = false
    /// Share of a lesson's scheduled questions a hearts-out recap must have answered to still count toward the day (a lesson worked almost to the end is not "nothing done today"; one abandoned early is).
    static let heartsOutCompletionFraction: Double = 0.75
    /// Most foreground minutes one lesson can credit (lesson time follows the activity rule: nothing under `minActivitySeconds`, rounded, capped) — C14 / D9.
    static let lessonCreditCapMinutes: Int = 30
}

nonisolated extension Tuning {
    // MARK: Package D-home — Home screen, daily plan, gates constants
    // (append `static let` constants here, one-line comment each)
    /// A single activity session can earn at most (plan target × this) minutes — a surface left open never pads the day (D9).
    static let activityCreditCapMultiplier: Double = 2
    /// Fewest paced lessons the plan asks for on a day once reading is unlocked (post-unlock pacing floor).
    static let unlockedLessonsPerDayMin: Int = 1
    /// Streak length the Home greeting starts calling "momentum".
    static let streakMomentumDays: Int = 3
    /// Streak length the Home greeting calls a strong run.
    static let streakStrongDays: Int = 7
    /// Granularity the daily plan prescribes minutes in: rows are whole blocks of
    /// this many minutes, and the plan's total never exceeds the learner's budget.
    static let planMinuteBlock: Int = 5
    /// Seconds a Home toast (empty-lesson headline, capture summary) stays on screen.
    static let homeToastSeconds: Double = 2.6
    /// How long the memoised "next Smart target" stays usable with no store mutation.
    /// The selection itself only moves when the store changes — except for a review
    /// falling due, which is pure clock — so this bounds how stale the Foundation
    /// card's target name can get while Home re-renders.
    static let smartTargetCacheSeconds: Double = 60

    // firstrun-10-8: the daily plan's tilt and the readiness gate's thresholds used to
    // be literals in DailyPlanConfig, DailyPlanEngine.categoryPrior and ReadinessConfig.
    /// Top-ranked concepts whose modality affinities tilt the day's plan.
    static let planTopConceptCount: Int = 6
    /// Ceiling on how far a concept's observed gap sources can tilt it away from its category prior.
    static let planObservedBlendMax: Double = 0.7
    /// Gaps a concept needs before its observed gap sources dominate its category prior.
    static let planObservedSmoothing: Double = 3.0
    /// Share of the day spread evenly over every chosen activity, so none gets nothing (non-punitive).
    static let planUniformFloor: Double = 0.2
    /// Category prior: where vocabulary is best practised (share per activity, sums to 1).
    static let planPriorVocabulary: [LearningModality: Double] = [.reading: 0.7, .listening: 0.15, .watching: 0.15]
    /// Category prior: where grammar is best practised (share per activity, sums to 1).
    static let planPriorGrammar: [LearningModality: Double] = [.reading: 0.7, .watching: 0.2, .speaking: 0.1]
    /// Category prior: where pronunciation is best practised (share per activity, sums to 1).
    static let planPriorPronunciation: [LearningModality: Double] = [.speaking: 0.5, .listening: 0.5]
    /// Category prior: where phrasing is best practised (share per activity, sums to 1).
    static let planPriorPhrasing: [LearningModality: Double] = [.reading: 0.4, .watching: 0.4, .speaking: 0.2]
    /// Category prior: where register is best practised (share per activity, sums to 1).
    static let planPriorRegister: [LearningModality: Double] = [.reading: 0.4, .watching: 0.4, .speaking: 0.2]
    /// Verified base-concept coverage at which Reading unlocks for authentic content.
    static let readingUnlockCoverage: Double = 0.5
    /// Verified base-concept coverage at which Reading enters the scaffolded bridge.
    static let readingBridgeCoverage: Double = 0.3
    /// Verified base-concept coverage at which the higher activities open outright (a strong knower skips ahead).
    static let higherUnlockCoverage: Double = 0.85
    /// Demonstrated Reading minutes that open the higher activities once Reading is unlocked.
    static let higherDemonstratedMinutes: Int = 15
}

nonisolated extension Tuning {
    // MARK: Package D-flow — placement, preferences, deck/gap-map/retention constants
    /// Days ahead a gap counts as "Coming up" (due within the window, not due now) — D13.
    static let upcomingWindowDays: Double = 3
    /// Seeded Foundation items released as due per day, in concept order (≈ two
    /// concepts' worth); the rest stagger out day by day so day one never shows "380 due" — D3.
    static let foundationSeedBatch: Int = 20
    /// Days-per-week goals the preferences screen offers (D11).
    static let weeklyGoalChoices: [Int] = [3, 4, 5, 6, 7]
    /// Gap cards the deck previews inline before it offers "See all N" (the rest
    /// expand in place and lazily, so a Foundation deck of several hundred cards
    /// never renders behind the sections below it).
    static let deckPreviewCount: Int = 12
    /// Consecutive lowest-band misses in ONE category (vocabulary or grammar) before the
    /// placement stops asking that category; the learner is a true beginner only when
    /// every category has bottomed out — a weak grammar never hides a strong vocabulary (D6/B9).
    static let placementBottomOutMisses: Int = 2
    /// Items a band the BANK CANNOT PROBE IN FULL still needs before an all-correct
    /// run clears it (D6/round 3). The top band holds only a couple of hand-written
    /// items — fewer than `placementProbesPerConcept` — so without this no answer,
    /// however strong, could ever place a learner above the highest band the content
    /// covers. Two clean answers on the only items that exist is the bar.
    static let placementThinBandMinItems: Int = 2
    /// The band (A2) the placement staircase starts at (firstrun-11-8).
    static let placementStartBand: Int = 2
    /// The lowest staircase band, A1 in `AssessmentService.level(forBand:)` (firstrun-11-8).
    static let placementMinBand: Int = 1
    /// The highest staircase band, B2 in `AssessmentService.level(forBand:)` (firstrun-11-8).
    static let placementMaxBand: Int = 4
    /// Share of a fully probed band's items answered correctly that clears the band (firstrun-11-8).
    static let placementBandClearRatio: Double = 0.5
    /// Minutes a day the "light" time budget lets the plan prescribe (firstrun-10-8).
    static let timeBudgetLightMinutes: Int = 10
    /// Minutes a day the "standard" time budget lets the plan prescribe (firstrun-10-8).
    static let timeBudgetStandardMinutes: Int = 20
    /// Minutes a day the "intense" time budget lets the plan prescribe (firstrun-10-8).
    static let timeBudgetIntenseMinutes: Int = 35
}

nonisolated extension Tuning {
    // MARK: Package E-read — reading / capture / tagger constants
    /// Heuristic tagger confidence (0…1) below which a captured gap is left UNTAGGED (conceptId nil) — E1.
    static let tagConfidenceFloor: Double = 0.55
    /// Confidence recorded when the AI matcher (not the heuristic) names an existing concept.
    static let tagAIConfidence: Double = 0.9
    /// Confidence recorded on a gap that created (or was folded into) a new concept.
    static let tagNewConceptConfidence: Double = 0.7
    /// Tagger score for a French headword that appears verbatim in a concept's content items (a content-named skill).
    static let tagLexiconWeight: Double = 1.0
    /// Tagger score for a keyword hit on the concept's trigger list.
    static let tagKeywordWeight: Double = 0.75
    /// Tagger score for a part-of-speech signal that points at the concept (sized so POS + category alone stays below the floor).
    static let tagPartOfSpeechWeight: Double = 0.3
    /// Tagger score for the gap and concept sharing a category (weak on its own — never enough alone).
    static let tagCategoryWeight: Double = 0.2
    /// Tagger score for the gap's level sitting at or next to the concept's level.
    static let tagLevelWeight: Double = 0.1
    /// Normalised-name token overlap (Jaccard) at or above which two concept names are near-duplicates — E3.
    static let tagNearDuplicateSimilarity: Double = 0.6
    /// Most words a headword may contain and still be asked in a format the learner
    /// WRITES OUT (fill-blank, "translate to French") or arranges — also the widest
    /// drag the reader offers. Sized to hold the bundled idiom set, whose longest
    /// expression ("C'est la goutte d'eau qui fait déborder le vase") is nine
    /// words — a page must never offer to save something the deck then refuses
    /// (read-4-3).
    static let maxCaptureWords: Int = 10
    /// Most words a card may hold AT ALL. Wider than `maxCaptureWords` because a
    /// whole dialogue line is worth keeping as something to recognise even when it
    /// is too long to type back; sized to hold the longest shipped Listen line
    /// ("Tu ne trouves pas que le télétravail brouille la frontière entre vie pro
    /// et vie perso ?", seventeen words) — a surface must never offer a line the
    /// deck then refuses (talkmedia-6-1).
    static let maxCardWords: Int = 18
    /// Fewest letters a word needs before the reader offers it as key vocabulary
    /// (shorter words are the grammar the piece is made of, not what it teaches).
    static let keyVocabularyMinLength: Int = 6
    /// Most key-vocabulary chips one piece offers.
    static let keyVocabularyCount: Int = 12
    /// Highest curated level Reading shows while the gate is in its bridge state (E20 / D5).
    static let readingBridgeMaxLevel: CEFRLevel = .A2
    /// Bands away from the learner's level a piece may sit and still be "at your level" in the library.
    static let readingLevelWindow: Int = 1
    /// Seconds a word/phrase lookup may take before the sheet shows an explicit error (bounded spinner — E26).
    static let glossTimeoutSeconds: TimeInterval = 12
    /// Seconds a sentence translation may take before the translator shows an explicit error.
    static let translateTimeoutSeconds: TimeInterval = 15
    /// Most offline captures the store re-translates in one pass after a gloss succeeds (E4).
    static let pendingTranslationBatch: Int = 5
    /// Per-term failures in a row that end a pending-translation pass: one word the
    /// service chokes on is skipped so the rest still get their meaning, but a
    /// service that is evidently down is not asked five times over (E4).
    static let pendingTranslationFailureStreak: Int = 2
    /// Entries kept in the on-device translation cache (LRU).
    static let translationCacheLocalLimit: Int = 600
    /// Sentences per body text (mean words/sentence) at or above which a text reads as B2 rather than B1.
    static let readabilityB2WordsPerSentence: Double = 20
    /// Mean words per sentence at or above which a text reads as B1 rather than A2.
    static let readabilityB1WordsPerSentence: Double = 13
    /// Mean words per sentence at or above which a text reads as A2 rather than A1.
    static let readabilityA2WordsPerSentence: Double = 8
    /// Share of long words (≥ `readabilityLongWordLength` letters) that bumps the estimate one band up.
    static let readabilityLongWordShare: Double = 0.28
    /// Letters from which a word counts as "long" for the readability estimate.
    static let readabilityLongWordLength: Int = 9
    /// Highest score keyword hits alone can reach, so only a content-lexicon hit scores a full 1.0 (read-10-10).
    static let tagKeywordCeiling: Double = 0.95
    /// Score each keyword hit after the first adds to `tagKeywordWeight` (read-10-10).
    static let tagKeywordStep: Double = 0.1
    /// Seconds the AI concept matcher may take before the on-device heuristic decides instead (read-10-10).
    static let tagAIRequestTimeoutSeconds: TimeInterval = 20
    /// News cards the feed shows at first, and how many more each "Load more" adds (read-10-10).
    static let newsFeedPageSize: Int = 8
    /// Seconds a finger must rest on the text before a drag selects a phrase instead of scrolling (read-10-10).
    static let readerPhraseHoldSeconds: TimeInterval = 0.35
    /// Seconds the gloss sheet stays up after a save, so the "Saved" state is seen before it closes (read-10-10).
    static let glossSavedDismissDelaySeconds: TimeInterval = 0.6
}

nonisolated extension Tuning {
    // MARK: Package E-talk — converse / speaking constants
    /// Concept ids kept from one speaking-feedback list (mistakes / strengths) — more is noise, not evidence.
    static let speakFeedbackMaxConcepts: Int = 3
    /// Seconds the tutor may take to answer one Converse turn before the turn fails as "service unavailable".
    static let converseReplyTimeout: TimeInterval = 40
    /// Seconds a Converse hint request may take before it fails.
    static let converseHintTimeout: TimeInterval = 30
    /// Seconds the speaking-feedback request may take before it fails.
    static let speakFeedbackTimeout: TimeInterval = 40
    /// Seconds a scenario survival-guide request may take before it fails.
    static let scenarioGuideTimeout: TimeInterval = 45
    /// Seconds a speech-to-text upload may take before it fails.
    static let speechToTextTimeout: TimeInterval = 60
    /// Free-speech session lengths the Speak duration selector offers, in minutes (each is a hard recording cap).
    static let speakDurationChoicesMinutes: [Int] = [1, 2, 3, 5]
    /// The longer free journal is for French device validation in Debug builds.
    static let speakJournalLongMinutes: Int = 10
    /// Quiet visual reminder during a longer recording, in seconds of active capture.
    static let speakJournalReminderSeconds: Int = 300
    /// Mono AAC target for an extended post-session journal (3.6 MB before container overhead).
    static let speakJournalBitRate: Int = 48_000
    /// File limit, in decimal bytes, enforced by CONFIG.proxy.stt.maxAudioBytes.
    static let speechToTextMaxAudioBytes: Int = 6_000_000
    /// Free-speech session length selected by default, in minutes.
    static let speakDefaultDurationMinutes: Int = 2
    /// Hard recording cap for one guided-prompt answer, in seconds.
    static let speakGuidedRecordingSeconds: Int = 90
    /// Hard recording cap for one spoken Converse turn, in seconds.
    static let converseRecordingSeconds: Int = 45
    /// Days (including today) the Speak header's "this week" minutes cover.
    static let speakStatsWindowDays: Int = 7
    /// Fluency score from which speaking feedback reads as strong (green).
    static let speakScoreStrongFloor: Int = 75
    /// Fluency score from which speaking feedback reads as fair (amber); below is weak.
    static let speakScoreFairFloor: Int = 50
    /// Most deck cards one correction may leave behind when the corrected line is
    /// too long to be a card and has to be reduced to the parts that changed — a
    /// five-minute monologue must not flood the deck (talkmedia-4-1).
    static let maxCorrectionCards: Int = 2
    /// Fewest words a shortened correction card keeps, so a one-word fix ("la")
    /// is saved with the words around it instead of on its own.
    static let correctionCardContextWords: Int = 3
    /// Seconds within which re-submitting the same answer for feedback counts as
    /// the same attempt, so one attempt never books two misses (talkmedia-4-4).
    static let speakFeedbackRepeatWindow: TimeInterval = 300
    /// Seconds of audio a recording cut short by an interruption needs before it
    /// is worth transcribing at all (talkmedia-4-3).
    static let minimumUsableRecordingSeconds: Int = 3
    /// Sampling temperature for the Converse tutor's turns — loose enough to vary a scene (talkmedia-11-8).
    static let converseReplyTemperature: Double = 0.7
    /// Sampling temperature for a Converse "what could I say?" hint (talkmedia-11-8).
    static let converseHintTemperature: Double = 0.6
    /// Sampling temperature for Speak's correction and feedback — kept low so a correction is stable (talkmedia-11-8).
    static let speakFeedbackTemperature: Double = 0.4
    /// Sampling temperature for a Scenarios survival guide (talkmedia-11-8).
    static let scenarioGuideTemperature: Double = 0.4
}

nonisolated extension Tuning {
    // MARK: Package E-media — listening / watching constants
    /// Seconds a natural-voice clip may take to arrive before the player falls back to the built-in voice (bounded buffering — E17).
    static let ttsFetchTimeout: TimeInterval = 12
    /// Natural-voice clips kept on disk before the least-recently-used are trimmed.
    static let ttsDiskCacheFiles: Int = 400
    /// Seconds between checks of whether the one-shot voice is still producing sound, so a "playing" highlight clears when the audio ends.
    static let voicePlaybackPollInterval: TimeInterval = 0.2
    /// Seconds a trending-feed or search request may take before the Watch feed shows an explicit error.
    static let videoFeedTimeout: TimeInterval = 10
    /// Seconds one transcript request (captions, translation, backend) may take before it counts as failed.
    static let transcriptRequestTimeout: TimeInterval = 15
    /// Seconds the caption waterfall (every provider, plus one retry) may take before the panel shows an error — translation of English captions is budgeted separately.
    static let transcriptTotalTimeout: TimeInterval = 45
    /// Seconds to wait before the one retry of an empty transcript pass (transient provider hiccups).
    static let transcriptRetryDelay: TimeInterval = 0.8
    /// Caption lines translated per AI request when only English captions exist.
    static let transcriptTranslationBatch: Int = 20
    /// Most AI translation requests one transcript may make (× batch = the longest transcript translated in full); lines beyond stay English and the panel says so.
    static let transcriptTranslationMaxBatches: Int = 40
    /// Seconds the progressive English → French translation pass may run after captions are shown before remaining lines are left in English.
    static let transcriptTranslationTimeout: TimeInterval = 120
    /// Consecutive failed/unreadable translation batches before the pass stops and reports the service.
    static let transcriptTranslationMaxConsecutiveFailures: Int = 2
    /// Seconds the Watch skip-back / skip-forward buttons move by (must be a value SF Symbols draws: 5, 10, 15, 30, 45, 60, 75 or 90).
    static let watchSeekStepSeconds: Double = 5
    /// Sampling temperature for translating English caption lines into French — low, so a line reads the same each time (talkmedia-11-8).
    static let transcriptTranslationTemperature: Double = 0.3
    /// Seconds after the learner stops scrolling a Watch transcript before it follows the video again (talkmedia-11-8).
    static let watchFollowAlongResumeSeconds: TimeInterval = 5
    /// Seconds the fullscreen Watch controls stay up before they hide themselves (talkmedia-11-8).
    static let watchControlsAutoHideSeconds: TimeInterval = 3.5
    /// Natural-voice playback speeds a clip may be set to — the range the audio player can render (talkmedia-11-8).
    static let voicePlaybackRateRange: ClosedRange<Float> = 0.5...2.0
    /// Seconds of silence the system voice leaves after each Listen dialogue line (talkmedia-11-8).
    static let dialoguePostUtteranceDelay: TimeInterval = 0.35
    /// Natural-voice stability (0–1): steadier delivery for a learner's ear (talkmedia-11-8).
    static let naturalVoiceStability: Double = 0.5
    /// Natural-voice similarity boost (0–1): how closely a clip keeps the chosen voice (talkmedia-11-8).
    static let naturalVoiceSimilarityBoost: Double = 0.8
    /// Natural-voice style exaggeration (0–1): a little expression, never theatrical (talkmedia-11-8).
    static let naturalVoiceStyle: Double = 0.2
    /// Playback speed of a "Listen slowly" replay of a word or example (talkmedia-11-8).
    static let slowVoiceRate: Float = 0.6
    /// Fraction of the system voice's default rate used when a slow replay falls back to it (talkmedia-11-8).
    static let slowSystemVoiceRateFactor: Float = 0.6
    /// Videos fetched per trending-feed category (talkmedia-11-8).
    static let trendingFeedPageSize: Int = 15
    /// Videos fetched per Watch search (talkmedia-11-8).
    static let videoSearchPageSize: Int = 20
    /// Listen's playback speeds, in the order the speed button cycles through them (talkmedia-11-8).
    static let listenPlaybackSpeeds: [(label: String, rate: Float)] = [
        ("0.7x", 0.7), ("0.85x", 0.85), ("1x", 1.0), ("1.15x", 1.15), ("1.3x", 1.3),
    ]
    /// Index into `listenPlaybackSpeeds` a dialogue starts at: normal speed (talkmedia-11-8).
    static let listenDefaultSpeedIndex: Int = 2
    /// Watch's playback speeds, in the order the speed button cycles through them (talkmedia-11-8).
    static let watchPlaybackSpeeds: [Double] = [0.75, 1.0, 1.25]
    /// Index into `watchPlaybackSpeeds` a video starts at: normal speed (talkmedia-11-8).
    static let watchDefaultSpeedIndex: Int = 1
    /// Milliseconds between the embedded YouTube player's time/state reports to the app (talkmedia-11-8).
    static let youTubeTimePollMilliseconds: Int = 250
    /// Milliseconds between attempts to find the embedded YouTube player once the page loads (talkmedia-11-8).
    static let youTubePlayerFinderMilliseconds: Int = 300
    /// Shortest deadline `Deadline.run` will wait, so a zero or negative budget still lets a ready answer through.
    static let deadlineMinimumSeconds: TimeInterval = 0.05
}

nonisolated extension Tuning {
    // MARK: UX-09 — launch reconcile budget (don't block launch on the network)
    /// Seconds a cold launch waits for the account reconcile before a learner with a readable local record enters the app (the reconcile finishes in the background).
    static let launchReconcileBudget: TimeInterval = 2.5
    /// Seconds a launch with nothing on the device may wait before the loading screen offers "Still syncing…" with "Continue offline".
    static let launchOfflineOfferDelay: TimeInterval = 5
}

nonisolated extension Tuning {
    // MARK: UX-15 — the first Home before any lesson
    /// Minutes the header promises a first lesson takes ("about 5 minutes"): `lessonSize` items plus the teaching cards, an estimate to revisit once real lesson-minute data exists.
    static let lessonEstimateMinutes: Int = 5
}

nonisolated extension Tuning {
    // MARK: UX-06 — when the onboarding preferences cover may rise
    /// Seconds the preferences cover waits after it becomes due (a lesson or a Home sheet/cover just closed) so it never presents while another presentation is still animating away.
    static let preferencesPresentDelay: TimeInterval = 0.6
}

nonisolated extension Tuning {
    // MARK: Feed — the For You engine (redesign)
    /// Owner decision: the feed is open from day one (it is the hook); until Watching unlocks it leans on level-appropriate content.
    static let feedOpenBeforeWatchingUnlock: Bool = true

    // Sources (YouTube quota: ~10,000 units a day across every user)
    /// Longest video, in seconds, that counts as a Short (played whole, vertical).
    static let feedShortMaxSeconds: Int = 180
    /// Shortest video, in seconds, the feed cuts a clip from (videos between this and a Short are skipped).
    static let feedClipSourceMinSeconds: Int = 240
    /// Videos asked for per trending-chart call (videos.list chart=mostPopular costs 1 unit).
    static let feedChartPageSize: Int = 20
    /// Results asked for per Shorts search (search.list costs 100 units).
    static let feedShortsSearchPageSize: Int = 25
    /// Most Shorts searches one page load may spend.
    static let feedShortsSearchesPerLoad: Int = 1
    /// Most Shorts searches one app session may spend.
    static let feedShortsSearchSessionCap: Int = 3

    // Paging
    /// Content cards (Shorts, clips, news) composed per page; practice cards come on top.
    static let feedPageSize: Int = 12
    /// Cards from the end at which the next page is composed (and fetched when the pool runs low).
    static let feedLoadMoreThreshold: Int = 4
    /// Fewest content cards a page aims for before cards the learner already saw may come back (a key-less feed is never empty).
    static let feedMinimumContentCards: Int = 6
    /// Video cards ahead of the one on screen whose transcript and clip window are prepared.
    static let feedPrepareAhead: Int = 2
    /// Most quick checks built per page from the learner's words.
    static let feedQuickCheckPoolSize: Int = 12

    // Composition
    /// Content cards within which a creator may not repeat (relaxed only when nothing else is left).
    static let feedCreatorSpacing: Int = 4
    /// Most content cards of one kind in a row (relaxed only when nothing else is left).
    static let feedMaxKindRun: Int = 3
    /// Content cards between quick checks.
    static let feedQuickCheckEvery: Int = 5
    /// Content cards between speaking prompts.
    static let feedSpeakPromptEvery: Int = 8

    // Ranking
    /// Weight of the learner's topic affinity (−1…1) in a card's score.
    static let feedRankAffinityWeight: Double = 1.0
    /// Weight of level fit (0…1) in a card's score.
    static let feedRankLevelWeight: Double = 0.8
    /// Weight of freshness (0…1) in a card's score.
    static let feedRankFreshnessWeight: Double = 0.4
    /// Level fit lost per CEFR band between a card and the learner's target band.
    static let feedLevelFitFalloff: Double = 0.5
    /// Bands above the learner's level that "Stretch me" aims at.
    static let feedStretchLevelOffset: Int = 1
    /// Level fit of a card with no stated level (YouTube) once Watching is unlocked.
    static let feedUnknownLevelFit: Double = 0.5
    /// Level fit of a card with no stated level before Watching unlocks (lean on level-appropriate content).
    static let feedUnknownLevelFitBeforeUnlock: Double = 0.2
    /// Level weight multiplier before Watching unlocks.
    static let feedPreUnlockLevelWeightMultiplier: Double = 1.5
    /// Hours after publication at which a card's freshness reaches 0.
    static let feedFreshnessHorizonHours: Double = 72
    /// Freshness of a card with no publication date.
    static let feedUnknownFreshness: Double = 0.25
    /// Score bonus for a video whose audio is in the feed language.
    static let feedTargetAudioBonus: Double = 0.3
    /// Share of candidates (0…1) that get the exploration bonus, so the feed keeps learning.
    static let feedExplorationShare: Double = 0.15
    /// Score bonus an exploring candidate gets.
    static let feedExplorationBonus: Double = 0.6
    /// Largest random jitter added to a score, so equal scores do not always land in the same order.
    static let feedRankJitter: Double = 0.05
    /// Topic affinity from which the "why" line names the topic.
    static let feedWhyAffinityThreshold: Double = 0.2
    /// Freshness from which the "why" line calls a card fresh.
    static let feedWhyFreshThreshold: Double = 0.5

    // Taste
    /// Range a topic affinity is clamped to.
    static let feedTasteAffinityRange: ClosedRange<Double> = -1...1
    /// Affinity change per unit of watched fraction away from the neutral fraction.
    static let feedTasteWatchedWeight: Double = 0.3
    /// Watched fraction that leaves affinity unchanged (above it rises, below it falls).
    static let feedTasteWatchedNeutralFraction: Double = 0.4
    /// Affinity change for a fast skip.
    static let feedTasteSkipDelta: Double = -0.1
    /// Affinity change for a like (an unlike reverses it).
    static let feedTasteLikeDelta: Double = 0.3
    /// Affinity change for a save (an unsave reverses it).
    static let feedTasteSaveDelta: Double = 0.25
    /// Affinity change for "Not interested".
    static let feedTasteNotInterestedDelta: Double = -0.5
    /// Affinity change for opening the full video or article.
    static let feedTasteOpenedFullDelta: Double = 0.2
    /// Affinity change for looking up a subtitle word.
    static let feedTasteLookupDelta: Double = 0.05
    /// Affinity at or below which "Not interested" mutes the topic.
    static let feedTasteTopicMuteThreshold: Double = -0.9
    /// Recently seen card ids remembered.
    static let feedSeenCap: Int = 400
    /// Liked card ids remembered (so the heart stays filled).
    static let feedLikedCap: Int = 500
    /// Saved cards kept for the Profile grid.
    static let feedSavedCap: Int = 300
    /// Seconds on a content card under which leaving it counts as a fast skip.
    static let feedFastSkipSeconds: TimeInterval = 2

    // Scoped feed signals
    /// Longest identifier (UTF-8 bytes) a feed item or a scoped taste signal may carry.
    static let feedMaxIdentifierBytes: Int = 128
    /// A scoped taste signal older than this (since it happened) is refused, in seconds.
    static let feedTasteSignalMaxLifetime: TimeInterval = 86_400
    /// How long a source-page open stays valid as a taste signal, in seconds.
    static let feedSourceOpenSignalLifetime: TimeInterval = 60

    // Adaptive material (prepared editorial renditions; dormant until a resolver is wired)
    /// A learner need counts for choosing a prepared rendition at this concept gap weight or more.
    static let adaptiveMaterialNeedMinGapWeight: Double = 0.5
    /// Largest prepared article body accepted, in UTF-8 bytes.
    static let adaptiveMaterialMaxArticleBytes: Int = 32_000
    /// Editorial quality scale a rendition must sit on.
    static let adaptiveMaterialQualityRange: ClosedRange<Int> = 0...100
    /// Renditions within this many quality points of the strongest are comparable: one that
    /// addresses more evidenced gaps may be chosen over the strongest.
    static let adaptiveMaterialComparableQualityMargin: Int = 10
    /// Questions a prepared comprehension check must carry.
    static let adaptiveMaterialCheckQuestions: ClosedRange<Int> = 2...3

    // Clip finder
    /// Shortest clip window, in seconds.
    static let feedClipMinSeconds: Double = 20
    /// Longest clip window, in seconds.
    static let feedClipMaxSeconds: Double = 60
    /// Clip length the scorer prefers, in seconds (also the fallback window's length).
    static let feedClipTargetSeconds: Double = 40
    /// Seconds at the start of a video a clip never starts in (the intro).
    static let feedClipIntroSkipSeconds: Double = 30
    /// Fraction of a video's length a clip never starts in, when larger than the intro seconds.
    static let feedClipIntroSkipFraction: Double = 0.05
    /// Seconds at the end of a video a clip never reaches (the outro).
    static let feedClipOutroSkipSeconds: Double = 20
    /// Slowest readable speech in a clip, in words per second.
    static let feedClipMinWordsPerSecond: Double = 1.2
    /// Fastest readable speech in a clip, in words per second.
    static let feedClipMaxWordsPerSecond: Double = 3.5
    /// Score lost per half-band of distance from the middle of the readable band.
    static let feedClipDensityWeight: Double = 0.5
    /// Score lost per target-length of distance from the preferred clip length.
    static let feedClipLengthWeight: Double = 0.5
    /// Score bonus per "?" or "!" in a window (a reaction proxy).
    static let feedClipReactionBonus: Double = 0.1
    /// Most reaction bonus one window can earn.
    static let feedClipReactionBonusCap: Double = 0.4
    /// Fraction into the video the fallback window starts at, when there is no usable transcript.
    static let feedClipFallbackStartFraction: Double = 0.3
    /// Seconds before a clip's start the player may sit before it is sent back to the start.
    static let feedClipSeekTolerance: Double = 1
    /// Seconds a subtitle line stays up after it ends, when no next line has started.
    static let feedSubtitleHoldSeconds: Double = 1.5

    // MARK: Feed UI — the For You screen (redesign)
    /// Cards either side of the one on screen that keep a live player (1 = the next one preloads).
    static let feedPlayerKeepDistance: Int = 1
    /// Largest forward step, in seconds, between two playback samples counted as watching (longer is a seek or stall).
    static let feedWatchMaxStepSeconds: Double = 2
    /// Seconds before the player's own end a Short or clip loops back, so it never stops on the end screen.
    static let feedLoopEndMarginSeconds: Double = 0.4

    // MARK: Instant scrolling and unavailable videos (docs/unavailable-videos.md)
    /// Reusable YouTube players the feed keeps (the card on screen, the next, the previous):
    /// each loads the IFrame API once and switches videos by id. More costs memory (~40 MB each).
    static let feedPlayerPoolSize: Int = 2
    /// Video cards ahead of the one on screen that get a player when the pool has room (the
    /// first is primed, the rest cued).
    static let feedPlayerPreloadAhead: Int = 2
    /// Prime the next card: load it muted and pause on its first frame, so a swipe only calls
    /// play, and an unavailable video reports its error before the learner reaches it.
    static let feedPlayerPrimesNext: Bool = true
    /// Seconds the poster (the card's thumbnail) takes to cross-fade into the playing video.
    static let feedPosterFadeSeconds: Double = 0.18
    /// Longest swipe-to-first-frame wait reported (longer: paused or backgrounded, not a load).
    static let feedFirstFrameMaxMilliseconds: Int = 30_000
    /// Most video ids the device remembers as unplayable (never shown again, sent as exclusions).
    static let feedUnplayableCap: Int = 500
    /// Page origin of the YouTube player host page and the embed's `origin` (the referrer
    /// YouTube sees). Today's direct embed already used this origin.
    static let youTubeEmbedOrigin: String = "https://www.youtube.com"
    /// Seconds the IFrame API may take to come up before a player falls back to the direct embed.
    static let youTubeApiReadyTimeoutSeconds: Double = 8
    /// Seconds a direct-embed (fallback) player may take to find its video before it counts as failed.
    static let youTubeDirectLoadTimeoutSeconds: Double = 15
}

nonisolated extension Tuning {
    // MARK: My words & Profile — the two tabs (redesign)
    /// Saved feed cards the Profile grid shows before it offers "See all N".
    static let profileSavedClipsPreview: Int = 9
}

nonisolated extension Tuning {
    // MARK: Pass 2 rules — no hearts, no unlocks, no daily goals, level-up by lessons
    /// Whether ordinary lessons run on hearts (pass 2: they do not — a mistake never ends or blocks a lesson).
    static let lessonsHaveHearts: Bool = false
    /// Whether every practice module (Reading, Listening, Speaking, Watching) is open from day one (pass 2: yes, no minute or coverage gates).
    static let modulesOpenFromStart: Bool = true
    /// Lowest first-attempt accuracy at which a completed full lesson counts as passed on the Learn path
    /// (the level itself now follows proven mastery — `MasteryRule`, D6).
    static let fullLessonPassAccuracy: Double = 0.8
    /// Days a newly mastered concept stays the Today card's highlight.
    static let todayHighlightDays: Int = 2
}

nonisolated extension Tuning {
    // MARK: Feed — pass 2 engine additions (Today, micro lessons, progress, safety, cache, shadowing)
    /// YouTube `safeSearch` for every search the app makes ("strict" or "moderate"; owner decision: strict).
    static let feedSafeSearch: String = "strict"
    /// Content cards between two micro lessons (one concept's rule and 3–4 items).
    static let feedMicroLessonEvery: Int = 6
    /// Concepts the feed prepares micro lessons for per load (from the selector's ranking).
    static let feedMicroLessonPoolSize: Int = 3
    /// Fewest items a micro lesson needs; a concept with fewer usable authored items is skipped.
    static let feedMicroLessonMinItems: Int = 3
    /// Most items a micro lesson asks (about a minute).
    static let feedMicroLessonMaxItems: Int = 4
    /// Content cards between two progress cards.
    static let feedProgressEvery: Int = 10
    /// Days back a concept mastered through practice still earns a progress card.
    static let feedProgressMasteredDays: Int = 7
    /// Fewest words saved plus learned in seven days before "Your week" earns a card.
    static let feedProgressWeekMinWords: Int = 5
    /// Days a "Needs a refresh" progress card may appear after a concept slips (wave 2;
    /// one card per slip, `FeedPractice.progressId`).
    static let feedProgressSlippingDays: Int = 7
    /// Most inserted cards (checks, prompts, micro lessons, progress) per content card: the feed stays mostly media.
    static let feedMaxInsertShare: Double = 0.4
    /// Content clips between two script-teaching cards (Korean/Russian reading and writing practice).
    static let feedScriptTeachingEvery: Int = 3
    /// Most content cards the on-device cache keeps from the last ranked page.
    static let feedCacheMaxCards: Int = 16
    /// Hours a cached page stays usable at launch; older caches are ignored.
    static let feedCacheMaxAgeHours: Double = 48
    /// Most words of a line (and of an attempt) the shadowing scorer aligns.
    static let shadowingMaxWords: Int = 80
    /// Score from which a "Say it" attempt reads as a match (green).
    static let shadowingGoodScore: Double = 0.8
    /// Score from which a "Say it" attempt reads as close (amber); below is "try again".
    static let shadowingFairScore: Double = 0.5
}

nonisolated extension Tuning {
    // MARK: Feed cards — micro lessons, progress, copy the subtitle (pass 2 UI)
    /// Longest "Say it" recording of one subtitle line, in seconds (the recorder stops itself there).
    static let feedShadowingRecordingSeconds: Int = 15
}

nonisolated extension Tuning {
    // MARK: Library and swipe review (pass 2)
    /// Fewest words a saved card needs to sit under Phrases rather than Words.
    static let libraryPhraseMinWords: Int = 2
    /// Most cards one swipe review asks (due first, weakest first).
    static let swipeReviewSessionSize: Int = 20
    /// The FSRS grade a right swipe ("knew it") books; a left swipe books `.again`.
    static let swipeReviewKnewGrade: ReviewGrade = .good
    /// Concept-evidence weight of a self-judged swipe, lighter than an answered question.
    static let swipeReviewEvidenceWeight: Double = 0.5
    /// Points a released card must travel (or be flung) sideways to commit a verdict.
    static let swipeReviewCommitDistance: Double = 110
}

nonisolated extension Tuning {
    // MARK: Mastery rule and the feed's proving cards (D6 / D7 / D8 — "Mastery must be proven")
    /// Different days with a correct answer a concept needs before the rule counts it mastered.
    static let masteryProofMinDays: Int = 2
    /// Most day keys the proof ledger keeps per evidence kind (the newest ones).
    static let masteryProofDaysKept: Int = 4

    /// The kinds of proof a CORRECT answer in this format shows (`MasteryRule`).
    /// Picking among options — true/false included, which judges a shown pairing
    /// rather than retrieving anything — is recognition; arranging is recall; a typed
    /// answer is recall AND a productive use. Free speech and conversation prove
    /// nothing through this door: a scene reply books its productive use through
    /// `AppStore.recordProductiveUse` after the scene judge (D7), and a Say-it line
    /// books nothing at all (pass 3: practice, not scoring). Listed exhaustively so
    /// a new format has to make this choice on purpose.
    static func masteryEvidence(for format: AnswerFormat) -> Set<MasteryEvidenceKind> {
        switch format {
        case .multipleChoice, .trueFalse, .match, .probe: return [.recognition]
        case .arrange: return [.recall]
        case .fillBlank, .translation: return [.recall, .productive]
        case .speaking, .converse: return []
        }
    }

    /// Whether the rule asks this category for a productive use (owner rule: grammar).
    static func masteryRequiresProductiveUse(_ category: GapCategory) -> Bool {
        switch category {
        case .grammar: return true
        case .vocabulary, .pronunciation, .phrasing, .register: return false
        }
    }

    /// Whether concepts of this category must be mastered to level up. Pronunciation
    /// stays out until phoneme-level scoring exists (D8): a transcript cannot judge articulation.
    static func countsTowardLevel(_ category: GapCategory) -> Bool {
        switch category {
        case .pronunciation: return false
        case .vocabulary, .grammar, .phrasing, .register: return true
        }
    }

    /// Concept evidence weight of a Talk/Text scene reply the judge credits (or rejects).
    static let sceneUseEvidenceWeight: Double = 0.8

    /// Concepts the feed treats as proving targets per load (closest to mastery first).
    static let feedProvingTargetsPerLoad: Int = 4
    /// Typed recall items a micro lesson asks (the last of its items; the rest stay tap formats).
    static let feedMicroLessonRecallItems: Int = 1
    /// Most typed recall quick checks built per page from the proving targets' authored items.
    static let feedRecallCheckPoolSize: Int = 4
    /// Most Say-it practice cards built per page from the proving targets' authored items.
    static let feedSayItPoolSize: Int = 3
    /// Longest authored example sentence, in words, a Say-it card asks the learner to say.
    static let feedSayItMaxWords: Int = 10
    /// Lowest tagger confidence at which a learner's own word links its quick check to a concept
    /// (content and placement tags carry no confidence and always link).
    static let feedQuickCheckConceptTagFloor: Double = 0.8

    /// Fewest letters a ONE-word target form needs before the scene judge counts it on its
    /// own ("le" or "la" said in passing is not a use of the definite articles).
    static let sceneJudgeMinSingleWordLetters: Int = 4
    /// Fewest words a scene reply needs before the judge looks at it.
    static let sceneJudgeMinReplyWords: Int = 2
    /// Most words a framed form ("ne... pas") may wrap between its parts in a scene reply.
    static let sceneJudgeMaxFrameGapWords: Int = 3
    /// Seconds the optional LLM check on a scene reply may take before the pattern match stands alone.
    static let sceneJudgeCheckTimeout: TimeInterval = 12
    /// Sampling temperature of the LLM check on a scene reply (a yes/no judgement, kept cold).
    static let sceneJudgeCheckTemperature: Double = 0

    // MARK: Scene cards — Talk and Text in For you (pass 3: "Talk and Text cards in For you")
    /// A Talk or Text scene may follow every this many content cards (they share one slot).
    static let feedSceneEvery: Int = 9
    /// Most scene cards built per page from the proving targets.
    static let feedScenePoolSize: Int = 2
    /// Learner replies a feed scene takes before it wraps up (a short exchange, not a call).
    static let feedSceneMaxLearnerTurns: Int = 4
    /// Longest spoken reply in a Talk scene, in seconds.
    static let feedSceneRecordingSeconds: Int = 30
    /// Turns of a scene's thread the card shows at once (the newest).
    static let feedSceneVisibleTurns: Int = 4

    // MARK: Key proxies — Supabase Edge Functions that hold every third-party key
    /// Host the proxy URLs are built on when a build has no project URL (never contacted).
    static let proxyUnconfiguredBase: String = "https://unconfigured.invalid"
    /// Path of the Edge Functions under the project URL.
    static let proxyFunctionsPath: String = "functions/v1"
    /// Chat completions (OpenRouter).
    static let proxyLLMFunction: String = "llm-proxy"
    /// Text-to-speech (ElevenLabs).
    static let proxyTTSFunction: String = "tts-proxy"
    /// Speech-to-text (ElevenLabs Scribe).
    static let proxySTTFunction: String = "stt-proxy"
    /// YouTube Data API.
    static let proxyYouTubeFunction: String = "youtube-proxy"
    /// Caption transcripts.
    static let proxyTranscriptFunction: String = "transcript-proxy"
    /// Shared captions of pool videos (`captions` function): stored once on the server and served
    /// to every learner with the public project key, signed in or not. TranscriptService asks it
    /// first for every video (docs/captions-for-everyone.md).
    static let captionsFunction: String = "captions"
    /// Seconds one shared-captions request may take (a missing transcript is fetched on the server: ~2–12 s).
    static let captionsRequestTimeout: TimeInterval = 15
    /// The chat model every text feature asks for (the proxy's allow-list must contain it).
    static let proxyChatModel: String = "openai/gpt-4o-mini"
    /// The text-to-speech model every natural voice uses (the proxy's allow-list must contain it).
    static let proxyTTSModel: String = "eleven_multilingual_v2"
}

nonisolated extension Tuning {
    // MARK: Telemetry (FE-2) — the device event queue and the impression rule (build plan §4.1)
    /// Most events the queue holds; past it the oldest are dropped (a long offline spell).
    static let telemetryQueueCap: Int = 2_000
    /// Queued events that make a flush due.
    static let telemetryFlushEvery: Int = 20
    /// Seconds after the last flush attempt at which queued events are due anyway.
    static let telemetryFlushSeconds: TimeInterval = 30
    /// Minutes of no events after which the next event starts a new telemetry session.
    static let telemetrySessionIdleMinutes: Double = 30
    /// Most events one request carries (CONFIG.events.maxBatchEvents on the server).
    static let telemetryMaxBatchEvents: Int = 100
    /// Days after which a queued event is dropped unsent (CONFIG.events.maxClientAgeDays: the server rejects older).
    static let telemetryMaxEventAgeDays: Double = 30
    /// Events recorded between two writes of the queue to disk (background and every flush also write).
    static let telemetryPersistEvery: Int = 5
    /// Seconds before the first retry after a failed send; doubles per failure.
    static let telemetryRetryBaseSeconds: TimeInterval = 30
    /// Longest wait between two retries, seconds.
    static let telemetryRetryMaxSeconds: TimeInterval = 15 * 60
    /// Owner decision 6 (open): whether a word tap may carry its lemma id. Off until decided.
    static let telemetrySendsLemmaIds: Bool = false
    /// Owner decision 6 (open): whether the daily vocabulary-size estimate is sent. Off until decided.
    static let telemetrySendsVocabEstimate: Bool = false
    /// The `platform` every event names.
    static let telemetryPlatform: String = "ios"
    /// `rankerConfigVersion` the direct (pre-pool) feed path reports: no server ranker config.
    static let telemetryDirectRankerConfigVersion: Int = 0
    /// Milliseconds a card must stay on screen before it counts as an impression.
    static let feedImpressionMinMs: Double = 300
    /// Share of a card that must be visible for its time on screen to count toward an impression.
    static let feedImpressionMinVisibleShare: Double = 0.5
    /// Content cards a first session needs before it counts as complete (build plan §2.8).
    static let firstSessionCompleteContentCards: Int = 8
    /// Learning cards answered a first session needs before it counts as complete (§2.8).
    static let firstSessionCompleteLearningAnswers: Int = 1

    // MARK: Feed engine v1 — topics (FE-4) — the topic tree's spread and per-item limits (build plan §2.4)
    /// Share of a node's delta written to its parent; also the parent's share in the back-off read
    /// (CONFIG.topics.parentShare on the server).
    static let feedTasteParentShare: Double = 0.5
    /// Grandparent's share in the back-off read (CONFIG.topics.grandShare).
    static let feedTasteGrandShare: Double = 0.25
    /// Most topic nodes an item carries (CONFIG.topics.maxPerItem; FeedContract.maxTopicsPerItem).
    static let feedTopicsMaxPerItem: Int = 3
    /// Share of another language's topic affinities a new target language starts from (§2.15).
    static let feedTopicSeedShare: Double = 0.5
}

nonisolated extension Tuning {
    // MARK: Vocabulary model and comprehensibility (FE-6) — the on-device known-word estimate (build plan §2.4, vocabulary plan §3.9)
    /// A tracked lemma counts as known at this recency-weighted P(known), when its latest evidence is positive.
    static let vocabKnownRetrievability: Double = 0.7
    /// A band is "assumed known" (ranking only, never proof) at this posterior P(known), bands contiguous from 1.
    static let vocabAssumedKnownBandP: Double = 0.8
    /// Below this P(known) a lemma is a likely unknown (pre-teach and stretch path targets).
    static let vocabLikelyUnknownP: Double = 0.5
    /// Graded lemmas each band below the target needs before the size estimate may be shown or gate a level.
    static let vocabEstimateMinChecks: Int = 20
    /// Widest 80% interval, as a share of the target, at which the estimate may be shown.
    static let vocabEstimateMaxIntervalShare: Double = 0.15
    /// Normal quantile of the estimate's interval (80%: 1.2816).
    static let vocabEstimateIntervalZ: Double = 1.2816
    /// Share of a level's cumulative lemma target that must be estimated known for its vocabulary gate (FE-18).
    static let vocabLevelGateShare: Double = 0.8
    /// Core-track words introduced per day (FE-13's pace; FE-1's G8 gate reads it).
    static let vocabNewWordsPerDay: Int = 10
    /// Level prior: P(known) = 0.5 at this share of the level's cumulative lemma target.
    static let vocabPriorTargetShare: Double = 0.5
    /// Day one (no level yet): the midpoint is this share of the first level's target.
    static let vocabPriorDayOneShare: Double = 0.1
    /// Logistic slope of the prior in log-rank.
    static let vocabPriorSlope: Double = 2.5
    /// Ranks sampled per band to average the prior over the band.
    static let vocabPriorSamplesPerBand: Int = 16
    /// Pseudo-observations the level prior is worth in each band's posterior.
    static let vocabBandPriorStrength: Double = 4
    /// Pseudo-observations the band posterior is worth as a tracked lemma's own prior.
    static let vocabLemmaPriorStrength: Double = 2
    /// Weight of a tap as one "unknown" observation on the lemma (never proof, never moves a band).
    static let vocabTapUnknownWeight: Double = 1.0
    /// Chance a correct recognition pick was a guess (guess-corrects recognition evidence).
    static let vocabRecognitionGuessRate: Double = 0.25
    /// Days for a lemma observation's weight to halve, so old evidence fades back to the band.
    static let vocabEvidenceHalfLifeDays: Double = 45
    /// Observations kept per lemma.
    static let vocabObservationsKept: Int = 8
    /// Wave 2 (owner, 8 December 2026: "everything is stored in the learner's account"):
    /// the most lemmas per language the account snapshot carries. Proven lemmas first,
    /// then the most recently observed; the device keeps its full model.
    static let vocabSnapshotLemmaCap: Int = 3_000
    /// Observations per lemma the account snapshot carries (the most recent; they carry
    /// most of a lemma's recency-weighted estimate).
    static let vocabSnapshotObservationsKept: Int = 4
    /// Distinct days of graded correct answers a word's proof needs (recognition and recall both).
    static let vocabProofMinDays: Int = 2
    /// Proof days kept per kind.
    static let vocabProofDaysKept: Int = 4
    /// Graded misses in a row that take a word's proof back.
    static let vocabUnproveMisses: Int = 2
    /// Days since its last evidence within which an unproven word still counts as being learned.
    static let vocabLearningWindowDays: Int = 21
    /// Most lemmas tracked per language; past it the oldest unproven drop (proof is kept).
    static let vocabTrackedLemmaCap: Int = 20_000
    /// Band at or above which a lemma whose form is in the title counts as a known name.
    static let vocabNameMinBand: Int = 8
    /// Vocabulary size assumed when a language config has no band edges.
    static let vocabFallbackVocabularySize: Int = 12_000
    /// Coverage windows per support tier (§2.4 table): plateau, zero point, value at full coverage.
    static let feedCoverageWindows: [SubtitleSupport: CoverageWindow] = [
        .dual: CoverageWindow(plateauLow: 0.80, plateauHigh: 0.95, zeroAt: 0.65, valueAtFullCoverage: 0.7),
        .targetNativeOnTap: CoverageWindow(plateauLow: 0.88, plateauHigh: 0.97, zeroAt: 0.75, valueAtFullCoverage: 0.6),
        .target: CoverageWindow(plateauLow: 0.92, plateauHigh: 0.98, zeroAt: 0.82, valueAtFullCoverage: 0.5),
    ]
    /// Window for a tier missing from the table (the strictest).
    static let feedCoverageWindowFallback = CoverageWindow(plateauLow: 0.92, plateauHigh: 0.98, zeroAt: 0.82, valueAtFullCoverage: 0.5)
    /// Largest difficulty tolerance τ either way; positive shifts the window and the zones down.
    static let feedDifficultyToleranceMax: Double = 0.05
    /// Fit discount for an item with no lexical profile yet (× its band's level fit).
    static let feedNoLexFitDiscount: Double = 0.8
    /// Below the plateau, the lowest fit that is still "stretch" (lower is ineligible).
    static let feedStretchMinFit: Double = 0.3
    /// Comprehension zone (8 December): comfort at or above this estimated coverage.
    static let feedZoneComfortCoverage: Double = 0.95
    /// Comprehension zone: stretch at or above this estimated coverage (harder below).
    static let feedZoneStretchCoverage: Double = 0.85
    /// Path targets highlighted on a stretch item ("the gist plus 1–3 path targets").
    static let feedStretchTargetsMax: Int = 3
    /// Learning(u,i): base factor on the fit.
    static let feedLearningFitBase: Double = 0.6
    /// Learning(u,i): weight of the new-words share u_new on the fit.
    static let feedLearningNewWordsWeight: Double = 0.4
    /// Learning(u,i): bonus when the item reinforces words being learned.
    static let feedLearningReinforceWeight: Double = 0.3
    /// Learning(u,i): weight w_core of the core-word value u_core.
    static let feedCoreWordWeight: Double = 0.3
    /// u_new saturates at this many expected unknown next words.
    static let feedNewWordsCap: Int = 5
    /// u_core saturates at this many unproven core-band words.
    static let feedCoreWordsCap: Int = 3
    /// Learning lemmas an item must hold to count as reinforcement.
    static let feedLearningReinforceMinLemmas: Int = 2
    /// Most key words pre-taught before a clip.
    static let preTeachWordsPerClip: Int = 3
    /// Highest learner level that gets pre-taught key words.
    static let preTeachMaxLevel: CEFRLevel = .A1
    /// Days a "words proven this week" win looks back.
    static let vocabWinsWindowDays: Int = 7
    /// Zipf exponent of running text: how strongly a band's frequent end dominates the words met in items.
    static let vocabTextZipfExponent: Double = 1.0
    /// Grid steps when fitting the level curve's midpoint to the band beliefs.
    static let vocabMidpointFitSteps: Int = 60
    /// Probabilities are kept this far from 0 and 1 in logit space.
    static let vocabProbabilityFloor: Double = 0.0001
}

nonisolated extension Tuning {
    // MARK: Feed engine v1 — learning planner and flow (FE-12) — the slot planner, the session mix and the 85% flow controller (build plan §2.7, pass 3 notes 8 December 2026)
    // Concept targets (ConceptTargets.swift).
    /// A concept in play counts as near mastery at this estimate or above (some proof still missing).
    static let feedNearMasteryThreshold: Double = 0.7
    /// A concept in play counts as weak below this estimate, after `minObservations`.
    static let feedWeakThreshold: Double = 0.4
    /// Teaching fit of a not-yet-met concept one band above the learner (at or below = 1).
    static let feedLVNextBandFactor: Double = 0.5
    /// Proven-gap signals (recent errors, "how do I say") at which the proven-gap weight is full.
    static let feedLVProvenGapFull: Double = 3
    /// Days of errors that count as proven-gap signals.
    static let feedLVProvenGapWindowDays: Int = 14
    // Learning value LV(k) (LearningSlotPlanner.swift, build plan §2.7).
    /// Base value every learning card starts from (so casual cards fill a slot when nothing else does).
    static let feedLVCasual: Double = 0.05
    /// Near mastery and the card serves a missing proof kind as its main purpose.
    static let feedLVCertNeed: Double = 1.0
    /// Extra share of the proof terms for each further missing kind the card books at once.
    static let feedLVExtraProofKind: Double = 0.25
    /// Share of `feedLVCertNeed` when the card serves a missing kind only as a side effect.
    static let feedLVCertNeedSecondary: Double = 0.5
    static let feedLVLapsed: Double = 0.8
    static let feedLVWeak: Double = 0.6
    static let feedLVLearning: Double = 0.5
    /// Lapsed, weak or learning concept: the card's main purpose is a proof kind it still misses (servable today).
    static let feedLVServesProof: Double = 0.2
    /// A teaching card for a level-implied unknown (× frontier fit).
    static let feedLVTeach: Double = 0.4
    /// Proven gaps on top (× the proven-gap weight).
    static let feedLVProvenGap: Double = 0.3
    static let feedLVReviews: Double = 0.5
    /// Due reviews at which the review stack's value is full.
    static let feedLVReviewsFull: Int = 10
    static let feedLVTaste: Double = 0.3
    static let feedLVGoal: Double = 0.3
    static let feedLVContext: Double = 0.2
    /// Shared lemmas with the card just watched that make a card "related" (context bonus).
    static let feedLVContextMinLemmas: Int = 2
    static let feedLVRepeatConcept: Double = -0.5
    static let feedLVRepeatKind: Double = -0.3
    static let feedLVProductionFatigue: Double = -0.3
    /// Production cards in a session at which production fatigue is full.
    static let feedLVProductionFatigueCards: Int = 3
    /// Flow ease-off: teaching, production and typed recall cards while easing.
    static let feedLVEaseHard: Double = -0.6
    /// Flow cruising: a teaching card for a level-implied unknown.
    static let feedLVStretchTeach: Double = 0.3
    /// Core-word need by level: packs dominate early learning slots (§2.7).
    static func feedCoreNeed(_ level: CEFRLevel) -> Double {
        switch level {
        case .A1: return 1.0
        case .A2: return 0.8
        case .B1: return 0.6
        case .B2: return 0.4
        case .C1, .C2: return 0.3
        }
    }
    // Session mix (FeedFlow.swift; owner-approved default mix, 8 December 2026).
    /// Learning cards as a share of all cards (Today excluded): 15–20%, more at A1, fewer later.
    static func feedMixLearningShare(_ level: CEFRLevel) -> Double {
        switch level {
        case .A1: return 0.20
        case .A2: return 0.19
        case .B1: return 0.18
        case .B2: return 0.17
        case .C1: return 0.16
        case .C2: return 0.15
        }
    }
    /// Stretch content as a share of all cards (25–30%); comfort and pure taste picks take the rest (55–60%).
    static let feedMixStretchShare: Double = 0.27
    /// Most the learning dose moves the learning share away from the level's share, either way.
    static let feedMixLearningShareMaxShift: Double = 0.02
    /// Dose multiplier after `feedMixSkipsToBackOff` learning cards scrolled past unanswered in a row.
    static let feedMixDoseDown: Double = 0.7
    /// Dose multiplier after `feedMixAnswersToStepUp` learning cards answered in a row.
    static let feedMixDoseUp: Double = 1.15
    static let feedMixSkipsToBackOff: Int = 2
    static let feedMixAnswersToStepUp: Int = 3
    /// The learning share never falls below this (never zero).
    static let feedMixLearningShareFloor: Double = 0.08
    // Flow controller (the 85% rule).
    /// Target success rate within a session.
    static let feedFlowTargetSuccess: Double = 0.85
    /// Cruising at target + this; struggling below target − this.
    static let feedFlowCruiseMargin: Double = 0.10
    /// Outcomes the success rate is read over.
    static let feedFlowWindow: Int = 8
    /// Outcomes needed before the rate is read.
    static let feedFlowMinOutcomes: Int = 4
    /// Cards that ease off after a hard card, a missed answer or a fast skip of a stretch clip.
    static let feedFlowEaseCards: Int = 3
    /// Cards after the one on screen that a per-swipe ease or stretch never moves (prepared, about to play).
    static let feedFlowLockedAhead: Int = 1
    /// Word taps on one content card that make it a hard card.
    static let feedFlowHardWordTaps: Int = 3
    /// A stretch or harder video left below this watched fraction counts as a miss.
    static let feedFlowSuccessWatchedFraction: Double = 0.3
    /// Cards within which a cruising learner gets a stretch card slipped in.
    static let feedFlowCruiseStretchWithin: Int = 3
    // Context tilt (inputs only).
    /// Share of the stretch share moved to comfort at work, commuting, late at night or just after a lesson.
    static let feedFlowComfortTilt: Double = 0.35
    static let feedFlowLateNightStartHour: Int = 22
    static let feedFlowLateNightEndHour: Int = 5
    /// "Push me" (+1) raises the stretch share by this fraction; "Chill" (−1) lowers it by it.
    static let feedFlowPushStretchBoost: Double = 0.3
    // Comprehension checks (owner direction, 8 December 2026: rare, never after a skip, favouring stretch).
    /// Chance the card after a watched stretch item is its comprehension check.
    static let feedCheckChance: Double = 0.15
    /// Multiplier on that chance for a comfort (or unknown-zone) item.
    static let feedCheckComfortFactor: Double = 0.33
    /// Content cards before a session's first automatic check, and between checks.
    static let feedCheckMinGapCards: Int = 8
    /// Automatic checks per session at most.
    static let feedCheckMaxPerSession: Int = 2
    /// A video must have been watched at least this far for a check to follow it.
    static let feedCheckMinWatchedFraction: Double = 0.6
}

// MARK: - Lesson library (wave 2): the shared library client, cards and lenient grading. Edit only inside this block.

nonisolated extension Tuning {
    /// Decimals the coverage profile (P(known) per frequency band) is rounded to before it leaves the phone.
    static let lessonLibraryCoverageDecimals: Int = 2
    /// Bands in the coverage profile (the backend's `lessonLibrary.coverageBands`).
    static let lessonLibraryCoverageBands: Int = 8
    /// Most word or phrase targets one need carries (backend `lessonLibrary.maxTargets`).
    static let lessonLibraryMaxTargets: Int = 12
    /// Longest target, characters (backend `lessonLibrary.maxTargetChars`).
    static let lessonLibraryMaxTargetChars: Int = 40
    /// Most recurring-error concept ids and interest slugs sent (backend `maxErrors` / `maxInterests`).
    static let lessonLibraryMaxErrors: Int = 8
    static let lessonLibraryMaxInterests: Int = 8
    /// Most seen library item ids sent, newest first (backend `maxSeen`).
    static let lessonLibraryMaxSeenIds: Int = 400
    /// Library items the client keeps in memory per session (by need).
    static let lessonLibraryCacheSize: Int = 60
    /// Comprehension checks kept ready for the feed (by item and level).
    static let lessonLibraryCheckCacheSize: Int = 30
    /// Longest clip window a comprehension check is asked for, seconds (backend `comprehension.maxWindowSeconds`).
    static let lessonLibraryCheckMaxWindowSeconds: Double = 600
    /// Longest slug (concept id, theme, interest) the server accepts (backend `lessonLibrary.maxSlugChars`).
    static let lessonLibraryMaxSlugChars: Int = 60
}

// MARK: - Speaking engine foundations (wave 2: SE-0, SE-1, SE-5 guards, SE-6 evidence, live-call routing, Kiri's language ramp). Edit only inside this block.

nonisolated extension Tuning {
    // SE-1 — transcript-level code-switch segmentation (docs/speaking-engine-design.md §1.5)
    /// A native-language (or unsure) run of at most this many words may be a target-language loanword: checked before any bridge.
    static let speakLoanwordMaxWords: Int = 2
    /// A one-word island of the other language is `unsure` when the runs either side have at least this many words.
    static let speakIslandNeighbourMinWords: Int = 2
    /// A native run is "ended" after this much silence (ms) when no target-language word followed it.
    static let speakSpanEndSilenceMs: Double = 700
    /// Wait for the way back into the target language (ms) before asking for a bridge.
    static let speakBridgeAfterContextMs: Double = 600
    /// Target-language words sent before a span (current and previous sentence).
    static let speakBridgeBeforeWords: Int = 12
    /// Target-language words sent after a span.
    static let speakBridgeAfterWords: Int = 3
    /// Language ID over transcript words: a margin (mean log-probability per character, native minus target) at least this
    /// far from 0 decides the word; closer is `unsure`.
    static let speakLidMinMargin: Double = 0.5
    /// Added to a language's score when the word is in that language's word list.
    static let speakLidInListBonus: Double = 1.0
    /// Character n-gram order of the language-ID models.
    static let speakLidNgramOrder: Int = 3
    /// Add-k smoothing of the n-gram counts.
    static let speakLidSmoothingK: Double = 0.5
    /// Words with fewer letters than this are decided only by the word lists (too short for n-grams).
    static let speakLidMinLetters: Int = 3
    /// Most words in one LLM span-detection request; longer transcripts are sent in sentence-aligned chunks.
    static let speakSpanDetectionMaxWords: Int = 400

    // One journal path (owner, 8 December 2026): chunked transcription during the session (`speak-transcribe`,
    // the chunked tier; docs/speaking-engine-design.md §11). The server's caps are backend CONFIG.speak.transcribe.
    /// The Edge Function the phone uploads chunks to.
    static let speakTranscribeFunction: String = "speak-transcribe"
    /// The consent-gated Edge Function that receives contextual text for bridge and segment requests.
    static let speakAssistFunction: String = "speak-assist"
    /// Audio level frames the chunk planner reads (seconds per frame).
    static let speakTranscribeFrameSeconds: Double = 0.1
    /// A chunk is cut at the first pause once it holds this many seconds of audio…
    static let speakTranscribeChunkTargetSeconds: Double = 15
    /// …never shorter than this (except the session's last chunk)…
    static let speakTranscribeChunkMinSeconds: Double = 10
    /// …and never longer than this: with no pause by then, it is cut at the quietest stretch.
    static let speakTranscribeChunkMaxSeconds: Double = 20
    /// A pause is at least this long (seconds) of frames below the silence level.
    static let speakTranscribeMinPauseSeconds: Double = 0.3
    /// Frames below this level (dBFS) are silence. A last chunk with no louder frame is not sent.
    static let speakTranscribeSilenceDb: Double = -40
    /// The longest session the server transcribes (backend `transcribe.maxSessionSeconds`).
    static let speakTranscribeMaxSessionSeconds: Double = 600
    /// The largest chunk the server accepts (backend `transcribe.maxChunkBytes`).
    static let speakTranscribeMaxChunkBytes: Int = 2_000_000
    /// The most chunks one session may send (backend `transcribe.maxChunksPerSession`).
    static let speakTranscribeMaxChunksPerSession: Int = 120
    /// The most chunk results one poll may ask for (backend `transcribe.maxSeqsPerPoll`).
    static let speakTranscribeMaxSeqsPerPoll: Int = 20
    /// Sends of one chunk (network failures, or "missing" after done) before it is given up as a gap.
    static let speakTranscribeMaxSendAttempts: Int = 3
    /// Seconds one upload or poll may take.
    static let speakTranscribeTimeout: TimeInterval = 30

    // SE-1 — the bridge picker (§1.6)
    /// A bridge may replace at most this many of the learner's words before the span.
    static let speakBridgeMaxReplaceBefore: Int = 2
    /// Context words kept before the fragment in the bridge spot ("…allé **à la quincaillerie** pour…").
    static let speakBridgeDisplayKeptWords: Int = 1
    /// A lemma counts as known when P(known) is at least this.
    static let speakBridgeKnownMin: Double = 0.5
    /// A lemma being learned (`learningLemmaIds`) counts this much of a known one.
    static let speakBridgeLearningLemmaCredit: Double = 0.5

    // SE-5 — the analysis parser and guards G1–G11 (§2.2–2.4)
    /// G4: the lowest recogniser confidence over a span and one word either side.
    static let speakMinWordConfidence: Double = 0.80
    /// G4's window: words either side of the span.
    static let speakConfidenceMarginWords: Int = 1
    /// G7: the model's confidence an issue needs to count.
    static let speakIssueMinModelConfidence: Double = 0.7
    /// An uncounted issue is shown only at this model confidence or more.
    static let speakIssueShowMinConfidence: Double = 0.5
    /// G6: phonetic keys within this many edits are a possible mishearing (wrong_word in speech).
    static let speakNearHomophoneMaxEdits: Int = 1
    /// G8: a concept counts only at or below the learner's band plus this many levels.
    static let speakEvidenceMaxBandAbove: Int = 0
    /// G10: a session needs this many final target-language words before anything in it counts.
    static let speakMinTargetWordsForEvidence: Int = 30
    /// A session whose median target-word confidence is below this books nothing ("hard to hear you").
    static let speakLowQualityMedianConfidence: Double = 0.75
    /// G11: a span reproducing a bridge shown within this many seconds is the screen's words, not the learner's.
    static let speakAssistedWindowSeconds: Double = 90
    /// Caps on what one analysis may report.
    static let speakAnalysisMaxIssues: Int = 12
    static let speakAnalysisMaxSwitches: Int = 20
    static let speakAnalysisMaxWentWell: Int = 3

    // SE-6 — evidence booking (§2.5–2.6): the same door and weight as a Talk or Text scene
    /// Speaking evidence weight: defined AS the scene weight (a test pins them equal).
    static let speakEvidenceWeight: Double = sceneUseEvidenceWeight
    /// At most this many credits and misses per concept per session (a session is one occasion).
    static let speakMaxCreditsPerConceptPerSession: Int = 1
    static let speakMaxMissesPerConceptPerSession: Int = 1
    /// A session shorter than this (seconds of speech) gets no recap and books nothing but the day.
    static let speakMinSecondsForRecap: Double = 20
    /// …or with fewer target-language words than this.
    static let speakMinTargetWordsForRecap: Int = 8
    /// Phrase, word and concept-need targets kept per language (oldest out).
    static let speakPhraseTargetMax: Int = 50
    static let speakWordTargetMax: Int = 100
    static let speakConceptNeedMax: Int = 30
    /// Sessions whose booking is remembered for idempotence (re-analysis after "Keep talking").
    static let speakLedgerSessionsKept: Int = 200

    // Kiri's own-language → target-language ramp (pass 3, "Kiri ramps from the learner's own language")
    /// The target-language share band per level: evidence moves Kiri inside it, the level sets it. Nil level = from zero.
    static let kiriRampNoLevelFloor: Double = 0.0
    static let kiriRampNoLevelCeiling: Double = 0.3
    static func kiriRampFloor(_ level: CEFRLevel) -> Double {
        switch level {
        case .A1: return 0.1
        case .A2: return 0.4
        case .B1: return 0.7
        case .B2, .C1, .C2: return 0.9
        }
    }
    static func kiriRampCeiling(_ level: CEFRLevel) -> Double {
        switch level {
        case .A1: return 0.6
        case .A2: return 0.85
        case .B1, .B2, .C1, .C2: return 1.0
        }
    }
    /// Proven phrases and productively proven concepts at which each evidence term is full.
    static let kiriRampPhrasesForFull: Double = 40
    static let kiriRampConceptsForFull: Double = 15
    /// Weights of the evidence terms (phrases, concepts, recent target-language share in speaking); they sum to 1.
    static let kiriRampPhraseWeight: Double = 0.4
    static let kiriRampConceptWeight: Double = 0.3
    static let kiriRampSpeakingShareWeight: Double = 0.3
    /// Stage edges on the target share: native-led below the first, mixed below the second, target-led below the switch.
    static let kiriRampNativeLedBelow: Double = 0.35
    static let kiriRampMixedBelow: Double = 0.65
    /// At or above this share Kiri speaks the target language only, and says so once.
    static let kiriRampTargetOnlyAt: Double = 0.9
    /// Once target-only, Kiri goes back only below the switch minus this (no flapping).
    static let kiriRampTargetOnlyHysteresis: Double = 0.15
}

// MARK: - Feed backend (FE-8): the v2 pool client, FeedItem v2 and the safe fallback. Edit only inside this block.

nonisolated extension Tuning {
    /// Ask the shared clip pool (`POST /functions/v1/feed`, "v": 2) before the direct path.
    static let feedPoolEnabled: Bool = true
    /// When the pool fails (unreachable, an error, an empty first page), use the direct
    /// YouTube path (true until FE-20); false = the curated stand-ins only.
    static let feedDirectYouTubeFallback: Bool = true
    /// The pool request gives up after this long and the fallback answers.
    static let feedPoolRequestTimeoutSeconds: Double = 4
    /// Candidates one pool request asks for (the server clamps to its own maximum, 200).
    static let feedPoolCandidateLimit: Int = 150
    /// Fetch again when the unseen usable candidates of a pool page drop below this.
    static let feedCandidateRefetchBelow: Int = 30
    /// After a pool failure, the direct path answers for this long before the pool is asked again.
    static let feedPoolRetryAfterSeconds: Double = 300
    /// Most ids a request sends as `exclude` (the server keeps 400): cards held first, then seen, newest first.
    static let feedPoolExcludeMax: Int = 400
    /// The news mix a request asks for until the learner sets one (§2.2: international, own country, interests).
    static let feedPoolNewsIntl: Double = 0.4
    static let feedPoolNewsCountry: Double = 0.3
    static let feedPoolNewsInterests: Double = 0.3
    /// Fill `FeedModel.lexProfiles` (FE-6 zones for the flow controller) from pool items.
    /// Off until FE-10 ranks by f(c): measured in wave 2 (Appendix G), FE-6 zones on the
    /// v1 ranking leave the ease-off no comfort card (G14 fails, G2 drifts). The cards'
    /// own `lex` is always kept: subtitle taps resolve lemmas from it either way.
    /// FE-10 turned it on together with its ranking by f(c) (Appendix G).
    static let feedLexZonesEnabled: Bool = true
    /// A paid learner's personal rewrite (`rewrite` function) gives up after this long; the
    /// shared level version already on the card opens instead.
    static let feedPersonalRewriteTimeoutSeconds: Double = 8
    /// Most weak concept ids a personal rewrite is tailored to (backend `rewrite.maxWeakConcepts` = 12).
    static let feedPersonalRewriteMaxWeakConcepts: Int = 8
}

nonisolated extension Tuning {
    // MARK: Feed engine v1 — taste (FE-9) — taste v2: topic-tree, creator, format and music taste, lazy decay, the session layer, the domain bandit and τ (build plan §2.4, §2.6, FE-9; pass 3 notes 8 December 2026, music)
    /// Long-term node, creator, format, artist and music values halve every this many days (lazy decay).
    static let feedTasteHalfLifeDays: Double = 30
    /// Session affinity halves every this many content cards.
    static let feedSessionHalfLifeCards: Double = 10
    /// Minutes without a card after which a session starts afresh.
    static let feedSessionIdleResetMinutes: Double = 30
    /// Weight of the session layer S(t) next to long-term affinity A(t).
    static let feedSessionAffinityWeight: Double = 0.6
    /// Weight of the profile layer P(t) (declared interests, Kiri facts, search topics).
    static let feedProfileAffinityWeight: Double = 0.4
    /// Creator affinity change for a completed card (scaled by the watched fraction), a like, save or share.
    static let feedCreatorDeltaWatched: Double = 0.15
    /// Creator affinity change for a fast skip.
    static let feedCreatorDeltaSkip: Double = -0.05
    /// Format affinity change for a completion (+) or a fast skip (−).
    static let feedFormatDelta: Double = 0.05
    /// A fast skip on a card below the learner's window counts for taste at this factor (§2.6).
    static let feedSkipBelowWindowTasteFactor: Double = 0.3
    /// Difficulty tolerance τ change per too-hard / too-easy signal.
    static let feedToleranceStep: Double = 0.01
    /// Range of τ (it shifts FE-6's coverage window).
    static let feedToleranceRange: ClosedRange<Double> = -0.05...0.05
    /// Strength s of the domain bandit's prior Beta(1 + s·p, 1 + s·(1 − p)) (design §7.1).
    static let feedBanditPriorStrength: Double = 5
    /// Fast skips in a row that make a session "bored" (the next slot explores).
    static let feedBoredSkipRun: Int = 3
    /// Cards that prefer the easy class after the session struggles.
    static let feedStruggleEasyCards: Int = 4
    /// Node affinity change for a share.
    static let feedTasteShareDelta: Double = 0.5
    /// Node affinity change per replay (up to `tasteRewatchMaxLoops`).
    static let feedTasteRewatchDelta: Double = 0.3
    /// Watched (or read) fraction from which a card counts as completed (bandit success).
    static let tasteCompleteFraction: Double = 0.8
    /// How fast a learner's usual dwell per kind follows what they do (the dwell that says nothing about taste).
    static let tasteDwellBaselineRate: Double = 0.1
    /// The usual dwell is read within this range (taste v2 starts at `feedTasteWatchedNeutralFraction`).
    static let tasteDwellNeutralRange: ClosedRange<Double> = 0.2...0.9
    /// Engagement (−1…1) a full fast skip counts as, for the music appetite.
    static let tasteSkipEngagement: Double = 0.5
    /// Replays beyond this many count no more.
    static let tasteRewatchMaxLoops: Int = 2
    /// A window counts as played again once this share of it has replayed (watched ÷ window − this, floored).
    static let tasteRewatchCountsFrom: Double = 0.9
    /// Bandit failures for "not interested" (design §7.1: β += 3).
    static let tasteBanditNotInterestedFailures: Double = 3
    /// Share of `feedCreatorDeltaWatched` that opening the full item gives the creator.
    static let tasteOpenedFullCreatorShare: Double = 0.5
    /// Node affinity change when the learner follows the card's creator or outlet.
    static let tasteFollowTopicDelta: Double = 0.5
    /// A followed topic node's long-term affinity is at least this (§2.4; FE-22's follows).
    static let tasteFollowTopicFloor: Double = 0.8
    /// τ change when the native-language subtitles go on (−) or off (+).
    static let tasteToleranceTranslateStep: Double = 0.005
    /// τ change per word tap beyond `tasteToleranceFreeTaps` on a comfort or easy card (§2.6).
    static let tasteToleranceTapStep: Double = 0.005
    static let tasteToleranceFreeTaps: Int = 2
    /// Format affinity change for a learning card answered (+) or scrolled past (−).
    static let tasteLearningFormatDelta: Double = 0.05
    /// A news card read at least this long is a read (dwell) signal…
    static let tasteNewsReadMinSeconds: Double = 8
    /// …reaching a full read at this many seconds.
    static let tasteNewsReadFullSeconds: Double = 40
    /// Days a "not interested" keeps its level-2 nodes and creator near-blocked (P̂n).
    static let tasteNearBlockedDays: Double = 30
    /// "Not interested" marks kept.
    static let tasteNotInterestedMarkCap: Int = 50
    /// A node's affinity is this × (its mean topic delta − the learner's mean), shrunk
    /// toward 0 by `tasteNodeEvidenceShrink` impressions, clamped to −1…1.
    static let tasteNodeMeanScale: Double = 3
    static let tasteNodeEvidenceShrink: Double = 2
    /// Most nodes, creators and artists taste keeps (the weakest go first).
    static let tasteNodeCap: Int = 400
    static let tasteCreatorCap: Int = 300
    static let tasteArtistCap: Int = 100
    /// A value whose magnitude falls below this is forgotten.
    static let tasteForgetBelow: Double = 0.001
    /// Bandit evidence per domain beyond which old evidence shrinks in proportion.
    static let tasteBanditEvidenceCap: Double = 200
    /// The population completion p the bandit prior assumes until the server sends one.
    static let tasteBanditPriorCompletion: Double = 0.35
    /// A domain whose posterior α + β is below this has low evidence (exploration).
    static let tasteBanditLowEvidence: Double = 20
    /// Content outcomes the session remembers for its detectors.
    static let tasteSessionRecentCap: Int = 20
    /// Struggling: this many too-hard signals within this many content cards.
    static let tasteStruggleTooHardCount: Int = 2
    static let tasteStruggleWindowCards: Int = 5
    /// YouTube's Music category: a video in it is music (owner, 8 December 2026).
    static let tasteMusicYouTubeCategoryId: String = "10"
    /// How much music a learner wants before taste knows (a share of content cards).
    static let tasteMusicSharePrior: Double = 0.1
    /// The appetite is this × (music cards' mean engagement − the learner's mean), shrunk toward 0 by
    /// `tasteMusicEvidenceShrink` music impressions: music is one type, so it is read conservatively.
    static let tasteMusicAppetiteScale: Double = 1
    static let tasteMusicEvidenceShrink: Double = 5
    /// The music share doubles per 1/this of appetite (halves below zero): appetite 1 → 4× the prior.
    static let tasteMusicShareDoublings: Double = 2
    /// The music share is kept in this range.
    static let tasteMusicShareRange: ClosedRange<Double> = 0.02...0.5
    /// Genres and artists the music profile lists.
    static let tasteMusicGenreHints: Int = 5
    static let tasteMusicArtistHints: Int = 5
    /// Of a request's topics, places kept for the top music genres while the appetite is not negative.
    static let tasteMusicGenreRequestSlots: Int = 3
}

// MARK: - Feed engine v1 — value model (FE-10): the scorer's weights, priors and freshness (build plan §2.4). Edit only inside this block.

nonisolated extension Tuning {
    // Engagement weights (V = w_c·P̂c + w_l·P̂l + w_s·P̂s + w_sh·P̂sh − w_k·P̂k − w_n·P̂n + …).
    /// w_c: completion.
    static let feedValueWeightComplete: Double = 1.0
    /// w_l: like.
    static let feedValueWeightLike: Double = 0.5
    /// w_s: save.
    static let feedValueWeightSave: Double = 1.5
    /// w_sh: share.
    static let feedValueWeightShare: Double = 2.0
    /// w_k: fast skip.
    static let feedValueWeightFastSkip: Double = 0.8
    /// w_n: "not interested".
    static let feedValueWeightNotInterested: Double = 6.0
    /// w_L: the learning value Learning(u,i) (owner decision 3).
    static let feedValueWeightLearning: Double = 1.0
    /// w_f: freshness.
    static let feedValueWeightFresh: Double = 0.3
    /// w_x: an explore candidate on an exploration slot (FE-11's slots).
    static let feedValueWeightExploration: Double = 0.6
    // Logit coefficients of the engagement predictions.
    /// β_aff: topic taste (FE-9's combined A + S + P).
    static let feedValueBetaAffinity: Double = 2.0
    /// β_cre: creator or outlet affinity (1 while followed).
    static let feedValueBetaCreator: Double = 0.8
    /// β_fmt: format affinity of the card's kind.
    static let feedValueBetaFormat: Double = 0.5
    /// β_fit: comprehensibility, on 2f − 1.
    static let feedValueBetaFit: Double = 1.5
    /// β_near: shares a level-2 node or creator with a recent "not interested".
    static let feedValueBetaNear: Double = 2.0
    /// β_mus: the learner's music appetite, on music items only (owner, 8 December 2026).
    static let feedValueBetaMusic: Double = 0.5
    /// β_src: a completion-logit bias per candidate source (raw `FeedCandidateSource`); none by default.
    static let feedValueSourceBias: [String: Double] = [:]
    // Device priors per kind, indexed [short, clip, news], until the server's smoothed rates arrive.
    static let feedPriorComplete: [Double] = [0.45, 0.35, 0.30]
    static let feedPriorLike: [Double] = [0.08, 0.06, 0.03]
    static let feedPriorSave: [Double] = [0.02, 0.03, 0.03]
    static let feedPriorShare: [Double] = [0.01, 0.01, 0.01]
    static let feedPriorSkip: [Double] = [0.35, 0.40, 0.35]
    static let feedPriorNotInterested: [Double] = [0.01, 0.01, 0.01]
    /// The server's rates weigh n / (n + this) against the device's (thin evidence shrinks to the device prior).
    static let feedPriorShrinkEvidence: Double = 20
    /// Probabilities are kept this far from 0 and 1 before the logit.
    static let feedValueProbabilityFloor: Double = 0.001
    // Freshness (§2.4 item 5).
    /// News freshness halves every this many hours.
    static let feedNewsFreshHalfLifeHours: Double = 24
    /// Video freshness falls linearly to 0 over this many days (the server's horizon).
    static let feedVideoFreshHorizonDays: Double = 14
    // "Why you're seeing this".
    /// The winning term must be worth at least this much of V; otherwise the card's origin explains it.
    static let feedWhyMinTerm: Double = 0.05
    /// An easy item's comprehension term counts at this share for "Easy win at your level".
    static let feedWhyEasyWinShare: Double = 1.0
    /// "Has N of the most common words you haven't proven yet" needs at least this many.
    static let feedWhyCoreWordsMin: Int = 2
    // Zones (8 December mix) relative to the support tier.
    /// Share of the support window's offset (target-only plateau − this tier's plateau) the zone thresholds move down by.
    static let feedZoneSupportShiftShare: Double = 1.0
    // Composition with the scorer (until FE-11's composer).
    /// Candidates estimated ineligible (f below `feedStretchMinFit`, from a lexical profile) come
    /// back only when the page would otherwise hold fewer than `feedMinimumContentCards`, or with "Stretch me".
    static let feedValueHoldsBackIneligible: Bool = true
    /// News summaries on a page are held to this share of its content cards (relaxed only when nothing else fits).
    static let feedValueNewsShareMax: Double = 0.25
    /// Diversity: a level-1 domain holding this share of the last `feedValueDomainWindowCards` content
    /// cards waits (relaxed after the zone and the news share, before the kind run).
    static let feedValueDomainShareMax: Double = 0.5
    static let feedValueDomainWindowCards: Int = 12
    // The load term: a card with many words the learner likely does not know is a "hard" card
    // (many word taps; the flow controller's failure), whatever its token coverage.
    /// w_load: the value lost at P̂hard = 1.
    static let feedValueWeightLoad: Double = 1.0
    /// The 85% rule's failure budget: the P̂hard a card is aimed at (the value falls by
    /// w_load per unit of distance from it), before the session's success moves it.
    static let feedValueLoadBudget: Double = 0.12
    /// The budget moves by this × (the flow's recent success − `feedFlowTargetSuccess`)…
    static let feedValueLoadBudgetGain: Double = 3.0
    /// …within 0 and this.
    static let feedValueLoadBudgetMax: Double = 0.4
    /// Expected unknown word types at which P̂hard = 0.5 (a hard card is 3+ word taps; about
    /// one tap per 8 unknown types: FE-3's dashboard recalibrates it).
    static let feedValueLoadFreeTypes: Double = 20
    /// Logistic slope of P̂hard per expected unknown word type.
    static let feedValueLoadSlope: Double = 0.2
    /// P̂hard of an item with no lexical profile.
    static let feedValueLoadUnknown: Double = 0.5
    /// The override's range for the load midpoint (word types).
    static let feedValueLoadTypesRange: ClosedRange<Double> = 0...100
    // The server's `ranker_config` override (FE-19) is clamped to these ranges.
    static let feedValueOverrideRange: ClosedRange<Double> = 0...10
    static let feedValueBetaOverrideRange: ClosedRange<Double> = 0...5
    static let feedValueSourceBiasRange: ClosedRange<Double> = -2...2
}

// MARK: - Follows (FE-22): Okiri's own follow list, its account sync and the follow share (build plan §2.5, §2.13). Edit only inside this block.

nonisolated extension Tuning {
    /// Share of content cards the composer gives to follows while unseen follow items exist
    /// (§2.5, owner decision: a guaranteed share). Server mirror: `CONFIG.feedV2.followShare`.
    static let feedFollowShare: Double = 0.30
    /// Follows may fill content slots beyond their share (a followed item that is simply the best
    /// card) up to this share of content cards; above it, slots go to other items first.
    static let feedFollowShareMax: Double = 0.6
    /// Most active follows per target language. Server mirror: `CONFIG.follows.maxPerLanguage`.
    static let followMaxPerLanguage: Int = 200
    /// Days an unfollow is kept (as a tombstone) so the account's other devices learn of it.
    /// Server mirror: `CONFIG.follows.tombstoneDays`.
    static let followTombstoneDays: Int = 90
    /// Longest label kept for a follow (a channel's, outlet's or topic's name). Server: `maxLabelChars`.
    static let followMaxLabelChars: Int = 80
    /// The `follows` Edge Function and its wire version (`CONFIG.follows.wireVersion`).
    static let followSyncFunction: String = "follows"
    static let followSyncWireVersion: Int = 1
    /// A follow or unfollow is pushed this long after the last change (taps in a row share one sync).
    static let followSyncDebounceSeconds: Double = 2
    /// A pull (the feed opening) asks the account at most this often.
    static let followSyncMinIntervalSeconds: Double = 300
    /// A sync or a channel check that has not answered by now is dropped (the list stays local).
    static let followSyncTimeoutSeconds: Double = 6
}

// MARK: - Micro packs and vocabulary in level-up (FE-13, FE-18). Edit only inside this block.

nonisolated extension Tuning {
    /// Fewest words a pack may hold (server mirror: `CONFIG.corePacks.minLemmas`).
    static let packMinItems: Int = 3
    /// Most words a word or phrase pack may hold (server mirror: `CONFIG.corePacks.maxLemmas`).
    static let packMaxItems: Int = 6
    /// Most words and phrases a scenario pack may hold (the library's scenario shape).
    static let packScenarioMaxItems: Int = 8
    /// Packs one page of the core-words track lists (server mirror: `CONFIG.corePacks.pageSize`).
    static let packPageSize: Int = 6
    /// Words per core pack, for the daily budget (server mirror: `CONFIG.corePacks.packSize`).
    static let packWordsPerPack: Int = 5
    /// Pack cards kept ready for the feed at once (the shelf the feed reads synchronously).
    static let packShelfSize: Int = 3
    /// The `lessons` Edge Function serves the track and the packs (`op: "track"`, a `get` with a `packId`).
    static let packFunction: String = "lessons"
    /// A track or pack request that has not answered by now is dropped (no pack this time).
    static let packRequestTimeoutSeconds: Double = 8
    /// Seconds a reviewed source-analysis request (`lessons` `op: "reviewedScript"`) may take before the cue shows no reviewed analysis.
    static let reviewedScriptRequestTimeout: TimeInterval = 8
    /// The track is asked again at most this often per language (the shelf refills from what it has).
    static let packRefreshMinIntervalSeconds: Double = 600
    /// Graded checks on pack words (recall or recognition) offered to the planner per compose.
    static let packWordCheckPoolSize: Int = 6
    /// Pack ids the core-track cursor remembers as already shown, per language (oldest dropped).
    static let packConsumedCap: Int = 400

    /// FE-18: the vocabulary part of a level-up counts only while this is on. Off until the
    /// word-knowledge estimate is calibrated (owner, 7 December 2026, evening: "the vocabulary
    /// part switches on only once the word-knowledge estimate is reliable"); with it on, an
    /// unreliable estimate still never blocks (`VocabularyGateStatus.notMeasured`).
    static let levelUpVocabularyEnabled: Bool = false
}

// MARK: - Guardrails and the 8 December night decisions (wave 3): the standard AI guardrails' device side, the pronunciation scorer default. Edit only inside this block.

nonisolated extension Tuning {
    /// Version of the `safety` verdict the app reads (server: `CONFIG.guardrails.version`).
    static let safetyWireVersion: Int = 1
    /// Kiri and the Talk/Text scenes name their surface (`guard`) on every chat request, so the
    /// proxy applies the guardrails. Off sends the old, unguarded wire (a kill switch; keep on).
    static let safetyGuardEnabled: Bool = true
    /// The international helpline directory shown with every crisis notice (it lists local lines
    /// for every country; the region's own line is added where `CrisisResources` knows it).
    static let safetyHelplineDirectory: String = "findahelpline.com"

    /// Pronunciation feedback (owner, 8 December 2026, night): the free MMS-based scorer at the
    /// Practice level in every language. Server mirror: `CONFIG.pronunciation`.
    static let pronunciationDefaultScorer: String = "mms"
    /// Pronunciation scores never count toward level-up (server: `countsTowardLevel`).
    static let pronunciationCountsTowardLevel: Bool = false
}

// MARK: - Feed engine v1 — composition (FE-11): the composer's rules, exploration slots and the per-swipe recompose (build plan §2.4 item 6, §2.5, §2.6). Edit only inside this block.

nonisolated extension Tuning {
    /// Upcoming cards a recompose never touches: the next card and the one after it are
    /// prepared and playing; everything beyond them is re-scored and re-composed per swipe.
    static let feedLockedAhead: Int = 2
    /// Content slots a recompose fills after the locked cards at least (the projected tail).
    static let feedRecomposeMinContent: Int = 6
    /// At most this many content cards in a row from one level-2 topic node.
    static let feedTopicRunMax: Int = 2
    /// The window (content cards) the domain share, the level mix, the sensitive cap and the
    /// exploration cap count over.
    static let feedDomainWindowCards: Int = 12
    /// No level-1 domain above this share of the window, unless fewer than
    /// `feedDomainCapMinPositiveDomains` domains have positive affinity.
    static let feedDomainWindowShareMax: Double = 0.4
    /// The domain cap applies once the learner likes at least this many domains.
    static let feedDomainCapMinPositiveDomains: Int = 3
    /// Followed items count at this weight in the domain window (a sports follower can still
    /// get a sports-heavy feed).
    static let feedFollowDomainWeight: Double = 0.5
    /// News summaries at most this share of content cards, at every level (summaries are
    /// written at the learner's level; the feed is not a news feed). Followed outlets are exempt.
    static let feedNewsShareMax: Double = 0.25
    /// The level mix per window, by FE-6 coverage class: easy (above the comfort window) and
    /// stretch (below it) at most these shares; comfort fills the rest. FE-12's stretch zone
    /// (owner mix, 25–30% stretch) is served from the comfort window's lower edge first.
    static let feedLevelMixEasy: Double = 0.2
    static let feedLevelMixStretch: Double = 0.1
    /// The level mix with "Stretch me" on.
    static let feedLevelMixStretchModeEasy: Double = 0.1
    static let feedLevelMixStretchModeStretch: Double = 0.4
    /// Items on a sensitive topic node at most this many per window.
    static let feedSensitivePerWindow: Int = 1
    /// One level-2 node at most this many of the last `feedNodeWindowCards` content cards (FE-1 G6:
    /// at least 6 distinct nodes per 20, while a strong interest still fills a good share).
    static let feedNodeWindowMax: Int = 4
    static let feedNodeWindowCards: Int = 20
    /// Exploration slots: this share of content slots (§2.4 item 6) …
    static let feedExplorationSlotShare: Double = 0.15
    /// … at most this many per window …
    static let feedExplorationPerPage: Int = 2
    /// … and never in the first this-many content cards of a session (nor two in a row).
    static let feedExplorationNoEarlyCards: Int = 2
    /// A recompose of 200 candidates must take at most this long on an iPhone 12 class
    /// device (the harness's release-build proxy asserts 5 ms).
    static let feedRecomposeBudgetMs: Double = 8
    /// Off: the feed composes page by page as before FE-11 (a kill switch; keep on).
    static let feedPerSwipeRecompose: Bool = true
    /// The insert pools and the vocabulary basis are read from the store again after an
    /// answer, or after this many content swipes (a recompose otherwise reuses them).
    static let feedRecomposeInputsEveryCards: Int = 6
    /// Tap calibration (§2.6 step 1): word taps against the taps the estimate expects move τ.
    static let feedTapCalibrationEnabled: Bool = true
    /// Taps per expected unknown word type (FE-10's load assumption: about one tap per 8).
    static let feedTapCalibrationTapsPerUnknownType: Double = 0.125
    /// Expected taps are capped here (few learners tap more on one card, however hard).
    static let feedTapCalibrationExpectedCap: Double = 3
    /// Cards watched below this share teach nothing about taps.
    static let feedTapCalibrationMinWatched: Double = 0.3
    /// τ per tap of difference, and the largest move one card makes.
    static let feedTapCalibrationGain: Double = 0.003
    static let feedTapCalibrationMaxStep: Double = 0.006
}

// MARK: - First session and the graded review of pack words (FE-15) (build plan §2.8; wave 3 follow-ups). Edit only inside this block.

nonisolated extension Tuning {
    /// Words one graded pack-review card holds (each a meaning pick or a typed recall).
    static let packReviewWordsPerCard: Int = 5
    /// Fewer pack words due than this stay single checks instead of a review card.
    static let packReviewMinWords: Int = 2
    /// Review cards offered to the planner per compose.
    static let packReviewCardsMax: Int = 3
    /// Pack words due a graded check, read per compose (cards × words, with room for singles).
    static let packReviewPoolWords: Int = 16
    /// A review card is one flow outcome: a success when at least this share was right.
    static let packReviewFlowSuccessShare: Double = 0.5

    /// The first session (§2.8): broad-appeal openers after Today …
    static let firstSessionOpeners: Int = 3
    /// … a word pack after this many content cards (beginner band) …
    static let firstSessionPackAfterCard: Int = 3
    /// … and the starter request races this budget on a fresh install; Okiri's own cards
    /// (Today, a word pack) show first when it loses.
    static let firstSessionCardBudgetMs: Double = 1_000
    /// Starter items per domain the server keeps per starter band (owner curation).
    static let starterItemsPerDomain: Int = 3
    /// Signals that the learner is well above the starter band before it moves up one band
    /// within the session (at most one band a session).
    static let firstSessionBandUpSignals: Int = 3
    /// A content card counts toward a band-up when completed with at most this many word taps.
    static let firstSessionBandUpMaxTaps: Int = 0
    /// A first pack answered at this share correct or better counts as a band-up signal.
    static let firstSessionBandUpPackShare: Double = 1.0
    /// The bandit's population prior strength (§2.8 item 5: Beta(1 + s·p_d, 1 + s·(1 − p_d))).
    static let firstSessionBanditPriorStrength: Double = 5
    /// Fewest candidates of a domain with server priors before their mean completion is used as p_d.
    static let firstSessionBanditPriorMinItems: Int = 3
    /// Content cards of a first session ordered by the script (after them the engine takes over).
    static let firstSessionScriptedCards: Int = 12
    /// A clip watched to at least this share of its window counts as completed (band-up signal).
    static let firstSessionCompletedFraction: Double = 0.9
}

// MARK: - Context signals (wave 4): time of day, the sitting's length, the connection, place and motion (pass 3 notes, 8 December 2026). Edit only inside this block.

nonisolated extension Tuning {
    /// Every context count loses this share per new event (old habits fade).
    static let feedContextDecayPerEvent: Double = 0.005
    /// Context buckets kept per language (the thinnest go first).
    static let feedContextBucketCap: Int = 48
    /// Evidence a bucket needs before its own rates count fully (shrinks toward the learner's overall).
    static let feedContextShrinkEvidence: Double = 8
    /// The learning share moves at most this much up or down in a context (×(1 ± this)).
    static let feedContextLearningTiltMax: Double = 0.3
    /// Value bias per content kind: gain on (completion here − overall), capped.
    static let feedContextKindBiasGain: Double = 1.0
    static let feedContextKindBiasMax: Double = 0.3
    /// On a metered or constrained (Low Data Mode) connection long clips lean down.
    static let feedContextMeteredClipBias: Double = -0.1
    static let feedContextConstrainedClipBias: Double = -0.3
    /// A sitting this long leans to comfort (less stretch).
    static let feedContextLongSessionMinutes: Double = 25
}

// MARK: - App Store blockers (wave 4: AS-1b account deletion, AS-2 AI consent, AS-3 legal links; docs/app-store-submission-kit.md). Edit only inside this block.

nonisolated extension Tuning {
    // AS-3: legal and support links. Placeholders on okiri.app until the owner buys the domain and the
    // pages are published (kit §8, AS-9); YouTube's and Google's are their real pages (YouTube III.A.1/2).
    static let legalPrivacyPolicyURL: String = "https://okiri.app/privacy"
    static let legalTermsURL: String = "https://okiri.app/terms"
    static let legalSupportURL: String = "https://okiri.app/support"
    static let legalYouTubeTermsURL: String = "https://www.youtube.com/t/terms"
    static let legalGooglePrivacyURL: String = "https://policies.google.com/privacy"
    /// The version of the Terms and Privacy Policy the Welcome footer asks the learner to accept
    /// (`PrivacyConsents.legalAcceptedVersion`). Bump it when either changes materially.
    static let legalTermsVersion: Int = 1

    // AS-2: the third-party AI consent (kit §4.6). Must equal APP_STORE_CONFIG.aiConsent.currentVersion and
    // learnerContentHeader on the server (checked by backend tests/ai_consent_test.ts).
    static let aiConsentVersion: Int = 2
    static let aiConsentLearnerContentHeader: String = "x-okiri-learner-content"
    /// The consent function (record, withdraw, read).
    static let aiConsentFunction: String = "consent"
    static let aiConsentTimeout: TimeInterval = 15
    /// The audio-training opt-in (18+, off by default) is not offered until the speech worker can delete a
    /// learner's recordings (AS-1c) and keep them (speech hosting is deferred, pass-3 notes 8 December).
    static let aiTrainingConsentOffered: Bool = false

    // AS-2: "Report this reply".
    static let aiReportFunction: String = "ai-report"
    static let aiReportTimeout: TimeInterval = 15
    /// The reply text sent when the learner ticks "include the message" is cut to this many characters.
    static let aiReportMaxMessageChars: Int = 4_000

    // AS-1b: account and guest data deletion.
    static let deleteAccountFunction: String = "delete-account"
    static let deleteInstallDataFunction: String = "delete-install-data"
    /// Deletion waits for the server; a slow answer is not a failure the learner should retry at once.
    static let deleteAccountTimeout: TimeInterval = 45
    /// What the sheet promises when a step is still finishing (the server's APP_STORE_CONFIG.deletion.finishingWithinDays).
    static let deleteAccountFinishingDays: Int = 7
}

// MARK: - Monetization device layer (wave 4: MZ-7 entitlement, feature gate, paywall policy; docs/monetization-spec.md). Edit only inside this block.

nonisolated extension Tuning {
    /// The `entitlements` function and its contract version (backend MONETIZATION_CONFIG.entitlements; checked by
    /// backend tests/entitlements_api_test.ts).
    static let entitlementsFunction: String = "entitlements"
    static let entitlementsContractVersion: Int = 1
    static let entitlementsTimeoutSeconds: Double = 12
    /// The app asks the server at launch, at sign-in and on foreground, at most this often.
    static let entitlementsRefreshMinSeconds: TimeInterval = 15 * 60
    /// Device-only tolerance when reading a server expiry (§8: never trust local time for grace beyond this).
    static let entitlementClockSkewSeconds: TimeInterval = 10 * 60
    /// The beta build is all open (D6, `paywall.allOpen`): every signed-in learner reads as the `beta` plan on the
    /// device, and the server's `entitlements` get grants the matching `beta` row. FE-19 remote config replaces this.
    static let paywallAllOpen: Bool = true
    /// Remote-config defaults for the `paywall` section (§5.4), and its clamps.
    static let paywallEnabled: Bool = true
    static let paywallOpenWeekDays: Int = 7
    static let paywallOpenWeekDaysRange: ClosedRange<Int> = 5...10
    static let paywallStoreKitTrialOnAnnual: Bool = true
    static let paywallShowMax: Bool = true
    static let paywallShowFamily: Bool = true
    static let paywallRecapCardOnDay7: Bool = false
    /// The free learning taste (D4): shared-library learning cards and on-device glosses a day, and their clamps.
    static let paywallFreeLearningCardsPerDay: Int = 2
    static let paywallFreeLearningCardsRange: ClosedRange<Int> = 0...6
    static let paywallFreeGlossesPerDay: Int = 5
    static let paywallFreeGlossesRange: ClosedRange<Int> = 0...20
    /// The open-week day the "days left" message shows (day 5 of 7), counted from the grant's start.
    static let paywallOpenWeekReminderDay: Int = 5
}

// MARK: - Retention: local notifications (wave 4: RL-1 beta slice; docs/retention-lifecycle-spec.md §3, §5, §6). Edit only inside this block.

nonisolated extension Tuning {
    /// The streak saver needs at least this streak (§3.2).
    static let notifyStreakMin: Int = 2
    /// Habitual time: the median local minute of learning moments over this many days, rounded to this step,
    /// minus the lead; the default with fewer data points than the minimum.
    static let notifyHabitLookbackDays: Int = 14
    static let notifyHabitRoundMinutes: Int = 15
    static let notifyHabitLeadMinutes: Int = 30
    static let notifyHabitMinSamples: Int = 4
    static let notifyDefaultNudgeMinute: Int = 19 * 60
    /// The nudge window: never before this local minute, and at least this long before local midnight.
    static let notifyNudgeEarliestMinute: Int = 17 * 60
    static let notifyNudgeBeforeMidnightMinutes: Int = 120
    /// No nudge within this long after the app was last in the foreground.
    static let notifyForegroundQuietSeconds: TimeInterval = 2 * 3600
    /// Review due: at least this many due, and no review for this many days.
    static let notifyReviewDueMin: Int = 5
    static let notifyReviewIdleDays: Int = 2
    /// The weekly recap: weekday (1 = Sunday, Gregorian) and local minute.
    static let notifyRecapWeekday: Int = 1
    static let notifyRecapMinute: Int = 18 * 60
    /// Caps (§5.1), Normal and Fewer.
    static let notifyNudgesPerDay: Int = 1
    static let notifyContentPerDay: Int = 1
    static let notifyTotalPerDay: Int = 2
    static let notifyTotalPerDayFewer: Int = 1
    static let notifyRollingWeek: Int = 5
    static let notifyRollingWeekFewer: Int = 3
    static let notifyMinGapSeconds: TimeInterval = 3 * 3600
    /// Fatigue: this many delivered in a row with none opened → nudges every other day; the second → nudges off.
    static let notifyFatigueEveryOtherDay: Int = 3
    static let notifyFatigueNudgesOff: Int = 5
    /// Quiet hours default (local minutes from midnight): 21:00–08:30.
    static let notifyQuietStartMinute: Int = 21 * 60
    static let notifyQuietEndMinute: Int = 8 * 60 + 30
    /// The planner looks this many days ahead and keeps at most this many pending requests (iOS keeps 64).
    static let notifyPlanHorizonDays: Int = 7
    static let notifyMaxPending: Int = 20
    /// Ledger sizes kept on the device.
    static let notifyLearningMomentsKept: Int = 200
    static let notifyLedgerKept: Int = 60
    /// Two learning moments closer than this count once (a lesson's answers are one moment).
    static let notifyLearningMomentMergeSeconds: TimeInterval = 10 * 60
    /// The soft permission ask (§6.1): asked at most this many times, at least this many days apart; the first ask
    /// needs a learning win on a second distinct day (or this streak); each re-ask needs a higher streak.
    static let notifyAskMaxTimes: Int = 3
    static let notifyAskMinDaysApart: Int = 7
    static let notifyAskStreakTrigger: Int = 3
    static let notifyAskReaskStreaks: [Int] = [3, 7]
    /// Copy budgets (§7): title and body characters.
    static let notifyTitleMaxChars: Int = 40
    static let notifyBodyMaxChars: Int = 120
    /// Identifier prefix of every local request Okiri plans (the scheduler replaces only these).
    static let notifyRequestPrefix: String = "okiri.local."
}

nonisolated extension Tuning {
    // MARK: Tailored news on the device and official Okiri accounts (wave 4: FE-14, task #35). Edit only inside this block.
    // NewsAPI is retired (owner, 8 December 2026): news reaches the app only from the v2 pool.

    /// The news mix a learner starts with (§2.9): international, their country, their interests (sums to 1).
    static let feedNewsMixDefault: (intl: Double, country: Double, interests: Double) = (0.4, 0.3, 0.3)
    /// How far learned behaviour may move each bucket's share away from the stated mix (± this, §2.9 "Feedback").
    static let feedNewsMixDrift: Double = 0.15
    /// How fast a bucket's engagement estimate follows each signal on one of its stories (0…1, an EWMA rate).
    static let feedNewsMixLearnRate: Double = 0.1
    /// A news card read at least this far counts as engagement for its bucket; below it, leaving is neutral.
    static let feedNewsMixReadFraction: Double = 0.5
    /// The emphasis a learner can give a bucket in Settings (Less · Normal · More), as weights before normalising.
    static let feedNewsEmphasisWeights: (less: Double, normal: Double, more: Double) = (0.5, 1.0, 2.0)
    /// Read (Learn → Read): news items asked of the pool in one load.
    static let readNewsPoolLimit: Int = 30
    /// Read: seconds the pool may take before the screen shows the curated stories with a banner.
    static let readNewsTimeoutSeconds: Double = 6

    /// Most of the recent content window official Okiri cards may take (task #35: never over-dominating).
    static let feedOfficialShareMax: Double = 0.10
    /// The share when the learner follows at least one official account.
    static let feedOfficialShareMaxFollowed: Double = 0.20
    /// Recent content cards the official share is measured over (and the page a compose fills).
    static let feedOfficialShareWindow: Int = 20
    /// At most this many official cards are offered to one compose.
    static let feedOfficialMaxPerCompose: Int = 1
}

nonisolated extension Tuning {
    // MARK: Feed engine v1 — profile priors and Kiri memory (FE-17) and progressive profiling (FE-23). Edit only inside this block.
    // Build plan §2.11 and §2.14. The profile and Kiri's memory are kept per target language and
    // travel in the learner's account (pass 3, wave 2: "everything is stored in the learner's account").

    /// Profile prior P(t) of a node a stated goal points at (FE-17).
    static let profileGoalWeight: Double = 0.3
    /// Profile prior of a declared interest (a "More like this?" yes, a topic picked in Settings).
    static let profileDeclaredInterestWeight: Double = 0.5
    /// Declared interests kept per language (oldest drop first).
    static let profileDeclaredInterestsMax: Int = 24
    /// Most profile nodes a feed request carries (`profileTopics`), strongest first.
    static let profilePriorRequestTopics: Int = 12
    /// A Kiri fact lasts this long when nothing says otherwise.
    static let kiriFactDefaultDays: Int = 30
    /// The prior a Kiri fact gives its nodes (before its fade).
    static let kiriFactDefaultWeight: Double = 0.5
    /// The last share of a fact's life over which its weight fades linearly to 0 (0 = a hard stop at expiry).
    static let kiriFactFadeShare: Double = 0.25
    /// Facts Kiri may hold per language (the oldest expire first when it is full): small and learner-visible.
    static let kiriMemoryMaxFacts: Int = 20
    /// Characters a fact's learner-visible label may hold.
    static let kiriFactLabelMaxChars: Int = 80
    /// Longest a fact may last.
    static let kiriFactMaxDays: Int = 365
    /// Forgotten facts are remembered as tombstones this long, so another device's copy never brings one back.
    static let kiriForgottenRetentionDays: Int = 180

    /// Days 1…this of a learner's first week get the phased asks (§2.14).
    static let profilingWindowDays: Int = 7
    static let profilingMaxAsksPerSession: Int = 1
    static let profilingMaxAsksPerDay: Int = 2
    /// No ask before this many content cards have left the screen in a session (the first open included).
    static let profilingQuietCards: Int = 6
    /// A skipped ask may come back once, this many days later; then never.
    static let profilingRetryAfterDays: Int = 2
    /// After the first week only "More like this?" stays, at most once per this many days.
    static let profilingLateAskEvery: Int = 3
    /// "More like this?": a content card watched at least this far (or looped).
    static let profilingLongWatchFraction: Double = 0.8
    /// "What news do you want?": the first news card read at least this many seconds (or opened).
    static let profilingNewsReadSeconds: Double = 15
    /// `profileCompleteness` a learner should reach by day 7 (the FE-1 G11b bar).
    static let profilingCompletenessTarget: Double = 0.75
    /// "What do you want <language> for?" from this day of the first week (day 1 is the first open).
    static let profilingGoalsFromDay: Int = 2
    /// "More like this?" also when this many items of one creator were completed (all time).
    static let profilingCreatorCompletions: Int = 2
    /// "Follow <topic>?" when one level-2 node was completed this many times in a session.
    static let profilingTopicCompletions: Int = 3
    /// "How much do you already know?" after this many comfortable completions, or this many too-hard signals.
    static let profilingLevelEasyCompletions: Int = 2
    static let profilingLevelTooHardSignals: Int = 2
    /// A domain counts toward completeness once its bandit holds this much evidence.
    static let profilingDomainEvidenceMin: Double = 3
    /// Domains with evidence that make the taste part of completeness whole (when nothing is followed).
    static let profilingCompletenessDomains: Int = 3
    /// Value of information per ask (the expected change in the feed if answered); the highest due ask wins.
    static let profilingValueGoals: Double = 0.6
    static let profilingValueLevel: Double = 0.7
    static let profilingValueNews: Double = 0.5
    /// The news ask's value when the learner's feed carries no news (it still fills the profile).
    static let profilingValueNewsNoShare: Double = 0.1
    static let profilingValueNewsCountry: Double = 0.35
    static let profilingValueFollowTopic: Double = 0.4
    static let profilingValueMoreLikeThis: Double = 0.3
    /// Added to "More like this?" when the card's domain has little bandit evidence.
    static let profilingValueLowEvidenceBonus: Double = 0.1
}

// MARK: - Speaking device client, speed scrub and the productive flag (wave 4: the chunked transcribe transport and routing client; scrub sideways on every video; per-concept `productive`). Edit only inside this block.

nonisolated extension Tuning {
    // The speaking device client (docs/speaking-engine-design.md §11; CONFIG.speak).
    /// The function that serves the routing table (`CONFIG.speak.routing`, verify_jwt off).
    static let speakRouteFunction: String = "speak-route"
    /// A cached routing table is re-fetched after this many seconds (the server bumps `version` on change).
    static let speakRouteRefreshSeconds: Double = 6 * 3600
    /// Timeout of the routing-table fetch, seconds.
    static let speakRouteTimeout: TimeInterval = 10
    /// UserDefaults key of the last routing table the device saw.
    static let speakRouteCacheKey: String = "okiri.speak.routeTable.v1"
    /// The live streaming recogniser client (speak-token) is on the device. Until it is, a live-tier
    /// language's transcript is written right after the session through stt-proxy (§1.9).
    static let speakLiveStreamingAvailable: Bool = false
    /// Poll interval when the server named none, seconds (`CONFIG.speak.transcribe.pollAfterSeconds`).
    static let speakTranscribeDefaultPollSeconds: Double = 2
    /// Backoff after failures in a row: base × 2^(n−1), capped (seconds).
    static let speakTranscribeBackoffBaseSeconds: Double = 1
    static let speakTranscribeBackoffMaxSeconds: Double = 8
    /// How long the end of a session waits for the last chunks' words before handing back what is ready.
    static let speakTranscribeFinishWaitSeconds: Double = 45
}

nonisolated extension Tuning {
    // Speed scrub sideways on every video (pass 3 notes, "Speed controls everywhere"; music follow-ups).
    /// The rates a sideways scrub lands on: the YouTube player's supported rates from 0.5× to 1.5×.
    static let videoScrubRates: [Double] = [0.5, 0.75, 1.0, 1.25, 1.5]
    /// One step per this share of the video's width.
    static let videoScrubStepFraction: Double = 0.16
    /// 1× holds for this many extra steps on each side (the snap to 1×).
    static let videoScrubDetentSteps: Double = 0.5
    /// A drag picks an axis once it has moved this far (points)...
    static let videoScrubEngagePoints: Double = 14
    /// ...and is this many times longer along it than across it.
    static let videoScrubAxisRatio: Double = 1.6
    /// The speed indicator stays this long after the finger lifts, seconds.
    static let videoScrubIndicatorSeconds: Double = 0.9
    /// UserDefaults key of the remembered speeds (per language and level).
    static let videoSpeedMemoryKey: String = "okiri.video.speedMemory.v1"
    /// "Go back to this line" starts this many seconds before the line...
    static let videoCaptionReplayLeadIn: Double = 0.3
    /// ...and never closer than this to a clip window's end (so the loop does not fire at once).
    static let videoCaptionReplayEndGuard: Double = 0.5
}

// MARK: - Magazine article reader (December 2026): where photos, the pull quote and section breaks go, reading time, zoom, read-aloud speeds. Edit only inside this block.

nonisolated extension Tuning {
    /// Width over height a photo is drawn at when the source gave no size (3:2, a camera's own).
    static let articleImageDefaultAspect: Double = 1.5
    /// Narrowest a photo is drawn (a tall portrait is cropped to 4:5 rather than filling the screen).
    static let articleImageMinAspect: Double = 0.8
    /// Widest a photo is drawn (a panorama is cropped to 2.4:1 rather than becoming a sliver).
    static let articleImageMaxAspect: Double = 2.4
    /// A photo narrower than this (width over height) is set inset in the text column rather than full width.
    static let articleInsetFigureMaxAspect: Double = 1.05
    /// Most inline photos one article shows (more would turn the piece into a gallery).
    static let articleMaxInlineImages: Int = 6

    /// Paragraphs a piece needs before it gets a pull quote.
    static let articlePullQuoteMinParagraphs: Int = 5
    /// Words a piece needs before it gets a pull quote.
    static let articlePullQuoteMinWords: Int = 160
    /// Shortest sentence (in words) that makes a pull quote.
    static let articlePullQuoteMinSentenceWords: Int = 8
    /// Longest sentence (in words) that makes a pull quote; longer ones read as a paragraph.
    static let articlePullQuoteMaxSentenceWords: Int = 32

    /// Paragraphs a piece needs before it is broken into sections.
    static let articleSectionBreakMinParagraphs: Int = 9
    /// A section break after every this many paragraphs of a long piece.
    static let articleSectionBreakEvery: Int = 4

    /// Words the first paragraph needs before it opens with a drop cap.
    static let articleDropCapMinWords: Int = 12

    /// Words a learner reads per minute at each level, for the "N min read" line.
    static let articleReadingWordsPerMinute: [CEFRLevel: Double] = [
        .A1: 60, .A2: 80, .B1: 110, .B2: 140, .C1: 170, .C2: 200,
    ]
    /// Words per minute when the level is not in the table.
    static let articleReadingWordsPerMinuteFallback: Double = 110

    /// Largest zoom of a photo in the full-screen viewer.
    static let articleImageMaxZoom: Double = 4
    /// Zoom a double tap jumps to in the full-screen viewer.
    static let articleImageDoubleTapZoom: Double = 2.5

    /// The read-aloud speeds the reader offers, slowest first (labels are UI copy).
    static let articleReadAloudSpeeds: [(label: String, rate: Float)] = [
        ("0.75×", 0.75), ("1×", 1.0), ("1.25×", 1.25),
    ]
    /// Index into `articleReadAloudSpeeds` the reader starts at: normal speed.
    static let articleReadAloudDefaultSpeedIndex: Int = 1

    /// Ask for the story's level version when a summary opens without its inline photos, so
    /// the photos the original carries (and its sources) appear. Off: only what the card carries.
    static let articleFetchMediaOnOpen: Bool = true
}

// MARK: - Smart search (docs/smart-search.md; pass 3 notes "Decided: smart search"; build plan §2.10, FE-16). Edit only inside this block.

nonisolated extension Tuning {
    // Taste (FE-16): a search is a strong taste signal.
    /// Added to the long-term affinity of the search's topics (with the parent rule).
    static let feedSearchTasteDelta: Double = 0.25
    /// Added to the session affinity of the search's topics (for the feed's session layer; see docs/smart-search.md).
    static let feedSearchSessionDelta: Double = 0.5
    /// Days a search's topics stay in the feed request's `searchTopics`.
    static let feedSearchTopicDays: Double = 7
    /// Most topic ids a feed request carries in `searchTopics` (server: `CONFIG.feedV2.maxSearchTopics`).
    static let feedSearchTopicsMax: Int = 20
    /// Searches kept on the device (newest first); older ones are dropped.
    static let searchHistoryCap: Int = 100
    /// Recent searches the empty search screen lists.
    static let searchHistoryShown: Int = 12
    /// Results whose topics count when none was opened (the top shown ones).
    static let searchTasteTopShown: Int = 3
    /// Topic nodes one search may raise at most.
    static let searchTasteMaxNodes: Int = 4

    // Query.
    /// Shortest and longest query, in characters (server: `CONFIG.search.minQueryChars` / `maxQueryChars`).
    static let smartSearchMinQueryChars: Int = 2
    static let smartSearchMaxQueryChars: Int = 100
    /// Most words a query may have to read as a target-language word or phrase to look up.
    static let smartSearchMeaningMaxWords: Int = 4
    /// Shortest query word that can match a concept name.
    static let smartSearchConceptMinTokenChars: Int = 3
    /// Share of a concept name's words a query must cover to read as that concept.
    static let smartSearchConceptMinCoverage: Double = 0.5
    /// Share of the query's meaningful words that must be in the concept name (so a long topic query is not a concept).
    static let smartSearchConceptMinPrecision: Double = 0.5

    // Ranking (pure: `SmartSearchRanking`).
    /// Weight of how well the title matches the query.
    static let smartSearchTextWeight: Double = 1.0
    /// Part of the text match a title earns by holding the whole query as a phrase (the rest is word coverage).
    static let smartSearchPhraseBonus: Double = 0.2
    /// Weight of a result's place in its own source's list: `rankWeight / (1 + rank)`.
    static let smartSearchRankWeight: Double = 0.4
    /// Kind weights for a topic search (`SmartSearchKind` raw values); other intents boost their own kind.
    static let smartSearchTopicKindWeights: [String: Double] = [
        "video": 0.30, "web": 0.25, "news": 0.22, "post": 0.20, "book": 0.15, "lesson": 0.05, "library": 0.10,
    ]
    /// Extra weight for the kind an intent is about (a concept → lessons, something saved → Library).
    static let smartSearchIntentKindBoost: Double = 0.6
    /// Rows one network source contributes at most.
    static let smartSearchMaxPerSource: Int = 12
    /// Library and lesson rows (on the device) at most.
    static let smartSearchMaxOnDevice: Int = 6
    /// Text match (0…1) a Library word, clip or lesson needs to be listed.
    static let smartSearchLocalMinMatch: Double = 0.6

    // Timing and look.
    /// The shimmer shows at least this long, so instant results do not flash.
    static let smartSearchShimmerMinSeconds: Double = 0.35
    /// How often a shimmer with nothing yet to show checks again.
    static let smartSearchRevealPollSeconds: Double = 0.2
    /// Delay between rows animating in.
    static let smartSearchStaggerSeconds: Double = 0.05
    /// Rows that stagger; later rows appear with the last of them.
    static let smartSearchStaggerMaxRows: Int = 10
    /// The search icon's width animation, seconds (none under Reduce Motion).
    static let smartSearchExpandSeconds: Double = 0.32
    /// Timeouts per source, seconds.
    static let smartSearchVideoTimeoutSeconds: Double = 8
    static let smartSearchWebTimeoutSeconds: Double = 25
    static let smartSearchNewsTimeoutSeconds: Double = 6
    static let smartSearchPageTimeoutSeconds: Double = 12
    /// News and posts asked of the originals list.
    static let smartSearchNewsLimit: Int = 10
    /// Topic nodes a query's words may name for the news search (matched on the tree's English labels).
    static let smartSearchNewsMaxTopics: Int = 3

    // Web page reader (`WebPageExtractor`).
    /// Fewest characters of paragraph text that make a page readable in the reader; less opens the in-app browser.
    static let smartSearchReaderMinChars: Int = 400
    /// Shortest paragraph kept, characters (menus and captions are shorter).
    static let smartSearchReaderMinParagraphChars: Int = 60
    /// Most characters the reader takes from one page.
    static let smartSearchReaderMaxChars: Int = 12_000
    /// Largest page downloaded for extraction, bytes.
    static let smartSearchReaderMaxBytes: Int = 2_000_000
}

// MARK: - Feed card overhaul (wave 5: every card type image-led, the headline sandwich, tappable sources). Edit only inside this block.

nonisolated extension Tuning {
    // The headline sandwich (owner, 8 December 2026; `HeadlineSandwich`).
    /// From this level a news, story or discover card leads with the target headline (the native one on long-press).
    static let feedHeadlineTargetFirstLevel: CEFRLevel = .A2
    /// From this level the card shows the target headline only.
    static let feedHeadlineTargetOnlyLevel: CEFRLevel = .B1
    /// How long a press shows the native headline, seconds.
    static let feedHeadlineRevealPressSeconds: Double = 0.3

    // Headline type scale (`FeedCardHeadline.size`): short headlines are set big, long ones smaller.
    /// Headlines up to this many characters get the largest size.
    static let feedCardHeadlineShortChars: Int = 42
    /// Headlines up to this many characters get the middle size; longer ones the smallest.
    static let feedCardHeadlineMediumChars: Int = 90
    /// Design sizes (points at the default text size, then Dynamic Type): short, medium, long.
    static let feedCardHeadlineSizes: [Double] = [38, 30, 25]
    /// Lines a card's headline may take before it truncates.
    static let feedCardHeadlineMaxLines: Int = 5

    // Video cards.
    /// Lines of a Short's title under the creator row (the clip card shows its title above the player).
    static let feedCardShortTitleLines: Int = 2
    /// Most badges next to the creator (reverse, music, official): the rest are dropped, in that order.
    static let feedCardMaxBadges: Int = 2

    // Covers.
    /// Variants of a typographic cover (where its glow sits), picked by a stable hash of the card id.
    static let feedCardCoverVariants: Int = 4
    /// Smallest contrast of white text on a card palette's top colour (WCAG AA for body text).
    static let feedCardMinTextContrast: Double = 4.5
}

// MARK: - First open: a full, live, easy feed (wave 5; pass 3 notes, 8 December 2026). Edit only inside this block.

nonisolated extension Tuning {
    // The account ask (`SignUpPrompt`): after about a minute of active scrolling, never on the first save.
    /// Active scrolling, seconds, before the first "Create an account to save your progress".
    static let signUpPromptFirstAfterSeconds: Double = 60
    /// Active scrolling, seconds, after each dismissed ask before the next (the last value repeats).
    static let signUpPromptBackoffSeconds: [Double] = [240, 900, 2_400]
    /// Least wall-clock time between two asks, seconds (it returns gently, never twice in a sitting).
    static let signUpPromptMinGapSeconds: Double = 20 * 60
    /// Most asks per guest record; after that the learner signs up from Profile.
    static let signUpPromptMaxShows: Int = 4
    /// A gap between two feed activities longer than this is time away: it counts nothing.
    static let signUpPromptIdleGapSeconds: Double = 120
    /// The most one gap between two feed activities counts (a long clip watched to the end).
    static let signUpPromptActiveCapSeconds: Double = 60

    // The first sessions' mix (`FirstOpen`; the server's `FIRST_OPEN_CONFIG.stageShares`).
    /// Content cards seen in a language (the taste's seen list) at which each first-open stage ends:
    /// below the first value the request is stage 0, and so on; past the last, the ordinary mix.
    static let firstOpenStageEnds: [Int] = [24, 60, 110]
    /// The highest level the first-open mix serves (the curated starter set is A1/A2); a learner placed
    /// above it gets the ordinary mix from the first request.
    static let firstOpenMaxLevel: CEFRLevel = .A2
    /// The very first learning card of a new learner is a word pack trimmed to this many words, the
    /// most frequent first, asked as a meaning pick (`FirstOpen.easyFirstPack`).
    static let firstOpenFirstPackWords: Int = 3
}

// MARK: - Reverse videos and look-alike words (wave 5; pass 3 notes, 8 December 2026: "Native-language help",
// "Reverse videos: how they work"). Mirrors the backend's `REVERSE_CONFIG`; edit only inside this block.

nonisolated extension Tuning {
    // The share of video cards that are reverse videos (native audio, checked AI target subtitles).
    /// First-open stages 0, 1, 2 (`FirstOpen.stage`): the first session ~35%, then easing (REVERSE_CONFIG.feed.starterStageShares).
    static let reverseStarterStageShares: [Double] = [0.35, 0.3, 0.25]
    /// The share by level (owner: A1 ~25%, A2 ~15%, B1 ~5–10%, B2+ only if liked; REVERSE_CONFIG.feed.levelShares).
    static let reverseLevelShares: [CEFRLevel: Double] = [.A1: 0.25, .A2: 0.15, .B1: 0.075, .B2: 0, .C1: 0, .C2: 0]
    /// B2+ learners who liked reverse videos get at most this share (REVERSE_CONFIG.feed.likedShare).
    static let reverseLikedShare: Double = 0.05
    /// Bounds of the learner's adjustment of the level's share (the server allows up to REVERSE_CONFIG.feed.maxMultiplier).
    static let reverseMinMultiplier: Double = 0.4
    static let reverseMaxMultiplier: Double = 1.5
    /// Reverse cards' worth of neutral evidence the adjustment is shrunk toward (thin evidence moves it little).
    static let reverseMemoryPrior: Double = 6
    /// Decay of the reverse memory per recorded reverse card (older behaviour counts less).
    static let reverseMemoryDecay: Double = 0.97
    /// How much a like, a completed watch and a fast skip on a reverse card move the adjustment.
    static let reverseLikeWeight: Double = 1.0
    static let reverseCompleteWeight: Double = 0.5
    static let reverseSkipWeight: Double = 1.0
    /// Fraction of a reverse video watched that counts as completed.
    static let reverseCompletedFraction: Double = 0.8
    /// Content cards the device share is measured over, and the most reverse cards one compose may add.
    static let reverseShareWindow: Int = 20
    static let reverseMaxPerCompose: Int = 4
    /// The highest level that reads the simple subtitles (A1–A2); above it the natural version (REVERSE_CONFIG.subtitles.simpleUpTo).
    static let reverseSimpleUpTo: CEFRLevel = .A2
    /// After a reverse card, a target-audio video on the same topic may follow (the bridge); most bridges per compose.
    static let reverseBridgeEnabled: Bool = true
    static let reverseBridgeMaxPerCompose: Int = 2
    /// The label on a reverse card's subtitles (English UI copy; REVERSE_CONFIG.subtitles.label).
    static let reverseAISubtitlesLabel: String = "AI subtitles"
    /// Timeout of one AI-subtitle request (`captions?…&variant=`), seconds.
    static let reverseSubtitlesTimeout: Double = 10

    // Look-alike words first (cognates such as "restaurant", "important") for early wins (`LookAlikeWords`).
    /// Least similarity (0…1) of a target word and its native gloss to count as a look-alike.
    static let lookAlikeMinScore: Double = 0.75
    /// Shortest word (letters) that can be a look-alike: short function words never are.
    static let lookAlikeMinLetters: Int = 4
    /// Learners up to this level get look-alike words first in micro lessons and early learning cards.
    static let lookAlikeEarlyUpTo: CEFRLevel = .A2
    /// Language pairs ("en-fr") where look-alikes are switched off (none: the similarity decides per pair).
    static let lookAlikeDisabledPairs: Set<String> = []
}

// MARK: - Remote config, kill switches and the YouTube store mode (wave 5, FE-19; owner, 8 December 2026: "YouTube
// compliance stance"; docs/youtube-quota-application.md). Mirrors the backend's `REMOTE_CONFIG`; edit only inside this block.

nonisolated extension Tuning {
    // The remote config (`RemoteConfig`, `RemoteConfigStore`; function `remote-config`, migration 0032).
    /// The function the app asks at launch and on foreground (signed in or not; the public project key).
    static let remoteConfigFunction: String = "remote-config"
    /// The reply contract version this build reads (the backend's REMOTE_CONFIG.version).
    static let remoteConfigContractVersion: Int = 1
    /// Seconds one request may take; a slow answer leaves the cached config (or the defaults) in place.
    static let remoteConfigTimeoutSeconds: Double = 6
    /// Seconds between two foreground refreshes when the server names none (`maxAgeSeconds` wins when sent, bounded below).
    static let remoteConfigDefaultMaxAgeSeconds: Double = 900
    /// Fewest seconds between two refreshes, whatever the server says (a misconfigured server cannot make the app spin).
    static let remoteConfigMinRefreshSeconds: Double = 60
    /// Days a cached config is still trusted offline; older, the app falls back to the defaults below.
    static let remoteConfigCacheMaxAgeDays: Double = 30
    /// Most new-feature flags kept from one reply.
    static let remoteConfigMaxFeatures: Int = 64
    // HQ v1.1 rollouts (docs/okiri-hq-v11.md §1; `RolloutRule`). The limits mirror `hq_rollouts_valid`.
    /// Most rollout rules kept from one reply (the server copies at most this many).
    static let remoteConfigMaxRollouts: Int = 100
    /// Most language overrides one rule may hold (a rule with more is dropped whole).
    static let remoteConfigMaxRolloutLanguages: Int = 60
    /// The app this build is, for a rule's `apps` overrides.
    static let remoteConfigRolloutApp: AppKind = .okiri

    // The device defaults (used offline with no cache, and for any key the server does not send). Every kill switch
    // defaults to ON: a feature is only ever switched off by a server answer the app has actually received.
    /// Kiri and AI chat (Converse, Talk and Text scenes).
    static let remoteDefaultKiriChat: Bool = true
    /// Speech (Speak, Say it, speak prompts, Talk scenes).
    static let remoteDefaultSpeech: Bool = true
    /// Smart search (the search icon on For you).
    static let remoteDefaultSmartSearch: Bool = true
    /// Tailored news cards in the feed (stories and discover pieces stay).
    static let remoteDefaultNews: Bool = true
    /// Reverse videos (native audio with AI target subtitles; always off in store mode: they are made from YouTube captions).
    static let remoteDefaultReverseVideos: Bool = true
    /// Okiri subtitles drawn over feed videos (outside store mode).
    static let remoteDefaultCaptionsOverlay: Bool = true

    // Store mode (`StoreMode`): YouTube videos play unobstructed with YouTube's own captions, Okiri's learning panel
    // below the player, no Supadata or stored captions for YouTube videos, "Watch on YouTube" on every video card.
    /// Store mode's default: OFF for the beta (owner: keep the full experience while unreleased); the server switches it.
    static let storeModeDefault: Bool = false
    /// Whether an App Store (production) build is in store mode whatever the server says. OFF (owner, 11 December
    /// 2026: "right now we need to be only showing our player with the caption overlay"): the server's
    /// `remote_config.store_mode` decides on every channel, and the HQ switch turns it on later.
    static let storeModeForcedOnAppStore: Bool = false
    /// The smallest side of the YouTube player in store mode, points (YouTube RMF: a viewport of at least 200×200).
    static let storeModePlayerMinSide: Double = 200
    /// Height kept below a Short's player for the learning panel in store mode, points (the player shrinks to leave it).
    static let storeModePanelMinHeight: Double = 196
    /// The label on Okiri's own subtitles under the player (English UI copy; YouTube DP III.F.2).
    static let storeModeOkiriSubtitlesLabel: String = "Okiri subtitles"
    /// The note under a YouTube video whose captions are YouTube's own (English UI copy).
    static let storeModeYouTubeCaptionsNote: String = "Captions by YouTube: tap the video, then CC"
    /// The link to the video on YouTube (English UI copy; YouTube Branding Guidelines).
    static let storeModeWatchOnYouTubeLabel: String = "Watch on YouTube"

    // The player's identity (`YouTubePlayerIdentity`, `YouTubePlayerVars`; YouTube RMF "API Client Identity").
    /// The app's own origin when the bundle identifier cannot be read (tests, previews): the shipped bundle ID.
    /// The real origin is always `https://<Bundle.main.bundleIdentifier>` (lower-cased).
    static let youTubeAppOriginFallback: String = "https://app.rork.apgxcsnbqfp5hbx27xamf"
    /// Attempts at the IFrame API host page before a player reports the API as unreachable (no direct-embed fallback:
    /// the app never drives YouTube's page outside the IFrame API).
    static let youTubeApiLoadAttempts: Int = 3

    // MARK: Source pages (wave 5; pass 3 notes "Source pages", "Moments inside episodes", "On demand, not mirrored")

    /// The `source` function (a channel's, outlet's or official account's page; works signed out).
    static let sourcePageFunction: String = "source"
    /// Timeout of one page request, and of the first-play call made before a page video plays, seconds.
    static let sourcePageTimeout: Double = 10
    static let sourcePagePlayTimeout: Double = 4
    /// Opening a page is a light taste signal (lighter than a follow: `tasteFollowTopicDelta` 0.5, creator +1).
    static let sourcePageTopicDelta: Double = 0.05
    static let sourcePageCreatorDelta: Double = 0.15
    /// An episode this many bands or more above the learner opens on its easiest moment, not at the start.
    static let sourcePageHardAboveBands: Int = 1
    /// "Keep watching from here" only when at least this much of the full video is left after the clip, seconds.
    static let sourcePageResumeMinRemaining: Double = 20
    /// Most moments in "Best moments" / "Highlights".
    static let sourcePageBestMomentsMax: Int = 12
    /// Most entries one section shows before "Show all".
    static let sourcePageSectionPreview: Int = 12
    /// Load the next uploads page when this close to the end of the last section.
    static let sourcePageMoreThreshold: Int = 4
}

// MARK: Text-to-speech routing (wave 5, task #41; docs/tts-routing.md, docs/costs-and-pricing.md §2.3; pass 3 notes
// "ElevenLabs is the voice, used carefully"). Mirrors the backend's TTS_ROUTING_CONFIG; edit only inside this block.

nonisolated extension Tuning {
    // Tiers (`VoiceTier.wireName`; the tts-proxy `tier` values).
    static let ttsTierShared: String = "shared"
    static let ttsTierStandard: String = "standard"
    static let ttsTierPremium: String = "premium"

    // The shared audio cache: fixed lines voiced once, stored in Supabase Storage, read by every app straight from the
    // public bucket (signed in or not). The path is `<version>/<lang>/<voice>/<sha256>.mp3` (`SharedLineKey`).
    /// The public Storage bucket (backend TTS_ROUTING_CONFIG.bucket; migration 0033).
    static let ttsSharedCacheBucket: String = "tts-cache"
    /// The cache generation (backend TTS_ROUTING_CONFIG.cacheVersion): bumped there and here to re-voice every line.
    static let ttsSharedCacheVersion: String = "v1"
    /// Storage's public object path under the project URL.
    static let ttsStoragePublicPath: String = "storage/v1/object/public"
    /// Seconds a read of a stored line may take before the next step (a miss must not hold a tap for long).
    static let ttsSharedReadTimeout: TimeInterval = 4

    // The router's thresholds (`VoiceRouter`).
    /// Longest text the cloud voices take, characters (the proxy's CONFIG.proxy.tts.maxTextChars); longer is device-only.
    static let ttsCloudMaxChars: Int = 1_000
    /// A word or short phrase: at most this many characters (word taps, pack words, glosses).
    static let ttsShortTextMaxChars: Int = 24
    /// The device voice quality good enough for a word or short phrase.
    static let ttsDeviceQualityForShortText: DeviceVoiceQuality = .enhanced
    /// The device voice quality good enough for a sentence (only Apple's premium voices sound natural on sentences).
    static let ttsDeviceQualityForSentences: DeviceVoiceQuality = .premium
    /// Languages whose basic (compact) Apple voice is still clear on a word or short phrase. Elsewhere a basic voice
    /// counts as no decent voice, and the line goes to the cloud (or stays silent rather than mispronounced).
    static let ttsBasicVoiceAcceptableLanguages: Set<String> = ["en", "fr", "es", "de", "it", "pt", "nl"]
    /// Per-learner characters a day on the cheap cloud voice (backend TTS_ROUTING_CONFIG.standardUserDailyChars). The
    /// device stops asking for the rest of the UTC day after the server says the allowance is spent.
    static let ttsStandardUserDailyChars: Int = 1_500
    /// Characters of speech per voice minute (premium allowance in characters = minutes × this).
    static let ttsCharsPerVoiceMinute: Double = 360

    // Remote kill switches: `features` names in the remote config (`RemoteConfig.feature`). Each defaults ON; the owner
    // turns one off by sending it false (e.g. {"features": {"tts_cloud": false}}). The server has its own per-tier caps.
    /// Every cloud voice (shared-line voicing, the cheap and the premium voice). Stored lines are still read.
    static let ttsRemoteFeatureCloud: String = "tts_cloud"
    /// Reading and voicing shared lines.
    static let ttsRemoteFeatureSharedCache: String = "tts_shared_cache"
    /// The premium voice (premium Kiri).
    static let ttsRemoteFeaturePremium: String = "tts_premium"
}

// MARK: - Continuous placement (`ContinuousPlacementEstimate`, `ContinuousPlacementStore`). The working estimate learned
// from everyday graded activity and the starting point it commits. Edit only inside this block.

nonisolated extension Tuning {
    // The estimator's prior and drift (`ContinuousPlacementEstimate`).
    /// The band whose placement θ is every skill's prior mean before any evidence.
    static let continuousPlacementPriorLevel: CEFRLevel = .A1
    /// Prior standard deviation of each skill's ability, θ units.
    static let continuousPlacementPriorSD: Double = 1.5
    /// Prior correlation between any two skills' abilities.
    static let continuousPlacementPriorCorrelation: Double = 0.6
    /// Variance each skill's ability gains per elapsed UTC day without evidence.
    static let continuousPlacementVariancePerDay: Double = 0.004
    /// Smallest posterior variance one answer can leave (keeps the update numerically stable).
    static let continuousPlacementVarianceMinimum: Double = 1e-9
    /// Days after which the starting point is committed whatever the evidence.
    static let continuousPlacementCalibrationDays: Double = 7
    /// Survival probability grammar and vocabulary must both reach at a band's cut for the conservative band.
    static let continuousPlacementFloorProbability: Double = 0.7
    /// Probability of the modal band needed to commit the starting point before the deadline.
    static let continuousPlacementCommitProbability: Double = 0.75
    /// Simpson slices integrating the bivariate normal over correlation (Plackett's identity); must be even.
    static let continuousPlacementJointSurvivalSlices: Int = 24
    /// Largest absolute correlation the joint survival integrates to (keeps the density finite).
    static let continuousPlacementCorrelationClamp: Double = 0.999

    // Items and the evidence each outcome is worth (`ContinuousPlacementItem`, `ContinuousPlacementOutcome`).
    /// IRT discrimination an item has when its pack names none.
    static let continuousPlacementDefaultDiscrimination: Double = 1
    /// IRT guessing floor an item has when its pack names none.
    static let continuousPlacementDefaultGuess: Double = 0
    /// Highest IRT discrimination a usable item may carry.
    static let continuousPlacementMaxDiscrimination: Double = 4
    /// Weight of an unassisted graded answer on a calibrated practice or probe item.
    static let continuousPlacementCalibratedWeight: Double = 1
    /// Weight of an unassisted graded answer on an uncalibrated practice or probe item.
    static let continuousPlacementUncalibratedWeight: Double = 0.5
    /// Weight of an unassisted graded answer in a scene.
    static let continuousPlacementSceneWeight: Double = 0.5
    /// Weight of a graded speaking sample.
    static let continuousPlacementSpeakingSampleWeight: Double = 0.3
    /// Weight of a "too hard" / "fine" tap on a reading or listening item.
    static let continuousPlacementDifficultyFeedbackWeight: Double = 0.2
    /// Weight of a word tap on a vocabulary item (read as a miss).
    static let continuousPlacementWordTapWeight: Double = 0.1
    /// Weight of a fast comfort-mode skip of a reading or listening item (read as a miss).
    static let continuousPlacementFastSkipWeight: Double = 0.05
    /// A skip counts as fast below this many seconds on the card.
    static let continuousPlacementFastSkipMaxSeconds: Double = 3
    /// Fast skips count only in the learner's sessions 1 through this.
    static let continuousPlacementFastSkipMaxSession: Int = 3
    /// Most word taps per stimulus that count as evidence.
    static let continuousPlacementWordTapsPerStimulus: Int = 3
    /// Most graded answers per skill and stimulus that count as evidence.
    static let continuousPlacementGradedPerStimulus: Int = 2
    /// Weight multiplier on a repeat graded answer for the same skill and stimulus.
    static let continuousPlacementRepeatGradedFactor: Double = 0.7
    /// Seconds after presentation within which an outcome is still accepted.
    static let continuousPlacementRecordWindowSeconds: Double = 1_800

    // Probe pacing and choice (`ContinuousPlacementPace`, `ContinuousPlacementStore.nextProbe`).
    /// Cards since the last probe before another may appear while the starting point is calibrating.
    static let continuousPlacementProbeSpacingCalibrating: Int = 4
    /// Cards since the last probe before another may appear once the starting point is committed.
    static let continuousPlacementProbeSpacingCommitted: Int = 12
    /// Highest share of learning slots that may be probes while calibrating.
    static let continuousPlacementProbeShareCalibrating: Double = 0.5
    /// Highest share of learning slots that may be probes once committed.
    static let continuousPlacementProbeShareCommitted: Double = 0.2
    /// Lowest share of cards that must stay media cards when a probe is added.
    static let continuousPlacementMinMediaShare: Double = 0.7
    /// Once committed, a skill is probed only while its standard error exceeds this.
    static let continuousPlacementProbeMinStandardError: Double = 0.65
    /// Predicted success range a probe must fall in (neither a giveaway nor a wall).
    static let continuousPlacementProbeSuccessRange: ClosedRange<Double> = 0.65...0.85
    /// Information-gain boost for grammar and vocabulary probes while calibrating (they set the starting floor).
    static let continuousPlacementFloorSkillProbeBoost: Double = 1.25

    // Retention anchors (`ContinuousPlacementRetention`).
    /// Days after proof at which a retention check may be scheduled.
    static let continuousPlacementRetentionDays: Set<Int> = [7, 30, 90]
    /// Earliest a retention check is due, as a fraction of its scheduled delay.
    static let continuousPlacementRetentionEarlyFactor: Double = 0.8
    /// Latest a retention check is due, as a fraction of its scheduled delay.
    static let continuousPlacementRetentionLateFactor: Double = 1.2
}

// MARK: - Script teaching (non-Latin reading and writing course; ScriptTeachingEngine, ScriptTeachingAudioPlayer)
nonisolated extension Tuning {
    /// Independent recognitions (distinct letter/confusable items) a unit needs before its production items and the next group open.
    static let scriptTeachingUnitRecognitionsToUnlock: Int = 2
    /// Words in one timed reading check.
    static let scriptTeachingGateWordCount: Int = 10
    /// Words read correctly in time for a reading check to pass.
    static let scriptTeachingGateMinCorrect: Int = 9
    /// Different days with a passed unaided reading check that complete the timed-reading milestone.
    static let scriptTeachingGatePassDays: Int = 2
    /// Most optional trace/build exercises Learn lists beside the next practice item.
    static let scriptTeachingOptionalPracticeMax: Int = 2
    /// Longest a script cue may take to play before it counts as failed, in seconds.
    static let scriptTeachingCueTimeoutSeconds: Int = 15
    /// Seconds before a cue's end at which playback counts as heard (capped at a quarter of the cue).
    static let scriptTeachingCueEndToleranceSeconds: Double = 0.03
    /// Milliseconds between two playback-position checks while a script cue plays.
    static let scriptTeachingCuePollMilliseconds: Int = 60
}

// MARK: - Native kit (session F3: the feed's post chrome, menus and profiles; Views/FeedPostChrome.swift)
nonisolated extension Tuning {
    /// Most "Show again later" requests kept per learner and target; the oldest go first.
    static let feedShowAgainMaxPending: Int = 50
    /// Lines a post's caption may take under its picture before it is cut.
    static let feedPostCaptionMaxLines: Int = 3
    /// Caption lengths (characters) up to which a post's caption is set large, then medium; longer ones are small.
    static let feedPostCaptionLargeMaxCharacters: Int = 34
    static let feedPostCaptionMediumMaxCharacters: Int = 64
    /// Whether the English line shows under a video's caption before the learner has chosen. Each line
    /// is one translation request (cached on the device and in the shared cache), so it starts off.
    static let feedCaptionTranslationDefaultOn: Bool = false
    /// Lines a wide post lists under its caption as "next lines".
    static let feedCaptionNextLines: Int = 2
    /// Words a "words to catch" post offers from the line on screen.
    static let feedCaptionWordChips: Int = 3
}

// MARK: - Store readiness (guest feed fallback; PoolFeedService, GuestFeedFallback)
nonisolated extension Tuning {
    /// Extra asks a guest's feed request makes after a passing pool failure (timeout, network, 5xx) before the bundled starter set answers.
    static let feedPoolGuestRetries: Int = 1
    /// Seconds the pool rests after failing a guest; shorter than `feedPoolRetryAfterSeconds` because a guest has no direct path.
    static let feedPoolGuestRetryAfterSeconds: Double = 30
}

// MARK: - Engine accuracy, phase B (session F2: level, placement, mastery, review, taste; docs/engine-accuracy-audit.md). Edit only inside this block.
nonisolated extension Tuning {
    // MARK: Ability from one answer (audit C4–C5; Services/AbilityEstimate.swift)
    /// The success rate that MEANS "at this band": what a learner at the centre of a
    /// band is expected to score on that band's items. It sits just above the midpoint
    /// between a learner who holds the band (about 85 % on four-option items) and one a
    /// band below it (about 40 %), where one answer separates the two best; at 0.75 a
    /// learner who held their band at 75–80 % drifted down a band.
    static let abilityTargetSuccess: Double = 0.65
    /// The lowest rate expected of anyone (four-option guessing).
    static let abilityGuessFloor: Double = 0.25
    /// The span above the guess floor: slips keep even a far stronger learner under 95 %.
    static let abilitySuccessSpan: Double = 0.70
    /// How sharply the expected rate changes with θ (per θ unit; a band is 0.8 wide).
    static let abilityDiscrimination: Double = 2.2
    /// The most one spaced answer can move θ.
    static let abilityStep: Double = 0.08
    /// An answer asked cold (a check-in, a probe) is the cleanest read of the level; a
    /// right answer moments after the lesson taught the item, or repeated in the same
    /// sitting, is mostly the lesson's doing.
    static let abilityColdWeight: Double = 2
    static let abilityJustTaughtWeight: Double = 0.5
    static let abilitySameSittingWeight: Double = 0.25

    // MARK: The level belief (audit C4–C5, second pass; Services/LevelBelief.swift)
    /// The prior over levels when a belief begins: on the level read, one band away,
    /// two bands away, and further (normalised). A placement is one noisy read: about
    /// a quarter of A2 learners are placed a band off, hence the open neighbours.
    static let levelBeliefPriorAtLevel: Double = 0.45
    static let levelBeliefPriorNextBand: Double = 0.30
    static let levelBeliefPriorTwoBands: Double = 0.10
    static let levelBeliefPriorFar: Double = 0.05
    /// The belief the read level needs before it moves: P(level ≥ b) to move up to b,
    /// P(level ≤ b) to move down to b.
    static let levelBeliefSwitch: Double = 0.8
    /// Skills whose answers must agree before the read level moves.
    static let levelBeliefMinFacts: Int = 2
    /// Days a cold miss stays a skill's fact whatever is answered on it next.
    static let levelBeliefMissHoldDays: Double = 7
    /// A fact's weight after each day (half after about 46 days).
    static let levelBeliefForgetPerDay: Double = 0.985
    /// A fact older than this is dropped (its weight is under 7 %).
    static let levelBeliefFactDays: Double = 180
    /// Skills remembered at most.
    static let levelBeliefMaxFacts: Int = 120
    /// The highest guess rate an answer is read with (a true/false item).
    static let levelBeliefMaxGuess: Double = 0.5
    /// How far inside its band's edges held ability stops (rounding at an edge must not flip the level).
    static let levelBeliefEdgeMargin: Double = 1e-6

    // MARK: Placement (audit C1–C3; Services/AssessmentService.swift)
    /// P(knows) an item at or below the learner's level, one band above, and further up:
    /// the answer model `PlacementEngine.levelBelief` scores a placement with.
    static let placementKnownRate: Double = 0.85
    static let placementNextBandRate: Double = 0.20
    static let placementFarBandRate: Double = 0.05
    /// P(level ≥ b) the answers must give before the learner is PLACED at band b.
    static let placementLevelConfidence: Double = 0.6
    /// The same for one category's cleared band (seeding, true beginner).
    static let placementCategoryConfidence: Double = 0.6
    /// The share of belief one level must hold before the test stops early.
    static let placementStopConfidence: Double = 0.9

    // MARK: Mastery evidence (audit B2, B3, B9; Models/Concept.swift)
    /// Answered observation weight a concept needs before it can EARN mastery under the
    /// rule (`Concept.meetsEarnLine`). The engine's own belief still needs only
    /// `minObservations`. At 4, an unbroken run of six answers inside a concept's first
    /// two sittings met the earn line, and a learner who truly knew half the concept was
    /// certified in 5 % of simulated runs (golden ≤ 2 %; `EvalMasteryTests`). At 8, with
    /// the guess correction, a 6,000-run simulation of that eval gives 1.3 % false
    /// certification at ability 0.5 and 93 % proven within a week at 0.95; at 10 the
    /// first falls to 0.5 % but the second to 90 %, on the golden's edge.
    static let masteryEarnMinObservations: Double = 8
    /// The guess rate assumed for an answer picked among options when the caller does
    /// not pass the real one (four options).
    static let masteryRecognitionGuessRate: Double = 0.25
    /// The most a guess rate may be (true/false).
    static let masteryMaxGuessRate: Double = 0.5
    /// Graded answers a held mastery may spend below the engine's belief line
    /// (`masteryThreshold`) before it slips.
    static let masteryHoldPatienceAnswers: Int = 10
    /// Proof on "another day" must be at least this long after the last proof of an
    /// earlier day (12 hours: a night apart, not two sides of midnight).
    static let masteryProofMinSpacing: TimeInterval = 12 * 3_600

    /// The guess rate of one answer in `format` shown with `options` choices; nil for
    /// formats that are produced, not picked.
    static func masteryGuessRate(format: AnswerFormat, options: Int) -> Double? {
        switch format {
        case .trueFalse: return 0.5
        case .multipleChoice, .probe: return 1 / Double(max(2, options))
        case .match: return 1 / Double(max(2, matchGuessChoices))
        case .fillBlank, .translation, .arrange, .speaking, .converse: return nil
        }
    }
    /// The choices a match row is picked among, on average (the forced last pairing books nothing).
    static let matchGuessChoices: Int = 3
    /// The spacing credit (`FSRS.spacingCredit`) the answer that completes a gap's
    /// mastery streak must have: the badge is not earned inside one sitting (audit B11).
    static let gapMasterySpacingCredit: Double = 0.5

    /// The guess rate of one answer: the caller's, or read off the evidence it shows.
    static func masteryGuessRate(_ stated: Double?, evidence: Set<MasteryEvidenceKind>) -> Double {
        let rate = stated ?? (evidence == [.recognition] ? masteryRecognitionGuessRate : 0)
        guard rate.isFinite else { return 0 }
        return min(masteryMaxGuessRate, max(0, rate))
    }

    // MARK: Review scheduling (audit B1; Models/FSRS.swift)
    /// How much later than a miss a fully spaced success is scheduled at the least.
    static let fsrsSuccessOverMissMargin: Double = 0.25

    // MARK: Taste (audit A1, A3, A6; Models/FeedTaste.swift)
    /// Pseudo-impressions at delta 0 that the learner's usual delta per kind is shrunk by.
    static let tasteKindMeanShrink: Double = 3
    /// The watched (or read) fraction whose RAW topic delta is 0. The learner's own
    /// usual dwell is taken off at read time, so this only sets what a first card says:
    /// design §7.1 reads a 30–80 % watch as a small plus, never a minus.
    static let tasteTopicNeutralFraction: Double = 0.3
    /// What a fast skip's topic delta (`feedTasteSkipDelta`, × the above-window factor) is
    /// multiplied by when it is written to the topic nodes.
    static let tasteSkipTopicScale: Double = 2.5
    /// A card left below this watched fraction is one bandit failure for its domain.
    static let tasteBanditLeftEarlyFraction: Double = 0.15
    /// Different sub-topics of one domain turned down (inside `tasteNearBlockedDays`)
    /// before the whole domain is muted.
    static let tasteDomainMuteNodes: Int = 3

    // MARK: Attention (audit A2; Models/FeedItem.swift)
    /// Seconds of watching that count as full attention to a card, however long its window.
    static let tasteAttentionFullSeconds: Double = 30

    // MARK: Exploration targets (audit A5; Services/TasteSnapshot.swift)
    /// A domain whose long-term affinity is above this is liked already: not an exploration target.
    static let tasteExploreLikedAbove: Double = 0.15
    /// A domain whose long-term affinity is below this has been turned down: not one either.
    static let tasteExploreDislikedBelow: Double = -0.05

    // MARK: Show again later (the post leads a later tail; Services/FeedModel.swift)
    /// Hours a "Show again later" request waits before the post may lead a tail of the feed again.
    static let feedShowAgainAfterHours: Double = 6

    // MARK: - Engine v3, device half (docs/engine-v3-design.md; owner decisions of 10 December 2026)

    // MARK: The level belief, with the level check feeding it (Services/LevelBelief.swift)
    /// P(knows) an item of the learner's own band (below it: `placementKnownRate`).
    static let levelBeliefAtLevelRate: Double = 0.80
    /// Days after the read level moves during which it may not move back the other way.
    static let levelBeliefReversalDays: Double = 14

    // MARK: The level check (D1; Services/LevelBelief.swift `LevelCheck`)
    /// The level check runs. Off: the belief reads only the cold answers lessons already ask.
    static let levelCheckEnabled: Bool = true
    /// Level-check items a day in the learner's first week of checks.
    static let levelCheckFirstWeekPerDay: Int = 5
    /// Days that first week lasts, from the first check answered.
    static let levelCheckFirstWeekDays: Double = 7
    /// Level-check items a day after the first week, while the belief is not settled.
    static let levelCheckLaterPerDay: Int = 2
    /// The share of the belief one level must hold for the belief to count as settled.
    static let levelCheckSettledBelief: Double = 0.95
    /// Days after the read level moves during which the belief never counts as settled.
    static let levelCheckWatchDays: Double = 7
    /// Once settled: this many items, at most once every `levelCheckSettledEveryDays` days.
    static let levelCheckSettledPerVisit: Int = 1
    static let levelCheckSettledEveryDays: Double = 4
    /// Level-check items one lesson carries at most (the day's count is spread over its lessons).
    static let levelCheckPerLesson: Int = 3
    /// The lessons a learner completes before the first level check (the very first lesson carries none).
    static let levelCheckFirstSession: Int = 1
    /// Days a skill waits after a level fact on it before the check asks it again.
    static let levelCheckSkillRestDays: Double = 14
    /// Days a level-check item's own record is kept after it was last touched.
    static let levelCheckRecordDays: Double = 2
    /// A skill is cold when it was not a lesson target in this many sessions…
    static let levelCheckTaughtRestSessions: Int = 2
    /// …and none of its own items was answered in this many days.
    static let levelCheckPractisedRestDays: Double = 2

    // MARK: Per-learner calibration of P(complete) (Services/FeedCalibration.swift)
    /// The calibration term is learned and read. Off: the term is 0 and nothing is learned.
    static let feedCalibrationEnabled: Bool = true
    /// The term, and each of its numbers, stays inside ± this on the logit of P(complete).
    static let feedCalibrationMaxLogit: Double = 2.5
    /// The step on the prediction error: `step / (1 + decay · cards) + floor`.
    static let feedCalibrationStep: Double = 0.6
    static let feedCalibrationStepDecay: Double = 0.08
    static let feedCalibrationStepFloor: Double = 0.02
    /// The share of each step that goes to the learner's bias (the rest to the kind's offset).
    static let feedCalibrationBiasShare: Double = 0.6

    // MARK: The slot's draw and the decision log (Services/FeedComposer.swift, Services/FeedDecisionLog.swift)
    /// An ordinary content slot is a draw among its best candidates (off: best first, as before).
    static let feedChoiceSampled: Bool = true
    /// How many of the best rule-passing candidates an ordinary slot draws among.
    static let feedChoiceTopCandidates: Int = 5
    /// A candidate further than this below the best in value never enters the draw.
    static let feedChoiceValueWindow: Double = 0.3
    /// The draw's temperature on the value scale: p ∝ exp(V / T), set so that the best
    /// card wins about nine times in ten (design §6.1 rule 3). Measured on the real engine
    /// (three simulated viewers, four days, 190 ordinary slots; the best and second-best
    /// values differ by 0.05 at the median): the best card wins 55 % of draws at the
    /// lab's 0.08, 80 % at 0.02, 88 % at 0.01 and 92 % at 0.005.
    static let feedChoiceTemperature: Double = 0.0075
    /// The share of the draw spread evenly over the candidates, so that no logged
    /// probability falls under about 0.01 (the server half's replay finding).
    static let feedChoiceUniformShare: Double = 0.05

    /// The decision log is recorded (`feed_decision`, `level_belief`). Never in a Kids build, whatever this says.
    static let decisionLogEnabled: Bool = true
    /// A build whose version or platform contains this sends no decision log (the server's own marker).
    static let decisionLogKidsMarker: String = "kids"
    /// The share of decisions that list the candidates not chosen (bounds the volume).
    static let decisionLogAlternativesShare: Double = 0.2
    /// Alternatives listed at most, and topic nodes in the feature snapshot.
    static let decisionLogMaxAlternatives: Int = 5
    static let decisionLogMaxTopics: Int = 3
    /// The experiment arm, embedding model and tagger a decision names until each exists.
    static let decisionLogDefaultArm: String = "control"
    static let decisionLogEmbedModel: String = "none"
    static let decisionLogTaggerVersion: Int = 0

    // MARK: The line replay signal (Services/FeedModel.swift)
    /// A word looked up within this many seconds of going back to its line takes that replay
    /// back: the caption views replay a tapped word's line, and a lookup is not a replay.
    static let feedReplayLookupSeconds: Double = 1

    // MARK: Exploration by posterior (Services/FeedComposer.swift)
    /// An exploration slot goes to the domain with the highest posterior draw (off: the least seen).
    static let feedExploreByPosterior: Bool = true
    /// Joint draws behind the logged probability of an exploration slot's domain.
    static let feedExplorePropensitySamples: Int = 32

    // MARK: Feed bugs, 11 December (session F13b): captions state, the pager's settle rule
    /// The note on a video post while its timed captions are being fetched (English UI copy).
    static let feedCaptionsLoadingNote: String = "Captions loading…"
    /// The note on a video post that has no timed captions in the feed's language (English UI copy).
    static let feedCaptionsUnavailableNote: String = "No captions for this video yet"
    /// A drag that would come to rest within this share of the page's height of where it began goes back to its
    /// post; anything further (a longer drag, or a short quick flick) moves one post on. The scroll view's own
    /// paging only moves on past half a page. Measured on a simulator (874 pt page): a slow 35 pt nudge would
    /// rest 25 pt on, or 151 pt (17%) when it is let go with some speed left, and must stay; an 87 pt flick
    /// would rest 266 to 410 pt on (30 to 47%), which the scroll view alone sent back, and must move on.
    static let feedPagerStayShare: Double = 0.22
    /// How far into the next post, as a share of the page's height, a gesture that moves on is aimed before the
    /// scroll view aligns it: past the midpoint between two posts, short of the post after next.
    static let feedPagerAdvanceReach: Double = 0.75
    /// Two resting offsets within this share of the page's height of each other are the same post (posts are at
    /// least most of a page apart, so the pager can tell "back where it was" from "on another post").
    static let feedPagerSamePostShare: Double = 0.25
    /// Points within which a gesture counts as having begun on a resting post.
    static let feedPagerRestTolerance: Double = 1
    /// Milliseconds the scroll position must hold a post, with the feed at rest, before a change that came
    /// without a scroll (cards added or removed under a resting feed, a late report) makes it the current post.
    static let feedPagerHoldMilliseconds: Int = 80
    /// Milliseconds the content must lie still before the pager reads where it lies (content can move with no
    /// phase reported, as when the feed opens on a saved position; and a safeguard should an "idle" go missing).
    static let feedPagerQuietMilliseconds: Int = 250
    /// How often the pager looks at the content's position while the feed is not settled, milliseconds.
    static let feedPagerQuietPollMilliseconds: Int = 100
    /// Milliseconds after the feed asks for a post (opening on a saved position, "next") before it checks that
    /// the post really is the one on screen, and how many times it asks again when it is not: a lazy stack
    /// scrolls to a post it has not laid out yet by estimate (seen: offset 96 for a post at 874).
    static let feedPagerAskCheckMilliseconds: Int = 200
    static let feedPagerAskAttempts: Int = 3
    /// Points within which a resting offset counts as on a post's edge (the edges are computed from the page
    /// shares; the layout rounds each page to a pixel, so a long feed can differ by a point or two).
    static let feedPagerEdgeTolerance: Double = 4
    /// Card variety (11 December): bundled speaking prompts on their own do not count as "something else left" for
    /// the learning slot's once-a-session rule (`LearningSlotPlanner.pick`). Off: they do, as before.
    static let feedLVPromptsAloneAreNotFresh: Bool = true

}
