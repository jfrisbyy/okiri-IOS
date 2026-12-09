#if DEBUG
import AVFoundation
import Foundation
import SwiftUI

/// Seeds synthetic content into an isolated on-device directory for the normal
/// Profile archive journey on the simulator. No microphone or provider is used.
struct SpeakArchiveReplayLaunchView: View {
    struct Options {
        let id: UUID
        let seed: Bool
        let replayDeletedAnalysis: Bool
    }

    static var options: Options? {
        let arguments = ProcessInfo.processInfo.arguments
        guard let index = arguments.firstIndex(of: "-test-speak-archive"),
              arguments.indices.contains(index + 1),
              let id = UUID(uuidString: arguments[index + 1]) else { return nil }
        return Options(id: id, seed: arguments.contains("-seed-speak-archive"),
                       replayDeletedAnalysis: arguments.contains("-retry-deleted-journal-analysis"))
    }

    let options: Options
    @State private var store: AppStore
    @State private var archive: SpeakArchive
    @State private var phase: Phase = .loading

    private enum Phase {
        case loading
        case ready
        case failed
    }

    init(options: Options) {
        self.options = options
        let store = AppStore(persistence: nil)
        store.guestRecordIdCache = options.id.uuidString
        _store = State(initialValue: store)
        let cache = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first
            ?? FileManager.default.temporaryDirectory
        let directory = cache.appendingPathComponent("SpeakArchiveReplay", isDirectory: true)
            .appendingPathComponent(options.id.uuidString, isDirectory: true)
        _archive = State(initialValue: SpeakArchive(root: directory))
    }

    var body: some View {
        Group {
            switch phase {
            case .loading:
                ProgressView()
            case .ready:
                ProfileView(isTab: true)
            case .failed:
                Text("Speak archive fixture could not be prepared.")
            }
        }
        .environment(store)
        .environment(\.speakArchive, archive)
        .task { await prepare() }
    }

    private func prepare() async {
        guard phase == .loading else { return }
        let context = store.speakJournalContext
        let key = SpeakArchiveKey(ownerID: context.ownerID, language: context.targetLanguage, sessionID: "synthetic-french-journal")
        do {
            if options.seed {
                try await seed(key)
            } else if options.replayDeletedAnalysis {
                let delayed = SpeakAnalysis(sessionId: key.sessionID)
                let updated = try await archive.applyAnalysis(key: key, generation: 1, analysis: delayed)
                guard updated == nil else {
                    phase = .failed
                    return
                }
            }
            phase = .ready
        } catch {
            phase = .failed
        }
    }

    private func seed(_ key: SpeakArchiveKey) async throws {
        let words = ["Bonjour", "ceci", "est", "un", "journal", "de", "test", "privé"]
        let startedAt = Date().addingTimeInterval(-30)
        let session = SpeakSession(id: key.sessionID, language: key.language, nativeLanguage: "en", level: .A2,
                                   mode: .speech, activity: .journal, route: .ownPipeline, startedAt: startedAt,
                                   endedAt: startedAt.addingTimeInterval(25), endedBy: .swipe,
                                   words: words.enumerated().map {
                                       let start = Double($0.offset) * 0.4
                                       return SpokenWord(index: $0.offset, text: $0.element, start: start, end: start + 0.3,
                                                         confidence: 0.99, lang: .target)
                                   },
                                   sentences: [SpeakWordRange(0, words.count - 1)], audioSeconds: 8)
        let audio = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
            .appendingPathExtension("m4a")
        defer { try? FileManager.default.removeItem(at: audio) }
        try writeTone(at: audio)
        try await archive.finish(key: key, generation: 1, session: session, recordingURL: audio, analysisPending: true)
    }

    private func writeTone(at url: URL) throws {
        let settings: [String: Any] = [AVFormatIDKey: kAudioFormatMPEG4AAC, AVSampleRateKey: 16_000.0,
                                       AVNumberOfChannelsKey: 1, AVEncoderBitRateKey: 24_000]
        let file = try AVAudioFile(forWriting: url, settings: settings)
        let frameCount: AVAudioFrameCount = 128_000
        guard let buffer = AVAudioPCMBuffer(pcmFormat: file.processingFormat, frameCapacity: frameCount),
              let data = buffer.floatChannelData?.pointee else {
            throw CocoaError(.fileWriteUnknown)
        }
        buffer.frameLength = frameCount
        for frame in 0..<Int(frameCount) {
            data[frame] = 0.05 * sin(Float(frame) * 2 * .pi * 440 / 16_000)
        }
        try file.write(from: buffer)
    }
}
#endif
