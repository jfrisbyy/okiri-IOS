//
//  Telemetry.swift
//  Okiri
//
//  FE-2: device telemetry for the For you engine (build plan §4.1). View-free and
//  Linux-tested; the network call is a closure (`TelemetryTransport.send` in the
//  app, a stub in tests).
//
//  What it is:
//  - the v2 event as the wire carries it (`TelemetryEvent`, FE-0's events_v2.json):
//    a client `eventId` (UUID) that makes retries idempotent on the server, the
//    install id (generated once, kept across launches and sign-outs), a session id
//    (new after `Tuning.telemetrySessionIdleMinutes` without events), the client
//    timestamp, and properties that always carry `targetLanguage`;
//  - a persisted queue (`TelemetryState`, in the store's own defaults domain,
//    capped at `Tuning.telemetryQueueCap`): events older than
//    `Tuning.telemetryMaxEventAgeDays` are dropped unsent, because the server
//    rejects them;
//  - a flush policy (`TelemetryFlushPolicy`): every `Tuning.telemetryFlushEvery`
//    events, every `Tuning.telemetryFlushSeconds`, on background and at session
//    end. A failed send keeps the SAME events (same ids) for the next attempt,
//    after a doubling back-off; a delivered or refused batch leaves the queue, so
//    no id is ever sent again after the server has answered for it;
//  - the privacy rules (§2.12), enforced in one place (`TelemetryCatalog`): an
//    event name the app does not emit is dropped; a property not on its event's
//    allowlist is stripped; search text and known-word data have no property to
//    travel in; owner-gated data (decision 6: lemma ids, the vocabulary estimate)
//    is stripped until `Tuning` allows it;
//  - typed builders for every event the app emits (`TelemetryEvents`), so a call
//    site cannot misname a property;
//  - the impression rule (`FeedImpressionTracker`): a card ≥ 50% visible for
//    ≥ 300 ms, decided here from the visibility the view reports;
//  - the first session (`FirstSessionTracker`, §2.8): `first_session_start` at the
//    first feed impression ever, `first_session_complete` once that session has
//    shown 8 content cards and had 1 learning card answered.
//
//  Nothing here names a language: the language comes from the store's current
//  target language with every event (FE-21).
//

import Foundation

// MARK: - Wire values

/// A scalar inside a flat map property (`map<scalar>`: arms).
nonisolated enum TelemetryScalar: Hashable, Sendable, Codable {
    case string(String)
    case int(Int)
    case double(Double)
    case bool(Bool)

    init(from decoder: Decoder) throws {
        let c = try decoder.singleValueContainer()
        if let v = try? c.decode(Bool.self) { self = .bool(v) }
        else if let v = try? c.decode(Int.self) { self = .int(v) }
        else if let v = try? c.decode(Double.self) { self = .double(v) }
        else { self = .string(try c.decode(String.self)) }
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.singleValueContainer()
        switch self {
        case .string(let v): try c.encode(v)
        case .int(let v): try c.encode(v)
        case .double(let v): try c.encode(v)
        case .bool(let v): try c.encode(v)
        }
    }
}

/// One property value, in the closed shapes of the v2 type grammar.
nonisolated enum TelemetryValue: Hashable, Sendable, Codable {
    case string(String)
    case int(Int)
    case double(Double)
    case bool(Bool)
    case ints([Int])
    case doubles([Double])
    case strings([String])
    /// `map<number>`: countsBySource, valueTerms, plannerTerms.
    case numbers([String: Double])
    /// `map<scalar>`: arms.
    case scalars([String: TelemetryScalar])

    init(from decoder: Decoder) throws {
        let c = try decoder.singleValueContainer()
        if let v = try? c.decode(Bool.self) { self = .bool(v) }
        else if let v = try? c.decode(Int.self) { self = .int(v) }
        else if let v = try? c.decode(Double.self) { self = .double(v) }
        else if let v = try? c.decode(String.self) { self = .string(v) }
        else if let v = try? c.decode([Int].self) { self = .ints(v) }
        else if let v = try? c.decode([Double].self) { self = .doubles(v) }
        else if let v = try? c.decode([String].self) { self = .strings(v) }
        else if let v = try? c.decode([String: Double].self) { self = .numbers(v) }
        else { self = .scalars(try c.decode([String: TelemetryScalar].self)) }
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.singleValueContainer()
        switch self {
        case .string(let v): try c.encode(v)
        case .int(let v): try c.encode(v)
        case .double(let v): try c.encode(v)
        case .bool(let v): try c.encode(v)
        case .ints(let v): try c.encode(v)
        case .doubles(let v): try c.encode(v)
        case .strings(let v): try c.encode(v)
        case .numbers(let v): try c.encode(v)
        case .scalars(let v): try c.encode(v)
        }
    }
}

typealias TelemetryProperties = [String: TelemetryValue]

/// One event as the `events` function receives it (events_v2.json `common.fields`).
nonisolated struct TelemetryEvent: Codable, Hashable, Sendable {
    let eventId: String
    let name: String
    let installId: String
    let sessionId: String
    /// ISO 8601, UTC, milliseconds ("2026-12-07T10:00:00.000Z").
    let clientTs: String
    let properties: TelemetryProperties
    let appVersion: String?
    let platform: String?
}

/// The request body: `{ "events": [...] }`.
nonisolated struct TelemetryBatch: Codable, Hashable, Sendable {
    let events: [TelemetryEvent]
}

/// The `events` function's answer: `{ accepted, rejected: [{ index, reason }] }`.
nonisolated struct TelemetryReply: Decodable, Hashable, Sendable {
    struct Rejection: Decodable, Hashable, Sendable {
        let index: Int
        let reason: String
    }
    let accepted: Int
    let rejected: [Rejection]
}

/// What became of one send.
nonisolated enum TelemetrySendOutcome: Hashable, Sendable {
    /// The server answered: every event of the batch is done (stored, or rejected by index).
    case delivered(rejected: [Int])
    /// The server refused the whole batch for good (400, 413, another 4xx): retrying cannot help.
    case discarded
    /// Network, timeout, 408, 429 or 5xx: keep the batch, same ids, and try again later.
    case retryLater
    /// No backend configured in this build: keep the queue, try again later.
    case notConfigured

    /// The outcome of an HTTP error status.
    static func forHTTPStatus(_ status: Int) -> TelemetrySendOutcome {
        switch status {
        case 408, 429: return .retryLater
        case 400..<500: return .discarded
        default: return .retryLater
        }
    }
}

// MARK: - Catalogue and privacy

