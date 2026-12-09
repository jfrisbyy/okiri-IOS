//
//  VoiceRecorder.swift
//  Okiri
//
//  Records short microphone clips for speech-to-text with a hard cap on their
//  length (E16), and tells the surfaces exactly why the microphone cannot be
//  used when it cannot (E14): permission denied, no transcription key, or no
//  input device — three distinct `MicAvailability` states, never a generic
//  "install elsewhere" notice. Recorded audio is transcribed with `SpeechToText`.
//

import AVFoundation
import Foundation
import Observation

@MainActor
@Observable
final class VoiceRecorder {
    private(set) var isRecording = false
    private(set) var isTranscribing = false
    /// Seconds left before the cap stops the recording (0 when idle).
    private(set) var secondsLeft = 0
    /// The cap the current / last recording ran under, in seconds.
    private(set) var capSeconds = 0
    /// Flips to true when the recorder stopped itself at the cap; the view then
    /// transcribes what was recorded. Cleared by the next start / cancel.
    private(set) var stoppedAtCap = false
    /// Seconds captured before something else took the microphone (a call, Siri,
    /// the app being backgrounded). nil while nothing has interrupted the
    /// current recording. The surfaces watch this so a dead microphone never goes
    /// on counting down, and feedback on the fragment is announced as such
    /// (talkmedia-4-3). Cleared by the next start / cancel.
    private(set) var interruptedSeconds: Int?

    private var recorder: AVAudioRecorder?
    private var fileURL: URL?
    /// Wave 4: the plan for the next recording's transcript (`prepareTranscript`), and the
    /// chunked capture while a `chunked`-tier session records (one journal transcript path).
    private struct TranscriptPreparation {
        let plan: SpeakTranscriptPlan
        let sessionID: String
        let consent: String
        let onRecognition: ((SpeakJournalRecognitionPacket) -> Void)?
    }

    @ObservationIgnored private var pendingTranscript: TranscriptPreparation?
    @ObservationIgnored private var chunked: SpeakChunkedCapture?
    @ObservationIgnored private var drainingChunked: SpeakChunkedCapture?
    @ObservationIgnored private var drainingFileURL: URL?
    @ObservationIgnored private var recognition: ((SpeakJournalRecognitionPacket) -> Void)?
    @ObservationIgnored private var captureGeneration = 0
    #if DEBUG
    @ObservationIgnored private var replayTask: Task<Void, Never>?
    #endif
    private var countdown: Task<Void, Never>?
    private var interruptionObserver: NSObjectProtocol?

    /// Why `start` would fail.
    enum StartFailure: Error, Equatable {
        case unavailable(MicAvailability)
        case audioSessionFailed
        case alreadyRecording
    }

    /// The microphone path's state right now (re-read on every access so a
    /// Settings change is picked up when the learner comes back).
    var availability: MicAvailability {
        MicAvailability.resolve(
            hasTranscriptionKey: SpeechToText.hasKey,
            inputAvailable: AVAudioSession.sharedInstance().isInputAvailable,
            permissionDenied: AVAudioApplication.shared.recordPermission == .denied
        )
    }

    /// Requests microphone permission (prompting when undetermined), returning
    /// whether it is granted.
    func requestPermission() async -> Bool {
        switch AVAudioApplication.shared.recordPermission {
        case .granted: return true
        case .denied: return false
        default: break
        }
        return await AVAudioApplication.requestRecordPermission()
    }

