import Foundation
import Testing
@testable import Okiri

/// Read-only trace of what a synthetic card looked like before its exit could change the model.
struct SimDifficultyPrediction {
    let coverage: Double?
    let zone: FeedSlotZone?
    let tokens: Int
    let observedTokens: Int
    let priorLevel: CEFRLevel?
    let trackedLemmas: Int

    @MainActor init(model: FeedModel, item: FeedItem) {
        let lex = item.lex ?? model.lexProfiles[item.id]
        let snapshot = model.composedComprehension?.vocabulary
        coverage = snapshot.flatMap { Comprehensibility.coverage(lex: lex, snapshot: $0, title: item.title) }
        zone = model.flowZone(for: item)
        tokens = lex?.tokenCount ?? 0
        observedTokens = zip(lex?.lemmaIds ?? [], lex?.counts ?? []).reduce(0) { count, token in
            snapshot?.trackedKnown[token.0] == nil ? count : count + token.1
        }
        priorLevel = snapshot?.level
        trackedLemmas = snapshot?.trackedKnown.count ?? 0
    }
}

struct SimDifficultyDisplay {
    let id: String
    let prediction: SimDifficultyPrediction
    let record: SimCardRecord
    let successes: Int
    let failures: Int

    var outcomes: Int { successes + failures }
}

struct SimDifficultySession {
    let retrievalLevel: CEFRLevel?
    let retrievalTextPrior: [Double]
    let retrievalTrackedLemmas: Int
    let requestLevel: CEFRLevel?
    let requestExclusions: Int
    let scoredLevel: CEFRLevel?
    let scoreTextPrior: [Double]
    let support: SubtitleSupport?
    let scoredVideos: Int
    let trueComfort: Int
    let predictedComfort: Int
    let predictedInTruthWindow: Int
    let scoreMeanCoverage: Double?
    let truthMeanCoverage: Double?
    let scoredWithoutObservation: Int
    var displays: [SimDifficultyDisplay] = []

    @MainActor init(retrieval: VocabularySnapshot, model: FeedModel, viewer: SyntheticViewer,
                    page: SimCandidateSource.Supply.Page?) {
        retrievalLevel = retrieval.level
        retrievalTextPrior = retrieval.textBandKnown
        retrievalTrackedLemmas = retrieval.trackedKnown.count
        requestLevel = page?.request.pool?.level
        requestExclusions = page?.request.pool?.exclude.count ?? 0
        let basis = model.composedComprehension
        scoredLevel = basis?.vocabulary.level
        scoreTextPrior = basis?.vocabulary.textBandKnown ?? []
        support = basis?.context.support
        let videos = (page?.batch.items ?? []).filter { $0.kind.isVideo }
        scoredVideos = videos.count
        let truth = videos.compactMap { viewer.catalogue.item(feedId: $0.id).map(viewer.coverage) }
        trueComfort = truth.filter { SimComprehension.coverageClass(coverage: $0, window: viewer.window) == .comfort }.count
        let predicted = videos.map { SimDifficultyPrediction(model: model, item: $0) }
        predictedComfort = predicted.filter { $0.zone == .comfort }.count
        predictedInTruthWindow = predicted.compactMap(\.coverage)
            .count { SimComprehension.coverageClass(coverage: $0, window: viewer.window) == .comfort }
        scoredWithoutObservation = predicted.filter { $0.coverage != nil && $0.observedTokens == 0 }.count
        scoreMeanCoverage = Self.mean(predicted.compactMap(\.coverage))
        truthMeanCoverage = Self.mean(truth)
    }

    private static func mean(_ values: [Double]) -> Double? {
        values.isEmpty ? nil : values.reduce(0, +) / Double(values.count)
    }

    private static func number(_ value: Double?) -> String {
        value.map { String(format: "%.4f", $0) } ?? "-"
    }

