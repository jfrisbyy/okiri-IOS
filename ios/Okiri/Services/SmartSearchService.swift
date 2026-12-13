//
//  SmartSearchService.swift
//  Okiri
//
//  The smart search's network sources (docs/smart-search.md). Public paths work
//  signed out. Requests carry the public anon/publishable key, the learner's
//  session token when there is one, and the install id (`x-okiri-install`, the
//  same UUID telemetry uses) that the backend limits per install, per IP and per
//  day. Nothing here sends a user id; the query text goes only to `search` and
//  `web-search` for those searches and `typed-search` for catalogue discovery.
//  The legacy search sources keep query text only in their shared caches.
//
//    • catalogue — `POST typed-search` (scope-bound query, preview and open);
//    • videos — `POST search` (pool first, then live YouTube within caps);
//    • web    — `POST web-search` (Perplexity cited pages + a short AI answer);
//    • news and posts — `GET originals?topicIds=…` (the shared originals by the
//      query's topic nodes), opened as the level version (`rewrite`);
//    • a web page's HTML for the reader (fetched on the device, `WebPageExtractor`).
//
//  Each call is bounded by its Tuning timeout and answers a typed result; a
//  failure never blocks the other sources.
//

import Foundation

/// What the screen asks of the network (a protocol so tests and previews stub it).
nonisolated protocol SmartSearchSources: Sendable {
    func videos(query: String, languageCode: String, installId: String) async -> [SmartSearchResult]
    func web(query: String, languageCode: String, level: CEFRLevel, answer: Bool, webConsent: Bool, installId: String) async -> SmartSearchWebOutcome
    func originals(topicIds: [Int]) async -> [SmartSearchResult]
}

/// Catalogue discovery and route resolution share the same scope-bound endpoint.
nonisolated protocol SmartSearchTypedSources: Sendable {
    func catalogue(query: SmartSearchTypedQuery, languageCode: String, scope: SmartSearchCatalogueScope,
                   installId: String) async -> SmartSearchCatalogueResponse?
    func catalogueTarget(_ target: SmartSearchCatalogueTarget, purpose: SmartSearchCataloguePurpose,
                         languageCode: String, scope: SmartSearchCatalogueScope,
                         installId: String) async -> SmartSearchCatalogueResponse?
}