/// Every event the app emits (a subset of events_v2.json's catalogue).
nonisolated enum TelemetryEventName: String, CaseIterable, Hashable, Sendable {
    case sessionStart = "session_start"
    case sessionEnd = "session_end"
    case feedRequest = "feed_request"
    case feedCardView = "feed_card_view"
    case feedCardExit = "feed_card_exit"
    case feedCardAction = "feed_card_action"
    case feedDifficulty = "feed_difficulty"
    case subtitleToggle = "subtitle_toggle"
    case wordTap = "word_tap"
    case lookupShown = "lookup_shown"
    case sayItAttempt = "say_it_attempt"
    case learningCardView = "learning_card_view"
    case learningCardAnswer = "learning_card_answer"
    case learningCardSkip = "learning_card_skip"
    case packAnswer = "pack_answer"
    case newsOpen = "news_open"
    case follow = "follow"
    case unfollow = "unfollow"
    case profileAskShown = "profile_ask_shown"
    case profileAskAnswered = "profile_ask_answered"
    case profileAskSkipped = "profile_ask_skipped"
    case searchSubmit = "search_submit"
    case vocabEstimate = "vocab_estimate"
    case feedReset = "feed_reset"
    case firstSessionStart = "first_session_start"
    case firstSessionComplete = "first_session_complete"
    case levelUp = "level_up"
    /// The YouTube player refused a video (IFrame API `onError`; docs/unavailable-videos.md).
    case playbackUnavailable = "playback_unavailable"
    /// Swipe to first frame: ms from a video card coming on screen to its player PLAYING.
    case playbackFirstFrame = "playback_first_frame"
    /// Wave 5 (source pages): a source's page opened (a light taste signal).
    case sourcePageOpen = "source_page_open"
    /// Engine v3 (design §6.2): what the engine knew and chose for one impression (`FeedDecisionLog`).
    case feedDecision = "feed_decision"
    /// Engine v3 (owner decision D1): the belief over levels after a day's cold answers, at most one a day.
    case levelBelief = "level_belief"
}

/// The privacy allowlist: which properties each event may carry. The ONLY place a
/// property name is admitted; `TelemetryTests` checks it against the FE-0 fixture.
nonisolated enum TelemetryCatalog {
    /// Properties any event may carry (`targetLanguage` is added by the recorder).
    static let common: Set<String> = ["targetLanguage", "requestId", "arms", "learnerBand"]

    /// Per event, the properties beyond `common`.
    static let properties: [TelemetryEventName: Set<String>] = [
        .sessionStart: [],
        .sessionEnd: ["durationMs", "eventCount"],
        .feedRequest: ["countsBySource", "rankerConfigVersion", "latencyMs", "fallback"],
        .feedCardView: ["kind", "itemId", "position", "source", "sourceScore", "propensity", "slotPropensity", "value", "valueTerms",
                        "coverage", "coverageClass", "explore", "reason", "topicL1", "topicL2", "slotType",
                        "support", "speed", "decisionId", "sessionCardIndex"],
        .feedCardExit: ["itemId", "dwellMs", "watchedMs", "completion", "windowMs", "maxProgress", "loops", "fastSkip",
                        "decisionId", "deliberateReplay"],
        .feedCardAction: ["action", "itemId", "reason", "decisionId"],
        .feedDifficulty: ["answer", "itemId", "coverage", "decisionId"],
        .subtitleToggle: ["on", "itemId", "decisionId"],
        .wordTap: ["itemId", "band", "knownBefore", "tMs", "lemmaId", "decisionId"],
        .lookupShown: [],
        .sayItAttempt: ["itemId", "scoreBand", "conceptId"],
        .learningCardView: ["kind", "cardId", "conceptId", "packId", "evidenceKinds", "plannerValue", "plannerTerms",
                            "slotIndex"],
        .learningCardAnswer: ["kind", "correct", "cardId", "conceptId", "lemmaBand", "evidenceKind", "latencyMs",
                              "firstTry", "decisionId"],
        .learningCardSkip: ["kind", "cardId", "dwellMs"],
        .packAnswer: ["packId", "itemIndex", "correct", "band"],
        .newsOpen: ["itemId", "outlet", "bucket", "summaryLevel", "readMs", "openedOriginal"],
        .follow: ["kind", "ref", "surface"],
        .unfollow: ["kind", "ref", "surface"],
        .profileAskShown: ["askId", "trigger", "dayIndex"],
        .profileAskAnswered: ["askId", "trigger", "dayIndex", "answer"],
        .profileAskSkipped: ["askId", "trigger", "dayIndex"],
        .searchSubmit: ["intent", "resultCount", "topicIds"],
        .vocabEstimate: ["bandEstimates", "reliable"],
        .feedReset: [],
        .firstSessionStart: ["starterBand"],
        .firstSessionComplete: ["starterBand", "bandAtEnd"],
        .levelUp: ["level", "path", "vocabularyGate"],
        .playbackUnavailable: ["itemId", "videoId", "code", "surface", "country", "preloaded"],
        .playbackFirstFrame: ["itemId", "ms", "preloaded"],
        .sourcePageOpen: ["kind", "ref", "from", "itemId", "layout", "resumed"],
        // Engine v3 (design §6.2). No title, text, word or lemma id has a property here.
        .feedDecision: ["decisionId", "itemId", "kind", "position", "sessionCardIndex", "slotType", "propensity", "candidates",
                        "policy", "alternativesSampled", "altItemIds", "altValues", "altPropensities", "item", "topicNodes",
                        "topicWeights", "bandShares", "value", "terms", "pred", "taste", "comprehension", "learner", "reason"],
        .levelBelief: ["belief", "levelRead", "probesAsked"],
    ]

    /// Names that never leave the device on ANY event, whatever an allowlist says:
    /// search text (§2.10) and the learner's known words (§2.12).
    static let neverSent: Set<String> = ["query", "q", "text", "searchText", "knownWords", "knownLemmaIds",
                                         "knownLemmas", "lemmaIds", "words", "transcript"]

    /// Whether an owner-gated property may be sent (decision 6).
    static func isAllowed(gated property: String, on name: TelemetryEventName) -> Bool {
        switch (name, property) {
        case (.wordTap, "lemmaId"): return Tuning.telemetrySendsLemmaIds
        default: return true
        }
    }

    /// Whether a whole owner-gated event may be sent (decision 6).
    static func isAllowed(_ name: TelemetryEventName) -> Bool {
        name == .vocabEstimate ? Tuning.telemetrySendsVocabEstimate : true
    }

    /// Whether this BUILD may send an event. The engine's decision log never leaves a
    /// build that names itself Kids (design §7.2; the server refuses it too).
    static func isAllowed(_ name: TelemetryEventName, appVersion: String?, platform: String?) -> Bool {
        guard FeedDecisionLog.events.contains(name) else { return true }
        return Tuning.decisionLogEnabled && FeedDecisionLog.isAllowed(appVersion: appVersion, platform: platform)
    }

    /// The event's properties with everything not allowed stripped; nil when the
    /// event itself may not be sent.
    static func sanitize(_ name: TelemetryEventName, _ properties: TelemetryProperties) -> TelemetryProperties? {
        guard isAllowed(name) else { return nil }
        let allowed = common.union(Self.properties[name] ?? [])
        return properties.filter { key, _ in
            allowed.contains(key) && !neverSent.contains(key) && isAllowed(gated: key, on: name)
        }
    }

    /// Characters the contract's `id` type allows (`^[A-Za-z0-9:._-]{1,128}$`).
    private static let idCharacters = Set("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789:._-")
    /// Longest `id` the contract allows.
    private static let idMaxLength = 128

    /// A card, concept or pack id in the contract's `id` shape: other characters
    /// become "_", and an over-long id keeps its head plus a stable hash of the
    /// whole, so two long ids never collide by truncation. Ids are opaque: a news
    /// card's id holds no article text.
    static func wireId(_ raw: String) -> String {
        let mapped = String(raw.map { idCharacters.contains($0) ? $0 : "_" })
        let id = mapped.isEmpty ? "_" : mapped
        guard id.count > idMaxLength else { return id }
        let hash = fnv1a(raw)
        return String(id.prefix(idMaxLength - hash.count - 1)) + "." + hash
    }

    /// A short token (`^[A-Za-z][A-Za-z0-9_]{0,31}$`) from a raw value, nil when none can be made.
    static func token(_ raw: String) -> String? {
        let mapped = String(raw.map { ($0.isASCII && ($0.isLetter || $0.isNumber)) ? $0 : "_" }.prefix(32))
        guard let first = mapped.first, first.isASCII, first.isLetter else { return nil }
        return mapped
    }

    /// FNV-1a, 64-bit, lower-case hex: stable across launches and platforms.
    static func fnv1a(_ text: String) -> String {
        var h: UInt64 = 0xcbf29ce484222325
        for byte in text.utf8 { h = (h ^ UInt64(byte)) &* 0x100000001b3 }
        return String(h, radix: 16)
    }
}

