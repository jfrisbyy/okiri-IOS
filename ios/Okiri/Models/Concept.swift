//
//  Concept.swift
//  Okiri
//
//  A Concept is the underlying skill behind gaps — e.g. "gender agreement on
//  adjectives", "passé composé with être", "savoir vs connaître". Gaps are
//  evidence; Concepts are what we actually teach and track.
//
//  Mastery is modelled as Beta-distribution evidence (alpha = knowing,
//  beta = not knowing) that is SEPARATE from each gap's FSRS review schedule:
//  FSRS answers "when do we re-show this word", concept mastery answers "does
//  the learner actually understand this skill".
//

import Foundation

nonisolated struct Concept: Codable, Identifiable, Hashable {
    var id: String
    var name: String
    var category: GapCategory
    var cefrLevel: CEFRLevel
    /// Ids of concepts that should be mastered first (forms a dependency graph).
    var prerequisites: [String]
    /// One-sentence teaching summary.
    var description: String

    // MARK: Mastery evidence (Beta distribution)
    /// Evidence of knowing. Decays toward the prior by `Tuning.evidenceRecency`
    /// before every observation (recent answers count more — Pass 3 F3).
    var alpha: Double = 1
    /// Evidence of not knowing (decays the same way).
    var beta: Double = 1
    var lastTestedAt: Date? = nil
    /// Raw, UNDECAYED observation weight ever recorded. The min-observations gate
    /// reads this, never alpha + beta, so decay can't hide how little was seen.
    var observationCount: Double = 0
    /// The part of `observationCount` that placement INFERRED from a cleared band
    /// rather than from an answer the learner actually gave (B9's second tier).
    /// It buys the head start — the concept reads `.learning` instead of untouched —
    /// but never counts toward the `Tuning.minObservations` floor: mastery has to be
    /// earned on real answers (engine-9-3).
    var inferredObservations: Double = 0

    // MARK: Bookkeeping for selection / legibility
    /// Session index when this concept was last used as a lesson spine (for damping).
    var lastTaughtSession: Int? = nil
    /// Flagged when prerequisites newly cleared so the UI can surface "New: ready for X".
    var newlyUnlocked: Bool = false

    // MARK: Check-ins (Pass 3 F4/F5/F6)
    /// Mastery came from a placement seed and has not yet been verified by
    /// `Tuning.seedVerificationPasses` consecutive passed check-ins.
    var isProvisional: Bool = false
    /// Consecutive passed check-ins while provisional (reset by a miss).
    var provisionalPasses: Int = 0
    /// When the adaptive check-in schedule next wants this (mastered) concept re-tested.
    /// Nil on a mastered concept means it was never scheduled: treated as due.
    var nextCheckInAt: Date? = nil
    /// Current adaptive check-in interval in days (×`Tuning.checkInGrowth` on a pass,
    /// ÷`Tuning.checkInMissDivisor` on a miss, capped at `Tuning.checkInMaxDays`).
    var checkInIntervalDays: Double? = nil
    /// When answers took this concept OUT of mastery it had earned through practice
    /// (a missed check-in, usually). Nil once it is mastered again, and for a concept
    /// that never was. While set, the selector re-teaches it
    /// (`ConceptSelector.unfinishedConceptBonus`, engine-8-3).
    var lapsedAt: Date? = nil

    // MARK: Stalls (Package B14/B15)
    /// Consecutive lessons this concept was the target without its state changing.
    var stallAttempts: Int = 0
    /// The state this concept was in when it was last selected as a lesson target
    /// (set by the pipeline at selection; compared at `completeLesson`).
    var lastTaughtState: MasteryState? = nil

    // MARK: Proof (the mastery rule — D6, `MasteryRule`)
    /// Which kinds of correct answer landed on which days. Written only by
    /// `AppStore.recordConceptAnswer` from graded evidence; read by `MasteryRule`.
    var proof: MasteryProof = MasteryProof()
    /// Last correct independent answer with a qualifying proof kind on this record.
    var lastQualifyingEvidenceAt: Date? = nil
    /// When the rule first counted the concept mastered; nil until then. Kept if the
    /// skill later slips: it counts toward the level it earned (`AppStore.provenConceptIds`).
    var provenAt: Date? = nil
    /// Hysteresis of the mastery RULE (wave 2, owner, 8 December 2026: "one or two
    /// misses never take it away"). True while the concept HOLDS mastery the rule
    /// counted — earned at `Tuning.masteryEarnThreshold` with its proof. While held,
    /// the rule counts it mastered down to `Tuning.masterySlipThreshold`; it slips
    /// (false again) only below that line after `Tuning.masterySlipMinAnswers` graded
    /// answers since the estimate last stood at the earn line (`answersSinceEarnLine`).
    /// Written only by `settleMasteryHold`; never on a provisional placement seed.
    /// Non-optional so it is always encoded: an absent key means a save from before
    /// the hysteresis. The engine's own belief (`state`) does not read it.
    var holdsMastery: Bool = false
    /// Graded answers since the estimate last stood at the earn line (while held).
    var answersSinceEarnLine: Int = 0
    /// When mastery the rule had counted last slipped ("Needs a refresh"); nil once it
    /// is mastered again, and for a concept that never slipped.
    var slippedAt: Date? = nil

    // MARK: The productive flag (wave 4; owner, 8 December 2026: "real usage defines the target")
    /// Natives actually produce this concept. False for a recognition-only concept (a
    /// form that is correct but rarely produced in real speech, such as French passé
    /// simple): it is mastered on recognition and comprehension evidence, the rule asks
    /// for no recall or productive use (`MasteryRule`), and the planner never asks the
    /// learner to produce it. Owned by the language's concept map (`ConceptTaxonomy`),
    /// refreshed on every load like the other taxonomy fields, so it is never encoded.
    var productive: Bool = true

    // MARK: Derived (computed, never stored)

    var mastery: Double { alpha / (alpha + beta) }

    /// Real evidence accumulated — the raw, undecayed count.
    var observations: Double { observationCount }

    /// Observation weight from answers the learner actually GAVE: everything except
    /// what placement inferred from a cleared band. This is what the mastery floor
    /// counts (engine-9-3) — a band inference used to supply half of
    /// `Tuning.minObservations`, so a concept placement never asked about reached
    /// verified mastery, and the reading unlock, on two answers, while a concept it
    /// probed three times clean was marked provisional and had to earn three
    /// check-ins days apart. Trust now runs the right way round.
    var testedObservations: Double { max(0, observationCount - inferredObservations) }

    enum MasteryState: String, Codable {
        case neverObserved
        case learning
        case mastered
    }

    /// The engine's belief: `neverObserved` until any evidence lands; `mastered` needs
    /// both the mastery threshold and the raw observation floor
    /// (`Tuning.masteryThreshold`, `Tuning.minObservations`) met by ANSWERED evidence;
    /// everything else is `learning`. What the LEARNER sees is the rule's
    /// (`MasteryRule.isMastered`: the earn line, the proof and the hysteresis hold).
    var state: MasteryState {
        if observationCount <= 0 { return .neverObserved }   // untested ≠ mastered
        if mastery >= Tuning.masteryThreshold && testedObservations >= Tuning.minObservations { return .mastered }
        return .learning
    }

    /// The estimate stands at or above the rule's earn line (`Tuning.masteryEarnThreshold`)
    /// on enough answered evidence (`Tuning.masteryEarnMinObservations`: more than the
    /// engine's own belief asks for, because what is earned here is shown to the learner
    /// and counts toward the level for good; engine audit B2).
    var meetsEarnLine: Bool {
        mastery >= Tuning.masteryEarnThreshold && testedObservations >= Tuning.masteryEarnMinObservations
    }

    /// Apply one observation to this record's estimate, proof and check-in state.
    /// The caller selects the authorized record and supplies the observation's original day.
    ///
    /// `guessRate` (engine audit B2): the chance of answering right WITHOUT knowing, so
    /// the estimate tracks P(knows) rather than P(answers right). A correct answer on an
    /// item that can be guessed counts for the share of it that knowledge explains,
    /// `L / (L + (1 − L)·g)`, read at the earn line L (`Tuning.masteryEarnThreshold`),
    /// and a miss, which is rarer than not knowing, counts `1 / (1 − g)`. With both, a
    /// learner who truly knows the earn line's share of a concept settles exactly ON the
    /// line whatever the format mix: the estimate is unbiased where the decision is made.
    /// Nil reads the rate off the evidence: an answer that shows recognition only was
    /// picked among options (`Tuning.masteryRecognitionGuessRate`); anything produced,
    /// and untested evidence, has no guess floor. A caller that knows the option count
    /// passes the exact rate.
    mutating func applyMasteryAnswer(correct: Bool, weight: Double, isCheckIn: Bool,
                                     untested: Bool, evidence: Set<MasteryEvidenceKind>,
                                     at now: Date, dayKey: String, guessRate: Double? = nil) {
        guard weight.isFinite, weight > 0 else { return }
        let wasMastered = state == .mastered
        let wasProvenMastered = isProvenMastered
        let guess = untested ? 0 : Tuning.masteryGuessRate(guessRate, evidence: evidence)
        let line = Tuning.masteryEarnThreshold
        let lambda = Tuning.evidenceRecency
        alpha = 1 + (alpha - 1) * lambda
        beta = 1 + (beta - 1) * lambda
        if correct {
            alpha += weight * line / (line + (1 - line) * guess)
        } else {
            // A check-in miss already counts `checkInMissWeight`; the two do not compound.
            beta += weight * max(1 / (1 - guess), isCheckIn ? Tuning.checkInMissWeight : 1)
        }
        observationCount += weight
        if untested { inferredObservations += weight }
        lastTestedAt = max(lastTestedAt ?? now, now)
        // A recognition-only concept is proven by recognising it, and PRODUCING a form is
        // at least recognising it: a correct typed answer books recognition there. It
        // used to book nothing, so such a concept answered by typing on its second day
        // stayed unproven until a multiple-choice item happened along (engine audit E3).
        let proofKinds: Set<MasteryEvidenceKind> = productive ? evidence : (evidence.isEmpty ? [] : [.recognition])
        if correct && !untested && !proofKinds.isEmpty && !dayKey.isEmpty {
            // Engine audit B9: "another day" means another SITTING. A correct answer on a
            // new calendar day that lands within `Tuning.masteryProofMinSpacing` of the
            // last proof (23:55, then 00:05) is the same sitting: the kinds it shows are
            // booked on that earlier day, and no new day is counted.
            let sitting = proof.sittingDay(for: dayKey, at: now, lastProofAt: lastQualifyingEvidenceAt)
            proof.record(proofKinds, dayKey: sitting)
            if sitting == dayKey { lastQualifyingEvidenceAt = max(lastQualifyingEvidenceAt ?? now, now) }
        }
        // Wave 2 hysteresis: mastery the rule counted is held until it really slips.
        settleMasteryHold(wasMastered: wasProvenMastered, graded: !untested, now: now)
        if !wasMastered && state == .mastered {
            // Newly mastered through practice: verify it in a week.
            isProvisional = false
            provisionalPasses = 0
            checkInIntervalDays = Tuning.checkInInitialDays
            nextCheckInAt = now.addingTimeInterval(Tuning.checkInInitialDays * 86_400)
            stallAttempts = 0
            lapsedAt = nil
        } else if wasMastered && state != .mastered {
            // Lost mastery: it is real evidence now, not a seed, and the schedule
            // restarts when it is earned again. Mastery that PRACTICE had earned is
            // marked lapsed so the selector re-teaches it (engine-8-3): one missed
            // check-in at `Tuning.checkInMissWeight` is enough to drop the engine's
            // belief, and nothing else brings the ranker back to it. (What the learner
            // sees does not move with it: the rule's hysteresis holds their mastery
            // until it really slips, `Concept.settleMasteryHold`.) A failed
            // placement seed is not marked: it was a guess, and its own Foundation
            // items open up for teaching (B7/B9).
            if !isProvisional { lapsedAt = now }
            isProvisional = false
            provisionalPasses = 0
            nextCheckInAt = nil
            checkInIntervalDays = nil
        }
    }

    /// Merge snapshots of the same concept in the same personal language record.
    /// Without observation IDs in legacy estimates, keep the newer estimate as a unit.
    /// Proof days and earned mastery can be merged without counting an answer twice.
    func mergingEvidence(from other: Concept) -> Concept {
        guard id == other.id else { return self }
        var merged = self
        if (other.lastTestedAt ?? .distantPast) > (lastTestedAt ?? .distantPast) {
            merged.alpha = other.alpha
            merged.beta = other.beta
            merged.observationCount = other.observationCount
            merged.inferredObservations = other.inferredObservations
            merged.lastTestedAt = other.lastTestedAt
            merged.isProvisional = other.isProvisional
            merged.provisionalPasses = other.provisionalPasses
            merged.nextCheckInAt = other.nextCheckInAt
            merged.checkInIntervalDays = other.checkInIntervalDays
            merged.lapsedAt = other.lapsedAt
            merged.holdsMastery = other.holdsMastery
            merged.answersSinceEarnLine = other.answersSinceEarnLine
            merged.slippedAt = other.slippedAt
        }
        merged.proof.formUnion(other.proof)
        merged.provenAt = [provenAt, other.provenAt].compactMap { $0 }.min()
        merged.lastQualifyingEvidenceAt = [lastQualifyingEvidenceAt, other.lastQualifyingEvidenceAt]
            .compactMap { $0 }.max()
        if merged.meetsEarnLine && !merged.isProvisional, let at = merged.lastTestedAt {
            merged.settleMasteryHold(wasMastered: false, graded: false, now: at)
            if merged.provenAt == nil && merged.isProvenMastered { merged.provenAt = at }
        }
        return merged
    }

    /// Re-read the hysteresis hold after evidence landed (`recordConceptAnswer`, after
    /// the estimate and the proof ledger were updated). `wasMastered`: the rule
    /// counted the concept mastered before this evidence; `graded`: a tested answer
    /// (a model's opinion moves the estimate but never counts toward slipping).
    ///  • A provisional seed holds nothing: the rule never counts a placement guess.
    ///  • At the earn line: held (count 0) once the proof is complete.
    ///  • Below it: a held concept counts the answer, and slips when the estimate
    ///    is under `Tuning.masterySlipThreshold` after `Tuning.masterySlipMinAnswers`;
    ///    the slip is stamped (`slippedAt`) for the "Needs a refresh" card.
    ///  • Engine audit B3: the hold is not for ever. A concept the engine itself has
    ///    stopped believing in (estimate under `Tuning.masteryThreshold`) for
    ///    `Tuning.masteryHoldPatienceAnswers` graded answers slips too: before,
    ///    "Mastered" stood for months at 61 % accuracy while the selector was
    ///    re-teaching the concept as lapsed. One or two misses still never take it away.
    mutating func settleMasteryHold(wasMastered: Bool, graded: Bool, now: Date) {
        if isProvisional {
            holdsMastery = false
            answersSinceEarnLine = 0
            return
        }
        if meetsEarnLine {
            holdsMastery = MasteryRule.isProven(proof, category: category, productive: productive)
            answersSinceEarnLine = 0
            if holdsMastery { slippedAt = nil }
            return
        }
        guard wasMastered || holdsMastery else {
            holdsMastery = false
            answersSinceEarnLine = 0
            return
        }
        let answers = answersSinceEarnLine + (graded ? 1 : 0)
        let slips = (mastery < Tuning.masterySlipThreshold && answers >= Tuning.masterySlipMinAnswers)
            || (mastery < Tuning.masteryThreshold && answers >= Tuning.masteryHoldPatienceAnswers)
        holdsMastery = !slips
        answersSinceEarnLine = slips ? 0 : answers
        if slips { slippedAt = now }
    }

    var isMastered: Bool { state == .mastered }

    /// Mastered AND not a provisional placement seed: earned through practice, or a
    /// seed that passed its verification check-ins. Coverage counts only these (B8).
    var isVerifiedMastered: Bool { state == .mastered && !isProvisional }

    /// Stalled: the target of `Tuning.stallAttempts` consecutive lessons with no state change.
    var isStalled: Bool { stallAttempts >= Tuning.stallAttempts }

    enum CodingKeys: String, CodingKey {
        case id, name, category, cefrLevel, prerequisites, description
        case alpha, beta, lastTestedAt, observationCount, inferredObservations
        case lastTaughtSession, newlyUnlocked
        case isProvisional, provisionalPasses, nextCheckInAt, checkInIntervalDays, lapsedAt
        case stallAttempts, lastTaughtState
        case proof, lastQualifyingEvidenceAt, provenAt, holdsMastery, answersSinceEarnLine, slippedAt
    }
}

