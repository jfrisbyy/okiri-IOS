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
        guard let request = SmartSearchRequests.post(
            function: Tuning.sourcePageFunction,
            body: SourcePageRequests.playBody(videoId: videoId, channelId: channelId, languageCode: languageCode),
            anonKey: anonKey, sessionToken: token, installId: installId, timeout: Tuning.sourcePagePlayTimeout) else { return .unknown }
        guard let (data, response) = try? await session.data(for: request) else { return .unknown }
        return SourcePageAnswers.firstPlay(status: (response as? HTTPURLResponse)?.statusCode ?? 0, data: data)
    }
}
