//
//  SpeakTranscribe.swift
//  Okiri
//
//  Chunked transcription DURING the session, for the languages whose transcript
//  Okiri's own speech worker writes (the `chunked` tier: Lingala, Haitian Creole
//  and Igbo until live hosting exists; docs/speaking-engine-design.md §11). It
//  replaces "record, then recap": the phone uploads ~10–20 s chunks while the
//  learner speaks, the server transcribes each one as it arrives, and the words
//  (then the LLM's native spans and the analysis) are ready almost as soon as the
//  learner stops.
//
//  The contract (`speak-transcribe`, fixture `speak/transcribe_v1.json`): a session
//  id, chunk sequence numbers, idempotent re-sends (the same bytes again is a
//  duplicate, never a second job) and a final "done" that names the last seq and
//  lists the chunks the server never received.
//
//   • `SpeakChunkPlanner` (pure): where to cut the audio — at a pause once a chunk
//     holds the target length, never shorter than the minimum, never longer than
//     the maximum.
//   • `SpeakChunkMerger` (pure): chunk results (chunk-relative times) → one
//     transcript in session time and one index space, through the contiguous
//     prefix, so span detection can run as the session goes.
//   • `SpeakTranscribeLedger` (pure): what to send, re-send, poll and give up.
//   • `SpeakTranscribeTransport`: the network, a protocol; `ProxySpeakTranscribeTransport`
//     is the thin live one. `SpeakTranscribeUploader` drives the ledger with it.
//
//  Language-neutral and view-free.
//

import Foundation

// MARK: - The chunk planner

/// Cuts a session's audio into chunks from its level frames (dBFS, one per
/// `Tuning.speakTranscribeFrameSeconds`). Times are seconds from the session start,
/// always on frame boundaries.
nonisolated struct SpeakChunkPlanner: Hashable, Sendable {
    nonisolated struct Chunk: Hashable, Sendable {
        let seq: Int
        let start: Double
        let end: Double
        var duration: Double { end - start }
    }

    let frameSeconds: Double
    private(set) var levels: [Double] = []
    private(set) var chunks: [Chunk] = []
    private(set) var finished = false
    /// The frame the open chunk starts at.
    private(set) var openFrame = 0

    init(frameSeconds: Double = Tuning.speakTranscribeFrameSeconds) {
        self.frameSeconds = max(0.01, frameSeconds)
    }

    private func frames(_ seconds: Double) -> Int { max(1, Int((seconds / frameSeconds).rounded())) }
    private func time(_ frame: Int) -> Double { (Double(frame) * frameSeconds * 1000).rounded() / 1000 }
    private func silent(_ frame: Int) -> Bool { levels[frame] < Tuning.speakTranscribeSilenceDb }

    /// Seconds of audio in the open chunk.
    var openSeconds: Double { time(levels.count) - time(openFrame) }

    /// Feeds new level frames; returns the chunks this closed (in order).
    mutating func append(_ newLevels: [Double]) -> [Chunk] {
        guard !finished else { return [] }
        var closed: [Chunk] = []
        let minFrames = frames(Tuning.speakTranscribeChunkMinSeconds)
        let targetFrames = max(minFrames, frames(Tuning.speakTranscribeChunkTargetSeconds))
        let maxFrames = max(targetFrames, frames(Tuning.speakTranscribeChunkMaxSeconds))
        let pauseFrames = frames(Tuning.speakTranscribeMinPauseSeconds)
        for level in newLevels {
            levels.append(level)
            let now = levels.count
            let elapsed = now - openFrame
            if elapsed >= targetFrames {
                // A pause has just reached the minimum: cut in its middle (so both sides keep some silence).
                var run = 0
                while run < elapsed, silent(now - 1 - run) { run += 1 }
                if run >= pauseFrames {
                    let cut = now - run + run / 2
                    if cut - openFrame >= minFrames {
                        closed.append(close(at: cut))
                        continue
                    }
                }
            }
            if elapsed >= maxFrames {
                closed.append(close(at: hardCut(minFrames: minFrames, maxFrames: maxFrames)))
            }
        }
        return closed
    }

    /// No pause came: the middle of the longest silent run in [min, max], else the quietest frame.
    private func hardCut(minFrames: Int, maxFrames: Int) -> Int {
        let lo = openFrame + minFrames
        let hi = min(levels.count, openFrame + maxFrames)
        var best: (start: Int, length: Int)? = nil
        var runStart: Int? = nil
        for f in lo...hi {
            if f < hi, silent(f) {
                if runStart == nil { runStart = f }
            } else if let s = runStart {
                if best == nil || f - s > best!.length { best = (s, f - s) }
                runStart = nil
            }
        }
        if let best { return best.start + best.length / 2 }
        // Cut after the quietest frame (the latest of equals, so steady speech is cut at the maximum).
        guard lo < hi else { return hi }
        var quietest = lo
        for f in lo..<hi where levels[f] <= levels[quietest] { quietest = f }
        return min(hi, quietest + 1)
    }

    private mutating func close(at frame: Int) -> Chunk {
        let chunk = Chunk(seq: chunks.count, start: time(openFrame), end: time(frame))
        chunks.append(chunk)
        openFrame = frame
        return chunk
    }

    /// The session ended: the rest becomes the last chunk, unless it is silence only (or empty).
    mutating func finish() -> Chunk? {
        guard !finished else { return nil }
        finished = true
        guard openFrame < levels.count,
              (openFrame..<levels.count).contains(where: { !silent($0) }) else { return nil }
        return close(at: levels.count)
    }
}

