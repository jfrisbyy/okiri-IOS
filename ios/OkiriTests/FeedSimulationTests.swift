//
//  FeedSimulationTests.swift
//  OkiriTests
//
//  FE-1: the offline simulation and evaluation harness (build plan §3, FE-1).
//  The REAL engine (`FeedModel` → `FeedRanker`, `FeedPractice`, `FeedProving`,
//  `MasteryRule`, the store's evidence API) runs day by day against ten synthetic
//  learners (FeedSim/SyntheticViewer.swift) and a synthetic catalogue
//  (FeedSim/SyntheticCatalogue.swift), served by a stub candidate source
//  (FeedSim/SimCandidateSource.swift), under French and the synthetic second
//  language "xx".
//
//   • The fast suite (`FeedSimulationFast`) runs on every harness run: 3 sim days
//     × 40 cards per archetype and language, then evaluates every beta gate.
//   • The long suite (`FeedSimulationLong`, 60 sim days) runs only when asked:
//     `ios/tools/linuxbuild/run.sh --filter FeedSimulationLong`. FE-6 to FE-15
//     run it before they merge.
//
//  Gates. Thresholds live HERE, not in `Tuning`: they are test thresholds. A gate
//  today's engine cannot meet carries `expectedToFailUntil: "FE-n"` — the package
//  that should make it reachable. Such a gate is evaluated and REPORTED, never
//  asserted, so the harness stays green; when one starts passing the report says
//  "UNEXPECTED PASS — remove the marker", and the package that made it pass
//  removes its marker (which turns the gate into an assertion). Gates without a
//  marker are asserted.
//
//  No target-language text: the catalogue is ids and numbers; wrong answers are
//  a token.
//

import Foundation
import Testing
@testable import Okiri

// MARK: - Gates

/// One beta gate: what it demands, which package should make it reachable (nil =
/// it holds today and is asserted), and today's verdict.
struct SimGate {
    let id: String
    let text: String
    let expectedToFailUntil: String?
    let passed: Bool
    let detail: String
    /// Measured and reported here but asserted elsewhere (a timing budget that
    /// only means something in a release build).
    var reportOnly: String? = nil

    /// Asserted by this suite.
    var isAsserted: Bool { expectedToFailUntil == nil && reportOnly == nil }

    var status: String {
        if let reportOnly { return "REPORT \(passed ? "within" : "over") budget; \(reportOnly)" }
        switch (expectedToFailUntil, passed) {
        case (nil, true): return "PASS"
        case (nil, false): return "FAIL"
        case (let marker?, false): return "pending (expected to fail until \(marker))"
        case (let marker?, true): return "UNEXPECTED PASS — remove expectedToFailUntil \(marker)"
        }
    }
}

/// The gate thresholds (build plan FE-1, "Beta gates").
enum FeedSimGates {
    static let mediaShareMin = 0.70
    static let learningShareTolerance = 0.05
    /// Learning-card target share by level. The owner-approved default mix of
    /// 8 December 2026 ("about 15–20% learning cards, more at A1, fewer later")
    /// supersedes the plan's §2.5 table (A1 0.25 … C1 0.15); FE-12 carries it in
    /// `Tuning.feedMixLearningShare`. Written out here: a gate is a test constant.
    static func learningTarget(_ level: CEFRLevel) -> Double {
        switch level {
        case .A1: return 0.20
        case .A2: return 0.19
        case .B1: return 0.18
        case .B2: return 0.17
        case .C1: return 0.16
        case .C2: return 0.15
        }
    }
    /// FE-12 flow gates. Content cards inside an ease-off window that may be stretch or harder.
    static let easeWindowAboveComfortMax = 0.05
    /// Cruising moments (with a stretch card in the tail) that get one within the window.
    static let cruiseStretchHitMin = 0.9
    /// Comprehension checks: at most this many per session and this share of content cards ("rare").
    static let checksPerSessionMax = 2
    static let checkShareOfContentMax = 0.10
    /// Session success the flow controller aims at (the 85% rule), ± this band.
    static let flowSuccessTarget = 0.85
    static let flowSuccessBand = 0.10
    /// The three-day suite's guard on one learner's session success (G17a): twice the band.
    static let flowSuccessGuardBand = 0.20
    static let comfortShareMin = 0.75
    /// FE-10's acceptance: A1–B1 comfort-window share at least this much above the wave-1 baseline.
    static let scorerComfortGain = 0.20
    static let belowFloorMax = 0.05
    static let tasteRecallSession1 = 0.5
    static let tasteRecallFromSession3 = 0.6
    static let explorationSessions = 3
    static let explorationLearnerShare = 0.7
    static let distinctNodesPer20 = 6
    static let creatorGiniMax = 0.5
    static let nearMasteryDays = 3
    /// Core lemmas proven per week ≥ this × `vocabNewWordsPerDay` × 7 (FE-6 adds the constant).
    static let coreLemmaWeekFactor = 0.6
    static let followShareTolerance = 0.05
    static let profileCompletenessDay7 = 0.75
    static let profileCompleteLearnerShare = 0.7
    static let maxAsksPerSession = 1
    static let recomposeBudgetMillis = 5.0
    static let recomposeCandidates = 200
}

/// Today's engine as FE-1 measured it (wave 1, fast suite, seed 1, French,
/// v1-compatibility source). "v1 beats the baseline" is measured against these.
/// Recorded, not tuned: update them only when the baseline itself is re-recorded.
enum FeedSimBaseline {
    static let tasteRecallSession1 = 0.020
    static let tasteRecallFromSession3 = 0.054
    static let comfortShareA1ToB1 = 0.289
    static let mediaShareMin = 0.718
}

// MARK: - Suite

@MainActor
struct FeedSimulationTests {
    /// The fast suite's shape: every harness run.
    static let fastDays = 3
    static let fastCards = 40
    /// The long suite's shape: before merging FE-6 … FE-15.
    static let longDays = 60
    static let longCards = 40
    static let longEclecticSeeds: [UInt64] = [1, 2, 3, 4, 5]
    /// The exploration gate looks at the first 3 sessions: the eclectic seeds run a week.
    static let longEclecticDays = 7
    /// FE-10: the gates run on the shared pool's path, which the app asks first since
    /// FE-8 (`PoolFeedService.poolFirst`): the v2 double through the wire, every item
    /// with its lexical profile, so FE-6's zones and the scorer's f(c) see what the
    /// device will see. The wave-1 baseline (direct path) is kept in `FeedSimBaseline`.
    static let gateMode: SimCandidateSource.Mode = .v2Quotas