// MARK: - Typed builders

/// One event to record: its name and its properties (the recorder adds the common ones).
nonisolated struct TelemetryRecord: Hashable, Sendable {
    let name: TelemetryEventName
    var properties: TelemetryProperties
}

/// The slot a card filled (events_v2.json `slotType`).
nonisolated enum TelemetrySlot: String, Hashable, Sendable {
    case content, learning, explore
    /// Engine v3: a slot the follow share asked for, and a slot of the first session's script.
    case follow, script
}

/// What the ranker knew about a card when it placed it (FE-8 to FE-11 fill these in;
/// today's ranker knows none of them, so impressions carry the card facts alone).
nonisolated struct FeedImpressionContext: Hashable, Sendable {
    var requestId: String? = nil
    var source: String? = nil
    var sourceScore: Double? = nil
    var propensity: Double? = nil
    var slotPropensity: Double? = nil
    var value: Double? = nil
    var valueTerms: [String: Double]? = nil
    var coverage: Double? = nil
    var coverageClass: String? = nil
    var explore: Bool? = nil
    var reason: String? = nil
    var topicL2: Int? = nil
    var slot: TelemetrySlot? = nil
    /// `dual`, `target` or `none`.
    var support: String? = nil
    var speed: Double? = nil
    /// Engine v3: the id of the decision this impression belongs to (`feed_decision`),
    /// and the card's index among the session's impressions.
    var decisionId: String? = nil
    var sessionCardIndex: Int? = nil
}

/// The engagement actions `feed_card_action` reports.
nonisolated enum FeedCardAction: String, Hashable, Sendable {
    case like, unlike, save, unsave, share
    case openFull = "open_full"
    case notInterested = "not_interested"

    /// The action a taste signal is, nil for signals that are not actions.
    init?(_ signal: FeedSignal) {
        switch signal {
        case .liked: self = .like
        case .unliked: self = .unlike
        case .saved: self = .save
        case .unsaved: self = .unsave
        case .notInterested: self = .notInterested
        case .openedFull: self = .openFull
        case .shared: self = .share
        case .watched, .skippedFast, .lookedUpWord, .rewatched, .read, .tooHard, .tooEasy, .translateToggled,
             .learningCardSkipped, .learningCardAnswered, .followed, .unfollowed, .openedSource:
            return nil
        }
    }
}

/// The answers `feed_difficulty` reports (the "Too hard?" chip and the ⋯ sheet).
nonisolated enum FeedDifficultyAnswer: String, CaseIterable, Hashable, Sendable {
    case tooHard = "too_hard"
    case tooEasy = "too_easy"
    case easier
    case fine
}

