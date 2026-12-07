//
//  FeedTaste.swift
//  FluentFrenchIOS
//
//  What the For You feed has learned about the learner: an affinity per topic,
//  the card kinds they hid, whether they asked to be stretched, the cards they
//  recently saw and liked, and the topics and creators they said they are not
//  interested in. Every signal moves it by a delta held in `Tuning` (MARK: Feed),
//  clamped to `Tuning.feedTasteAffinityRange`.
//
//  Codable with every field optional on decode, so a save written by an older
//  build (or by a later one with topics this build does not know) always loads.
//  Persisted with the store's LOCAL state only (not the cloud snapshot yet).
//

import Foundation

/// One thing the learner did with a card.
nonisolated enum FeedSignal: Hashable, Sendable {
    /// Left a video card having watched this fraction (0…1) of its window.
    case watched(fraction: Double)
    /// Swiped past within `Tuning.feedFastSkipSeconds`.
    case skippedFast
    case liked
    case unliked
    case saved
    case unsaved
    /// "Not interested" in the details sheet.
    case notInterested
    /// Opened the full video or the full article.
    case openedFull
    /// Tapped a subtitle word to look it up.
    case lookedUpWord

    /// What leaving a card says: a fast skip of any content card under
    /// `Tuning.feedFastSkipSeconds`, otherwise the fraction of a video card's
    /// window watched; nothing for practice cards or a news card read normally.
    static func onExit(item: FeedItem, dwellSeconds: Double, watchedSeconds: Double?) -> FeedSignal? {
        guard item.kind.isContent else { return nil }
        if dwellSeconds < Tuning.feedFastSkipSeconds { return .skippedFast }
        guard item.kind.isVideo, let watchedSeconds, item.playWindow != nil else { return nil }
        return .watched(fraction: item.watchedFraction(seconds: watchedSeconds))
    }
}

/// One bar of "What it learned about you".
nonisolated struct FeedTopicAffinity: Hashable, Sendable, Identifiable {
    let topic: FeedTopic
    /// −1…1 (`Tuning.feedTasteAffinityRange`).
    let affinity: Double
    var id: String { topic.rawValue }
    /// 0…1 for drawing a bar.
    var barFraction: Double {
        let range = Tuning.feedTasteAffinityRange
        let span = range.upperBound - range.lowerBound
        guard span > 0 else { return 0 }
        return min(1, max(0, (affinity - range.lowerBound) / span))
    }
}

