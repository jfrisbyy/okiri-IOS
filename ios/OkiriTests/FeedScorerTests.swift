//
//  FeedScorerTests.swift
//  OkiriTests
//
//  FE-10: the value-model scorer (build plan FE-10 "Tests"): property tests over
//  seeded random items, for French and the synthetic language "xx". Items carry
//  opaque lemma ids and bands only; titles are tokens. No target-language text.
//

import Foundation
import Testing
@testable import Okiri

/// A taste stand-in that answers one fixed score (FE-9's `TasteScoring`).
nonisolated struct FixedTaste: TasteScoring {
    var fixed = TasteScore()
    var difficultyTolerance: Double = 0
    var music: TasteMusicProfile = .none
    var session: TasteSessionState = .fresh
    func score(_ item: TasteItemFeatures) -> TasteScore { fixed }
    func hasLowEvidence(domain: Int) -> Bool { false }
    func domainSamples<G: RandomNumberGenerator>(using rng: inout G) -> [Int: Double] { [:] }

    static func combined(_ a: Double, creator: Double = 0, near: Bool = false) -> FixedTaste {
        var s = TasteScore()
        s.combined = a
        s.longTerm = a
        s.creator = creator
        s.nearBlocked = near
        return FixedTaste(fixed: s)
    }
}

@MainActor
struct FeedScorerTests {
    private let now = EngineFixtures.now

    // MARK: Fixtures

    /// A snapshot where band 1 is known and band 8 is not (P = 1 and 0).
    private func snapshot(_ language: TargetLanguageConfig, learning: [Int] = []) -> VocabularySnapshot {
        VocabularySnapshot(languageCode: language.code, day: 0, level: .A2,
                           bandKnown: [1, 0.9, 0.5, 0.2, 0.1, 0.05, 0.02, 0], trackedKnown: [:], proven: [],
                           learningLemmaIds: learning)
    }

    /// A profile with `known` known tokens (band 1) and `unknown` unknown ones (band 7),
    /// over distinct lemma ids from `base`.
    private func lex(known: Int, unknown: Int, base: Int = 1, extraIds: [Int] = []) -> FeedLexProfile {
        var ids: [Int] = [], counts: [Int] = [], bands: [Int] = []
        if known > 0 { ids.append(base); counts.append(known); bands.append(1) }
        if unknown > 0 { ids.append(base + 1); counts.append(unknown); bands.append(7) }
        for id in extraIds { ids.append(id); counts.append(1); bands.append(1) }
        var forms: [String: Int] = [:]
        for id in ids { forms["w\(id)"] = id }
        return FeedLexProfile(lemmaIds: ids, counts: counts, bands: bands, forms: forms, wps: nil, sps: nil)
    }

    private func item(_ id: String, kind: FeedKind = .short, lex: FeedLexProfile? = nil, priors: FeedItemPriors? = nil,
                      published: Date? = nil, level: CEFRLevel? = nil, topic: FeedTopic = .sports,
                      creator: String? = nil) -> FeedItem {
        var item = FeedItem(id: id, kind: kind, topic: topic, level: level, title: "t-\(id)",
                            source: FeedSource(creator: creator ?? "c-\(id)", platform: kind == .news ? .news : .youtube, url: nil),
                            publishedAt: published)
        if kind.isVideo {
            item.video = FeedVideo(videoId: String((id + "___________").prefix(11)), durationSeconds: 60,
                                   isShort: kind == .short, thumbnailUrl: "", isTargetLanguageAudio: true,
                                   requiresTargetTranscript: false)
        }
        item.lex = lex
        item.priors = priors
        item.origin = FeedOrigin(source: "interest", score: 0.5, propensity: 0.3)
        return item
    }

    private func priors(complete: Double = 0.4, share: Double = 0.01, n: Int = 1_000) -> FeedItemPriors {
        FeedItemPriors(complete: complete, like: 0.05, save: 0.02, share: share, fastSkip: 0.3, notInterested: 0.01, n: n)
    }

