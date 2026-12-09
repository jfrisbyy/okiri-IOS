//
//  SpeakTranscriptClient.swift
//  Okiri
//
//  The speaking device client (wave 4): the ONE journal transcript path wired to
//  the deployed functions (owner, 8 December 2026: "speech → transcript → an LLM
//  reads the transcript and finds the native-language parts and the gaps"; the
//  only thing that differs by language is which recogniser writes the transcript).
//
//   • `SpeakRouteClient`: the routing table `speak-route` serves
//     (`CONFIG.speak.routing`), kept on the device so routing changes without a
//     release and still answers offline. The phone holds no language list.
//   • `SpeakTranscriptPlan` (pure): which recogniser writes THIS session's
//     transcript — the speech worker chunk by chunk during the session
//     (`chunked`, speak-transcribe), or a live recogniser (`liveTagged`,
//     `liveTarget`). Until the live streaming client ships
//     (`Tuning.speakLiveStreamingAvailable`), a live-tier language is transcribed
//     right after the session through `stt-proxy` (docs/speaking-engine-design.md
//     §1.9: "live never worked → transcribe the recording after the swipe").
//   • `SpeakTranscribeBackoff` (pure): how long to wait before the next poll or retry.
//   • `SpeakTranscriptResult`: what the path hands on — words in session time, the
//     sentences, whether it is complete, the gaps — and the learner-facing outcome.
//
//  Language-neutral and view-free: every rule here reads the language code only.
//

import Foundation

// MARK: - What the path hands on

/// The transcript one session produced, whichever recogniser wrote it.
nonisolated struct SpeakTranscriptResult: Hashable, Sendable {
    let words: [SpokenWord]
    let sentences: [SpeakWordRange]
    /// Sentence provenance for results merged from the chunk stream.
    let completedSpans: [SpeakTimelineCompletedSpan]?
    /// Every chunk is resolved (words or a gap): the transcript will not change.
    let complete: Bool
    /// Seqs that became gaps (never received, refused, or failed past their attempts).
    let gaps: [Int]
    /// Chunks planned (0 for a transcript written after the session).
    let chunks: Int
    /// The last send went nowhere for want of a network.
    let offline: Bool
    /// The HTTP status of the last chunk refused for good, if any.
    let refusedStatus: Int?

    init(words: [SpokenWord], sentences: [SpeakWordRange], complete: Bool, gaps: [Int] = [], chunks: Int = 0,
         offline: Bool = false, refusedStatus: Int? = nil, completedSpans: [SpeakTimelineCompletedSpan]? = nil) {
        self.words = words
        self.sentences = sentences
        self.completedSpans = completedSpans
        self.complete = complete
        self.gaps = gaps
        self.chunks = chunks
        self.offline = offline
        self.refusedStatus = refusedStatus
    }

    /// The transcript as plain text (the words in order, one space apart).
    var text: String {
        words.map(\.text).filter { !$0.isEmpty }.joined(separator: " ")
    }

    /// A one-line transcript (no word times) from a recogniser that returns text only
    /// (`stt-proxy`): one word per token, target-tagged, final, no confidence; one sentence.
    static func fromText(_ text: String) -> SpeakTranscriptResult {
        let tokens = text.split(whereSeparator: { $0.isWhitespace }).map(String.init)
        let words = tokens.enumerated().map { SpokenWord(index: $0.offset, text: $0.element, start: 0, end: 0, confidence: nil, lang: .target) }
        return SpeakTranscriptResult(words: words, sentences: words.isEmpty ? [] : [SpeakWordRange(0, words.count - 1)], complete: true)
    }

    /// What the learner-facing surfaces show: the words; "nothing heard" when every
    /// chunk came back empty; else why nothing came (offline, signed out, the service).
    var outcome: TranscriptionOutcome {
        let clean = text.trimmingCharacters(in: .whitespacesAndNewlines)
        if !clean.isEmpty { return .text(clean) }
        if offline { return .failed(.offline) }
        if refusedStatus == 401 || refusedStatus == 403 { return .failed(.noKey) }
        if !gaps.isEmpty || !complete { return .failed(.serviceUnavailable) }
        return .nothingHeard
    }
}

