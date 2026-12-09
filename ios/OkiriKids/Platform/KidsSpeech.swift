//
//  KidsSpeech.swift
//  OkiriKids
//
//  On-device speech for "say it" games (docs/okiri-kids-spec.md §2.1, §5.8; kid-safe-voice-stack.md §1.2).
//  - Recognition runs ON THE DEVICE ONLY (`requiresOnDeviceRecognition = true`). If the device can't
//    recognise the language on device, `availability` says so and the game falls back to taps.
//  - Audio buffers go straight from the microphone into the recogniser in memory. Nothing is written to
//    disk, kept, or sent anywhere; the transcript is matched against the expected answer and dropped.
//  - The permission prompts are only ever triggered from the parent area (behind the parental gate).
//  - `contextualStrings` narrows recognition to the expected words (closed-set, lenient for children).
//

import AVFoundation
import Foundation
import Observation
import Speech

@Observable
final class KidsSpeech {
    enum Availability: Equatable {
        case ready
        case needsPermission      // a grown-up can allow it in the parent area
        case denied               // permission refused; taps only
        case unsupported          // no on-device recogniser for this language on this device
    }

    private(set) var isListening = false

    private let audioEngine = AVAudioEngine()
    private var request: SFSpeechAudioBufferRecognitionRequest?
    private var task: SFSpeechRecognitionTask?
    private var stopWork: DispatchWorkItem?
    private var completion: ((String?) -> Void)?
    private var bestTranscript: String?

    /// Locale identifiers for the languages Kids ships; the recogniser needs a region.
    static func locale(for language: String) -> Locale {
        switch language {
        case "fr": return Locale(identifier: "fr-FR")
        case "es": return Locale(identifier: "es-ES")
        case "de": return Locale(identifier: "de-DE")
        case "it": return Locale(identifier: "it-IT")
        case "pt": return Locale(identifier: "pt-BR")
        default: return Locale(identifier: language)
        }
    }

    func availability(language: String) -> Availability {
        guard let recognizer = SFSpeechRecognizer(locale: Self.locale(for: language)),
              recognizer.supportsOnDeviceRecognition else { return .unsupported }
        switch SFSpeechRecognizer.authorizationStatus() {
        case .authorized:
            switch AVAudioApplication.shared.recordPermission {
            case .granted: return .ready
            case .denied: return .denied
            default: return .needsPermission
            }
        case .notDetermined: return .needsPermission
        default: return .denied
        }
    }

    /// Asks iOS for speech + microphone permission. Call ONLY from the parent area.
    func requestPermission() async -> Bool {
        guard await Self.speechAuthorization() == .authorized else { return false }
        switch AVAudioApplication.shared.recordPermission {
        case .granted: return true
        case .denied: return false
        default: return await AVAudioApplication.requestRecordPermission()
        }
    }

    private nonisolated static func speechAuthorization() async -> SFSpeechRecognizerAuthorizationStatus {
        await withCheckedContinuation { cont in
            SFSpeechRecognizer.requestAuthorization { cont.resume(returning: $0) }
        }
    }

    /// Listens for one short answer (up to `maxSeconds`) and returns the best on-device transcript,
    /// or nil when nothing was heard or recognition is not possible. Never throws at the child.
    func listenOnce(language: String, expected: [String], maxSeconds: Double,
                    completion: @escaping (String?) -> Void) {
        stop()
        guard availability(language: language) == .ready,
              let recognizer = SFSpeechRecognizer(locale: Self.locale(for: language)),
              recognizer.isAvailable else {
            completion(nil)
            return
        }
        let request = SFSpeechAudioBufferRecognitionRequest()
        request.requiresOnDeviceRecognition = true      // never leaves the device
        request.shouldReportPartialResults = true
        request.contextualStrings = expected
        request.addsPunctuation = false
        request.taskHint = .confirmation
        self.request = request
        self.completion = completion
        self.bestTranscript = nil

        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playAndRecord, mode: .measurement, options: [.duckOthers, .defaultToSpeaker])
            try session.setActive(true, options: .notifyOthersOnDeactivation)
            let input = audioEngine.inputNode
            let format = input.outputFormat(forBus: 0)
            input.removeTap(onBus: 0)
            input.installTap(onBus: 0, bufferSize: 1024, format: format, block: Self.tapBlock(feeding: request))
            audioEngine.prepare()
            try audioEngine.start()
        } catch {
            finish(nil)
            return
        }
        isListening = true
        task = recognizer.recognitionTask(with: request, resultHandler: Self.resultHandler { [weak self] text, done in
            Task { @MainActor in
                guard let self else { return }
                if let text, !text.isEmpty { self.bestTranscript = text }
                if done { self.finish(self.bestTranscript) }
            }
        })
        let work = DispatchWorkItem { [weak self] in
            Task { @MainActor in self?.endAudio() }
        }
        stopWork = work
        DispatchQueue.main.asyncAfter(deadline: .now() + maxSeconds, execute: work)
    }

    /// Stops the microphone; the recogniser then delivers its final result.
    func endAudio() {
        guard isListening else { return }
        audioEngine.stop()
        audioEngine.inputNode.removeTap(onBus: 0)
        request?.endAudio()
        isListening = false
        // If no final result arrives promptly, finish with what we have.
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            Task { @MainActor in
                guard let self, self.completion != nil else { return }
                self.finish(self.bestTranscript)
            }
        }
    }

    func stop() {
        stopWork?.cancel()
        if audioEngine.isRunning {
            audioEngine.stop()
            audioEngine.inputNode.removeTap(onBus: 0)
        }
        task?.cancel()
        task = nil
        request = nil
        isListening = false
        completion = nil
        bestTranscript = nil
    }

    // Built outside the main actor: iOS calls these on its own audio / recognition queues.

    /// Feeds microphone buffers straight into the in-memory recognition request. Nothing is stored.
    private nonisolated static func tapBlock(feeding request: SFSpeechAudioBufferRecognitionRequest) -> AVAudioNodeTapBlock {
        nonisolated(unsafe) let request = request
        return { buffer, _ in request.append(buffer) }
    }

    private nonisolated static func resultHandler(
        _ report: @escaping @Sendable (String?, Bool) -> Void
    ) -> (SFSpeechRecognitionResult?, Error?) -> Void {
        return { result, error in
            report(result?.bestTranscription.formattedString, (result?.isFinal ?? false) || error != nil)
        }
    }

    private func finish(_ transcript: String?) {
        let done = completion
        completion = nil
        stopWork?.cancel()
        if audioEngine.isRunning {
            audioEngine.stop()
            audioEngine.inputNode.removeTap(onBus: 0)
        }
        task?.cancel()
        task = nil
        request = nil
        isListening = false
        bestTranscript = nil
        try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
        done?(transcript)
    }
}
