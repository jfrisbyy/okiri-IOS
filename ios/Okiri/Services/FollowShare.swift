//
//  FollowShare.swift
//  Okiri
//
//  FE-22 (build plan §2.5, "Follow share"; owner decision, 7 December 2026 evening:
//  follows "get a guaranteed share of the feed"): while the candidates hold unseen
//  items from what the learner follows (a channel, an outlet, a topic node), at
//  least `Tuning.feedFollowShare` of content cards come from follows. The rule is a
//  slot schedule over the whole feed, so the share holds across pages:
//
//   • a slot is a FOLLOW slot when placing anything else would leave the followed
//     content below the share (followed < share × (content + 1)); the composer then
//     takes the best followed candidate that satisfies every other rule;
//   • every other slot prefers what the learner does NOT follow, so follows hold their
//     share without crowding out the rest of the feed (and the share is what the FE-1
//     gate measures: within ±0.05);
//   • when nothing else qualifies, a followed item may still fill a slot while the
//     followed content stays at or under `Tuning.feedFollowShareMax`.
//
//  Creator spacing, the kind run, the news share and the domain window still apply
//  to followed items exactly as to any other (the composer's own rules). A follow
//  with nothing unseen left simply yields its slots (no follow slot can be filled,
//  so the composer takes the next best card).
//
//  Pure and view-free: built once per compose from the feed as it stands.
//

import Foundation

nonisolated struct FollowShare: Sendable {
    /// What a slot asks for.
    enum Want: Sendable, Equatable {
        /// The share is behind: a followed item first.
        case follow
        /// The share is met: anything else first.
        case other
    }

    let list: FollowList
    let tree: FeedTopicTree
    /// Followed content cards in the feed so far.
    private(set) var followed: Int
    /// Content cards in the feed so far.
    private(set) var content: Int
    let share: Double
    let shareMax: Double

    /// The rule for a feed that already holds `feed` (nil when the learner follows nothing).
    init?(list: FollowList, tree: FeedTopicTree, feed: [FeedItem],
          share: Double = Tuning.feedFollowShare, shareMax: Double = Tuning.feedFollowShareMax) {
        guard !list.isEmpty, share > 0 else { return nil }
        self.list = list
        self.tree = tree
        self.share = min(1, share)
        self.shareMax = max(self.share, min(1, shareMax))
        let shown = feed.filter { $0.kind.isContent }
        content = shown.count
        followed = shown.filter { list.follows($0, tree: tree) }.count
    }

    /// Whether a card comes from a follow.
    func isFollowed(_ item: FeedItem) -> Bool { list.follows(item, tree: tree) }

    /// What the next content slot asks for.
    var want: Want { Double(followed) < share * Double(content + 1) ? .follow : .other }

    /// Whether a followed item may take a slot that asked for something else.
    var followedMayFill: Bool { Double(followed + 1) <= shareMax * Double(content + 1) }

    /// The followed share of content so far (nil before any content).
    var delivered: Double? { content == 0 ? nil : Double(followed) / Double(content) }

    /// A content card was placed.
    mutating func placed(_ item: FeedItem) {
        guard item.kind.isContent else { return }
        content += 1
        if isFollowed(item) { followed += 1 }
    }

    /// The index to place next among `candidates` (in the composer's preference order):
    /// `pick` is the composer's own rule-checked choice within a subset of positions.
    /// Follow slots try followed candidates first; other slots try the rest first; then
    /// the composer's choice over everything, unless that would put a followed item over
    /// `shareMax` while something else could go.
    func choose(among candidates: [FeedItem], pick: ([Int]) -> Int?) -> Int? {
        let all = Array(candidates.indices)
        let followedPositions = all.filter { isFollowed(candidates[$0]) }
        let otherPositions = all.filter { !isFollowed(candidates[$0]) }
        switch want {
        case .follow:
            if let i = pick(followedPositions) { return i }
            return pick(otherPositions) ?? pick(all)
        case .other:
            if let i = pick(otherPositions) { return i }
            return followedMayFill ? pick(all) : nil
        }
    }
}
