#if DEBUG
import Foundation
import SwiftUI

/// Opens the ordinary Learn surface with an in-memory account and local Talk provider.
struct TalkReplayLaunchView: View {
    @State private var store = AppStore(persistence: nil, languageRegistry: [.french, syntheticSpanish],
                                        allowsSyntheticLanguages: true)
    @State private var replay = TalkCallReplay()
    @State private var selected: FeedItem?

    var body: some View {
        Group {
            if ProcessInfo.processInfo.arguments.contains("-test-talk-feed"),
               let scenario = ConverseScenario.all.first(where: { $0.id == "cafe" }) {
                let scene = FeedScenes.scene(.talk, scenario: scenario, conceptId: "replay",
                                             conceptName: scenario.title, isRefresher: false)
                let item = FeedScenes.item(scene, level: .A1, dayKey: "replay", tag: nil, language: .french)
                FeedTalkSceneCard(item: item, scene: scene,
                                  insets: FeedChromeInsets(top: 32, bottom: 32, safeBottom: 0),
                                  onDoubleTap: {}, onPickUp: { selected = item })
                    .fullScreenCover(item: $selected) { item in
                        FeedTalkCallView(item: item, onClose: { selected = nil })
                    }
            } else {
                LearnView(onClose: {})
            }
        }
            .environment(store)
            .environment(\.talkCallAudio, replay.audio(
                scopeIsCurrent: { scope in
                    store.speechCaptureScope(origin: scope.origin, sessionID: scope.sessionID) == scope
                },
                onLanguageChange: { _ = store.switchTargetLanguage(to: "es") },
                onLearnerChange: { _ = store.beginSession(userId: UUID().uuidString) }
            ))
    }
}

/// A switchable fixture language without authored curriculum or provider approval.
private let syntheticSpanish = TargetLanguageConfig(
    code: "es", displayName: "Spanish", allowedVarieties: [], regionCode: "ES",
    relevanceLanguage: "es", regionName: "Spain", chartCategoryIds: [], shortsQueries: [],
    newsCategories: [], newsQueries: [:], newsApiLanguage: nil, asrLocale: nil, ttsLocale: nil,
    tokenizerId: "synthetic", bandEdges: [], vocabularyTargets: [:], supportByLevel: [:],
    coverageWindows: nil, capabilities: [],
    // Since the script line a store admits a target only with a versioned profile whose activation
    // surfaces are ready; a synthetic one is accepted because the store above allows synthetic languages.
    profile: TargetLanguageProfile(
        code: "es", displayName: "Spanish", configVersion: "talk-replay-config-v1",
        packVersion: "talk-replay-pack-v1", provenance: .synthetic, textLanguageTag: "es",
        rightToLeft: false, analyzerID: nil, capabilities: [],
        surfaces: Dictionary(uniqueKeysWithValues: TargetSurface.activationRequirements.map {
            ($0.rawValue, SurfaceEvidence(status: .ready, reason: "Talk replay test host"))
        })
    )
)
#endif
