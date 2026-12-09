//
//  YouTubeService.swift
//  Okiri
//
//  Live French YouTube data via the YouTube Data API v3, called through the
//  `youtube-proxy` Edge Function (the key stays on the server; none ships in the
//  app). Every call answers with a typed result the Watch screen renders
//  honestly: live videos, or — for the trending feed only — the curated
//  catalogue together with the reason live results are missing (no key,
//  offline, service error). A search never substitutes curated content, and
//  every request is bounded by `Tuning.videoFeedTimeout` (E19 / E26).
//

import Foundation

nonisolated enum YouTubeService {
    static var categories: [YTCategory] { WatchCatalog.categories }
    static var suggestedSearches: [(query: String, label: String)] { WatchCatalog.suggestedSearches }

    /// Live YouTube needs the key proxy (the Data API key lives on the server).
    static var hasKey: Bool { ProxyClient.isAvailable }

    /// Trending videos in France for a category. Falls back to the curated list
    /// (possibly empty) with the reason, never silently. A successful answer
    /// with no videos is `.live([])` — the service worked, the category is
    /// empty — not an error to retry (EM-6).
    static func trending(categoryId: String) async -> VideoFeedResult {
        guard hasKey else { return .curated(WatchCatalog.curated(for: categoryId), reason: .noKey) }
        guard let url = url(path: "videos", items: [
            URLQueryItem(name: "part", value: "snippet,contentDetails,statistics"),
            URLQueryItem(name: "chart", value: "mostPopular"),
            URLQueryItem(name: "regionCode", value: "FR"),
            URLQueryItem(name: "maxResults", value: String(Tuning.trendingFeedPageSize)),
            URLQueryItem(name: "videoCategoryId", value: categoryId),
        ]) else {
            return .curated(WatchCatalog.curated(for: categoryId), reason: .serviceError)
        }
        switch await list(url) {
        case .success(let videos):
            return .live(videos)
        case .failure(let failure):
            return .curated(WatchCatalog.curated(for: categoryId), reason: failure)
        }
    }

    /// Search French-language videos. An empty result list is a real answer.
    static func search(_ query: String) async -> VideoSearchResult {
        guard hasKey else { return .unavailable(.noKey) }
        guard let url = url(path: "search", items: [
            URLQueryItem(name: "part", value: "snippet"),
            URLQueryItem(name: "q", value: query),
            URLQueryItem(name: "type", value: "video"),
            URLQueryItem(name: "maxResults", value: String(Tuning.videoSearchPageSize)),
            URLQueryItem(name: "relevanceLanguage", value: "fr"),
            URLQueryItem(name: "regionCode", value: "FR"),
            URLQueryItem(name: "safeSearch", value: safeSearch),
        ]) else { return .unavailable(.serviceError) }
        guard let request = await makeRequest(url) else { return .unavailable(.noKey) }
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            if let failure = statusFailure(response) { return .unavailable(failure) }
            let decoded = try JSONDecoder().decode(YTSearchResponse.self, from: data)
            let ids = decoded.items.compactMap { $0.id.videoId }
            guard !ids.isEmpty else { return .results([]) }
            switch await details(for: ids) {
            case .success(let videos): return .results(videos)
            case .failure(let failure): return .unavailable(failure)
            }
        } catch {
            return .unavailable(MediaServiceFailure.classify(error))
        }
    }

    /// Browsing the approved pool does not spend a guest's live-search allowance.
    static func catalogue(language: String, level: CEFRLevel) async -> VideoFeedResult {
        let query = [URLQueryItem(name: "language", value: language), URLQueryItem(name: "level", value: level.rawValue),
                     URLQueryItem(name: "kinds", value: "short,clip"), URLQueryItem(name: "limit", value: "30")]
        guard let request = SmartSearchRequests.get(function: "feed", query: query, anonKey: OkiriBackend.key,
                                                     sessionToken: nil, installId: "", timeout: Tuning.videoFeedTimeout)
        else { return .curated([], reason: .serviceError) }
        switch await catalogueVideos(request) {
        case .success(let videos): return .live(videos)
        case .failure(let error): return .curated([], reason: error)
        }
    }

    static func catalogueSearch(_ query: String, language: String, install: String) async -> VideoSearchResult {
        let body = SmartSearchRequests.videoBody(query: query, languageCode: language, installId: install)
        guard let request = SmartSearchRequests.post(function: "search", body: body, anonKey: OkiriBackend.key,
                                                      sessionToken: await SupabaseManager.accessToken(), installId: install,
                                                      timeout: Tuning.videoFeedTimeout) else { return .unavailable(.serviceError) }
        switch await catalogueVideos(request) {
        case .success(let videos): return .results(videos)
        case .failure(let error): return .unavailable(error)
        }
    }

    private static func catalogueVideos(_ request: URLRequest) async -> Result<[YTVideo], MediaServiceFailure> {
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            if let error = statusFailure(response) { return .failure(error) }
            let wire = try JSONDecoder().decode(SmartSearchVideoWire.self, from: data)
            let videos: [YTVideo] = wire.items.compactMap { item in
                guard let video = item.video, YouTubeVideoID.isValid(video.videoId), video.requiresTargetTranscript != true,
                      let title = item.title, !title.isEmpty else { return nil }
                return YTVideo(videoId: video.videoId, title: title, channel: item.source?.creator ?? "",
                               thumbnailUrl: video.thumbnailUrl ?? YouTubeVideoID.thumbnail(video.videoId),
                               durationSeconds: video.durationSeconds ?? 0, views: 0)
            }
            if videos.isEmpty, let status = wire.live?.status,
               ["no_key", "error", "daily_cap", "quota"].contains(status) { return .failure(.serviceError) }
            return .success(videos)
        } catch {
            return .failure(MediaServiceFailure.classify(error))
        }
    }

    // MARK: - Safe content (pass 2)

    /// The `safeSearch` level every search asks for (`Tuning.feedSafeSearch`:
    /// "strict" or "moderate"; anything else reads as strict).
    static var safeSearch: String {
        let level = Tuning.feedSafeSearch.trimmingCharacters(in: .whitespaces).lowercased()
        return level == "moderate" ? "moderate" : "strict"
    }

    /// YouTube's rating for an age-restricted video (`contentDetails.contentRating.ytRating`).
    static let ageRestrictedRating = "ytAgeRestricted"

    // MARK: - For You feed (cheap first)

    /// Parts the feed asks for: `status` says whether a video may be embedded.
    private static let feedParts = "snippet,contentDetails,statistics,status"

    /// One page of a trending chart (`videos.list chart=mostPopular`, 1 quota
    /// unit). `categoryId` nil asks for the general chart. Unlike `trending`, no
    /// curated substitute: the feed decides its own fallback.
    static func chart(categoryId: String?, regionCode: String, maxResults: Int,
                      pageToken: String? = nil) async -> Result<YTPage, MediaServiceFailure> {
        guard hasKey else { return .failure(.noKey) }
        guard let url = chartURL(categoryId: categoryId, regionCode: regionCode, maxResults: maxResults,
                                 pageToken: pageToken) else { return .failure(.serviceError) }
        guard let request = await makeRequest(url) else { return .failure(.noKey) }
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            if let failure = statusFailure(response) { return .failure(failure) }
            return .success(try decodePage(data))
        } catch {
            return .failure(MediaServiceFailure.classify(error))
        }
    }

    /// `search.list type=video` with the feed's filters (100 quota units), then
    /// `videos.list` for the hits' details (1 unit). `videoDuration` "short" is
    /// YouTube's under-four-minutes bucket.
    static func searchVideos(query: String?, videoDuration: String?, regionCode: String?,
                             relevanceLanguage: String?, maxResults: Int) async -> Result<[YTVideo], MediaServiceFailure> {
        guard hasKey else { return .failure(.noKey) }
        guard let url = searchURL(query: query, videoDuration: videoDuration, regionCode: regionCode,
                                  relevanceLanguage: relevanceLanguage, maxResults: maxResults)
        else { return .failure(.serviceError) }
        guard let request = await makeRequest(url) else { return .failure(.noKey) }
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            if let failure = statusFailure(response) { return .failure(failure) }
            let ids = try decodeSearchIds(data)
            guard !ids.isEmpty else { return .success([]) }
            guard let detailsURL = detailsURL(ids: ids) else { return .failure(.serviceError) }
            return await list(detailsURL)
        } catch {
            return .failure(MediaServiceFailure.classify(error))
        }
    }

    /// The chart request URL (pure, for tests).
    static func chartURL(categoryId: String?, regionCode: String, maxResults: Int,
                         pageToken: String?) -> URL? {
        var items = [
            URLQueryItem(name: "part", value: feedParts),
            URLQueryItem(name: "chart", value: "mostPopular"),
            URLQueryItem(name: "regionCode", value: regionCode),
            URLQueryItem(name: "maxResults", value: String(maxResults)),
        ]
        if let categoryId, !categoryId.isEmpty { items.append(URLQueryItem(name: "videoCategoryId", value: categoryId)) }
        if let pageToken, !pageToken.isEmpty { items.append(URLQueryItem(name: "pageToken", value: pageToken)) }
        return url(path: "videos", items: items)
    }

    /// The search request URL (pure, for tests).
    static func searchURL(query: String?, videoDuration: String?, regionCode: String?,
                          relevanceLanguage: String?, maxResults: Int) -> URL? {
        var items = [
            URLQueryItem(name: "part", value: "snippet"),
            URLQueryItem(name: "type", value: "video"),
            URLQueryItem(name: "maxResults", value: String(maxResults)),
        ]
        if let query, !query.isEmpty { items.append(URLQueryItem(name: "q", value: query)) }
        if let videoDuration, !videoDuration.isEmpty { items.append(URLQueryItem(name: "videoDuration", value: videoDuration)) }
        if let regionCode, !regionCode.isEmpty { items.append(URLQueryItem(name: "regionCode", value: regionCode)) }
        if let relevanceLanguage, !relevanceLanguage.isEmpty {
            items.append(URLQueryItem(name: "relevanceLanguage", value: relevanceLanguage))
        }
        items.append(URLQueryItem(name: "safeSearch", value: safeSearch))
        return url(path: "search", items: items)
    }

    /// The details request URL for a list of ids (pure, for tests).
    static func detailsURL(ids: [String]) -> URL? {
        url(path: "videos", items: [
            URLQueryItem(name: "part", value: feedParts),
            URLQueryItem(name: "id", value: ids.joined(separator: ",")),
        ])
    }

    /// The `youtube-proxy` request URL for a Data API endpoint (`videos` / `search`). The
    /// proxy adds the key and allow-lists the endpoint and its parameters.
    private static func url(path: String, items: [URLQueryItem]) -> URL? {
        ProxyClient.functionURL(Tuning.proxyYouTubeFunction, query: [URLQueryItem(name: "endpoint", value: path)] + items)
    }

    /// Decode a `videos.list` answer: the well-formed videos that are not
    /// age-restricted, and the next page token.
    static func decodePage(_ data: Data) throws -> YTPage {
        let decoded = try JSONDecoder().decode(YTListResponse.self, from: data)
        return YTPage(videos: safeVideos(decoded.items), nextPageToken: decoded.nextPageToken)
    }

    /// The items that become videos: well-formed and not age-restricted. Every
    /// `videos.list` answer the app reads (feed, Watch trending, search details)
    /// goes through here, so an age-restricted video never reaches a screen.
    static func safeVideos(_ items: [YTItem]) -> [YTVideo] {
        items.filter { !$0.isAgeRestricted }.compactMap { $0.toVideo() }
    }

    /// Decode a `search.list` answer into its video ids.
    static func decodeSearchIds(_ data: Data) throws -> [String] {
        try JSONDecoder().decode(YTSearchResponse.self, from: data).items.compactMap { $0.id.videoId }
    }

    // MARK: - Transport

    private static func details(for ids: [String]) async -> Result<[YTVideo], MediaServiceFailure> {
        guard !ids.isEmpty else { return .success([]) }
        let idStr = ids.joined(separator: ",")
        guard let url = url(path: "videos", items: [
            URLQueryItem(name: "part", value: "snippet,contentDetails,statistics"),
            URLQueryItem(name: "id", value: idStr),
        ]) else {
            return .failure(.serviceError)
        }
        return await list(url)
    }

    private static func list(_ url: URL) async -> Result<[YTVideo], MediaServiceFailure> {
        guard let request = await makeRequest(url) else { return .failure(.noKey) }
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            if let failure = statusFailure(response) { return .failure(failure) }
            let decoded = try JSONDecoder().decode(YTListResponse.self, from: data)
            return .success(safeVideos(decoded.items))
        } catch {
            return .failure(MediaServiceFailure.classify(error))
        }
    }

    /// The proxy request with the learner's session attached; nil when signed out.
    private static func makeRequest(_ url: URL) async -> URLRequest? {
        var request = URLRequest(url: url)
        request.timeoutInterval = Tuning.videoFeedTimeout
        return await ProxyClient.authorized(request)
    }

    private static func statusFailure(_ response: URLResponse) -> MediaServiceFailure? {
        guard let http = response as? HTTPURLResponse else { return .serviceError }
        return MediaServiceFailure.classify(statusCode: http.statusCode)
    }

    static func thumb(_ id: String) -> String { YouTubeVideoID.thumbnail(id) }

    static func watchURL(_ id: String) -> URL? { YouTubeVideoID.watchURL(id) }
}

