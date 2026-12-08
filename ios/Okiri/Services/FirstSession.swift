//
//  FirstSession.swift
//  Okiri
//
//  FE-15: the first session is designed, not emergent (build plan §2.8). Pure and
//  view-free; `FeedModel` holds the state and calls these.
//
//   • No question at first open: the engine starts at the beginner starter band (or the
//     placed level's), with day-one support, and infers the band from behaviour.
//   • The first request asks the server's starter set (`starter: true`): about 3 items
//     per domain per starter band, short, with a proven completion record.
//   • Order: Today, then `firstSessionOpeners` broad-appeal openers (music, comedy,
//     lifestyle, entertainment), then one card per remaining domain, never two from one
//     domain in a row; the first learning card waits for `firstSessionPackAfterCard`
//     content cards (a word pack for beginners: it teaches words before the clips).
//   • Behavioural band-up: `firstSessionBandUpSignals` signals that the learner is well
//     above the band (a clip completed with no word looked up, the first pack aced) move
//     the starter band up one, at most once a session.
//   • The domain bandit's population prior: Beta(1 + s·p_d, 1 + s·(1 − p_d)) from the
//     candidates' band priors (the server's smoothed completion), flat before data.
//   • "First session complete" (8 content cards and 1 learning card answered) is
//     `FirstSessionTracker`'s (FE-2 telemetry).
//
//  No target-language text: domains are the tree's ids or `FeedTopic`s.
//

import Foundation

// MARK: - Starter bands

/// The three starter bands of §2.8.
nonisolated enum FirstSessionBand: String, Codable, CaseIterable, Hashable, Sendable {
    case beginner, a2, b1Plus

    /// The band a learner starts at: a declared beginner or A1 at `beginner`.
    init(level: CEFRLevel?) {
        switch level {
        case nil, .A1?: self = .beginner
        case .A2?: self = .a2
        default: self = .b1Plus
        }
    }

    /// The level the band asks the pool for (the starter band's level).
    var level: CEFRLevel {
        switch self {
        case .beginner: return .A1
        case .a2: return .A2
        case .b1Plus: return .B1
        }
    }

    /// The band one up; nil at the top.
    var next: FirstSessionBand? {
        switch self {
        case .beginner: return .a2
        case .a2: return .b1Plus
        case .b1Plus: return nil
        }
    }
}

// MARK: - Session state

/// What the first session has learned so far (one sitting; never persisted).
nonisolated struct FirstSessionState: Hashable, Sendable {
    private(set) var band: FirstSessionBand
    /// Evidence that the learner is above the band, since the session began.
    private(set) var bandUpSignals = 0
    /// The band moved up this session (at most once).
    private(set) var movedUp = false
    /// Content cards that left the screen.
    private(set) var contentCards = 0
    /// The first pack card has been answered (its score is a signal once).
    private(set) var firstPackScored = false

    init(band: FirstSessionBand) { self.band = band }

    /// The scripted part is over after `firstSessionScriptedCards` content cards.
    var isScripted: Bool { contentCards < max(0, Tuning.firstSessionScriptedCards) }

    /// A content card left. A completed clip or article with at most
    /// `firstSessionBandUpMaxTaps` words looked up is a signal. Returns true when the band
    /// moved up.
    @discardableResult
    mutating func contentLeft(completed: Bool, wordTaps: Int) -> Bool {
        contentCards += 1
        if completed && wordTaps <= Tuning.firstSessionBandUpMaxTaps { bandUpSignals += 1 }
        return moveUpIfDue()
    }

    /// The first pack card's answers: aced (`firstSessionBandUpPackShare`) is a signal.
    @discardableResult
    mutating func packScored(correct: Int, total: Int) -> Bool {
        guard !firstPackScored, total > 0 else { return false }
        firstPackScored = true
        if Double(correct) / Double(total) >= Tuning.firstSessionBandUpPackShare { bandUpSignals += 1 }
        return moveUpIfDue()
    }

    /// A word looked up or a missed answer is evidence the band is right: the count restarts.
    mutating func struggled() { if !movedUp { bandUpSignals = 0 } }

    private mutating func moveUpIfDue() -> Bool {
        guard !movedUp, bandUpSignals >= max(1, Tuning.firstSessionBandUpSignals), let next = band.next else { return false }
        band = next
        movedUp = true
        return true
    }
}

// MARK: - Script

