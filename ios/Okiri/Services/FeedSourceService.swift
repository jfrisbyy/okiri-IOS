//
//  FeedSourceService.swift
//  Okiri
//
//  Fetches For You candidates: YouTube Shorts and long videos (clip sources),
//  and news. YouTube is cheap first: one `videos.list chart=mostPopular` per
//  chart category (1 quota unit each) on every page, and only a session-capped
//  number of `search.list videoDuration=short` calls (100 units each) for
//  Shorts. The free tier is about 10,000 units a day across every user, so the
//  cap matters; a shared backend clip pool is the scale-up path.
//
//  Mapping rules (pure, tested from fixture JSON):
//   • a Short is an embeddable video of 1…`Tuning.feedShortMaxSeconds` whose
//     metadata says its audio is in the feed language;
//   • a clip source is an embeddable video of at least
//     `Tuning.feedClipSourceMinSeconds`. Target-language audio plays as is; any
//     other is allowed only as a clip, flagged `requiresTargetTranscript`, and
//     `FeedModel.prepareClip` drops it unless the transcript service yields
//     captions in the feed language;
//   • everything in between, live streams (no duration) and non-embeddable
//     videos are skipped.
//  With no key the curated fallbacks answer (`WatchCatalog.curated`,
//  `NewsService.curated`), so the feed is never empty. Every parameter comes
//  from a `FeedLanguage`. FE-14: NewsAPI is retired, so this path carries the
//  app-written sample stories only in a build with no backend; live news comes
//  from the pool alone.
//

import Foundation

/// What one source fetch asks for.
nonisolated struct FeedSourceRequest: Hashable, Sendable {
    var language: FeedLanguage
    /// 0 for the first load; later pages follow `chartTokens`.
    var page: Int
    /// Next-page token per chart key (`FeedSourceService.chartKey`); empty on page 0.
    var chartTokens: [String: String] = [:]
    /// Shorts searches this fetch may spend (the model enforces the session cap).
    var shortsSearches: Int = 0
    /// Which of `language.shortsQueries` to search next (rotates across fetches).
    var shortsQueryOffset: Int = 0
    /// FE-8: the v2 pool request for this fetch; nil = the direct path only.
    var pool: FeedV2Request? = nil
    /// Selected source discriminators. Nil preserves the unrestricted direct source.
    var kinds: Set<FeedKind>? = nil

    func includes(_ kind: FeedKind) -> Bool { kinds?.contains(kind) ?? true }
    var poolScope: PoolFeedScope? = nil
    var poolEligibility: PoolFeedEligibility? = nil
}

/// What one source fetch found.
nonisolated struct FeedSourceBatch: Sendable {
    var items: [FeedItem] = []
    /// Next-page token per chart key, for the following page (only charts that have one).
    var chartTokens: [String: String] = [:]
    /// Shorts searches actually spent.
    var shortsSearchesUsed: Int = 0
    /// Why live videos are missing (every chart failed), nil when any answered.
    var videoFailure: MediaServiceFailure? = nil
    /// Why live news is missing (the curated stories answered instead).
    var newsFailure: NewsFailure? = nil
    /// FE-8: set when the shared pool answered (its page info); nil on the direct path.
    var pool: PoolPageInfo? = nil
    /// FE-8: why the pool did not answer when the fallback did; nil when it did answer
    /// or was not asked by a stub.
    var poolFailure: PoolFetchFailure? = nil
    /// The language used to validate and compose a live or curated fallback page.
    var fallbackLanguageCode: String? = nil

    /// True when a curated fallback stands in for a live source.
    var isFallback: Bool { videoFailure != nil || newsFailure != nil }
}

/// The feed's injectable sources. `live` talks to the real services; tests pass
/// stubs so nothing touches the network.
nonisolated struct FeedSources: Sendable {
    var fetch: @Sendable (FeedSourceRequest) async -> FeedSourceBatch
    var transcript: @Sendable (String) async -> TranscriptResult
    /// Wave 5 (reverse videos): a reverse card's checked AI subtitles (video id, target language, variant);
    /// empty when none are ready. Defaults to none (tests and builds without a project).
    var reverseSubtitles: @Sendable (String, String, String) async -> [TranscriptSegment]
    /// Wave 5 (privacy package, multi-language captions): a video's captions in the feed's target language. The
    /// feed calls this; it defaults to `transcript` (stubs answer the same lines whatever the language).
    var captions: @Sendable (String, TargetLanguageConfig) async -> TranscriptResult

    init(fetch: @escaping @Sendable (FeedSourceRequest) async -> FeedSourceBatch,
         transcript: @escaping @Sendable (String) async -> TranscriptResult,
         reverseSubtitles: @escaping @Sendable (String, String, String) async -> [TranscriptSegment] = { _, _, _ in [] },
         captions: (@Sendable (String, TargetLanguageConfig) async -> TranscriptResult)? = nil) {
        self.fetch = fetch
        self.transcript = transcript
        self.reverseSubtitles = reverseSubtitles
        self.captions = captions ?? { videoId, _ in await transcript(videoId) }
    }

    /// FE-8: the shared pool first, then the direct path (or the curated stand-ins)
    /// as the safe fallback (`PoolFeedService.poolFirst`).
    static let live = FeedSources(
        fetch: PoolFeedService.live,
        transcript: { videoId in await TranscriptService.fetch(videoId: videoId, language: .default) },
        reverseSubtitles: { videoId, lang, variant in await ReverseSubtitles.fetch(videoId: videoId, lang: lang, variant: variant) },
        captions: { videoId, language in await TranscriptService.fetch(videoId: videoId, language: language) }
    )
}