nonisolated enum TelemetryEvents {
    private static func ms(_ seconds: Double) -> Int { Int((max(0, seconds) * 1000).rounded()) }

    static func feedRequest(requestId: String, countsBySource: [String: Int], rankerConfigVersion: Int,
                            latencySeconds: Double, fallback: String) -> TelemetryRecord {
        var counts: [String: Double] = [:]
        for (source, count) in countsBySource { if let key = TelemetryCatalog.token(source) { counts[key, default: 0] += Double(count) } }
        return TelemetryRecord(name: .feedRequest, properties: [
            "requestId": .string(requestId),
            "countsBySource": .numbers(counts),
            "rankerConfigVersion": .int(rankerConfigVersion),
            "latencyMs": .int(ms(latencySeconds)),
            "fallback": .string(fallback),
        ])
    }

    /// The slot a card fills when the ranker said nothing: content, learning, or none (Today, progress).
    static func defaultSlot(for kind: FeedKind) -> TelemetrySlot? {
        switch kind {
        case .short, .clip, .news: return .content
        case .quickCheck, .speakPrompt, .microLesson, .talkScene, .textScene: return .learning
        case .today, .progress: return nil
        }
    }

    /// `feed_card_view`: the impression. `position` is 1-based in the feed.
    static func impression(_ item: FeedItem, position: Int, context: FeedImpressionContext = FeedImpressionContext()) -> TelemetryRecord {
        var p: TelemetryProperties = [
            "kind": .string(item.kind.rawValue),
            "itemId": .string(TelemetryCatalog.wireId(item.id)),
            "position": .int(position),
        ]
        if item.kind.isContent, let topic = TelemetryCatalog.token(item.topic.rawValue) { p["topicL1"] = .string(topic) }
        if let slot = context.slot ?? defaultSlot(for: item.kind) { p["slotType"] = .string(slot.rawValue) }
        if let v = context.requestId { p["requestId"] = .string(v) }
        if let v = context.source { p["source"] = .string(v) }
        if let v = context.sourceScore { p["sourceScore"] = .double(v) }
        if let v = context.propensity { p["propensity"] = .double(v) }
        if let v = context.slotPropensity { p["slotPropensity"] = .double(v) }
        if let v = context.value { p["value"] = .double(v) }
        if let v = context.valueTerms { p["valueTerms"] = .numbers(v) }
        if let v = context.coverage { p["coverage"] = .double(v) }
        if let v = context.coverageClass { p["coverageClass"] = .string(v) }
        if let v = context.explore { p["explore"] = .bool(v) }
        if let v = context.reason.flatMap(TelemetryCatalog.token) { p["reason"] = .string(v) }
        if let v = context.topicL2 { p["topicL2"] = .int(v) }
        if let v = context.support { p["support"] = .string(v) }
        if let v = context.speed { p["speed"] = .double(v) }
        if let v = context.decisionId { p["decisionId"] = .string(v) }
        if let v = context.sessionCardIndex { p["sessionCardIndex"] = .int(v) }
        return TelemetryRecord(name: .feedCardView, properties: p)
    }

    /// `feed_card_exit`: a content card left the screen. Completion is the share of the
    /// card's PLAY WINDOW watched (a clip's window, a Short's length), 0 when it has none
    /// (news, a clip still being prepared); a fast skip is under `Tuning.feedFastSkipSeconds`.
    static func exit(_ item: FeedItem, dwellSeconds: Double, watchedSeconds: Double?,
                     maxProgress: Double? = nil, loops: Int? = nil, deliberateReplay: Bool = false) -> TelemetryRecord {
        let watched = max(0, watchedSeconds ?? 0)
        var p: TelemetryProperties = [
            "itemId": .string(TelemetryCatalog.wireId(item.id)),
            "dwellMs": .int(ms(dwellSeconds)),
            "watchedMs": .int(ms(watched)),
            "completion": .double(item.watchedFraction(seconds: watched)),
            "fastSkip": .bool(dwellSeconds < Tuning.feedFastSkipSeconds),
        ]
        if let window = item.playWindow, window.duration > 0 { p["windowMs"] = .int(ms(window.duration)) }
        if let maxProgress { p["maxProgress"] = .double(min(1, max(0, maxProgress))) }
        if let loops { p["loops"] = .int(max(0, loops)) }
        // Engine v3: the learner went back to a caption line on this card (a replay gesture, never an idle loop).
        if deliberateReplay { p["deliberateReplay"] = .bool(true) }
        return TelemetryRecord(name: .feedCardExit, properties: p)
    }

    /// `feed_card_action`; `reason` is `content`, `creator`, `too_hard` or `too_easy` (not interested).
    static func action(_ action: FeedCardAction, itemId: String, reason: String? = nil) -> TelemetryRecord {
        var p: TelemetryProperties = ["action": .string(action.rawValue), "itemId": .string(TelemetryCatalog.wireId(itemId))]
        if let reason { p["reason"] = .string(reason) }
        return TelemetryRecord(name: .feedCardAction, properties: p)
    }

    /// `feed_difficulty`: `too_hard`, `too_easy`, `easier` or `fine`.
    static func difficulty(answer: String, itemId: String, coverage: Double? = nil) -> TelemetryRecord {
        var p: TelemetryProperties = ["answer": .string(answer), "itemId": .string(TelemetryCatalog.wireId(itemId))]
        if let coverage { p["coverage"] = .double(coverage) }
        return TelemetryRecord(name: .feedDifficulty, properties: p)
    }

    static func subtitleToggle(on: Bool, itemId: String) -> TelemetryRecord {
        TelemetryRecord(name: .subtitleToggle, properties: ["on": .bool(on), "itemId": .string(TelemetryCatalog.wireId(itemId))])
    }

    /// `word_tap`: the band and whether the word was known, never the word. The lemma id
    /// rides along only if owner decision 6 allows it (`TelemetryCatalog` strips it otherwise).
    static func wordTap(itemId: String, band: Int, knownBefore: Bool, atSeconds: Double, lemmaId: Int? = nil) -> TelemetryRecord {
        var p: TelemetryProperties = [
            "itemId": .string(TelemetryCatalog.wireId(itemId)),
            "band": .int(band),
            "knownBefore": .bool(knownBefore),
            "tMs": .int(ms(atSeconds)),
        ]
        if let lemmaId { p["lemmaId"] = .int(lemmaId) }
        return TelemetryRecord(name: .wordTap, properties: p)
    }

    /// `say_it_attempt`: `match`, `close` or `miss` (Say it is practice, never scored toward mastery).
    static func sayItAttempt(itemId: String, scoreBand: String, conceptId: String? = nil) -> TelemetryRecord {
        var p: TelemetryProperties = ["itemId": .string(TelemetryCatalog.wireId(itemId)), "scoreBand": .string(scoreBand)]
        if let conceptId { p["conceptId"] = .string(TelemetryCatalog.wireId(conceptId)) }
        return TelemetryRecord(name: .sayItAttempt, properties: p)
    }

    static func learningCardView(kind: String, cardId: String, conceptId: String? = nil, packId: String? = nil,
                                 evidenceKinds: [String]? = nil, plannerValue: Double? = nil,
                                 plannerTerms: [String: Double]? = nil, slotIndex: Int? = nil) -> TelemetryRecord {
        var p: TelemetryProperties = ["kind": .string(kind), "cardId": .string(TelemetryCatalog.wireId(cardId))]
        if let conceptId { p["conceptId"] = .string(TelemetryCatalog.wireId(conceptId)) }
        if let packId { p["packId"] = .string(TelemetryCatalog.wireId(packId)) }
        if let evidenceKinds { p["evidenceKinds"] = .strings(evidenceKinds) }
        if let plannerValue { p["plannerValue"] = .double(plannerValue) }
        if let plannerTerms { p["plannerTerms"] = .numbers(plannerTerms) }
        if let slotIndex { p["slotIndex"] = .int(slotIndex) }
        return TelemetryRecord(name: .learningCardView, properties: p)
    }

    /// The `evidenceKind` an answer in this format proves: production for a format that
    /// shows a productive use, else recall, else recognition; nil for an unscored format.
    static func evidenceKind(for format: AnswerFormat) -> String? {
        let kinds = Tuning.masteryEvidence(for: format)
        if kinds.contains(.productive) { return "production" }
        if kinds.contains(.recall) { return "recall" }
        if kinds.contains(.recognition) { return "recognition" }
        return nil
    }

    /// A proof requirement as an `evidenceKinds` entry (the contract says production, not productive).
    static func evidenceName(_ requirement: MasteryRequirement) -> String {
        requirement == .productive ? "production" : requirement.rawValue
    }

    static func learningCardAnswer(kind: String, correct: Bool, cardId: String? = nil, conceptId: String? = nil,
                                   lemmaBand: Int? = nil, evidenceKind: String? = nil, latencySeconds: Double? = nil,
                                   firstTry: Bool? = nil) -> TelemetryRecord {
        var p: TelemetryProperties = ["kind": .string(kind), "correct": .bool(correct)]
        if let cardId { p["cardId"] = .string(TelemetryCatalog.wireId(cardId)) }
        if let conceptId { p["conceptId"] = .string(TelemetryCatalog.wireId(conceptId)) }
        if let lemmaBand { p["lemmaBand"] = .int(lemmaBand) }
        if let evidenceKind { p["evidenceKind"] = .string(evidenceKind) }
        if let latencySeconds { p["latencyMs"] = .int(ms(latencySeconds)) }
        if let firstTry { p["firstTry"] = .bool(firstTry) }
        return TelemetryRecord(name: .learningCardAnswer, properties: p)
    }

    static func learningCardSkip(kind: String, cardId: String, dwellSeconds: Double) -> TelemetryRecord {
        TelemetryRecord(name: .learningCardSkip, properties: [
            "kind": .string(kind), "cardId": .string(TelemetryCatalog.wireId(cardId)), "dwellMs": .int(ms(dwellSeconds)),
        ])
    }

    static func packAnswer(packId: String, itemIndex: Int, correct: Bool, band: CEFRLevel) -> TelemetryRecord {
        TelemetryRecord(name: .packAnswer, properties: [
            "packId": .string(TelemetryCatalog.wireId(packId)), "itemIndex": .int(itemIndex),
            "correct": .bool(correct), "band": .string(band.rawValue),
        ])
    }

    /// `news_open`: `bucket` is `intl`, `country` or `interests`.
    static func newsOpen(itemId: String, outlet: String, bucket: String, summaryLevel: CEFRLevel,
                         readSeconds: Double? = nil, openedOriginal: Bool? = nil) -> TelemetryRecord {
        var p: TelemetryProperties = [
            "itemId": .string(TelemetryCatalog.wireId(itemId)), "outlet": .string(TelemetryCatalog.wireId(outlet)),
            "bucket": .string(bucket), "summaryLevel": .string(summaryLevel.rawValue),
        ]
        if let readSeconds { p["readMs"] = .int(ms(readSeconds)) }
        if let openedOriginal { p["openedOriginal"] = .bool(openedOriginal) }
        return TelemetryRecord(name: .newsOpen, properties: p)
    }

    /// `follow` / `unfollow`: `kind` is `channel`, `outlet` or `topic`; `surface` is
    /// `card`, `ask`, `search` or `settings`. Follows are private: only the event leaves.
    static func follow(_ following: Bool, kind: String, ref: String, surface: String) -> TelemetryRecord {
        TelemetryRecord(name: following ? .follow : .unfollow, properties: [
            "kind": .string(kind), "ref": .string(TelemetryCatalog.wireId(ref)), "surface": .string(surface),
        ])
    }

    /// A phased ask (§2.14). `answer` is an enumerated token, never free text.
    static func profileAsk(_ name: TelemetryEventName, askId: String, trigger: String, dayIndex: Int,
                           answer: String? = nil) -> TelemetryRecord {
        var p: TelemetryProperties = [:]
        if let v = TelemetryCatalog.token(askId) { p["askId"] = .string(v) }
        if let v = TelemetryCatalog.token(trigger) { p["trigger"] = .string(v) }
        p["dayIndex"] = .int(dayIndex)
        if let answer, let v = TelemetryCatalog.token(answer) { p["answer"] = .string(v) }
        return TelemetryRecord(name: name, properties: p)
    }

    /// `search_submit`: the intent, the result count and the derived topic ids. There
    /// is no parameter for the query: search text never leaves the device in an event.
    static func searchSubmit(intent: String, resultCount: Int, topicIds: [Int] = []) -> TelemetryRecord {
        var p: TelemetryProperties = ["resultCount": .int(max(0, resultCount))]
        if let v = TelemetryCatalog.token(intent) { p["intent"] = .string(v) }
        if !topicIds.isEmpty { p["topicIds"] = .ints(topicIds) }
        return TelemetryRecord(name: .searchSubmit, properties: p)
    }

    /// The daily band estimate (owner decision 6): band probabilities only, never lemma ids.
    static func vocabEstimate(bandEstimates: [Double], reliable: Bool) -> TelemetryRecord {
        TelemetryRecord(name: .vocabEstimate, properties: ["bandEstimates": .doubles(bandEstimates), "reliable": .bool(reliable)])
    }

    static func feedReset() -> TelemetryRecord { TelemetryRecord(name: .feedReset, properties: [:]) }

    static func levelUp(level: CEFRLevel, path: String? = nil, vocabularyGate: Bool? = nil) -> TelemetryRecord {
        var p: TelemetryProperties = ["level": .string(level.rawValue)]
        if let path { p["path"] = .string(path) }
        if let vocabularyGate { p["vocabularyGate"] = .string(vocabularyGate ? "on" : "off") }
        return TelemetryRecord(name: .levelUp, properties: p)
    }

    /// `playback_unavailable`: the player's error `code` (2, 5, 100, 101, 150, 153…) for a
    /// video on a feed card or in Watch. `country` is the device region when it is an ISO
    /// alpha-2 code (the server falls back to its own header); the server turns repeated
    /// reports into feed exclusions (`unplayable_reports`).
    static func playbackUnavailable(itemId: String, videoId: String, code: Int, surface: PlaybackSurface,
                                    country: String? = nil, preloaded: Bool? = nil) -> TelemetryRecord {
        var p: TelemetryProperties = [
            "itemId": .string(TelemetryCatalog.wireId(itemId)), "videoId": .string(TelemetryCatalog.wireId(videoId)),
            "code": .int(code), "surface": .string(surface.rawValue),
        ]
        if let country = PlaybackAvailability.countryCode(country) { p["country"] = .string(country) }
        if let preloaded { p["preloaded"] = .bool(preloaded) }
        return TelemetryRecord(name: .playbackUnavailable, properties: p)
    }

    /// `playback_first_frame`: how long a swipe waited for video (`preloaded`: the player was
    /// primed before the card came on screen).
    static func playbackFirstFrame(itemId: String, milliseconds: Int, preloaded: Bool) -> TelemetryRecord {
        TelemetryRecord(name: .playbackFirstFrame, properties: [
            "itemId": .string(TelemetryCatalog.wireId(itemId)), "ms": .int(max(0, milliseconds)), "preloaded": .bool(preloaded),
        ])
    }
}