    func report(label: String, day: Int, traceCards: Bool) {
        let videos = displays.filter { $0.record.kind.isVideo && $0.record.reaction != nil }
        let videoFailures = videos.reduce(0) { $0 + $1.failures }
        let thresholdFailures = videos.filter { ($0.record.reaction?.wordTaps ?? 0) >= Tuning.feedFlowHardWordTaps && $0.failures > 0 }
        let tappedCompletions = thresholdFailures.filter { $0.record.reaction?.completed == true }.count
        let learning = displays.filter { $0.record.isLearning }
        print("\(label) day=\(day) retrievalLevel=\(retrievalLevel?.rawValue ?? "day-one") requestLevel=\(requestLevel?.rawValue ?? "-") exclude=\(requestExclusions) retrievalTextPrior=\(retrievalTextPrior.map { Self.number($0) }) retrievalTrackedLemmas=\(retrievalTrackedLemmas)")
        print("\(label) day=\(day) scorePrior=\(scoredLevel?.rawValue ?? "day-one") support=\(String(describing: support)) scoreTextPrior=\(scoreTextPrior.map { Self.number($0) }) videos=\(scoredVideos) trueComfort=\(trueComfort) estimatedComfortZone=\(predictedComfort) estimatesInsideTruthWindow=\(predictedInTruthWindow) truthCoverage=\(Self.number(truthMeanCoverage)) estimatedCoverage=\(Self.number(scoreMeanCoverage)) noObservedTokens=\(scoredWithoutObservation)")
        print("\(label) day=\(day) cards=\(displays.count) neutral=\(displays.count(where: { $0.outcomes == 0 })) multiple=\(displays.count(where: { $0.outcomes > 1 })) gradedSuccess=\(learning.reduce(0) { $0 + $1.successes }) gradedFailure=\(learning.reduce(0) { $0 + $1.failures }) videoFailures=\(videoFailures) tapThresholdFailures=\(thresholdFailures.count) tapThresholdCompleted=\(tappedCompletions)")
        guard traceCards else { return }
        for row in displays {
            let reaction = row.record.reaction
            let prediction = row.prediction
            print("\(label) day=\(day) position=\(row.record.position) card=\(row.id) kind=\(row.record.kind.rawValue) estimatedCoverage=\(Self.number(prediction.coverage)) estimatedZone=\(String(describing: prediction.zone)) scorePrior=\(prediction.priorLevel?.rawValue ?? "day-one") observedTokens=\(prediction.observedTokens)/\(prediction.tokens) trackedLemmas=\(prediction.trackedLemmas) truthCoverage=\(Self.number(reaction?.coverage)) watch=\(Self.number(reaction?.fraction)) taps=\(reaction?.wordTaps ?? 0) answered=\(row.record.answered) correct=\(row.record.correct) successes=\(row.successes) failures=\(row.failures)")
        }
    }
}

extension FeedSimulationFast {
    @Test func beginnerSeedOneDifficultyTrace() async throws {
        let sim = await difficultyRun(.beginnerSport, seed: 1)
        reportDifficulty(sim, label: "baseline-seed-1", traceCards: true)
        // A recorded trace. Re-recorded after engine phase B (9 and 10 Dec): the taste changes
        // (centring at read time, skip weight, attention, exploration) move which cards are
        // shown; so do the learning share no longer tilted by a single context and the
        // level-band ask no longer pushing a locked card into the recomposed tail (this
        // learner has no placement, so it is asked). The day-one prediction counts below did
        // not move in either re-recording. Re-recorded again for engine v3's per-learner
        // calibration (11 Dec): P(complete) now follows what this learner finishes, which
        // moves which cards are shown; the day-one prediction counts did not move. And once
        // more for the slot's draw and exploration by posterior (11 Dec): an ordinary slot
        // is now a draw among its best candidates and an exploration slot follows the
        // domain posteriors. With calibration alone the trace read 24/39, 15/25, 19/29 with
        // 22 and 19 below.
        #expect(sim.sessions.map { "\($0.flowOutcomes.successes)/\($0.flowOutcomes.total)" } == ["22/34", "23/36", "25/36"])
        let first = try #require(sim.sessions.first?.difficulty)
        #expect(first.scoredVideos == 150)
        #expect(first.trueComfort == 85)
        #expect(first.predictedInTruthWindow == 142)
        #expect(first.predictedComfort == 143)
        let video = sim.sessions.flatMap { $0.difficulty?.displays ?? [] }.filter { $0.record.kind.isVideo }
        #expect(video.reduce(0) { $0 + $1.failures } == 19)
        #expect(video.count { ($0.record.reaction?.wordTaps ?? 0) >= Tuning.feedFlowHardWordTaps && $0.failures > 0 } == 19)
    }

