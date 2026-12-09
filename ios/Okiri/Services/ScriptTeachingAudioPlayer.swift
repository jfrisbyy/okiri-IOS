import Foundation
import AVFoundation

/// Plays one reviewed script cue to its end (or its trimmed duration) and reports whether it finished.
@MainActor
enum ScriptTeachingAudioPlayer {
    static func play(_ cue: ScriptTeachingAudio) async -> Bool {
        guard let url = cue.url else { return false }
        let item = AVPlayerItem(url: url)
        if let duration = cue.duration, duration.isFinite, duration > 0 {
            item.forwardPlaybackEndTime = CMTime(seconds: duration, preferredTimescale: 600)
        }
        let player = AVPlayer(playerItem: item)
        player.play()
        defer { player.pause() }

        let clock = ContinuousClock()
        let deadline = clock.now + .seconds(Tuning.scriptTeachingCueTimeoutSeconds)
        while clock.now < deadline && !Task.isCancelled {
            if item.status == .failed { return false }
            let duration = cue.duration ?? item.duration.seconds
            let position = player.currentTime().seconds
            if item.status == .readyToPlay, duration.isFinite, position.isFinite,
               position > 0, position >= duration - min(Tuning.scriptTeachingCueEndToleranceSeconds, duration / 4) { return true }
            do { try await Task.sleep(for: .milliseconds(Tuning.scriptTeachingCuePollMilliseconds)) }
            catch { return false }
        }
        return false
    }
}