// MARK: - Impressions

/// The impression rule (§4.1): a card counts as seen once it has been at least
/// `Tuning.feedImpressionMinVisibleShare` visible for `Tuning.feedImpressionMinMs`.
/// The view reports visibility changes; the tracker decides, once per card per feed.
nonisolated struct FeedImpressionTracker: Hashable, Sendable {
    /// Cards visible enough right now, and since when.
    private(set) var visibleSince: [String: Date] = [:]
    /// Cards already counted.
    private(set) var impressed: Set<String> = []

    /// A card's visible share changed. Returns true when this report makes it an impression.
    mutating func visibility(_ id: String, share: Double, now: Date) -> Bool {
        if share >= Tuning.feedImpressionMinVisibleShare {
            if visibleSince[id] == nil { visibleSince[id] = now }
        } else {
            let due = isDue(id, now: now)
            visibleSince[id] = nil
            return due ? markImpressed(id) : false
        }
        return isDue(id, now: now) ? markImpressed(id) : false
    }

    /// Whether the card has qualified by `now` (and was not counted yet); counts it if so.
    mutating func check(_ id: String, now: Date) -> Bool {
        isDue(id, now: now) ? markImpressed(id) : false
    }

    /// The card left the screen: true when it qualified on the way out.
    mutating func left(_ id: String, now: Date) -> Bool {
        let due = isDue(id, now: now)
        visibleSince[id] = nil
        return due ? markImpressed(id) : false
    }

    /// A rejected exposure clears the dwell clock without recording an impression.
    mutating func cancelVisibility(_ id: String) { visibleSince[id] = nil }

    func wasImpressed(_ id: String) -> Bool { impressed.contains(id) }

    /// Start over (a refreshed feed counts its cards again).
    mutating func reset() {
        visibleSince = [:]
        impressed = []
    }

    private func isDue(_ id: String, now: Date) -> Bool {
        guard !impressed.contains(id), let since = visibleSince[id] else { return false }
        // Whole milliseconds: a Date this far from 1970 cannot hold 0.3 s exactly.
        return (now.timeIntervalSince(since) * 1000).rounded() >= Tuning.feedImpressionMinMs
    }

    private mutating func markImpressed(_ id: String) -> Bool {
        impressed.insert(id).inserted
    }
}

