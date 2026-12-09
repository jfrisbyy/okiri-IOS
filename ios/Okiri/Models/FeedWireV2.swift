//
//  FeedWireV2.swift
//  Okiri
//
//  The FROZEN wire format of the For you engine, v2 (FE-0): the Swift side of
//  `backend/supabase/functions/_shared/feed_v2_contract.ts`. Both sides test
//  against the same bytes: the fixtures in `backend/supabase/functions/tests/
//  fixtures/` and their byte-identical copies in `OkiriTests/Fixtures/`
//  (`ios/tools/sync_feed_fixtures.py` keeps them and a SHA-256 manifest in step).
//  Reference: docs/feed-engine-build-plan.md §2.2–2.3 and Appendix A.
//
//  These are the wire shapes only (data transfer types). FE-8 maps a decoded
//  `FeedV2Item` onto `FeedItem` (whose new optional fields reuse the shared
//  value types here: `FeedTopicWeight`, `FeedLexProfile`, `FeedItemPriors`,
//  `FeedOrigin`) and builds `FeedV2Request` from the learner's state.
//
//  Contract rules:
//   • any change to a shape bumps `FeedContract.version` and every fixture's "v";
//   • a client ignores fields it does not know and skips items of a kind it does
//     not know (`FeedV2Item.contentKind == nil`) — `kind`, `topic` and
//     `origin.source` are strings on the wire for that reason;
//   • lexical data is lemma ids and frequency bands only, never ranks (pass 3);
//   • every payload names its target language (FE-21); nothing here assumes one.
//

import Foundation

/// The contract version every v2 payload and fixture carries in "v".
nonisolated enum FeedContract {
    static let version = 2
    /// Most topic nodes per item (§2.3).
    static let maxTopicsPerItem = 3
    /// Most topic affinities per request (§2.2).
    static let maxRequestTopics = 20
    /// Most learning lemma ids per request: words being learned, never the known set (§2.2).
    static let maxLearningLemmas = 20
    /// Frequency bands of a lexical profile: 1 = ranks 1–500 … 8 = 12k+ (§2.3).
    static let lexBands = 1...8
    /// Wave 5 (the headline sandwich): longest `nativeHeadline` and `targetLine` (contract
    /// `MAX_NATIVE_HEADLINE_CHARS`, `MAX_TARGET_LINE_CHARS`); a longer one is dropped, not cut.
    static let maxNativeHeadlineChars = 200
    static let maxTargetLineChars = 160
}

/// The server source that nominated a candidate (§2.2), carried in `origin.source`.
nonisolated enum FeedCandidateSource: String, Codable, CaseIterable, Hashable, Sendable {
    case follows, interest, adjacent, trending, fresh, explore, search, vocab, starter, news, packs
    /// Task #35: an official Okiri account's item, merged after assembly on its own cap.
    case official
    /// Wave 5 (first open): an Okiri discover piece or story served as a summary card.
    case discover
    /// Wave 5 (reverse videos): a native-audio video with checked AI target subtitles (`ReverseVideo`).
    case reverse
}

// MARK: - Shared value types (wire and FeedItem v2)

/// A topic-tree node with a weight: item tags (weights sum to 1) or profile priors (0…1).
nonisolated struct FeedTopicWeight: Codable, Hashable, Sendable {
    let id: Int
    let w: Double
}

/// A topic-tree node with the learner's merged affinity (−1…1), as a request sends it.
nonisolated struct FeedNodeAffinity: Codable, Hashable, Sendable {
    let id: Int
    let a: Double
}

/// The opaque lexical profile of a played window (clip), a whole Short, or a
/// summary: parallel arrays of lemma ids, token counts and frequency bands, plus
/// the surface-form map that lets a subtitle tap resolve to a lemma on the
/// device with no request. Never ranks.
nonisolated struct FeedLexProfile: Codable, Hashable, Sendable {
    let lemmaIds: [Int]
    let counts: [Int]
    let bands: [Int]
    /// Lower-cased surface form → lemma id.
    let forms: [String: Int]
    /// Words per second; nil when unknown (news).
    let wps: Double?
    /// Syllables per second; nil until syllables exist (FE-5).
    let sps: Double?

    /// True when the arrays are parallel, the bands are in range and every form
    /// points into `lemmaIds` (what the contract checker requires).
    var isWellFormed: Bool {
        guard lemmaIds.count == counts.count, counts.count == bands.count,
              Set(lemmaIds).count == lemmaIds.count,
              counts.allSatisfy({ $0 > 0 }),
              bands.allSatisfy({ FeedContract.lexBands.contains($0) }) else { return false }
        let ids = Set(lemmaIds)
        return forms.values.allSatisfy { ids.contains($0) }
    }

    /// Total tokens in the window.
    var tokenCount: Int { counts.reduce(0, +) }
}

