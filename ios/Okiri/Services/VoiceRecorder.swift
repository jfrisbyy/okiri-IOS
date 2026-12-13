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
    private(set) var isStarting = false
    private(set) var isRecording = false
    private(set) var isPaused = false
    private(set) var isTranscribing = false
    /// Seconds left before the cap stops the recording (0 when idle).
    private(set) var secondsLeft = 0
    /// The cap the current / last recording ran under, in seconds.
    private(set) var capSeconds = 0
    /// Frozen at stop, before transcription. Pauses and upload time never
    /// contribute to the journal's minimum speech duration.
    private(set) var capturedSeconds: TimeInterval = 0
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
    @ObservationIgnored private var recognition: ((SpeakJournalRecognitionPacket) -> Void)?
    @ObservationIgnored private var drainingFileURL: URL?
    #if DEBUG
    @ObservationIgnored private var replayTask: Task<Void, Never>?
    #endif
    @ObservationIgnored private var chunked: SpeakChunkedCapture?
    private var countdown: Task<Void, Never>?
    @ObservationIgnored private var recordingClock: SpeakRecordingClock?
    @ObservationIgnored private var timedFile = false
    private var interruptionObserver: NSObjectProtocol?
    private var engineObserver: NSObjectProtocol?
    @ObservationIgnored private var observationID: UUID?
    @ObservationIgnored private var opening: UUID?
    @ObservationIgnored private var gate = SpeechCaptureGate()
    @ObservationIgnored private var route: Route?
    @ObservationIgnored private var currentScope: (() -> SpeechCaptureScope?)?
    @ObservationIgnored private var liveFrames: Task<Void, Never>?
    @ObservationIgnored private var openedLive = false
    @ObservationIgnored private var drain: Task<TranscriptionOutcome, Never>?
    @ObservationIgnored private var drainID: UUID?
    @ObservationIgnored private var drainingChunks: SpeakChunkedCapture?

    enum Route {
        case clip(language: String?)
        case transcript(SpeakTranscriptPlan, consent: String)
        case live(SpeechLiveTransport)
    }

    /// Why `start` would fail.
    enum StartFailure: Error, Equatable {
        case unavailable(MicAvailability)
        case audioSessionFailed
        case alreadyRecording
        case invalidScope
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

    /// Feed callers keep their clip behavior.
    func start(maxSeconds: Int, isAuthorized: () -> Bool = { true }) async -> Result<Void, StartFailure> {
        guard canStart else { return .failure(.alreadyRecording) }
        let prepared = pendingTranscript
        pendingTranscript = nil
        return await begin(maxSeconds: maxSeconds, identity: nil, prepared: prepared, isAuthorized: isAuthorized, onYield: nil)
    }

    func start(maxSeconds: Int, scope: SpeechCaptureScope, route: Route,
               currentScope: @escaping () -> SpeechCaptureScope?, onYield: (() -> Void)? = nil) async -> Result<Void, StartFailure> {
        guard canStart else { return .failure(.alreadyRecording) }
        guard currentScope() == scope, let identity = gate.begin(scope) else { return .failure(.invalidScope) }
        self.route = route
        self.currentScope = currentScope
        pendingTranscript = nil
        let prepared: TranscriptPreparation?
        if case .transcript(let plan, let consent) = route {
            prepared = TranscriptPreparation(plan: plan, sessionID: scope.sessionID, consent: consent, onRecognition: nil)
        } else {
            prepared = nil
        }
        let result = await begin(maxSeconds: maxSeconds, identity: identity, prepared: prepared, onYield: onYield)
        if case .failure = result, gate.identity == identity { cancel() }
        return result
    }

    private var canStart: Bool {
        !isStarting && !isRecording && !isTranscribing && gate.identity == nil && fileURL == nil
    }

    private func begin(maxSeconds: Int, identity: SpeechCaptureIdentity?,
                       prepared: TranscriptPreparation?,
                       isAuthorized: () -> Bool = { true }, onYield: (() -> Void)?) async -> Result<Void, StartFailure> {
        let attempt = UUID()
        opening = attempt
        isStarting = true
        defer {
            if opening == attempt {
                opening = nil
                isStarting = false
            }
        }

        let permitted: Bool
        if case .live(let transport) = route {
            permitted = await transport.permission()
        } else {
            let state = availability
            guard state.isReady || state == .permissionDenied else { return .failure(.unavailable(state)) }
            permitted = await requestPermission()
        }

        guard !Task.isCancelled, opening == attempt, identity == gate.identity,
              isAuthorized(), identity == nil || currentScope?() == identity?.scope else { return .failure(.invalidScope) }
        guard permitted else { return .failure(.unavailable(.permissionDenied)) }

        NaturalVoice.shared.stop()
        let result: Result<Void, StartFailure>
        if case .live(let transport) = route, let identity {
            result = startLive(transport, identity: identity, onYield: onYield)
        } else {
            result = startFile(prepared: prepared, maxSeconds: max(1, maxSeconds))
        }
        guard case .success = result else { return result }
        if let identity, !gate.didStart(identity) {
            cancel()
            return .failure(.invalidScope)
        }
        NaturalVoice.shared.beginCapture(by: self)
        markRecordingStarted(maxSeconds: maxSeconds)
        observeInterruptions()
        return .success(())
    }

    private func markRecordingStarted(maxSeconds: Int) {
        isRecording = true
        stoppedAtCap = false
        interruptedSeconds = nil
        capSeconds = max(1, maxSeconds)
        secondsLeft = capSeconds
        capturedSeconds = 0
        recordingClock = SpeakRecordingClock(capSeconds: capSeconds)
        startCountdown()
    }

    private func startFile(prepared: TranscriptPreparation?, maxSeconds: Int) -> Result<Void, StartFailure> {
        let session = AVAudioSession.sharedInstance()
        do {
            try session.setCategory(.playAndRecord, mode: .measurement, options: [.duckOthers, .defaultToSpeaker, .allowBluetooth])
            try session.setActive(true)
        } catch {
            Self.releaseAudioSession()
            return .failure(.audioSessionFailed)
        }

        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent("speech-\(UUID().uuidString)")
            .appendingPathExtension("m4a")
        var settings: [String: Any] = [
            AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
            AVSampleRateKey: 44100,
            AVNumberOfChannelsKey: 1,
            AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue,
        ]
        // Set the duration in the audio engine as well as the UI. Chunked
        // recordings own their segment rollover and use the session clock.
        let timed = prepared?.plan.source == .afterSession
        if timed, maxSeconds > Tuning.speakJournalReminderSeconds {
            settings[AVEncoderBitRateKey] = Tuning.speakJournalBitRate
            settings[AVEncoderBitRateStrategyKey] = AVAudioBitRateStrategy_Constant
        }
        do {
            let rec = try AVAudioRecorder(url: url, settings: settings)
            rec.prepareToRecord()
            let started = timed ? rec.record(forDuration: Double(maxSeconds)) : rec.record()
            guard started else { throw StartFailure.audioSessionFailed }
            timedFile = timed
            recorder = rec
            fileURL = url
            startChunkedCapture(recorder: rec, url: url, settings: settings, prepared: prepared)
            return .success(())
        } catch {
            Self.releaseAudioSession()
            try? FileManager.default.removeItem(at: url)
            return .failure(.audioSessionFailed)
        }
    }

    private func startLive(_ transport: SpeechLiveTransport,
                           identity: SpeechCaptureIdentity, onYield: (() -> Void)?) -> Result<Void, StartFailure> {
        guard transport.open(identity, { [weak self] yielded in
            guard let self, self.isRecording, self.gate.identity == yielded, yielded == identity,
                  self.currentScope?() == identity.scope else { return }
            onYield?()
        }) else { return .failure(.audioSessionFailed) }
        openedLive = true
        let stream: AsyncStream<SpeechPCMFrame>
        do {
            stream = try transport.input.start()
        } catch let failure as StartFailure {
            return .failure(failure)
        } catch {
            return .failure(.audioSessionFailed)
        }
        liveFrames = Task { [weak self] in
            for await frame in stream {
                guard let self, !Task.isCancelled, self.gate.identity == identity else { return }
                guard self.currentScope?() == identity.scope else {
                    self.cancel()
                    return
                }
                transport.send(identity, frame)
            }
        }
        return .success(())
    }

    #if DEBUG
    func startRecognitionReplay(maxSeconds: Int, packets: [SpeakJournalRecognitionPacket]) -> Result<Void, StartFailure> {
        guard canStart else { return .failure(.alreadyRecording) }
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

    /// Keeps the existing journal, timer and transcript while the microphone is paused.
    func pause() -> Bool {
        guard isRecording, !isPaused, let recorder, recorder.isRecording else { return false }
        recorder.pause()
        recordingClock?.pause()
        secondsLeft = remainingSeconds
        guard secondsLeft > 0 else {
            stopRecorder()
            stoppedAtCap = true
            return true
        }
        chunked?.pause()
        countdown?.cancel()
        countdown = nil
        isPaused = true
        return true
    }

    func resume() -> Bool {
        guard isRecording, isPaused, let recorder, let remaining = recordingClock?.remaining(), remaining > 0 else {
            return false
        }
        let resumed = timedFile ? recorder.record(forDuration: remaining) : recorder.record()
        guard resumed else { return false }
        recordingClock?.resume()
        isPaused = false
        chunked?.resume()
        startCountdown()
        return true
    }

    private var remainingSeconds: Int {
        Int(ceil(recordingClock?.remaining() ?? 0))
    }

    /// Sleep only to the next boundary. Late UI ticks never extend capture.
    private func startCountdown() {
        countdown?.cancel()
        countdown = Task { [weak self] in
            while let self, !Task.isCancelled, self.isRecording, !self.isPaused,
                  let remaining = self.recordingClock?.remaining(), remaining > 0 {
                self.secondsLeft = Int(ceil(remaining))
                let untilTick = remaining - Double(self.secondsLeft - 1)
                try? await Task.sleep(for: .seconds(untilTick))
            }
            guard let self, !Task.isCancelled, self.isRecording, !self.isPaused else { return }
            self.stopRecorder(keepLiveFrames: true)
            self.stoppedAtCap = true
        }
    }

    /// Watch for the system taking the microphone away mid-recording. Without
    /// this the capture stops but `isRecording` stays true, so the countdown goes
    /// on promising "Listening…" over a dead microphone (talkmedia-4-3).
    private func observeInterruptions() {
        guard interruptionObserver == nil else { return }
        let id = UUID()
        observationID = id
        if case .live = route {
            engineObserver = NotificationCenter.default.addObserver(
                forName: .AVAudioEngineConfigurationChange, object: nil, queue: .main
            ) { [weak self] _ in
                Task { @MainActor [weak self] in self?.noteInterrupted(ifObserving: id) }
            }
        }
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
            Task { @MainActor in recorder?.noteInterrupted(ifObserving: id) }
        }
    }

    private func noteInterrupted(ifObserving id: UUID) {
        if observationID == id { noteInterrupted() }
    }

    private func stopObservingInterruptions() {
        observationID = nil
        if let interruptionObserver { NotificationCenter.default.removeObserver(interruptionObserver) }
        interruptionObserver = nil
        if let engineObserver { NotificationCenter.default.removeObserver(engineObserver) }
        engineObserver = nil
    }

    /// Something else took the microphone (an interruption, or the app being sent
    /// to the background — the target has no background audio mode, so capture
    /// stops either way). Callers must not treat a merely `.inactive` scene — a
    /// Control Centre pull-down, the app switcher, losing focus on iPad — as an
    /// interruption: capture continues through those (talkmedia-8-2). Stop for
    /// real and publish how much was actually captured.
    func noteInterrupted() {
        if isStarting {
            cancel()
            return
        }
        guard isRecording else { return }
        let captured = max(0, capSeconds - remainingSeconds)
        stopRecorder()
        stoppedAtCap = false
        interruptedSeconds = captured
    }

    /// Stops the audio recorder, keeping the file for transcription.
    private func stopRecorder(keepLiveFrames: Bool = false) {
        chunked?.stopMetering()
        countdown?.cancel()
        countdown = nil
        if let recordingClock {
            capturedSeconds = max(0, Double(capSeconds) - recordingClock.remaining())
        }
        recordingClock = nil
        timedFile = false
        stopObservingInterruptions()
        #if DEBUG
        replayTask?.cancel()
        replayTask = nil
        #endif
        if !keepLiveFrames {
            liveFrames?.cancel()
            liveFrames = nil
        }
        if isRecording, case .live(let transport) = route {
            transport.input.stop()
        }
        if let recorder {
            recorder.stop()
            self.recorder = nil
            Self.releaseAudioSession()
        }
        isRecording = false
        isPaused = false
        secondsLeft = 0
    }

    static func releaseAudioSession() {
        let session = AVAudioSession.sharedInstance()
        try? session.setActive(false, options: [.notifyOthersOnDeactivation])
        // Leave the process-wide session as we found it: recording swapped it to
        // `.playAndRecord`/`.measurement`, which would otherwise stay in force for
        // every later playback (tutor replies, "Hear the corrected line", Listen).
        try? session.setCategory(.playback, options: [.mixWithOthers])
    }

    /// Same-scope Finish drains once and returns the original capture identity.
    func finish(scope: SpeechCaptureScope) async -> SpeechCaptureResult? {
        guard gate.identity?.scope == scope else { return nil }
        guard currentScope?() == scope else {
            cancel()
            return nil
        }
        guard let identity = gate.beginFinish(scope) else { return nil }
        if isRecording { stopRecorder(keepLiveFrames: true) }
        stoppedAtCap = false
        let outcome: TranscriptionOutcome
        switch route {
        case .live(let transport):
            let frames = liveFrames
            outcome = await transcribe { [weak self] in
                await frames?.value
                guard !Task.isCancelled, self?.gate.identity == identity,
                      self?.currentScope?() == identity.scope else { return .nothingHeard }
                return await transport.finish(identity)
            }
        case .clip(let language):
            outcome = await transcribeFile(language: language)
        case .transcript(let plan, _):
            outcome = await transcribeFile(language: plan.language)
        case nil:
            outcome = .nothingHeard
        }
        guard gate.identity == identity else { return nil }
        if Task.isCancelled || currentScope?() != scope {
            cancel()
            return nil
        }
        guard gate.didFinish(identity) else { return nil }
        liveFrames = nil
        openedLive = false
        route = nil
        currentScope = nil
        return SpeechCaptureResult(identity: identity, outcome: outcome)
    }

    /// Stops recording (if still running) and transcribes a legacy clip.
    func stopAndTranscribe(language: String? = nil, useCapturedTranscript: Bool = false) async -> TranscriptionOutcome {
        guard gate.identity == nil, !isTranscribing else { return .nothingHeard }
        if isRecording { stopRecorder() }
        stoppedAtCap = false
        return await transcribeFile(language: language, useCapturedTranscript: useCapturedTranscript)
    }

    private func transcribeFile(language: String?, useCapturedTranscript: Bool = false) async -> TranscriptionOutcome {
        if let capture = chunked {
            chunked = nil
            fileURL = nil
            drainingChunks = capture
            return await transcribe { await capture.finish().outcome }
        }
        guard let url = fileURL else { return .nothingHeard }
        fileURL = nil
        drainingFileURL = url
        let identity = gate.identity
        return await transcribe { [weak self] in
            defer { try? FileManager.default.removeItem(at: url) }
            guard !Task.isCancelled, let self, self.gate.identity == identity,
                  identity == nil || self.currentScope?() == identity?.scope else { return .nothingHeard }
            if useCapturedTranscript, let journal = SpeakJournalTranscription.active {
                if journal.isAuthorized() { journal.retainRecording(url) }
                return .nothingHeard
            }
            return await SpeechToText.transcribe(fileURL: url, language: language)
        }
    }

    private func transcribe(_ operation: @escaping @MainActor () async -> TranscriptionOutcome) async -> TranscriptionOutcome {
        let id = UUID()
        drainID = id
        let task = Task { await operation() }
        drain = task
        isTranscribing = true
        let outcome = await withTaskCancellationHandler {
            await task.value
        } onCancel: {
            task.cancel()
        }
        guard drainID == id else { return .nothingHeard }
        drainID = nil
        drain = nil
        drainingChunks = nil
        drainingFileURL = nil
        recognition = nil
        isTranscribing = false
        return outcome
    }

    /// Used by older callers that set up a chunked transcript before start.
    func prepareTranscript(_ plan: SpeakTranscriptPlan?, sessionId: String = UUID().uuidString, consent: String = "none",
                           onRecognition: ((SpeakJournalRecognitionPacket) -> Void)? = nil) {
        pendingTranscript = plan.map {
            TranscriptPreparation(plan: $0, sessionID: sessionId, consent: consent, onRecognition: onRecognition)
        }
    }

    private func startChunkedCapture(recorder rec: AVAudioRecorder, url: URL, settings: [String: Any],
                                     prepared: TranscriptPreparation?) {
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
        let identity = gate.identity
        gate.cancel()
        opening = nil
        isStarting = false
        stopRecorder()
        if openedLive, case .live(let transport) = route, let identity { transport.cancel(identity) }
        openedLive = false
        route = nil
        currentScope = nil
        pendingTranscript = nil
        recognition = nil
        chunked?.cancel()
        chunked = nil
        drainingChunks?.cancel()
        drainingChunks = nil
        if let drainingFileURL { try? FileManager.default.removeItem(at: drainingFileURL) }
        drainingFileURL = nil
        drain?.cancel()
        drain = nil
        drainID = nil
        isTranscribing = false
        stoppedAtCap = false
        interruptedSeconds = nil
        if let url = fileURL { try? FileManager.default.removeItem(at: url) }
        fileURL = nil
    }
}