/// The HTTP pieces, pure (tested).
nonisolated enum SmartSearchRequests {
    static let installHeader = "x-okiri-install"
    static let typedFunction = "typed-search"
    static let videoFunction = "search"
    static let webFunction = "web-search"
    static let originalsFunction = "originals"

    /// A JSON POST to a function with the project key, the bearer (a session, else the
    /// anon key: signed-out learners search too) and the install id.
    static func post(function: String, body: [String: Any], anonKey: String, sessionToken: String?,
                     installId: String, timeout: Double) -> URLRequest? {
        guard let data = try? JSONSerialization.data(withJSONObject: body, options: [.sortedKeys]) else { return nil }
        return post(function: function, data: data, anonKey: anonKey, sessionToken: sessionToken,
                    installId: installId, timeout: timeout)
    }

    static func post(function: String, data: Data, anonKey: String, sessionToken: String?,
                     installId: String, timeout: Double) -> URLRequest? {
        guard let url = ProxyClient.functionURL(function) else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = timeout
        request.httpBody = data
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        sign(&request, anonKey: anonKey, sessionToken: sessionToken, installId: installId)
        return request
    }

    /// A GET to a function, signed the same way.
    static func get(function: String, query: [URLQueryItem], anonKey: String, sessionToken: String?,
                    installId: String, timeout: Double) -> URLRequest? {
        guard let url = ProxyClient.functionURL(function, query: query) else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = timeout
        sign(&request, anonKey: anonKey, sessionToken: sessionToken, installId: installId)
        return request
    }

    static func sign(_ request: inout URLRequest, anonKey: String, sessionToken: String?, installId: String) {
        let key = anonKey.trimmingCharacters(in: .whitespacesAndNewlines)
        request.setValue(key, forHTTPHeaderField: "apikey")
        request.setValue("Bearer \(sessionToken ?? key)", forHTTPHeaderField: "Authorization")
        if !installId.isEmpty { request.setValue(installId, forHTTPHeaderField: installHeader) }
    }

    /// The `search` body: the query, the language and the install id.
    static func videoBody(query: String, languageCode: String, installId: String) -> [String: Any] {
        ["q": query, "language": languageCode, "installId": installId]
    }

    /// The `web-search` body. No install id in the body (it travels as the header), no user id.
    static func webBody(query: String, languageCode: String, level: CEFRLevel, answer: Bool, webConsent: Bool) -> [String: Any] {
        ["q": query, "language": languageCode, "level": level.rawValue, "answer": answer, "webConsent": webConsent]
    }

    /// The `originals` query: news, discover pieces and stories on these nodes.
    static func originalsQuery(topicIds: [Int]) -> [URLQueryItem] {
        [
            URLQueryItem(name: "kind", value: "news,discover,story"),
            URLQueryItem(name: "topicIds", value: topicIds.map(String.init).joined(separator: ",")),
            URLQueryItem(name: "limit", value: String(Tuning.smartSearchNewsLimit)),
        ]
    }

    static func catalogueBody(query: SmartSearchTypedQuery, languageCode: String,
                              scope: SmartSearchCatalogueScope) -> Data? {
        try? JSONEncoder().encode(CatalogueBody(language: languageCode, scope: scope, query: query))
    }

    static func catalogueTargetBody(_ target: SmartSearchCatalogueTarget, purpose: SmartSearchCataloguePurpose,
                                    languageCode: String, scope: SmartSearchCatalogueScope) -> Data? {
        try? JSONEncoder().encode(CatalogueBody(language: languageCode, scope: scope, target: target, purpose: purpose))
    }

    private struct CatalogueBody: Encodable {
        var v = 1
        let language: String
        let scope: SmartSearchCatalogueScope
        var query: SmartSearchTypedQuery? = nil
        var target: SmartSearchCatalogueTarget? = nil
        var purpose: SmartSearchCataloguePurpose? = nil
    }

    /// How a `web-search` failure reads on screen.
    static func webFailure(status: Int, data: Data = Data()) -> SmartSearchUnavailable {
        if status == 429 { return .limit }
        struct Failure: Decodable { let error: String }
        guard status == 503, let failure = try? JSONDecoder().decode(Failure.self, from: data) else { return .service }
        switch failure.error {
        case "budget": return .limit
        case "no_key": return .notConfigured
        default: return .service
        }
    }
}

/// The topic nodes a query names, matched on the tree's English labels and slugs
/// ("basketball" → Basketball). Used to ask the originals list for news and posts.
nonisolated enum SmartSearchTopicMatch {
    static func nodes(for query: String, in tree: FeedTopicTree, limit: Int = Tuning.smartSearchNewsMaxTopics) -> [Int] {
        let words = Set(SmartSearchText.tokens(query).filter { $0.count >= Tuning.smartSearchConceptMinTokenChars })
            .subtracting(SmartSearchIntentClassifier.fillerWords)
        guard !words.isEmpty else { return [] }
        var scored: [(id: Int, score: Double, depth: Int)] = []
        for node in allNodes(tree) where tree.isTaste(node.id) && !tree.isSensitive(node.id) {
            let labelWords = Set(SmartSearchText.tokens(node.label)).union(node.slug.split(separator: "_").map(String.init))
                .subtracting(SmartSearchIntentClassifier.fillerWords)
            let shared = labelWords.intersection(words).count
            guard shared > 0 else { continue }
            scored.append((node.id, Double(shared) / Double(max(1, labelWords.count)), tree.depth(of: node.id) ?? 1))
        }
        return scored.sorted { a, b in
            if a.score != b.score { return a.score > b.score }
            if a.depth != b.depth { return a.depth > b.depth }
            return a.id < b.id
        }.prefix(max(0, limit)).map(\.id)
    }

    /// Every node, domains first (the tree exposes roots and children).
    static func allNodes(_ tree: FeedTopicTree) -> [FeedTopicNode] {
        var out: [FeedTopicNode] = []
        var queue = tree.roots
        while !queue.isEmpty {
            let id = queue.removeFirst()
            if let node = tree.node(id) { out.append(node) }
            queue.append(contentsOf: tree.children(of: id))
        }
        return out
    }
}