    /// Begins recording to a temporary file, stopping itself after `maxSeconds`.
    func start(maxSeconds: Int, isAuthorized: () -> Bool = { true }) async -> Result<Void, StartFailure> {
        guard !isRecording, !isTranscribing else { return .failure(.alreadyRecording) }
        let state = availability
        guard state.isReady || state == .permissionDenied else { return .failure(.unavailable(state)) }
        captureGeneration &+= 1
        let generation = captureGeneration
        let permitted = await requestPermission()
        guard !Task.isCancelled, generation == captureGeneration, isAuthorized() else { return .failure(.alreadyRecording) }
        guard permitted else { return .failure(.unavailable(.permissionDenied)) }

        let session = AVAudioSession.sharedInstance()
        do {
            try session.setCategory(.playAndRecord, mode: .measurement, options: [.duckOthers, .defaultToSpeaker])
            try session.setActive(true)
        } catch {
            restorePlaybackSession()
            return .failure(.audioSessionFailed)
        }

        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent("speech-\(UUID().uuidString)")
            .appendingPathExtension("m4a")
        let settings: [String: Any] = [
            AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
            AVSampleRateKey: 44100,
            AVNumberOfChannelsKey: 1,
            AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue,
        ]
        do {
            let rec = try AVAudioRecorder(url: url, settings: settings)
            rec.prepareToRecord()
            guard rec.record() else {
                try? FileManager.default.removeItem(at: url)
                restorePlaybackSession()
                return .failure(.audioSessionFailed)
            }
            // From here until the recorder stops, nothing may switch the shared
            // session back to playback (talkmedia-10-8).
            NaturalVoice.shared.beginCapture(by: self)
            recorder = rec
            fileURL = url
            startChunkedCapture(recorder: rec, url: url, settings: settings)
            observeInterruptions()
            markRecordingStarted(maxSeconds: maxSeconds)
            return .success(())
        } catch {
            try? FileManager.default.removeItem(at: url)
            restorePlaybackSession()
            return .failure(.audioSessionFailed)
        }
    }

    private func markRecordingStarted(maxSeconds: Int) {
        isRecording = true
        stoppedAtCap = false
        interruptedSeconds = nil
        capSeconds = max(1, maxSeconds)
        secondsLeft = capSeconds
        startCountdown()
    }

    #if DEBUG
    func startRecognitionReplay(maxSeconds: Int, packets: [SpeakJournalRecognitionPacket]) -> Result<Void, StartFailure> {
        guard !isRecording, !isTranscribing else { return .failure(.alreadyRecording) }
        captureGeneration &+= 1
        recognition = pendingTranscript?.onRecognition
        pendingTranscript = nil
        markRecordingStarted(maxSeconds: maxSeconds)
        replayTask = Task { [weak self] in
            for packet in packets {
                try? await Task.sleep(for: .milliseconds(550))
                guard !Task.isCancelled, let self, isRecording else { return }
                receiveRecognition(packet)
            }
        }
        return .success(())
    }
    #endif

    /// Live recognizers send capture-stamped packets here. Closing or cancelling
    /// removes the consumer, and the journal verifies the packet's pinned scope.
    func receiveRecognition(_ packet: SpeakJournalRecognitionPacket) {
        guard isRecording || isTranscribing else { return }
        recognition?(packet)
    }

    /// Ticks `secondsLeft` once a second and stops the recorder at the cap.
    private func startCountdown() {
        countdown?.cancel()
        countdown = Task { [weak self] in
            while let self, self.isRecording, self.secondsLeft > 0 {
                try? await Task.sleep(for: .seconds(1))
                guard !Task.isCancelled, self.isRecording else { return }
                self.secondsLeft = max(0, self.secondsLeft - 1)
            }
            guard let self, !Task.isCancelled, self.isRecording else { return }
            self.stopRecorder()
            self.stoppedAtCap = true
        }
    }

    /// Watch for the system taking the microphone away mid-recording. Without
    /// this the capture stops but `isRecording` stays true, so the countdown goes
    /// on promising "Listening…" over a dead microphone (talkmedia-4-3).
    private func observeInterruptions() {
        guard interruptionObserver == nil else { return }
        interruptionObserver = NotificationCenter.default.addObserver(
            forName: AVAudioSession.interruptionNotification,
            object: AVAudioSession.sharedInstance(),
            queue: .main
        ) { [weak self] note in
            guard let raw = note.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt,
                  AVAudioSession.InterruptionType(rawValue: raw) == .began else { return }
            // The observer block is @Sendable: bind the weak reference to a
            // constant before the hop, never read the captured `self` var from
            // inside the Task (compile-10-1).
            let recorder = self
            Task { @MainActor in recorder?.noteInterrupted() }
        }
    }

    private func stopObservingInterruptions() {
        if let interruptionObserver { NotificationCenter.default.removeObserver(interruptionObserver) }
        interruptionObserver = nil
    }

    /// Something else took the microphone (an interruption, or the app being sent
    /// to the background — the target has no background audio mode, so capture
    /// stops either way). Callers must not treat a merely `.inactive` scene — a
    /// Control Centre pull-down, the app switcher, losing focus on iPad — as an
    /// interruption: capture continues through those (talkmedia-8-2). Stop for
    /// real and publish how much was actually captured.
    func noteInterrupted() {
        guard isRecording else { return }
        let captured = max(0, capSeconds - secondsLeft)
        stopRecorder()
        stoppedAtCap = false
        interruptedSeconds = captured
    }

