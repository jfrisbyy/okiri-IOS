//
//  ComprehensibilityGateTests.swift
//  OkiriTests
//
//  FE-6's FE-1 gate (build plan FE-6 "Acceptance"): with lexical profiles from the
//  synthetic catalogue (the wire shape: opaque lemma ids and bands, no ranks), the
//  ENGINE's comprehensibility estimate — `VocabularyModel` fed only what a learner
//  can give it (graded word checks and taps; never "did not tap") and
//  `Comprehensibility.assess` — selects pages whose TRUE comprehension meets the
//  A1–B1 comprehensibility gate: ≥ 75% of video impressions in the comfort window,
//  ≤ 5% below the floor (FeedSimGates.comfortShareMin / belowFloorMax).
//
//  This is a component gate: pages are ranked by comprehensibility alone, from
//  the band-window pool the v2 candidate double serves. The feed-level G3 (taste
//  and comprehension together, through the real FeedModel) stays FE-10's: the
//  scorer is what puts f(c) into the ranking. Both French and "xx" (granted a
//  lexicon) run; "xx" without one degrades to the band fallback.
//
//  It also reports the engine's vocabulary estimate against each learner's true
//  vocabulary (the FE-1 vocabulary metric FE-6 adds).
//
//  No target-language text: ids, numbers and "sim-…" titles only.
//

import Foundation
import Testing
@testable import Okiri

/// One archetype's result under the gate.
struct SimComprehensibilityResult {
    let archetype: SimArchetype
    let languageCode: String
    /// Engine-ranked pages: true comfort share and true below-floor share.
    let comfortShare: Double
    let belowFloorShare: Double
    /// The same pools ranked by band level fit only (what the band window alone gives).
    let levelOnlyComfortShare: Double
    let levelOnlyBelowFloorShare: Double
    /// Prior and taps only (no graded checks): what graded evidence adds.
    let priorOnlyComfortShare: Double
    /// Mean |estimated − true| coverage over the assessed pool.
    let coverageError: Double
    /// Share of the assessed pool whose estimated zone equals the true zone.
    let zoneAgreement: Double
    /// Engine estimate of known lemmas (closed bands) vs the truth.
    let estimatedKnown: Double
    let trueKnown: Int
}

enum SimComprehensibilityGate {
    /// Graded word checks per band before the pages (packs, word quick checks: a couple of days' worth).
    static let checksPerBand = 12
    /// Share of those answered by recognition (multiple choice: the guess floor applies).
    static let recognitionShare = 0.5
    /// Items watched (taps recorded) before the pages.
    static let watchedBeforePages = 30
    static let pages = 5
    static let pageSize = 12
    /// Candidates drawn per page from the band-window pool (the v2 double's order of size).
    static let poolPerPage = 150

    /// The support tier the simulated learner's true comprehension uses (SimComprehension).
    static func support(for level: CEFRLevel?) -> SubtitleSupport {
        switch level {
        case nil, .A1?: return .dual
        case .A2?: return .targetNativeOnTap
        default: return .target
        }
    }

    /// The server's band window [level − 2, level + 1] (day one: the lowest two bands).
    static func inWindow(_ band: CEFRLevel, level: CEFRLevel?) -> Bool {
        let l = (level ?? .A1).order
        return band.order >= l - 2 && band.order <= l + 1
    }