nonisolated struct FeedTaste: Codable, Hashable, Sendable {
    /// Affinity per topic, −1…1. Missing = 0 (neutral).
    private(set) var topicAffinity: [FeedTopic: Double] = [:]
    /// Card kinds the learner turned off in feed settings.
    var hiddenKinds: Set<FeedKind> = []
    /// "Stretch me": rank a level above the learner's best instead of at it.
    var stretch: Bool = false
    /// Card ids recently shown, oldest first, capped at `Tuning.feedSeenCap`.
    private(set) var recentlySeen: [String] = []
    /// Card ids the learner liked, oldest first, capped at `Tuning.feedLikedCap`.
    private(set) var likedIds: [String] = []
    /// Topics muted after repeated "not interested" (affinity at the mute threshold).
    private(set) var notInterestedTopics: Set<FeedTopic> = []
    /// Creators (`FeedSource.creatorKey`) the learner is not interested in.
    private(set) var notInterestedCreators: Set<String> = []
    /// The level the feed last celebrated (or first saw): a level-up progress card
    /// appears when the learner's level rises above it. Nil until the first build.
    var levelBaseline: CEFRLevel? = nil

    init() {}

    // MARK: Reading

    func affinity(for topic: FeedTopic) -> Double { topicAffinity[topic] ?? 0 }

    func hasSeen(_ id: String) -> Bool { recentlySeen.contains(id) }

    func isLiked(_ id: String) -> Bool { likedIds.contains(id) }

    /// Whether a kind is turned off. The Today card never is (`FeedKind.isHideable`).
    func isHidden(_ kind: FeedKind) -> Bool { kind.isHideable && hiddenKinds.contains(kind) }

    /// Whether a card may be shown at all: its kind is on, its topic is not
    /// muted, and its creator is not one the learner turned down.
    func allows(_ item: FeedItem) -> Bool {
        guard !isHidden(item.kind) else { return false }
        guard !notInterestedTopics.contains(item.topic) else { return false }
        if item.kind.isContent && notInterestedCreators.contains(item.source.creatorKey) { return false }
        return true
    }

    /// Topics the feed has learned something about, strongest first (the
    /// feed-settings bars). Neutral topics are left out.
    var learnedTopics: [FeedTopicAffinity] {
        FeedTopic.tasteTopics
            .compactMap { topic -> FeedTopicAffinity? in
                guard let value = topicAffinity[topic], value != 0 else { return nil }
                return FeedTopicAffinity(topic: topic, affinity: value)
            }
            .sorted { $0.affinity != $1.affinity ? $0.affinity > $1.affinity : $0.topic.rawValue < $1.topic.rawValue }
    }

    // MARK: Learning

    /// Apply one signal. Practice cards (quick checks, speaking prompts) are not
    /// a taste: only likes reach them, so the heart stays filled.
    mutating func record(_ signal: FeedSignal, item: FeedItem) {
        switch signal {
        case .liked:
            if !likedIds.contains(item.id) {
                likedIds.append(item.id)
                if likedIds.count > Tuning.feedLikedCap { likedIds.removeFirst(likedIds.count - Tuning.feedLikedCap) }
            }
        case .unliked:
            likedIds.removeAll { $0 == item.id }
        default:
            break
        }
        guard item.kind.isContent, item.topic != .learning else { return }
        switch signal {
        case .watched(let fraction):
            let f = min(1, max(0, fraction.isFinite ? fraction : 0))
            adjust(item.topic, by: Tuning.feedTasteWatchedWeight * (f - Tuning.feedTasteWatchedNeutralFraction))
        case .skippedFast:
            adjust(item.topic, by: Tuning.feedTasteSkipDelta)
        case .liked:
            adjust(item.topic, by: Tuning.feedTasteLikeDelta)
        case .unliked:
            adjust(item.topic, by: -Tuning.feedTasteLikeDelta)
        case .saved:
            adjust(item.topic, by: Tuning.feedTasteSaveDelta)
        case .unsaved:
            adjust(item.topic, by: -Tuning.feedTasteSaveDelta)
        case .notInterested:
            let creator = item.source.creatorKey
            if !creator.isEmpty && item.source.platform != .okiri { notInterestedCreators.insert(creator) }
            adjust(item.topic, by: Tuning.feedTasteNotInterestedDelta)
            if affinity(for: item.topic) <= Tuning.feedTasteTopicMuteThreshold {
                notInterestedTopics.insert(item.topic)
            }
        case .openedFull:
            adjust(item.topic, by: Tuning.feedTasteOpenedFullDelta)
        case .lookedUpWord:
            adjust(item.topic, by: Tuning.feedTasteLookupDelta)
        }
    }

    /// Remember a card was shown, keeping the newest `Tuning.feedSeenCap`.
    mutating func markSeen(_ id: String) {
        recentlySeen.removeAll { $0 == id }
        recentlySeen.append(id)
        if recentlySeen.count > Tuning.feedSeenCap {
            recentlySeen.removeFirst(recentlySeen.count - Tuning.feedSeenCap)
        }
    }

    /// Forget what was learned: affinities, seen and liked cards, muted topics and
    /// creators. The learner's own settings (hidden kinds, stretch) and the level
    /// baseline stay.
    mutating func reset() {
        topicAffinity = [:]
        recentlySeen = []
        likedIds = []
        notInterestedTopics = []
        notInterestedCreators = []
    }

    private mutating func adjust(_ topic: FeedTopic, by delta: Double) {
        guard delta.isFinite else { return }
        let range = Tuning.feedTasteAffinityRange
        let next = min(range.upperBound, max(range.lowerBound, affinity(for: topic) + delta))
        topicAffinity[topic] = next
    }

    // MARK: Codable (raw strings, every field optional; unknown values dropped)

    private enum CodingKeys: String, CodingKey {
        case topicAffinity, hiddenKinds, stretch, recentlySeen, likedIds, notInterestedTopics, notInterestedCreators
        case levelBaseline
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let range = Tuning.feedTasteAffinityRange
        let rawAffinity = (try? c.decodeIfPresent([String: Double].self, forKey: .topicAffinity)) ?? [:]
        var affinity: [FeedTopic: Double] = [:]
        for (raw, value) in rawAffinity {
            guard let topic = FeedTopic(rawValue: raw), value.isFinite else { continue }
            affinity[topic] = min(range.upperBound, max(range.lowerBound, value))
        }
        topicAffinity = affinity
        let rawKinds = (try? c.decodeIfPresent([String].self, forKey: .hiddenKinds)) ?? []
        hiddenKinds = Set(rawKinds.compactMap { FeedKind(rawValue: $0) }.filter { $0.isHideable })
        stretch = (try? c.decodeIfPresent(Bool.self, forKey: .stretch)) ?? false
        recentlySeen = Array(((try? c.decodeIfPresent([String].self, forKey: .recentlySeen)) ?? []).suffix(Tuning.feedSeenCap))
        likedIds = Array(((try? c.decodeIfPresent([String].self, forKey: .likedIds)) ?? []).suffix(Tuning.feedLikedCap))
        let rawTopics = (try? c.decodeIfPresent([String].self, forKey: .notInterestedTopics)) ?? []
        notInterestedTopics = Set(rawTopics.compactMap { FeedTopic(rawValue: $0) })
        notInterestedCreators = Set((try? c.decodeIfPresent([String].self, forKey: .notInterestedCreators)) ?? [])
        let rawBaseline = (try? c.decodeIfPresent(String.self, forKey: .levelBaseline)) ?? nil
        levelBaseline = rawBaseline.flatMap { CEFRLevel(rawValue: $0) }
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        var rawAffinity: [String: Double] = [:]
        for (topic, value) in topicAffinity { rawAffinity[topic.rawValue] = value }
        try c.encode(rawAffinity, forKey: .topicAffinity)
        try c.encode(hiddenKinds.map { $0.rawValue }.sorted(), forKey: .hiddenKinds)
        try c.encode(stretch, forKey: .stretch)
        try c.encode(recentlySeen, forKey: .recentlySeen)
        try c.encode(likedIds, forKey: .likedIds)
        try c.encode(notInterestedTopics.map { $0.rawValue }.sorted(), forKey: .notInterestedTopics)
        try c.encode(notInterestedCreators.sorted(), forKey: .notInterestedCreators)
        try c.encodeIfPresent(levelBaseline?.rawValue, forKey: .levelBaseline)
    }
}