/// The live sources.
nonisolated struct LiveSmartSearchSources: SmartSearchSources, SmartSearchTypedSources {
    var session: URLSession = .shared

    private var anonKey: String { OkiriBackend.key }

    func videos(query: String, languageCode: String, installId: String) async -> [SmartSearchResult] {
        guard ProxyClient.isAvailable else { return [] }
        let token = await SupabaseManager.accessToken()
        guard let request = SmartSearchRequests.post(
            function: SmartSearchRequests.videoFunction,
            body: SmartSearchRequests.videoBody(query: query, languageCode: languageCode, installId: installId),
            anonKey: anonKey, sessionToken: token, installId: installId,
            timeout: Tuning.smartSearchVideoTimeoutSeconds) else { return [] }
        guard let (data, status) = await fetch(request), status == 200,
              let wire = try? JSONDecoder().decode(SmartSearchVideoWire.self, from: data) else { return [] }
        return wire.rows()
    }

    func web(query: String, languageCode: String, level: CEFRLevel, answer: Bool, webConsent: Bool, installId: String) async -> SmartSearchWebOutcome {
        guard webConsent, ProxyClient.isAvailable else { return .unavailable(.notConfigured) }
        let token = await SupabaseManager.accessToken()
        guard !Task.isCancelled, let request = SmartSearchRequests.post(
            function: SmartSearchRequests.webFunction,
            body: SmartSearchRequests.webBody(query: query, languageCode: languageCode, level: level, answer: answer, webConsent: webConsent),
            anonKey: anonKey, sessionToken: token, installId: installId,
            timeout: Tuning.smartSearchWebTimeoutSeconds) else { return .unavailable(.notConfigured) }
        do {
            let (data, response) = try await session.data(for: request)
            let status = (response as? HTTPURLResponse)?.statusCode ?? 0
            guard status == 200 else { return .unavailable(SmartSearchRequests.webFailure(status: status, data: data)) }
            let wire = try JSONDecoder().decode(SmartSearchWebWire.self, from: data)
            return .results(wire.rows(), answer: wire.aiAnswer)
        } catch {
            return .unavailable(NetworkErrors.isOffline(error) ? .offline : .service)
        }
    }

    func originals(topicIds: [Int]) async -> [SmartSearchResult] {
        guard ProxyClient.isAvailable, !topicIds.isEmpty else { return [] }
        let token = await SupabaseManager.accessToken()
        guard let request = SmartSearchRequests.get(
            function: SmartSearchRequests.originalsFunction, query: SmartSearchRequests.originalsQuery(topicIds: topicIds),
            anonKey: anonKey, sessionToken: token, installId: "", timeout: Tuning.smartSearchNewsTimeoutSeconds) else { return [] }
        guard let (data, status) = await fetch(request), status == 200,
              let wire = try? JSONDecoder().decode(SmartSearchOriginalsWire.self, from: data) else { return [] }
        return wire.rows()
    }

    func catalogue(query: SmartSearchTypedQuery, languageCode: String, scope: SmartSearchCatalogueScope,
                   installId: String) async -> SmartSearchCatalogueResponse? {
        guard let body = SmartSearchRequests.catalogueBody(query: query, languageCode: languageCode, scope: scope),
              let (data, status) = await fetchCatalogue(body, scope: scope, installId: installId) else { return nil }
        return SmartSearchCatalogueResponse.decode(data, languageCode: languageCode, scope: scope,
                                                   queryKind: query.kind, httpStatus: status)
    }

    func catalogueTarget(_ target: SmartSearchCatalogueTarget, purpose: SmartSearchCataloguePurpose,
                         languageCode: String, scope: SmartSearchCatalogueScope,
                         installId: String) async -> SmartSearchCatalogueResponse? {
        guard let body = SmartSearchRequests.catalogueTargetBody(target, purpose: purpose, languageCode: languageCode, scope: scope),
              let (data, status) = await fetchCatalogue(body, scope: scope, installId: installId) else { return nil }
        return SmartSearchCatalogueResponse.decode(data, languageCode: languageCode, scope: scope,
                                                   queryKind: nil, target: target, httpStatus: status)
    }

    private func fetchCatalogue(_ body: Data, scope: SmartSearchCatalogueScope, installId: String) async -> (Data, Int)? {
        guard ProxyClient.isAvailable else { return nil }
        let token = await SupabaseManager.accessToken()
        if case .class = scope, token == nil { return nil }
        guard var request = SmartSearchRequests.post(function: SmartSearchRequests.typedFunction, data: body,
                                                      anonKey: anonKey, sessionToken: token, installId: installId,
                                                      timeout: Tuning.smartSearchNewsTimeoutSeconds) else { return nil }
        request.cachePolicy = .reloadIgnoringLocalCacheData
        return await fetch(request)
    }

    private func fetch(_ request: URLRequest) async -> (Data, Int)? {
        guard let (data, response) = try? await session.data(for: request) else { return nil }
        return (data, (response as? HTTPURLResponse)?.statusCode ?? 0)
    }
}

