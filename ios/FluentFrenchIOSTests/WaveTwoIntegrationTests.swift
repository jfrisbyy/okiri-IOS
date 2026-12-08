//
//  WaveTwoIntegrationTests.swift
//  FluentFrenchIOSTests
//
//  Wave-2 integration: FE-6's comprehension zones reach FE-12's flow controller
//  through `FeedComprehensionZoneEstimator`, with the level stub for items that
//  carry no lexical profile. Synthetic ids, bands and "w<n>" forms only; runs for
//  French and the synthetic "xx".
//

import Foundation
import Testing
@testable import FluentFrenchIOS

@MainActor
struct WaveTwoIntegrationTests {

    private func snapshot(_ language: TargetLanguageConfig, bands: [Double]) -> VocabularySnapshot {
        VocabularySnapshot(languageCode: language.code, day: 0, level: .A2, bandKnown: bands, trackedKnown: [:],
                           proven: [], learningLemmaIds: [])
    }

    private func lex(_ entries: [(id: Int, count: Int, band: Int)]) -> FeedLexProfile {
        FeedLexProfile(lemmaIds: entries.map(\.id), counts: entries.map(\.count), bands: entries.map(\.band),
                       forms: Dictionary(uniqueKeysWithValues: entries.map { ("w\($0.id)", $0.id) }), wps: nil, sps: nil)
    }

    private func item(_ id: String, level: CEFRLevel?) -> FeedItem {
        FeedItem(id: "news:\(id)", kind: .news, topic: .news, level: level, title: "t-\(id)",
                 source: FeedSource(creator: "outlet-\(id)", platform: .news, url: nil))
    }

    @Test func everyComprehensionZoneMapsOntoAFlowZone() {
        #expect(FeedSlotZone(ComprehensionZone.comfort) == .comfort)
        #expect(FeedSlotZone(ComprehensionZone.stretch) == .stretch)
        #expect(FeedSlotZone(ComprehensionZone.harder) == .hard)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func coverageDecidesTheZoneAndTheLevelStubCoversTheRest(_ language: TargetLanguageConfig) {
        let snap = snapshot(language, bands: [1, 1, 0.5, 0.1, 0.05, 0.02, 0.01, 0.01])
        let context = Comprehensibility.context(config: language, level: .A2)
        let easy = item("easy", level: .C1)      // stated far above, but every word is known
        let hard = item("hard", level: .A1)      // stated at level, but mostly rare words
        let plain = item("plain", level: .B1)    // no profile: the level stub decides
        let profiles = [
            easy.id: lex([(1, 40, 1), (2, 30, 2)]),
            hard.id: lex([(1, 2, 1), (3, 10, 4), (4, 10, 5), (5, 10, 6)]),
        ]
        let fallback = FeedLevelZoneEstimator(level: .A2)
        let zones = FeedComprehensionZoneEstimator(snapshot: snap, context: context, profiles: profiles, fallback: fallback)
        #expect(zones.zone(for: easy) == .comfort)
        #expect(zones.zone(for: hard) == .hard)
        #expect(zones.zone(for: plain) == fallback.zone(for: plain))
        #expect(zones.zone(for: plain) == .stretch)
    }
}
