//
//  SearchTaste.swift
//  Okiri
//
//  FE-16: a search is a strong taste signal (build plan §2.10). Pure.
//
//  • Derive topics. Result rows carry topic nodes (pool videos by their level-1
//    topic, news and posts by their tree nodes). The query's topics come from the
//    rows the learner OPENED, or, when none was opened, from the top
//    `searchTasteTopShown` rows shown. Each row counts by its position (1 / (1 + i)),
//    so the first opened row leads; at most `searchTasteMaxNodes` nodes, weights
//    summing to 1.
//  • Apply them: `feedSearchTasteDelta` × weight to each node's long-term affinity
//    with the parent rule (`FeedTaste.learnSearch`), and the nodes into the device's
//    search topics for `feedSearchTopicDays` (`SearchHistory.addTopics`), which feed
//    requests send as `searchTopics`.
//  • What leaves the device: `search_submit {intent, resultCount, topicIds}` — never
//    the text.
//

import Foundation

nonisolated enum SearchTaste {
    /// The personal intake payload contains only canonical topic IDs and an opaque submission ID.
    struct Feedback: Hashable, Sendable {
        let id: UUID
        let scope: SearchHistoryScope
        let intentName: String
        let resultCount: Int
        let topics: [FeedTopicWeight]
        let at: Date
    }

    /// The query's topic nodes with weights summing to 1 (empty when no row carries any).
    static func topics(opened: [SmartSearchResult], shown: [SmartSearchResult], tree: FeedTopicTree) -> [FeedTopicWeight] {
        let basis = opened.isEmpty ? Array(shown.prefix(max(0, Tuning.searchTasteTopShown))) : opened
        var byNode: [Int: Double] = [:]
        for (i, row) in basis.enumerated() {
            let position = 1 / Double(1 + i)
            for t in tree.resolve(row.topics, fallback: row.fallbackTopic) {
                byNode[t.id, default: 0] += position * t.w
            }
        }
        let top = byNode.sorted { a, b in a.value != b.value ? a.value > b.value : a.key < b.key }
            .prefix(max(0, Tuning.searchTasteMaxNodes))
        let total = top.reduce(0) { $0 + $1.value }
        guard total > 0 else { return [] }
        return top.map { FeedTopicWeight(id: $0.key, w: $0.value / total) }
    }

    /// The long-term taste change for these topics.
    static func apply(_ topics: [FeedTopicWeight], to taste: inout FeedTaste, tree: FeedTopicTree, now: Date) {
        guard !topics.isEmpty else { return }
        taste.learnSearch(topics, delta: Tuning.feedSearchTasteDelta, tree: tree, now: now)
    }

    /// The `search_submit` event: the intent, how many rows the page held, the topic ids. No text.
    static func event(intent: SmartSearchIntent, resultCount: Int, topics: [FeedTopicWeight]) -> TelemetryRecord {
        TelemetryEvents.searchSubmit(intent: intent.telemetryName, resultCount: resultCount, topicIds: topics.map(\.id))
    }
}
