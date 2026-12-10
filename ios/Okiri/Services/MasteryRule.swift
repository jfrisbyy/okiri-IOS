//
//  MasteryRule.swift
//  Okiri
//
//  "Mastery must be proven" (owner decision, 7 December 2026; D6 in
//  docs/curriculum-map.md §4). A concept counts as mastered — for the level,
//  for "Skill mastered", for every surface that says so — only when the learner
//  has PROVEN it:
//   • correct answers on at least `Tuning.masteryProofMinDays` different days;
//   • both recognition (picking the right answer) and recall (producing it);
//   • for a grammar concept, at least one productive use: a typed answer, or
//     correct use in a Talk/Text scene (`SceneJudge`). Say it is practice, not
//     scoring (pass 3): it proves nothing.
//   • a recognition-only concept (`Concept.productive == false`, the concept map's
//     flag; wave 4) is mastered on recognition alone, on two days: no recall and no
//     productive use are asked of a form natives do not produce.
//  Watching never counts: only graded answers write proof.
//
//  This is the ONE place the rule lives. Both paths — full lessons and the
//  For you feed — book their evidence through `AppStore.recordConceptAnswer`,
//  which writes the proof ledger below, and everything that asks "is it
//  mastered?" reads `MasteryRule.isMastered`. The Beta estimator
//  (`Concept.state`, at `Tuning.masteryThreshold`) stays the engine's BELIEF and
//  keeps driving selection, check-ins and the readiness gates; the rule reads the
//  same estimate against its own, higher earn line with hysteresis (below) and
//  layers proof on top, so a concept is mastered when the estimate has earned it
//  AND the learner has shown it the ways the rule asks for.
//
//  Wave 2 (owner, 8 December 2026): mastery is EARNED at the earn line
//  (`Tuning.masteryEarnThreshold`, ≈ 85%) with the proof above, then HELD with
//  hysteresis (`Concept.holdsMastery`): one or two misses never take it away (the
//  engine's belief may dip below its own line and re-check the skill quietly). It
//  slips only when the estimate falls below `Tuning.masterySlipThreshold` after
//  `Tuning.masterySlipMinAnswers` graded answers; the learner then sees "Needs a
//  refresh" (`MasteryStatus.slipping`) in the Library and the feed's progress cards,
//  the planner and the feed's proving cards bring it back (it reads lapsed), and it
//  is mastered again once the estimate is back at the earn line — its proof is kept,
//  so no fresh second day is asked. A slipping concept still counts toward the level
//  it earned (`AppStore.provenConceptIds`): it was proven once, and the level never drops.
//
//  Trust is spent on counting, never on the evidence weight
//  (`Tuning.masteryReachableWeightFloor`): proof records WHICH kinds of correct
//  answer landed on WHICH days; it never scales a weight.
//

import Foundation

/// The kind of correct answer a piece of evidence shows.
nonisolated enum MasteryEvidenceKind: String, Codable, CaseIterable, Hashable, Sendable {
    /// The learner picked the right answer among options (multiple choice, true/false, match, probe).
    case recognition
    /// The learner produced the answer (typed, arranged).
    case recall
    /// The learner USED the form: a typed answer, or correct use in a Talk/Text scene.
    case productive
}

/// What a concept still needs before the rule counts it as mastered.
nonisolated enum MasteryRequirement: String, Hashable, Sendable, CaseIterable {
    /// The engine's estimate has not reached mastery yet (more right answers needed).
    case estimate
    /// Correct answers on another day (the rule wants `Tuning.masteryProofMinDays`).
    case anotherDay
    /// A correct recognition answer.
    case recognition
    /// A correct recall answer.
    case recall
    /// A productive use (grammar concepts only).
    case productive
    /// A placement seed still waiting for its verification check-ins.
    case verification
}

/// The proof ledger on one concept: the day keys ("yyyy-MM-dd", `DayKey`) on which
/// a correct answer of each kind landed. Only the most recent
/// `Tuning.masteryProofDaysKept` days are kept per kind — the rule needs two days
/// at most, so the ledger stays a few strings long.
nonisolated struct MasteryProof: Codable, Hashable, Sendable {
    var recognitionDays: [String] = []
    var recallDays: [String] = []
    var productiveDays: [String] = []

    /// The days a correct answer of `kind` landed, oldest first.
    func days(_ kind: MasteryEvidenceKind) -> [String] {
        switch kind {
        case .recognition: return recognitionDays
        case .recall: return recallDays
        case .productive: return productiveDays
        }
    }

    /// Every day with a correct answer of any kind.
    var correctDays: Set<String> { Set(recognitionDays).union(recallDays).union(productiveDays) }

    /// Whether any correct answer of `kind` has landed.
    func has(_ kind: MasteryEvidenceKind) -> Bool { !days(kind).isEmpty }

    var isEmpty: Bool { recognitionDays.isEmpty && recallDays.isEmpty && productiveDays.isEmpty }

    /// Book one correct answer showing `kinds` on `dayKey`.
    mutating func record(_ kinds: Set<MasteryEvidenceKind>, dayKey: String) {
        for kind in kinds { append(dayKey, to: kind) }
    }

    /// The day a correct answer on `dayKey` at `now` is booked under (engine audit B9).
    /// A day already in the ledger is itself. A NEW day counts only when it is at least
    /// `Tuning.masteryProofMinSpacing` away from the last proof (`lastProofAt`);
    /// closer than that it is the same sitting, booked on the nearest earlier day the
    /// ledger holds (the nearest later one for a replayed older answer).
    func sittingDay(for dayKey: String, at now: Date, lastProofAt: Date?) -> String {
        let days = correctDays
        guard !days.contains(dayKey), !days.isEmpty, let lastProofAt,
              abs(now.timeIntervalSince(lastProofAt)) < Tuning.masteryProofMinSpacing else { return dayKey }
        return days.filter { $0 < dayKey }.max() ?? days.min() ?? dayKey
    }

    /// Merge proof from another snapshot of the same concept.
    mutating func formUnion(_ other: MasteryProof) {
        for kind in MasteryEvidenceKind.allCases {
            for day in other.days(kind) { append(day, to: kind) }
        }
    }

    private mutating func append(_ day: String, to kind: MasteryEvidenceKind) {
        var list = days(kind)
        guard !day.isEmpty, !list.contains(day) else { return }
        list.append(day)
        list.sort()
        let keep = max(Tuning.masteryProofMinDays, Tuning.masteryProofDaysKept)
        if list.count > keep { list.removeFirst(list.count - keep) }
        switch kind {
        case .recognition: recognitionDays = list
        case .recall: recallDays = list
        case .productive: productiveDays = list
        }
    }
}

