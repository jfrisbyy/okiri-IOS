//
//  SpeakChunkedCapture.swift
//  Okiri
//
//  The microphone side of chunked transcription during the session (wave 4, the
//  `chunked` tier: docs/speaking-engine-design.md §11.3). While the learner speaks,
//  the recorder's level meter feeds `SpeakChunkPlanner` one frame per
//  `Tuning.speakTranscribeFrameSeconds`; when the planner closes a chunk (at a pause
//  once a chunk holds the target length, else at the maximum), the capture rolls over
//  to a fresh file and hands the finished one to `SpeakTranscribeUploader`, which
//  uploads it at once. The words are then ready almost as soon as the learner stops.
//
//  The roll-over happens at the moment the planner decides, which is inside the pause
//  it found, so no word is cut; the chunk's `start`/`end` are the files' real
//  boundaries in session time, and seqs are this capture's own (contiguous even when a
//  roll-over fails and the current file simply keeps recording).
//
//  Thin: every decision is in the pure planner, ledger and uploader. iOS only.
//

import AVFoundation
import Foundation

@MainActor
final class SpeakChunkedCapture {
    private struct JournalRegistration {
        let ownerID: String
        let canSend: @MainActor () -> Bool
        let onTranscript: @MainActor (SpeakTranscriptResult) -> Void
    }

    private static var journals: [String: JournalRegistration] = [:]

    static func register(sessionID: String, ownerID: String, canSend: @escaping @MainActor () -> Bool,
                         onTranscript: @escaping @MainActor (SpeakTranscriptResult) -> Void) {
        journals[sessionID] = JournalRegistration(ownerID: ownerID, canSend: canSend, onTranscript: onTranscript)
    }

    static func unregister(sessionID: String) {
        journals.removeValue(forKey: sessionID)
    }

    private let journalID: String?
    private var planner = SpeakChunkPlanner()
    private let uploader: SpeakTranscribeUploader
    private let sessionId: String
    private let settings: [String: Any]
    private(set) var recorder: AVAudioRecorder
    private(set) var fileURL: URL
    private let startedAt = Date()
    private var pausedAt: Date?
    private var pausedDuration: TimeInterval = 0
    private var segmentStart: Double = 0
    private var nextSeq = 0
    private var meter: Task<Void, Never>?
    private var uploads: Task<Void, Never>?
    private var polls: Task<Void, Never>?
    private var lastTranscript: SpeakTranscriptResult?
    private var cancelled = false
    /// The recorder now writing (VoiceRecorder stops this one at the cap or an interruption).
    private let onRollOver: (AVAudioRecorder, URL) -> Void

    init(plan: SpeakTranscriptPlan, sessionId: String, consent: String, settings: [String: Any],
         recorder: AVAudioRecorder, fileURL: URL, onRollOver: @escaping (AVAudioRecorder, URL) -> Void) {
        self.sessionId = sessionId
        let ownerID = Self.journals[sessionId]?.ownerID
        journalID = ownerID == nil ? nil : sessionId
        let transport = ProxySpeakTranscribeTransport(ownerID: ownerID) {
            guard let ownerID else { return true }
            return await MainActor.run {
                guard let registration = Self.journals[sessionId], registration.ownerID == ownerID else { return false }
                return registration.canSend()
            }
        }
        self.uploader = SpeakTranscribeUploader(sessionId: sessionId, language: plan.language, consent: consent, transport: transport)
        self.settings = settings
        self.recorder = recorder
        self.fileURL = fileURL
        self.onRollOver = onRollOver
        recorder.isMeteringEnabled = true
    }

