//
//  FeedSession.swift
//  Okiri
//
//  FE-9 (build plan §2.4 "Session layer", §2.6): what the feed learns within one
//  sitting. A session affinity per topic-tree node S(t), written with the same
//  signals and spread rule as long-term taste and halving every
//  `feedSessionHalfLifeCards` content cards; the recent content outcomes; the
//  bored detector (`feedBoredSkipRun` fast skips in a row) and the struggle
//  detector (`tasteStruggleTooHardCount` too-hard signals within
//  `tasteStruggleWindowCards` cards, then the easy class for
//  `feedStruggleEasyCards` cards). After `feedSessionIdleResetMinutes` without a
//  card the session starts afresh. Never persisted: it lives with the feed model.
//  Pure value type, view-free.
//

import Foundation

/// One content card's outcome as the session detectors read it.
nonisolated struct FeedSessionOutcome: Hashable, Sendable {
    let fastSkip: Bool
    let tooHard: Bool
}

nonisolated struct FeedSession: Hashable, Sendable {
    /// Session affinity per node (already decayed per card), −1…1.
    private(set) var nodeAffinity: [Int: Double] = [:]
    /// Content cards that left the screen this session.
    private(set) var contentCards = 0
    /// The newest outcomes, oldest first (at most `tasteSessionRecentCap`).
    private(set) var recent: [FeedSessionOutcome] = []
    /// Cards still to prefer the easy class after a struggle.
    private(set) var easyCardsLeft = 0
    /// When the session last saw a card or a signal.
    private(set) var lastActivity: Date? = nil

    init() {}

    // MARK: Reading

    func value(_ id: Int) -> Double { nodeAffinity[id] ?? 0 }

    /// `feedBoredSkipRun` fast skips in a row.
    var isBored: Bool {
        let run = Tuning.feedBoredSkipRun
        guard run > 0, recent.count >= run else { return false }
        return recent.suffix(run).allSatisfy(\.fastSkip)
    }

    var isStruggling: Bool { easyCardsLeft > 0 }

    var state: TasteSessionState {
        TasteSessionState(contentCards: contentCards, isBored: isBored, isStruggling: isStruggling,
                          easyCardsLeft: easyCardsLeft)
    }

    /// True when a session at `now` would start afresh.
    func isIdle(at now: Date) -> Bool {
        guard let lastActivity else { return false }
        return now.timeIntervalSince(lastActivity) > Tuning.feedSessionIdleResetMinutes * 60
    }

    // MARK: Writing

    /// Marks activity at `now`, starting a new session first when the last one went idle.
    mutating func touch(_ now: Date) {
        if isIdle(at: now) { self = FeedSession() }
        lastActivity = max(lastActivity ?? now, now)
    }

    /// A content-card signal: the same effect long-term taste gets, on the session layer.
    /// `neutral` is the learner's usual dwell for the kind (`FeedTaste.dwellNeutral`).
    mutating func learn(_ signal: FeedSignal, features f: TasteItemFeatures, fit: TasteFitClass = .unknown,
                        neutral: Double = Tuning.feedTasteWatchedNeutralFraction, tree: FeedTopicTree, now: Date) {
        touch(now)
        guard f.kind.isContent, f.fallbackTopic != .learning else { return }
        let delta = TasteEffect.of(signal, fit: fit, neutral: neutral).topic
        guard delta != 0 else { return }
        for t in tree.resolve(f.topics, fallback: f.fallbackTopic) {
            for (node, d) in FeedTopicSpread.writes(delta: delta * t.w, to: t.id, in: tree) {
                let next = min(1, max(-1, value(node) + d))
                nodeAffinity[node] = abs(next) < Tuning.tasteForgetBelow ? nil : next
            }
        }
    }

    /// A content card left the screen: the session layer decays by one card and the
    /// detectors read the outcome.
    mutating func contentCardLeft(_ outcome: FeedSessionOutcome, now: Date) {
        touch(now)
        contentCards += 1
        let halfLife = Tuning.feedSessionHalfLifeCards
        if halfLife > 0 {
            let k = pow(0.5, 1 / halfLife)
            nodeAffinity = nodeAffinity.compactMapValues { v in
                let next = v * k
                return abs(next) < Tuning.tasteForgetBelow ? nil : next
            }
        }
        if easyCardsLeft > 0 { easyCardsLeft -= 1 }
        recent.append(outcome)
        if recent.count > Tuning.tasteSessionRecentCap { recent.removeFirst(recent.count - Tuning.tasteSessionRecentCap) }
        let window = recent.suffix(Tuning.tasteStruggleWindowCards)
        if outcome.tooHard, window.filter(\.tooHard).count >= Tuning.tasteStruggleTooHardCount {
            easyCardsLeft = Tuning.feedStruggleEasyCards
        }
    }

    /// The session's most positive nodes (strongest first), for a request's merged topics.
    func top(_ limit: Int) -> [FeedNodeAffinity] {
        nodeAffinity.sorted { abs($0.value) != abs($1.value) ? abs($0.value) > abs($1.value) : $0.key < $1.key }
            .prefix(max(0, limit))
            .map { FeedNodeAffinity(id: $0.key, a: $0.value) }
    }
}
