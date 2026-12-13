//
//  SmartSearchModels.swift
//  Okiri
//
//  The smart search's value types (docs/redesign-pass3-notes.md, "Decided: smart
//  search"; docs/smart-search.md): one result row of any kind, what opening it
//  does, the top answer, and the wire shapes of the three network sources (the
//  `search` function's videos, the `web-search` function's cited pages and AI
//  answer, the `originals` list's news and posts) with their pure conversions
//  into rows. View-free and network-free. Nothing here names a target language:
//  rows carry whatever the sources sent.
//

import Foundation

// MARK: - Kinds

/// What a row is. Every kind is drawn the same way (thumbnail, coloured type label,
/// title, detail); the label and the "All results ▾" filter tell them apart.
nonisolated enum SmartSearchKind: String, CaseIterable, Codable, Hashable, Sendable, Identifiable {
    case video, web, news, post, book, lesson, library

    var id: String { rawValue }

    /// The row's type label.
    var label: String {
        switch self {
        case .video: return "Video"
        case .web: return "Web"
        case .news: return "News"
        case .post: return "Post"
        case .book: return "Book"
        case .lesson: return "Lesson"
        case .library: return "Library"
        }
    }

    /// The filter's name for the kind.
    var filterLabel: String {
        switch self {
        case .video: return "Videos"
        case .web: return "Web pages"
        case .news: return "News"
        case .post: return "Posts"
        case .book: return "Books"
        case .lesson: return "Lessons"
        case .library: return "Library"
        }
    }

    /// The placeholder glyph when a row has no thumbnail.
    var systemImage: String {
        switch self {
        case .video: return "play.rectangle.fill"
        case .web: return "globe"
        case .news: return "newspaper.fill"
        case .post: return "text.bubble.fill"
        case .book: return "book.closed.fill"
        case .lesson: return "graduationcap.fill"
        case .library: return "books.vertical.fill"
        }
    }

    /// Content from outside the app (what "Best match" prefers).
    var isContent: Bool {
        switch self {
        case .video, .web, .news, .post, .book: return true
        case .lesson, .library: return false
        }
    }
}

// MARK: - Rows

/// A video row's player facts (`WatchPlayerView` opens it).
nonisolated struct SmartSearchVideo: Hashable, Sendable {
    let videoId: String
    let title: String
    let channel: String
    let thumbnailUrl: String
    let durationSeconds: Int
    /// Where a clip's window starts (nil for a Short or a whole video).
    var clipStart: Double? = nil
    var isShort: Bool = false
}

/// What opening a row does.
nonisolated enum SmartSearchTarget: Hashable, Sendable {
    /// The Watch player.
    case video(SmartSearchVideo)
    /// The reader (text extracted on the device), or the in-app browser when extraction fails.
    case web(url: String, site: String)
    /// A shared original, read as its level version (`rewrite`).
    case original(id: String, url: String?, outlet: String?)
    /// An authored concept: its card (lesson, practice, mastery).
    case lesson(conceptId: String)
    /// A saved word or phrase in the Library.
    case libraryWord(word: String)
    /// A clip saved from For you.
    case savedClip(id: String)
}

/// One result row.
nonisolated struct SmartSearchResult: Identifiable, Hashable, Sendable {
    let id: String
    let kind: SmartSearchKind
    let title: String
    /// The line under the title: channel and length, site and date, outlet, level.
    let detail: String
    var thumbnailUrl: String? = nil
    let target: SmartSearchTarget
    /// Its place in its own source's list (0 = the source's best).
    var sourceRank: Int = 0
    /// Topic-tree nodes it carries (pool and news items), for the taste signal.
    var topics: [FeedTopicWeight] = []
    /// The level-1 topic when it carries no nodes.
    var fallbackTopic: FeedTopic? = nil

    /// The URL a row opens or cites, for de-duplication across sources.
    var dedupeKey: String {
        switch target {
        case .web(let url, _): return SmartSearchText.urlKey(url)
        case .original(_, let url?, _): return SmartSearchText.urlKey(url)
        case .video(let v): return "yt:\(v.videoId)"
        default: return id
        }
    }
}