/// Smoothed engagement rates for the learner's band: aggregates across learners, never per user.
nonisolated struct FeedItemPriors: Codable, Hashable, Sendable {
    let complete: Double
    let like: Double
    let save: Double
    let share: Double
    let fastSkip: Double
    let notInterested: Double
    /// Evidence count behind the rates.
    let n: Int
}

/// Which source nominated an item, its within-source score, and the share of the
/// request's slots the source held (`propensity`, for unbiased replay).
nonisolated struct FeedOrigin: Codable, Hashable, Sendable {
    /// A `FeedCandidateSource` raw value; an unknown string is a future source.
    let source: String
    let score: Double
    let propensity: Double

    var candidateSource: FeedCandidateSource? { FeedCandidateSource(rawValue: source) }
}

// MARK: - Request

nonisolated struct FeedV2Follows: Codable, Hashable, Sendable {
    var channels: [String] = []
    var outlets: [String] = []
    var topics: [Int] = []
}

nonisolated struct FeedV2Blocked: Codable, Hashable, Sendable {
    var topics: [Int] = []
    var creators: [String] = []
}

/// The news mix (each 0…1, summing to 1), the country and the chosen outlets (§2.9).
nonisolated struct FeedV2NewsPrefs: Codable, Hashable, Sendable {
    var intl: Double
    var country: Double
    var interests: Double
    /// ISO 3166-1 alpha-2; nil when unknown (sent as JSON null, never omitted).
    var countryCode: String?
    var outlets: [String]

    private enum CodingKeys: String, CodingKey { case intl, country, interests, countryCode, outlets }

    init(intl: Double, country: Double, interests: Double, countryCode: String?, outlets: [String]) {
        self.intl = intl
        self.country = country
        self.interests = interests
        self.countryCode = countryCode
        self.outlets = outlets
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        intl = try c.decode(Double.self, forKey: .intl)
        country = try c.decode(Double.self, forKey: .country)
        interests = try c.decode(Double.self, forKey: .interests)
        countryCode = try c.decodeIfPresent(String.self, forKey: .countryCode)
        outlets = try c.decode([String].self, forKey: .outlets)
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(intl, forKey: .intl)
        try c.encode(country, forKey: .country)
        try c.encode(interests, forKey: .interests)
        try c.encode(countryCode, forKey: .countryCode)   // null when nil: the contract requires the key
        try c.encode(outlets, forKey: .outlets)
    }
}

/// An experiment arm's value: a flat scalar.
nonisolated enum FeedArmValue: Codable, Hashable, Sendable {
    case string(String)
    case number(Double)
    case bool(Bool)

    init(from decoder: Decoder) throws {
        let c = try decoder.singleValueContainer()
        if let b = try? c.decode(Bool.self) { self = .bool(b) }
        else if let d = try? c.decode(Double.self) { self = .number(d) }
        else { self = .string(try c.decode(String.self)) }
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.singleValueContainer()
        switch self {
        case .string(let s): try c.encode(s)
        case .number(let d): try c.encode(d)
        case .bool(let b): try c.encode(b)
        }
    }
}

