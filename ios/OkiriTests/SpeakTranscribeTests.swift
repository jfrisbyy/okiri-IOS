//
//  SpeakTranscribeTests.swift
//  OkiriTests
//
//  Chunked transcription during the session (one journal path, 8 December 2026):
//  the chunk planner cuts at pauses inside the Tuning window, the merger builds one
//  transcript in session time from the shared fixture, the ledger re-sends and
//  gives up, and the uploader drives a fake transport end to end. Placeholder
//  tokens only.
//

import Foundation
import Testing
@testable import Okiri

/// A fake `speak-transcribe`: stores accepted seqs, answers results from a table,
/// and fails the sends of some seqs.
nonisolated final class FakeTranscribeTransport: SpeakTranscribeTransport, @unchecked Sendable {
    private let lock = NSLock()
    private var stored: [Int: Data] = [:]
    private var lastSeq: Int?
    private(set) var sends: [Int: Int] = [:]
    private(set) var statusCalls: [SpeakTranscribeStatusRequest] = []
    let results: [Int: SpeakTranscribeChunkResult]
    let failing: Set<Int>
    let sessionId: String

    init(sessionId: String, results: [Int: SpeakTranscribeChunkResult], failing: Set<Int> = []) {
        self.sessionId = sessionId
        self.results = results
        self.failing = failing
    }

    func send(_ chunk: SpeakTranscribeChunkUpload, audio: Data) async -> SpeakTranscribeSendResult {
        lock.withLock { sendLocked(chunk, audio: audio) }
    }

    private func sendLocked(_ chunk: SpeakTranscribeChunkUpload, audio: Data) -> SpeakTranscribeSendResult {
        sends[chunk.seq, default: 0] += 1
        if failing.contains(chunk.seq) { return .failed }
        if let existing = stored[chunk.seq] {
            return existing == audio ? .accepted(duplicate: true) : .refused(status: 409)
        }
        stored[chunk.seq] = audio
        return .accepted(duplicate: false)
    }

    func status(_ request: SpeakTranscribeStatusRequest) async -> SpeakTranscribeStatus? {
        lock.withLock { statusLocked(request) }
    }

    private func statusLocked(_ request: SpeakTranscribeStatusRequest) -> SpeakTranscribeStatus? {
        statusCalls.append(request)
        if request.op == .done { lastSeq = request.lastSeq }
        let chunks = request.seqs.map { seq -> SpeakTranscribeChunkResult in
            if stored[seq] == nil {
                return SpeakTranscribeChunkResult(seq: seq, start: nil, end: nil, status: .missing, durationSeconds: nil, model: nil,
                                                  words: nil, sentences: nil)
            }
            return results[seq] ?? SpeakTranscribeChunkResult(seq: seq, start: 0, end: 1, status: .running, durationSeconds: nil,
                                                              model: nil, words: nil, sentences: nil)
        }
        let missing = lastSeq.map { last in (0...last).filter { stored[$0] == nil } } ?? []
        return SpeakTranscribeStatus(sessionId: sessionId, done: lastSeq != nil, lastSeq: lastSeq, missing: missing,
                                     pollAfterSeconds: 2, chunks: chunks)
    }
}

@MainActor
struct SpeakTranscribeTests {
    private struct Fixture: Decodable {
        struct Chunk: Decodable { let seq: Int; let start: Double; let end: Double; let result: SpeakTranscribeChunkResult }
        struct Merged: Decodable { let throughSeq: Int; let words: [SpokenWord]; let sentences: [SpeakWordRange] }
        let sessionId: String
        let language: String
        let chunks: [Chunk]
        let merged: Merged
    }

