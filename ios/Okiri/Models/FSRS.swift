//
//  FSRS.swift
//  Okiri
//
//  Lightweight FSRS-style spaced-repetition scheduler.
//  Mirrors the Expo app's fsrs.ts: each card carries stability, difficulty,
//  and a retrievability curve that drives the optimal next-review date.
//

import Foundation

nonisolated enum ReviewGrade: Int {
    case again = 1
    case hard = 2
    case good = 3
    case easy = 4
}

/// How an answer was produced. The store derives the FSRS grade and the concept
/// evidence weight from this (`Tuning.gradeMapping`, `Tuning.formatEvidenceWeight`)
/// so recognition and production are never scored alike.
nonisolated enum AnswerFormat: String, Codable, CaseIterable {
    case multipleChoice, fillBlank, trueFalse, translation, arrange, match, probe, speaking, converse
}

nonisolated enum FSRS {
    /// Target recall probability when scheduling the next review (lives in Tuning, engine-11-6).
    static var requestRetention: Double { Tuning.fsrsRequestRetention }
    /// Decay constant for the power forgetting curve (FSRS algorithm constant).
    static let decay: Double = -0.5
    static let factor: Double = 19.0 / 81.0   // FSRS algorithm constant: 0.9^(1/decay) − 1, so R = 0.9 at t = S

    static func makeInitialState(grade: ReviewGrade, now: Date = Date()) -> FsrsState {
        let difficulty = initialDifficulty(grade: grade)
        let stability = initialStability(grade: grade)
        let interval = nextInterval(stability: stability)
        return FsrsState(
            stability: stability,
            difficulty: difficulty,
            reps: 1,
            lapses: grade == .again ? 1 : 0,
            lastReviewAt: now,
            dueAt: now.addingTimeInterval(interval * 86_400)
        )
    }

    /// The schedule a gap the learner has NEVER been asked starts from: the `.again`
    /// stability and difficulty (a new item is fragile and due immediately), but with
    /// ZERO reps and ZERO lapses — nobody has answered it, so nobody has missed it.
    /// `lapses` is what the copy layer reads for "you've missed this N×" and for the
    /// lesson headline's "you've slipped on it N times"; seeding it at 1 told a
    /// brand-new learner they had already slipped on every item of their first lesson.
    static func makeUnseenState(now: Date = Date()) -> FsrsState {
        var state = makeInitialState(grade: .again, now: now)
        state.reps = 0
        state.lapses = 0
        state.dueAt = now
        return state
    }

    /// Probability of recall right now given elapsed days since last review.
    static func retrievability(state: FsrsState, now: Date = Date()) -> Double {
        guard let last = state.lastReviewAt else { return 1.0 }
        let elapsedDays = max(0, now.timeIntervalSince(last) / 86_400)
        let base = 1 + factor * (elapsedDays / max(Tuning.fsrsRetrievabilityStabilityFloor, state.stability))
        return pow(base, decay)
    }

    /// Advance a card's memory state after a review.
    static func review(state: FsrsState?, grade: ReviewGrade, now: Date = Date()) -> FsrsState {
        guard let state else { return makeInitialState(grade: grade, now: now) }

        let r = retrievability(state: state, now: now)
        // Engine audit B1: how much of a full, spaced review this answer is. 1 at or past
        // the due date; 0 for an answer given moments after the last one.
        let spacing = state.reps == 0 ? 1 : spacingCredit(retrievability: r)
        var difficulty = nextDifficulty(current: state.difficulty, grade: grade)
        if grade != .again {
            // A success in the same sitting says nothing about how hard the card is to keep.
            difficulty = state.difficulty + (difficulty - state.difficulty) * spacing
        }
        difficulty = min(Tuning.fsrsDifficultyRange.upperBound, max(Tuning.fsrsDifficultyRange.lowerBound, difficulty))

        let newStability: Double
        if state.reps == 0 {
            // The FIRST answer on a card nobody has answered yet (every gap the app
            // creates starts from `makeUnseenState`). It used to be scored as a second
            // review of a failed card — stability 0.4 grown by the success term — so a
            // first-try production answer came back in 16 hours, barely later than a
            // true/false, and `Tuning.fsrsInitialStability` reached no real gap
            // (engine-10-8). The first interval is now ordered by grade, as the format
            // mapping intends. Difficulty still steps from the unseen state rather than
            // jumping to the grade's initial difficulty: from that lower difficulty the
            // growth term compounds an easy chain to years within five reviews.
            newStability = initialStability(grade: grade)
        } else if grade == .again {
            newStability = lapseStability(difficulty: difficulty, stability: state.stability, retrievability: r)
        } else {
            let grown = successStability(difficulty: difficulty, stability: state.stability, retrievability: r,
                                         grade: grade, spacing: spacing)
            // A success always comes back later than a miss at the same moment would
            // (`EvalSchedulerTests.monotone`): a card whose stability sits under the
            // minimum interval used to land on that floor either way. The margin scales
            // with the spacing, so a repeat in the same sitting still moves nothing.
            let missInterval = nextInterval(stability: lapseStability(
                difficulty: nextDifficulty(current: state.difficulty, grade: .again),
                stability: state.stability, retrievability: r))
            newStability = max(grown, missInterval * (1 + Tuning.fsrsSuccessOverMissMargin * spacing))
        }

        let interval = nextInterval(stability: newStability)
        return FsrsState(
            stability: newStability,
            difficulty: difficulty,
            reps: state.reps + 1,
            lapses: state.lapses + (grade == .again ? 1 : 0),
            lastReviewAt: now,
            dueAt: now.addingTimeInterval(interval * 86_400)
        )
    }

    // MARK: - Internal curve math

    private static func initialDifficulty(grade: ReviewGrade) -> Double {
        let step = Double(grade.rawValue) - Double(ReviewGrade.good.rawValue)
        let d = Tuning.fsrsNeutralDifficulty - step * Tuning.fsrsInitialDifficultyStep
        return min(10, max(1, d))
    }

    private static func initialStability(grade: ReviewGrade) -> Double {
        Tuning.fsrsInitialStability(for: grade)
    }

    /// Difficulty steps away from `.good` by grade; a `.good` answer also drifts
    /// toward `Tuning.fsrsDifficultyMeanReversion`, so a card that keeps being
    /// answered well eases instead of ratcheting up forever on its past lapses.
    private static func nextDifficulty(current: Double, grade: ReviewGrade) -> Double {
        let step = Double(grade.rawValue) - Double(ReviewGrade.good.rawValue)
        var d = current - Tuning.fsrsDifficultyStep * step
        if grade == .good {
            d += (Tuning.fsrsDifficultyMeanReversion - d) * Tuning.fsrsDifficultyReversionRate
        }
        return d
    }

    /// How much of a spaced review an answer at retrievability `r` is worth (engine
    /// audit B1). Memory is strengthened by retrieving something that had begun to
    /// fade: published FSRS scales growth by `e^{w(1 − R)} − 1`, which is 0 at R = 1.
    /// The growth term here did not, so every answer multiplied stability by 1.4–1.8
    /// whatever the elapsed time, and a word met for the first time today (three answers
    /// in its lesson, two more in the feed) was scheduled 19 days out. The credit is
    /// linear in the forgetting so far: 0 for an answer given seconds after the last
    /// one, 1 once recall has fallen to the requested retention (the due date), where
    /// the schedule is unchanged.
    static func spacingCredit(retrievability r: Double) -> Double {
        let forgotten = 1 - min(1, max(0, r))
        let atDue = max(1e-9, 1 - requestRetention)
        return min(1, forgotten / atDue)
    }

    /// Success growth: stability grows by a term that is larger for easier cards
    /// (headroom below `Tuning.fsrsGrowthDifficultyCeiling`) and for recalls that
    /// were hard-won (low retrievability), scaled by `Tuning.fsrsGrowthRate`,
    /// shaped by the grade (`fsrsHardPenalty` / `fsrsEasyBonus`) and by how spaced
    /// the answer was (`spacingCredit`).
    private static func successStability(difficulty: Double, stability: Double, retrievability: Double,
                                         grade: ReviewGrade, spacing: Double) -> Double {
        let hardPenalty = grade == .hard ? Tuning.fsrsHardPenalty : 1.0
        let easyBonus = grade == .easy ? Tuning.fsrsEasyBonus : 1.0
        let headroom = exp(Tuning.fsrsGrowthScale * (Tuning.fsrsGrowthDifficultyCeiling - difficulty))
        let recallBoost = 1 + (1 - retrievability) * Tuning.fsrsGrowthRetrievabilityWeight
        let growth = headroom * recallBoost
        return stability * (1 + growth * Tuning.fsrsGrowthRate * hardPenalty * easyBonus * spacing)
    }

    /// Multiplicative, monotone lapse: the new stability is a fraction (< 1) of the
    /// old one, so a miss ALWAYS comes back sooner than a hit. Harder cards lose
    /// more; a lapse when recall was already unlikely (low retrievability) is the
    /// expected outcome and keeps more. The ratio is capped below 1 and the result
    /// floored at `Tuning.fsrsMinStability`.
    ///
    /// The fraction alone has no absolute bound, so a well-drilled card (stability
    /// grows past 150 days after ~10 successful reviews) was rescheduled 77 days out
    /// the moment the learner proved they had forgotten it, and no other path brings
    /// it back: it is not due, not a review candidate, and its retrievability stays
    /// near 1 for weeks. `Tuning.fsrsPostLapseMaxDays` bounds how long a forgotten
    /// card can hide; the cap only ever SHORTENS the interval, so the lapse stays
    /// strictly sooner than the success it replaced (engine-8-2).
    static func lapseStability(difficulty: Double, stability: Double, retrievability: Double) -> Double {
        let difficultyShape = pow(1 - Tuning.fsrsLapseDifficultyShape, difficulty - Tuning.fsrsNeutralDifficulty)
        let retrievabilityShape = 1 + Tuning.fsrsLapseRetrievabilityShape * (1 - min(1, max(0, retrievability)))
        let ratio = min(Tuning.fsrsLapseMaxRatio, Tuning.fsrsLapseFactorBase * difficultyShape * retrievabilityShape)
        return max(Tuning.fsrsMinStability, min(stability * ratio, Tuning.fsrsPostLapseMaxDays))
    }

    private static func nextInterval(stability: Double) -> Double {
        let interval = (stability / factor) * (pow(requestRetention, 1 / decay) - 1)
        return max(Tuning.fsrsMinIntervalDays, interval)   // engine-11-6
    }
}

// Engine accuracy tuning (audit B1); beside its reader while `Tuning.swift` is a shared hot file.
nonisolated extension Tuning {
    /// How much later than a miss a fully spaced success is scheduled at the least.
    static let fsrsSuccessOverMissMargin: Double = 0.25
}