/// `POST /functions/v1/feed` with "v": 2 (§2.2). Built by FE-8 from `FeedTaste`,
/// the profile, `VocabularyModel` and the arms.
nonisolated struct FeedV2Request: Codable, Hashable, Sendable {
    var v: Int = FeedContract.version
    /// UUID; echoed by the response and the `feed_request` / `feed_card_view` events.
    var requestId: String
    /// Target language code: selects every per-language table and config on the server.
    var language: String
    /// The learner's own language: glosses and UI only, never ranking.
    var nativeLanguage: String
    var level: CEFRLevel
    var stretch: Bool
    /// Content kinds only (short, clip, news).
    var kinds: [FeedKind]
    var follows: FeedV2Follows
    /// ≤ 20 nodes, long-term and session affinity merged.
    var topics: [FeedNodeAffinity]
    /// Level-1 domain slug → bandit sample 0…1.
    var domainSamples: [String: Double]
    var blocked: FeedV2Blocked
    var searchTopics: [Int]
    var profileTopics: [FeedTopicWeight]
    /// ≤ 20 lemma ids currently being learned (never the known set).
    var learningLemmaIds: [Int]
    var news: FeedV2NewsPrefs
    var starter: Bool
    var exclude: [String]
    var limit: Int
    var seed: Int
    var arms: [String: FeedArmValue]
    /// Optional (FE-7): "guest", "free" or "paid" as the app knows it; absent means guest.
    /// The server verifies it: guests and free learners get shared level versions only.
    var entitlement: String? = nil
    /// Optional (wave 5, first open): which first session a `starter` request is (0 = the very first).
    /// Sent only above 0, so the first session's request reads the same to a server without it.
    var starterStage: Int? = nil
    /// Optional (wave 5, reverse videos): this learner's reverse share of the video slots (0…1,
    /// `ReverseMix.targetShare`); the server bounds it. Nil = the level's default.
    var reverseShare: Double? = nil
}

// MARK: - Response

nonisolated struct FeedV2Source: Codable, Hashable, Sendable {
    let creator: String
    /// A `FeedPlatform` raw value (youtube, news, okiri).
    let platform: String
    let url: String?

    var feedPlatform: FeedPlatform? { FeedPlatform(rawValue: platform) }
}

nonisolated struct FeedV2Video: Codable, Hashable, Sendable {
    let videoId: String
    let durationSeconds: Int
    /// The server's window (clips); nil for a Short or a clip not yet windowed.
    let clipStart: Double?
    let clipEnd: Double?
    let isShort: Bool
    let thumbnailUrl: String
    let isTargetLanguageAudio: Bool
    let requiresTargetTranscript: Bool
}

nonisolated struct FeedV2Difficulty: Codable, Hashable, Sendable {
    let score: Double
    let wordsPerSecond: Double?
}

nonisolated struct FeedV2Outlet: Codable, Hashable, Sendable {
    let id: String
    /// The outlet's name, for the app-built label "Okiri summary · <name> · <date>"
    /// (`FeedV2Item.newsCreditLine`).
    let name: String
}

/// An Okiri summary of a story from any outlet, in the target language at
/// `summaryLevel` (§2.9). The item's `source` is Okiri, never the outlet; the app
/// builds the attribution label from `sourceOutlet.name` and links `originalUrl`.
nonisolated struct FeedV2NewsSummary: Codable, Hashable, Sendable {
    let storyId: String
    let summary: String
    let summaryLevel: CEFRLevel
    let sourceOutlet: FeedV2Outlet
    let originalUrl: String
    /// The story's own language (any).
    let sourceLanguage: String
    /// The outlet's headline in its own language, if the owner shows it.
    let sourceHeadline: String?
    /// intl, country or interests.
    let bucket: String
    let countryCodes: [String]
    /// Optional (FE-7): the card's lead image with its credit; nil when the story has none.
    var image: FeedV2NewsImage? = nil

    /// The first part of a summary's credit line (English UI copy, never generated text).
    static let creditLabel = "Okiri summary"
}

/// A news card's image (FE-7): hotlinked, always shown with its credit.
nonisolated struct FeedV2NewsImage: Codable, Hashable, Sendable {
    let url: String
    let credit: String
    let creditUrl: String?
    /// search_result, stock or wikimedia.
    let origin: String
    let license: String
}