    private func difficultyRun(_ archetype: SimArchetype, seed: UInt64,
                               replay: SimCandidateSource.Supply? = nil,
                               configure: ((FeedModel) -> Void)? = nil) async -> FeedSimulation {
        let sim = FeedSimulation(archetype: archetype, catalogue: SimWorld.french,
                                 config: SimRunConfig(mode: .v2Quotas, days: 3, cardsPerSession: 40, seed: seed))
        if let replay { sim.source.replaySupply(replay) } else { sim.source.recordSupply() }
        sim.recordsDifficulty = true
        sim.configureModel = configure
        await sim.run()
        return sim
    }

    private func reportDifficulty(_ sim: FeedSimulation, label: String, traceCards: Bool = false) {
        let metrics = SimMetrics(sim)
        let days = metrics.flowOutcomes.map { "\($0.successes)/\($0.total)" }
        let swipes = sim.sessions.flatMap(\.recomposeMillis).sorted()
        let median = swipes.isEmpty ? 0 : swipes[swipes.count / 2]
        let p90 = swipes.isEmpty ? 0 : swipes[min(swipes.count - 1, Int(Double(swipes.count) * 0.9))]
        print("\(label) outcomes=\(days) dailyMean=\(metrics.flowSuccessMean ?? 0) comfort=\(metrics.comfortShare) impressions=\(metrics.videoImpressions) interestRecall=\(metrics.tasteRecallBySession) nodesPer20=\(metrics.distinctNodesPer20Mean ?? 0) nodeMin=\(metrics.distinctNodesPer20Min ?? 0) repeats=\(metrics.creatorRepeatsWithin4) gini=\(metrics.creatorGiniMax) mediaMin=\(metrics.mediaShareMin) recomposeMedian=\(median) recomposeP90=\(p90)")
        for (day, session) in sim.sessions.enumerated() {
            session.difficulty?.report(label: label, day: day + 1, traceCards: traceCards)
            if let rows = session.difficulty?.displays {
                #expect(rows.reduce(0) { $0 + $1.successes } == session.flowOutcomes.successes)
                #expect(rows.reduce(0) { $0 + $1.outcomes } == session.flowOutcomes.total)
            }
        }
    }

#if OKIRI_FEED_COLD_PRIOR_EXPERIMENT
    @Test func coldPriorDevelopmentComparison() async {
        await compareColdPrior(.beginnerSport, seed: 1)
    }

    @Test func coldPriorHoldoutsAndPlacedGates() async {
        await compareColdPrior(.beginnerSport, seed: 1)
        for seed: UInt64 in [2, 3, 4] {
            await compareColdPrior(.beginnerSport, seed: seed)
        }
        var baselinePlaced = 0
        var candidatePlaced = 0
        for learner in SimArchetype.allCases where learner.spec.level != nil {
            let result = await compareColdPrior(learner, seed: 1)
            if result.baseline { baselinePlaced += 1 }
            if result.candidate { candidatePlaced += 1 }
        }
        print("G17 placed learner gate baseline=\(baselinePlaced) candidate=\(candidatePlaced)")
    }

    @discardableResult
    private func compareColdPrior(_ learner: SimArchetype, seed: UInt64) async -> (baseline: Bool, candidate: Bool) {
        let name = "\(learner.rawValue)-seed-\(seed)"
        let baseline = await difficultyRun(learner, seed: seed)
        let candidate = await difficultyRun(learner, seed: seed, replay: baseline.source.recordedSupply) {
            $0.rankerConfig.conservativeFirstOpenPrior = true
        }
        #expect(candidate.source.replayedExactly)
        let supply = { (sim: FeedSimulation) in sim.source.recordedSupply.pages.map { $0.batch.items.map(\.id) } }
        #expect(supply(baseline) == supply(candidate))
        reportDifficulty(baseline, label: "baseline-\(name)")
        reportDifficulty(candidate, label: "candidate-\(name)")
        let low = FeedSimGates.flowSuccessTarget - FeedSimGates.flowSuccessBand
        let high = FeedSimGates.flowSuccessTarget + FeedSimGates.flowSuccessBand
        let successBand = low...high
        return (SimMetrics(baseline).flowSuccessMean.map(successBand.contains) ?? false,
                SimMetrics(candidate).flowSuccessMean.map(successBand.contains) ?? false)
    }
#endif
}
