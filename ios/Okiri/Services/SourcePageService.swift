//
//  SourcePageService.swift
//  Okiri
//
//  Wave 5, source pages: the `source` function's client. Works SIGNED OUT, like smart
//  search: requests carry the public project key, the learner's session token when there
//  is one, and the install id (`x-okiri-install`), which the server limits per install
//  and per IP. Nothing here sends a user id. View-free; the protocol lets tests and
//  previews stub the network.
//

import Foundation

/// The outcome of a page request.
nonisolated enum SourcePageFetch: Hashable, Sendable {
    case page(SourcePageWire)
    /// The source has no page (a blocked channel, or nothing checked to show).
    case noPage
    /// The next page cannot be loaded using this cursor.
    case invalidCursor
    /// Too many requests from this install for now.
    case limited
    /// Offline, an outage, or an answer this build cannot read.
    case unavailable
}

/// The outcome of a first play (the upload added to the shared pool, or already there).
nonisolated enum SourceFirstPlay: Hashable, Sendable {
    case ready
    /// The server would not add it (it no longer passes the checks): the video is not played.
    case refused
    /// A limit, an outage or no answer in time: the video still plays (captions may come later).
    case unknown

    /// Whether the video may play.
    var mayPlay: Bool { self != .refused }
}

nonisolated protocol SourcePageSources: Sendable {
    func page(_ query: SourcePageQuery, installId: String) async -> SourcePageFetch
    func entryAvailable(_ entry: SourcePageEntryCheck, on query: SourcePageQuery, installId: String) async -> Bool
    func firstPlay(videoId: String, channelId: String, languageCode: String, installId: String) async -> SourceFirstPlay
}

/// How the server's answers read (pure, tested).
nonisolated enum SourcePageAnswers {
    static func page(status: Int, data: Data, hasCursor: Bool = false) -> SourcePageFetch {
        switch status {
        case 200:
            guard let wire = try? JSONDecoder().decode(SourcePageWire.self, from: data) else { return .unavailable }
            return .page(wire)
        case 400 where hasCursor: return .invalidCursor
        case 403, 404: return .noPage
        case 429: return .limited
        default: return .unavailable
        }
    }

    static func entryAvailable(status: Int, data: Data) -> Bool {
        struct Answer: Decodable { let status: String }
        return status == 200 && (try? JSONDecoder().decode(Answer.self, from: data))?.status == "available"
    }

    static func firstPlay(status: Int, data: Data) -> SourceFirstPlay {
        switch status {
        case 200: return .ready
        case 422: return .refused
        default: return .unknown
        }
    }
}

/// The live client.
nonisolated struct LiveSourcePageSources: SourcePageSources {
    var session: URLSession = .shared
    var routeIsCurrent: (@MainActor @Sendable () -> Bool)? = nil

    private var anonKey: String { OkiriBackend.key }

    func page(_ query: SourcePageQuery, installId: String) async -> SourcePageFetch {
        // The live endpoint has no class catalogue authority. A class request must not fall back to public.
        guard query.scope == .personal else { return .noPage }
        guard let (status, data) = await get(SourcePageRequests.queryItems(query), installId: installId)
        else { return .unavailable }
        return SourcePageAnswers.page(status: status, data: data, hasCursor: query.cursor != nil)
    }

    func entryAvailable(_ entry: SourcePageEntryCheck, on query: SourcePageQuery, installId: String) async -> Bool {
        guard query.scope == .personal,
              let (status, data) = await get(SourcePageRequests.entryQueryItems(query, entry: entry), installId: installId)
        else { return false }
        return SourcePageAnswers.entryAvailable(status: status, data: data)
    }

    private func get(_ query: [URLQueryItem], installId: String) async -> (Int, Data)? {
        guard ProxyClient.isAvailable else { return nil }
        let token = await SupabaseManager.accessToken()
        guard !Task.isCancelled, await routeIsCurrent?() != false else { return nil }
        guard var request = SmartSearchRequests.get(
            function: Tuning.sourcePageFunction, query: query, anonKey: anonKey, sessionToken: token,
            installId: installId, timeout: Tuning.sourcePageTimeout) else { return nil }
        if let url = request.url, var components = URLComponents(url: url, resolvingAgainstBaseURL: false) {
            // URLSearchParams treats a literal plus as a space. Preserve opaque query values.
            components.percentEncodedQuery = components.percentEncodedQuery?.replacingOccurrences(of: "+", with: "%2B")
            request.url = components.url
        }
        guard let (data, response) = try? await session.data(for: request) else { return nil }
        return ((response as? HTTPURLResponse)?.statusCode ?? 0, data)
    }

    func firstPlay(videoId: String, channelId: String, languageCode: String, installId: String) async -> SourceFirstPlay {
        guard ProxyClient.isAvailable else { return .unknown }
        let token = await SupabaseManager.accessToken()
        guard !Task.isCancelled, await routeIsCurrent?() != false else { return .refused }
        guard let request = SmartSearchRequests.post(
            function: Tuning.sourcePageFunction,
            body: SourcePageRequests.playBody(videoId: videoId, channelId: channelId, languageCode: languageCode),
            anonKey: anonKey, sessionToken: token, installId: installId, timeout: Tuning.sourcePagePlayTimeout) else { return .unknown }
        guard let (data, response) = try? await session.data(for: request) else { return .unknown }
        return SourcePageAnswers.firstPlay(status: (response as? HTTPURLResponse)?.statusCode ?? 0, data: data)
    }
}