    static func run(_ archetype: SimArchetype, catalogue: SyntheticCatalogue, seed: UInt64) -> SimComprehensibilityResult {
        let language = catalogue.language
        let viewer = SyntheticViewer(archetype: archetype, catalogue: catalogue, seed: seed)
        let level = archetype.spec.level
        var rng = SeededGenerator(seed: seed &* 6_151 &+ UInt64(archetype.spec.number))
        var model = VocabularyModel()
        var tapsOnly = VocabularyModel()

        // 1. Graded word checks, answered from the learner's truth.
        var low = 0
        for edge in language.bandEdges {
            var picked = Set<Int>()
            while picked.count < min(checksPerBand, edge - low) { picked.insert(low + 1 + Int(rng.next() % UInt64(edge - low))) }
            for (i, rank) in picked.sorted().enumerated() {
                let byRecognition = rng.uniform() < recognitionShare
                let knows = viewer.isKnown(rank)
                let correct = byRecognition ? (knows || rng.uniform() < Tuning.vocabRecognitionGuessRate) : knows
                model.record(.graded(lemmaId: SyntheticCatalogue.opaqueId(rank: rank), band: catalogue.band(ofRank: rank),
                                     correct: correct, kinds: byRecognition ? [.recognition] : [.recall], day: i % 2))
            }
            low = edge
        }

        // 2. Watching: the viewer taps its most frequent unknown words (as its behaviour model does).
        let pool = catalogue.items.filter { $0.kind.isVideo && inWindow($0.band, level: level) }
        var order = Array(pool.indices)
        order.shuffle(using: &rng)
        var cursor = 0
        for _ in 0..<min(watchedBeforePages, order.count) {
            let item = pool[order[cursor]]
            cursor += 1
            let unknown = zip(item.ranks, item.counts).filter { !viewer.isKnown($0.0) }.sorted { $0.1 > $1.1 }
            let reaction = viewer.react(to: item, playSeconds: Double(item.durationSeconds))
            for (rank, _) in unknown.prefix(reaction.wordTaps) {
                let evidence = LemmaEvidence.tap(lemmaId: SyntheticCatalogue.opaqueId(rank: rank), band: catalogue.band(ofRank: rank), day: 2)
                model.record(evidence)
                tapsOnly.record(evidence)
            }
        }

        // 3. Pages ranked by the engine's comprehensibility, measured on the truth.
        let snapshot = model.snapshot(config: language, level: level, day: 2)
        let priorSnapshot = tapsOnly.snapshot(config: language, level: level, day: 2)
        let context = Comprehensibility.context(config: language, level: level, support: support(for: level))
        let mid = (context.window.plateauLow + context.window.plateauHigh) / 2
        func rankKey(_ a: ItemComprehension) -> (Double, Double) { (a.fit, -abs((a.coverage ?? mid) - mid)) }

        var engine: [SimItem] = [], levelOnly: [SimItem] = [], priorOnly: [SimItem] = []
        var errors: [Double] = [], agreements = 0, assessed = 0
        for _ in 0..<pages {
            var candidates: [SimItem] = []
            while candidates.count < poolPerPage && cursor < order.count {
                candidates.append(pool[order[cursor]])
                cursor += 1
            }
            guard !candidates.isEmpty else { break }
            let scored = candidates.map { item -> (SimItem, ItemComprehension, ItemComprehension) in
                let lex = catalogue.lexProfile(item)
                return (item,
                        Comprehensibility.assess(lex: lex, itemLevel: item.band, title: "sim-title-\(item.index)", snapshot: snapshot, context: context),
                        Comprehensibility.assess(lex: lex, itemLevel: item.band, snapshot: priorSnapshot, context: context))
            }
            for (item, a, _) in scored {
                guard let c = a.coverage else { continue }
                let truth = viewer.coverage(item)
                errors.append(abs(c - truth))
                if a.zone == Comprehensibility.zone(coverage: truth) { agreements += 1 }
                assessed += 1
            }
            engine += scored.sorted { rankKey($0.1) != rankKey($1.1) ? rankKey($0.1) > rankKey($1.1) : $0.0.index < $1.0.index }
                .prefix(pageSize).map(\.0)
            priorOnly += scored.sorted { rankKey($0.2) != rankKey($1.2) ? rankKey($0.2) > rankKey($1.2) : $0.0.index < $1.0.index }
                .prefix(pageSize).map(\.0)
            let byLevel = candidates.map { ($0, Comprehensibility.levelFit(itemLevel: $0.band, learnerLevel: level), rng.uniform()) }
            levelOnly += byLevel.sorted { $0.1 != $1.1 ? $0.1 > $1.1 : $0.2 < $1.2 }.prefix(pageSize).map(\.0)
        }

        func shares(_ items: [SimItem]) -> (comfort: Double, below: Double) {
            guard !items.isEmpty else { return (0, 1) }
            let comfort = items.filter { SimComprehension.coverageClass(coverage: viewer.coverage($0), window: viewer.window) == .comfort }.count
            let below = items.filter { viewer.fitOf($0) <= 0 }.count
            return (Double(comfort) / Double(items.count), Double(below) / Double(items.count))
        }
        let e = shares(engine), l = shares(levelOnly), p = shares(priorOnly)
        let size = language.bandEdges.last ?? catalogue.vocabularySize
        let trueKnown = (1...min(size, catalogue.vocabularySize)).filter { viewer.isKnown($0) }.count
        let prior = VocabularyPrior.make(config: language, level: level)
        return SimComprehensibilityResult(
            archetype: archetype, languageCode: language.code,
            comfortShare: e.comfort, belowFloorShare: e.below,
            levelOnlyComfortShare: l.comfort, levelOnlyBelowFloorShare: l.below,
            priorOnlyComfortShare: p.comfort,
            coverageError: errors.isEmpty ? 1 : errors.reduce(0, +) / Double(errors.count),
            zoneAgreement: assessed == 0 ? 0 : Double(agreements) / Double(assessed),
            estimatedKnown: model.estimate(prior: prior).knownLemmas.estimate, trueKnown: trueKnown)
    }