// MARK: - Merging chunk results

/// Chunk results → one transcript in session time. A chunk is resolved when it is
/// done (its words) or given up (a gap, no words); the merged transcript runs through
/// the contiguous resolved prefix from seq 0, so what it holds never changes later.
nonisolated struct SpeakChunkMerger: Hashable, Sendable {
    private(set) var resolved: [Int: SpeakTranscribeChunkResult] = [:]

    init() {}

    /// Keeps a done or failed result (the first one for a seq: a re-send is a duplicate).
    /// True when it resolved a new seq.
    @discardableResult
    mutating func add(_ result: SpeakTranscribeChunkResult) -> Bool {
        guard result.status == .done || result.status == .failed, resolved[result.seq] == nil else { return false }
        resolved[result.seq] = result
        return true
    }

    /// A chunk given up (never received, or failed past its attempts): a gap.
    mutating func giveUp(seq: Int) {
        guard resolved[seq] == nil else { return }
        resolved[seq] = SpeakTranscribeChunkResult(seq: seq, start: nil, end: nil, status: .failed, durationSeconds: nil,
                                                   model: nil, words: nil, sentences: nil)
    }

    func isResolved(_ seq: Int) -> Bool { resolved[seq] != nil }

    /// The last seq of the contiguous resolved prefix, nil when seq 0 is not resolved.
    var throughSeq: Int? {
        var seq = -1
        while resolved[seq + 1] != nil { seq += 1 }
        return seq >= 0 ? seq : nil
    }

    /// The words and sentences of the resolved prefix (through `throughSeq`, or less).
    func merged(through limit: Int? = nil) -> (words: [SpokenWord], sentences: [SpeakWordRange]) {
        let snapshot = timeline(through: limit)
        return (snapshot.words, snapshot.sentences)
    }

    func timeline(through limit: Int? = nil) -> SpeakTimelineSnapshot {
        guard let through = throughSeq.map({ min($0, limit ?? $0) }), through >= 0 else { return SpeakTimelineSnapshot() }
        var snapshot = SpeakTimelineSnapshot()
        for seq in 0...through {
            guard let result = resolved[seq] else { continue }
            if result.status == .failed { snapshot.gaps.append(seq) }
            guard result.status == .done, let chunkWords = result.words, !chunkWords.isEmpty else { continue }
            let offset = result.start ?? 0
            let base = snapshot.words.count
            for (index, word) in chunkWords.enumerated() {
                var shifted = word.reindexed(to: base + index, state: .final)
                shifted.start = Self.ms(word.start + offset)
                shifted.end = Self.ms(word.end + offset)
                snapshot.words.append(shifted)
            }
            let ranges = (result.sentences ?? []).filter { $0.first >= 0 && $0.last < chunkWords.count }
            let sentences = ranges.isEmpty ? [SpeakWordRange(0, chunkWords.count - 1)] : ranges
            for sentence in sentences {
                let range = SpeakWordRange(base + sentence.first, base + sentence.last)
                snapshot.completedSpans.append(SpeakTimelineCompletedSpan(sequence: seq, revision: 0, range: range,
                                                                          end: snapshot.words[range.last].end))
            }
        }
        return snapshot
    }

    private static func ms(_ x: Double) -> Double { (x * 1000).rounded() / 1000 }
}

