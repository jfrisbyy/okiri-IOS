//
//  ComprehensibilityTests.swift
//  FluentFrenchIOSTests
//
//  FE-6: coverage math on fixtures, the f window's shape at its edges and under
//  tolerance shifts, the §2.4 coverage class and the 8 December comprehension
//  zones, the band fallback with no lexical profile, names in the title, u_new,
//  u_learning, u_core (only unproven lemmas of the current core band), the
//  learning value, the beginner pre-teach pick, and the feed's tap resolving a
//  lemma on the device. Language-keyed cases run under French and "xx".
//
//  Lexical profiles are synthetic ids, counts, bands and "w<n>" forms only.
//

import Foundation
import Testing
@testable import FluentFrenchIOS

@MainActor
struct ComprehensibilityTests {
    private let now = EngineFixtures.now

    /// A snapshot with exact per-band and per-lemma probabilities.
    private func snapshot(bands: [Double], tracked: [Int: Double] = [:], proven: Set<Int> = [],
                          learning: [Int] = []) -> VocabularySnapshot {
        VocabularySnapshot(languageCode: "fr", day: 0, level: .A2, bandKnown: bands, trackedKnown: tracked,
                           proven: proven, learningLemmaIds: learning)
    }

    private func lex(_ entries: [(id: Int, count: Int, band: Int)]) -> FeedLexProfile {
        FeedLexProfile(lemmaIds: entries.map(\.id), counts: entries.map(\.count), bands: entries.map(\.band),
                       forms: Dictionary(uniqueKeysWithValues: entries.map { ("w\($0.id)", $0.id) }), wps: nil, sps: nil)
    }

    private let eightBands: [Double] = [1, 0.9, 0.5, 0.2, 0.1, 0.05, 0.02, 0.01]

    // MARK: - Coverage

    @Test func coverageIsTheTokenWeightedExpectedKnownShare() throws {
        let snap = snapshot(bands: eightBands, tracked: [3: 0, 4: 1])
        // 6 tokens at band 1 (P 1), 2 at band 3 (P 0.5), 1 tracked unknown, 1 tracked known.
        let profile = lex([(1, 6, 1), (2, 2, 3), (3, 1, 2), (4, 1, 8)])
        let c = try #require(Comprehensibility.coverage(lex: profile, snapshot: snap))
        let expected: Double = (6.0 + 1.0 + 1.0) / 10.0   // band 1 ×6, band 3 at 0.5 ×2, tracked 0 and 1
        #expect(abs(c - expected) < 1e-12)
        #expect(Comprehensibility.coverage(lex: nil, snapshot: snap) == nil)
        let malformed = FeedLexProfile(lemmaIds: [1, 2], counts: [1], bands: [1, 1], forms: [:], wps: nil, sps: nil)
        #expect(Comprehensibility.coverage(lex: malformed, snapshot: snap) == nil, "a malformed profile falls back")
        let empty = FeedLexProfile(lemmaIds: [], counts: [], bands: [], forms: [:], wps: nil, sps: nil)
        #expect(Comprehensibility.coverage(lex: empty, snapshot: snap) == nil)
    }

    @Test func rareWordsInTheTitleCountAsKnownNames() throws {
        let snap = snapshot(bands: eightBands)
        let profile = lex([(1, 8, 1), (90, 2, 8)])
        let without = try #require(Comprehensibility.coverage(lex: profile, snapshot: snap))
        let with = try #require(Comprehensibility.coverage(lex: profile, snapshot: snap, title: "Sim — W90 and more"))
        #expect(with > without && abs(with - 1) < 1e-12)
        #expect(Comprehensibility.titleForms("a-b C1, d") == ["a", "b", "c1", "d"])
        // A common word in the title is not a name: its probability stands.
        #expect(Comprehensibility.nameLemmas(lex: profile, title: "w1") == [])
    }

    // MARK: - The window