// MARK: - First session

/// The first session (§2.8): it starts at the first feed impression the install
/// ever sends, and completes once that session has shown
/// `Tuning.firstSessionCompleteContentCards` content cards and had
/// `Tuning.firstSessionCompleteLearningAnswers` learning cards answered. A first
/// session that ends short of that never completes.
nonisolated struct FirstSessionTracker: Codable, Hashable, Sendable {
    enum Status: String, Codable, Hashable, Sendable { case notStarted, inProgress, done }
    private(set) var status: Status = .notStarted
    private(set) var sessionId: String? = nil
    private(set) var contentCards = 0
    private(set) var learningAnswers = 0

    /// Observe one event about to be recorded in `sessionId`; returns the first-session
    /// events to record (start BEFORE the event, complete AFTER it).
    mutating func observe(_ record: TelemetryRecord, sessionId: String, learnerBand: CEFRLevel?)
        -> (before: [TelemetryRecord], after: [TelemetryRecord]) {
        var before: [TelemetryRecord] = []
        if status == .inProgress, self.sessionId != sessionId { status = .done }
        if status == .notStarted, record.name == .feedCardView {
            status = .inProgress
            self.sessionId = sessionId
            before.append(TelemetryRecord(name: .firstSessionStart, properties: [:]))
        }
        guard status == .inProgress else { return (before, []) }
        switch record.name {
        case .feedCardView:
            if case .string(let kind)? = record.properties["kind"], FeedKind(rawValue: kind)?.isContent == true {
                contentCards += 1
            }
        case .learningCardAnswer:
            learningAnswers += 1
        default:
            break
        }
        guard contentCards >= Tuning.firstSessionCompleteContentCards,
              learningAnswers >= Tuning.firstSessionCompleteLearningAnswers else { return (before, []) }
        status = .done
        var complete = TelemetryRecord(name: .firstSessionComplete, properties: [:])
        if let learnerBand { complete.properties["bandAtEnd"] = .string(learnerBand.rawValue) }
        return (before, [complete])
    }
}

// MARK: - The persisted queue

/// One queued event and when it happened (the age limit reads `occurredAt`).
nonisolated struct TelemetryEntry: Codable, Hashable, Sendable {
    let event: TelemetryEvent
    let occurredAt: Date
}

/// The telemetry session: a new id after `Tuning.telemetrySessionIdleMinutes` without events.
nonisolated struct TelemetrySession: Codable, Hashable, Sendable {
    let id: String
    let startedAt: Date
    var lastEventAt: Date
    var eventCount: Int
}

/// Everything telemetry keeps across launches.
nonisolated struct TelemetryState: Codable, Hashable, Sendable {
    /// Generated once per install; kept across launches and sign-outs (never tied to an account).
    var installId: String
    var session: TelemetrySession? = nil
    /// Events not yet answered for by the server, oldest first.
    var pending: [TelemetryEntry] = []
    /// When a flush was last attempted.
    var lastFlushAt: Date? = nil
    /// No automatic flush before this (back-off after a failed send).
    var nextRetryAt: Date? = nil
    var consecutiveFailures: Int = 0
    var firstSession = FirstSessionTracker()

    init(installId: String) { self.installId = installId }

    /// Append, dropping the oldest past the cap.
    mutating func enqueue(_ entry: TelemetryEntry, cap: Int = Tuning.telemetryQueueCap) {
        pending.append(entry)
        if pending.count > max(1, cap) { pending.removeFirst(pending.count - max(1, cap)) }
    }

    /// Drop events too old for the server to accept. Returns how many went.
    @discardableResult
    mutating func dropExpired(now: Date, maxAgeDays: Double = Tuning.telemetryMaxEventAgeDays) -> Int {
        let oldest = now.addingTimeInterval(-maxAgeDays * 86_400)
        let before = pending.count
        pending.removeAll { $0.occurredAt < oldest }
        return before - pending.count
    }

    /// Remove the events the server has answered for.
    mutating func remove(ids: Set<String>) {
        pending.removeAll { ids.contains($0.event.eventId) }
    }
}