nonisolated enum FeedSourceService {
    /// Dictionary key for a chart (nil category = the general chart).
    static func chartKey(_ categoryId: String?) -> String { categoryId ?? "all" }

    /// One page of candidates: charts (and their next pages), the allowed Shorts
    /// searches, and the page's news category — all at once.
    static func fetch(_ request: FeedSourceRequest) async -> FeedSourceBatch {
        let language = request.language
        guard YouTubeService.hasKey else {
            return await fallbackBatch(request)
        }
        let allowsVideo = request.includes(.short) || request.includes(.clip)
        let charts: [String?] = !allowsVideo ? [] : request.page == 0
            ? language.chartCategoryIds
            : language.chartCategoryIds.filter { request.chartTokens[chartKey($0)] != nil }
        let queries = request.includes(.short)
            ? shortsQueries(language: language, offset: request.shortsQueryOffset, count: request.shortsSearches)
            : []
        // FE-14: NewsAPI is retired; a configured build gets news from the pool only.
        let newsCategory = NewsService.feedMayUseSamples && request.includes(.news)
            ? newsCategory(language: language, page: request.page) : nil

        enum Part: Sendable {
            case chart(String, String?, Result<YTPage, MediaServiceFailure>)
            case search(Result<[YTVideo], MediaServiceFailure>)
            case news(NewsFeedResult)
        }
        let parts: [Part] = await withTaskGroup(of: Part.self) { group in
            for categoryId in charts {
                let key = chartKey(categoryId)
                let token = request.page == 0 ? nil : request.chartTokens[key]
                group.addTask {
                    let result = await YouTubeService.chart(categoryId: categoryId, regionCode: language.regionCode,
                                                            maxResults: Tuning.feedChartPageSize, pageToken: token)
                    return .chart(key, categoryId, result)
                }
            }
            for query in queries {
                group.addTask {
                    .search(await YouTubeService.searchVideos(query: query, videoDuration: "short",
                                                              regionCode: language.regionCode,
                                                              relevanceLanguage: language.relevanceLanguage,
                                                              maxResults: Tuning.feedShortsSearchPageSize))
                }
            }
            if let newsCategory {
                group.addTask { .news(await NewsService.fetch(category: newsCategory, language: language)) }
            }
            var collected: [Part] = []
            for await part in group { collected.append(part) }
            return collected
        }

        var batch = FeedSourceBatch()
        batch.fallbackLanguageCode = language.code
        batch.shortsSearchesUsed = queries.count
        var chartFailures: [MediaServiceFailure] = []
        var anyChartAnswered = false
        var videoItems: [FeedItem] = []
        var newsItems: [FeedItem] = []
        for part in parts {
            switch part {
            case .chart(let key, let categoryId, .success(let page)):
                anyChartAnswered = true
                if let next = page.nextPageToken { batch.chartTokens[key] = next }
                videoItems += items(from: page.videos, language: language, fallbackTopic: FeedTopic(youTubeCategoryId: categoryId))
            case .chart(_, _, .failure(let failure)):
                chartFailures.append(failure)
            case .search(.success(let videos)):
                videoItems += items(from: videos, language: language, fallbackTopic: nil)
            case .search(.failure):
                break
            case .news(let result):
                newsItems = items(from: result.articles)
                batch.newsFailure = result.failure
            }
        }
        if !charts.isEmpty && !anyChartAnswered {
            batch.videoFailure = chartFailures.contains(.offline) ? .offline : (chartFailures.first ?? .serviceError)
            if request.page == 0 { videoItems += curatedVideoItems(language: language) }
        }
        batch.items = deduplicated((videoItems + newsItems).filter { request.includes($0.kind) })
        return batch
    }

    /// FE-8: the curated stand-ins alone (the pool failed and the direct path is off).
    static func curatedBatch(_ request: FeedSourceRequest) async -> FeedSourceBatch {
        await fallbackBatch(request)
    }

    /// No YouTube key: the curated videos (page 0 only) and the news service,
    /// which answers with its own curated stories when it has no key either.
    private static func fallbackBatch(_ request: FeedSourceRequest) async -> FeedSourceBatch {
        var batch = FeedSourceBatch()
        batch.fallbackLanguageCode = request.language.code
        let allowsVideo = request.includes(.short) || request.includes(.clip)
        if allowsVideo { batch.videoFailure = .noKey }
        var all: [FeedItem] = allowsVideo && request.page == 0 ? curatedVideoItems(language: request.language) : []
        if NewsService.feedMayUseSamples, request.includes(.news),
           let category = newsCategory(language: request.language, page: request.page) {
            let result = await NewsService.fetch(category: category, language: request.language)
            all += items(from: result.articles)
            batch.newsFailure = result.failure
        }
        batch.items = deduplicated(all.filter { request.includes($0.kind) })
        return batch
    }

    // MARK: - Planning (pure)

    /// `count` queries from the language's list, starting at `offset`, wrapping.
    static func shortsQueries(language: FeedLanguage, offset: Int, count: Int) -> [String] {
        let all = language.shortsQueries
        guard !all.isEmpty, count > 0 else { return [] }
        return (0..<min(count, all.count)).map { all[(max(0, offset) + $0) % all.count] }
    }

    /// The news category for a page: the language's list in order, wrapping.
    static func newsCategory(language: FeedLanguage, page: Int) -> NewsCategory? {
        let all = language.newsCategories
        guard !all.isEmpty else { return nil }
        return all[max(0, page) % all.count]
    }

    // MARK: - Mapping (pure)

    /// Feed cards for videos, in order, skipping the ones no rule admits.
    static func items(from videos: [YTVideo], language: FeedLanguage, fallbackTopic: FeedTopic?) -> [FeedItem] {
        videos.compactMap { item(from: $0, language: language, fallbackTopic: fallbackTopic) }
    }

    /// One video's card, or nil when it is neither a Short nor a clip source.
    static func item(from video: YTVideo, language: FeedLanguage, fallbackTopic: FeedTopic?) -> FeedItem? {
        guard YouTubeVideoID.isValid(video.videoId), video.isEmbeddable != false else { return nil }
        let duration = video.durationSeconds
        guard duration > 0 else { return nil }
        let targetAudio = language.isAudio(of: video)
        let kind: FeedKind
        if duration <= Tuning.feedShortMaxSeconds {
            guard targetAudio else { return nil }
            kind = .short
        } else if duration >= Tuning.feedClipSourceMinSeconds {
            kind = .clip
        } else {
            return nil
        }
        let topic = FeedTopic(youTubeCategoryId: video.categoryId) ?? fallbackTopic ?? .entertainment
        var item = FeedItem(
            id: "yt:\(video.videoId)",
            kind: kind,
            topic: topic,
            level: nil,
            title: video.title,
            source: FeedSource(creator: video.channel, platform: .youtube, url: YouTubeVideoID.watchURL(video.videoId)?.absoluteString),
            publishedAt: video.publishedAt,
            video: FeedVideo(
                videoId: video.videoId,
                durationSeconds: duration,
                isShort: kind == .short,
                thumbnailUrl: video.thumbnailUrl,
                isTargetLanguageAudio: targetAudio,
                requiresTargetTranscript: kind == .clip && !targetAudio
            )
        )
        item.channelId = video.channelId
        return item
    }

    /// Feed cards for news articles.
    static func items(from articles: [NewsArticle]) -> [FeedItem] {
        articles.map { article in
            FeedItem(
                id: "news:\(article.id)",
                kind: .news,
                topic: article.category.map { FeedTopic(newsCategory: $0) } ?? .news,
                level: article.level,
                title: article.title,
                source: FeedSource(creator: article.source, platform: .news, url: article.url),
                publishedAt: article.publishedAt,
                article: article
            )
        }
    }

    /// The curated videos of every chart category, as cards (empty until the
    /// curated list is verified — see `WatchCatalog.curatedEntries`).
    static func curatedVideoItems(language: FeedLanguage) -> [FeedItem] {
        language.chartCategoryIds.compactMap { $0 }.flatMap { categoryId in
            items(from: WatchCatalog.curated(for: categoryId), language: language,
                  fallbackTopic: FeedTopic(youTubeCategoryId: categoryId))
        }
    }

    /// First occurrence of each id wins.
    static func deduplicated(_ items: [FeedItem]) -> [FeedItem] {
        var seen = Set<String>()
        return items.filter { seen.insert($0.id).inserted }
    }
}