    static func report(_ results: [SimComprehensibilityResult]) -> String {
        func pct(_ x: Double) -> String { String(format: "%5.1f%%", x * 100) }
        var lines = ["=== FE-6 comprehensibility gate (engine-ranked pages, true comprehension) ===",
                     "lang archetype            comfort  below  | level-only comfort below | prior+taps comfort | |c err|  zone agree | est. known / true"]
        for r in results {
            lines.append("\(r.languageCode.padding(toLength: 4, withPad: " ", startingAt: 0)) \(r.archetype.rawValue.padding(toLength: 20, withPad: " ", startingAt: 0)) \(pct(r.comfortShare))  \(pct(r.belowFloorShare)) |       \(pct(r.levelOnlyComfortShare))  \(pct(r.levelOnlyBelowFloorShare)) |   \(pct(r.priorOnlyComfortShare))     | \(String(format: "%.3f", r.coverageError))   \(pct(r.zoneAgreement))  | \(Int(r.estimatedKnown.rounded())) / \(r.trueKnown)")
        }
        return lines.joined(separator: "\n")
    }
}

@MainActor
struct FeedSimComprehensibilityGateTests {
    /// The "xx" catalogue's language, granted a lexicon (its items carry profiles).
    static let xxWithLexicon = TargetLanguageConfig.synthetic(capabilities: [.lexicon])

