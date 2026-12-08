//
//  SpeakClientTests.swift
//  OkiriTests
//
//  The speaking device client (wave 4): the speak-route table client and its cache,
//  the transcript plan per tier (French and the synthetic `xx`), the send
//  classification, offline handling (no attempt spent, a bounded wait that hands
//  back what is ready and resumes), backoff and the learner-facing outcome. Against
//  the shared fixtures `speak/routing_v1.json` and `speak/transcribe_v1.json`.
//  Placeholder tokens only.
//

import Foundation
import Testing
@testable import Okiri

/// A `speak-transcribe` that can be offline, and answers results from the fixture.
nonisolated final class SwitchableTranscribeTransport: SpeakTranscribeTransport, @unchecked Sendable {
    private let lock = NSLock()
    private var stored: Set<Int> = []
    private var lastSeq: Int?
    private var _online: Bool
    private(set) var sendCalls = 0
    private(set) var statusCalls = 0
    let results: [Int: SpeakTranscribeChunkResult]
    let sessionId: String

    init(sessionId: String, results: [Int: SpeakTranscribeChunkResult], online: Bool) {
        self.sessionId = sessionId
        self.results = results
        self._online = online
    }

    var online: Bool {
        get { lock.withLock { _online } }
        set { lock.withLock { _online = newValue } }
    }

    func send(_ chunk: SpeakTranscribeChunkUpload, audio: Data) async -> SpeakTranscribeSendResult {
        lock.withLock {
            sendCalls += 1
            guard _online else { return .offline }
            let duplicate = stored.contains(chunk.seq)
            stored.insert(chunk.seq)
            return .accepted(duplicate: duplicate)
        }
    }

    func status(_ request: SpeakTranscribeStatusRequest) async -> SpeakTranscribeStatus? {
        lock.withLock {
            statusCalls += 1
            guard _online else { return nil }
            if request.op == .done { lastSeq = request.lastSeq }
            let chunks = request.seqs.compactMap { seq -> SpeakTranscribeChunkResult? in
                stored.contains(seq) ? results[seq] : nil
            }
            let missing = lastSeq.map { last in (0...last).filter { !stored.contains($0) } } ?? []
            return SpeakTranscribeStatus(sessionId: sessionId, done: lastSeq != nil, lastSeq: lastSeq, missing: missing,
                                         pollAfterSeconds: 2, chunks: chunks)
        }
    }
}

nonisolated final class MemoryRouteStore: SpeakRouteStore, @unchecked Sendable {
    private let lock = NSLock()
    private var entry: SpeakRouteCacheEntry?
    private(set) var saves = 0
    init(_ entry: SpeakRouteCacheEntry? = nil) { self.entry = entry }
    func load() -> SpeakRouteCacheEntry? { lock.withLock { entry } }
    func save(_ entry: SpeakRouteCacheEntry) { lock.withLock { self.entry = entry; saves += 1 } }
}

nonisolated final class FixtureRouteFetcher: SpeakRouteFetcher, @unchecked Sendable {
    private let lock = NSLock()
    private let answer: SpeakRouteConfig?
    private(set) var calls = 0
    init(_ answer: SpeakRouteConfig?) { self.answer = answer }
    func fetch() async -> SpeakRouteConfig? { lock.withLock { calls += 1; return answer } }
}

/// A virtual clock's sleep: records the delays, returns at once.
nonisolated final class VirtualSleep: @unchecked Sendable {
    private let lock = NSLock()
    private(set) var delays: [Double] = []
    var onSleep: (@Sendable (Int) -> Void)?
    func sleep(_ seconds: Double) async {
        let count = lock.withLock { delays.append(seconds); return delays.count }
        onSleep?(count)
    }
    var total: Double { lock.withLock { delays.reduce(0, +) } }
}

