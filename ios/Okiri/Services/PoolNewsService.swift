//
//  PoolNewsService.swift
//  Okiri
//
//  FE-14 on the device: the news a learner reads comes from the v2 pool only
//  (NewsAPI is retired, owner, 8 December 2026). The feed already receives pool
//  news with every page (`PoolFeedService`); this serves Learn → Read: one
//  news-only v2 request (kinds ["news"], the learner's mix, country and outlets),
//  decoded by the same `PoolFeedDecoding`, so every story is the shared level
//  version credited "Okiri summary · <outlet> · <date>" and linked to its
//  original. A failure or an empty answer falls back to the app-written samples
//  with an explicit reason (E22, E26). Search runs over the stories on screen.
//
//  Also `NewsPreferenceStore`: every language's news preferences, persisted, and
//  the learning hook the feed calls on every signal.
//
//  The network call is the only thing here that is not pure; tests inject the
//  transport.
//

import Foundation
import Observation

nonisolated enum PoolNewsService {
    /// The news-only request for Read: the feed request's learner state with kinds ["news"],
    /// nothing excluded (Read is a list to browse, not a stream), and no starter set.
    static func request(_ inputs: PoolFeedInputs, limit: Int = Tuning.readNewsPoolLimit) -> FeedV2Request? {
        var inputs = inputs
        inputs.exclude = []
        inputs.starter = false
        inputs.limit = max(1, limit)
        guard var request = PoolFeedRequests.request(inputs) else { return nil }
        request.kinds = [.news]
        return request
    }

    /// The stories of a pool answer, in server order; nil when the answer is for another
    /// request or language.
    static func articles(from response: FeedV2Response, request: FeedV2Request, language: FeedLanguage) -> [NewsArticle]? {
        guard let page = PoolFeedDecoding.page(response, request: request, language: language) else { return nil }
        return page.items.compactMap { $0.kind == .news ? $0.article : nil }
    }

    /// Stories for Read in `category` (all = every story). The samples stand in, with the reason,
    /// when the pool is off, fails or has no news at all.
    static func fetch(inputs: PoolFeedInputs, category: NewsCategory,
                      transport: any PoolFeedTransport = SupabasePoolFeedTransport(timeoutSeconds: Tuning.readNewsTimeoutSeconds),
                      enabled: Bool = Tuning.feedPoolEnabled) async -> NewsFeedResult {
        let samples = NewsService.curated(for: category)
        guard enabled, let request = request(inputs) else { return .curated(samples, reason: .notConfigured) }
        switch await transport.fetch(request) {
        case .failed(let failure):
            return .curated(samples, reason: reason(failure))
        case .response(let response):
            guard let stories = articles(from: response, request: request, language: inputs.language) else {
                return .curated(samples, reason: .serviceError)
            }
            guard !stories.isEmpty else { return .curated(samples, reason: .serviceError) }
            return .live(category == .all ? stories : stories.filter { $0.category == category })
        }
    }

    /// The screen's reason for a pool failure.
    static func reason(_ failure: PoolFetchFailure) -> NewsFailure {
        switch failure {
        case .notConfigured, .disabled: return .notConfigured
        case .network: return .offline
        case .timedOut, .http, .invalidResponse, .emptyFirstPage, .skipped: return .serviceError
        }
    }

    /// A search over the stories in hand (title, summary or body, case- and accent-insensitive).
    /// No stories at all is `unavailable` (the screen says why), not "nothing found".
    static func search(_ query: String, in articles: [NewsArticle], unavailable: NewsFailure) -> NewsSearchResult {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { return .noResults }
        guard !articles.isEmpty else { return .failed(unavailable) }
        let options: String.CompareOptions = [.caseInsensitive, .diacriticInsensitive]
        let hits = articles.filter {
            $0.title.range(of: q, options: options) != nil || $0.summary.range(of: q, options: options) != nil
                || $0.body.range(of: q, options: options) != nil
        }
        return hits.isEmpty ? .noResults : .results(hits)
    }
}

// MARK: - Preferences store

/// Every language's news preferences, persisted in the store's defaults domain (in memory for an
/// in-memory store). Observable for Settings.
@MainActor
@Observable
final class NewsPreferenceStore {
    /// Defaults key of every language's preferences (`LanguageKeyed<NewsPreferences>`).
    static let defaultsKey = "ff.newsPrefs.v1"

    private(set) var preferences: LanguageKeyed<NewsPreferences>
    @ObservationIgnored private let defaults: UserDefaults?

    init(defaults: UserDefaults?) {
        self.defaults = defaults
        if let data = defaults?.data(forKey: Self.defaultsKey),
           let decoded = try? JSONDecoder().decode(LanguageKeyed<NewsPreferences>.self, from: data) {
            preferences = decoded
        } else {
            preferences = LanguageKeyed()
        }
    }

    func preferences(language code: String) -> NewsPreferences { preferences[code] ?? NewsPreferences() }

    func update(language code: String, _ change: (inout NewsPreferences) -> Void) {
        var p = preferences(language: code)
        change(&p)
        preferences[code] = p
        persist()
    }

    /// Learn from a signal on a news card (FE-14 "Feedback"); anything else is ignored.
    func record(_ signal: FeedSignal, on item: FeedItem, language code: String) {
        guard let bucket = NewsMixBucket(item: item), NewsPreferences.engagementValue(signal) != nil else { return }
        update(language: code) { $0.record(signal, bucket: bucket) }
    }

    /// Everything forgotten (a reset or another learner taking over).
    func reset() {
        preferences = LanguageKeyed()
        defaults?.removeObject(forKey: Self.defaultsKey)
    }

    private func persist() {
        guard let defaults, let data = try? JSONEncoder().encode(preferences) else { return }
        defaults.set(data, forKey: Self.defaultsKey)
    }
}

// MARK: - Store adapter

extension AppStore {
    /// FE-14: Read's news request inputs: the feed's learner state (level, taste, mix, country,
    /// entitlement) with the follows, in the current target language.
    func readNewsInputs() -> PoolFeedInputs {
        var inputs = poolFeedInputs(language: currentTargetLanguage, requestId: UUID().uuidString.lowercased(), held: [])
        inputs.follows = followList.wireFollows
        return inputs
    }
}