// MARK: - The ledger: what to send, re-send, poll and give up

nonisolated struct SpeakTranscribeLedger: Hashable, Sendable {
    let sessionId: String
    let language: String
    let consent: String
    private(set) var planned: [Int: SpeakChunkPlanner.Chunk] = [:]
    /// Seqs the server accepted (or answered as a duplicate).
    private(set) var acknowledged: Set<Int> = []
    private(set) var attempts: [Int: Int] = [:]
    private(set) var merger = SpeakChunkMerger()
    /// Set once "done" is sent.
    private(set) var lastSeq: Int?
    /// The server confirmed "done".
    private(set) var serverDone = false

    init(sessionId: String, language: String, consent: String) {
        self.sessionId = sessionId
        self.language = language
        self.consent = consent
    }

    mutating func plan(_ chunk: SpeakChunkPlanner.Chunk) {
        planned[chunk.seq] = chunk
    }

    /// The upload for a planned chunk.
    func upload(for seq: Int) -> SpeakTranscribeChunkUpload? {
        guard let c = planned[seq] else { return nil }
        return SpeakTranscribeChunkUpload(sessionId: sessionId, seq: seq, language: language, consent: consent, start: c.start, end: c.end)
    }

    /// Planned chunks not yet accepted and not given up, oldest first.
    var toSend: [Int] {
        planned.keys.filter { !acknowledged.contains($0) && !merger.isResolved($0) }.sorted()
    }

    /// Accepted chunks whose results are still needed (one poll's worth).
    var toPoll: [Int] {
        Array(acknowledged.filter { !merger.isResolved($0) }.sorted().prefix(max(1, Tuning.speakTranscribeMaxSeqsPerPoll)))
    }

    mutating func noteSent(seq: Int, result: SpeakTranscribeSendResult) {
        switch result {
        case .accepted:
            attempts[seq, default: 0] += 1
            acknowledged.insert(seq)
        case .refused:
            attempts[seq, default: 0] += 1
            merger.giveUp(seq: seq)     // the server will never take it (too big, out of range): a gap
        case .failed:
            attempts[seq, default: 0] += 1
            if attempts[seq, default: 0] >= Tuning.speakTranscribeMaxSendAttempts { merger.giveUp(seq: seq) }
        case .offline:
            break                       // nothing reached the server: no attempt is spent, the chunk waits for the network
        }
    }

    /// Seqs given up (never received, refused, or failed past their attempts): the transcript's gaps.
    var gaps: [Int] {
        merger.resolved.values.filter { $0.status == .failed && ($0.words ?? []).isEmpty }.map(\.seq).sorted()
    }

    mutating func noteDone(lastSeq: Int) {
        self.lastSeq = lastSeq
    }

    /// Applies a poll or done answer: results go to the merger; after done, a missing
    /// chunk is sent again until its attempts run out, then it is a gap.
    mutating func apply(_ status: SpeakTranscribeStatus) {
        guard status.sessionId == sessionId else { return }
        for result in status.chunks where planned[result.seq] != nil { merger.add(result) }
        if status.done {
            serverDone = true
            for seq in status.missing where !merger.isResolved(seq) {
                acknowledged.remove(seq)
                if planned[seq] == nil || attempts[seq, default: 0] >= Tuning.speakTranscribeMaxSendAttempts { merger.giveUp(seq: seq) }
            }
        }
    }

    /// Every chunk through the last one is resolved: the transcript is final.
    var isComplete: Bool {
        guard let lastSeq, serverDone else { return false }
        return (0...max(0, lastSeq)).allSatisfy { merger.isResolved($0) }
    }
}

// MARK: - Transport

