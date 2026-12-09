import AVFoundation
import Foundation
import SwiftUI

nonisolated struct SpeechPCMFrame: Sendable {
    let samples: Data
    let sampleRate: Double
}

/// All callbacks are bound to the identity validated by VoiceRecorder.
@MainActor
struct SpeechLiveTransport {
    let permission: () async -> Bool
    let input: SpeechLiveInput
    let open: (SpeechCaptureIdentity, @escaping @MainActor (SpeechCaptureIdentity) -> Void) -> Bool
    let send: (SpeechCaptureIdentity, SpeechPCMFrame) -> Void
    let finish: (SpeechCaptureIdentity) async -> TranscriptionOutcome
    let cancel: (SpeechCaptureIdentity) -> Void
}

@MainActor
struct SpeechLiveInput {
    let start: () throws -> AsyncStream<SpeechPCMFrame>
    let stop: () -> Void

    static func voiceProcessing() -> Self {
        let microphone = TalkVoiceProcessingInput()
        return Self(start: { try microphone.start() }, stop: { microphone.stop() })
    }
}

/// Native sample rate, mono Float32 PCM. The transport owns provider encoding.
/// This input owns the audio session only while its engine is running.
@MainActor
private final class TalkVoiceProcessingInput {
    private var engine: AVAudioEngine?
    private var frames: AsyncStream<SpeechPCMFrame>.Continuation?
    private var hasTap = false

    func start() throws -> AsyncStream<SpeechPCMFrame> {
        stop()
        guard AVAudioApplication.shared.recordPermission == .granted else {
            throw VoiceRecorder.StartFailure.unavailable(.permissionDenied)
        }
        let session = AVAudioSession.sharedInstance()
        let engine = AVAudioEngine()
        self.engine = engine
        do {
            try session.setCategory(.playAndRecord, mode: .voiceChat, options: [.defaultToSpeaker, .allowBluetooth])
            try session.setActive(true)
            let input = engine.inputNode
            try input.setVoiceProcessingEnabled(true)
            let native = input.outputFormat(forBus: 0)
            guard native.sampleRate > 0, native.channelCount > 0,
                  let format = AVAudioFormat(commonFormat: .pcmFormatFloat32, sampleRate: native.sampleRate,
                                             channels: 1, interleaved: false) else {
                throw VoiceRecorder.StartFailure.audioSessionFailed
            }
            let (stream, frames) = AsyncStream.makeStream(of: SpeechPCMFrame.self, bufferingPolicy: .bufferingNewest(8))
            self.frames = frames
            let sampleRate = format.sampleRate
            input.installTap(onBus: 0, bufferSize: 1024, format: format) { buffer, _ in
                guard let samples = buffer.floatChannelData?[0], buffer.frameLength > 0 else { return }
                let bytes = Data(bytes: samples, count: Int(buffer.frameLength) * MemoryLayout<Float>.stride)
                frames.yield(SpeechPCMFrame(samples: bytes, sampleRate: sampleRate))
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
        VoiceRecorder.releaseAudioSession()
    }
}

/// The Learn → Talk entry reads this adapter from its environment. The shipped
/// environment is empty until there is an approved live route and provider.
@MainActor
struct TalkCallAudio {
    let isReplay: Bool
    let allowsLive: (SpeechCaptureScope) -> Bool
    let join: TalkLiveJoinAdapter
    let voice: (TalkLiveTicket, SpeechCaptureScope, CEFRLevel) -> SpeechLiveTransport
    let reply: (TalkLiveTicket?, [ChatTurn]) async -> Result<ConverseReply, TalkServiceFailure>
    var interruptReply: ((TalkLiveTicket) -> Void)? = nil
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