    /// Starts sampling the level meter.
    func begin() {
        meter?.cancel()
        let frame = Tuning.speakTranscribeFrameSeconds
        meter = Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: UInt64(frame * 1_000_000_000))
                guard let self, !Task.isCancelled, self.recorder.isRecording else { return }
                self.recorder.updateMeters()
                let closed = self.planner.append([Double(self.recorder.averagePower(forChannel: 0))])
                if !closed.isEmpty { self.rollOver() }
            }
        }
    }

    private func startPolling() {
        guard !cancelled, polls == nil else { return }
        let uploader = uploader
        polls = Task { [weak self] in
            while !Task.isCancelled {
                await uploader.refresh()
                let result = await uploader.result
                guard !Task.isCancelled, self != nil else { return }
                self?.publish(result)
                let delay = await SpeakTranscribeBackoff.delay(consecutiveFailures: uploader.consecutiveFailures,
                                                               pollAfter: uploader.pollAfterSeconds)
                await SpeakTranscribeUploader.sleep(delay)
            }
        }
    }

    private func publish(_ result: SpeakTranscriptResult, terminal: Bool = false) {
        guard !cancelled, let journalID, let journal = Self.journals[journalID], terminal || result != lastTranscript else { return }
        lastTranscript = result
        journal.onTranscript(result)
    }

    /// The microphone stopped (the cap, an interruption): no more frames.
    func stopMetering() {
        meter?.cancel()
        meter = nil
    }

    func pause() {
        guard pausedAt == nil else { return }
        pausedAt = Date()
        stopMetering()
    }

    func resume() {
        guard let pausedAt else { return }
        pausedDuration += Date().timeIntervalSince(pausedAt)
        self.pausedAt = nil
        begin()
    }

    /// Closes the file being written as the next chunk and keeps recording into a new one.
    private func rollOver() {
        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent("speech-chunk-\(UUID().uuidString)")
            .appendingPathExtension("m4a")
        guard let next = try? AVAudioRecorder(url: url, settings: settings) else { return }
        next.isMeteringEnabled = true
        next.prepareToRecord()
        guard next.record() else {
            try? FileManager.default.removeItem(at: url)
            return
        }
        let finished = recorder
        let finishedURL = fileURL
        finished.stop()
        recorder = next
        fileURL = url
        onRollOver(next, url)
        let end = now
        send(finishedURL, start: segmentStart, end: end)
        segmentStart = end
    }

    private var now: Double {
        let seconds = max(0, (pausedAt ?? Date()).timeIntervalSince(startedAt) - pausedDuration)
        return (seconds * 1000).rounded() / 1000
    }

    /// Queues a finished file for upload. An active journal keeps its original locally.
    private func send(_ url: URL, start: Double, end: Double) {
        guard !cancelled else { return }
        let chunk = SpeakChunkPlanner.Chunk(seq: nextSeq, start: start, end: max(start, end))
        nextSeq += 1
        let data = (try? Data(contentsOf: url)) ?? Data()
        if !SpeakJournalRecording.keepPart(url, sessionID: sessionId) {
            try? FileManager.default.removeItem(at: url)
        }
        let previous = uploads
        let uploader = uploader
        uploads = Task { [weak self] in
            await previous?.value
            guard !Task.isCancelled, let self, !self.cancelled else { return }
            await uploader.stage(chunk, audio: data)
            guard !Task.isCancelled, !self.cancelled else { return }
            self.startPolling()
        }
    }

    /// The session ended: the last file becomes the last chunk (unless it is silence
    /// only and something was sent before), "done" goes up, and the words come back
    /// within `Tuning.speakTranscribeFinishWaitSeconds`.
    func finish() async -> SpeakTranscriptResult {
        stopMetering()
        if recorder.isRecording { recorder.stop() }
        let speechLeft = planner.finish() != nil
        if speechLeft || nextSeq == 0 {
            send(fileURL, start: segmentStart, end: max(segmentStart, now))
        } else if !SpeakJournalRecording.keepPart(fileURL, sessionID: sessionId) {
            try? FileManager.default.removeItem(at: fileURL)
        }
        await uploads?.value
        polls?.cancel()
        polls = nil
        guard !cancelled else { return await uploader.result }
        let result = await uploader.finishAndWait()
        publish(result, terminal: true)
        return result
    }

    /// Cancelled: nothing more is sent, the file is removed.
    func cancel() {
        stopMetering()
        if recorder.isRecording { recorder.stop() }
        cancelled = true
        uploads?.cancel()
        uploads = nil
        polls?.cancel()
        polls = nil
        SpeakJournalRecording.discard(sessionId)
        try? FileManager.default.removeItem(at: fileURL)
    }
}