@MainActor
struct SpeakClientTests {
    private struct TranscribeFixture: Decodable {
        struct Chunk: Decodable { let seq: Int; let start: Double; let end: Double; let result: SpeakTranscribeChunkResult }
        struct Merged: Decodable { let throughSeq: Int; let words: [SpokenWord]; let sentences: [SpeakWordRange] }
        let sessionId: String
        let language: String
        let chunks: [Chunk]
        let merged: Merged
    }

    private func routingData() throws -> Data { try #require(FeedContractFixtures.data("speak/routing_v1.json")) }

    private func table() throws -> SpeakRoutingTable { try #require(SpeakRouteConfig.decode(try routingData())).table }

    private func transcribe() throws -> TranscribeFixture {
        try JSONDecoder().decode(TranscribeFixture.self, from: try #require(FeedContractFixtures.data("speak/transcribe_v1.json")))
    }

    /// The same table with the synthetic language routed to `tier`.
    private func withXX(_ tier: SpeakTier) throws -> SpeakRoutingTable {
        let t = try table()
        var recognisers = t.recognisers
        recognisers["xx"] = tier
        return SpeakRoutingTable(version: t.version, agentLanguages: t.agentLanguages, recognisers: recognisers)
    }

    // MARK: The speak-route answer

    @Test func theSpeakRouteBodyDecodesToTheServersTable() throws {
        let config = try #require(SpeakRouteConfig.decode(try routingData()))
        #expect(config.v == SpeakSession.contractVersion)
        #expect(config.table.version == 2)
        #expect(config.table.tier(for: "fr") == .liveTagged)
        #expect(config.table.tier(for: "sw") == .liveTarget)
        #expect(config.table.tier(for: "ln") == .chunked)
        // Not a usable answer: another contract version, a versionless table, garbage.
        #expect(SpeakRouteConfig.decode(Data(#"{"v":9,"table":{"version":2,"agentLanguages":[],"recognisers":{}}}"#.utf8)) == nil)
        #expect(SpeakRouteConfig.decode(Data(#"{"v":1,"table":{"version":0,"agentLanguages":[],"recognisers":{}}}"#.utf8)) == nil)
        #expect(SpeakRouteConfig.decode(Data("not json".utf8)) == nil)
        #expect(SpeakRouteConfig.decode(Data(#"{"v":1,"table":{"version":2,"agentLanguages":[],"recognisers":{"fr":"warp"}}}"#.utf8)) == nil,
                "an unknown tier is not guessed at")
    }

    @Test func theRouteClientServesTheCacheRefreshesWhenStaleAndFallsBackOffline() async throws {
        let config = try #require(SpeakRouteConfig.decode(try routingData()))
        let now = Date(timeIntervalSince1970: 1_800_000_000)

        // Nothing cached, nothing fetched: not known yet.
        let empty = SpeakRouteClient(store: MemoryRouteStore(), fetcher: FixtureRouteFetcher(nil))
        #expect(await empty.table(now: now) == .empty)

        // First fetch is saved; a fresh cache is served without fetching again.
        let store = MemoryRouteStore()
        let fetcher = FixtureRouteFetcher(config)
        let client = SpeakRouteClient(store: store, fetcher: fetcher)
        #expect(await client.table(now: now) == config.table)
        #expect(await client.table(now: now.addingTimeInterval(60)) == config.table)
        #expect(fetcher.calls == 1 && store.saves == 1)
        // Stale: fetched again.
        _ = await client.table(now: now.addingTimeInterval(Tuning.speakRouteRefreshSeconds + 1))
        #expect(fetcher.calls == 2)

        // Stale and the fetch fails (offline): the old table still routes.
        let old = SpeakRouteCacheEntry(table: config.table, fetchedAt: now.timeIntervalSince1970 - 10 * Tuning.speakRouteRefreshSeconds)
        let offline = SpeakRouteClient(store: MemoryRouteStore(old), fetcher: FixtureRouteFetcher(nil))
        #expect(await offline.table(now: now) == config.table)
        #expect(await offline.cachedTable() == config.table)
        // A clock set back before the fetch counts as stale, never as fresh for ever.
        #expect(SpeakRouteCacheEntry(table: config.table, fetchedAt: now.timeIntervalSince1970 + 3600).isStale(now: now))
    }

    @Test func theRouteCacheSurvivesARelaunchInUserDefaults() throws {
        let config = try #require(SpeakRouteConfig.decode(try routingData()))
        let defaults = try #require(UserDefaults(suiteName: "speak-route-\(UUID().uuidString)"))
        let store = DefaultsSpeakRouteStore(defaults: defaults, key: "k")
        #expect(store.load() == nil)
        store.save(SpeakRouteCacheEntry(table: config.table, fetchedAt: 42))
        #expect(DefaultsSpeakRouteStore(defaults: defaults, key: "k").load() == SpeakRouteCacheEntry(table: config.table, fetchedAt: 42))
    }

    // MARK: The plan per tier

    @Test func everyTierHasOnePlanAndTheJournalKeepsOnePath() throws {
        let t = try table()
        // French: live-tagged on the table; transcribed after the session until the live client ships.
        let fr = SpeakTranscriptPlan.journal(language: "fr-FR", nativeLanguage: "en", table: t, liveStreaming: false)
        #expect(fr.source == .afterSession && fr.language == "fr")
        #expect(fr.decision == SpeakRouteDecision(route: .ownPipeline, recogniser: .liveTagged, liveBridges: true))
        #expect(SpeakTranscriptPlan.journal(language: "fr", nativeLanguage: "en", table: t, liveStreaming: true).source == .liveTagged)
        #expect(SpeakTranscriptPlan.journal(language: "fr", nativeLanguage: "zh", table: t, liveStreaming: true).source == .liveTarget)
        // Swahili: live, target only.
        #expect(SpeakTranscriptPlan.journal(language: "sw", nativeLanguage: "en", table: t, liveStreaming: true).source == .liveTarget)
        #expect(SpeakTranscriptPlan.journal(language: "sw", nativeLanguage: "en", table: t, liveStreaming: false).source == .afterSession)
        // Lingala, Haitian Creole, Igbo: the speech worker, chunk by chunk during the session.
        for code in ["ln", "ht", "ig"] {
            #expect(SpeakTranscriptPlan.journal(language: code, nativeLanguage: "fr", table: t).source == .chunked, "\(code)")
        }
        // A language the agents platform takes but no recogniser writes: off for the journal.
        #expect(SpeakTranscriptPlan.journal(language: "yo", nativeLanguage: "en", table: t).source == .unavailable)
        // Today's default: live streaming is not on the device yet.
        #expect(!Tuning.speakLiveStreamingAvailable)
    }

    @Test func theSyntheticLanguageRoutesByTheTableOnly() throws {
        let t = try table()
        #expect(SpeakTranscriptPlan.journal(language: "xx", nativeLanguage: "en", table: t).source == .unavailable,
                "a known table without xx: off")
        #expect(SpeakTranscriptPlan.journal(language: "xx", nativeLanguage: "en", table: .empty).source == .afterSession,
                "the table not known yet: the recording is still transcribed after the session")
        #expect(SpeakTranscriptPlan.journal(language: "xx", nativeLanguage: "en", table: try withXX(.chunked)).source == .chunked)
        #expect(SpeakTranscriptPlan.journal(language: "xx", nativeLanguage: "en", table: try withXX(.liveTarget), liveStreaming: true).source == .liveTarget)
        #expect(SpeakTranscriptPlan.journal(language: "xx", nativeLanguage: "en", table: try withXX(.liveTagged), liveStreaming: true).source == .liveTagged)
        #expect(SpeakTranscriptPlan.journal(language: "xx", nativeLanguage: "zh", table: try withXX(.liveTagged), liveStreaming: true).source == .liveTarget,
                "per-word tags need the learner's own language in the tagged set too")
    }

    // MARK: Sending

    @Test func sendsAreClassifiedForRetriesGapsAndOffline() {
        #expect(SpeakTranscribeSendResult.classify(statusCode: 202) == .accepted(duplicate: false))
        #expect(SpeakTranscribeSendResult.classify(statusCode: 200, duplicate: true) == .accepted(duplicate: true))
        for retry in [401, 408, 429, 500, 502, 503] {
            #expect(SpeakTranscribeSendResult.classify(statusCode: retry) == .failed, "\(retry)")
        }
        for gap in [400, 403, 404, 409, 413, 422] {
            #expect(SpeakTranscribeSendResult.classify(statusCode: gap) == .refused(status: gap), "\(gap)")
        }
        #expect(SpeakTranscribeSendResult.classify(statusCode: nil) == .failed)
        #expect(SpeakTranscribeSendResult.classify(statusCode: nil, offline: true) == .offline)
        #expect(SpeakTranscribeSendResult.isOffline(URLError(.notConnectedToInternet)))
        #expect(SpeakTranscribeSendResult.isOffline(URLError(.networkConnectionLost)))
        #expect(!SpeakTranscribeSendResult.isOffline(URLError(.timedOut)))
        #expect(!SpeakTranscribeSendResult.isOffline(CocoaError(.fileNoSuchFile)))
    }

    @Test func offlineSendsSpendNoAttempt() throws {
        let f = try transcribe()
        var ledger = SpeakTranscribeLedger(sessionId: f.sessionId, language: f.language, consent: "none")
        ledger.plan(SpeakChunkPlanner.Chunk(seq: 0, start: 0, end: 6.5))
        for _ in 0..<(Tuning.speakTranscribeMaxSendAttempts * 3) { ledger.noteSent(seq: 0, result: .offline) }
        #expect(ledger.toSend == [0], "still waiting for the network, never a gap")
        #expect(ledger.attempts[0, default: 0] == 0)
        ledger.noteSent(seq: 0, result: .accepted(duplicate: false))
        #expect(ledger.toSend.isEmpty && ledger.toPoll == [0])
        #expect(ledger.gaps.isEmpty)
    }

    @Test func backoffFollowsTheServerThenGrowsAndCaps() {
        #expect(SpeakTranscribeBackoff.delay(consecutiveFailures: 0, pollAfter: 2) == 2)
        #expect(SpeakTranscribeBackoff.delay(consecutiveFailures: 0, pollAfter: 0) == Tuning.speakTranscribeDefaultPollSeconds)
        let delays = (1...8).map { SpeakTranscribeBackoff.delay(consecutiveFailures: $0, pollAfter: 0.5) }
        #expect(zip(delays, delays.dropFirst()).allSatisfy { $0 <= $1 }, "never shrinks while failures go on")
        #expect(delays.first == Tuning.speakTranscribeBackoffBaseSeconds)
        #expect(delays.last == Tuning.speakTranscribeBackoffMaxSeconds)
    }

    // MARK: The session end: wait, offline, resume

    private func chunks(_ f: TranscribeFixture) -> [(SpeakChunkPlanner.Chunk, Data)] {
        f.chunks.map { (SpeakChunkPlanner.Chunk(seq: $0.seq, start: $0.start, end: $0.end), Data(repeating: UInt8($0.seq), count: 32)) }
    }

    @Test func theWordsArriveAfterDoneWithinTheWait() async throws {
        let f = try transcribe()
        let results = Dictionary(uniqueKeysWithValues: f.chunks.filter { $0.result.status == .done }.map { ($0.seq, $0.result) })
        let transport = SwitchableTranscribeTransport(sessionId: f.sessionId, results: results, online: true)
        let uploader = SpeakTranscribeUploader(sessionId: f.sessionId, language: f.language, consent: "none", transport: transport)
        for (chunk, data) in chunks(f) where results[chunk.seq] != nil { await uploader.add(chunk, audio: data) }
        let clock = VirtualSleep()
        let result = await uploader.finishAndWait(maxWait: 30, sleep: { await clock.sleep($0) })
        #expect(result.complete)
        #expect(result.words == f.merged.words && result.sentences == f.merged.sentences)
        #expect(result.outcome == .text(f.merged.words.map(\.text).joined(separator: " ")))
        #expect(result.gaps.isEmpty && !result.offline)
    }

    @Test func offlineAtTheEndWaitsBoundedThenResumesWithNothingSentTwice() async throws {
        let f = try transcribe()
        let results = Dictionary(uniqueKeysWithValues: f.chunks.filter { $0.result.status == .done }.map { ($0.seq, $0.result) })
        let transport = SwitchableTranscribeTransport(sessionId: f.sessionId, results: results, online: false)
        let uploader = SpeakTranscribeUploader(sessionId: f.sessionId, language: f.language, consent: "none", transport: transport)
        for (chunk, data) in chunks(f) where results[chunk.seq] != nil { await uploader.add(chunk, audio: data) }

        let clock = VirtualSleep()
        let waited = await uploader.finishAndWait(maxWait: 20, sleep: { await clock.sleep($0) })
        #expect(!waited.complete && waited.words.isEmpty && waited.offline)
        #expect(waited.outcome == .failed(.offline))
        #expect(clock.total <= 20 + 1e-9, "never a wait without end")
        #expect(clock.delays.count >= 2 && clock.delays.dropLast().allSatisfy { $0 > 2 },
                "backs off past the poll interval while nothing gets through")
        #expect(await uploader.ledger.gaps.isEmpty, "offline never turns a chunk into a gap")

        // The network is back: the same uploader finishes the session.
        transport.online = true
        let resumed = await uploader.finishAndWait(maxWait: 20, sleep: { await clock.sleep($0) })
        #expect(resumed.complete)
        #expect(resumed.words == f.merged.words)
        let sendsAfter = transport.sendCalls
        _ = await uploader.finishAndWait(maxWait: 20, sleep: { await clock.sleep($0) })
        #expect(transport.sendCalls == sendsAfter, "a complete session sends nothing more")
    }

    @Test func aServiceThatNeverAnswersEndsAsAFailureNotAHang() async throws {
        let f = try transcribe()
        let transport = SwitchableTranscribeTransport(sessionId: f.sessionId, results: [:], online: true)
        let uploader = SpeakTranscribeUploader(sessionId: f.sessionId, language: f.language, consent: "none", transport: transport)
        let (chunk, data) = chunks(f)[0]
        await uploader.add(chunk, audio: data)
        let clock = VirtualSleep()
        let result = await uploader.finishAndWait(maxWait: 10, sleep: { await clock.sleep($0) })
        #expect(!result.complete && result.words.isEmpty)
        #expect(result.outcome == .failed(.serviceUnavailable))
        #expect(clock.total <= 10 + 1e-9)
    }

    // MARK: The outcome

    @Test func theOutcomeSaysWhyNothingCame() {
        let word = SpokenWord(index: 0, text: "z0", start: 0, end: 1, confidence: 0.9, lang: .target)
        #expect(SpeakTranscriptResult(words: [word], sentences: [SpeakWordRange(0, 0)], complete: false, gaps: [1]).outcome == .text("z0"),
                "words that arrived are kept even with a gap")
        #expect(SpeakTranscriptResult(words: [], sentences: [], complete: true).outcome == .nothingHeard)
        #expect(SpeakTranscriptResult(words: [], sentences: [], complete: true, gaps: [0], refusedStatus: 401).outcome == .failed(.noKey))
        #expect(SpeakTranscriptResult(words: [], sentences: [], complete: true, gaps: [0]).outcome == .failed(.serviceUnavailable))
        let typed = SpeakTranscriptResult.fromText("  z0  z1 z2 ")
        #expect(typed.words.map(\.text) == ["z0", "z1", "z2"] && typed.words.map(\.index) == [0, 1, 2])
        #expect(typed.sentences == [SpeakWordRange(0, 2)] && typed.text == "z0 z1 z2" && typed.complete)
        #expect(SpeakTranscriptResult.fromText("").sentences.isEmpty)
    }
}
