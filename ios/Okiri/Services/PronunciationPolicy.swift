//
//  PronunciationPolicy.swift
//  Okiri
//
//  How pronunciation feedback is scored, per target language (owner, 8 December
//  2026, night): every language uses the free MMS-based scorer
//  (docs/pronunciation-cadence-mms.md) at the Practice confidence level, and a
//  pronunciation score never counts toward level-up. The paid Azure option for
//  French is dropped; there is no per-language exception. The pronunciation card
//  reads its policy here, so nothing in the card decides it. Server mirror:
//  `CONFIG.pronunciation`. View-free.
//

import Foundation

/// The scorers that exist. One, on purpose: adding a vendor is an owner decision.
nonisolated enum PronunciationScorer: String, Codable, CaseIterable, Hashable, Sendable {
    /// MMS character GOP with the pitch and rhythm checks (pronunciation-cadence-mms.md §0).
    case mms
}

/// How far a contrast's feedback can be trusted (pronunciation-cadence-mms.md §6).
nonisolated enum PronunciationConfidence: String, Codable, CaseIterable, Hashable, Sendable {
    /// Feedback as practice: pictures and gentle notes, no verdicts beyond the approved wording.
    case practice
    /// Calibrated against native and learner data for the contrast.
    case indicative
    case calibrated
}

nonisolated struct PronunciationPolicy: Hashable, Sendable {
    let scorer: PronunciationScorer
    let confidence: PronunciationConfidence
    /// Whether a pronunciation score may count toward a level-up. Always false.
    let countsTowardLevel: Bool

    /// The policy for a target language: the same for every language.
    static func policy(for language: String) -> PronunciationPolicy {
        PronunciationPolicy(scorer: PronunciationScorer(rawValue: Tuning.pronunciationDefaultScorer) ?? .mms,
                            confidence: .practice,
                            countsTowardLevel: Tuning.pronunciationCountsTowardLevel)
    }

    /// The level-up weight of one pronunciation score: zero while scores do not count.
    var levelEvidenceWeight: Double { countsTowardLevel ? 1 : 0 }
}
