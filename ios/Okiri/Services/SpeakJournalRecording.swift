import AVFoundation
import Foundation

/// Holds session-owned temporary files across chunk rollover. A normal close takes
/// ownership; cancelling drops the separate local files along with the capture.
@MainActor
enum SpeakJournalRecording {
    private static var parts: [String: [URL]] = [:]

    static func begin(_ sessionID: String) {
        discard(sessionID)
        parts[sessionID] = []
    }

    static func keepPart(_ url: URL, sessionID: String) -> Bool {
        guard parts[sessionID] != nil else { return false }
        parts[sessionID]?.append(url)
        return true
    }

    static func discard(_ sessionID: String) {
        for url in parts.removeValue(forKey: sessionID) ?? [] { try? FileManager.default.removeItem(at: url) }
    }

    /// The returned temporary AAC is owned by the caller. Composing never uses a
    /// provider or the recogniser's bytes, so a failed upload cannot lose audio.
    static func takeRecording(_ sessionID: String) async -> URL? {
        guard let sources = parts.removeValue(forKey: sessionID), !sources.isEmpty else { return nil }
        if sources.count == 1 { return sources[0] }
        let output = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString).appendingPathExtension("m4a")
        defer {
            for source in sources { try? FileManager.default.removeItem(at: source) }
        }
        do {
            try await archiveAudio(sourceFiles: sources, destination: output)
            return output
        } catch {
            try? FileManager.default.removeItem(at: output)
            return nil
        }
    }

    static func highlight(source: URL, destination: URL, seconds: Range<Double>) async throws {
        try await archiveAudio(sourceFiles: [source], destination: destination, seconds: seconds)
    }

    private static func archiveAudio(sourceFiles: [URL], destination: URL, seconds: Range<Double>? = nil) async throws {
        let composition = AVMutableComposition()
        guard let outputTrack = composition.addMutableTrack(withMediaType: .audio, preferredTrackID: kCMPersistentTrackID_Invalid) else {
            throw RecordingError.noAudio
        }
        var cursor = CMTime.zero
        for url in sourceFiles {
            let asset = AVURLAsset(url: url)
            guard let track = try await asset.loadTracks(withMediaType: .audio).first else { continue }
            let available = try await track.load(.timeRange)
            let range: CMTimeRange
            if let seconds {
                let requested = CMTimeRange(start: CMTime(seconds: seconds.lowerBound, preferredTimescale: 600),
                                            end: CMTime(seconds: seconds.upperBound, preferredTimescale: 600))
                range = available.intersection(requested)
            } else {
                range = available
            }
            guard range.isValid, range.duration > .zero else { continue }
            try outputTrack.insertTimeRange(range, of: track, at: cursor)
            cursor = cursor + range.duration
        }
        guard cursor > .zero,
              let exporter = AVAssetExportSession(asset: composition, presetName: AVAssetExportPresetAppleM4A) else {
            throw RecordingError.noAudio
        }
        try await exporter.export(to: destination, as: .m4a)
    }

    private enum RecordingError: Error { case noAudio }
}