/// Why a flush is being asked for.
nonisolated enum TelemetryFlushTrigger: Hashable, Sendable {
    /// An event was recorded (the count and time rules decide).
    case recorded
    /// The app is going to the background.
    case background
    /// The telemetry session ended (idle) or the learner signs out.
    case sessionEnd
}

/// When the queue is due to be sent (pure).
nonisolated enum TelemetryFlushPolicy {
    static func isDue(state: TelemetryState, now: Date, trigger: TelemetryFlushTrigger) -> Bool {
        guard !state.pending.isEmpty else { return false }
        switch trigger {
        case .background, .sessionEnd:
            return true
        case .recorded:
            if let retry = state.nextRetryAt, now < retry { return false }
            if state.pending.count >= Tuning.telemetryFlushEvery { return true }
            guard let last = state.lastFlushAt else { return true }
            return now.timeIntervalSince(last) >= Tuning.telemetryFlushSeconds
        }
    }

    /// Seconds to wait after `failures` consecutive failed sends.
    static func backoff(failures: Int) -> TimeInterval {
        let exponent = Double(max(0, min(failures - 1, 16)))
        return min(Tuning.telemetryRetryMaxSeconds, Tuning.telemetryRetryBaseSeconds * pow(2, exponent))
    }
}

/// Where the queue persists: the store's own defaults domain, or nowhere (an
/// in-memory store, tests). An unreadable blob starts over with a new install id.
struct TelemetryStorage {
    static let key = "ff.telemetry.v1"
    let defaults: UserDefaults?

    func load() -> TelemetryState? {
        guard let data = defaults?.data(forKey: Self.key) else { return nil }
        return try? JSONDecoder().decode(TelemetryState.self, from: data)
    }

    func save(_ state: TelemetryState) {
        guard let defaults, let data = try? JSONEncoder().encode(state) else { return }
        defaults.set(data, forKey: Self.key)
    }
}

// MARK: - The recorder

/// Records events, keeps the queue and sends it. One per store (`AppStore.telemetry`).
final class Telemetry {
    /// What every event is stamped with at the moment it is recorded.
    struct Context: Hashable, Sendable {
        /// The current target language's code (FE-21).
        var targetLanguage: String
        /// The learner's band (the ranking level), the dashboards' split.
        var learnerBand: CEFRLevel?
        /// Experiment arms (FE-19).
        var arms: [String: TelemetryScalar] = [:]
    }

    /// Result of one flush call, for tests and logs.
    enum FlushResult: Hashable, Sendable {
        case nothingToSend
        case busy
        case sent(count: Int, outcome: TelemetrySendOutcome)
    }

    private(set) var state: TelemetryState
    /// Sends one batch (the `events` function in the app). Main-actor isolated on
    /// purpose: a plain async closure type here is `nonisolated(nonsending)` in this
    /// module but not in a caller's, and the two do not convert safely.
    var transport: @MainActor (TelemetryBatch) async -> TelemetrySendOutcome
    /// Starts a flush when the policy says one is due (a Task in the app; tests capture it).
    var flushScheduler: (Telemetry, TelemetryFlushTrigger) -> Void = { telemetry, trigger in
        Task { await telemetry.flush(trigger: trigger) }
    }
    /// The stamp for the next event.
    var context: () -> Context
    /// Event and session ids.
    var makeId: () -> String = { UUID().uuidString.lowercased() }
    /// Events dropped by the privacy rules (never sent), for tests and diagnostics.
    private(set) var droppedCount = 0
    private let storage: TelemetryStorage
    private let appVersion: String?
    private var isFlushing = false
    private var recordsSinceSave = 0

    init(storage: TelemetryStorage, transport: @escaping @MainActor (TelemetryBatch) async -> TelemetrySendOutcome,
         context: @escaping () -> Context, appVersion: String? = Telemetry.bundleVersion,
         makeInstallId: () -> String = { UUID().uuidString.lowercased() }) {
        self.storage = storage
        self.transport = transport
        self.context = context
        self.appVersion = appVersion
        if let saved = storage.load() {
            self.state = saved
        } else {
            self.state = TelemetryState(installId: makeInstallId())
            storage.save(state)
        }
    }

    /// "1.4.0 (37)" from the bundle, within the server's 32 printable characters; nil when absent.
    nonisolated static var bundleVersion: String? {
        let info = Bundle.main.infoDictionary
        guard let short = info?["CFBundleShortVersionString"] as? String else { return nil }
        let build = info?["CFBundleVersion"] as? String
        let text = build.map { "\(short) (\($0))" } ?? short
        let printable = String(text.unicodeScalars.filter { $0.value >= 0x20 && $0.value <= 0x7E }.map(Character.init))
        return printable.isEmpty ? nil : String(printable.prefix(32))
    }

    var installId: String { state.installId }
    var sessionId: String? { state.session?.id }
    var pendingEvents: [TelemetryEvent] { state.pending.map(\.event) }

    // MARK: Recording

    /// Record one event (stamped with the current context; `language` overrides the
    /// context's target language, as a feed for a given language does), plus the
    /// session and first-session events it implies. Returns the event as queued, nil
    /// when the privacy rules dropped it.
    @discardableResult
    func record(_ record: TelemetryRecord, language: String? = nil, now: Date = Date()) -> TelemetryEvent? {
        var stamp = context()
        if let language { stamp.targetLanguage = language }
        guard TelemetryCatalog.sanitize(record.name, record.properties) != nil,
              TelemetryCatalog.isAllowed(record.name, appVersion: appVersion, platform: Tuning.telemetryPlatform) else {
            droppedCount += 1
            return nil
        }
        let endedSession = rollSessionIfIdle(now: now, stamp: stamp)
        let session = state.session?.id ?? ""
        let firstSession = state.firstSession.observe(record, sessionId: session, learnerBand: stamp.learnerBand)
        for extra in firstSession.before { enqueue(extra, now: now, stamp: stamp) }
        let event = enqueue(record, now: now, stamp: stamp)
        for extra in firstSession.after { enqueue(extra, now: now, stamp: stamp) }
        recordsSinceSave += 1
        if recordsSinceSave >= Tuning.telemetryPersistEvery { persist() }
        if endedSession {
            persist()
            flushScheduler(self, .sessionEnd)
        } else if TelemetryFlushPolicy.isDue(state: state, now: now, trigger: .recorded) {
            flushScheduler(self, .recorded)
        }
        return event
    }

