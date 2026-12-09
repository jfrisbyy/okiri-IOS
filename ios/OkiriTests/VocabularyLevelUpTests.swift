//
//  VocabularyLevelUpTests.swift
//  OkiriTests
//
//  FE-18, vocabulary in level-up (build plan FE-18; owner, 7 December 2026,
//  evening): a band also needs `vocabLevelGateShare` of its word target proven in
//  graded practice (FE-6: graded on two days, recognition and recall) or estimated
//  known from graded evidence. The gate never opens on ungraded evidence; an
//  unreliable estimate never blocks ("not yet measured"); a feed-only path can
//  satisfy it; the level never drops; it is off until `levelUpVocabularyEnabled`.
//  Every language-keyed test runs for French and the synthetic "xx".
//

import Foundation
import Testing
@testable import Okiri

/// A language whose A1 word target is tiny, so a handful of proven words can pass it. Band 1 ends AT the
/// target (engine audit B16: a band straddling the target is prorated), so its proven words count whole.
private func smallTarget(_ base: TargetLanguageConfig, a1: Int = 10) -> TargetLanguageConfig {
    TargetLanguageConfig(
        code: base.code, displayName: base.displayName, allowedVarieties: base.allowedVarieties, regionCode: base.regionCode,
        relevanceLanguage: base.relevanceLanguage, regionName: base.regionName, chartCategoryIds: base.chartCategoryIds,
        shortsQueries: base.shortsQueries, newsCategories: base.newsCategories, newsQueries: base.newsQueries,
        newsApiLanguage: base.newsApiLanguage, asrLocale: base.asrLocale, ttsLocale: base.ttsLocale,
        tokenizerId: base.tokenizerId, bandEdges: [a1] + base.bandEdges.dropFirst(), vocabularyTargets: [.A1: a1, .A2: a1 * 2],
        supportByLevel: base.supportByLevel, coverageWindows: base.coverageWindows, capabilities: base.capabilities)
}

