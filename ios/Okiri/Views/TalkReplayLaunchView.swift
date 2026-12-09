#if DEBUG
import Foundation
import SwiftUI

/// Opens the ordinary Learn surface with an in-memory account and local Talk provider.
struct TalkReplayLaunchView: View {
    @State private var store = AppStore(persistence: nil, languageRegistry: [.french, syntheticSpanish])
    @State private var replay = TalkCallReplay()

    var body: some View {
        LearnView(onClose: {})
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
    coverageWindows: nil, capabilities: []
)
#endif