    /// The long suite runs only when its name is in the filter.
    nonisolated static var longRequested: Bool {
        CommandLine.arguments.contains { $0.contains("FeedSimulationLong") }
            || ProcessInfo.processInfo.environment["FEED_SIM_LONG"] == "1"
    }

    // MARK: World sanity

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theCatalogueHasThePlannedShape(_ language: TargetLanguageConfig) {
        let catalogue = SimWorld.catalogue(for: language)
        #expect(catalogue.items.count == SyntheticCatalogue.defaultItemCount)
        #expect(catalogue.creators.count == SyntheticCatalogue.defaultCreatorCount)
        #expect(SimTopicTree.domainCount == 12 && SimTopicTree.nodesPerDomain == 6)
        #expect(Set(SimTopicTree.domainTopics).count == SimTopicTree.domainCount, "each domain is a distinct FeedTopic")
        #expect(catalogue.vocabularySize == language.bandEdges.last, "the language's own vocabulary size")
        let n = Double(catalogue.items.count)
        for (kind, share) in SyntheticCatalogue.kindShares {
            let actual = Double(catalogue.items.filter { $0.kind == kind }.count) / n
            #expect(abs(actual - share) < 0.025, "\(kind): \(actual)")
        }
        #expect(Set(catalogue.items.map(\.band)) == Set(SyntheticCatalogue.bands))
        #expect(Set(catalogue.items.map(\.feedId)).count == catalogue.items.count, "unique ids")
        #expect(catalogue.items.allSatisfy { $0.ranks.allSatisfy { $0 >= 1 && $0 <= catalogue.vocabularySize } })
        // The wire profile carries opaque ids and bands only, and is well formed.
        for item in catalogue.items.prefix(50) {
            let lex = catalogue.lexProfile(item)
            #expect(lex.isWellFormed)
            #expect(lex.bands == item.ranks.map { language.band(forRank: $0) })
        }
        // Deterministic for a seed.
        let again = SyntheticCatalogue(language: language, seed: SimWorld.catalogueSeed, itemCount: 200, creatorCount: 40)
        let twice = SyntheticCatalogue(language: language, seed: SimWorld.catalogueSeed, itemCount: 200, creatorCount: 40)
        #expect(again.items == twice.items)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func harderBandsAreLessComprehensible(_ language: TargetLanguageConfig) {
        let catalogue = SimWorld.catalogue(for: language)
        for archetype in [SimArchetype.beginnerSport, .a2MusicFood, .b1NewsJunkie, .b2Eclectic] {
            let viewer = SyntheticViewer(archetype: archetype, catalogue: catalogue, seed: 1)
            let means = SyntheticCatalogue.bands.map { band -> Double in
                let items = catalogue.items.filter { $0.band == band && $0.kind != .news }.prefix(150)
                return items.map(viewer.coverage).reduce(0, +) / Double(max(1, items.count))
            }
            #expect(zip(means, means.dropFirst()).allSatisfy { $0 > $1 }, "\(archetype): \(means)")
        }
        let beginner = SyntheticViewer(archetype: .beginnerSport, catalogue: catalogue, seed: 1)
        let easy = catalogue.items.filter { $0.band == .A1 && $0.kind == .short }.prefix(100).map(beginner.coverage)
        let hard = catalogue.items.filter { $0.band == .C1 && $0.kind == .clip }.prefix(100).map(beginner.coverage)
        let w = SimComprehension.dual
        #expect(easy.reduce(0, +) / Double(easy.count) > w.zeroAt, "A1 Shorts are within a beginner's reach")
        #expect(hard.reduce(0, +) / Double(hard.count) < w.zeroAt, "C1 clips are not")
    }