/// A page an AI answer cites.
nonisolated struct SmartSearchSource: Codable, Hashable, Sendable, Identifiable {
    let title: String
    let site: String
    let url: String
    var id: String { url }
}

/// The web source's short answer: labelled AI on screen, never without sources.
nonisolated struct SmartSearchAIAnswer: Hashable, Sendable {
    let text: String
    let level: CEFRLevel?
    let sources: [SmartSearchSource]
}

/// The card above everything, chosen by intent.
nonisolated enum SmartSearchTopAnswer: Hashable, Sendable {
    /// "How do you say …": the translation card (existing translation service).
    case translation(english: String)
    /// A target-language word or phrase: the meaning card (existing gloss lookup).
    case meaning(term: String)
    /// A grammar concept: the concept card.
    case concept(conceptId: String)
    /// Something saved: the Library matches.
    case library([SmartSearchResult])
    /// A topic: the web source's short AI answer with its sources.
    case ai(SmartSearchAIAnswer)
}

/// How the web source answered.
nonisolated enum SmartSearchWebOutcome: Hashable, Sendable {
    case results([SmartSearchResult], answer: SmartSearchAIAnswer?)
    /// A cap, the budget, no key, the network: the screen shows the other sources and a quiet note.
    case unavailable(SmartSearchUnavailable)
}

nonisolated enum SmartSearchUnavailable: String, Hashable, Sendable {
    case limit, offline, service, notConfigured

    var note: String {
        switch self {
        case .limit: return "Web search has reached its limit. Try again later."
        case .offline: return "You're offline. Web results come back when you are."
        case .service: return "Web results couldn't load this time."
        case .notConfigured: return "Web results aren't available in this copy of the app."
        }
    }
}

// MARK: - Text helpers (pure)

nonisolated enum SmartSearchText {
    /// Lower case, diacritics folded, typographic apostrophes unified, whitespace collapsed.
    static func fold(_ text: String) -> String {
        let unified = text
            .replacingOccurrences(of: "\u{2019}", with: "'")
            .replacingOccurrences(of: "\u{2018}", with: "'")
        let folded = unified.folding(options: [.diacriticInsensitive, .caseInsensitive, .widthInsensitive], locale: nil)
        return folded.lowercased()
            .split(whereSeparator: { $0.isWhitespace })
            .joined(separator: " ")
    }

    /// Folded words, split on anything that is not a letter, a number or an apostrophe.
    static func tokens(_ text: String) -> [String] {
        fold(text)
            .split(whereSeparator: { !($0.isLetter || $0.isNumber || $0 == "'") })
            .map(String.init)
            .filter { !$0.isEmpty }
    }

    /// The query as typed, trimmed and with its whitespace collapsed (what is searched and kept in history).
    static func clean(_ query: String) -> String {
        query.split(whereSeparator: { $0.isWhitespace }).joined(separator: " ")
    }

    /// A URL as a de-duplication key: no scheme, no "www.", no fragment, no trailing slash.
    static func urlKey(_ url: String) -> String {
        guard var components = URLComponents(string: url.trimmingCharacters(in: .whitespaces)) else { return url }
        components.fragment = nil
        let host = (components.host ?? "").lowercased().replacingOccurrences(of: "www.", with: "")
        var path = components.path
        while path.hasSuffix("/") { path.removeLast() }
        let query = components.percentEncodedQuery.map { "?\($0)" } ?? ""
        return host + path + query
    }

    /// Keep only links the in-app reader can open.
    static func site(of url: String) -> String? {
        guard let components = URLComponents(string: url), let scheme = components.scheme?.lowercased(),
              scheme == "https", let host = components.host?.lowercased(), !host.isEmpty else { return nil }
        return host.hasPrefix("www.") ? String(host.dropFirst(4)) : host
    }

    /// "3:05" / "1:02:03" for a duration, nil for none.
    static func duration(_ seconds: Int) -> String? {
        guard seconds > 0 else { return nil }
        let h = seconds / 3600, m = (seconds % 3600) / 60, s = seconds % 60
        return h > 0 ? String(format: "%d:%02d:%02d", h, m, s) : String(format: "%d:%02d", m, s)
    }

    /// The parts present, joined by " · ".
    static func detail(_ parts: [String?]) -> String {
        parts.compactMap { $0?.trimmingCharacters(in: .whitespacesAndNewlines) }.filter { !$0.isEmpty }.joined(separator: " · ")
    }

    /// An ISO 8601 date (with or without fractional seconds, or a bare day), nil when unreadable.
    static func date(_ raw: String?) -> Date? {
        guard let raw = raw?.trimmingCharacters(in: .whitespaces), !raw.isEmpty else { return nil }
        let full = ISO8601DateFormatter()
        full.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        if let d = full.date(from: raw) { return d }
        let plain = ISO8601DateFormatter()
        if let d = plain.date(from: raw) { return d }
        let day = ISO8601DateFormatter()
        day.formatOptions = [.withFullDate]
        return day.date(from: String(raw.prefix(10)))
    }
}

