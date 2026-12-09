import AVFoundation
import Foundation
import SwiftUI

extension TalkCallAudio {
    /// The native entry uses the same scoped transport as the local test host.
    static func nativeProvider(_ adapter: TalkProviderAdapter) -> Self {
        let clips = TalkClipPlayer()
        return provider(adapter, input: .voiceProcessing(), permission: {
            switch AVAudioApplication.shared.recordPermission {
            case .granted: return true
            case .denied: return false
            default: return await AVAudioApplication.requestRecordPermission()
            }
        }, playback: TalkReplyPlayback(
            play: { await clips.play($0, started: $1) },
            stop: { clips.stop(reply: $0) }
        ))
    }
}

extension SpeechLiveInput {
    static func voiceProcessing() -> Self {
        let microphone = TalkVoiceProcessingInput()
        return Self(start: { try microphone.start() }, stop: { microphone.stop() })
    }
}

/// Both the mic and the reply player use the voice-chat category. The last
/// owner restores the playback category used by the rest of the app.
@MainActor
private final class TalkNativeAudioSession {
    static let shared = TalkNativeAudioSession()
    private var holds: Set<UUID> = []

    func acquire() throws -> UUID {
        if holds.isEmpty {
            let session = AVAudioSession.sharedInstance()
            do {
                try session.setCategory(.playAndRecord, mode: .voiceChat, options: [.defaultToSpeaker, .allowBluetooth])
                try session.setActive(true)
            } catch {
                VoiceRecorder.releaseAudioSession()
                throw error
            }
        }
        let id = UUID()
        holds.insert(id)
        return id
    }

    func release(_ id: UUID) {
        if holds.remove(id) != nil, holds.isEmpty {
            VoiceRecorder.releaseAudioSession()
        }
    }
}

/// Native sample rate, mono Float32 PCM. The transport owns provider encoding.
@MainActor
private final class TalkVoiceProcessingInput {
    private var engine: AVAudioEngine?
    private var frames: AsyncStream<SpeechPCMFrame>.Continuation?
    private var hasTap = false
    private var audioSessionHold: UUID?

    func start() throws -> AsyncStream<SpeechPCMFrame> {
        stop()
        guard AVAudioApplication.shared.recordPermission == .granted else {
            throw VoiceRecorder.StartFailure.unavailable(.permissionDenied)
        }
        let engine = AVAudioEngine()
        self.engine = engine
        do {
            audioSessionHold = try TalkNativeAudioSession.shared.acquire()
            let input = engine.inputNode
            try input.setVoiceProcessingEnabled(true)
            let native = input.outputFormat(forBus: 0)
            guard native.sampleRate > 0, native.channelCount > 0,
                  native.commonFormat == .pcmFormatFloat32, !native.isInterleaved else {
                throw VoiceRecorder.StartFailure.audioSessionFailed
            }
            let (stream, frames) = AsyncStream.makeStream(of: SpeechPCMFrame.self, bufferingPolicy: .bufferingNewest(8))
            self.frames = frames
            // Keep the selected speaker or headset route's actual bus format.
            // The first channel supplies the transport's mono PCM contract.
            input.installTap(onBus: 0, bufferSize: 1024, format: nil) { buffer, _ in
                guard let samples = buffer.floatChannelData?[0], buffer.frameLength > 0 else { return }
                let bytes = Data(bytes: samples, count: Int(buffer.frameLength) * MemoryLayout<Float>.stride)
                frames.yield(SpeechPCMFrame(samples: bytes, sampleRate: buffer.format.sampleRate))
            }
            hasTap = true
            engine.prepare()
            try engine.start()
            return stream
        } catch {
            stop()
            throw error
        }
    }

    func stop() {
        guard let engine else { return }
        engine.stop()
        if hasTap { engine.inputNode.removeTap(onBus: 0) }
        hasTap = false
        frames?.finish()
        frames = nil
        self.engine = nil
        if let audioSessionHold { TalkNativeAudioSession.shared.release(audioSessionHold) }
        audioSessionHold = nil
    }
}

/// One acknowledged clip per playback sink. Resolve the caller even when
/// AVAudioPlayer.stop() delivers no completion callback.
@MainActor
private final class TalkClipPlayer {
    private struct Clip {
        let id: UUID
        let reply: Int
        let player: AVAudioPlayer
        let delegate: TalkClipDelegate
        let audioSessionHold: UUID
        let interruption: NSObjectProtocol
        let completion: CheckedContinuation<TalkReplyPlaybackResult, Never>
    }

    private var clip: Clip?

    func play(_ frame: TalkReplyAudioFrame<Int>,
              started: @MainActor () -> Void) async -> TalkReplyPlaybackResult {
        guard !Task.isCancelled, clip == nil else { return .interrupted }
        let player: AVAudioPlayer
        let audioSessionHold: UUID
        do {
            player = try AVAudioPlayer(data: frame.data)
            audioSessionHold = try TalkNativeAudioSession.shared.acquire()
        } catch {
            return .failed
        }

        let id = UUID()
        let delegate = TalkClipDelegate { [weak self] succeeded in
            self?.complete(id, as: succeeded ? .played : .failed)
        }
        player.delegate = delegate
        return await withTaskCancellationHandler {
            await withCheckedContinuation { completion in
                let interruption = NotificationCenter.default.addObserver(
                    forName: AVAudioSession.interruptionNotification,
                    object: AVAudioSession.sharedInstance(),
                    queue: .main
                ) { [weak self] note in
                    guard let raw = note.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt,
                          AVAudioSession.InterruptionType(rawValue: raw) == .began else { return }
                    let sink = self
                    Task { @MainActor in sink?.complete(id, as: .interrupted) }
                }
                clip = Clip(id: id, reply: frame.id, player: player, delegate: delegate, audioSessionHold: audioSessionHold,
                            interruption: interruption, completion: completion)
                if Task.isCancelled {
                    complete(id, as: .interrupted)
                } else if player.prepareToPlay(), player.play() {
                    started()
                } else {
                    complete(id, as: .failed)
                }
            }
        } onCancel: {
            Task { @MainActor in self.complete(id, as: .interrupted) }
        }
    }

    func stop(reply: Int) {
        guard let clip, clip.reply == reply else { return }
        complete(clip.id, as: .interrupted)
    }

    private func complete(_ id: UUID, as result: TalkReplyPlaybackResult) {
        guard let clip, clip.id == id else { return }
        self.clip = nil
        clip.player.delegate = nil
        clip.player.stop()
        NotificationCenter.default.removeObserver(clip.interruption)
        TalkNativeAudioSession.shared.release(clip.audioSessionHold)
        clip.completion.resume(returning: result)
    }
}

/// The delegate retains its own clip callback even if the player has retired.
private final class TalkClipDelegate: NSObject, AVAudioPlayerDelegate {
    private nonisolated let complete: @MainActor @Sendable (Bool) -> Void

    init(complete: @escaping @MainActor @Sendable (Bool) -> Void) {
        self.complete = complete
    }

    nonisolated func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        Task { @MainActor in complete(flag) }
    }

    nonisolated func audioPlayerDecodeErrorDidOccur(_ player: AVAudioPlayer, error: Error?) {
        Task { @MainActor in complete(false) }
    }
}

private struct TalkCallAudioKey: EnvironmentKey {
    static let defaultValue: TalkCallAudio? = nil
}

extension EnvironmentValues {
    var talkCallAudio: TalkCallAudio? {
        get { self[TalkCallAudioKey.self] }
        set { self[TalkCallAudioKey.self] = newValue }
    }
}