nonisolated enum SpeakTranscribeSendResult: Hashable, Sendable {
    case accepted(duplicate: Bool)
    /// A 4xx the server will answer the same way again.
    case refused(status: Int)
    /// A network failure or a 5xx: worth another try.
    case failed
    /// No network path: nothing was sent, so no attempt is spent (wave 4, offline handling).
    case offline

    /// The result for an HTTP answer (nil status: no answer at all). Pure, so the
    /// classification is tested: 2xx accepted; 401 (a token that expired mid-session),
    /// 408, 429 and 5xx worth another try; any other 4xx is refused for good (a gap).
    static func classify(statusCode: Int?, duplicate: Bool = false, offline: Bool = false) -> SpeakTranscribeSendResult {
        if offline { return .offline }
        guard let statusCode else { return .failed }
        if (200..<300).contains(statusCode) { return .accepted(duplicate: duplicate) }
        if [401, 408, 429].contains(statusCode) || statusCode >= 500 { return .failed }
        return (400..<500).contains(statusCode) ? .refused(status: statusCode) : .failed
    }

    /// URL errors that mean "no network path" rather than "the server failed".
    static func isOffline(_ error: Error) -> Bool {
        guard let code = (error as? URLError)?.code else { return false }
        return [.notConnectedToInternet, .networkConnectionLost, .cannotFindHost, .cannotConnectToHost,
                .dataNotAllowed, .internationalRoamingOff, .dnsLookupFailed].contains(code)
    }
}

nonisolated protocol SpeakTranscribeTransport: Sendable {
    func send(_ chunk: SpeakTranscribeChunkUpload, audio: Data) async -> SpeakTranscribeSendResult
    func status(_ request: SpeakTranscribeStatusRequest) async -> SpeakTranscribeStatus?
}

/// The multipart body of a chunk upload (pure, so the field names are tested).
nonisolated enum SpeakTranscribeMultipart {
    static func body(_ chunk: SpeakTranscribeChunkUpload, audio: Data, boundary: String, mimeType: String = "audio/mp4") -> Data {
        var body = Data()
        func field(_ name: String, _ value: String) {
            body.append(Data("--\(boundary)\r\nContent-Disposition: form-data; name=\"\(name)\"\r\n\r\n\(value)\r\n".utf8))
        }
        field("v", String(chunk.v))
        field("sessionId", chunk.sessionId)
        field("seq", String(chunk.seq))
        field("language", chunk.language)
        field("consent", chunk.consent)
        field("start", String(chunk.start))
        field("end", String(chunk.end))
        body.append(Data("--\(boundary)\r\nContent-Disposition: form-data; name=\"file\"; filename=\"chunk-\(chunk.seq).m4a\"\r\nContent-Type: \(mimeType)\r\n\r\n".utf8))
        body.append(audio)
        body.append(Data("\r\n--\(boundary)--\r\n".utf8))
        return body
    }
}

/// The live transport: signed requests to `speak-transcribe` through `ProxyClient`.
nonisolated struct ProxySpeakTranscribeTransport: SpeakTranscribeTransport {
    private let ownerID: String?
    private let canSend: @Sendable () async -> Bool

    init(ownerID: String? = nil, canSend: @escaping @Sendable () async -> Bool = { true }) {
        self.ownerID = ownerID
        self.canSend = canSend
    }

    private func matchesOwner(_ signed: URLRequest) -> Bool {
        guard let ownerID else { return true }
        guard let header = signed.value(forHTTPHeaderField: "Authorization"), header.hasPrefix("Bearer "),
              let userID = AIConsentPolicy.userId(fromAccessToken: String(header.dropFirst(7))) else { return false }
        return ownerID == "account:\(userID)"
    }

    func send(_ chunk: SpeakTranscribeChunkUpload, audio: Data) async -> SpeakTranscribeSendResult {
        guard audio.count <= Tuning.speakTranscribeMaxChunkBytes else { return .refused(status: 413) }
        guard ProxyClient.isAvailable, let url = ProxyClient.functionURL(Tuning.speakTranscribeFunction) else { return .failed }
        let boundary = "Boundary-\(UUID().uuidString)"
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = Tuning.speakTranscribeTimeout
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        request.httpBody = SpeakTranscribeMultipart.body(chunk, audio: audio, boundary: boundary)
        // No session (signed out) or no AI consent: refused, never retried into a loop (AS-2).
        guard !Task.isCancelled, await canSend() else { return .refused(status: 403) }
        guard let signed = await ProxyClient.authorized(request) else { return .refused(status: 401) }
        guard matchesOwner(signed), !Task.isCancelled, await canSend(), !Task.isCancelled else { return .refused(status: 403) }
        do {
            let (data, response) = try await URLSession.shared.data(for: signed)
            guard let http = response as? HTTPURLResponse else { return .failed }
            let duplicate = (try? JSONDecoder().decode(SpeakTranscribeAccepted.self, from: data))?.duplicate ?? false
            return SpeakTranscribeSendResult.classify(statusCode: http.statusCode, duplicate: duplicate)
        } catch {
            return SpeakTranscribeSendResult.classify(statusCode: nil, offline: SpeakTranscribeSendResult.isOffline(error))
        }
    }

    func status(_ request: SpeakTranscribeStatusRequest) async -> SpeakTranscribeStatus? {
        guard ProxyClient.isAvailable, let url = ProxyClient.functionURL(Tuning.speakTranscribeFunction),
              let body = try? JSONEncoder().encode(request) else { return nil }
        var http = URLRequest(url: url)
        http.httpMethod = "POST"
        http.timeoutInterval = Tuning.speakTranscribeTimeout
        http.setValue("application/json", forHTTPHeaderField: "Content-Type")
        http.httpBody = body
        guard !Task.isCancelled, await canSend(),
              let signed = await ProxyClient.authorized(http), matchesOwner(signed),
              !Task.isCancelled, await canSend(), !Task.isCancelled,
              let reply = try? await URLSession.shared.data(for: signed),
              let response = reply.1 as? HTTPURLResponse, (200..<300).contains(response.statusCode) else { return nil }
        return try? JSONDecoder().decode(SpeakTranscribeStatus.self, from: reply.0)
    }
}