// MARK: - Wire: the `search` function (videos)

/// `POST /functions/v1/search` → `{ query, items: [FeedItem JSON], live: { status } }`.
nonisolated struct SmartSearchVideoWire: Decodable, Sendable {
    struct Source: Decodable, Sendable {
        let creator: String?
    }
    struct Video: Decodable, Sendable {
        let videoId: String
        let durationSeconds: Int?
        let clipStart: Double?
        let isShort: Bool?
        var requiresTargetTranscript: Bool? = nil
        let thumbnailUrl: String?
    }
    struct Item: Decodable, Sendable {
        let id: String
        let topic: String?
        let title: String?
        let level: String?
        let source: Source?
        let video: Video?
    }
    struct Live: Decodable, Sendable {
        let status: String?
    }
    let items: [Item]
    let live: Live?

    /// Rows in the function's order (pool first, then live), capped.
    func rows(limit: Int = Tuning.smartSearchMaxPerSource) -> [SmartSearchResult] {
        var out: [SmartSearchResult] = []
        for item in items {
            guard let v = item.video, !v.videoId.isEmpty, let title = item.title?.trimmingCharacters(in: .whitespacesAndNewlines),
                  !title.isEmpty else { continue }
            let channel = item.source?.creator ?? ""
            let thumb = v.thumbnailUrl ?? "https://img.youtube.com/vi/\(v.videoId)/mqdefault.jpg"
            let video = SmartSearchVideo(videoId: v.videoId, title: title, channel: channel, thumbnailUrl: thumb,
                                         durationSeconds: max(0, v.durationSeconds ?? 0), clipStart: v.clipStart,
                                         isShort: v.isShort ?? false)
            let length = SmartSearchText.duration(video.durationSeconds)
            out.append(SmartSearchResult(
                id: "video:\(v.videoId)", kind: .video, title: title,
                detail: SmartSearchText.detail([channel, video.isShort ? "Short" : length, item.level]),
                thumbnailUrl: thumb, target: .video(video), sourceRank: out.count,
                fallbackTopic: item.topic.flatMap(FeedTopic.init(rawValue:))))
            if out.count >= limit { break }
        }
        return out
    }
}

// MARK: - Wire: the `web-search` function

