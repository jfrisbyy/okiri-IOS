#if DEBUG
import Foundation
import SwiftUI

@MainActor
final class SpeakJournalReplayConfiguration {
    let journal: SpeakJournal

    init() {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent("SpeakJournalReplay-\(UUID())", isDirectory: true)
        journal = SpeakJournal(assist: SpeakJournalAssist(segment: { request, _, authorized in
            guard authorized() else { return nil }
            return SpanDetectionResponse(spans: [], sessionId: request.sessionId, generation: request.generation,
                                         revision: request.revision, range: request.range)
        }, bridge: { request, _, authorized in
            // Leave time for the recorder to deliver the next sentence while the
            // earlier request is pending, then let the normal view display it.
            try await Task.sleep(for: .milliseconds(1200))
            guard authorized(), request.span == "hardware store" else { throw CancellationError() }
            return SpeakJournalReplay.bridgeResponse
        }), archive: SpeakArchive(root: root), localLanguageID: { nil })
    }

    static func context(from context: SpeakJournalContext) -> SpeakJournalContext {
        SpeakJournalContext(ownerID: context.ownerID, targetLanguage: context.targetLanguage,
                            nativeLanguage: context.nativeLanguage, level: context.level,
                            processingConsent: ConsentRecord(version: 1, grantedAt: Date(timeIntervalSince1970: 0)),
                            trainingConsent: nil, assignmentContextID: context.assignmentContextID, activation: context.activation)
    }
}

private struct SpeakJournalReplayKey: EnvironmentKey {
    static let defaultValue: SpeakJournalReplayConfiguration? = nil
}

extension EnvironmentValues {
    var speakJournalReplay: SpeakJournalReplayConfiguration? {
        get { self[SpeakJournalReplayKey.self] }
        set { self[SpeakJournalReplayKey.self] = newValue }
    }
}

/// Fixed inventory for the real Feed prompt card, or the normal Learn screen.
/// The journal recorder receives synthetic packets through its scoped input.
struct SpeakJournalReplayLaunchView: View {
    enum Entry: String { case learn, feed }

    static var entry: Entry? {
        let args = ProcessInfo.processInfo.arguments
        guard let index = args.firstIndex(of: "-test-speak-journal"), args.indices.contains(index + 1) else { return nil }
        return Entry(rawValue: args[index + 1])
    }

    let entry: Entry
    @State private var store: AppStore
    @State private var replay = SpeakJournalReplayConfiguration()
    @State private var prompt: SpeakingPrompt?

    init(entry: Entry) {
        self.entry = entry
        let store = AppStore(persistence: nil)
        store.guestRecordIdCache = UUID().uuidString
        _store = State(initialValue: store)
    }

    var body: some View {
        Group {
            switch entry {
            case .learn:
                LearnView(onClose: {})
            case .feed:
                if let item = feedItem {
                    FeedSpeakPromptCard(item: item, targetName: store.currentTargetLanguage.displayName, insets: FeedChromeInsets(top: 32, bottom: 32, safeBottom: 0),
                                        onDoubleTap: {}) { prompt = item.speakPrompt }
                        .fullScreenCover(item: $prompt) { selected in
                            SpeakView(onClose: { prompt = nil }, initialPrompt: selected)
                        }
                }
            }
        }
        .environment(store)
        .environment(\.speakJournalReplay, replay)
    }

    private var feedItem: FeedItem? {
        var random = LessonRandom(seed: 4)
        return FeedInserts.speakPrompts(level: .A2, stretch: false, language: .french, rng: &random)
            .first { $0.id == "speak:d1" }
    }
}
#endif