// MARK: - Backoff

nonisolated enum SpeakTranscribeBackoff {
    /// Seconds before the next poll: the server's `pollAfterSeconds` while things go
    /// well; after failures in a row, an exponential backoff from
    /// `Tuning.speakTranscribeBackoffBaseSeconds` capped at `…BackoffMaxSeconds`.
    static func delay(consecutiveFailures: Int, pollAfter: Double) -> Double {
        let poll = pollAfter > 0 ? pollAfter : Tuning.speakTranscribeDefaultPollSeconds
        guard consecutiveFailures > 0 else { return poll }
        let exponent = Double(min(consecutiveFailures - 1, 16))
        let backoff = Tuning.speakTranscribeBackoffBaseSeconds * pow(2, exponent)
        return max(poll, min(Tuning.speakTranscribeBackoffMaxSeconds, backoff))
    }
}

// MARK: - The routing table from speak-route

/// The `speak-route` answer: `{v, table, modes}` (`routeConfigBody` in
/// `_shared/speak_route.ts`). Only the table is read; the modes stay the phone's own
/// mirror (`SpeakCallModeRules`), pinned to the server by the shared fixture.
nonisolated struct SpeakRouteConfig: Decodable, Hashable, Sendable {
    let v: Int
    let table: SpeakRoutingTable

    /// Nil for anything that is not a usable answer (another contract version, a table
    /// with no version, malformed JSON).
    static func decode(_ data: Data) -> SpeakRouteConfig? {
        guard let config = try? JSONDecoder().decode(SpeakRouteConfig.self, from: data),
              config.v == SpeakSession.contractVersion, config.table.version > 0 else { return nil }
        return config
    }
}

/// The last table the phone saw, and when.
nonisolated struct SpeakRouteCacheEntry: Codable, Hashable, Sendable {
    let table: SpeakRoutingTable
    /// Epoch seconds of the fetch.
    let fetchedAt: Double

    /// Older than `Tuning.speakRouteRefreshSeconds` (or from the future: a clock change).
    func isStale(now: Date) -> Bool {
        let age = now.timeIntervalSince1970 - fetchedAt
        return age < 0 || age >= Tuning.speakRouteRefreshSeconds
    }
}

/// Where the last table is kept (UserDefaults on the device, memory in tests).
nonisolated protocol SpeakRouteStore: Sendable {
    func load() -> SpeakRouteCacheEntry?
    func save(_ entry: SpeakRouteCacheEntry)
}

nonisolated struct DefaultsSpeakRouteStore: SpeakRouteStore, @unchecked Sendable {
    let defaults: UserDefaults
    let key: String

    init(defaults: UserDefaults = .standard, key: String = Tuning.speakRouteCacheKey) {
        self.defaults = defaults
        self.key = key
    }

    func load() -> SpeakRouteCacheEntry? {
        guard let data = defaults.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(SpeakRouteCacheEntry.self, from: data)
    }

    func save(_ entry: SpeakRouteCacheEntry) {
        guard let data = try? JSONEncoder().encode(entry) else { return }
        defaults.set(data, forKey: key)
    }
}

/// Fetches the table (a protocol so tests answer from the fixture).
nonisolated protocol SpeakRouteFetcher: Sendable {
    /// The decoded answer, nil when there was none (offline, an error, a bad body).
    func fetch() async -> SpeakRouteConfig?
}

/// The live fetcher: `GET speak-route` (verify_jwt off: read-only configuration, no learner data).
nonisolated struct ProxySpeakRouteFetcher: SpeakRouteFetcher {
    init() {}

    func fetch() async -> SpeakRouteConfig? {
        guard ProxyClient.isAvailable, let url = ProxyClient.functionURL(Tuning.speakRouteFunction) else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = Tuning.speakRouteTimeout
        let anon = OkiriBackend.key.trimmingCharacters(in: .whitespacesAndNewlines)
        if !anon.isEmpty { request.setValue(anon, forHTTPHeaderField: "apikey") }
        guard let (data, response) = try? await URLSession.shared.data(for: request),
              let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else { return nil }
        return SpeakRouteConfig.decode(data)
    }
}

