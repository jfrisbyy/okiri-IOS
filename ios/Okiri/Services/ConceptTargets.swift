//
//  ConceptTargets.swift
//  Okiri
//
//  FE-12: what the learning-slot planner aims at, per concept (build plan §2.7).
//
//  The engine LEADS the learner along the concept map; it does not wait for them
//  to fail (owner direction, 8 December 2026). So a target exists before any
//  evidence does:
//   • level-implied unknowns: a concept at or below the learner's level that no
//     answer has touched yet is assumed unknown and is a teaching target
//     (`frontier`); the band just above is a weaker one once its prerequisites
//     hold (the next step on the path);
//   • concepts already in play are classed by where they stand: near mastery and
//     missing a kind of proof, slipped back (a refresher), weak, or learning;
//   • proven gaps — errors, lapses, "how do I say" moments — add weight ON TOP
//     (`gapWeight`). They are a second signal, never the only driver.
//
//  The missing evidence kinds are READ from the mastery rule (`MasteryRule`),
//  never re-implemented here; the planner only decides which card to show.
//  A concept with no material the app can put in front of the learner is never
//  a target (the workplan's evidence-integrity rule).
//
//  Pure over plain values; the `AppStore` builder at the bottom gathers them.
//

import Foundation

// MARK: - Types

/// Where a concept stands for the planner (build plan §2.7).
nonisolated enum ConceptTargetClass: String, Hashable, Sendable, CaseIterable {
    /// The estimate is at `Tuning.feedNearMasteryThreshold` or above, but the rule still
    /// misses some proof.
    case nearMastery
    /// Proven once (or lapsed) and slipping: back as a refresher, never as a loss.
    case lapsed
    /// Below `Tuning.feedWeakThreshold` after at least `Tuning.minObservations`.
    case weak
    /// In play, neither near mastery nor weak.
    case learning
    /// Not met yet: a level-implied unknown at or below the learner's level, or the
    /// next band's concept whose prerequisites hold.
    case frontier
}

/// What one concept looks like to the target builder (plain values from the store).
nonisolated struct ConceptTargetInput: Hashable, Sendable {
    let conceptId: String
    let level: CEFRLevel
    let category: GapCategory
    let state: Concept.MasteryState
    /// The engine's estimate (alpha / (alpha + beta)).
    let mastery: Double
    /// Tested observations so far.
    let observations: Double
    /// Everything the concept still needs (`MasteryRule.needs`); empty once mastered.
    let needs: [MasteryRequirement]
    let proof: MasteryProof
    /// `Concept.lapsedAt` is set, or the rule counted it mastered once and it slipped.
    let lapsed: Bool
    /// Every prerequisite is mastered.
    let prerequisitesMet: Bool
    /// The app has material for it (`AppStore.hasTeachableMaterial`).
    let hasMaterial: Bool
    /// Proven-gap signals: recent errors, "how do I say" moments (≥ 0).
    var gapSignals: Double = 0
    /// The concept map's productive flag (wave 4): false for a recognition-only concept.
    var productive: Bool = true
}

/// One concept the planner may aim a learning card at.
nonisolated struct ConceptTarget: Hashable, Sendable {
    let conceptId: String
    let level: CEFRLevel
    let targetClass: ConceptTargetClass
    /// Proof kinds the mastery rule still misses (recognition, recall, productive).
    let missingEvidence: Set<MasteryEvidenceKind>
    /// The rule still wants correct answers on another day.
    let needsAnotherDay: Bool
    /// The latest day ("yyyy-MM-dd") with a correct answer of any kind; nil when none.
    let lastEvidenceDay: String?
    /// A recall may be asked today: a recognition landed on an EARLIER day (recall is
    /// offered on a later day than recognition, build plan §2.7).
    let recallAllowedToday: Bool
    /// How well a teaching card fits it (frontier only): 1 at or below the learner's
    /// level, `Tuning.feedLVNextBandFactor` for the band above; 0 otherwise.
    let frontierFit: Double
    /// Proven-gap weight, 0…1 (`gapSignals` ÷ `Tuning.feedLVProvenGapFull`, capped).
    let gapWeight: Double
    /// Natives only recognise it (the productive flag, wave 4): no card asks the learner to produce it.
    var recognitionOnly: Bool = false

    /// A level-implied unknown (no evidence yet): taught before any evidence exists.
    var isLevelImplied: Bool { targetClass == .frontier }

    /// Proof kinds a card can serve TODAY (recall waits for a later day than recognition).
    var servableEvidence: Set<MasteryEvidenceKind> {
        recallAllowedToday ? missingEvidence : missingEvidence.subtracting([.recall])
    }
}

// MARK: - Builder