nonisolated enum FirstSession {
    /// Broad-appeal opener domains (music, animals and food live under lifestyle, comedy).
    static let openerTopics: [FeedTopic] = [.music, .comedy, .lifestyle, .entertainment]

    /// Whether this feed is the learner's first: nothing ever seen in this language.
    static func isFirstSession(taste: FeedTaste) -> Bool { taste.recentlySeen.isEmpty }

    /// The domain key of a card: its level-1 tree node, else its `FeedTopic`.
    static func domainKey(_ item: FeedItem, tree: FeedTopicTree) -> String {
        let nodes = tree.count > 0 ? tree.resolve(item.topics, fallback: nil) : []
        if let top = nodes.max(by: { $0.w != $1.w ? $0.w < $1.w : $0.id > $1.id }), let root = tree.level1(of: top.id) {
            return "d:\(root)"
        }
        return "t:\(item.topic.rawValue)"
    }

    /// Whether a card's domain is a broad-appeal opener.
    static func isOpener(_ item: FeedItem, tree: FeedTopicTree) -> Bool {
        let nodes = tree.count > 0 ? tree.resolve(item.topics, fallback: nil) : []
        if let top = nodes.max(by: { $0.w != $1.w ? $0.w < $1.w : $0.id > $1.id }), let topic = tree.feedTopic(of: top.id) {
            return openerTopics.contains(topic)
        }
        return openerTopics.contains(item.topic)
    }

    /// The script order of the first session's content candidates (id → rank, lower first):
    /// `firstSessionOpeners` openers (best prior completion first, each from another
    /// domain), then one card per remaining domain in turn, never two from one domain in a
    /// row. Only starter items (the server's `starterBand`) are scripted; videos before news.
    /// Deterministic.
    static func scriptOrder(_ candidates: [FeedItem], tree: FeedTopicTree) -> [String: Int] {
        func completion(_ item: FeedItem) -> Double { FeedScorer.priors(for: item).complete }
        // Only the server's starter set is scripted; anything else keeps the value order.
        let content = candidates.filter { $0.kind.isContent && $0.starterBand != nil }
            .sorted { a, b in
                if (a.kind == .news) != (b.kind == .news) { return b.kind == .news }
                let ca = completion(a), cb = completion(b)
                return ca != cb ? ca > cb : a.id < b.id
            }
        var byDomain: [String: [FeedItem]] = [:]
        var domains: [String] = []
        for item in content {
            let key = domainKey(item, tree: tree)
            if byDomain[key] == nil { domains.append(key) }
            byDomain[key, default: []].append(item)
        }
        var order: [String] = []
        var lastDomain: String? = nil
        // Openers: one per opener domain, in candidate order.
        for item in content where order.count < max(0, Tuning.firstSessionOpeners) && isOpener(item, tree: tree) {
            let key = domainKey(item, tree: tree)
            guard key != lastDomain, !order.contains(item.id) else { continue }
            if order.contains(where: { id in content.first { $0.id == id }.map { domainKey($0, tree: tree) } == key }) { continue }
            order.append(item.id)
            lastDomain = key
        }
        // Then round-robin over the domains, never the same domain twice in a row.
        var cursor: [String: Int] = [:]
        var progressed = true
        while progressed {
            progressed = false
            for key in domains {
                let list = byDomain[key] ?? []
                var i = cursor[key] ?? 0
                while i < list.count && order.contains(list[i].id) { i += 1 }
                guard i < list.count, key != lastDomain else { cursor[key] = i; continue }
                order.append(list[i].id)
                cursor[key] = i + 1
                lastDomain = key
                progressed = true
            }
        }
        var ranks: [String: Int] = [:]
        for (i, id) in order.enumerated() { ranks[id] = i }
        return ranks
    }

    /// The domain bandit's population prior p_d per level-1 node: the mean server prior of
    /// completion over the candidates of that domain (at least `firstSessionBanditPriorMinItems`
    /// with evidence); domains without enough data keep the flat prior.
    static func banditPriors(_ candidates: [FeedItem], tree: FeedTopicTree) -> [Int: Double] {
        guard tree.count > 0 else { return [:] }
        var sums: [Int: (Double, Int)] = [:]
        for item in candidates where item.kind.isContent {
            guard let priors = item.priors, priors.n > 0 else { continue }
            let nodes = tree.resolve(item.topics, fallback: item.topic)
            guard let top = nodes.max(by: { $0.w < $1.w }), let root = tree.level1(of: top.id) else { continue }
            let s = sums[root] ?? (0, 0)
            sums[root] = (s.0 + min(1, max(0, priors.complete)), s.1 + 1)
        }
        var out: [Int: Double] = [:]
        for (root, s) in sums where s.1 >= max(1, Tuning.firstSessionBanditPriorMinItems) { out[root] = s.0 / Double(s.1) }
        return out
    }
}
