//
//  ComprehensionContract.swift
//  Okiri
//
//  FE-6: the types the scorer (FE-10), the composer (FE-11) and the learning-slot
//  planner (FE-12) consume from the vocabulary model and comprehensibility. They
//  coordinate through THIS file: the producers are `VocabularyModel` and
//  `Comprehensibility` (Services/), the store hands out a `VocabularySnapshot`
//  once per recompose (`AppStore.vocabularySnapshot`), and every consumer reads
//  only these value types.
//
//  Rules the types carry (owner decisions, pass 3):
//   • known words never leave the device: nothing here is Codable for the wire,
//     and only the ≤ 20 learning lemma ids may go into a candidate request;
//   • the known-word model is an internal probability estimate, used only to
//     CHOOSE content: coverage, zones and fits are never shown as scores ("no
//     'you understood N%' claims", 8 December 2026). Visible wins come only from
//     graded proof (`VocabularyWins`);
//   • not tapping a word is never evidence that it is known;
//   • nothing names a language: lemma ids are opaque server ids, bands are 1…8.
//
//  Pure value types.
//

import Foundation

// MARK: - Zones and classes

/// The comprehension zone of an item for this learner (owner decision, 8 December
/// 2026, "entertainment first"), from its estimated known-word coverage:
/// comfort (about 95%+), stretch (about 85–95%: the gist plus 1–3 path targets),
/// harder (below). The thresholds are `Tuning.feedZoneComfortCoverage` and
/// `Tuning.feedZoneStretchCoverage`, shifted by the learner's difficulty tolerance.
/// The composer's mix (about 55–60% comfort, 25–30% stretch) reads this. An
/// estimate for selection, never shown to the learner as a score.
nonisolated enum ComprehensionZone: String, Codable, CaseIterable, Hashable, Sendable {
    case comfort, stretch, harder
}

/// The coverage class of build plan §2.4, relative to the support tier's window:
/// comfort (on the plateau), easy (above it), stretch (below, f ≥
/// `Tuning.feedStretchMinFit`), ineligible (f below it: shown only through
/// "Stretch me"). Raw values are the `feed_card_view.coverageClass` enum (FE-0).
nonisolated enum CoverageClass: String, Codable, CaseIterable, Hashable, Sendable {
    case comfort, easy, stretch, ineligible
}

// MARK: - Context

/// What comprehensibility is computed against for one learner, once per recompose:
/// the support tier (from the language's support table at the learner's level),
/// its coverage window shifted by the learner's difficulty tolerance τ, and the
/// level the band fallback uses.
nonisolated struct ComprehensionContext: Hashable, Sendable {
    /// The lexicon whose lemma ids this context can read.
    let languageCode: String
    /// The learner's level; nil on day one (no level yet: the beginner tier).
    let level: CEFRLevel?
    /// The subtitle support the item will be shown with.
    let support: SubtitleSupport
    /// The coverage window for `support`, already shifted by `tolerance`.
    let window: CoverageWindow
    /// The learner's difficulty tolerance τ, clamped to ±`Tuning.feedDifficultyToleranceMax`
    /// (positive = tolerates harder items). Learned by the session adaptation (FE-11).
    let tolerance: Double
    /// The core track's current band, when the server's pack order says so; nil = the
    /// snapshot's own (`VocabularySnapshot.coreBand`).
    let coreBandOverride: Int?

    /// The learner's band for `u_core`: the server's pack band when given, else the snapshot's.
    func coreBand(_ snapshot: VocabularySnapshot) -> Int { coreBandOverride ?? snapshot.coreBand }
}

// MARK: - Per-item result

/// Everything the engine knows about how comprehensible, and how useful for
/// vocabulary, one item is for this learner. Internal: for ranking, composing,
/// the "why" line and telemetry numbers (§2.12 allows coverage numbers per
/// impression); never displayed as a score.
nonisolated struct ItemComprehension: Hashable, Sendable {
    /// Estimated known-word coverage c (0…1), token-weighted; nil when the item has
    /// no usable lexical profile (then `fit` is the band fallback).
    let coverage: Double?
    /// f(c) on the support window (§2.4); with no profile, `feedNoLexFitDiscount` ×
    /// the band's level fit, or `feedUnknownLevelFit` when the band is unknown too.
    let fit: Double
    /// §2.4 class; nil without a profile.
    let coverageClass: CoverageClass?
    /// The 8 December zone; nil without a profile.
    let zone: ComprehensionZone?
    /// `u_new` (0…1): expected unknown lemma types at or below the frontier band, ÷ the cap.
    let newWords: Double
    /// `u_learning`: the item holds at least `feedLearningReinforceMinLemmas` lemmas being learned.
    let reinforcesLearning: Bool
    /// `u_core` (0…1): unproven lemmas of the core band in the item, ÷ the cap.
    let coreWords: Double
    /// The unproven core-band lemma ids found (for "Has 3 of the most common words you
    /// haven't proven yet"); most frequent in the item first.
    let unprovenCoreLemmaIds: [Int]
    /// The learning lemmas the item reinforces.
    let learningLemmaIds: [Int]
    /// Up to `feedStretchTargetsMax` path targets to highlight on a stretch item: likely
    /// unknown lemmas at the frontier, most frequent in the item first.
    let pathTargetLemmaIds: [Int]
    /// Learning(u,i) = f·(base + w_new·u_new) + w_reinforce·u_learning + w_core·u_core (§2.4).
    let learningValue: Double

    /// True when coverage came from a lexical profile (not the band fallback).
    var hasLexicalCoverage: Bool { coverage != nil }
}

// MARK: - Pre-teach and wins

/// A key word to teach before a clip (beginners, vocabulary plan §3.4). The form is
/// the clip's own surface form (from its form map): its meaning comes from the gloss
/// service at show time and its example is the clip's own line. Nothing is authored.
nonisolated struct PreTeachWord: Hashable, Sendable {
    let lemmaId: Int
    let band: Int
    /// The surface form the clip uses (lower-cased, as the form map has it).
    let form: String
}

/// Visible wins the vocabulary model may back (owner decision, 8 December 2026: wins
/// use only what the learner proved or did). Words proven in graded practice only;
/// never an estimate, never a coverage percentage.
nonisolated struct VocabularyWins: Hashable, Sendable {
    /// Words proven in graded practice (`VocabularyModel.isProven`) from `sinceDay` on.
    let provenWords: Int
    /// Every word proven so far, in this language.
    let provenWordsTotal: Int
    /// The first day counted (a `VocabularyDay` number).
    let sinceDay: Int
}

/// Whether the vocabulary part of a level-up holds (FE-18 consumes it). It only
/// ever opens on graded evidence: taps, watching, self-reports and assumed
/// knowledge never count (vocabulary plan §3.0, principle 3).
nonisolated enum VocabularyGateStatus: Hashable, Sendable {
    /// Not enough graded answers yet for a defensible estimate (the plan's "not yet measured").
    case notMeasured
    /// Measured, below the bar: about `known` of the `needed` lemmas.
    case notYet(known: Int, needed: Int)
    /// Measured and at or above `Tuning.vocabLevelGateShare` of the level's target.
    case passed(known: Int, needed: Int)

    var isPassed: Bool { if case .passed = self { return true } else { return false } }
    var isMeasured: Bool { if case .notMeasured = self { return false } else { return true } }
}
