//
//  FeedCache.swift
//  Okiri
//
//  Speed (pass 2): the last ranked page of the For You feed, kept on the device
//  so the next launch shows cards at once while a fresh page loads behind them.
//
//  Only content cards (Shorts, clips, news) are kept: the Today card, quick
//  checks, micro lessons and progress cards are rebuilt from the store every
//  launch, so nothing personal is cached. The page is a small Codable blob in
//  the store's own `UserDefaults` domain, beside the feed taste
//  (`AppStore.feedCache`), capped at `Tuning.feedCacheMaxCards`, partitioned by
//  learner and target, ignored after `Tuning.feedCacheMaxAgeHours`,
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

/// FE-8: a pool card's v2 fields. Every field decodes on its own and a bad one is
/// dropped, so a blob from another build never costs the card.
nonisolated struct CachedFeedV2: Codable, Hashable, Sendable {
    var topics: [FeedTopicWeight] = []
    var lex: FeedLexProfile? = nil
    var priors: FeedItemPriors? = nil
    var origin: FeedOrigin? = nil
    var levelIsEstimate: Bool = false
    var starterBand: CEFRLevel? = nil
    var sensitive: Bool = false
    var channelId: String? = nil
    var learnerFriendly: Bool = false
    var newsCredit: FeedNewsCredit? = nil
    var isMusicTagged: Bool = false
    var groupKey: String? = nil
    /// Task #35: the official Okiri account's credit (the "By Okiri" badge survives a relaunch).
    var official: FeedOfficialCredit? = nil
    /// Wave 5: the headline sandwich's fields (the first card after a relaunch keeps them).
    var nativeHeadline: String? = nil
    var targetLine: String? = nil

    /// The card's v2 fields; nil for a card that has none (direct path, curated).
    init?(item: FeedItem) {
        let empty = item.topics.isEmpty && item.lex == nil && item.priors == nil && item.origin == nil
            && !item.levelIsEstimate && item.starterBand == nil && !item.sensitive && item.channelId == nil
            && !item.learnerFriendly && item.newsCredit == nil && !item.isMusicTagged && item.source.groupKey == nil
            && item.official == nil && item.nativeHeadline == nil && item.targetLine == nil
        guard !empty else { return nil }
        topics = item.topics
        lex = item.lex
        priors = item.priors
        origin = item.origin
        levelIsEstimate = item.levelIsEstimate
        starterBand = item.starterBand
        sensitive = item.sensitive
        channelId = item.channelId
        learnerFriendly = item.learnerFriendly
        newsCredit = item.newsCredit
        isMusicTagged = item.isMusicTagged
        groupKey = item.source.groupKey
        official = item.official
        nativeHeadline = item.nativeHeadline
        targetLine = item.targetLine
    }

    /// Writes the fields onto a restored card (a summary's article gets its credits back;
    /// `groupKey` goes into the card's source where it is built).
    func apply(to item: inout FeedItem) {
        item.topics = topics
        item.lex = lex.flatMap { $0.isWellFormed ? $0 : nil }
        item.priors = priors
        item.origin = origin
        item.levelIsEstimate = levelIsEstimate
        item.starterBand = starterBand
        item.sensitive = sensitive
        item.channelId = channelId
        item.learnerFriendly = learnerFriendly
        item.newsCredit = newsCredit
        item.isMusicTagged = isMusicTagged
        item.official = official
        item.nativeHeadline = nativeHeadline
        item.targetLine = targetLine
        if let credit = newsCredit, var article = item.article {
            article.okiriSummaryOutlet = credit.outletName
            article.imageCredit = credit.imageCreditLine
            item.article = article
        }
    }

    private enum CodingKeys: String, CodingKey {
        case topics, lex, priors, origin, levelIsEstimate, starterBand, sensitive, channelId, learnerFriendly
        case newsCredit, isMusicTagged, groupKey, official
        case nativeHeadline, targetLine
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        topics = ((try? c.decodeIfPresent([FeedTopicWeight].self, forKey: .topics)) ?? nil) ?? []
        lex = (try? c.decodeIfPresent(FeedLexProfile.self, forKey: .lex)) ?? nil
        priors = (try? c.decodeIfPresent(FeedItemPriors.self, forKey: .priors)) ?? nil
        origin = (try? c.decodeIfPresent(FeedOrigin.self, forKey: .origin)) ?? nil
        levelIsEstimate = ((try? c.decodeIfPresent(Bool.self, forKey: .levelIsEstimate)) ?? nil) ?? false
        starterBand = (try? c.decodeIfPresent(CEFRLevel.self, forKey: .starterBand)) ?? nil
        sensitive = ((try? c.decodeIfPresent(Bool.self, forKey: .sensitive)) ?? nil) ?? false
        channelId = (try? c.decodeIfPresent(String.self, forKey: .channelId)) ?? nil
        learnerFriendly = ((try? c.decodeIfPresent(Bool.self, forKey: .learnerFriendly)) ?? nil) ?? false
        newsCredit = (try? c.decodeIfPresent(FeedNewsCredit.self, forKey: .newsCredit)) ?? nil
        isMusicTagged = ((try? c.decodeIfPresent(Bool.self, forKey: .isMusicTagged)) ?? nil) ?? false
        groupKey = (try? c.decodeIfPresent(String.self, forKey: .groupKey)) ?? nil
        official = (try? c.decodeIfPresent(FeedOfficialCredit.self, forKey: .official)) ?? nil
        nativeHeadline = (try? c.decodeIfPresent(String.self, forKey: .nativeHeadline)) ?? nil
        targetLine = (try? c.decodeIfPresent(String.self, forKey: .targetLine)) ?? nil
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
    /// FE-8: the pool card's v2 fields (nil off the pool).
    var v2: CachedFeedV2? = nil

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
        v2 = CachedFeedV2(item: item)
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
        var item = FeedItem(id: id, kind: kind, topic: topic, level: level, title: title,
                            source: FeedSource(creator: creator, platform: platform, url: url, groupKey: v2?.groupKey),
                            publishedAt: publishedAt, video: video?.video, article: article?.article)
        v2?.apply(to: &item)
        return item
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

/// Reads and writes scoped pages in one `UserDefaults` domain; a nil domain
/// (an in-memory store, previews, tests) caches nothing.
struct FeedCache {
    /// The defaults key of the cached page.
    nonisolated static let defaultsKey = "ff.feedCache.v1"

    let defaults: UserDefaults?

    private struct ScopedPages: Codable {
        var byOwner: [String: [String: FeedCacheSnapshot]] = [:]
    }

    private func pages(in defaults: UserDefaults) -> ScopedPages {
        guard let data = defaults.data(forKey: Self.defaultsKey),
              let pages = try? JSONDecoder().decode(ScopedPages.self, from: data) else { return ScopedPages() }
        return pages
    }

    /// The cards to show at launch (empty when there is no usable cache for this scope).
    func load(language: FeedLanguage, ownerID: String? = nil, now: Date = Date()) -> [FeedItem] {
        guard let defaults, let ownerID,
              let snapshot = pages(in: defaults).byOwner[ownerID]?[language.code] else { return [] }
        return FeedCacheRules.items(from: snapshot, language: language, now: now)
    }

    /// Keep the cards from `index` onward. An empty page removes only this scope's entry.
    func save(_ items: [FeedItem], from index: Int, language: FeedLanguage, ownerID: String, now: Date = Date()) {
        guard let defaults else { return }
        var pages = pages(in: defaults)
        var ownerPages = pages.byOwner[ownerID] ?? [:]
        let snapshot = FeedCacheRules.snapshot(items: items, from: index, language: language, now: now)
        ownerPages[language.code] = snapshot.cards.isEmpty ? nil : snapshot
        pages.byOwner[ownerID] = ownerPages.isEmpty ? nil : ownerPages
        if pages.byOwner.isEmpty {
            clear()
        } else if let data = try? JSONEncoder().encode(pages) {
            defaults.set(data, forKey: Self.defaultsKey)
        }
    }

    func clear() {
        defaults?.removeObject(forKey: Self.defaultsKey)
    }
}