nonisolated extension Concept {
    /// Back-compat decoding: fields added after the first release fall back to their
    /// defaults. A concept persisted before `observationCount` existed migrates its
    /// count from the undecayed evidence it carried (`max(0, alpha + beta − 2)`).
    /// Lives in an extension so the memberwise initializer stays available.
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .id)
        name = try c.decode(String.self, forKey: .name)
        category = try c.decode(GapCategory.self, forKey: .category)
        cefrLevel = try c.decode(CEFRLevel.self, forKey: .cefrLevel)
        prerequisites = try c.decodeIfPresent([String].self, forKey: .prerequisites) ?? []
        description = try c.decodeIfPresent(String.self, forKey: .description) ?? ""
        alpha = try c.decodeIfPresent(Double.self, forKey: .alpha) ?? 1
        beta = try c.decodeIfPresent(Double.self, forKey: .beta) ?? 1
        lastTestedAt = try c.decodeIfPresent(Date.self, forKey: .lastTestedAt)
        observationCount = try c.decodeIfPresent(Double.self, forKey: .observationCount) ?? max(0, alpha + beta - 2)
        inferredObservations = try c.decodeIfPresent(Double.self, forKey: .inferredObservations) ?? 0
        lastTaughtSession = try c.decodeIfPresent(Int.self, forKey: .lastTaughtSession)
        newlyUnlocked = try c.decodeIfPresent(Bool.self, forKey: .newlyUnlocked) ?? false
        isProvisional = try c.decodeIfPresent(Bool.self, forKey: .isProvisional) ?? false
        provisionalPasses = try c.decodeIfPresent(Int.self, forKey: .provisionalPasses) ?? 0
        nextCheckInAt = try c.decodeIfPresent(Date.self, forKey: .nextCheckInAt)
        checkInIntervalDays = try c.decodeIfPresent(Double.self, forKey: .checkInIntervalDays)
        lapsedAt = try c.decodeIfPresent(Date.self, forKey: .lapsedAt)
        stallAttempts = try c.decodeIfPresent(Int.self, forKey: .stallAttempts) ?? 0
        lastTaughtState = try c.decodeIfPresent(MasteryState.self, forKey: .lastTaughtState)
        proof = try c.decodeIfPresent(MasteryProof.self, forKey: .proof) ?? MasteryProof()
        lastQualifyingEvidenceAt = try c.decodeIfPresent(Date.self, forKey: .lastQualifyingEvidenceAt)
        provenAt = try c.decodeIfPresent(Date.self, forKey: .provenAt)
        answersSinceEarnLine = try c.decodeIfPresent(Int.self, forKey: .answersSinceEarnLine) ?? 0
        slippedAt = try c.decodeIfPresent(Date.self, forKey: .slippedAt)
        if let held = try c.decodeIfPresent(Bool.self, forKey: .holdsMastery) {
            holdsMastery = held
        } else {
            // A save from before the hysteresis (wave 2): what the rule counted
            // mastered then (the proof and the engine's belief) is held, so an update
            // never shows a learner's skills as slipping overnight.
            holdsMastery = provenAt != nil && !isProvisional && state == .mastered
                && MasteryRule.isProven(proof, category: category)
        }
    }
}

// MARK: - Engine accuracy tuning (audit B2, B3, B9)
//
// These sit beside the code that reads them while `Tuning.swift` is a shared hot file
// (24-hour push); they are ordinary `Tuning` constants.

nonisolated extension Tuning {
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
}
