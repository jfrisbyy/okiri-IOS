//
//  FeedCache.swift
//  FluentFrenchIOS
//
//  Speed (pass 2): the last ranked page of the For You feed, kept on the device
//  so the next launch shows cards at once while a fresh page loads behind them.
//
//  Only content cards (Shorts, clips, news) are kept: the Today card, quick
//  checks, micro lessons and progress cards are rebuilt from the store every
//  launch, so nothing personal is cached. The page is a small Codable blob in
//  the store's own `UserDefaults` domain, beside the feed taste
//  (`AppStore.feedCache`), capped at `Tuning.feedCacheMaxCards`, ignored after
//  `Tuning.feedCacheMaxAgeHours` or when it was written for another language,
//  and wiped with the rest of the local state at sign-out. Every field decodes
//  optionally, so a blob from another build never blocks a launch.
//

import Foundation

// MARK: - Cached values

/// A cached news article (the reader's own fields).
nonisolated struct CachedFeedArticle: Codable, Hashable, Sendable {
    var id: String
    var title: String
    var summary: String
    var source: String
    var category: String?
    var region: String?
    var imageUrl: String?
    var publishedAt: Date?
    var body: String
    var url: String?
    var level: CEFRLevel
    var isLevelEstimated: Bool
    var isExcerpt: Bool

    init(_ article: NewsArticle) {
        id = article.id
        title = article.title
        summary = article.summary
        source = article.source
        category = article.category?.rawValue
        region = article.region?.rawValue
        imageUrl = article.imageUrl
        publishedAt = article.publishedAt
        body = article.body
        url = article.url
        level = article.level
        isLevelEstimated = article.isLevelEstimated
        isExcerpt = article.isExcerpt
    }

    var article: NewsArticle {
        NewsArticle(id: id, title: title, summary: summary, source: source,
                    category: category.flatMap { NewsCategory(rawValue: $0) },
                    region: region.flatMap { ReadRegionGroup(rawValue: $0) },
                    imageUrl: imageUrl, publishedAt: publishedAt, body: body, url: url,
                    level: level, isLevelEstimated: isLevelEstimated, isExcerpt: isExcerpt)
    }

    private enum CodingKeys: String, CodingKey {
        case id, title, summary, source, category, region, imageUrl, publishedAt, body, url
        case level, isLevelEstimated, isExcerpt
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .id)
        title = (try? c.decodeIfPresent(String.self, forKey: .title)) ?? ""
        summary = (try? c.decodeIfPresent(String.self, forKey: .summary)) ?? ""
        source = (try? c.decodeIfPresent(String.self, forKey: .source)) ?? ""
        category = (try? c.decodeIfPresent(String.self, forKey: .category)) ?? nil
        region = (try? c.decodeIfPresent(String.self, forKey: .region)) ?? nil
        imageUrl = (try? c.decodeIfPresent(String.self, forKey: .imageUrl)) ?? nil
        publishedAt = (try? c.decodeIfPresent(Date.self, forKey: .publishedAt)) ?? nil
        body = (try? c.decodeIfPresent(String.self, forKey: .body)) ?? ""
        url = (try? c.decodeIfPresent(String.self, forKey: .url)) ?? nil
        level = ((try? c.decodeIfPresent(CEFRLevel.self, forKey: .level)) ?? nil) ?? .B1
        isLevelEstimated = ((try? c.decodeIfPresent(Bool.self, forKey: .isLevelEstimated)) ?? nil) ?? false
        isExcerpt = ((try? c.decodeIfPresent(Bool.self, forKey: .isExcerpt)) ?? nil) ?? false
    }
}

/// A cached video (the card's own fields, clip window included).
nonisolated struct CachedFeedVideo: Codable, Hashable, Sendable {
    var videoId: String
    var durationSeconds: Int
    var clipStart: Double?
    var clipEnd: Double?
    var isShort: Bool
    var thumbnailUrl: String
    var isTargetLanguageAudio: Bool
    var requiresTargetTranscript: Bool

    init(_ video: FeedVideo) {
        videoId = video.videoId
        durationSeconds = video.durationSeconds
        clipStart = video.clipStart
        clipEnd = video.clipEnd
        isShort = video.isShort
        thumbnailUrl = video.thumbnailUrl
        isTargetLanguageAudio = video.isTargetLanguageAudio
        requiresTargetTranscript = video.requiresTargetTranscript
    }

    var video: FeedVideo {
        FeedVideo(videoId: videoId, durationSeconds: durationSeconds, clipStart: clipStart, clipEnd: clipEnd,
                  isShort: isShort, thumbnailUrl: thumbnailUrl, isTargetLanguageAudio: isTargetLanguageAudio,
                  requiresTargetTranscript: requiresTargetTranscript)
    }
}