/// One candidate, FeedItem-shaped (§2.3).
nonisolated struct FeedV2Item: Codable, Hashable, Sendable {
    let v: Int
    /// "yt:<videoId>" for videos, "news:<storyId>:<language>:<level>" for summaries.
    let id: String
    /// A `FeedKind` raw value; anything else is a future kind the client skips.
    let kind: String
    let language: String
    /// Level-1 node as the `FeedTopic` raw value (back-compatibility).
    let topic: String
    /// ≤ 3 nodes, weights summing to 1; unknown ids are ignored by the client.
    let topics: [FeedTopicWeight]
    let level: CEFRLevel?
    let levelIsEstimate: Bool
    let title: String
    let source: FeedV2Source
    /// ISO 8601; nil when unknown.
    let publishedAt: String?
    let video: FeedV2Video?
    let news: FeedV2NewsSummary?
    let difficulty: FeedV2Difficulty?
    let lex: FeedLexProfile?
    let priors: FeedItemPriors?
    let origin: FeedOrigin
    let starterBand: CEFRLevel?
    let sensitive: Bool
    let channelId: String?
    let learnerFriendly: Bool
    /// Task #35: set on an official Okiri account's item; nil otherwise (absent on the wire).
    var official: FeedV2Official? = nil
    /// Wave 5 (the headline sandwich, optional): the headline in the learner's native language.
    var nativeHeadline: String? = nil
    /// Wave 5 (optional): one short A1 target-language line under the native headline.
    var targetLine: String? = nil
    var reviewedScriptLocator: ReviewedScriptMediaLocator? = nil

    /// The content kind, nil for a kind this build does not know (skip the item).
    var contentKind: FeedKind? {
        guard let kind = FeedKind(rawValue: kind), kind.isContent else { return nil }
        return kind
    }

    /// The level-1 topic, nil when this build does not know it.
    var feedTopic: FeedTopic? { FeedTopic(rawValue: topic) }

    /// The publication date, nil when absent or unreadable.
    var publishedDate: Date? {
        guard let publishedAt else { return nil }
        let withFraction = ISO8601DateFormatter()
        withFraction.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return ISO8601DateFormatter().date(from: publishedAt) ?? withFraction.date(from: publishedAt)
    }

    /// A news summary's credit line (wave 2): "Okiri summary · Le Monde · 3 Dec 2026",
    /// the date being the SOURCE's publication date (`publishedAt`, carried from the
    /// news search through the level version); without one the line ends at the outlet.
    /// Nil for an item that is not a news summary.
    func newsCreditLine(locale: Locale = .current, timeZone: TimeZone = .current) -> String? {
        guard let news else { return nil }
        return PublishedDate.creditLine([FeedV2NewsSummary.creditLabel, news.sourceOutlet.name,
                                         PublishedDate.label(publishedDate, locale: locale, timeZone: timeZone)])
    }
}

/// A learning pack the core track (or a scenario match) offers; not media.
nonisolated struct FeedV2Pack: Codable, Hashable, Sendable {
    let packId: String
    /// word, phrase or scenario.
    let kind: String
    let band: CEFRLevel
    let topics: [FeedTopicWeight]
    let origin: FeedOrigin
}

/// The v2 feed answer. Items that fail to decode are dropped one by one (counted
/// in `undecodableItemCount`), never the whole page.
nonisolated struct FeedV2Response: Decodable, Hashable, Sendable {
    let v: Int
    let requestId: String
    let language: String
    let level: CEFRLevel?
    let seed: Int
    let rankerConfigVersion: Int
    let lexiconVersion: Int?
    let countsBySource: [String: Int]
    let items: [FeedV2Item]
    let packs: [FeedV2Pack]
    let undecodableItemCount: Int

    /// Items of a content kind this build knows, in server order.
    var contentItems: [FeedV2Item] { items.filter { $0.contentKind != nil } }

    private enum CodingKeys: String, CodingKey {
        case v, requestId, language, level, seed, rankerConfigVersion, lexiconVersion, countsBySource, items, packs
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        v = try c.decode(Int.self, forKey: .v)
        requestId = try c.decode(String.self, forKey: .requestId)
        language = try c.decode(String.self, forKey: .language)
        level = try? c.decodeIfPresent(CEFRLevel.self, forKey: .level)
        seed = try c.decode(Int.self, forKey: .seed)
        rankerConfigVersion = (try? c.decodeIfPresent(Int.self, forKey: .rankerConfigVersion)) ?? 0
        lexiconVersion = try? c.decodeIfPresent(Int.self, forKey: .lexiconVersion)
        countsBySource = (try? c.decodeIfPresent([String: Int].self, forKey: .countsBySource)) ?? [:]
        let raw = try c.decode([Failable<FeedV2Item>].self, forKey: .items)
        items = raw.compactMap { $0.value }
        undecodableItemCount = raw.count - items.count
        packs = ((try? c.decodeIfPresent([Failable<FeedV2Pack>].self, forKey: .packs)) ?? []).compactMap { $0.value }
    }

    private struct Failable<T: Decodable>: Decodable {
        let value: T?
        init(from decoder: Decoder) throws { value = try? T(from: decoder) }
    }
}