/// The routing table as the device knows it: the cached one while fresh, a fetch
/// when stale, and the cached one again (however old) when the fetch fails. With
/// nothing ever fetched it is `.empty` (version 0): "not known yet".
actor SpeakRouteClient {
    static let shared = SpeakRouteClient()

    private let store: any SpeakRouteStore
    private let fetcher: any SpeakRouteFetcher
    private var entry: SpeakRouteCacheEntry?
    private var loaded = false

    init(store: any SpeakRouteStore = DefaultsSpeakRouteStore(), fetcher: any SpeakRouteFetcher = ProxySpeakRouteFetcher()) {
        self.store = store
        self.fetcher = fetcher
    }

    /// The table to route with now (fetching first when the cached one is stale or missing).
    func table(now: Date = Date()) async -> SpeakRoutingTable {
        if !loaded {
            entry = store.load()
            loaded = true
        }
        if let entry, !entry.isStale(now: now) { return entry.table }
        if let fresh = await fetcher.fetch() {
            let next = SpeakRouteCacheEntry(table: fresh.table, fetchedAt: now.timeIntervalSince1970)
            entry = next
            store.save(next)
            return fresh.table
        }
        return entry?.table ?? .empty
    }

    /// The cached table without a fetch (`.empty` when none).
    func cachedTable() -> SpeakRoutingTable {
        if !loaded {
            entry = store.load()
            loaded = true
        }
        return entry?.table ?? .empty
    }
}

// MARK: - Which recogniser writes this session's transcript

/// Where a session's transcript comes from.
nonisolated enum SpeakTranscriptSource: String, Hashable, Sendable {
    /// Okiri's speech worker, chunk by chunk during the session (`speak-transcribe`).
    case chunked
    /// A live recogniser with per-word language tags (the streaming client).
    case liveTagged
    /// A live recogniser, target language only (the streaming client).
    case liveTarget
    /// The whole recording right after the session (`stt-proxy`): the live tiers until
    /// the streaming client ships, and every language while the table is not known yet.
    case afterSession
    /// The table is known and nothing writes this language's transcript: speaking is off.
    case unavailable
}

nonisolated struct SpeakTranscriptPlan: Hashable, Sendable {
    let source: SpeakTranscriptSource
    /// The journal's route on the table (what a live client would use).
    let decision: SpeakRouteDecision
    /// The base language code the recogniser is asked for ("fr"; `stt-proxy` accepts ISO 639-1).
    let language: String

    var isAvailable: Bool { source != .unavailable }

    /// The journal's plan. `liveStreaming`: the live streaming client exists on the device.
    static func journal(language rawLanguage: String, nativeLanguage: String, table: SpeakRoutingTable,
                        liveStreaming: Bool = Tuning.speakLiveStreamingAvailable) -> SpeakTranscriptPlan {
        let language = SpeakRouting.normalised(rawLanguage)
        let decision = SpeakRouting.resolve(language: language, nativeLanguage: nativeLanguage, activity: .journal, table: table)
        let source: SpeakTranscriptSource
        switch decision.recogniser {
        case .chunked:
            source = .chunked
        case .liveTagged:
            source = liveStreaming ? .liveTagged : .afterSession
        case .liveTarget:
            source = liveStreaming ? .liveTarget : .afterSession
        case .agent, .none:
            // An unknown table (never fetched, offline at first use) must not switch the
            // journal off: the recording is always kept and transcribed after the session.
            source = table.version == 0 ? .afterSession : .unavailable
        }
        return SpeakTranscriptPlan(source: source, decision: decision, language: language)
    }
}

// MARK: - Copy

nonisolated enum SpeakTranscriptCopy {
    /// The routing table names no recogniser for the language: speaking is off for it.
    static let unavailable = "Speaking practice isn't available for this language yet. You can still write your answer."
}