    private func fixture() throws -> Fixture {
        try JSONDecoder().decode(Fixture.self, from: try #require(FeedContractFixtures.data("speak/transcribe_v1.json")))
    }

    private let speech = -20.0
    private let quiet = -60.0

    /// Level frames: speech, with silent stretches at the given (start seconds, length seconds).
    private func levels(seconds: Double, pauses: [(Double, Double)] = []) -> [Double] {
        let f = Tuning.speakTranscribeFrameSeconds
        return (0..<Int((seconds / f).rounded())).map { k in
            let t = Double(k) * f + f / 2
            return pauses.contains { t >= $0.0 && t < $0.0 + $0.1 } ? quiet : speech
        }
    }

    // MARK: The chunk planner

    @Test func steadySpeechIsCutAtTheMaximumAndTheRestIsTheLastChunk() {
        var planner = SpeakChunkPlanner()
        let closed = planner.append(levels(seconds: 45))
        #expect(closed.map(\.end) == [Tuning.speakTranscribeChunkMaxSeconds, 2 * Tuning.speakTranscribeChunkMaxSeconds])
        let last = planner.finish()
        #expect(last == SpeakChunkPlanner.Chunk(seq: 2, start: 40, end: 45))
        #expect(planner.finish() == nil, "finishing twice adds nothing")
        #expect(planner.append(levels(seconds: 5)).isEmpty, "nothing after the end")
    }

    @Test func aPauseAfterTheTargetCutsInItsMiddleAndAnEarlierPauseDoesNot() throws {
        var planner = SpeakChunkPlanner()
        let closed = planner.append(levels(seconds: 30, pauses: [(8, 0.5), (16, 0.6)]))
        let first = try #require(closed.first)
        #expect(first.start == 0)
        #expect(first.end > 16 && first.end < 16 + 0.6, "cut inside the pause after the target, not at 8 s")
        #expect(closed.allSatisfy { $0.duration >= Tuning.speakTranscribeChunkMinSeconds })
    }

    @Test func withoutAPauseAfterTheTargetTheLongestPauseInTheWindowIsUsed() {
        var planner = SpeakChunkPlanner()
        let closed = planner.append(levels(seconds: 25, pauses: [(12, 0.5)]))
        #expect(closed.count == 1)
        #expect(closed[0].end > 12 && closed[0].end < 12.5, "the pause between the minimum and the target")
    }

    @Test func aSilentEndIsNotSentAndChunksTileTheSession() {
        var planner = SpeakChunkPlanner()
        let chunks = planner.append(levels(seconds: 47, pauses: [(15.5, 0.4), (33, 0.3)]))
        #expect(chunks.count == 2)
        #expect(planner.finish()?.end == 47, "the open chunk still holds speech")

        var silent = SpeakChunkPlanner()
        _ = silent.append(levels(seconds: 20))
        #expect(silent.finish() == nil, "an empty remainder is not a chunk")
        var tail = SpeakChunkPlanner()
        _ = tail.append(levels(seconds: 20) + Array(repeating: quiet, count: 30))
        #expect(tail.finish() == nil, "a silence-only remainder is not a chunk")

        // A whole maximum-length session: contiguous seqs and times, every chunk inside the server's caps.
        var full = SpeakChunkPlanner()
        let pauses = stride(from: 7.0, to: Tuning.speakTranscribeMaxSessionSeconds, by: 9.0).map { ($0, 0.4) }
        var all = full.append(levels(seconds: Tuning.speakTranscribeMaxSessionSeconds, pauses: pauses))
        if let last = full.finish() { all.append(last) }
        #expect(all.map(\.seq) == Array(0..<all.count))
        #expect(zip(all, all.dropFirst()).allSatisfy { $0.end == $1.start })
        #expect(all.first?.start == 0 && all.last?.end == Tuning.speakTranscribeMaxSessionSeconds)
        #expect(all.count <= Tuning.speakTranscribeMaxChunksPerSession)
        #expect(all.allSatisfy { $0.duration <= Tuning.speakTranscribeChunkMaxSeconds + 1e-9 })
        #expect(all.dropLast().allSatisfy { $0.duration >= Tuning.speakTranscribeChunkMinSeconds - 1e-9 })
    }

    // MARK: Merging

    @Test func chunkResultsMergeIntoOneTranscriptInSessionTime() throws {
        let f = try fixture()
        var merger = SpeakChunkMerger()
        // Out of order: nothing is merged until seq 0 arrives.
        let addedLater = merger.add(f.chunks[1].result)
        #expect(addedLater)
        #expect(merger.throughSeq == nil && merger.merged().words.isEmpty)
        let addedFirst = merger.add(f.chunks[0].result)
        let addedAgain = merger.add(f.chunks[0].result)
        #expect(addedFirst)
        #expect(!addedAgain, "a re-sent chunk's result is a duplicate")
        #expect(merger.throughSeq == f.merged.throughSeq)
        let merged = merger.merged()
        #expect(merged.words == f.merged.words)
        #expect(merged.sentences == f.merged.sentences)
        #expect(merger.merged(through: 0).words.count == f.chunks[0].result.words?.count)
    }

    @Test func aChunkGivenUpIsAGapNotABlock() throws {
        let f = try fixture()
        var merger = SpeakChunkMerger()
        merger.add(f.chunks[0].result)
        let later = SpeakTranscribeChunkResult(seq: 2, start: 12, end: 20, status: .done, durationSeconds: 8, model: nil,
                                               words: [SpokenWord(index: 0, text: "z6", start: 0.5, end: 1.0, confidence: 0.9, lang: .target)],
                                               sentences: [SpeakWordRange(0, 0)])
        merger.add(later)
        #expect(merger.throughSeq == 0, "seq 1 is still awaited")
        merger.giveUp(seq: 1)
        #expect(merger.throughSeq == 2)
        let merged = merger.merged()
        #expect(merged.words.map(\.text) == ["z0", "z1", "z2", "q3", "z6"])
        #expect(merged.words.map(\.index) == Array(0..<5))
        #expect(merged.words.last?.start == 12.5)
        #expect(merged.sentences.last == SpeakWordRange(4, 4))
        let running = merger.add(SpeakTranscribeChunkResult(seq: 3, start: 20, end: 30, status: .running, durationSeconds: nil,
                                                            model: nil, words: nil, sentences: nil))
        #expect(!running, "only done or failed results resolve a chunk")
    }

    // MARK: Sending, re-sending, done

    @Test func theUploaderSendsAsChunksCloseRetriesAndFinishesWithDone() async throws {
        let f = try fixture()
        let results = Dictionary(uniqueKeysWithValues: f.chunks.map { ($0.seq, $0.result) })
        let transport = FakeTranscribeTransport(sessionId: f.sessionId, results: results, failing: [2])
        let uploader = SpeakTranscribeUploader(sessionId: f.sessionId, language: f.language, consent: "none", transport: transport)
        for c in f.chunks {
            await uploader.add(SpeakChunkPlanner.Chunk(seq: c.seq, start: c.start, end: c.end), audio: Data(repeating: UInt8(c.seq), count: 64))
        }
        await uploader.add(SpeakChunkPlanner.Chunk(seq: 2, start: 12, end: 20), audio: Data(repeating: 2, count: 64))

        let during = await uploader.refresh()
        #expect(during.words == f.merged.words, "the words are ready while the session goes on")
        #expect(!(await uploader.isComplete))

        let final = await uploader.finish()
        #expect(final.words == f.merged.words && final.sentences == f.merged.sentences)
        #expect(await uploader.isComplete, "the chunk that never got through is a gap, not a wait")
        #expect(transport.sends[0] == 1 && transport.sends[1] == 1, "an accepted chunk is never sent again")
        #expect(transport.sends[2] == Tuning.speakTranscribeMaxSendAttempts)
        let done = try #require(transport.statusCalls.last(where: { $0.op == .done }))
        #expect(done.lastSeq == 2 && done.sessionId == f.sessionId)
        #expect(transport.statusCalls.allSatisfy { $0.seqs.count <= Tuning.speakTranscribeMaxSeqsPerPoll })
    }

    @Test func missingAfterDoneIsSentAgain() async throws {
        let f = try fixture()
        var ledger = SpeakTranscribeLedger(sessionId: f.sessionId, language: f.language, consent: "none")
        for c in f.chunks { ledger.plan(SpeakChunkPlanner.Chunk(seq: c.seq, start: c.start, end: c.end)) }
        ledger.noteSent(seq: 0, result: .accepted(duplicate: false))
        ledger.noteSent(seq: 1, result: .accepted(duplicate: false))
        ledger.noteDone(lastSeq: 1)
        // The server lost seq 1 (say, a crash after the answer): done reports it missing.
        ledger.apply(SpeakTranscribeStatus(sessionId: f.sessionId, done: true, lastSeq: 1, missing: [1], pollAfterSeconds: 2,
                                           chunks: [f.chunks[0].result]))
        #expect(ledger.toSend == [1], "the missing chunk goes again")
        #expect(!ledger.isComplete)
        ledger.noteSent(seq: 1, result: .accepted(duplicate: false))
        ledger.apply(SpeakTranscribeStatus(sessionId: f.sessionId, done: true, lastSeq: 1, missing: [], pollAfterSeconds: 2,
                                           chunks: [f.chunks[1].result]))
        #expect(ledger.isComplete)
        // Another session's answer is ignored; a refused chunk is a gap at once.
        var other = SpeakTranscribeLedger(sessionId: "other-session", language: f.language, consent: "none")
        other.plan(SpeakChunkPlanner.Chunk(seq: 0, start: 0, end: 10))
        other.apply(SpeakTranscribeStatus(sessionId: f.sessionId, done: true, lastSeq: 0, missing: [], pollAfterSeconds: 2, chunks: [f.chunks[0].result]))
        #expect(!other.merger.isResolved(0))
        other.noteSent(seq: 0, result: .refused(status: 413))
        #expect(other.merger.isResolved(0) && other.toSend.isEmpty)
    }

    @Test func revisedPartialsEmitTheFirstSettledSentenceOnlyOnce() throws {
        func word(_ index: Int, _ text: String, state: SpokenWordState = .volatile) -> SpokenWord {
            SpokenWord(index: index, text: text, start: Double(index), end: Double(index) + 0.5,
                       confidence: 0.9, lang: .target, state: state)
        }
        let words = [word(0, "Hier", state: .final), word(1, "je", state: .final),
                     word(2, "marchais.", state: .final)]
        var timeline = SpeakTranscriptTimeline()
        let partial = SpeakTimelineEvent(sequence: 0, revision: 1, words: [word(0, "Hier"), word(1, "j’ai")],
                                         sentences: [], isFinal: false)
        let openResult = timeline.apply(partial)
        let open = try #require(openResult)
        #expect(open.sentences.isEmpty)
        let revised = SpeakTimelineEvent(sequence: 0, revision: 2, words: words + [word(3, "Après")],
                                         sentences: [SpeakWordRange(0, 2)], isFinal: false)
        let settledResult = timeline.apply(revised)
        let settled = try #require(settledResult)
        #expect(settled.words.map(\.text) == ["Hier", "je", "marchais.", "Après"])
        #expect(settled.completedSpans == [SpeakTimelineCompletedSpan(sequence: 0, revision: 2,
                                                                     range: SpeakWordRange(0, 2), end: 2.5)])
        #expect(settled.words.last?.state == .volatile)
        let final = SpeakTimelineEvent(sequence: 0, revision: 3, words: words + [word(3, "Ensuite.")],
                                        sentences: [SpeakWordRange(0, 2), SpeakWordRange(3, 3)], isFinal: true)
        let finalResult = timeline.apply(final)
        let finalized = try #require(finalResult)
        #expect(finalized.words.prefix(3) == settled.words.prefix(3))
        #expect(finalized.completedSpans.first == settled.completedSpans.first)
        let duplicate = timeline.apply(final)
        let stale = timeline.apply(revised)
        #expect(duplicate == nil && stale == nil)

        let outOfOrder = SpeakTimelineEvent(sequence: 2, revision: 1, words: [word(12, "Voilà.")],
                                            sentences: [], isFinal: true)
        let buffered = timeline.apply(outOfOrder)
        #expect(buffered == nil, "later words wait for a contiguous prefix")
        let closed = timeline.finish()
        #expect(closed.gaps == [1])
        #expect(closed.words.map(\.index) == [0, 1, 2, 3, 4])
        #expect(closed.words.last?.start == 12)
        let afterClose = timeline.apply(SpeakTimelineEvent(sequence: 1, revision: 1, words: [], sentences: [],
                                                         isFinal: true, gap: true))
        #expect(afterClose == nil)
    }

    @Test func changedBytesCannotReplaceAStagedRetry() async throws {
        let f = try fixture()
        let transport = FakeTranscribeTransport(sessionId: f.sessionId, results: [:], failing: [0])
        let uploader = SpeakTranscribeUploader(sessionId: f.sessionId, language: f.language, consent: "none", transport: transport)
        let chunk = SpeakChunkPlanner.Chunk(seq: 0, start: 0, end: 8)
        let original = Data([1, 2])
        #expect(await uploader.add(chunk, audio: original))
        #expect(!(await uploader.add(chunk, audio: Data([3, 4]))))
        #expect(transport.sends[0] == 1)
        #expect(await uploader.add(chunk, audio: original))
        #expect(transport.sends[0] == 2)
    }

    @Test func aClosingGapUnlocksAlreadyResolvedLaterWords() async throws {
        let f = try fixture()
        let later = try #require(f.chunks.first { $0.seq == 1 })
        let transport = FakeTranscribeTransport(sessionId: f.sessionId, results: [1: later.result])
        let uploader = SpeakTranscribeUploader(sessionId: f.sessionId, language: f.language, consent: "none", transport: transport)
        for c in f.chunks where c.seq <= later.seq {
            await uploader.add(SpeakChunkPlanner.Chunk(seq: c.seq, start: c.start, end: c.end), audio: Data([1]))
        }
        _ = await uploader.refresh()
        #expect(await uploader.result.words.isEmpty, "later words wait for an unresolved sequence")
        let closed = await uploader.finishAndWait(maxWait: 2, sleep: { _ in })
        #expect(!closed.complete)
        #expect(closed.gaps == [0])
        #expect(closed.words.map(\.text) == later.result.words?.map(\.text))
        #expect(closed.completedSpans?.first?.sequence == 1)
        #expect(await uploader.ledger.gaps.isEmpty, "a closing snapshot leaves retries possible")
    }

    @Test func theUploadCarriesTheContractFields() throws {
        let upload = SpeakTranscribeChunkUpload(sessionId: "5e55a000-0000-4000-8000-000000000003", seq: 4, language: "ln",
                                                consent: "training", start: 60, end: 75.5)
        let audio = Data([0, 1, 2, 3])
        let body = SpeakTranscribeMultipart.body(upload, audio: audio, boundary: "B")
        let text = String(decoding: body, as: UTF8.self)
        for (name, value) in [("v", "1"), ("sessionId", upload.sessionId), ("seq", "4"), ("language", "ln"), ("consent", "training"),
                              ("start", "60.0"), ("end", "75.5")] {
            #expect(text.contains("name=\"\(name)\"\r\n\r\n\(value)\r\n"), "\(name)")
        }
        #expect(text.contains("name=\"file\"; filename=\"chunk-4.m4a\""))
        #expect(body.range(of: audio) != nil)
        #expect(text.hasSuffix("--B--\r\n"))
    }
}