/// `POST /functions/v1/web-search` (backend `_shared/web_search.ts`).
nonisolated struct SmartSearchWebWire: Decodable, Sendable {
    struct Result: Decodable, Sendable {
        let title: String
        let site: String
        let url: String
        let date: String?
        let imageUrl: String?
    }
    struct Answer: Decodable, Sendable {
        let label: String?
        let text: String
        let level: String?
        let sources: [SmartSearchSource]
    }
    let results: [Result]
    let answer: Answer?
    let cached: Bool?

    /// Rows for the cited pages, in the search's order, with an HTTPS URL.
    func rows(limit: Int = Tuning.smartSearchMaxPerSource) -> [SmartSearchResult] {
        var out: [SmartSearchResult] = []
        for r in results {
            guard let site = SmartSearchText.site(of: r.url) else { continue }
            let title = r.title.trimmingCharacters(in: .whitespacesAndNewlines)
            let date = PublishedDate.label(SmartSearchText.date(r.date))
            out.append(SmartSearchResult(
                id: "web:\(SmartSearchText.urlKey(r.url))", kind: .web, title: title.isEmpty ? site : title,
                detail: SmartSearchText.detail([r.site.isEmpty ? site : r.site, date]),
                thumbnailUrl: r.imageUrl, target: .web(url: r.url, site: site), sourceRank: out.count))
            if out.count >= limit { break }
        }
        return out
    }

    /// Show an answer only when at least one citation can open in the app.
    var aiAnswer: SmartSearchAIAnswer? {
        guard let answer else { return nil }
        let text = answer.text.trimmingCharacters(in: .whitespacesAndNewlines)
        let sources = answer.sources.filter { SmartSearchText.site(of: $0.url) != nil }
        guard !text.isEmpty, !sources.isEmpty else { return nil }
        return SmartSearchAIAnswer(text: text, level: answer.level.flatMap(CEFRLevel.init(rawValue:)), sources: sources)
    }
}

// MARK: - Wire: the `originals` list (news and posts)

/// `GET /functions/v1/originals?kind=…&topicIds=…` → `{ items: OriginalSummary[] }`.
nonisolated struct SmartSearchOriginalsWire: Decodable, Sendable {
    struct Lead: Decodable, Sendable {
        let url: String?
    }
    struct Item: Decodable, Sendable {
        let id: String
        let kind: String
        let headline: String
        let excerpt: String?
        let lead: Lead?
        let topicIds: [Int]?
        let outletName: String?
        let url: String?
        let publishedAt: String?
    }
    let items: [Item]

    /// Rows: news stories as News, discover pieces and stories as Posts.
    func rows(limit: Int = Tuning.smartSearchMaxPerSource) -> [SmartSearchResult] {
        var out: [SmartSearchResult] = []
        for item in items {
            let title = item.headline.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !title.isEmpty, !item.id.isEmpty else { continue }
            let kind: SmartSearchKind = item.kind == "news" ? .news : .post
            let ids = item.topicIds ?? []
            let weight = ids.isEmpty ? 0 : 1 / Double(ids.count)
            out.append(SmartSearchResult(
                id: "original:\(item.id)", kind: kind, title: title,
                detail: SmartSearchText.detail([item.outletName ?? (kind == .post ? "Okiri" : nil),
                                                PublishedDate.label(SmartSearchText.date(item.publishedAt))]),
                thumbnailUrl: item.lead?.url, target: .original(id: item.id, url: item.url, outlet: item.outletName),
                sourceRank: out.count, topics: ids.map { FeedTopicWeight(id: $0, w: weight) },
                fallbackTopic: kind == .news ? .news : nil))
            if out.count >= limit { break }
        }
        return out
    }
}

// MARK: - Typed catalogue discovery

nonisolated enum SmartSearchCatalogueScope: Codable, Hashable, Sendable {
    case personal
    case `class`(id: String)

    private enum CodingKeys: String, CodingKey { case kind, id }
    private enum Kind: String, Codable { case personal, `class` }

    init(from decoder: Decoder) throws {
        let fields = try decoder.container(keyedBy: CodingKeys.self)
        switch try fields.decode(Kind.self, forKey: .kind) {
        case .personal: self = .personal
        case .class: self = .class(id: try fields.decode(String.self, forKey: .id))
        }
    }

    func encode(to encoder: Encoder) throws {
        var fields = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case .personal:
            try fields.encode(Kind.personal, forKey: .kind)
        case let .class(id):
            try fields.encode(Kind.class, forKey: .kind)
            try fields.encode(id, forKey: .id)
        }
    }
}