@MainActor
struct VocabularyLevelUpTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day

    // MARK: - Pure

    @Test func provenWordsCountWhenTheirBandStartsInsideTheTarget() {
        let edges = [500, 1_000, 2_000]
        #expect(LevelProgress.provenWithin(target: 1_000, provenPerBand: [7, 5, 3, 0, 0, 0, 0, 0], bandEdges: edges) == 12)
        #expect(LevelProgress.provenWithin(target: 400, provenPerBand: [7, 5, 3, 0, 0, 0, 0, 0], bandEdges: edges) == 5)
        #expect(LevelProgress.provenWithin(target: 1_001, provenPerBand: [7, 5, 3, 0, 0, 0, 0, 0], bandEdges: edges) == 12)
        #expect(LevelProgress.provenWithin(target: 0, provenPerBand: [7], bandEdges: edges) == 0)
    }

    /// Engine audit B16: the band that straddles the target counts only its share at or below it.
    @Test func straddlingBandIsProratedByRank() {
        let edges = [500, 1_000, 2_000]
        let proven = [0, 0, 10, 4, 0, 0, 0, 0]
        #expect(LevelProgress.provenWithin(target: 1_500, provenPerBand: proven, bandEdges: edges) == 5)
        #expect(LevelProgress.provenWithin(target: 2_000, provenPerBand: proven, bandEdges: edges) == 10)
        #expect(LevelProgress.provenWithin(target: 1_000, provenPerBand: proven, bandEdges: edges) == 0)
        #expect(LevelProgress.provenWithin(target: 5_000, provenPerBand: proven, bandEdges: edges) == 14)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func gradedProofOnTwoDaysPassesAndNothingUngradedEverOpensTheGate(_ base: TargetLanguageConfig) {
        let config = smallTarget(base)
        let prior = VocabularyPrior.make(config: config, level: .A1)
        var model = VocabularyModel()
        #expect(LevelProgress.vocabularyStatus(model: model, level: .A1, config: config, prior: prior) == .notMeasured)
        // Taps and self-reports, however many, never prove a word or open the gate.
        for lemma in 1...40 {
            model.record(.tap(lemmaId: lemma, band: 1, day: 0))
            model.record(.selfReport(lemmaId: lemma, band: 1, knewIt: true, day: 1))
        }
        #expect(LevelProgress.vocabularyStatus(model: model, level: .A1, config: config, prior: prior) == .notMeasured)
        // Recognition on day 2, recall on day 3 (a pack, then a review): proven, and the gate opens.
        for lemma in 1...8 {
            model.record(.graded(lemmaId: lemma, band: 1, correct: true, kinds: [.recognition], day: 2))
            #expect(!model.isProven(lemma))
            model.record(.graded(lemmaId: lemma, band: 1, correct: true, kinds: [.recall], day: 3))
        }
        let needed = Int((Tuning.vocabLevelGateShare * 10).rounded(.up))
        #expect(LevelProgress.vocabularyStatus(model: model, level: .A1, config: config, prior: prior) == .passed(known: 8, needed: needed))
        // One graded day only is never proof.
        var oneDay = VocabularyModel()
        for lemma in 1...8 { oneDay.record(.graded(lemmaId: lemma, band: 1, correct: true, kinds: [.recognition, .recall], day: 2)) }
        #expect(!LevelProgress.vocabularyStatus(model: oneDay, level: .A1, config: config, prior: prior).isPassed)
    }

    @Test func notYetBlocksButNotMeasuredSwitchedOffAndHeldBandsNeverDo() {
        #expect(!LevelProgress.vocabularyHolds(.notYet(known: 1, needed: 8), level: .A1, heldThrough: nil))
        #expect(LevelProgress.vocabularyHolds(.notMeasured, level: .A1, heldThrough: nil), "an unreliable estimate never blocks")
        #expect(LevelProgress.vocabularyHolds(nil, level: .A1, heldThrough: nil), "switched off")
        #expect(LevelProgress.vocabularyHolds(.passed(known: 8, needed: 8), level: .A1, heldThrough: nil))
        #expect(LevelProgress.vocabularyHolds(.notYet(known: 1, needed: 8), level: .A1, heldThrough: .A2), "a passed band stays passed")
        #expect(!LevelProgress.vocabularyHolds(.notYet(known: 1, needed: 8), level: .A2, heldThrough: .A2))
        let authored: [CEFRLevel: Set<String>] = [.A1: ["a"], .A2: ["b"]]
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: ["a", "b"]) == .B1)
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: ["a", "b"],
                                             vocabularyHeld: { $0 != .A2 }) == .A2, "the words stop the climb at A2")
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: ["a", "b"],
                                             vocabularyHeld: { $0 != .A1 }) == .A1)
    }

    // MARK: - Store

    private func store() -> AppStore {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: ["present-er-verbs", "everyday-vocab"], itemsEach: 4)
        s.gaps = s.foundationContent(now)
        return s
    }

    /// Graded typed answers on `perBand` lemmas in each of bands 1 and 2 (the French A1 target's bands).
    private func answerWords(_ s: AppStore, correct: Bool, perBand: Int = 30, at when: Date) {
        for band in 1...2 {
            for i in 0..<perBand {
                s.recordVocabularyAnswer(lemmaId: band * 1_000 + i, band: band, correct: correct, format: .translation, now: when)
            }
        }
    }

    @Test func switchedOffByDefaultTheWordsNeverHoldALevelBack() {
        let s = store()
        #expect(!Tuning.levelUpVocabularyEnabled, "off until the estimate is calibrated")
        answerWords(s, correct: false, at: now)
        EngineFixtures.prove(s, "present-er-verbs", from: now)
        EngineFixtures.prove(s, "everyday-vocab", from: now)
        #expect(s.certifiedLevel == .A2 && s.levelProgress.vocabulary == nil)
    }

    @Test func anUnmeasuredEstimateNeverBlocksALevelUp() {
        let s = store()
        s.levelUpVocabularyOverride = true
        EngineFixtures.prove(s, "present-er-verbs", from: now)
        EngineFixtures.prove(s, "everyday-vocab", from: now)
        #expect(s.vocabularyLevelStatus(for: .A1) == .notMeasured)
        #expect(s.certifiedLevel == .A2 && s.pendingLevelUp?.to == .A2, "not yet measured: the concepts decide")
    }

    @Test func measuredWordsBelowTheBarHoldTheLevelUntilGradedPracticeClearsItAndItNeverDrops() throws {
        let s = store()
        s.levelUpVocabularyOverride = true
        answerWords(s, correct: false, at: now)
        guard case .notYet = try #require(s.vocabularyLevelStatus(for: .A1)) else {
            Issue.record("graded misses across the target's bands measure the words as not yet known")
            return
        }
        EngineFixtures.prove(s, "present-er-verbs", from: now)
        EngineFixtures.prove(s, "everyday-vocab", from: now)
        #expect(s.levelProgress.total > 0 && s.levelProgress.remaining == 0, "every A1 skill is mastered")
        #expect(s.certifiedLevel == .A1 && s.pendingLevelUp == nil, "but not enough of the level's words")
        #expect(s.levelProgress.vocabulary?.isMeasured == true)
        // Graded practice on two days (any path: packs, reviews, the feed) brings the words over the bar.
        answerWords(s, correct: true, at: now.addingTimeInterval(2 * day))
        answerWords(s, correct: true, at: now.addingTimeInterval(3 * day))
        #expect(s.vocabularyLevelStatus(for: .A1)?.isPassed == true)
        #expect(s.certifiedLevel == .A2)
        let event = try #require(s.pendingLevelUp)
        #expect(event.from == .A1 && event.to == .A2, "the words' level-up is celebrated once, like a concept's")
        s.acknowledgeLevelUp()
        // The words slip (two graded misses in a row each): the level never drops.
        answerWords(s, correct: false, at: now.addingTimeInterval(4 * day))
        answerWords(s, correct: false, at: now.addingTimeInterval(5 * day))
        #expect(s.vocabularyLevelStatus(for: .A1)?.isPassed == false)
        #expect(s.certifiedLevel == .A2 && s.pendingLevelUp == nil, "the displayed level never drops")
        #expect(s.vocabularyLevelHold == .A2)
    }

    @Test func aResetClearsTheHold() {
        let s = store()
        s.levelUpVocabularyOverride = true
        EngineFixtures.prove(s, "present-er-verbs", from: now)
        EngineFixtures.prove(s, "everyday-vocab", from: now)
        answerWords(s, correct: true, perBand: 1, at: now)
        #expect(s.vocabularyLevelHold == .A2)
        s.clearForSignOut()
        #expect(s.vocabularyLevelHold == nil)
    }
}