nonisolated enum ConceptTargets {
    /// The targets for one recompose, keyed by concept id. `today` is the store's day
    /// key. Mastered concepts and concepts without material get none.
    static func build(_ inputs: [ConceptTargetInput], learnerLevel: CEFRLevel, today: String) -> [String: ConceptTarget] {
        var out: [String: ConceptTarget] = [:]
        for input in inputs {
            guard input.hasMaterial, let target = target(for: input, learnerLevel: learnerLevel, today: today) else { continue }
            out[input.conceptId] = target
        }
        return out
    }

    /// One concept's target, nil when it is not one (mastered, or an unmet concept
    /// beyond the next step on the path).
    static func target(for input: ConceptTargetInput, learnerLevel: CEFRLevel, today: String) -> ConceptTarget? {
        guard !input.needs.isEmpty else { return nil }
        let missingRule = MasteryRule.missingProof(input.proof, category: input.category, productive: input.productive)
        var missing: Set<MasteryEvidenceKind> = []
        for need in missingRule {
            switch need {
            case .recognition: missing.insert(.recognition)
            case .recall: missing.insert(.recall)
            case .productive: missing.insert(.productive)
            case .anotherDay, .estimate, .verification: break
            }
        }
        let cls: ConceptTargetClass
        var frontierFit = 0.0
        if input.state == .neverObserved {
            let distance = input.level.order - learnerLevel.order
            if distance <= 0 {
                frontierFit = 1
            } else if distance == 1 && input.prerequisitesMet {
                frontierFit = Tuning.feedLVNextBandFactor
            } else {
                return nil
            }
            cls = .frontier
        } else if input.lapsed {
            cls = .lapsed
        } else if input.mastery >= Tuning.feedNearMasteryThreshold {
            cls = .nearMastery
        } else if input.mastery < Tuning.feedWeakThreshold && input.observations >= Tuning.minObservations {
            cls = .weak
        } else {
            cls = .learning
        }
        let recognitionDays = input.proof.days(.recognition)
        let recallAllowed = recognitionDays.contains { $0 < today }
        let full = max(1e-9, Tuning.feedLVProvenGapFull)
        return ConceptTarget(conceptId: input.conceptId, level: input.level, targetClass: cls,
                             missingEvidence: missing,
                             needsAnotherDay: missingRule.contains(.anotherDay),
                             lastEvidenceDay: input.proof.correctDays.max(),
                             recallAllowedToday: recallAllowed,
                             frontierFit: frontierFit,
                             gapWeight: min(1, max(0, input.gapSignals) / full),
                             recognitionOnly: !input.productive)
    }

    /// The level-implied unknowns to teach next, lowest level first (then id), at most `limit`.
    static func frontier(_ targets: [String: ConceptTarget], limit: Int) -> [String] {
        guard limit > 0 else { return [] }
        return targets.values
            .filter { $0.targetClass == .frontier }
            .sorted { a, b in
                if a.frontierFit != b.frontierFit { return a.frontierFit > b.frontierFit }
                if a.level != b.level { return a.level.order < b.level.order }
                return a.conceptId < b.conceptId
            }
            .prefix(limit)
            .map(\.conceptId)
    }
}

// MARK: - Store-reading builder

extension AppStore {
    /// The planner's concept targets for one recompose (`ConceptTargets.build`). Proven
    /// gaps include recent errors and explicitly assisted uses from the active pack.
    /// An assisted use changes learning-card priority without supplying mastery proof.
    func feedConceptTargets(now: Date = Date(), extraGapSignals: [String: Double] = [:]) -> [String: ConceptTarget] {
        let since = now.addingTimeInterval(-Double(max(0, Tuning.feedLVProvenGapWindowDays)) * 86_400)
        var signals = extraGapSignals
        let today = dayKey(now)
        // Several guarded occurrences or repeated delivery add one signal per event and skill.
        var counted: [String: Set<SpeakEvidenceOrigin>] = [:]
        for need in pendingSpeakPractice(at: now) where need.origin.occurredAt >= since {
            if counted[need.conceptID, default: []].insert(need.origin).inserted {
                signals[need.conceptID, default: 0] += 1
            }
        }
        for record in errors where record.occurredAt >= since && record.occurredAt <= now {
            guard let conceptId = record.conceptId ?? gaps.first(where: { $0.id == record.gapId })?.conceptId else { continue }
            signals[conceptId, default: 0] += 1
        }
        let mastered = Set(concepts.filter { $0.isMastered }.map(\.id))
        let teachable = teachableConceptIds(now: now)
        let withMaterial = Set(gaps.filter { !$0.isProbe }.compactMap(\.conceptId))
        let inputs = concepts.map { concept in
            ConceptTargetInput(conceptId: concept.id, level: concept.cefrLevel, category: concept.category,
                               state: concept.state, mastery: concept.mastery,
                               observations: concept.testedObservations,
                               needs: MasteryRule.needs(concept), proof: concept.proof,
                               lapsed: concept.lapsedAt != nil || (concept.provenAt != nil && !concept.isProvenMastered),
                               prerequisitesMet: concept.prerequisites.allSatisfy { mastered.contains($0) },
                               hasMaterial: withMaterial.contains(concept.id) || teachable.contains(concept.id),
                               gapSignals: signals[concept.id] ?? 0,
                               productive: concept.productive)
        }
        return ConceptTargets.build(inputs, learnerLevel: learnerLevel, today: today)
    }
}
