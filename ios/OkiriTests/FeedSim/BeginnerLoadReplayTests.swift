import Foundation
import Testing
@testable import Okiri

/// A paired selection experiment. Run separately from the shipping gates. Only coefficients
/// the existing scorer can read are changed. Neither arm receives the synthetic viewer's truth.
@MainActor
struct BeginnerLoadReplayTests {
    private struct Pair: Sendable, CustomStringConvertible {
        let seed: UInt64
        let heldOut: Bool
        var description: String { "\(heldOut ? "held" : "development")-\(seed)" }
    }

    nonisolated private static let pairs = [UInt64(151), 271, 409].flatMap { seed in
        [Pair(seed: seed, heldOut: false), Pair(seed: seed, heldOut: true)]
    }

    @Test(.enabled(if: ProcessInfo.processInfo.environment["OKIRI_BEGINNER_LOAD_TRIAL"] == "1"),
          arguments: pairs)
    private func compareWithEqualSupply(_ pair: Pair) async throws {
        let catalogue = pair.heldOut ? BeginnerInventoryPartition.holdout(SimWorld.french)
                                     : BeginnerInventoryPartition.development(SimWorld.french)
        // The smaller creator partition can need a second page by card 40 in only one arm.
        // Study the first 20 cards in both arms and reject any divergence in page requests.
        let config = SimRunConfig(mode: .v2Quotas, days: 3, cardsPerSession: 20, seed: pair.seed)
        let control = FeedSimulation(archetype: .beginnerSport, catalogue: catalogue, config: config)
        let trial = FeedSimulation(archetype: .beginnerSport, catalogue: catalogue, config: config)
        control.source.recordSupply()
        control.recordsDifficulty = true
        await control.run()

        trial.source.replaySupply(control.source.recordedSupply)
        trial.recordsDifficulty = true
        trial.configureModel = { model in
            // A preference for fewer unfamiliar word types. Leave every
            // observation, learning slot, success threshold and reaction rule unchanged.
            model.rankerConfig.weightLoad = 3
            model.rankerConfig.loadBudget = 0.02
            model.rankerConfig.loadFreeTypes = 12
            model.rankerConfig.loadSlope = 0.25
        }
        await trial.run()
        try #require(trial.source.replayedExactly)
        let supply = { (sim: FeedSimulation) in sim.source.recordedSupply.pages.map { $0.batch.items.map(\.id) } }
        try #require(!supply(control).isEmpty && supply(control) == supply(trial))
        for (arm, sim) in [("control", control), ("trial", trial)] {
            let metrics = SimMetrics(sim)
            let success = try #require(metrics.flowSuccessMean)
            let days = metrics.flowOutcomes.map { "\($0.successes)/\($0.total)" }.joined(separator: ",")
            let videos = sim.sessions.flatMap { $0.difficulty?.displays ?? [] }.filter { $0.record.kind.isVideo }
            try #require(!videos.isEmpty && metrics.flowOutcomes.count == config.days)
            let difficult = videos.count { ($0.record.reaction?.wordTaps ?? 0) >= Tuning.feedFlowHardWordTaps }
            let words = try #require(sim.learnedWordsByDay.last)
            let recall = try #require(metrics.tasteRecallFromSession3)
            let tokens = Double(videos.reduce(0) { $0 + $1.prediction.tokens }) / Double(videos.count)
            let low = FeedSimGates.flowSuccessTarget - FeedSimGates.flowSuccessBand
            let high = FeedSimGates.flowSuccessTarget + FeedSimGates.flowSuccessBand
            let verdict = (low...high).contains(success) ? "in-band" : "outside"
            print("BEGINNER_LOAD|\(pair)|\(arm)|\(days)|\(success)|\(metrics.comfortShare)|\(metrics.belowFloorShare)|\(metrics.mediaShareMin)|\(recall)|\(metrics.fastSkipRate)|\(words)|\(tokens)|\(difficult)|\(videos.count)|\(metrics.creatorRepeatsWithin4)|\(verdict)")
        }
    }
}