// MARK: - The uploader

/// Drives the ledger with a transport: send each chunk as it closes, poll for
/// results, and finish with "done" (re-sending what the server never got). The
/// caller owns the clock: it calls `refresh()` when it wants results, or
/// `finishAndWait` once the session ends (wave 4: retries with backoff, offline
/// handling, a bounded wait that hands back what is ready and can be resumed).
actor SpeakTranscribeUploader {
    private(set) var ledger: SpeakTranscribeLedger
    private var audio: [Int: Data] = [:]
    private let transport: any SpeakTranscribeTransport
    private var sending = false
    private var polling = false
    /// When the server last asked to be polled again, seconds.
    private(set) var pollAfterSeconds: Double = Tuning.speakTranscribeDefaultPollSeconds
    /// Calls in a row that reached nothing (a failed or offline send, an unanswered poll): the backoff's input.
    private(set) var consecutiveFailures = 0
    /// The last send went nowhere for want of a network path.
    private(set) var isOffline = false
    /// The last chunk refused for good (its HTTP status), for the learner-facing outcome.
    private(set) var lastRefusal: Int?

    init(sessionId: String, language: String, consent: String, transport: any SpeakTranscribeTransport = ProxySpeakTranscribeTransport()) {
        self.ledger = SpeakTranscribeLedger(sessionId: sessionId, language: language, consent: consent)
        self.transport = transport
    }

    /// Stages the original upload identity and bytes before any network wait.
    @discardableResult
    func stage(_ chunk: SpeakChunkPlanner.Chunk, audio data: Data) -> Bool {
        if let existing = ledger.planned[chunk.seq] {
            return existing == chunk && audio[chunk.seq] == data
        }
        guard ledger.lastSeq == nil else { return false }
        ledger.plan(chunk)
        audio[chunk.seq] = data
        return true
    }

    /// A chunk the planner closed, with its encoded audio: sent at once.
    @discardableResult
    func add(_ chunk: SpeakChunkPlanner.Chunk, audio data: Data) async -> Bool {
        guard stage(chunk, audio: data) else { return false }
        await sendPending()
        return true
    }

    /// Sends every planned chunk not yet accepted (retries after a failure). Offline,
    /// it stops at the first chunk that could not leave: the rest wait for the network.
    func sendPending() async {
        guard !sending else { return }
        sending = true
        defer { sending = false }
        for seq in ledger.toSend {
            guard !Task.isCancelled else { return }
            guard !ledger.acknowledged.contains(seq), !ledger.merger.isResolved(seq),
                  let upload = ledger.upload(for: seq), let data = audio[seq] else { continue }
            let result = await transport.send(upload, audio: data)
            guard !Task.isCancelled else { return }
            ledger.noteSent(seq: seq, result: result)
            switch result {
            case .accepted:
                consecutiveFailures = 0
                isOffline = false
            case .refused(let status):
                lastRefusal = status
            case .failed:
                consecutiveFailures += 1
                isOffline = false
            case .offline:
                consecutiveFailures += 1
                isOffline = true
                return
            }
        }
    }

    /// Asks for the results still needed; returns the merged transcript so far.
    @discardableResult
    func refresh() async -> (words: [SpokenWord], sentences: [SpeakWordRange]) {
        guard !polling, !Task.isCancelled else { return ledger.merger.merged() }
        polling = true
        defer { polling = false }
        await sendPending()
        let seqs = ledger.toPoll
        if !Task.isCancelled, !seqs.isEmpty || (ledger.lastSeq != nil && !ledger.isComplete) {
            let op: SpeakTranscribeStatusRequest.Op = ledger.lastSeq != nil && !ledger.serverDone ? .done : .poll
            let request = SpeakTranscribeStatusRequest(op: op, sessionId: ledger.sessionId, seqs: seqs,
                                                        lastSeq: op == .done ? ledger.lastSeq : nil)
            let status = await transport.status(request)
            guard !Task.isCancelled else { return ledger.merger.merged() }
            if let status, status.sessionId == ledger.sessionId {
                ledger.apply(status)
                pollAfterSeconds = status.pollAfterSeconds > 0 ? status.pollAfterSeconds : Tuning.speakTranscribeDefaultPollSeconds
                consecutiveFailures = 0
            } else {
                consecutiveFailures += 1
            }
        }
        if ledger.isComplete { audio.removeAll() }
        return ledger.merger.merged()
    }

    /// The session ended: names the last chunk (nil when none was planned) and asks once.
    @discardableResult
    func finish() async -> (words: [SpokenWord], sentences: [SpeakWordRange]) {
        guard let last = ledger.planned.keys.max() else { return ([], []) }
        ledger.noteDone(lastSeq: last)
        return await refresh()
    }

    /// The deadline includes sends and polls in flight. The returned revision
    /// marks missing work with gaps; a separate retry can still resume the ledger.
    func finishAndWait(maxWait: Double = Tuning.speakTranscribeFinishWaitSeconds,
                       sleep: @Sendable @escaping (Double) async -> Void = SpeakTranscribeUploader.sleep) async -> SpeakTranscriptResult {
        guard let last = ledger.planned.keys.max() else { return result }
        ledger.noteDone(lastSeq: last)
        let (signals, signal) = AsyncStream<Void>.makeStream()
        let drain = Task {
            await drainResults(maxWait: maxWait, sleep: sleep)
            signal.yield(())
        }
        let deadline = Task {
            await Self.sleep(maxWait)
            signal.yield(())
        }
        defer {
            signal.finish()
            drain.cancel()
            deadline.cancel()
        }
        var waits = signals.makeAsyncIterator()
        _ = await waits.next()
        return transcript(closing: true)
    }

    private func drainResults(maxWait: Double, sleep: @Sendable (Double) async -> Void) async {
        await refresh()
        var waited = 0.0
        while !ledger.isComplete, waited < maxWait, !Task.isCancelled {
            let delay = SpeakTranscribeBackoff.delay(consecutiveFailures: consecutiveFailures, pollAfter: pollAfterSeconds)
            let step = max(0.01, min(delay, maxWait - waited))
            await sleep(step)
            waited += step
            await refresh()
        }
    }

    /// The stable transcript as it stands, with its completeness and gaps.
    var result: SpeakTranscriptResult { transcript(closing: false) }

    private func transcript(closing: Bool) -> SpeakTranscriptResult {
        var merger = ledger.merger
        if closing, let last = ledger.lastSeq {
            for seq in 0...last where !merger.isResolved(seq) { merger.giveUp(seq: seq) }
        }
        let snapshot = merger.timeline()
        return SpeakTranscriptResult(words: snapshot.words, sentences: snapshot.sentences, complete: ledger.isComplete,
                                     gaps: snapshot.gaps, chunks: ledger.planned.count, offline: isOffline,
                                     refusedStatus: lastRefusal, completedSpans: snapshot.completedSpans)
    }

    var isComplete: Bool { ledger.isComplete }

    /// The real clock's sleep (tests pass a virtual one).
    static let sleep: @Sendable (Double) async -> Void = { seconds in
        try? await Task.sleep(nanoseconds: UInt64(max(0, seconds) * 1_000_000_000))
    }
}