nonisolated enum SmartSearchCatalogueTarget: Codable, Hashable, Sendable {
    case topic(id: Int)
    case video(id: String)
    case publisherItem(id: String)
    case story(id: String)
    case source(kind: String, id: String)

    private enum CodingKeys: String, CodingKey { case kind, id, source }
    private enum Kind: String, Codable { case topic, video, publisherItem, story, source }
    private struct SourceIdentity: Codable {
        enum Kind: String, Codable { case video, news, story, official }
        let kind: Kind
        let id: String
    }

    init(from decoder: Decoder) throws {
        let fields = try decoder.container(keyedBy: CodingKeys.self)
        switch try fields.decode(Kind.self, forKey: .kind) {
        case .topic:
            let id = try fields.decode(Int.self, forKey: .id)
            guard (1...999_999_999).contains(id) else {
                throw DecodingError.dataCorruptedError(forKey: .id, in: fields, debugDescription: "Invalid topic ID")
            }
            self = .topic(id: id)
        case .video: self = .video(id: try fields.decode(String.self, forKey: .id))
        case .publisherItem: self = .publisherItem(id: try fields.decode(String.self, forKey: .id))
        case .story: self = .story(id: try fields.decode(String.self, forKey: .id))
        case .source:
            let source = try fields.decode(SourceIdentity.self, forKey: .source)
            self = .source(kind: source.kind.rawValue, id: source.id)
        }
    }

    func encode(to encoder: Encoder) throws {
        var fields = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .topic(id):
            try fields.encode(Kind.topic, forKey: .kind)
            try fields.encode(id, forKey: .id)
        case let .video(id):
            try fields.encode(Kind.video, forKey: .kind)
            try fields.encode(id, forKey: .id)
        case let .publisherItem(id):
            try fields.encode(Kind.publisherItem, forKey: .kind)
            try fields.encode(id, forKey: .id)
        case let .story(id):
            try fields.encode(Kind.story, forKey: .kind)
            try fields.encode(id, forKey: .id)
        case let .source(kind, id):
            guard let sourceKind = SourceIdentity.Kind(rawValue: kind) else {
                throw EncodingError.invalidValue(kind, .init(codingPath: encoder.codingPath, debugDescription: "Invalid source kind"))
            }
            try fields.encode(Kind.source, forKey: .kind)
            try fields.encode(SourceIdentity(kind: sourceKind, id: id), forKey: .source)
        }
    }
}

nonisolated enum SmartSearchCataloguePurpose: String, Encodable, Sendable { case preview, open }

nonisolated struct SmartSearchCatalogueHit: Decodable, Hashable, Sendable {
    enum Kind: String, Decodable, Sendable { case tag, video, publisherItem, story, source }
    let kind: Kind
    let title: String
    let target: SmartSearchCatalogueTarget
    let follow: FeedFollowHandle?

    func isValid(in scope: SmartSearchCatalogueScope) -> Bool {
        switch (kind, target) {
        case let (.tag, .topic(id)):
            guard let follow else { return true }
            return scope == .personal && follow.kind == .topic && follow.ref == String(id)
        case (.video, .video), (.publisherItem, .publisherItem), (.story, .story), (.source, .source):
            return follow == nil
        default:
            return false
        }
    }
}

nonisolated struct SmartSearchCatalogueResponse: Decodable, Sendable {
    enum Status: String, Decodable, Sendable { case matched, empty, unsupported, unavailable, forbidden, limited }
    let v: Int
    let language: String
    let scope: SmartSearchCatalogueScope
    let queryKind: SmartSearchTypedQuery.Kind?
    let status: Status
    let hits: [SmartSearchCatalogueHit]

    static func decode(_ data: Data, languageCode: String, scope: SmartSearchCatalogueScope,
                       queryKind: SmartSearchTypedQuery.Kind?, target: SmartSearchCatalogueTarget? = nil,
                       httpStatus: Int = 200) -> Self? {
        if httpStatus == 429 {
            return Self(v: 1, language: languageCode, scope: scope, queryKind: queryKind, status: .limited, hits: [])
        }
        guard httpStatus == 200 else { return nil }
        guard let wire = try? JSONDecoder().decode(Self.self, from: data), wire.v == 1,
              wire.language == languageCode, wire.scope == scope, wire.queryKind == queryKind,
              wire.hits.allSatisfy({ $0.isValid(in: scope) }),
              (wire.status == .matched) == !wire.hits.isEmpty else { return nil }
        if let target, wire.status == .matched, !wire.hits.contains(where: { $0.target == target }) { return nil }
        return wire
    }
}
