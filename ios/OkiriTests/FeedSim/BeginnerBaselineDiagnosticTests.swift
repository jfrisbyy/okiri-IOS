import Foundation
import Testing
@testable import Okiri

@MainActor
struct BeginnerBaselineDiagnosticTests {
    @Test func seedOneOrdinaryLoaderSeparatesCoverageAndObservedInteractions() async throws {
        let config = SimRunConfig(mode: .v2Quotas, days: 3, cardsPerSession: 40, seed: 1)
        let run = baseline(config)
        run.recordsDifficulty = true
        await run.run()

        let initial = baseline(config)
        initial.setUp()
        let start = initial.dayZero.addingTimeInterval(18 * 3_600)
        // The ordinary runner's day-zero model seed for the seed-one beginner.
        let model = FeedModel(store: initial.store, sources: initial.source.feedSources, seed: 10_108)
        model.tasteTree = SimTasteTree.tree
        model.comprehensionChecks = SimChecks.source
        initial.packs.clock = start
        model.microPacks = initial.packs.source()
        model.firstCardBudgetMs = 0
        initial.source.beginSession(0)
        initial.source.setContext(SimRequestContext(day: 0.75, level: initial.store.learnerLevel))
        await model.load(now: start)

        let loaded = try #require(firstPage(initial))
        let trajectory = try #require(firstPage(run))
        #expect(loaded.batch.items.map(\.id) == trajectory.batch.items.map(\.id))
        let videos = loaded.batch.items.filter { $0.kind.isVideo }
        try #require(videos.count == 150)
        #expect(Set(videos.map(\.id)).count == 150)

        // The loader has already selected and scored these IDs. Only the evaluator reads truth.
        let window = initial.viewer.window
        var comparisons: [CoverageComparison] = []
        for (position, item) in videos.enumerated() {
            let candidate = try #require(initial.catalogue.item(feedId: item.id))
            let estimated = try #require(SimDifficultyPrediction(model: model, item: item).coverage)
            let comparison = CoverageComparison(estimated: estimated, actual: initial.viewer.coverage(candidate), window: window)
            #expect((0...1).contains(comparison.estimated) && (0...1).contains(comparison.actual))
            comparisons.append(comparison)
            print("BEGINNER-COVERAGE item=\(position + 1) id=\(item.id) actual=\(decimal(comparison.actual)) estimated=\(decimal(estimated)) error=\(decimal(comparison.error)) actualClass=\(comparison.actualBand.rawValue) estimatedClass=\(comparison.estimatedBand.rawValue) cell=\(comparison.cell.rawValue)")
        }
        let counts = Dictionary(grouping: comparisons, by: \.cell).mapValues(\.count)
        let tp = counts[.truePositive, default: 0]
        let fp = counts[.falsePositive, default: 0]
        let fn = counts[.falseNegative, default: 0]
        let tn = counts[.trueNegative, default: 0]
        let aggregate = try #require(run.sessions.first?.difficulty)
        #expect(tp + fp + fn + tn == 150)
        #expect(tp + fn == aggregate.trueComfort)
        #expect(tp + fp == aggregate.predictedInTruthWindow)
        let error = try #require(CoverageError(comparisons))
        print("BEGINNER-COVERAGE summary seed=1 items=150 comfortWindow=\(window.plateauLow)...\(window.plateauHigh) TP=\(tp) FP=\(fp) FN=\(fn) TN=\(tn) mae=\(decimal(error.meanAbsolute)) biasEstimatedMinusActual=\(decimal(error.bias))")

        let traces = run.sessions.compactMap(\.difficulty)
        #expect(traces.count == run.sessions.count)
        let observed = traces.flatMap(\.displays)
        let videosSeen = observed.filter { $0.record.kind.isVideo }
        let observations = videosSeen.compactMap { row -> (VideoInteractionBucket, SimDifficultyDisplay)? in
            guard let reaction = row.record.reaction else { return nil }
            let bucket = VideoInteractionBucket(lookups: LookupBand(count: reaction.wordTaps), completed: reaction.completed,
                                                actualBand: CoverageBand(coverage: reaction.coverage, window: window))
            return (bucket, row)
        }
        let groups = Dictionary(grouping: observations, by: { $0.0 })
        let grades = observed.filter { $0.record.isLearning && $0.record.answered && $0.outcomes > 0 }
        let other = observed.filter { !$0.record.kind.isVideo && !($0.record.isLearning && $0.record.answered && $0.outcomes > 0) }
        #expect(observations.count == videosSeen.count)
        #expect(videosSeen.allSatisfy { !$0.record.answered })
        #expect(observed.reduce(0) { $0 + $1.successes } == run.sessions.reduce(0) { $0 + $1.flowOutcomes.successes })
        #expect(observed.reduce(0) { $0 + $1.outcomes } == run.sessions.reduce(0) { $0 + $1.flowOutcomes.total })
        for band in LookupBand.allCases {
            for completed in [true, false] {
                for actual in CoverageBand.allCases {
                    let bucket = VideoInteractionBucket(lookups: band, completed: completed, actualBand: actual)
                    let rows = (groups[bucket] ?? []).map { $0.1 }
                    let successes = rows.reduce(0) { $0 + $1.successes }
                    let failures = rows.reduce(0) { $0 + $1.failures }
                    print("BEGINNER-INTERACTION lookups=\(band.rawValue) completed=\(completed) trueClass=\(actual.rawValue) observed=\(rows.count) videoFlowSuccesses=\(successes) videoFlowFailures=\(failures) gradedSuccesses=0 gradedFailures=0")
                }
            }
        }
        print("BEGINNER-INTERACTION grades lookups=n/a completed=n/a trueClass=n/a observed=\(grades.count) videoFlowSuccesses=0 videoFlowFailures=0 gradedSuccesses=\(grades.reduce(0) { $0 + $1.successes }) gradedFailures=\(grades.reduce(0) { $0 + $1.failures })")
        print("BEGINNER-INTERACTION other lookups=n/a completed=n/a trueClass=n/a observed=\(other.count) flowSuccesses=\(other.reduce(0) { $0 + $1.successes }) flowFailures=\(other.reduce(0) { $0 + $1.failures })")
    }