// MARK: - Decoding

nonisolated struct YTListResponse: Decodable {
    let items: [YTItem]
    let nextPageToken: String?
}

/// One page of videos and the token for the next (nil on the last page).
nonisolated struct YTPage: Equatable, Sendable {
    let videos: [YTVideo]
    let nextPageToken: String?
}

/// YouTube's ISO-8601 timestamps ("2026-12-01T09:30:00Z", fractions optional).
nonisolated enum YouTubeDate {
    static func parse(_ raw: String?) -> Date? {
        guard let raw, !raw.isEmpty else { return nil }
        let plain = ISO8601DateFormatter()
        if let date = plain.date(from: raw) { return date }
        let fractional = ISO8601DateFormatter()
        fractional.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return fractional.date(from: raw)
    }
}
nonisolated struct YTSearchResponse: Decodable {
    let items: [YTSearchItem]
}
nonisolated struct YTSearchItem: Decodable {
    struct ID: Decodable { let videoId: String? }
    let id: ID
}
nonisolated struct YTItem: Decodable {
    struct Snippet: Decodable {
        let title: String?
        let channelTitle: String?
        let channelId: String?
        struct Thumb: Decodable { let url: String? }
        struct Thumbs: Decodable { let medium: Thumb?; let `default`: Thumb? }
        let thumbnails: Thumbs?
        let categoryId: String?
        let defaultAudioLanguage: String?
        let defaultLanguage: String?
        let publishedAt: String?
    }
    struct Content: Decodable {
        /// `contentDetails.contentRating`: only YouTube's own rating is read.
        struct Rating: Decodable { let ytRating: String? }
        let duration: String?
        let contentRating: Rating?
    }
    struct Stats: Decodable { let viewCount: String? }
    struct Status: Decodable { let embeddable: Bool? }
    let id: String?
    let snippet: Snippet?
    let contentDetails: Content?
    let statistics: Stats?
    let status: Status?

    /// YouTube rated the video age-restricted (`contentRating.ytRating`).
    var isAgeRestricted: Bool {
        contentDetails?.contentRating?.ytRating == YouTubeService.ageRestrictedRating
    }

    /// A live item becomes a video only when its id is well formed.
    func toVideo() -> YTVideo? {
        guard let id, YouTubeVideoID.isValid(id), let snippet else { return nil }
        let thumb = snippet.thumbnails?.medium?.url ?? snippet.thumbnails?.default?.url ?? YouTubeVideoID.thumbnail(id)
        return YTVideo(
            videoId: id,
            title: snippet.title ?? "Untitled",
            channel: snippet.channelTitle ?? "Unknown channel",
            thumbnailUrl: thumb,
            durationSeconds: YouTubeDuration.seconds(fromISO: contentDetails?.duration),
            views: Int(statistics?.viewCount ?? "0") ?? 0,
            categoryId: snippet.categoryId,
            defaultAudioLanguage: snippet.defaultAudioLanguage,
            defaultLanguage: snippet.defaultLanguage,
            publishedAt: YouTubeDate.parse(snippet.publishedAt),
            isEmbeddable: status?.embeddable,
            channelId: snippet.channelId
        )
    }
}