    @Test func theFitWindowHasItsShapeAtTheEdges() {
        let w = Tuning.feedCoverageWindows[.target]!
        #expect(Comprehensibility.fit(coverage: w.zeroAt, window: w) == 0)
        #expect(Comprehensibility.fit(coverage: w.zeroAt - 0.1, window: w) == 0)
        #expect(abs(Comprehensibility.fit(coverage: (w.zeroAt + w.plateauLow) / 2, window: w) - 0.5) < 1e-9)
        #expect(Comprehensibility.fit(coverage: w.plateauLow, window: w) == 1)
        #expect(Comprehensibility.fit(coverage: w.plateauHigh, window: w) == 1)
        #expect(abs(Comprehensibility.fit(coverage: 1, window: w) - w.valueAtFullCoverage) < 1e-9)
        // Classes along the same line.
        #expect(Comprehensibility.coverageClass(coverage: 0.99, window: w) == .easy)
        #expect(Comprehensibility.coverageClass(coverage: w.plateauLow, window: w) == .comfort)
        #expect(Comprehensibility.coverageClass(coverage: w.zeroAt + 0.5 * (w.plateauLow - w.zeroAt), window: w) == .stretch)
        #expect(Comprehensibility.coverageClass(coverage: w.zeroAt + 0.1 * (w.plateauLow - w.zeroAt), window: w) == .ineligible)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func toleranceShiftsTheWindowAndTheZones(_ language: TargetLanguageConfig) {
        let base = Comprehensibility.context(config: language, level: .B1, support: .target)
        let tolerant = Comprehensibility.context(config: language, level: .B1, support: .target, tolerance: 0.05)
        let clamped = Comprehensibility.context(config: language, level: .B1, support: .target, tolerance: 0.5)
        #expect(abs(tolerant.window.plateauLow - (base.window.plateauLow - 0.05)) < 1e-12)
        #expect(clamped.tolerance == Tuning.feedDifficultyToleranceMax)
        let c = base.window.plateauLow - 0.03
        #expect(Comprehensibility.fit(coverage: c, window: base.window) < 1)
        #expect(Comprehensibility.fit(coverage: c, window: tolerant.window) == 1, "a tolerant learner is on the plateau")
        // Zones: comfort ≥ 95%, stretch 85–95%, harder below; τ moves both thresholds.
        #expect(Comprehensibility.zone(coverage: Tuning.feedZoneComfortCoverage) == .comfort)
        #expect(Comprehensibility.zone(coverage: Tuning.feedZoneComfortCoverage - 0.001) == .stretch)
        #expect(Comprehensibility.zone(coverage: Tuning.feedZoneStretchCoverage) == .stretch)
        #expect(Comprehensibility.zone(coverage: Tuning.feedZoneStretchCoverage - 0.001) == .harder)
        #expect(Comprehensibility.zone(coverage: Tuning.feedZoneComfortCoverage - 0.03, tolerance: 0.05) == .comfort)
        #expect(Comprehensibility.zone(coverage: Tuning.feedZoneStretchCoverage - 0.03, tolerance: -0.05) == .harder)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theSupportTierFollowsTheLanguagesTable(_ language: TargetLanguageConfig) {
        for level in [nil] + CEFRLevel.allCases.map(Optional.some) {
            let context = Comprehensibility.context(config: language, level: level)
            let expected = language.support(for: level)?.subtitles ?? .dual
            #expect(context.support == expected)
            #expect(context.window == Comprehensibility.window(for: expected, config: language))
        }
        #expect(Comprehensibility.context(config: language, level: nil).support == .dual, "day one: dual subtitles")
    }

    // MARK: - No profile

    @Test func withNoProfileTheBandDecides() {
        let snap = snapshot(bands: eightBands)
        let context = Comprehensibility.context(config: .french, level: .A2)
        let atLevel = Comprehensibility.assess(lex: nil, itemLevel: .A2, snapshot: snap, context: context)
        #expect(atLevel.coverage == nil && atLevel.zone == nil && atLevel.coverageClass == nil)
        #expect(abs(atLevel.fit - Tuning.feedNoLexFitDiscount) < 1e-12)
        let far = Comprehensibility.assess(lex: nil, itemLevel: .C1, snapshot: snap, context: context)
        #expect(far.fit < atLevel.fit)
        let unknown = Comprehensibility.assess(lex: nil, itemLevel: nil, snapshot: snap, context: context)
        #expect(unknown.fit == Tuning.feedUnknownLevelFit)
        #expect(!unknown.hasLexicalCoverage && unknown.newWords == 0 && unknown.coreWords == 0)
    }