    @Test func identicalMediaDistinguishFrenchHistoriesAtTheSameLevel() {
        let now = EngineFixtures.now
        let target = TargetLanguageConfig.french
        let common = 101
        let frequent = 201
        let rare = 801
        func clip(_ id: String, level: CEFRLevel, ids: [Int], counts: [Int], bands: [Int]) -> FeedItem {
            FeedItem(id: id, kind: .short, topic: .science, level: level, title: id,
                     source: FeedSource(creator: "fixture", platform: .youtube, url: nil),
                     lex: FeedLexProfile(lemmaIds: ids, counts: counts, bands: bands, forms: [:], wps: nil, sps: nil))
        }
        let easier = clip("supported-short", level: .A1, ids: [common, rare], counts: [98, 2], bands: [1, 8])
        let stronger = clip("longer-next", level: .B1, ids: [common, frequent, rare], counts: [67, 27, 6], bands: [1, 2, 8])
        let inventory = [easier, stronger]

        func store(theta: Double, proofDaysAgo: Double? = nil) -> AppStore {
            let store = EngineFixtures.store()
            store.hasCompletedAssessment = true
            store.abilityTheta = theta
            if let proofDaysAgo {
                let recognition = now.addingTimeInterval(-(proofDaysAgo + 1) * EngineFixtures.day)
                let recall = now.addingTimeInterval(-proofDaysAgo * EngineFixtures.day)
                for (id, band) in [(common, 1), (frequent, 2)] {
                    store.recordVocabularyAnswer(lemmaId: id, band: band, correct: true, format: .multipleChoice, now: recognition)
                    store.recordVocabularyAnswer(lemmaId: id, band: band, correct: true, format: .translation, now: recall)
                }
            }
            return store
        }

        func assess(_ store: AppStore) -> [ItemComprehension] {
            let inputs = FeedModel(store: store, language: target).scoringInputs(now: now)
            let rank = FeedRankContext(level: store.learnerLevel, taste: store.feedTaste, now: now,
                                       watchingUnlocked: true, language: target)
            let scorer = FeedScorer(context: rank, inputs: inputs)
            return inventory.map { scorer.assess($0) }
        }

        let trueBeginner = store(theta: -1)
        let falseBeginner = store(theta: -1, proofDaysAgo: 0)
        let advanced = store(theta: 2.2)
        let returning = store(theta: -1, proofDaysAgo: 45)
        let first = assess(trueBeginner)
        let practiced = assess(falseBeginner)
        let higher = assess(advanced)
        let resumed = assess(returning)
        #expect(trueBeginner.learnerLevel == .A1 && falseBeginner.learnerLevel == .A1)
        #expect(first[0].fit > first[1].fit)
        #expect(first[0].coverageClass == .comfort && first[1].coverageClass != .comfort,
                "if the eligible pool supplies only the stronger clip, the beginner's comfort option is missing")
        #expect(practiced[1].fit > practiced[0].fit && practiced[1].coverageClass == .comfort)
        #expect(higher[1].fit > first[1].fit)
        #expect(resumed[1].fit > resumed[0].fit)
        let snapshot = trueBeginner.vocabularySnapshot(now: now)
        let unassisted = Comprehensibility.context(config: target, level: .A1, support: .target)
        let unsupported = Comprehensibility.assess(lex: stronger.lex, itemLevel: stronger.level, snapshot: snapshot, context: unassisted)
        #expect(first[1].fit > unsupported.fit)
        #expect(!snapshot.isProven(frequent) && falseBeginner.vocabularySnapshot(now: now).isProven(frequent))
        print("Synthetic replay [supported-short, longer-next] fit: true \(first.map(\.fit)), false \(practiced.map(\.fit)), advanced \(higher.map(\.fit)), returning \(resumed.map(\.fit))")
    }

    @Test func theEngineSelectsComprehensiblePagesForA1ToB1Learners() {
        let archetypes = SimArchetype.allCases.filter(\.isA1ToB1)
        var results: [SimComprehensibilityResult] = []
        for catalogue in [SimWorld.french, SimWorld.synthetic] {
            for archetype in archetypes {
                results.append(SimComprehensibilityGate.run(archetype, catalogue: catalogue, seed: 1))
            }
        }
        print(SimComprehensibilityGate.report(results))
        let gate = SimGate(
            id: "G3·FE-6",
            text: "engine comprehensibility (component): A1–B1 engine-ranked pages ≥ \(Int(FeedSimGates.comfortShareMin * 100))% comfort, ≤ \(Int(FeedSimGates.belowFloorMax * 100))% below the floor",
            expectedToFailUntil: nil,
            passed: results.allSatisfy { $0.comfortShare >= FeedSimGates.comfortShareMin && $0.belowFloorShare <= FeedSimGates.belowFloorMax },
            detail: "comfort min \(String(format: "%.1f%%", (results.map(\.comfortShare).min() ?? 0) * 100)), below floor max \(String(format: "%.1f%%", (results.map(\.belowFloorShare).max() ?? 0) * 100)); band level fit alone: comfort mean \(String(format: "%.1f%%", results.map(\.levelOnlyComfortShare).reduce(0, +) / Double(max(1, results.count)) * 100))")
        print(FeedSimulationTests.gateReport([gate]))
        #expect(gate.passed, "\(gate.id): \(gate.detail)")
        // The engine beats the band window alone, and graded evidence helps on top of the prior.
        let engineMean = results.map(\.comfortShare).reduce(0, +) / Double(results.count)
        let levelMean = results.map(\.levelOnlyComfortShare).reduce(0, +) / Double(results.count)
        #expect(engineMean > levelMean + 0.1)
        // The coverage estimate is close to the truth for placed learners. A day-one learner
        // knows only the top few dozen words of band 1 (ranks 1–500 in one band), and the
        // synthetic A1 text's head is steeper than running text's Zipf law the in-text
        // belief assumes, so its error is larger: it is reported, and its pages still pass.
        #expect(results.filter { $0.archetype.spec.level != nil }.allSatisfy { $0.coverageError < 0.05 },
                "\(results.map { "\($0.languageCode)/\($0.archetype.rawValue): \(String(format: "%.3f", $0.coverageError))" })")
    }

    @Test func withoutALexiconTheBandDecidesAndNothingBreaks() {
        // "xx" as shipped in tests has no lexicon: items with no profile get the band fallback.
        let catalogue = SimWorld.synthetic
        let snapshot = VocabularySnapshot.prior(config: catalogue.language, level: .A2)
        let context = Comprehensibility.context(config: catalogue.language, level: .A2)
        for item in catalogue.items.prefix(50) {
            let a = Comprehensibility.assess(lex: nil, itemLevel: item.band, snapshot: snapshot, context: context)
            #expect(a.coverage == nil && a.zone == nil)
            #expect(a.fit >= 0 && a.fit <= Tuning.feedNoLexFitDiscount)
        }
        #expect(!catalogue.language.readiness.usesLexicalCoverage)
        #expect(Self.xxWithLexicon.readiness.usesLexicalCoverage)
    }
}
