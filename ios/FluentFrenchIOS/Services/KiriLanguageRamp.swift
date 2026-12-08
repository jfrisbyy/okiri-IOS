//
//  KiriLanguageRamp.swift
//  FluentFrenchIOS
//
//  Kiri ramps from the learner's own language to the target language (pass 3,
//  "two speaking modes, and a language ramp for beginners", 8 December 2026):
//   • a learner who starts from zero cannot use a target-language-only
//     conversation, so at first Kiri speaks mostly the learner's language and
//     coaches them into the target one phrase at a time;
//   • as the learner's level and proven phrases grow, Kiri uses more target
//     language and less of theirs;
//   • past a threshold Kiri switches to the target language only, and says so;
//   • the mix is set from the learner's LEVEL and EVIDENCE, never a fixed schedule.
//
//  The level sets a band (`Tuning.kiriRampFloor`…`kiriRampCeiling`); evidence moves
//  Kiri inside it: proven phrases, productively proven concepts and the learner's
//  recent target-language share when speaking (1 − the switch rate). Once target-
//  only, Kiri stays there unless the share falls clearly below the switch
//  (hysteresis), so it never flaps call to call. Scenarios do not ramp: they are
//  target-language only and unlock by level. Pure.
//

import Foundation

/// Where Kiri is on the ramp.
nonisolated enum KiriRampStage: String, Codable, CaseIterable, Hashable, Sendable, Comparable {
    /// Mostly the learner's language; one target phrase at a time.
    case nativeLed
    /// Both, about evenly.
    case mixed
    /// Mostly the target language; the learner's language for help.
    case targetLed
    /// The target language only.
    case targetOnly

    private var rank: Int { Self.allCases.firstIndex(of: self) ?? 0 }
    static func < (a: KiriRampStage, b: KiriRampStage) -> Bool { a.rank < b.rank }
}

/// The evidence the ramp reads (all from the device's own stores).
nonisolated struct KiriRampInput: Hashable, Sendable {
    /// The learner's level; nil = no level yet (from zero).
    var level: CEFRLevel?
    /// Phrases proven in graded practice or won in speaking.
    var provenPhrases: Int = 0
    /// Concepts with a productive proof.
    var productiveConcepts: Int = 0
    /// Target-language share of the learner's recent speaking (0…1), nil before any session.
    var recentTargetShare: Double? = nil

    init(level: CEFRLevel?, provenPhrases: Int = 0, productiveConcepts: Int = 0, recentTargetShare: Double? = nil) {
        self.level = level
        self.provenPhrases = provenPhrases
        self.productiveConcepts = productiveConcepts
        self.recentTargetShare = recentTargetShare
    }
}

/// The language mix Kiri speaks in a call.
nonisolated struct KiriLanguageMix: Codable, Hashable, Sendable {
    /// Share of Kiri's speech in the target language, 0…1.
    let targetShare: Double
    let stage: KiriRampStage
    /// Kiri tells the learner it is switching to the target language only (once, on crossing).
    let announceTargetOnly: Bool
}

nonisolated enum KiriLanguageRamp {
    /// The evidence score 0…1 (weighted terms, each capped at full).
    static func evidence(_ input: KiriRampInput) -> Double {
        let phrases = min(1, Double(max(0, input.provenPhrases)) / max(1, Tuning.kiriRampPhrasesForFull))
        let concepts = min(1, Double(max(0, input.productiveConcepts)) / max(1, Tuning.kiriRampConceptsForFull))
        let share = min(1, max(0, input.recentTargetShare ?? 0))
        let weights = Tuning.kiriRampPhraseWeight + Tuning.kiriRampConceptWeight + Tuning.kiriRampSpeakingShareWeight
        guard weights > 0 else { return 0 }
        return (Tuning.kiriRampPhraseWeight * phrases + Tuning.kiriRampConceptWeight * concepts
                + Tuning.kiriRampSpeakingShareWeight * share) / weights
    }

    /// The target-language share: the level's band, filled by the evidence.
    static func targetShare(_ input: KiriRampInput) -> Double {
        let floor = input.level.map(Tuning.kiriRampFloor) ?? Tuning.kiriRampNoLevelFloor
        let ceiling = max(floor, input.level.map(Tuning.kiriRampCeiling) ?? Tuning.kiriRampNoLevelCeiling)
        return min(1, max(0, floor + (ceiling - floor) * evidence(input)))
    }

    static func stage(forShare share: Double, previous: KiriRampStage?) -> KiriRampStage {
        if previous == .targetOnly, share >= Tuning.kiriRampTargetOnlyAt - Tuning.kiriRampTargetOnlyHysteresis {
            return .targetOnly
        }
        if share >= Tuning.kiriRampTargetOnlyAt { return .targetOnly }
        if share < Tuning.kiriRampNativeLedBelow { return .nativeLed }
        if share < Tuning.kiriRampMixedBelow { return .mixed }
        return .targetLed
    }

    /// The mix for the next call, given the stage of the last one (nil for the first).
    static func mix(_ input: KiriRampInput, previous: KiriRampStage?) -> KiriLanguageMix {
        let share = targetShare(input)
        let stage = stage(forShare: share, previous: previous)
        return KiriLanguageMix(targetShare: stage == .targetOnly ? 1 : share, stage: stage,
                               announceTargetOnly: stage == .targetOnly && previous != .targetOnly)
    }
}