    // MARK: - Vocabulary value

    @Test func uCoreCountsOnlyUnprovenWordsOfTheCoreBand() {
        // Bands 1–2 assumed known (P ≥ 0.8), so the frontier and core band is 3.
        let snap = snapshot(bands: [0.95, 0.85, 0.5, 0.2, 0.1, 0.05, 0.02, 0.01], proven: [31])
        #expect(snap.assumedKnownBand == 2 && snap.frontierBand == 3 && snap.coreBand == 3)
        let profile = lex([(10, 9, 1), (30, 1, 3), (31, 5, 3), (32, 4, 3), (40, 2, 4)])
        let core = Comprehensibility.coreWords(lex: profile, snapshot: snap, coreBand: snap.coreBand)
        #expect(core.lemmaIds == [32, 30], "unproven core-band lemmas, most used first; the proven one and other bands excluded")
        #expect(abs(core.value - 2.0 / Double(Tuning.feedCoreWordsCap)) < 1e-12)
        // The server's pack band overrides the device's.
        let context = Comprehensibility.context(config: .french, level: .A2, coreBand: 4)
        let assessed = Comprehensibility.assess(lex: profile, itemLevel: .A2, snapshot: snap, context: context)
        #expect(assessed.unprovenCoreLemmaIds == [40])
    }

