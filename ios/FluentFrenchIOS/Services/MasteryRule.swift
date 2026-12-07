//
//  MasteryRule.swift
//  FluentFrenchIOS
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
//  Watching never counts: only graded answers write proof.
//
//  This is the ONE place the rule lives. Both paths — full lessons and the
//  For you feed — book their evidence through `AppStore.recordConceptAnswer`,
//  which writes the proof ledger below, and everything that asks "is it
//  mastered?" reads `MasteryRule.isMastered`. The Beta estimator
//  (`Concept.state`) stays the engine's BELIEF and keeps driving selection,
//  check-ins and the readiness gates; the rule layers proof on top of it, so a
//  concept is mastered when the engine believes it AND the learner has shown it
//  the ways the rule asks for.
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
        guard !dayKey.isEmpty else { return }
        for kind in kinds { append(dayKey, to: kind) }
    }

    private mutating func append(_ day: String, to kind: MasteryEvidenceKind) {
        var list = days(kind)
        guard !list.contains(day) else { return }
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
    static func missingProof(_ proof: MasteryProof, category: GapCategory) -> [MasteryRequirement] {
        var missing: [MasteryRequirement] = []
        if !proof.has(.recognition) { missing.append(.recognition) }
        if !proof.has(.recall) { missing.append(.recall) }
        if Tuning.masteryRequiresProductiveUse(category) && !proof.has(.productive) { missing.append(.productive) }
        if proof.correctDays.count < max(1, Tuning.masteryProofMinDays) { missing.append(.anotherDay) }
        return missing
    }

    /// Whether the proof alone satisfies the rule for a concept of `category`.
    static func isProven(_ proof: MasteryProof, category: GapCategory) -> Bool {
        missingProof(proof, category: category).isEmpty
    }

    /// Everything a concept still needs to count as mastered: the estimate, a placement
    /// seed's verification, then the proof. Empty for a mastered concept.
    static func needs(_ concept: Concept) -> [MasteryRequirement] {
        var needs: [MasteryRequirement] = []
        if concept.state != .mastered { needs.append(.estimate) }
        if concept.isProvisional { needs.append(.verification) }
        return needs + missingProof(concept.proof, category: concept.category)
    }

    /// THE mastery rule: the engine believes it (`Concept.state`), it is not an
    /// unverified placement guess, and the learner has proven it.
    static func isMastered(_ concept: Concept) -> Bool {
        concept.state == .mastered && !concept.isProvisional && isProven(concept.proof, category: concept.category)
    }
}

nonisolated extension Concept {
    /// Mastered under the rule (`MasteryRule.isMastered`): what the level, "Skill
    /// mastered" and every "mastered" line read.
    var isProvenMastered: Bool { MasteryRule.isMastered(self) }
}