// MARK: - Opening a web row

/// Fetches a web result's page on the device and reads its text (`WebPageExtractor`).
/// Anything but a readable https HTML page — an error, a non-HTML answer, a page too
/// large, too little text — is `.blocked`, and the row opens in the in-app browser.
nonisolated enum SmartSearchPageLoader {
    static func load(_ url: URL, session: URLSession = .shared) async -> WebPageExtraction {
        guard url.scheme?.lowercased() == "https" else { return .blocked }
        var request = URLRequest(url: url)
        request.timeoutInterval = Tuning.smartSearchPageTimeoutSeconds
        request.setValue("text/html,application/xhtml+xml", forHTTPHeaderField: "Accept")
        guard let (data, response) = try? await session.data(for: request),
              let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode),
              data.count <= Tuning.smartSearchReaderMaxBytes else { return .blocked }
        let contentType = http.value(forHTTPHeaderField: "Content-Type")
        guard (contentType ?? "text/html").lowercased().contains("html"),
              let html = WebPageExtractor.decode(data, contentType: contentType) else { return .blocked }
        return WebPageExtractor.extract(html: html)
    }

    /// The reader's article for an extracted page: its own words, an ESTIMATED level, the
    /// site and the date the search reported as the credit, and the page as the source link.
    static func article(_ page: WebPageArticle, url: String, site: String, fallbackTitle: String,
                        publishedAt: Date?) -> NewsArticle {
        let source = page.siteName ?? site
        return NewsArticle(
            id: "web:\(SmartSearchText.urlKey(url))", title: page.title.isEmpty ? fallbackTitle : page.title, summary: "",
            source: source, category: nil, region: nil, imageUrl: page.imageUrl, publishedAt: publishedAt,
            body: page.body, url: url, level: ReadingLevelEstimator.estimate(page.body), isLevelEstimated: true,
            isExcerpt: false, imageCredit: page.imageUrl == nil ? nil : "Image: \(source)")
    }
}

// MARK: - Opening a news or post row

nonisolated enum SmartSearchOriginals {
    /// The reader's article from a level version (or a paid learner's personal one).
    /// The credit is rebuilt from structured fields ("Okiri summary · <outlet> · <date>").
    static func article(from rewrite: NewsRewrite, fallbackOutlet: String?, requestedLevel: CEFRLevel) -> NewsArticle? {
        let body = rewrite.paragraphs.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }.joined(separator: "\n\n")
        guard !body.isEmpty else { return nil }
        let outlet = rewrite.credit.outletName ?? fallbackOutlet
        let lead = rewrite.images?.first { $0.lead == true } ?? rewrite.images?.first
        return NewsArticle(
            id: "original:\(rewrite.originalId)", title: rewrite.headline, summary: "", source: outlet ?? "Okiri",
            category: nil, region: nil, imageUrl: lead?.url, publishedAt: SmartSearchText.date(rewrite.publishedAt),
            body: body, url: rewrite.credit.url, level: rewrite.level ?? requestedLevel, isLevelEstimated: false, isExcerpt: false,
            okiriSummaryOutlet: outlet, imageCredit: lead.flatMap { $0.credit ?? outlet.map { "Image: \($0)" } })
    }

    /// The level-version request for a row (guests and free learners get the shared level version).
    static func request(originalId: String, targetLanguage: String, nativeLanguage: String, level: CEFRLevel,
                        entitlement: PoolFeedEntitlement) -> NewsRewriteRequest {
        NewsRewriteRequest(originalId: originalId.lowercased(),
                           tailoring: NewsRewriteTailoring(targetLanguage: targetLanguage, nativeLanguage: nativeLanguage, level: level),
                           entitlement: entitlement.rawValue)
    }
}