    /// The app is going to the background: write the queue and send it.
    func didEnterBackground(now: Date = Date()) {
        persist()
        if TelemetryFlushPolicy.isDue(state: state, now: now, trigger: .background) {
            flushScheduler(self, .background)
        }
    }

    /// The account on this device changed (an explicit sign-out, or another learner
    /// signing in). Events still queued were recorded under the previous account; the
    /// server attributes a batch to whichever session token sends it, so they are
    /// dropped rather than credited to the next account (or sent anonymously). The
    /// session ends without a `session_end` and the next event starts a new one; the
    /// install id is kept (it names the device, never the account).
    func accountChanged() {
        state.pending.removeAll()
        state.session = nil
        state.nextRetryAt = nil
        state.consecutiveFailures = 0
        persist()
    }

    /// AS-1b: the account was deleted, or a guest deleted their data. The install id the server's rows
    /// were keyed by is retired with them: a new one starts, the queue and the first-session markers go.
    func resetInstall(makeInstallId: () -> String = { UUID().uuidString.lowercased() }) {
        state = TelemetryState(installId: makeInstallId())
        persist()
    }

    /// Write the queue now.
    func persist() {
        recordsSinceSave = 0
        storage.save(state)
    }

    /// A new session after the idle gap; the old one gets its `session_end`, dated
    /// at its last event. Returns true when a session ended.
    private func rollSessionIfIdle(now: Date, stamp: Context) -> Bool {
        if let current = state.session,
           now.timeIntervalSince(current.lastEventAt) < Tuning.telemetrySessionIdleMinutes * 60 {
            return false
        }
        let ended = state.session
        if let ended {
            let end = TelemetryRecord(name: .sessionEnd, properties: [
                "durationMs": .int(Int((max(0, ended.lastEventAt.timeIntervalSince(ended.startedAt)) * 1000).rounded())),
                "eventCount": .int(ended.eventCount),
            ])
            appendEvent(end, sessionId: ended.id, at: ended.lastEventAt, stamp: stamp)
        }
        state.session = TelemetrySession(id: makeId(), startedAt: now, lastEventAt: now, eventCount: 0)
        enqueue(TelemetryRecord(name: .sessionStart, properties: [:]), now: now, stamp: stamp)
        return ended != nil
    }

    @discardableResult
    private func enqueue(_ record: TelemetryRecord, now: Date, stamp: Context) -> TelemetryEvent? {
        guard let session = state.session else { return nil }
        let event = appendEvent(record, sessionId: session.id, at: now, stamp: stamp)
        state.session?.lastEventAt = now
        state.session?.eventCount += 1
        return event
    }

    @discardableResult
    private func appendEvent(_ record: TelemetryRecord, sessionId: String, at date: Date, stamp: Context) -> TelemetryEvent? {
        guard var properties = TelemetryCatalog.sanitize(record.name, record.properties) else {
            droppedCount += 1
            return nil
        }
        properties["targetLanguage"] = .string(stamp.targetLanguage)
        if properties["learnerBand"] == nil, let band = stamp.learnerBand { properties["learnerBand"] = .string(band.rawValue) }
        if properties["arms"] == nil, !stamp.arms.isEmpty { properties["arms"] = .scalars(stamp.arms) }
        let event = TelemetryEvent(eventId: makeId(), name: record.name.rawValue, installId: state.installId,
                                   sessionId: sessionId, clientTs: Self.timestamp(date), properties: properties,
                                   appVersion: appVersion, platform: Tuning.telemetryPlatform)
        state.enqueue(TelemetryEntry(event: event, occurredAt: date))
        return event
    }

    // MARK: Sending

    /// Send the oldest batch (at most `Tuning.telemetryMaxBatchEvents`). A delivered or
    /// refused batch leaves the queue; a failed one stays, with the same ids, until the
    /// back-off has passed. While more than a flush's worth is left after a delivery,
    /// another flush is scheduled.
    @discardableResult
    func flush(now: Date = Date(), trigger: TelemetryFlushTrigger = .background) async -> FlushResult {
        guard !isFlushing else { return .busy }
        state.dropExpired(now: now)
        guard !state.pending.isEmpty else {
            persist()
            return .nothingToSend
        }
        isFlushing = true
        let batch = Array(state.pending.prefix(max(1, Tuning.telemetryMaxBatchEvents))).map(\.event)
        state.lastFlushAt = now
        let outcome = await transport(TelemetryBatch(events: batch))
        isFlushing = false
        switch outcome {
        case .delivered, .discarded:
            state.remove(ids: Set(batch.map(\.eventId)))
            state.consecutiveFailures = 0
            state.nextRetryAt = nil
        case .retryLater, .notConfigured:
            state.consecutiveFailures += 1
            state.nextRetryAt = now.addingTimeInterval(TelemetryFlushPolicy.backoff(failures: state.consecutiveFailures))
        }
        persist()
        if case .delivered = outcome, state.pending.count >= Tuning.telemetryFlushEvery {
            flushScheduler(self, trigger)
        }
        return .sent(count: batch.count, outcome: outcome)
    }

    // MARK: Time

    /// ISO 8601 in UTC with milliseconds ("2026-12-07T10:00:00.000Z"), the same on every platform.
    nonisolated static func timestamp(_ date: Date) -> String {
        let totalMs = Int64((date.timeIntervalSince1970 * 1000).rounded(.down))
        let seconds = totalMs >= 0 ? totalMs / 1000 : (totalMs - 999) / 1000
        let millis = Int(totalMs - seconds * 1000)
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0) ?? calendar.timeZone
        let c = calendar.dateComponents([.year, .month, .day, .hour, .minute, .second],
                                        from: Date(timeIntervalSince1970: TimeInterval(seconds)))
        return String(format: "%04d-%02d-%02dT%02d:%02d:%02d.%03dZ",
                      c.year ?? 1970, c.month ?? 1, c.day ?? 1, c.hour ?? 0, c.minute ?? 0, c.second ?? 0, millis)
    }
}
