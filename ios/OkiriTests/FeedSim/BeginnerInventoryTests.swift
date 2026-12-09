import Foundation
import Testing
@testable import Okiri

/// Sources, and therefore every edition of their items, stay in one cohort.
/// Filtering preserves the parent catalogue's order and all stable identities.
enum BeginnerInventoryPartition {
    static func development(_ catalogue: SyntheticCatalogue) -> SyntheticCatalogue {
        catalogue.withInventory(catalogue.items.filter { !heldOut($0) })
    }

    static func holdout(_ catalogue: SyntheticCatalogue) -> SyntheticCatalogue {
        catalogue.withInventory(catalogue.items.filter(heldOut))
    }

    private static func heldOut(_ item: SimItem) -> Bool { item.creator.isMultiple(of: 5) }
}

@MainActor
struct BeginnerInventoryTests {
    private let seed: UInt64 = 1

    /// The available edition has a small, lexically simple short from two creators per
    /// domain. Withdrawing its grant makes that entire edition absent from supply.
    /// These ranks and counts describe the fixture media. Learner truth plays no part
    /// in their creation, publication, request, ranking or composition.
    private func shortEdition(over catalogue: SyntheticCatalogue) -> [SimItem] {
        let firstIndex = max(SyntheticCatalogue.defaultItemCount, (catalogue.items.map(\.index).max() ?? -1) + 1)
        let developerCreators = Set(catalogue.items.map(\.creator))
        let channels = catalogue.creators.filter { !$0.isOutlet && developerCreators.contains($0.index) }
        return (0..<SimTopicTree.domainCount).flatMap { domain in
            channels.filter { $0.homeDomain == domain }.prefix(2).enumerated().map { offset, creator in
                SimItem(index: firstIndex + domain * 2 + offset, kind: .short, node: creator.homeNodes[0],
                        creator: creator.index, band: .A1, durationSeconds: 25, quality: 2,
                        publishDay: -0.25, ranks: Array(1...8) + [300 + domain],
                        counts: [9, 8, 7, 7, 6, 6, 5, 5, 7], learnerFriendly: true)
            }
        }
    }

    /// Keep the ordinary arrival, level label, creator and format but replace the
    /// video's script with rare ranks by fixture design. No viewer is consulted.
    private func withoutEasyVideos(_ catalogue: SyntheticCatalogue) -> SyntheticCatalogue {
        let items = catalogue.items.map { item in
            guard item.kind.isVideo else { return item }
            let ranks = item.ranks.indices.map { catalogue.vocabularySize - $0 }
            return SimItem(index: item.index, kind: item.kind, node: item.node, creator: item.creator,
                           band: item.band, durationSeconds: item.durationSeconds, quality: item.quality,
                           publishDay: item.publishDay, ranks: ranks, counts: item.counts, learnerFriendly: item.learnerFriendly)
        }
        return catalogue.withInventory(items)
    }

    private func run(_ catalogue: SyntheticCatalogue) async -> FeedSimulation {
        let sim = FeedSimulation(archetype: .beginnerSport, catalogue: catalogue,
                                 config: SimRunConfig(mode: .v2Quotas, days: 3, cardsPerSession: 40, seed: seed))
        sim.store.telemetry.flushScheduler = { _, _ in }
        sim.source.recordSupply()
        sim.configureModel = { model in
            var remote = RemoteConfig.defaults
            remote.storeMode = false
            remote.switches[RemoteSwitch.smartSearch.rawValue] = true
            remote.switches[RemoteSwitch.reverseVideos.rawValue] = false
            let config = remote.effective(channel: .testFlight)
            model.remoteConfig = { config }
            model.recomposesPerSwipe = Tuning.feedPerSwipeRecompose
        }
        await sim.run()
        return sim
    }

    private struct DayOne {
        let responseIDs: [String]
        let mediaCount: Int
        let knownTruth: Int
        let comfort: Int
        let easy: Int
        let stretch: Int
        let ineligible: Int
        let observedVideoSlots: Int
        let usableSlotsCeiling: Int
        let strictComfortSlotsCeiling: Int
        let comfortWitness: [String]
        let witnessDomains: Int
        let editionReturned: Int
        let editionShown: Int
        let shownComfortOrEasier: Int
    }