#if DEBUG
/// Synthetic catalogue used only when the Search launcher injects its UI-test transport.
nonisolated enum SourcePageSearchFixture {
    static var sources: any SourcePageSources { Catalogue() }

    static func isInjected(_ sources: any SourcePageSources) -> Bool { sources is Catalogue }

    private struct Catalogue: SourcePageSources {
        private let outlet = FeedV2Outlet(id: "le-phare.example", name: "Le Phare")
        private let storyId = "74bced75-21a3-4a7c-ba07-f4a27d7c2223"
        private let creatorId = "UCabcdefghijklmnopqrstuv"
        private let episodeId = "SRCFIX00001"
        private let expiredId = "SRCFIX00002"
        private let rejectedId = "SRCFIX00003"
        private let secondPage = "synthetic-source-page-2"
        private let early = SourceMomentWire(start: 12, end: 25, level: .A2)
        private let later = SourceMomentWire(start: 49, end: 60, level: .A2)

        func page(_ query: SourcePageQuery, installId: String) async -> SourcePageFetch {
            guard isPersonal(query) else { return .noPage }
            switch query.ref.kind {
            case .news where query.ref.id == outlet.id && query.cursor == nil:
                return publisherPage(query)
            case .video where query.ref.id == creatorId:
                return creatorPage(query)
            default:
                return .noPage
            }
        }

        private func publisherPage(_ query: SourcePageQuery) -> SourcePageFetch {
            let language = query.languageCode
            let summary = FeedV2NewsSummary(
                storyId: storyId, summary: "Fixture article for checking Search navigation.",
                summaryLevel: query.level, sourceOutlet: outlet, originalUrl: "https://le-phare.example/interview",
                sourceLanguage: language, sourceHeadline: nil, bucket: "intl", countryCodes: []
            )
            let article = FeedV2Item(
                v: FeedContract.version, id: articleID(query), kind: "news", language: language,
                topic: "news", topics: [], level: query.level, levelIsEstimate: false, title: "Fixture interview",
                source: FeedV2Source(creator: "Okiri", platform: "okiri", url: summary.originalUrl),
                publishedAt: nil, video: nil, news: summary, difficulty: nil, lex: nil, priors: nil,
                origin: FeedOrigin(source: "source_page", score: 0, propensity: 1),
                starterBand: nil, sensitive: false, channelId: nil, learnerFriendly: true
            )
            return .page(SourcePageWire(
                kind: "news", id: outlet.id, language: language, level: query.level,
                profile: SourceProfileWire(name: outlet.name, platform: "news"), layout: "news", articles: [article],
                pagination: SourcePagePaginationWire(state: "end")
            ))
        }

        private func creatorPage(_ query: SourcePageQuery) -> SourcePageFetch {
            let episodes: [SourceEpisodeWire]
            let pagination: SourcePagePaginationWire
            switch query.cursor {
            case nil:
                episodes = [
                    episode(episodeId, title: "Fixture episode one", moments: [early]),
                    episode(expiredId, title: "Fixture expired episode")
                ]
                pagination = SourcePagePaginationWire(state: "more", cursor: secondPage)
            case .some(let cursor) where cursor == secondPage:
                episodes = [
                    episode(episodeId, title: "Fixture episode one", moments: [early, later]),
                    episode(rejectedId, title: "Fixture rejected upload", inPool: false)
                ]
                pagination = SourcePagePaginationWire(state: "end")
            default:
                return .invalidCursor
            }
            return .page(SourcePageWire(
                kind: "video", id: creatorId, language: query.languageCode, level: query.level,
                profile: SourceProfileWire(name: "Fixture Creator", platform: "youtube"), layout: "shows",
                episodes: episodes, sections: [SourceSectionWire(id: "latest", ids: episodes.map(\.videoId))],
                pagination: pagination
            ))
        }

        private func episode(_ id: String, title: String, moments: [SourceMomentWire] = [], inPool: Bool = true)
            -> SourceEpisodeWire {
            SourceEpisodeWire(videoId: id, title: title, thumbnailUrl: "", durationSeconds: 120, isShort: false,
                              inPool: inPool, moments: moments)
        }

        func entryAvailable(_ entry: SourcePageEntryCheck, on query: SourcePageQuery, installId: String) async -> Bool {
            guard isPersonal(query) else { return false }
            switch entry {
            case .article(let id):
                return query.ref.kind == .news && query.ref.id == outlet.id && id == articleID(query)
            case .episode(let id, let moment):
                guard query.ref.kind == .video, query.ref.id == creatorId else { return false }
                if id == rejectedId { return moment == nil }
                guard id == episodeId else { return false }
                return moment == nil || [early, later].contains { ClipWindow(start: $0.start, end: $0.end) == moment }
            }
        }

        func firstPlay(videoId: String, channelId: String, languageCode: String, installId: String) async -> SourceFirstPlay {
            .refused
        }

        private func isPersonal(_ query: SourcePageQuery) -> Bool {
            query.scope == .personal && query.pageVersion == SourcePageWire.incrementalVersion
        }

        private func articleID(_ query: SourcePageQuery) -> String {
            "news:\(storyId):\(query.languageCode):\(query.level.rawValue)"
        }
    }
}
#endif