    private func scorer(_ language: TargetLanguageConfig, taste: (any TasteScoring)? = FixedTaste(),
                        config: RankerConfig = .tuning, learning: [Int] = [], level: CEFRLevel = .A2) -> FeedScorer {
        let context = FeedRankContext(level: level, taste: FeedTaste(), now: now, watchingUnlocked: true, language: language)
        let inputs = FeedScoringInputs(taste: taste, vocabulary: snapshot(language, learning: learning),
                                       comprehension: Comprehensibility.context(config: language, level: level),
                                       config: config)
        return FeedScorer(context: context, inputs: inputs)
    }

    // MARK: Properties

    @Test func aLateProfileReplacesTheCachedLevelFallbackOnlyWithinItsTarget() {
        let french = TargetLanguageConfig.french
        let spanish = TargetLanguageConfig.synthetic("es", capabilities: [.lexicon])
        let cache = FeedComprehensionCache()
        var inputs = FeedScoringInputs(vocabulary: snapshot(french))
        inputs.comprehensionCache = cache
        let frenchContext = FeedRankContext(level: .A2, taste: FeedTaste(), now: now, watchingUnlocked: true, language: french)
        let spanishContext = FeedRankContext(level: .A2, taste: FeedTaste(), now: now, watchingUnlocked: true, language: spanish)
        let bare = item("shared-id", level: .A2)
        let fallback = FeedScorer(context: frenchContext, inputs: inputs).value(bare).comprehension
        #expect(fallback.coverage == nil && fallback.fit == Tuning.feedNoLexFitDiscount)

        let profile = lex(known: 86, unknown: 14)
        inputs.profiles[bare.id] = profile
        let withProfile = FeedScorer(context: frenchContext, inputs: inputs).value(bare).comprehension
        #expect(withProfile.coverage != nil)

        let spanishPrior = VocabularySnapshot.prior(config: spanish, level: .A2)
        let expected = Comprehensibility.coverage(lex: profile, snapshot: spanishPrior, title: bare.title)
        let spanishValue = FeedScorer(context: spanishContext, inputs: inputs).value(bare).comprehension
        #expect(spanishValue.coverage == expected)
        #expect(spanishValue.coverage != withProfile.coverage)

        inputs.profiles = [:]
        #expect(FeedScorer(context: frenchContext, inputs: inputs).value(bare).comprehension == fallback)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func valueRisesWithTasteAndWithTheServersPriors(_ language: TargetLanguageConfig) {
        var rng = SeededGenerator(seed: 10)
        for n in 0..<60 {
            let known = 80 + Int(rng.uniform() * 20)
            let base = item("v\(n)", lex: lex(known: known, unknown: 100 - known), priors: priors())
            let a = rng.uniform() * 1.6 - 0.8
            let low = scorer(language, taste: FixedTaste.combined(a)).value(base).total
            let high = scorer(language, taste: FixedTaste.combined(a + 0.2)).value(base).total
            #expect(high > low, "monotonic in taste")
            let p = 0.1 + rng.uniform() * 0.6
            var better = base
            better.priors = priors(complete: p + 0.1)
            var worse = base
            worse.priors = priors(complete: p)
            #expect(scorer(language).value(better).total > scorer(language).value(worse).total, "monotonic in prior completion")
            var shared = base
            shared.priors = priors(share: 0.05)
            #expect(scorer(language).value(shared).total > scorer(language).value(base).total, "monotonic in the share prior")
        }
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func valuePeaksInsideTheComfortPlateau(_ language: TargetLanguageConfig) {
        let s = scorer(language)
        let window = s.comprehension.window
        func v(_ coverage: Double) -> Double {
            let known = Int((coverage * 1_000).rounded())
            return s.value(item("c", lex: lex(known: known, unknown: 1_000 - known), priors: priors())).total
        }
        let inside = v((window.plateauLow + window.plateauHigh) / 2)
        #expect(inside > v(window.plateauLow - 0.05), "falls below the plateau")
        #expect(inside > v(window.zeroAt), "and at the floor")
        #expect(inside > v(1.0), "falls above the plateau too")
        #expect(abs(v(window.plateauLow) - v(window.plateauHigh)) < 0.15, "flat on the plateau (only new words differ)")
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func nearANotInterestedCostsMoreThanASkipGains(_ language: TargetLanguageConfig) {
        let base = item("n", lex: lex(known: 92, unknown: 8), priors: priors())
        let plain = scorer(language, taste: FixedTaste.combined(0.3)).value(base).total
        let near = scorer(language, taste: FixedTaste.combined(0.3, near: true)).value(base).total
        let skipped = scorer(language, taste: FixedTaste.combined(0.3, creator: Tuning.feedCreatorDeltaSkip)).value(base).total
        #expect(plain - near > abs(plain - skipped), "a near 'not interested' outweighs one skip's creator signal")
        #expect(near < plain)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func anIncomprehensibleItemHasNoLearningValue(_ language: TargetLanguageConfig) {
        // Every unknown token in band 7, plus learning lemmas: f = 0 and still no learning value.
        let learning = [500, 501, 502]
        let lost = item("z", lex: lex(known: 0, unknown: 100, base: 400, extraIds: learning), priors: priors())
        let value = scorer(language, learning: learning).value(lost)
        #expect(value.comprehension.fit == 0)
        #expect(value.term(.learning) == 0 && value.term(.reinforcement) == 0 && value.term(.coreWords) == 0)
        let clear = item("y", lex: lex(known: 90, unknown: 10, extraIds: learning), priors: priors())
        #expect(scorer(language, learning: learning).value(clear).term(.learning) > 0)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theReasonIsTheLargestTerm(_ language: TargetLanguageConfig) {
        // Strong taste: the topic wins.
        let liked = scorer(language, taste: FixedTaste.combined(0.9)).value(item("t", lex: lex(known: 92, unknown: 8), priors: priors()))
        #expect(liked.reason == .topic(.sports))
        // No taste, a fresh news story: freshness wins.
        let story = scorer(language, taste: FixedTaste.combined(0)).value(item("f", kind: .news, lex: lex(known: 92, unknown: 8),
                                                                                priors: priors(), published: now))
        #expect(story.reason == .fresh)
        // Words being learned and nothing else: reinforcement wins.
        let learning = [700, 701, 702]
        let reinforce = item("r", lex: lex(known: 92, unknown: 8, extraIds: learning), priors: priors(), topic: .learning)
        let r = scorer(language, taste: FixedTaste.combined(0), learning: learning).value(reinforce)
        #expect(r.reason == .wordsYoureLearning)
        // An exploration slot always says so.
        #expect(scorer(language).value(item("x", lex: lex(known: 92, unknown: 8)), explorationSlot: true).reason == .exploring)
        // Each reason's line is plain English UI copy.
        for reason in [FeedReason.adjacent(.sports), .easyWin, .wordsYoureLearning, .coreWords(3), .trendingAtLevel(.A2),
                       .newsPreference(.intl), .newsPreference(.country), .newsPreference(.interests)] {
            #expect(!reason.line(language: language, kind: .short).isEmpty)
        }
    }

    @Test func theServersOverrideIsValidatedAndClamped() throws {
        let json = #"{"version": 7, "weightLearning": 99, "betaFit": -3, "weightShare": "x", "sourceBias": {"trending": 9, "nope": 1}, "unknown": 1}"#
        #expect(RankerConfigOverride.decode(Data(json.utf8)) == nil, "a malformed field refuses the whole override")
        let ok = #"{"version": 7, "weightLearning": 99, "betaFit": -3, "sourceBias": {"trending": 9, "nope": 1}, "unknown": 1}"#
        let override = try #require(RankerConfigOverride.decode(Data(ok.utf8)))
        let config = override.applied()
        #expect(config.version == 7)
        #expect(config.weightLearning == Tuning.feedValueOverrideRange.upperBound)
        #expect(config.betaFit == Tuning.feedValueBetaOverrideRange.lowerBound)
        #expect(config.sourceBias["trending"] == Tuning.feedValueSourceBiasRange.upperBound)
        #expect(config.sourceBias["nope"] == nil, "unknown sources are dropped")
        #expect(config.weightComplete == RankerConfig.tuning.weightComplete, "absent fields keep the default")
        #expect(RankerConfigOverride(weightFresh: .nan).applied().weightFresh == RankerConfig.tuning.weightFresh)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func withNoLearningWeightTheValueIsEngagement(_ language: TargetLanguageConfig) {
        var config = RankerConfig.tuning
        config.weightLearning = 0
        var rng = SeededGenerator(seed: 4)
        for n in 0..<30 {
            let known = Int(rng.uniform() * 100)
            let v = scorer(language, config: config).value(item("e\(n)", lex: lex(known: known, unknown: 100 - known),
                                                                priors: priors(complete: 0.2 + rng.uniform() * 0.5)))
            #expect(v.term(.learning) == 0)
            #expect(abs(v.total - v.term(.engagement) - v.term(.freshness) - v.term(.load)) < 1e-12)
            config.weightFresh = 0
            config.weightLoad = 0
            let bare = scorer(language, config: config).value(item("e\(n)", lex: lex(known: known, unknown: 100 - known),
                                                                   priors: priors()))
            #expect(abs(bare.total - bare.term(.engagement)) < 1e-12, "w_L = w_f = w_load = 0: engagement only")
            config = RankerConfig.tuning
            config.weightLearning = 0
        }
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func manyUnknownWordTypesMakeAHardCard(_ language: TargetLanguageConfig) {
        // The same token coverage (90%), spread over 2 unknown word types or over 30.
        let few = lex(known: 270, unknown: 30)
        var ids = [1], counts = [270], bands = [1]
        for k in 0..<30 { ids.append(100 + k); counts.append(1); bands.append(7) }
        var forms: [String: Int] = [:]
        for id in ids { forms["w\(id)"] = id }
        let many = FeedLexProfile(lemmaIds: ids, counts: counts, bands: bands, forms: forms, wps: nil, sps: nil)
        let s = scorer(language)
        let easy = s.value(item("few", lex: few, priors: priors()))
        let hard = s.value(item("many", lex: many, priors: priors()))
        #expect(abs((easy.comprehension.coverage ?? 0) - (hard.comprehension.coverage ?? 1)) < 1e-9)
        #expect(hard.predictions.hard > easy.predictions.hard)
        #expect(hard.total < easy.total, "the load term prefers fewer unknown words at the same coverage")
        let perType = 1 - snapshot(language).knownProbability(lemmaId: 100, band: 7)
        #expect(abs(FeedScorer.expectedUnknownTypes(lex: many, snapshot: snapshot(language), title: nil) - 30 * perType) < 1e-9)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func thinServerEvidenceShrinksTowardTheDevicePrior(_ language: TargetLanguageConfig) {
        let device = FeedScorer.defaultPriors(.short)
        let thin = FeedScorer.priors(for: item("p", priors: priors(complete: 0.9, n: 1)))
        let thick = FeedScorer.priors(for: item("q", priors: priors(complete: 0.9, n: 10_000)))
        #expect(abs(thin.complete - device.complete) < abs(thick.complete - device.complete))
        #expect(thick.complete > 0.85)
        #expect(FeedScorer.priors(for: item("r")) == device)
    }

    @Test func freshnessFollowsTheKind() {
        let half = Tuning.feedNewsFreshHalfLifeHours * 3_600
        let story = item("n", kind: .news, published: now.addingTimeInterval(-half))
        #expect(abs(FeedScorer.freshness(story, now: now) - 0.5) < 1e-9, "news halves per half-life")
        let video = item("v", published: now.addingTimeInterval(-Tuning.feedVideoFreshHorizonDays * 86_400 / 2))
        #expect(abs(FeedScorer.freshness(video, now: now) - 0.5) < 1e-9, "videos fall linearly")
        #expect(FeedScorer.freshness(item("u"), now: now) == Tuning.feedUnknownFreshness)
    }

    // MARK: Composition

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theComposerRanksByValueAndHoldsBackWhatCannotBeFollowed(_ language: TargetLanguageConfig) {
        // 8 followable items with rising coverage and 8 the learner cannot follow.
        var candidates: [FeedItem] = []
        for n in 0..<8 {
            let clear = item("ok\(n)", lex: lex(known: 90 + n, unknown: 10 - n, base: 10 * n + 1), priors: priors(),
                             creator: "ok\(n)")
            let lost = item("no\(n)", lex: lex(known: 20, unknown: 80, base: 1_000 + 10 * n), priors: priors(complete: 0.9),
                            creator: "no\(n)")
            candidates += [clear, lost]
        }
        var context = FeedRankContext(level: .A2, taste: FeedTaste(), now: now, watchingUnlocked: true, language: language)
        context.scoring = FeedScoringInputs(taste: FixedTaste(), vocabulary: snapshot(language),
                                            comprehension: Comprehensibility.context(config: language, level: .A2))
        var ranker = FeedRanker(seed: 3)
        let page = ranker.compose(candidates: candidates, quickChecks: [], speakPrompts: [], context: context, maxContent: 6)
        let shown = page.items.filter { $0.kind.isContent }
        #expect(shown.count == 6)
        #expect(shown.allSatisfy { $0.id.hasPrefix("ok") }, "what the learner cannot follow waits")
        // With only lost items, the page still fills to the minimum.
        var lostRanker = FeedRanker(seed: 3)
        let lostPage = lostRanker.compose(candidates: candidates.filter { $0.id.hasPrefix("no") }, quickChecks: [],
                                          speakPrompts: [], context: context, maxContent: 6)
        #expect(lostPage.items.filter { $0.kind.isContent }.count == min(6, Tuning.feedMinimumContentCards))
        // "Stretch me" lets them in.
        var stretching = context
        stretching.taste.stretch = true
        var stretchRanker = FeedRanker(seed: 3)
        let stretchPage = stretchRanker.compose(candidates: candidates, quickChecks: [], speakPrompts: [],
                                                context: stretching, maxContent: 16)
        #expect(stretchPage.items.contains { $0.id.hasPrefix("no") })
    }

    @Test func theExplorationRollIsGone() {
        // Twelve strong and twelve weak candidates: under any seed the page is the strong
        // ones (the old 15% roll's +0.6 bonus let weak ones in), and nothing says "Something new".
        var candidates: [FeedItem] = []
        for n in 0..<24 {
            let strong = n % 2 == 0
            candidates.append(item("s\(n)", lex: lex(known: 92, unknown: 8, base: 10 * n + 1),
                                   priors: priors(complete: strong ? 0.7 : 0.03), creator: "s\(n)"))
        }
        var context = FeedRankContext(level: .A2, taste: FeedTaste(), now: now, watchingUnlocked: true, language: .french)
        context.scoring = FeedScoringInputs(taste: FixedTaste(), vocabulary: snapshot(.french),
                                            comprehension: Comprehensibility.context(config: .french, level: .A2))
        for seed in 0..<12 {
            var ranker = FeedRanker(seed: UInt64(seed))
            let page = ranker.compose(candidates: candidates, quickChecks: [], speakPrompts: [], context: context, maxContent: 12)
            let ids = page.items.filter { $0.kind.isContent }.map(\.id)
            #expect(ids.count == 12)
            #expect(ids.allSatisfy { Int($0.dropFirst())! % 2 == 0 }, "seed \(seed): \(ids)")
            #expect(!page.items.contains { $0.why == FeedReason.exploring.line(language: .french, kind: $0.kind) })
        }
    }

    /// Engine audit C9: a negative τ tightens the zone thresholds on the target-only tier.
    @Test func negativeToleranceTightensTargetTierZones() {
        let language = TargetLanguageConfig.french
        let neutral = Comprehensibility.context(config: language, level: .A2, support: .target, tolerance: 0)
        let careful = Comprehensibility.context(config: language, level: .A2, support: .target, tolerance: -0.05)
        let generous = Comprehensibility.context(config: language, level: .A2, support: .target, tolerance: 0.05)
        #expect(FeedScorer.zone(coverage: 0.96, context: neutral, language: language) == .comfort)
        #expect(FeedScorer.zone(coverage: 0.96, context: careful, language: language) == .stretch)
        #expect(FeedScorer.zone(coverage: 0.90, context: careful, language: language) == .stretch)
        #expect(FeedScorer.zone(coverage: 0.89, context: careful, language: language) == .harder)
        #expect(FeedScorer.zone(coverage: 0.91, context: generous, language: language) == .comfort)
        // The dual tier keeps its positive support shift whatever τ is.
        let dual = Comprehensibility.context(config: language, level: .A2, support: .dual, tolerance: 0)
        let dualCareful = Comprehensibility.context(config: language, level: .A2, support: .dual, tolerance: -0.05)
        #expect(FeedScorer.zone(coverage: 0.84, context: dual, language: language) == .comfort)
        #expect(FeedScorer.zone(coverage: 0.84, context: dualCareful, language: language) == .stretch)
        #expect(FeedScorer.zone(coverage: 0.88, context: dualCareful, language: language) == .comfort)
    }
}