    @Test func theViewerFollowsItsBehaviourModel() {
        let catalogue = SimWorld.french
        let viewer = SyntheticViewer(archetype: .a2MusicFood, catalogue: catalogue, seed: 3)
        #expect(viewer.topNodes(3).contains(SimTopicTree.node(domain: 1, slot: 0)))
        let comprehensible = catalogue.items.filter { $0.kind == .short && viewer.coverage($0) >= 0.9 }
        let loved = comprehensible.filter { viewer.taste($0) > 0.6 }.prefix(80)
        let disliked = comprehensible.filter { viewer.taste($0) < -0.3 }.prefix(80)
        func completion<S: Sequence>(_ items: S) -> Double where S.Element == SimItem {
            let r = items.map { viewer.react(to: $0, playSeconds: 30) }
            return Double(r.filter(\.completed).count) / Double(max(1, r.count))
        }
        #expect(!loved.isEmpty && !disliked.isEmpty)
        #expect(completion(loved) > completion(disliked) + 0.3, "taste drives completion")
        let incomprehensible = catalogue.items.filter { viewer.fitOf($0) == 0 }.prefix(80)
        let skipped = incomprehensible.map { viewer.react(to: $0, playSeconds: 30) }.filter(\.fastSkip).count
        #expect(Double(skipped) / Double(max(1, incomprehensible.count)) > 0.6, "incomprehensible is skipped whatever the taste")
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theV1SourceMirrorsTheDirectPath(_ language: TargetLanguageConfig) {
        let source = SimCandidateSource(catalogue: SimWorld.catalogue(for: language), mode: .v1Compatibility,
                                        dayZero: EngineFixtures.now)
        source.setContext(SimRequestContext(day: 1))
        let batch = source.fetch(FeedSourceRequest(language: language, page: 0, shortsSearches: 1))
        let videos = batch.items.filter { $0.kind.isVideo }
        let news = batch.items.filter { $0.kind == .news }
        #expect(!videos.isEmpty && videos.allSatisfy { $0.level == nil }, "chart videos carry no level")
        if language.newsCategories.isEmpty {
            #expect(news.isEmpty)
        } else {
            #expect(news.count == SimCandidateSource.newsPerPage && news.allSatisfy { $0.level != nil })
            #expect(news.allSatisfy { ($0.publishedAt.map { source.date(ofDay: 1).timeIntervalSince($0) } ?? 0) <= 30 * 3_600 })
        }
        let charts = max(1, language.chartCategoryIds.count)
        #expect(videos.count <= charts * Tuning.feedChartPageSize + Tuning.feedShortsSearchPageSize)
        #expect(Set(batch.items.map(\.id)).count == batch.items.count)
        #expect(source.fetchCount == 1)
    }

    @Test func theV2DoubleHoldsItsQuotasAndTheBandWindow() throws {
        #expect(abs(SimCandidateSource.v2Quotas.map(\.1).reduce(0, +) - 1) < 1e-9)
        #expect(Set(SimCandidateSource.v2Quotas.map(\.0)).isSubset(of: Set(FeedCandidateSource.allCases)))
        let catalogue = SimWorld.french
        let source = SimCandidateSource(catalogue: catalogue, mode: .v2Quotas, dayZero: EngineFixtures.now)
        var context = SimRequestContext(day: 5, level: .A2)
        context.domainAffinity = [1: 0.6, 6: 0.3]
        source.setContext(context)
        let batch = source.fetch(FeedSourceRequest(language: .french, page: 0))
        #expect(batch.items.count == SimCandidateSource.v2Limit)
        var counts: [FeedCandidateSource: Int] = [:]
        for item in batch.items { counts[try #require(source.origin(of: item.id)), default: 0] += 1 }
        #expect(counts[.news] == 22 && counts[.adjacent] == 15 && counts[.trending] == 15)
        #expect(counts[.search] == nil && counts[.vocab] == nil, "no search topics or learning lemmas: flows to interest")
        #expect((counts[.interest] ?? 0) >= 54)
        for item in batch.items where item.kind.isVideo {
            let level = try #require(item.level)
            #expect(level.order <= CEFRLevel.B1.order, "band window [level − 2, level + 1]")
        }
        for item in batch.items where item.kind == .news {
            #expect(item.level == .A2, "summaries are rewritten at the learner's level")
            #expect(source.truthItem(for: item.id)?.band == .A2)
        }
        // With a follow, the follows source takes its share first.
        let followed = catalogue.creators.first { c in catalogue.items.filter { $0.creator == c.index }.count >= 10 }
        context.followedCreators = [try #require(followed).index]
        let withFollows = SimCandidateSource(catalogue: catalogue, mode: .v2Quotas, dayZero: EngineFixtures.now)
        withFollows.setContext(context)
        let followBatch = withFollows.fetch(FeedSourceRequest(language: .french, page: 0))
        #expect(followBatch.items.contains { withFollows.origin(of: $0.id) == .follows })
    }

    // MARK: Runs

    static func runAll(language: TargetLanguageConfig, mode: SimCandidateSource.Mode, days: Int, cards: Int) async -> [SimMetrics] {
        var out: [SimMetrics] = []
        for archetype in SimArchetype.allCases {
            out.append(await SimWorld.run(archetype, config: SimRunConfig(language: language, mode: mode, days: days,
                                                                          cardsPerSession: cards, seed: 1)))
        }
        return out
    }

    /// The near-mastery gate's set-up: a declared beginner who knows one A1 grammar
    /// concept well and has shown it by recognition only (yesterday), uses the feed
    /// alone. Returns the day (1-based) the concept's proof was complete, nil if not
    /// within `days`.
    static func nearMasteryCertification(days: Int) async -> (day: Int?, needs: [MasteryRequirement]) {
        let conceptId = "present-er-verbs"
        let config = SimRunConfig(language: .french, mode: .v1Compatibility, days: days, cardsPerSession: Self.fastCards, seed: 1)
        let sim = FeedSimulation(archetype: .beginnerSport, catalogue: SimWorld.french, config: config)
        let yesterday = sim.dayZero.addingTimeInterval(-EngineFixtures.day + 12 * 3_600)
        sim.prepare = { store, viewer in
            viewer.setTruth(conceptId, 0.95)
            for _ in 0..<8 {
                store.recordConceptAnswer(conceptId: conceptId, correct: true, evidence: [.recognition], now: yesterday)
            }
        }
        await sim.run()
        let concept = sim.store.concept(conceptId)
        let needs = concept.map { MasteryRule.missingProof($0.proof, category: $0.category) } ?? [.estimate]
        let day = sim.provenByDay.firstIndex { $0.contains(conceptId) }.map { $0 + 1 }
            ?? (needs.isEmpty ? days : nil)
        return (day, needs)
    }

    /// FE-11: one recompose of `recomposeCandidates` scored candidates through the real
    /// composer (taste v2 on the synthetic tree, FE-6's basis, the slot plan): the median,
    /// in ms. `FeedRecomposeBudget` asserts it in the harness's release build.
    static func recomposeMillis() -> Double { FeedRecomposeBench.millis() }

    // MARK: Gate evaluation

    static func gates(french: [SimMetrics], synthetic: [SimMetrics],
                      nearMastery: (day: Int?, needs: [MasteryRequirement]), recomposeMillis: Double,
                      eclectic: [SimMetrics]? = nil, longRun: Bool = false) -> [SimGate] {
        let all = french + synthetic
        var gates: [SimGate] = []
        func pct(_ x: Double?) -> String { SimReport.pct(x).trimmingCharacters(in: .whitespaces) }

        // 1. Media share in every session.
        let worstMedia = all.min { $0.mediaShareMin < $1.mediaShareMin }
        // Over 60 days the wave-1 engine dipped below in a few sessions ("not interested"
        // pruned upcoming content but kept the inserts already placed). FE-12 drops the
        // inserts a prune would strand, so the gate is asserted in the long suite too.
        gates.append(SimGate(id: "G1", text: "media share ≥ \(FeedSimGates.mediaShareMin) in every session of every archetype",
                             expectedToFailUntil: nil,
                             passed: all.allSatisfy { $0.mediaShareMin >= FeedSimGates.mediaShareMin },
                             detail: "lowest \(pct(worstMedia?.mediaShareMin)) (\(worstMedia?.archetype.rawValue ?? "-"), \(worstMedia?.languageCode ?? "-"))"))

        // 2. Learning share within ±0.05 of the level target (per session, French: xx has no concept cards).
        var deviations: [(String, Double)] = []
        for m in french {
            for (share, level) in m.learningShares {
                deviations.append((m.archetype.rawValue, share - FeedSimGates.learningTarget(level)))
            }
        }
        let worstLearning = deviations.max { abs($0.1) < abs($1.1) }
        // Asserted again (engine phase B, 10 Dec). The one card too many (9 learning cards of
        // 39 in a B1 session) was the context tilt reading a difference between "here" and
        // "overall" for a learner with one context (`FeedContextTilt.make`); the tree before
        // phase B failed the same way at seed 3. Ten seeds now: worst deviation 0.03–0.04.
        gates.append(SimGate(id: "G2", text: "learning share within ±\(FeedSimGates.learningShareTolerance) of the level target",
                             expectedToFailUntil: nil,
                             passed: deviations.allSatisfy { abs($0.1) <= FeedSimGates.learningShareTolerance },
                             detail: "worst deviation \(SimReport.num(worstLearning?.1)) (\(worstLearning?.0 ?? "-")); mean share \(pct(SimReport.mean(french) { $0.learningShareMean }))"))

        // 3. Comprehensibility for A1–B1.
        let early = french.filter { $0.archetype.isA1ToB1 }
        // FE-10's acceptance (build plan FE-10): the scorer ranks by f(c) on FE-6's estimate and holds
        // back what the learner cannot follow, so comfort rises by 20 points over the wave-1 baseline,
        // with media share kept. The full G3 needs the estimate calibrated by graded word evidence (FE-13's
        // packs: FE-6's own gate passes after graded checks); the sim's learners give it taps only, so
        // learners who know more than their level's prior get items that are "easy" for them.
        let earlyComfort = SimReport.mean(early) { $0.comfortShare } ?? 0
        let earlyMediaMin = early.map(\.mediaShareMin).min() ?? 0
        gates.append(SimGate(id: "G3a", text: "FE-10: A1–B1 comfort-window share ≥ the wave-1 baseline + \(Int(FeedSimGates.scorerComfortGain * 100)) points, ≤ \(Int(FeedSimGates.belowFloorMax * 100))% below the floor in every run, media share kept",
                             expectedToFailUntil: nil,
                             passed: earlyComfort >= FeedSimBaseline.comfortShareA1ToB1 + FeedSimGates.scorerComfortGain
                                && early.allSatisfy { $0.belowFloorShare <= FeedSimGates.belowFloorMax }
                                && earlyMediaMin >= min(FeedSimBaseline.mediaShareMin, FeedSimGates.mediaShareMin),
                             detail: "comfort mean \(pct(earlyComfort)) vs baseline \(pct(FeedSimBaseline.comfortShareA1ToB1)); below floor max \(pct(early.map(\.belowFloorShare).max())); media min \(pct(earlyMediaMin))"))
        gates.append(SimGate(id: "G3", text: "A1–B1: ≥ \(Int(FeedSimGates.comfortShareMin * 100))% of video impressions in the comfort window, ≤ \(Int(FeedSimGates.belowFloorMax * 100))% below the floor",
                             expectedToFailUntil: "FE-6 calibration from graded evidence (wave 5)",
                             passed: early.allSatisfy { $0.comfortShare >= FeedSimGates.comfortShareMin && $0.belowFloorShare <= FeedSimGates.belowFloorMax },
                             detail: "comfort mean \(pct(SimReport.mean(early) { $0.comfortShare })), min \(pct(early.map(\.comfortShare).min())); below floor mean \(pct(SimReport.mean(early) { $0.belowFloorShare })), max \(pct(early.map(\.belowFloorShare).max()))"))

        // 4. Taste recall.
        let s1 = french.map(\.tasteRecallSession1To15)
        let s3 = french.compactMap(\.tasteRecallFromSession3)
        // FE-9's taste v2 holds its component gate (G4·FE-9, TasteRecallGateTests); the feed-level
        // recall also needs FE-11's exploration slots and per-swipe re-rank, and FE-15's first session.
        gates.append(SimGate(id: "G4", text: "taste recall ≥ \(FeedSimGates.tasteRecallSession1) by content card 15 of session 1 and ≥ \(FeedSimGates.tasteRecallFromSession3) from session 3",
                             expectedToFailUntil: "a reachable G4 bar (owner; FE-11 appendix)",
                             passed: s1.allSatisfy { $0 >= FeedSimGates.tasteRecallSession1 } && !s3.isEmpty && s3.allSatisfy { $0 >= FeedSimGates.tasteRecallFromSession3 },
                             detail: "session 1 mean \(pct(SimReport.mean(french) { $0.tasteRecallSession1To15 })), min \(pct(s1.min())); session 3+ mean \(pct(s3.isEmpty ? nil : s3.reduce(0, +) / Double(s3.count))), min \(pct(s3.min()))"))

        // 5. Exploration finds the hidden interest.
        let explorers = eclectic ?? french.filter { $0.archetype == .b2Eclectic }
        let hits = explorers.filter { ($0.hiddenInterestHitSession ?? Int.max) <= FeedSimGates.explorationSessions }.count
        gates.append(SimGate(id: "G5", text: "exploration hit within \(FeedSimGates.explorationSessions) sessions for ≥ \(Int(FeedSimGates.explorationLearnerShare * 100))% of eclectic learners",
                             expectedToFailUntil: "FE-11 long suite (wave 5)",
                             passed: !explorers.isEmpty && Double(hits) / Double(explorers.count) >= FeedSimGates.explorationLearnerShare,
                             detail: "\(hits)/\(explorers.count) eclectic runs found it; first hits \(explorers.map { $0.hiddenInterestHitSession.map(String.init) ?? "never" })"))

        // 6. Diversity.
        let nodesMin = all.compactMap(\.distinctNodesPer20Min).min()
        let repeats = all.map(\.creatorRepeatsWithin4).reduce(0, +)
        let gini = all.map(\.creatorGiniMax).max() ?? 0
        // Over 60 days the wave-1 ranker relaxed creator spacing to fill a page once the
        // unseen pool ran dry (81 repeats). FE-12 never relaxes it to re-serve cards and
        // keeps it when cards leave the feed, so the gate is asserted in the long suite too.
        gates.append(SimGate(id: "G6", text: "≥ \(FeedSimGates.distinctNodesPer20) distinct level-2 nodes per 20 content cards, never a creator twice within 4, creator Gini ≤ \(FeedSimGates.creatorGiniMax)",
                             expectedToFailUntil: nil,
                             passed: (nodesMin ?? 0) >= FeedSimGates.distinctNodesPer20 && repeats == 0 && gini <= FeedSimGates.creatorGiniMax,
                             detail: "fewest nodes per 20: \(nodesMin.map(String.init) ?? "n/a"); creator repeats within 4: \(repeats); worst Gini \(SimReport.num(gini))"))

        // 7. A feed-only learner proves a near-mastery concept within 3 sim days.
        gates.append(SimGate(id: "G7", text: "a feed-only learner books every evidence kind of a near-mastery concept within \(FeedSimGates.nearMasteryDays) sim days",
                             expectedToFailUntil: nil,
                             passed: nearMastery.day != nil,
                             detail: nearMastery.day.map { "proven on day \($0)" } ?? "still missing \(nearMastery.needs.map(\.rawValue))"))

        // 8. Core lemmas proven per week (FE-15: FE-13's track runs inside the main run, and pack
        // words get graded review cards — recognition, then recall on a later day).
        let a1a2 = french.filter { ($0.archetype.spec.level?.order ?? 0) <= CEFRLevel.A2.order }
        let coreBar = FeedSimGates.coreLemmaWeekFactor * Double(Tuning.vocabNewWordsPerDay) * 7
        let coreRates = a1a2.map(\.coreLemmasProvenPerWeek)
        gates.append(SimGate(id: "G8", text: "A1/A2: core lemmas proven per week ≥ \(FeedSimGates.coreLemmaWeekFactor) × vocabNewWordsPerDay × 7",
                             expectedToFailUntil: "FE-15 long suite",
                             passed: !coreRates.isEmpty && coreRates.allSatisfy { $0 >= coreBar },
                             detail: "bar \(SimReport.num(coreBar, 1)); per A1/A2 learner \(a1a2.map { "\($0.archetype.spec.number):\(SimReport.num($0.coreLemmasProvenPerWeek, 1))" }.joined(separator: " ")); pack cards \(french.map(\.packCards).reduce(0, +)), review cards \(french.map(\.packReviews).reduce(0, +))"))

        // 9. v1 beats the baseline.
        let recallNow = SimReport.mean(french) { $0.tasteRecallFromSession3 } ?? 0
        let comfortNow = SimReport.mean(early) { $0.comfortShare } ?? 0
        let mediaNow = french.map(\.mediaShareMin).min() ?? 0
        // The taste-recall term is asserted in the long suite only (engine phase B, 10 Dec).
        // In three days "from session 3" is ONE session of about 30 content cards per learner,
        // and the ten-learner mean swings by more than the five points it has to clear. Against
        // a bar of 10.4 %: 8.7 % over ten seeds (5.6–12.6 %) on the tree before phase B; on two
        // builds of this branch 7.2 % over ten seeds (4.2–9.6 %) and 8.9 % over six (4.0–12.2 %).
        // Seed 1 alone read 12.6 % before phase B and 10.1 %, 7.6 %, 12.2 % and 8.8 % on four
        // builds of this branch. Sixty days read about 58 sessions per learner: 11.6 % before
        // phase B, 10.6 % after (the bar is cleared by 0.2 points: watch it).
        let recallBeats = recallNow > FeedSimBaseline.tasteRecallFromSession3 + 0.05
        gates.append(SimGate(id: "G9", text: longRun
                                ? "v1 beats the baseline on taste recall and comfort-window share without losing media share"
                                : "v1 beats the baseline on comfort-window share without losing media share (taste recall is reported here and asserted over 60 days: one session per learner decides nothing)",
                             expectedToFailUntil: nil,
                             passed: (recallBeats || !longRun)
                                && comfortNow > FeedSimBaseline.comfortShareA1ToB1 + 0.05
                                && mediaNow >= min(FeedSimBaseline.mediaShareMin, FeedSimGates.mediaShareMin),
                             detail: "recall s3+ \(pct(recallNow)) vs \(pct(FeedSimBaseline.tasteRecallFromSession3)); comfort \(pct(comfortNow)) vs \(pct(FeedSimBaseline.comfortShareA1ToB1)); media min \(pct(mediaNow))"))

        // 10. Follow share (FE-22): learners' follow intents become follows through the engine;
        // in every run (French and xx) with sessions that begin with follows and enough unseen
        // follow items, the share of content from follows is within the tolerance of the target.
        let intents = all.map(\.followIntents).reduce(0, +)
        let measured = all.filter { $0.followShare != nil }
        let worstFollow = measured.map { abs(($0.followShare ?? 0) - Tuning.feedFollowShare) }.max()
        gates.append(SimGate(id: "G10", text: "follow share delivered within ±\(FeedSimGates.followShareTolerance) whenever unseen follow items exist",
                             expectedToFailUntil: nil,
                             passed: !measured.isEmpty && (worstFollow ?? 1) <= FeedSimGates.followShareTolerance,
                             detail: "\(all.map(\.follows).reduce(0, +)) follows from \(intents) intents; supplies at session start \(all.filter { !$0.followSupplies.isEmpty }.map { "\($0.archetype.spec.number)\($0.languageCode):\($0.followSupplies)" }.joined(separator: " ")); \(measured.count) runs measured over \(measured.map(\.followSessions).reduce(0, +)) sessions; shares \(measured.map { pct($0.followShare) }.joined(separator: ",")); worst distance \(SimReport.num(worstFollow))"))

        // 11. Asks.
        let firstOpen = all.map(\.asksInFirst6Cards).reduce(0, +)
        gates.append(SimGate(id: "G11a", text: "zero asks in the first 6 cards and ≤ \(FeedSimGates.maxAsksPerSession) ask per session",
                             expectedToFailUntil: nil,
                             passed: firstOpen == 0 && all.allSatisfy { $0.sessions == 0 || $0.asksShown <= FeedSimGates.maxAsksPerSession * $0.sessions },
                             detail: "asks in the first 6 cards: \(firstOpen); asks shown: \(all.map(\.asksShown).reduce(0, +))"))
        gates.append(SimAsks.g11b(all))   // FE-23: asserted where runs reach day 7 (ProfilingGateTests, the long suite)

        // 12. The synthetic language degrades and passes what needs no target-language data.
        let xxOK = synthetic.allSatisfy { $0.emptySessions == 0 && $0.conceptCardsShown == 0 && $0.contentCards > 0
            && $0.mediaShareMin >= FeedSimGates.mediaShareMin }
        gates.append(SimGate(id: "G12", text: "xx: no crash, never an empty feed, no concept cards, and the language-free gates hold",
                             expectedToFailUntil: nil, passed: xxOK,
                             detail: "sessions \(synthetic.map(\.sessions).reduce(0, +)), empty \(synthetic.map(\.emptySessions).reduce(0, +)), concept cards \(synthetic.map(\.conceptCardsShown).reduce(0, +)), media min \(pct(synthetic.map(\.mediaShareMin).min()))"))

        // 14–17. FE-12: the balance and flow controller.
        let easeContent = all.map(\.easeWindowContent).reduce(0, +)
        let easeAbove = all.map(\.easeWindowAboveComfort).reduce(0, +)
        let easeShare = easeContent == 0 ? 0 : Double(easeAbove) / Double(easeContent)
        gates.append(SimGate(id: "G14", text: "flow eases off: ≤ \(Int(FeedSimGates.easeWindowAboveComfortMax * 100))% of content cards in an ease-off window are stretch or harder",
                             expectedToFailUntil: nil,
                             passed: easeContent > 0 && easeShare <= FeedSimGates.easeWindowAboveComfortMax,
                             detail: "\(easeAbove)/\(easeContent) content cards in ease windows above comfort; ease-offs triggered \(all.map(\.easeTriggers).reduce(0, +))"))
        let cruiseN = all.map(\.cruiseMoments).reduce(0, +)
        let cruiseHits = all.map(\.cruiseHits).reduce(0, +)
        gates.append(SimGate(id: "G15", text: "flow slips in stretch: ≥ \(Int(FeedSimGates.cruiseStretchHitMin * 100))% of cruising moments get a stretch card within \(Tuning.feedFlowCruiseStretchWithin) cards (when one is in the tail)",
                             expectedToFailUntil: nil,
                             passed: cruiseN == 0 || Double(cruiseHits) / Double(cruiseN) >= FeedSimGates.cruiseStretchHitMin,
                             detail: "\(cruiseHits)/\(cruiseN) cruising moments got one"))
        let checks = french.map(\.checksShown).reduce(0, +)
        let checkSkips = french.map(\.checksAfterFastSkip).reduce(0, +)
        let checksMax = french.map(\.checksMaxPerSession).max() ?? 0
        let checkShare = Double(checks) / Double(max(1, french.map(\.contentCards).reduce(0, +)))
        let rateStretch = SimReport.mean(french) { $0.checkRateStretch }
        let rateComfort = SimReport.mean(french) { $0.checkRateComfort }
        gates.append(SimGate(id: "G16", text: "comprehension checks are rare (≤ \(FeedSimGates.checksPerSessionMax) a session, ≤ \(Int(FeedSimGates.checkShareOfContentMax * 100))% of content), never after a fast skip, and favour stretch items",
                             expectedToFailUntil: nil,
                             passed: checkSkips == 0 && checksMax <= FeedSimGates.checksPerSessionMax
                                && checkShare <= FeedSimGates.checkShareOfContentMax
                                && (rateStretch ?? 0) >= (rateComfort ?? 0),
                             detail: "\(checks) checks (\(pct(checkShare)) of content), \(checkSkips) after a fast skip, at most \(checksMax) in a session; per watched stretch item \(pct(rateStretch)), per comfort item \(pct(rateComfort))"))
        // FE-10: the scorer aims each card's chance of being hard at the session's failure budget (the
        // load term, moved by the session's success at each compose), which brings placed learners to
        // about 83–95%. The top edge is not yet held: learners who know more than their level's prior
        // cruise past 95% on some seeds, because the estimate calls their items harder than they are.
        // FE-11's per-swipe recompose (the budget and τ acting within a page) and FE-13's graded word
        // evidence (calibration) close it. The true beginner (about 60 known words) is bounded by the
        // catalogue: the band window holds nothing they follow comfortably; FE-15's starter set changes that.
        func inBand(_ x: Double) -> Bool { abs(x - FeedSimGates.flowSuccessTarget) <= FeedSimGates.flowSuccessBand }
        let placedSuccess = french.filter { $0.archetype.spec.level != nil }.compactMap(\.flowSuccessMean)
        let trueBeginners = french.filter { $0.archetype.spec.level == nil }
        let beginnerSuccess = trueBeginners.compactMap(\.flowSuccessMean)
        let beginnerOutcomes = trueBeginners.flatMap(\.flowOutcomes)
            .map { "\($0.successes)/\($0.total)" }.joined(separator: ", ")
        let successes = french.compactMap(\.flowSuccessMean)
        let successMean = successes.isEmpty ? nil : successes.reduce(0, +) / Double(successes.count)
        // Engine phase B (10 Dec): asserted over 60 days (every placed learner 80.6–91.5 %), and in
        // three days only as a wide guard (G17a), because the strict band is no longer held there:
        //  • The floor. Learner 8 (a true A1 learner with about 250 words, one lesson a day) was
        //    read as A2 before phase B and is read as A1 now, which is right. At A1 the comfort
        //    window is the dual-subtitle one (plateau from 80 % coverage). The estimate is honest
        //    (0.90 estimated, 0.90 true on its "comfortable" clips), but at 90 % coverage a long
        //    clip draws three or more word taps a third of the time, and three taps are a hard
        //    moment whatever the clip's length. Six seeds: 0.79–0.83 before phase B, 0.69–0.83
        //    now (mean 0.77 against the 0.75 floor); the same learner read as A2 scores 0.81.
        //    With the on-tap window at A1 (no screen draws a native line by default) it scores
        //    0.83 and the true beginner 0.70, but ease-off windows then run short of comfort
        //    cards (G14 at 7–10 % against 5 %): a supply and window decision, not taken here.
        //  • The ceiling. Learners placed a band low sit at 0.92–0.93 on every tree and cross 0.95
        //    on one seed in three (0.96 at most); before phase B they reached 0.946.
        let placedInBand = !placedSuccess.isEmpty && placedSuccess.allSatisfy(inBand)
        let placedMean = placedSuccess.isEmpty ? nil : placedSuccess.reduce(0, +) / Double(placedSuccess.count)
        gates.append(SimGate(id: "G17a", text: "session success: placed French archetypes average within \(FeedSimGates.flowSuccessTarget) ± \(FeedSimGates.flowSuccessBand) and none is further than \(FeedSimGates.flowSuccessGuardBand) away",
                             expectedToFailUntil: nil,
                             passed: (placedMean.map(inBand) ?? false)
                                && placedSuccess.allSatisfy { abs($0 - FeedSimGates.flowSuccessTarget) <= FeedSimGates.flowSuccessGuardBand },
                             detail: "placed mean \(pct(placedMean)), \(pct(placedSuccess.min()))–\(pct(placedSuccess.max()))"))
        gates.append(SimGate(id: "G17", text: "session success within \(FeedSimGates.flowSuccessTarget) ± \(FeedSimGates.flowSuccessBand) for every placed French archetype (the 85% rule)",
                             expectedToFailUntil: longRun ? nil : "an A1 learner's first days hold the floor (the A1 comfort window against the three-tap rule on long clips) and the ceiling holds on every seed; asserted over 60 days",
                             passed: placedInBand,
                             detail: "mean \(pct(successMean)), placed learners \(pct(placedSuccess.min()))–\(pct(placedSuccess.max())) (\(french.filter { $0.archetype.spec.level != nil }.map { "\($0.archetype.spec.number):\(pct($0.flowSuccessMean))" }.joined(separator: " ")))"))
        gates.append(SimGate(id: "G17b", text: "session success within \(FeedSimGates.flowSuccessTarget) ± \(FeedSimGates.flowSuccessBand) for the true beginner",
                             expectedToFailUntil: "beginner content beyond the starter set (wave 5 first open moved it 62.6% → ~69%)",
                             passed: !beginnerSuccess.isEmpty && beginnerSuccess.allSatisfy(inBand),
                             detail: "true beginner \(pct(beginnerSuccess.min())); per-session flow successes \(beginnerOutcomes)"))

        // 13. Recompose budget.
        // FE-11: asserted in the release build by `FeedRecomposeBudget` (FeedComposerTests.swift:
        // `run.sh -c release -Xswiftc -enable-testing --filter FeedRecomposeBudget`); here, in the debug
        // build, the composer's time and the main-actor per-swipe path are reported.
        let swipeMean = SimReport.mean(french) { $0.recomposes > 0 ? $0.recomposeMillisMean : nil }
        gates.append(SimGate(id: "G13", text: "recompose ≤ \(FeedSimGates.recomposeBudgetMillis) ms for \(FeedSimGates.recomposeCandidates) candidates (release build)",
                             expectedToFailUntil: nil,
                             passed: recomposeMillis <= FeedSimGates.recomposeBudgetMillis,
                             detail: "composer, \(FeedSimGates.recomposeCandidates) scored candidates: \(SimReport.num(recomposeMillis, 2)) ms in the harness's debug build; per-swipe recompose on the main actor (FeedModel, debug): mean \(SimReport.num(swipeMean, 1)) ms over \(french.map(\.recomposes).reduce(0, +)) swipes",
                             reportOnly: "asserted by FeedRecomposeBudget in the harness's release build"))
        return gates
    }

    static func gateReport(_ gates: [SimGate]) -> String {
        (["=== FE-1 gates ==="] + gates.map { "\($0.id)  [\($0.status)]  \($0.text) — \($0.detail)" }).joined(separator: "\n")
    }

    /// The numbers the plan's "FE-1 baseline" section quotes.
    static func baselineSummary(french: [SimMetrics], synthetic: [SimMetrics], v2: [SimMetrics] = []) -> String {
        func pct(_ x: Double?) -> String { SimReport.pct(x).trimmingCharacters(in: .whitespaces) }
        let b1b2 = french.filter { $0.archetype == .b1NewsJunkie || $0.archetype == .b2Eclectic || $0.archetype == .impatientSkipper || $0.archetype == .neverAnswersAsks }
        let early = french.filter { $0.archetype.isA1ToB1 }
        var lines = ["=== FE-1 baseline summary ==="]
        lines.append("media share: min \(pct(french.map(\.mediaShareMin).min())), mean \(pct(SimReport.mean(french) { $0.mediaShareMean })); learning share mean \(pct(SimReport.mean(french) { $0.learningShareMean }))")
        // Wave-2 integration report lines: the learning share per engine level against
        // its target, and the flow controller's zones and session success (FE-12).
        let byLevel = Dictionary(grouping: french.flatMap { $0.learningShares }, by: { $0.level })
        lines.append("learning share by level: " + CEFRLevel.allCases.compactMap { level in
            guard let shares = byLevel[level], !shares.isEmpty else { return nil }
            let mean = shares.map { $0.share }.reduce(0, +) / Double(shares.count)
            return "\(level.rawValue) \(pct(mean)) (target \(pct(FeedSimGates.learningTarget(level))), \(shares.count) sessions)"
        }.joined(separator: ", "))
        let zoneNames = ["comfort", "stretch", "hard", "unknown"]
        lines.append("flow zones of content cards (FE-12 estimate): " + zoneNames.map { z in
            "\(z) \(pct(SimReport.mean(french) { $0.zoneShares[z] ?? 0 }))"
        }.joined(separator: ", ") + "; session success mean \(pct(SimReport.mean(french) { $0.flowSuccessMean }))")
        lines.append("news share of content: B1/B2 archetypes \(pct(SimReport.mean(b1b2) { $0.newsShare })) (max \(pct(b1b2.map(\.newsShare).max()))), all \(pct(SimReport.mean(french) { $0.newsShare })); news in the first page of 12: \(french.map { "\($0.archetype.spec.number):\($0.newsInFirstPage)" }.joined(separator: " "))")
        lines.append("comprehensibility (A1–B1 video impressions): comfort \(pct(SimReport.mean(early) { $0.comfortShare })), below floor \(pct(SimReport.mean(early) { $0.belowFloorShare })); all archetypes comfort \(pct(SimReport.mean(french) { $0.comfortShare })), too hard \(pct(SimReport.mean(french) { $0.tooHardRate }))")
        let exploring = Double(french.map(\.exploringLines).reduce(0, +)) / Double(max(1, french.map(\.contentCards).reduce(0, +)))
        lines.append("content cards whose why-line is \"Something new\" (the per-candidate exploration roll won): \(pct(exploring))")
        lines.append("taste recall (true top-3 nodes): session 1 cards 1–15 \(pct(SimReport.mean(french) { $0.tasteRecallSession1To15 })), sessions 3+ \(pct(SimReport.mean(french) { $0.tasteRecallFromSession3 }))")
        lines.append("diversity: nodes per 20 content \(SimReport.num(SimReport.mean(french) { $0.distinctNodesPer20Mean }, 1)), worst Gini \(SimReport.num(french.map(\.creatorGiniMax).max())), longest domain run \(french.map(\.longestDomainRun).max() ?? 0)")
        lines.append("mastery: concepts newly proven \(french.map(\.provenNew).reduce(0, +)) over \(french.count) runs; proving cards opened/filled \(french.map(\.certNeedOpened).reduce(0, +))/\(french.map(\.certNeedFilled).reduce(0, +))")
        lines.append("negative: fast-skip \(pct(SimReport.mean(french) { $0.fastSkipRate })), not interested \(pct(SimReport.mean(french) { $0.notInterestedRate }))")
        lines.append("cost: compose mean \(SimReport.num(SimReport.mean(french) { $0.composeMillisMean }, 1)) ms (debug), per-swipe recompose mean \(SimReport.num(SimReport.mean(french) { $0.recomposeMillisMean }, 1)) ms over \(french.map(\.recomposes).reduce(0, +)) recomposes (debug, main actor), fetches per session \(SimReport.num(SimReport.mean(french) { $0.fetchesPerSession }, 1))")
        lines.append("xx: media min \(pct(synthetic.map(\.mediaShareMin).min())), empty sessions \(synthetic.map(\.emptySessions).reduce(0, +)), concept cards \(synthetic.map(\.conceptCardsShown).reduce(0, +)), comfort \(pct(SimReport.mean(synthetic) { $0.comfortShare }))")
        if !v2.isEmpty {
            lines.append("reference, the engine on the direct path (v1): recall s3+ \(pct(SimReport.mean(v2) { $0.tasteRecallFromSession3 })), A1–B1 comfort \(pct(SimReport.mean(v2.filter { $0.archetype.isA1ToB1 }) { $0.comfortShare })), below floor \(pct(SimReport.mean(v2.filter { $0.archetype.isA1ToB1 }) { $0.belowFloorShare })), news share \(pct(SimReport.mean(v2) { $0.newsShare }))")
        }
        return lines.joined(separator: "\n")
    }
}

// MARK: - The fast suite: every harness run

/// The baseline table and every gate, 3 sim days × 40 cards per archetype and
/// language (about 20 s).
@MainActor
struct FeedSimulationFast {
    @Test func counterfactualDecisionTraces() async throws {
        let replay = CounterfactualReplay()
        try replay.pairedDecisions()
        try replay.scopedDecisionsAndTelemetry()
        try await replay.playbackFailureHasNoLearningEffect()
    }

    @Test func baselineAndGates() async throws {
        let french = await FeedSimulationTests.runAll(language: .french, mode: FeedSimulationTests.gateMode, days: FeedSimulationTests.fastDays, cards: FeedSimulationTests.fastCards)
        let synthetic = await FeedSimulationTests.runAll(language: .synthetic(), mode: FeedSimulationTests.gateMode, days: FeedSimulationTests.fastDays, cards: FeedSimulationTests.fastCards)
        print(SimReport.table(french, title: "FE-1: today's engine, French, \(FeedSimulationTests.gateMode.rawValue) source, \(FeedSimulationTests.fastDays) days × \(FeedSimulationTests.fastCards) cards"))
        print(SimReport.table(synthetic, title: "FE-1 baseline: today's engine, synthetic language xx"))
        print(FeedSimulationTests.baselineSummary(french: french, synthetic: synthetic))

        let nearMastery = await FeedSimulationTests.nearMasteryCertification(days: FeedSimGates.nearMasteryDays)
        let recompose = FeedSimulationTests.recomposeMillis()
        let gates = FeedSimulationTests.gates(french: french, synthetic: synthetic, nearMastery: nearMastery, recomposeMillis: recompose)
        print(FeedSimulationTests.gateReport(gates))
        for gate in gates where gate.isAsserted {
            #expect(gate.passed, "\(gate.id) \(gate.text): \(gate.detail)")
        }
        // Graceful degradation is asserted on its own, whatever the gates say.
        #expect(synthetic.allSatisfy { $0.emptySessions == 0 && $0.conceptCardsShown == 0 })
    }
}

// MARK: - The long suite: `run.sh --filter FeedSimulationLong`

/// 60 sim days per archetype and language, five eclectic seeds over a week, and
/// the v2 candidate double as a reference. Runs only when its name is in the
/// filter; about 20 minutes in the harness's debug build (today's engine spends
/// ~0.35 s per page in `feedPracticeSnapshot` and again in `feedMicroLessons`
/// once a store holds ~900 cards — see the FE-1 baseline notes in the plan).
@MainActor
struct FeedSimulationLong {
    @Test(.enabled(if: FeedSimulationTests.longRequested))
    func sixtyDays() async throws {
        let french = await FeedSimulationTests.runAll(language: .french, mode: FeedSimulationTests.gateMode, days: FeedSimulationTests.longDays, cards: FeedSimulationTests.longCards)
        let synthetic = await FeedSimulationTests.runAll(language: .synthetic(), mode: FeedSimulationTests.gateMode, days: FeedSimulationTests.longDays, cards: FeedSimulationTests.longCards)
        var eclectic: [SimMetrics] = []
        for seed in FeedSimulationTests.longEclecticSeeds {
            eclectic.append(await SimWorld.run(.b2Eclectic, config: SimRunConfig(language: .french, mode: FeedSimulationTests.gateMode,
                                                                                days: FeedSimulationTests.longEclecticDays, cardsPerSession: FeedSimulationTests.longCards, seed: seed)))
        }
        print(SimReport.table(french, title: "FE-1 long suite: French, \(FeedSimulationTests.longDays) days"))
        print(SimReport.table(synthetic, title: "FE-1 long suite: synthetic language xx, \(FeedSimulationTests.longDays) days"))
        print(SimReport.table(eclectic, title: "FE-1 long suite: eclectic learner over \(FeedSimulationTests.longEclecticSeeds.count) seeds"))
        // Reference: the engine fed by the direct path (the fallback when the pool is down; FE-10 moved
        // the gates onto the pool's path).
        let v2 = await FeedSimulationTests.runAll(language: .french, mode: .v1Compatibility, days: FeedSimulationTests.fastDays, cards: FeedSimulationTests.fastCards)
        print(SimReport.table(v2, title: "FE-1 reference: the engine on the direct path (v1 compatibility), French, \(FeedSimulationTests.fastDays) days"))
        print(FeedSimulationTests.baselineSummary(french: french, synthetic: synthetic, v2: v2))
        let nearMastery = await FeedSimulationTests.nearMasteryCertification(days: FeedSimGates.nearMasteryDays)
        let gates = FeedSimulationTests.gates(french: french, synthetic: synthetic, nearMastery: nearMastery,
                               recomposeMillis: FeedSimulationTests.recomposeMillis(), eclectic: eclectic, longRun: true)
        print(FeedSimulationTests.gateReport(gates))
        for gate in gates where gate.isAsserted {
            #expect(gate.passed, "\(gate.id) \(gate.text): \(gate.detail)")
        }
    }
}