    private func dayOne(_ sim: FeedSimulation, editionIDs: Set<String>) throws -> DayOne {
        let page = try #require(sim.source.recordedSupply.pages.first { $0.sessionIndex == 0 && $0.request.page == 0 })
        let shown = try #require(sim.sessions.first?.cards)
        let viewer = SyntheticViewer(archetype: .beginnerSport, catalogue: sim.catalogue, seed: seed)
        let media = page.batch.items.filter { $0.kind.isVideo }
        let truth = media.compactMap { sim.catalogue.item(feedId: $0.id) }
        let groups = Dictionary(grouping: truth) {
            SimComprehension.coverageClass(coverage: viewer.coverage($0), window: viewer.window)
        }
        let comfort = groups[.comfort] ?? []
        let easy = groups[.easy]?.count ?? 0
        let videoSlots = shown.count { $0.kind.isVideo }
        // This post-run witness keeps the response order and the first comfort
        // candidate from each creator. Its order never reaches the live ranker.
        var creators: Set<Int> = []
        let witness = Array(comfort.filter { creators.insert($0.creator).inserted }.prefix(videoSlots))
        let witnessIDs = witness.map(\.feedId)
        let suppliedIDs = Set(media.map(\.id))
        #expect(Set(witnessIDs).count == witness.count)
        #expect(Set(witness.map(\.creator)).count == witness.count)
        #expect(witness.allSatisfy { item in
            suppliedIDs.contains(item.feedId)
                && SimComprehension.coverageClass(coverage: viewer.coverage(item), window: viewer.window) == .comfort
        })
        let shownComfortOrEasier = shown.count {
            $0.kind.isVideo && ($0.reaction?.coverageClass == .comfort || $0.reaction?.coverageClass == .easy)
        }
        return DayOne(responseIDs: page.batch.items.map(\.id), mediaCount: media.count, knownTruth: truth.count,
                      comfort: comfort.count, easy: easy, stretch: groups[.stretch]?.count ?? 0,
                      ineligible: groups[.ineligible]?.count ?? 0, observedVideoSlots: videoSlots,
                      usableSlotsCeiling: min(videoSlots, comfort.count + easy),
                      strictComfortSlotsCeiling: min(videoSlots, comfort.count),
                      comfortWitness: witnessIDs, witnessDomains: Set(witness.map(\.domain)).count,
                      editionReturned: media.count { editionIDs.contains($0.id) },
                      editionShown: shown.count { editionIDs.contains($0.feedId) }, shownComfortOrEasier: shownComfortOrEasier)
    }

    private func report(_ name: String, _ sim: FeedSimulation, _ day: DayOne) {
        let flow = sim.sessions.map { "\($0.flowOutcomes.successes)/\($0.flowOutcomes.total)" }
        let observedComfort = sim.sessions.first?.cards.filter { $0.kind.isVideo && $0.reaction?.coverageClass == .comfort }.count ?? 0
        let mean = SimMetrics(sim).flowSuccessMean ?? 0
        print("BEGINNER-INVENTORY \(name) seed=\(seed) target=fr scope=personal candidates=\(day.responseIDs.count) videos=\(day.mediaCount) truth=\(day.knownTruth) comfort=\(day.comfort) easy=\(day.easy) stretch=\(day.stretch) ineligible=\(day.ineligible) editionReturned=\(day.editionReturned) editionShown=\(day.editionShown)")
        print("BEGINNER-INVENTORY \(name) optimisticComfortCeiling=\(day.strictComfortSlotsCeiling)/\(day.observedVideoSlots) optimisticComfortOrEasierCeiling=\(day.usableSlotsCeiling)/\(day.observedVideoSlots) distinctComfortCreatorSlots=\(day.comfortWitness.count)/\(day.observedVideoSlots) observedComfort=\(observedComfort)/\(day.observedVideoSlots) observedComfortOrEasier=\(day.shownComfortOrEasier)/\(day.observedVideoSlots) flow=\(flow) flowMean=\(mean)")
        print("BEGINNER-INVENTORY \(name) comfortWitness=\(day.comfortWitness) witnessDomains=\(day.witnessDomains)")
    }

    @Test func developmentInventorySensitivityKeepsTheOrdinaryScorer() async throws {
        let base = BeginnerInventoryPartition.development(SimWorld.french)
        let edition = shortEdition(over: base)
        let editionIDs = Set(edition.map(\.feedId))
        let ordinary = await run(base)
        let available = await run(base.withInventory(base.items + edition))
        let unavailable = await run(withoutEasyVideos(base))
        let original = try dayOne(ordinary, editionIDs: editionIDs)
        let expanded = try dayOne(available, editionIDs: editionIDs)
        let empty = try dayOne(unavailable, editionIDs: editionIDs)
        report("original", ordinary, original)
        report("available", available, expanded)
        report("empty", unavailable, empty)
        #expect(edition.count == 24)
        #expect(original.editionReturned == 0 && empty.editionReturned == 0)
        #expect(expanded.editionReturned > 0)
        #expect(original.responseIDs == empty.responseIDs)
        #expect(empty.comfort == 0 && empty.easy == 0 && empty.usableSlotsCeiling == 0)
        #expect(empty.shownComfortOrEasier == 0 && empty.comfortWitness.isEmpty)
        #expect(unavailable.sessions.first?.cards.isEmpty == false)
        #expect(original.knownTruth == original.mediaCount)
        #expect(expanded.knownTruth == expanded.mediaCount)
        #expect(empty.knownTruth == empty.mediaCount)
        #expect(original.observedVideoSlots > 0 && expanded.observedVideoSlots > 0)
        #expect(original.strictComfortSlotsCeiling == original.observedVideoSlots)
        #expect(original.comfortWitness.count == original.observedVideoSlots)
        #expect(expanded.comfortWitness.count == expanded.observedVideoSlots)
    }

    @Test func sourceGroupedPartitionsPreserveOrderAndStableIdentity() throws {
        let full = SimWorld.french
        let dev = BeginnerInventoryPartition.development(full)
        let holdout = BeginnerInventoryPartition.holdout(full)
        let devIDs = Set(dev.items.map(\.feedId))
        let holdoutIDs = Set(holdout.items.map(\.feedId))
        #expect(!devIDs.isEmpty && !holdoutIDs.isEmpty)
        #expect(devIDs.isDisjoint(with: holdoutIDs) && devIDs.count + holdoutIDs.count == full.items.count)
        #expect(Set(dev.items.map(\.creator)).isDisjoint(with: Set(holdout.items.map(\.creator))))
        for cohort in [dev, holdout] {
            let ids = Set(cohort.items.map(\.feedId))
            #expect(cohort.items.map(\.feedId) == full.items.map(\.feedId).filter { ids.contains($0) })
            #expect(cohort.items.allSatisfy { cohort.item(feedId: $0.feedId) == $0 })
        }
    }
}
