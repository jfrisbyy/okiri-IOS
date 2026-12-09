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
    private var planner = SpeakChunkPlanner()
    private let uploader: SpeakTranscribeUploader
    private let settings: [String: Any]
    private(set) var recorder: AVAudioRecorder
    private(set) var fileURL: URL
    private let startedAt = Date()
    private var segmentStart: Double = 0
    private var nextSeq = 0
    private var meter: Task<Void, Never>?
    private var uploads: [Int: Task<Void, Never>] = [:]
    private let canContinue: () -> Bool
    /// The recorder now writing (VoiceRecorder stops this one at the cap or an interruption).
    private let onRollOver: (AVAudioRecorder, URL) -> Void

    init(plan: SpeakTranscriptPlan, sessionId: String, consent: String, settings: [String: Any],
         recorder: AVAudioRecorder, fileURL: URL, canContinue: @escaping () -> Bool,
         onRollOver: @escaping (AVAudioRecorder, URL) -> Void) {
        self.uploader = SpeakTranscribeUploader(sessionId: sessionId, language: plan.language, consent: consent)
        self.settings = settings
        self.recorder = recorder
        self.fileURL = fileURL
        self.canContinue = canContinue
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
                guard let self, !Task.isCancelled, self.canContinue(), self.recorder.isRecording else { return }
                self.recorder.updateMeters()
                let closed = self.planner.append([Double(self.recorder.averagePower(forChannel: 0))])
                if !closed.isEmpty { self.rollOver() }
            }
        }
    }

    /// The microphone stopped (the cap, an interruption): no more frames.
    func stopMetering() {
        meter?.cancel()
        meter = nil
    }

    /// Closes the file being written as the next chunk and keeps recording into a new one.
    private func rollOver() {
        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent("speech-chunk-\(UUID().uuidString)")
            .appendingPathExtension("m4a")
        guard let next = try? AVAudioRecorder(url: url, settings: settings) else { return }
        next.isMeteringEnabled = true
        next.prepareToRecord()
        guard next.record() else { return }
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

    private var now: Double { (Date().timeIntervalSince(startedAt) * 1000).rounded() / 1000 }

    /// Queues one finished file for upload (in order) and removes it once read.
    private func send(_ url: URL, start: Double, end: Double) {
        let chunk = SpeakChunkPlanner.Chunk(seq: nextSeq, start: start, end: max(start, end))
        nextSeq += 1
        let data = (try? Data(contentsOf: url)) ?? Data()
        try? FileManager.default.removeItem(at: url)
        let previous = uploads[chunk.seq - 1]
        uploads[chunk.seq] = Task { [weak self] in
            await previous?.value
            guard let self else { return }
            defer { self.uploads[chunk.seq] = nil }
            guard !Task.isCancelled, self.canContinue() else { return }
            await self.uploader.add(chunk, audio: data)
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
        } else {
            try? FileManager.default.removeItem(at: fileURL)
        }
        await uploads[nextSeq - 1]?.value
        guard !Task.isCancelled, canContinue() else { return await uploader.result }
        return await uploader.finishAndWait()
    }

    /// Cancelled: nothing more is sent, the file is removed.
    func cancel() {
        stopMetering()
        if recorder.isRecording { recorder.stop() }
        for upload in uploads.values { upload.cancel() }
        uploads.removeAll()
        try? FileManager.default.removeItem(at: fileURL)
    }
}
