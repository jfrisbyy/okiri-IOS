//
//  SearchHistory.swift
//  Okiri
//
//  FE-16 / smart search privacy (docs/redesign-pass3-notes.md: "Search history stays
//  on the device and can be cleared"; build plan §2.10). Two lists, both only on
//  this device:
//    • the recent searches, newest first, capped (`searchHistoryCap`), isolated by
//      actor and target language;
//    • the search topics: topic-tree node ids a search raised, each until its expiry
//      (`feedSearchTopicDays`), sent in the feed request's `searchTopics` (ids only,
//      never the text).
//  Clearing the history clears the search topics too: nothing a search taught the
//  feed outlives the learner's "Clear".
//
//  `SearchHistoryStore` keeps it in UserDefaults beside the feed taste. Nothing here
//  ever leaves the device; the query text is never in an event (Telemetry's
//  allowlist refuses it).
//

import Foundation

/// A personal search partition. Class catalogue activity has no history partition.
nonisolated struct SearchHistoryScope: Hashable, Sendable {
    let accountID: String?
    let languageCode: String

    fileprivate var storageKey: String {
        guard let accountID else { return "ff.searchHistory.v2.guest.\(languageCode)" }
        return "ff.searchHistory.v2.account.\(accountID.utf8.count).\(accountID).\(languageCode)"
    }
}

nonisolated struct SearchHistoryEntry: Codable, Hashable, Sendable, Identifiable {
    let query: String
    let languageCode: String
    let at: Date
    var id: String { "\(languageCode)|\(SmartSearchTypedQuery.normalizedHashtag(query) ?? SmartSearchText.fold(query))" }
}

nonisolated struct SearchTopicEntry: Codable, Hashable, Sendable {
    let id: Int
    let expiresAt: Date
}

nonisolated struct SearchHistory: Codable, Hashable, Sendable {
    /// Newest first.
    private(set) var entries: [SearchHistoryEntry] = []
    /// One per node, the latest expiry kept.
    private(set) var topics: [SearchTopicEntry] = []

    init() {}

    /// Remember a search (a repeat moves to the top instead of appearing twice).
    mutating func record(query: String, languageCode: String, now: Date) {
        let clean = SmartSearchText.clean(query)
        guard !clean.isEmpty else { return }
        let entry = SearchHistoryEntry(query: clean, languageCode: languageCode, at: now)
        entries.removeAll { $0.id == entry.id }
        entries.insert(entry, at: 0)
        if entries.count > max(0, Tuning.searchHistoryCap) {
            entries.removeLast(entries.count - max(0, Tuning.searchHistoryCap))
        }
    }

    /// Forget one search.
    mutating func remove(id: String) {
        entries.removeAll { $0.id == id }
    }

    /// Forget every search AND the topics searches raised.
    mutating func clear() {
        entries = []
        topics = []
    }

    /// Recent searches for one target language, newest first.
    func recent(languageCode: String, limit: Int = Tuning.searchHistoryShown) -> [SearchHistoryEntry] {
        Array(entries.filter { $0.languageCode == languageCode }.prefix(max(0, limit)))
    }

    /// Raise nodes for `feedSearchTopicDays` from `now` (a node already held gets the later expiry).
    mutating func addTopics(_ ids: [Int], now: Date) {
        let expiry = now.addingTimeInterval(Tuning.feedSearchTopicDays * 86_400)
        for id in ids where id > 0 {
            if let i = topics.firstIndex(where: { $0.id == id }) {
                if topics[i].expiresAt < expiry { topics[i] = SearchTopicEntry(id: id, expiresAt: expiry) }
            } else {
                topics.append(SearchTopicEntry(id: id, expiresAt: expiry))
            }
        }
        prune(now: now)
    }

    /// The live search topics, the most recently raised first, at most `feedSearchTopicsMax`
    /// (what a feed request sends as `searchTopics`).
    func activeTopicIds(now: Date) -> [Int] {
        let live = topics.filter { $0.expiresAt > now }.sorted { a, b in
            a.expiresAt != b.expiresAt ? a.expiresAt > b.expiresAt : a.id < b.id
        }
        return Array(live.prefix(max(0, Tuning.feedSearchTopicsMax)).map(\.id))
    }

    /// Drop expired topics and keep the list within the request cap.
    mutating func prune(now: Date) {
        topics = topics.filter { $0.expiresAt > now }
        let keep = Set(activeTopicIds(now: now))
        topics = topics.filter { keep.contains($0.id) }
    }
}

/// The history's home on the device: one JSON blob in UserDefaults. An unreadable
/// blob starts over (it is only history). A nil `defaults` keeps nothing (tests,
/// an in-memory store).
nonisolated struct SearchHistoryStore: @unchecked Sendable {
    static let key = "ff.searchHistory.v1"

    let defaults: UserDefaults?
    private let storageKey: String

    init(defaults: UserDefaults? = .standard) {
        self.defaults = defaults
        storageKey = Self.key
    }

    private init(defaults: UserDefaults?, storageKey: String) {
        self.defaults = defaults
        self.storageKey = storageKey
    }

    /// The old blob has no account ownership, so leave it outside personal partitions.
    func scoped(to scope: SearchHistoryScope) -> SearchHistoryStore {
        SearchHistoryStore(defaults: defaults, storageKey: scope.storageKey)
    }

    func load() -> SearchHistory {
        guard let data = defaults?.data(forKey: storageKey),
              let history = try? JSONDecoder().decode(SearchHistory.self, from: data) else { return SearchHistory() }
        return history
    }

    func save(_ history: SearchHistory) {
        guard let defaults else { return }
        if let data = try? JSONEncoder().encode(history) { defaults.set(data, forKey: storageKey) }
    }

    /// Read, change and write back in one step.
    @discardableResult
    func update(_ change: (inout SearchHistory) -> Void) -> SearchHistory {
        var history = load()
        change(&history)
        save(history)
        return history
    }

    /// Legacy callers cannot read topic IDs without an actor and target.
    func activeTopicIds(now: Date = Date()) -> [Int] { [] }

    func activeTopicIds(for scope: SearchHistoryScope, now: Date = Date()) -> [Int] {
        scoped(to: scope).load().activeTopicIds(now: now)
    }
}