    /// Stops the audio recorder, keeping the file for transcription.
    private func stopRecorder() {
        chunked?.stopMetering()
        countdown?.cancel()
        countdown = nil
        stopObservingInterruptions()
        let hadMicrophone = recorder != nil
        recorder?.stop()
        recorder = nil
        isRecording = false
        secondsLeft = 0
        #if DEBUG
        replayTask?.cancel()
        replayTask = nil
        #endif
        if hadMicrophone { restorePlaybackSession() }
    }

    private func restorePlaybackSession() {
        let session = AVAudioSession.sharedInstance()
        try? session.setActive(false, options: [.notifyOthersOnDeactivation])
        // Leave the process-wide session as we found it: recording swapped it to
        // `.playAndRecord`/`.measurement`, which would otherwise stay in force for
        // every later playback (tutor replies, "Hear the corrected line", Listen).
        try? session.setCategory(.playback, options: [.mixWithOthers])
    }

    /// Stops recording (if still running) and transcribes the clip.
    func stopAndTranscribe(language: String? = nil, useCapturedTranscript: Bool = false) async -> TranscriptionOutcome {
        if isRecording { stopRecorder() }
        stoppedAtCap = false
        guard !isTranscribing else { return .nothingHeard }
        let generation = captureGeneration
        defer {
            if generation == captureGeneration {
                drainingChunked = nil
                drainingFileURL = nil
                recognition = nil
                isTranscribing = false
            }
        }
        if let capture = chunked {
            // The chunked tier: the chunks are already up; "done" and the last words.
            chunked = nil
            drainingChunked = capture
            fileURL = nil
            isTranscribing = true
            let result = await capture.finish()
            guard generation == captureGeneration, !Task.isCancelled else { return .nothingHeard }
            return result.outcome
        }
        guard let url = fileURL else { return .nothingHeard }
        fileURL = nil
        drainingFileURL = url
        isTranscribing = true
        defer { try? FileManager.default.removeItem(at: url) }
        if useCapturedTranscript, let journal = SpeakJournalTranscription.active {
            if journal.isAuthorized(), !Task.isCancelled { journal.retainRecording(url) }
            return .nothingHeard
        }
        let outcome = await SpeechToText.transcribe(fileURL: url, language: language)
        guard generation == captureGeneration, !Task.isCancelled else { return .nothingHeard }
        return outcome
    }

    /// Wave 4: how the NEXT recording is transcribed (the session's plan from the routing
    /// table, `SpeakTranscriptPlan.journal`). A `chunked` plan uploads chunks while the
    /// learner speaks (`SpeakChunkedCapture`); any other plan keeps the one-file path.
    /// Used by the next `start` only.
    func prepareTranscript(_ plan: SpeakTranscriptPlan?, sessionId: String = UUID().uuidString, consent: String = "none",
                           onRecognition: ((SpeakJournalRecognitionPacket) -> Void)? = nil) {
        pendingTranscript = plan.map { TranscriptPreparation(plan: $0, sessionID: sessionId, consent: consent,
                                                            onRecognition: onRecognition) }
    }

    private func startChunkedCapture(recorder rec: AVAudioRecorder, url: URL, settings: [String: Any]) {
        chunked?.cancel()
        chunked = nil
        let prepared = pendingTranscript
        pendingTranscript = nil
        recognition = prepared?.onRecognition
        guard let pending = prepared, pending.plan.source == .chunked else { return }
        let capture = SpeakChunkedCapture(plan: pending.plan, sessionId: pending.sessionID, consent: pending.consent,
                                          settings: settings, recorder: rec, fileURL: url) { [weak self] rolled, rolledURL in
            self?.recorder = rolled
            self?.fileURL = rolledURL
        }
        chunked = capture
        capture.begin()
    }

    /// Cancels recording without transcribing.
    func cancel() {
        captureGeneration &+= 1
        pendingTranscript = nil
        recognition = nil
        chunked?.cancel()
        chunked = nil
        drainingChunked?.cancel()
        drainingChunked = nil
        if let drainingFileURL { try? FileManager.default.removeItem(at: drainingFileURL) }
        drainingFileURL = nil
        isTranscribing = false
        stopRecorder()
        stoppedAtCap = false
        interruptedSeconds = nil
        if let url = fileURL { try? FileManager.default.removeItem(at: url) }
        fileURL = nil
    }
}