    @Test func diagnosticClassifiesThresholdsAndSignedErrorsDeterministically() throws {
        let window = SimComprehension.dual
        let cases = [
            CoverageComparison(estimated: 0.80, actual: 0.95, window: window),
            CoverageComparison(estimated: 0.95, actual: 0.96, window: window),
            CoverageComparison(estimated: 0.96, actual: 0.80, window: window),
            CoverageComparison(estimated: 0.75, actual: 0.65, window: window),
        ]
        #expect(cases.map(\.cell) == [.truePositive, .falsePositive, .falseNegative, .trueNegative])
        #expect(cases.map(\.actualBand) == [.comfort, .easy, .comfort, .hard])
        #expect(cases.last?.estimatedBand == .stretch)
        #expect(LookupBand(count: 2) == .belowThree)
        #expect(LookupBand(count: 3) == .threeOrMore)
        #expect(LookupBand(count: 4) == .threeOrMore)
        let completed = VideoInteractionBucket(lookups: .threeOrMore, completed: true, actualBand: .comfort)
        let incomplete = VideoInteractionBucket(lookups: .threeOrMore, completed: false, actualBand: .comfort)
        #expect(completed != incomplete)
        let error = try #require(CoverageError([
            CoverageComparison(estimated: 0.75, actual: 0.50, window: window),
            CoverageComparison(estimated: 0.75, actual: 0.875, window: window),
        ]))
        #expect(error.meanAbsolute == 0.1875)
        #expect(error.bias == 0.0625)
        #expect(CoverageError([]) == nil)
    }

    private func baseline(_ config: SimRunConfig) -> FeedSimulation {
        let run = FeedSimulation(archetype: .beginnerSport, catalogue: SimWorld.french, config: config)
        run.store.telemetry.flushScheduler = { _, _ in }
        run.source.recordSupply()
        return run
    }

    private func firstPage(_ run: FeedSimulation) -> SimCandidateSource.Supply.Page? {
        run.source.recordedSupply.pages.first { $0.sessionIndex == 0 && $0.request.page == 0 }
    }

    private func decimal(_ value: Double) -> String { String(format: "%.5f", value) }
}

private enum ComfortCell: String, Hashable {
    case truePositive = "TP", falsePositive = "FP", falseNegative = "FN", trueNegative = "TN"
}

private enum CoverageBand: String, CaseIterable {
    case comfort, easy, stretch, hard

    init(coverage: Double, window: CoverageWindow) {
        switch SimComprehension.coverageClass(coverage: coverage, window: window) {
        case .comfort: self = .comfort
        case .easy: self = .easy
        case .stretch: self = .stretch
        case .ineligible: self = .hard
        }
    }
}

private struct CoverageComparison {
    let estimated: Double
    let actual: Double
    let estimatedBand: CoverageBand
    let actualBand: CoverageBand

    init(estimated: Double, actual: Double, window: CoverageWindow) {
        self.estimated = estimated
        self.actual = actual
        estimatedBand = CoverageBand(coverage: estimated, window: window)
        actualBand = CoverageBand(coverage: actual, window: window)
    }

    var error: Double { estimated - actual }
    var cell: ComfortCell {
        switch (estimatedBand == .comfort, actualBand == .comfort) {
        case (true, true): return .truePositive
        case (true, false): return .falsePositive
        case (false, true): return .falseNegative
        case (false, false): return .trueNegative
        }
    }
}

private struct CoverageError {
    let meanAbsolute: Double
    let bias: Double

    init?(_ comparisons: [CoverageComparison]) {
        guard !comparisons.isEmpty else { return nil }
        let errors = comparisons.map(\.error)
        meanAbsolute = errors.reduce(0) { $0 + abs($1) } / Double(errors.count)
        bias = errors.reduce(0, +) / Double(errors.count)
    }
}

private enum LookupBand: String, CaseIterable {
    case belowThree = "0...2", threeOrMore = "3+"

    init(count: Int) { self = count >= 3 ? .threeOrMore : .belowThree }
}

private struct VideoInteractionBucket: Hashable {
    let lookups: LookupBand
    let completed: Bool
    let actualBand: CoverageBand
}