/// One cached content card.
nonisolated struct CachedFeedCard: Codable, Hashable, Sendable {
    var id: String
    var kind: FeedKind
    var topic: FeedTopic
    var level: CEFRLevel?
    var title: String
    var creator: String
    var platform: FeedPlatform
    var url: String?
    var publishedAt: Date?
    var video: CachedFeedVideo?
    var article: CachedFeedArticle?

    /// A content card's cache entry; nil for every other kind.
    init?(item: FeedItem) {
        guard item.kind.isContent else { return nil }
        id = item.id
        kind = item.kind
        topic = item.topic
        level = item.level
        title = item.title
        creator = item.source.creator
        platform = item.source.platform
        url = item.source.url
        publishedAt = item.publishedAt
        video = item.video.map { CachedFeedVideo($0) }
        article = item.article.map { CachedFeedArticle($0) }
    }

    /// The card again; nil when the entry is not a well-formed content card
    /// (a video card with no valid video, a news card with no article).
    var item: FeedItem? {
        guard kind.isContent else { return nil }
        if kind.isVideo {
            guard let video, YouTubeVideoID.isValid(video.videoId), video.durationSeconds > 0,
                  video.isShort == (kind == .short) else { return nil }
        }
        if kind == .news, article == nil { return nil }
        return FeedItem(id: id, kind: kind, topic: topic, level: level, title: title,
                        source: FeedSource(creator: creator, platform: platform, url: url),
                        publishedAt: publishedAt, video: video?.video, article: article?.article)
    }
}

/// The cached page.
nonisolated struct FeedCacheSnapshot: Codable, Hashable, Sendable {
    var savedAt: Date
    /// `FeedLanguage.code` the page was ranked for.
    var languageCode: String
    var cards: [CachedFeedCard]

    private enum CodingKeys: String, CodingKey { case savedAt, languageCode, cards }

    init(savedAt: Date, languageCode: String, cards: [CachedFeedCard]) {
        self.savedAt = savedAt
        self.languageCode = languageCode
        self.cards = cards
    }

    /// Tolerant: a card that does not decode is dropped, not the whole page.
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        savedAt = try c.decode(Date.self, forKey: .savedAt)
        languageCode = ((try? c.decodeIfPresent(String.self, forKey: .languageCode)) ?? nil) ?? ""
        let raw = (try? c.decodeIfPresent([FailableCard].self, forKey: .cards)) ?? nil
        cards = (raw ?? []).compactMap { $0.card }
    }

    private struct FailableCard: Decodable {
        let card: CachedFeedCard?
        init(from decoder: Decoder) throws { card = try? CachedFeedCard(from: decoder) }
    }
}

// MARK: - Rules (pure)

nonisolated enum FeedCacheRules {
    /// The page to keep: the content cards from the one on screen onward, in
    /// feed order, at most `Tuning.feedCacheMaxCards`.
    static func snapshot(items: [FeedItem], from index: Int, language: FeedLanguage, now: Date) -> FeedCacheSnapshot {
        let start = min(max(0, index), items.count)
        let cards = items[start...].compactMap { CachedFeedCard(item: $0) }
        return FeedCacheSnapshot(savedAt: now, languageCode: language.code,
                                 cards: Array(cards.prefix(max(0, Tuning.feedCacheMaxCards))))
    }

    /// The cached cards still worth showing: same language, younger than
    /// `Tuning.feedCacheMaxAgeHours` (and not from the future), well formed.
    static func items(from snapshot: FeedCacheSnapshot, language: FeedLanguage, now: Date) -> [FeedItem] {
        guard snapshot.languageCode == language.code else { return [] }
        let age = now.timeIntervalSince(snapshot.savedAt)
        guard age >= 0, age <= Tuning.feedCacheMaxAgeHours * 3600 else { return [] }
        var seen = Set<String>()
        return snapshot.cards.compactMap { $0.item }.filter { seen.insert($0.id).inserted }
    }
}

// MARK: - Store

/// Reads and writes the cached page in one `UserDefaults` domain; a nil domain
/// (an in-memory store, previews, tests) caches nothing.
struct FeedCache {
    /// The defaults key of the cached page.
    nonisolated static let defaultsKey = "ff.feedCache.v1"

    let defaults: UserDefaults?

    /// The cards to show at launch (empty when there is no usable cache).
    func load(language: FeedLanguage, now: Date = Date()) -> [FeedItem] {
        guard let defaults, let data = defaults.data(forKey: Self.defaultsKey),
              let snapshot = try? JSONDecoder().decode(FeedCacheSnapshot.self, from: data) else { return [] }
        return FeedCacheRules.items(from: snapshot, language: language, now: now)
    }

    /// Keep the content cards from `index` onward; an empty page clears the cache.
    func save(_ items: [FeedItem], from index: Int, language: FeedLanguage, now: Date = Date()) {
        guard let defaults else { return }
        let snapshot = FeedCacheRules.snapshot(items: items, from: index, language: language, now: now)
        guard !snapshot.cards.isEmpty, let data = try? JSONEncoder().encode(snapshot) else {
            defaults.removeObject(forKey: Self.defaultsKey)
            return
        }
        defaults.set(data, forKey: Self.defaultsKey)
    }

    func clear() {
        defaults?.removeObject(forKey: Self.defaultsKey)
    }
}