    @Test func uNewAndReinforcementReadTheFrontierAndTheLearningSet() {
        let snap = snapshot(bands: [0.95, 0.85, 0.5, 0.2, 0.1, 0.05, 0.02, 0.01], learning: [50, 51])
        let profile = lex([(1, 9, 1), (50, 1, 3), (51, 1, 3), (52, 1, 3), (60, 1, 6)])
        // Expected unknown types at or below band 3: 0.05 + 0.5 × 3 (band 6 is beyond the frontier).
        #expect(abs(Comprehensibility.newWords(lex: profile, snapshot: snap) - (0.05 + 1.5) / Double(Tuning.feedNewWordsCap)) < 1e-12)
        #expect(Comprehensibility.learningHits(lex: profile, snapshot: snap) == [50, 51])
        let context = Comprehensibility.context(config: .french, level: .A2)
        let assessed = Comprehensibility.assess(lex: profile, itemLevel: .A2, snapshot: snap, context: context)
        #expect(assessed.reinforcesLearning)
        let expected = Comprehensibility.learningValue(fit: assessed.fit, newWords: assessed.newWords, reinforces: true,
                                                       coreWords: assessed.coreWords)
        #expect(abs(assessed.learningValue - expected) < 1e-12)
        #expect(abs(Comprehensibility.learningValue(fit: 1, newWords: 1, reinforces: true, coreWords: 1)
                    - (Tuning.feedLearningFitBase + Tuning.feedLearningNewWordsWeight + Tuning.feedLearningReinforceWeight + Tuning.feedCoreWordWeight)) < 1e-12)
    }

    @Test func aStretchItemNamesOneToThreePathTargets() throws {
        let snap = snapshot(bands: [1, 1, 0.3, 0.1, 0.05, 0.02, 0.01, 0.01])
        // 90% expected coverage: stretch.
        let profile = lex([(1, 80, 1), (2, 10, 2), (30, 4, 3), (31, 3, 3), (32, 2, 3), (33, 1, 3)])
        let context = Comprehensibility.context(config: .french, level: .B1)
        let assessed = Comprehensibility.assess(lex: profile, itemLevel: .B1, snapshot: snap, context: context)
        #expect(assessed.zone == .stretch)
        #expect(assessed.pathTargetLemmaIds == [30, 31, 32], "the most used likely-unknown frontier words, at most \(Tuning.feedStretchTargetsMax)")
        let comfort = Comprehensibility.assess(lex: lex([(1, 99, 1), (30, 1, 3)]), itemLevel: .B1, snapshot: snap, context: context)
        #expect(comfort.zone == .comfort && comfort.pathTargetLemmaIds.isEmpty)
    }

    // MARK: - Pre-teach

    @Test func beginnersGetUpToThreeKeyWordsWithTheClipsOwnForms() {
        let snap = snapshot(bands: [0.85, 0.3, 0.1, 0.05, 0.02, 0.01, 0.01, 0.01])
        var profile = lex([(1, 20, 1), (2, 5, 2), (3, 4, 2), (4, 3, 2), (5, 2, 2), (6, 9, 5)])
        // Two forms for lemma 2: the shorter one is shown.
        var forms = profile.forms
        forms["w2longer"] = 2
        profile = FeedLexProfile(lemmaIds: profile.lemmaIds, counts: profile.counts, bands: profile.bands, forms: forms, wps: nil, sps: nil)
        let words = Comprehensibility.preTeach(lex: profile, snapshot: snap, level: .A1)
        #expect(words.map(\.lemmaId) == [2, 3, 4], "likely unknown, at the frontier, most used first; band 5 is beyond it")
        #expect(words.first?.form == "w2")
        #expect(Comprehensibility.preTeach(lex: profile, snapshot: snap, level: nil).count == Tuning.preTeachWordsPerClip, "day one counts as a beginner")
        #expect(Comprehensibility.preTeach(lex: profile, snapshot: snap, level: .A2).isEmpty, "above \(Tuning.preTeachMaxLevel)")
        #expect(Comprehensibility.preTeach(lex: nil, snapshot: snap, level: .A1).isEmpty, "tolerant of a missing profile")
    }

    // MARK: - The whole path on a real model

    @Test(arguments: TargetLanguageConfig.testRuns)
    func gradedEvidenceMovesAnItemTowardComfort(_ language: TargetLanguageConfig) throws {
        var model = VocabularyModel()
        let profile = lex([(1, 30, 1), (2, 6, 3), (3, 4, 3)])
        let context = Comprehensibility.context(config: language, level: .A1)
        let before = Comprehensibility.assess(lex: profile, itemLevel: .A1, snapshot: model.snapshot(config: language, level: .A1, day: 0), context: context)
        for day in [0, 1] {
            for id in [2, 3] { model.record(.graded(lemmaId: id, band: 3, correct: true, kinds: [.recognition, .recall], day: day)) }
        }
        let after = Comprehensibility.assess(lex: profile, itemLevel: .A1, snapshot: model.snapshot(config: language, level: .A1, day: 1), context: context)
        #expect(try #require(after.coverage) > (try #require(before.coverage)))
        let provenSnapshot = model.snapshot(config: language, level: .A1, day: 1)
        #expect(provenSnapshot.knownProbability(lemmaId: 2, band: 3) == 1, "proven words count as known")
        // Taps pull a word's probability down.
        model.record(.tap(lemmaId: 1, band: 1, day: 2))
        let tapped = model.snapshot(config: language, level: .A1, day: 2)
        #expect(tapped.knownProbability(lemmaId: 1, band: 1) < model.snapshot(config: language, level: .A1, day: 2).bandKnown[0])
        #expect(tapped.learningLemmaIds == [1])
    }

    // MARK: - The feed's tap

    @Test func aTapResolvesTheLemmaOnTheDeviceAndRecordsUnknownEvidence() {
        let store = EngineFixtures.store()
        let sources = FeedSources(fetch: { _ in FeedSourceBatch() }, transcript: { _ in .noCaptions })
        let model = FeedModel(store: store, sources: sources, seed: 1)
        let item = FeedItem(id: "yt:s0000000001", kind: .clip, topic: .sports, level: .A2, title: "sim-title",
                            source: FeedSource(creator: "sim-creator", platform: .youtube, url: nil))
        let profile = lex([(101, 3, 2), (102, 1, 4)])
        #expect(model.lookedUpWord(form: " W102, ", on: item, lex: profile, atSeconds: 4, now: now) == 102)
        #expect(store.vocabularyModel.record(for: 102)?.observations.last?.known == false)
        #expect(store.vocabularyModel.record(for: 102)?.band == 4)
        #expect(model.lookedUpWord(form: "nope", on: item, lex: profile, atSeconds: 5, now: now) == nil)
        #expect(model.lookedUpWord(form: "w101", on: item, lex: nil, atSeconds: 5, now: now) == nil, "no profile, no lemma")
        #expect(store.vocabularyModel.trackedCount == 1)
    }
}
