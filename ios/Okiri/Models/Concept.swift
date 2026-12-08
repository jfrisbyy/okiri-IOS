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
    /// on enough answered evidence (`Tuning.minObservations`).
    var meetsEarnLine: Bool {
        mastery >= Tuning.masteryEarnThreshold && testedObservations >= Tuning.minObservations
    }

    /// Re-read the hysteresis hold after evidence landed (`recordConceptAnswer`, after
    /// the estimate and the proof ledger were updated). `wasMastered`: the rule
    /// counted the concept mastered before this evidence; `graded`: a tested answer
    /// (a model's opinion moves the estimate but never counts toward slipping).
    ///  • A provisional seed holds nothing: the rule never counts a placement guess.
    ///  • At the earn line: held (count 0) once the proof is complete.
    ///  • Below it: a held concept counts the answer, and slips only when the estimate
    ///    is under `Tuning.masterySlipThreshold` after `Tuning.masterySlipMinAnswers`;
    ///    the slip is stamped (`slippedAt`) for the "Needs a refresh" card.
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
        let slips = mastery < Tuning.masterySlipThreshold && answers >= Tuning.masterySlipMinAnswers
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
        case proof, provenAt, holdsMastery, answersSinceEarnLine, slippedAt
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