nonisolated enum MasteryRule {
    /// The proof requirements `proof` still misses for a concept of `category`, in
    /// the order a learner can meet them. Empty when the proof is complete.
    /// `productive` is the concept map's flag (wave 4; owner, 8 December 2026): a
    /// recognition-only concept (`productive == false`) is mastered on recognition and
    /// comprehension evidence, so it needs neither recall nor a productive use — only
    /// recognition on `Tuning.masteryProofMinDays` days.
    static func missingProof(_ proof: MasteryProof, category: GapCategory, productive: Bool = true) -> [MasteryRequirement] {
        var missing: [MasteryRequirement] = []
        // For a recognition-only concept any correct answer recognised it (engine audit
        // E3): a record whose second day was a typed answer keeps its proof.
        if !(productive ? proof.has(.recognition) : !proof.isEmpty) { missing.append(.recognition) }
        if productive && !proof.has(.recall) { missing.append(.recall) }
        if productive && Tuning.masteryRequiresProductiveUse(category) && !proof.has(.productive) { missing.append(.productive) }
        let qualifyingDays = proof.correctDays
        if qualifyingDays.count < max(1, Tuning.masteryProofMinDays) { missing.append(.anotherDay) }
        return missing
    }

    /// Whether the proof alone satisfies the rule for a concept of `category`.
    static func isProven(_ proof: MasteryProof, category: GapCategory, productive: Bool = true) -> Bool {
        missingProof(proof, category: category, productive: productive).isEmpty
    }

    /// Whether the estimate side of the rule is met: at the earn line
    /// (`Tuning.masteryEarnThreshold`), or mastery already earned and still held
    /// (`Concept.holdsMastery`, the wave 2 hysteresis).
    static func estimateHolds(_ concept: Concept) -> Bool {
        concept.meetsEarnLine || concept.holdsMastery
    }

    /// Everything a concept still needs to count as mastered: the estimate, a placement
    /// seed's verification, then the proof. Empty for a mastered concept.
    static func needs(_ concept: Concept) -> [MasteryRequirement] {
        var needs: [MasteryRequirement] = []
        if !estimateHolds(concept) { needs.append(.estimate) }
        if concept.isProvisional { needs.append(.verification) }
        return needs + missingProof(concept.proof, category: concept.category, productive: concept.productive)
    }

    /// THE mastery rule: the estimate is at the earn line or the mastery is held, it is
    /// not an unverified placement guess, and the learner has proven it.
    static func isMastered(_ concept: Concept) -> Bool {
        estimateHolds(concept) && !concept.isProvisional
            && isProven(concept.proof, category: concept.category, productive: concept.productive)
    }
}

/// Where a concept stands for the learner, as every surface shows it (wave 2).
nonisolated enum MasteryStatus: String, Hashable, Sendable, CaseIterable {
    /// Not mastered under the rule yet (including never started).
    case learning
    /// Mastered under the rule (`MasteryRule.isMastered`).
    case mastered
    /// Counted mastered once (`Concept.provenAt`) and slipped since: "Needs a refresh".
    case slipping
}

nonisolated extension Concept {
    /// Mastered under the rule (`MasteryRule.isMastered`): what the level, "Skill
    /// mastered" and every "mastered" line read.
    var isProvenMastered: Bool { MasteryRule.isMastered(self) }

    /// Mastered, slipping ("Needs a refresh") or still learning.
    var masteryStatus: MasteryStatus {
        if isProvenMastered { return .mastered }
        return provenAt != nil ? .slipping : .learning
    }
}

// MARK: - Produced, not only recognised (wave 4: the productive flag on the mastery display)

/// Whether the learner has produced a concept, not only recognised it.
nonisolated enum ConceptProduction: String, Hashable, Sendable {
    /// Natives only recognise it: production is never asked for.
    case recognitionOnly
    /// A productive use or a recall landed (typed, a scene, speech).
    case produced
    /// Recognised so far, never produced.
    case recognisedOnly
    /// No correct answer yet.
    case notYet

    /// A short line for the mastery display; nil when there is nothing to say.
    var label: String? {
        switch self {
        case .recognitionOnly: return "Recognition only"
        case .produced: return "Used it yourself"
        case .recognisedOnly: return "Recognised, not yet used"
        case .notYet: return nil
        }
    }
}

nonisolated extension Concept {
    /// Produced, only recognised, or recognition-only by the concept map.
    var production: ConceptProduction {
        if !productive { return .recognitionOnly }
        if proof.has(.productive) || proof.has(.recall) { return .produced }
        return proof.has(.recognition) ? .recognisedOnly : .notYet
    }
}
