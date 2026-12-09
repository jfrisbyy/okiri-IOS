//
//  FeedTaste.swift
//  Okiri
//
//  What the For You feed has learned about the learner: an affinity per topic,
//  the card kinds they hid, whether they asked to be stretched, the cards they
//  recently saw and liked, and the topics and creators they said they are not
//  interested in. Every signal moves it by a delta held in `Tuning` (MARK: Feed),
//  clamped to `Tuning.feedTasteAffinityRange`.
//
//  FE-9, taste v2 (build plan §2.4, §2.6, FE-9; pass 3 music decisions of
//  8 December 2026). On top of the level-1 view above (`topicAffinity`, which the
//  "What it learned about you" bars and today's ranker read), taste learns:
//   • node affinity on the topic tree, written with the spread rule (the node and
//     `feedTasteParentShare` of the delta on its parent, never the siblings) and
//     decayed lazily (half-life `feedTasteHalfLifeDays`, from a per-node time). A
//     node keeps evidence (the deltas and the impressions they came from), each
//     impression written net of what this learner usually gives a card of that
//     kind; its affinity is the shrunk mean (`TasteNodeEvidence`). Plain running
//     sums made every node the learner was shown "liked" (the FE-1 component gate
//     measured recall at chance with them);
//   • creator and outlet affinity, and format affinity per card kind (learning
//     card kinds too: answered raises, scrolled past lowers);
//   • music: the appetite for music (music cards' engagement against the learner's
//     mean), how much music they want overall (the prior share scaled by the
//     appetite), and the artists they like; the genres are the music nodes of the
//     node affinity;
//   • the domain bandit (Beta per level-1 node, design §7.1's update table);
//   • the difficulty tolerance τ, which skips on cards above the window, "too
//     hard / too easy" answers, translation toggles and heavy word taps move;
//   • recent "not interested" marks (level-2 nodes and creators) for P̂n.
//  It learns from dwell (watched and read fractions), replays, fast skips, likes,
//  saves, shares, taps (opening the full item) and follows. A skip on a card
//  above the learner's window counts for taste at `feedSkipBelowWindowTasteFactor`
//  and becomes a difficulty signal (§2.6). A word tap is never a taste signal.
//  `TasteSnapshot` reads all of it for the scorer (`TasteContract.swift`).
//
//  Codable with every field optional on decode, so a save written by an older
//  build (or by a later one with topics this build does not know) always loads.
//  Persisted per target language (`LanguageKeyed`, FE-21) with the store's local
//  state; `merged(with:)` is the account mirror's merge (newest entry wins).
//

import Foundation

/// Captured when an engagement starts. The activation changes even when the
/// learner switches away from this target and later returns.
nonisolated struct FeedTasteScope: Hashable, Sendable {
    nonisolated enum Context: Hashable, Sendable {
        case personal
        case school(classID: String)
    }

    let learnerID: String
    let targetLanguageCode: String
    let context: Context
    let activationID: UUID
}

/// A catalogue engagement qualified by the producer. Contains no query text,
/// search result impressions, or inferred interests.
nonisolated struct ScopedFeedTasteSignal: Sendable {
    nonisolated enum Engagement: Sendable {
        case searchResult(topics: [FeedTopicWeight])
        case hashtag(topics: [FeedTopicWeight])
        case sourceOpen(item: FeedItem)
    }

    let id: String
    let scope: FeedTasteScope
    let contentTargetLanguageCode: String
    let isEligible: Bool
    let isQualified: Bool
    let occurredAt: Date
    let expiresAt: Date
    let engagement: Engagement
}

/// Device-local settings copied from an explicit declaration when starting
/// another personal target. Kept outside the learned taste and account mirror.
nonisolated struct DeclaredFeedInterests: Codable, Sendable {
    private static let broadTopics: Set<FeedTopic> = [
        .music, .entertainment, .comedy, .film, .gaming, .sports, .travel, .science, .technology,
    ]

    private(set) var declaration: Set<FeedTopic> = []
    private(set) var targetSeeds: [String: Set<FeedTopic>] = [:]

    static func availableTopics(in tree: FeedTopicTree) -> [FeedTopic] {
        FeedTopic.allCases.filter { topic in
            guard broadTopics.contains(topic), let node = tree.level1Node(for: topic) else { return false }
            return tree.isTaste(node) && !tree.isSensitive(node)
        }
    }

    mutating func declare(_ topics: Set<FeedTopic>, tree: FeedTopicTree) {
        declaration = topics.intersection(Self.availableTopics(in: tree))
    }

    mutating func startTarget(_ code: String) {
        guard targetSeeds[code] == nil else { return }
        targetSeeds[code] = declaration
    }
}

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
    /// Tapped a subtitle word to look it up: a difficulty signal, never taste (FE-9).
    case lookedUpWord
    /// FE-9: shared the card (the share sheet completed).
    case shared
    /// FE-9: the card's window played again (loops beyond the first play).
    case rewatched(loops: Int)
    /// FE-9: left a news card after reading it this far (dwell ÷ `tasteNewsReadFullSeconds`).
    case read(fraction: Double)
    /// FE-9: "Too hard" / "Too easy" (the difficulty chip or the ⋯ sheet).
    case tooHard
    case tooEasy
    /// FE-9: the native-language subtitles turned on or off.
    case translateToggled(on: Bool)
    /// FE-9: a learning card scrolled past unanswered, or answered.
    case learningCardSkipped(kind: FeedKind)
    case learningCardAnswered(kind: FeedKind)
    /// FE-9: the learner followed or unfollowed the card's creator or outlet (FE-22 owns the list).
    case followed
    case unfollowed
    /// Wave 5 (source pages): opened the card's source page — a light taste signal, lighter than a follow.
    case openedSource

    /// What leaving a card says: a fast skip of any content card under
    /// `Tuning.feedFastSkipSeconds`, otherwise the fraction of a video card's
    /// window watched; nothing for practice cards or a news card read normally.
    static func onExit(item: FeedItem, dwellSeconds: Double, watchedSeconds: Double?,
                       usefulFrameConfirmed: Bool = false) -> FeedSignal? {
        guard item.kind.isContent else { return nil }
        // A video left without playback evidence cannot distinguish waiting for a
        // frame from disinterest.
        if item.kind.isVideo && !usefulFrameConfirmed && !hasPlayback(watchedSeconds) { return nil }
        if dwellSeconds < Tuning.feedFastSkipSeconds { return .skippedFast }
        guard item.kind.isVideo, hasPlayback(watchedSeconds), let watchedSeconds, item.playWindow != nil else { return nil }
        return .watched(fraction: item.attentionFraction(seconds: watchedSeconds))
    }

    static func hasPlayback(_ watchedSeconds: Double?) -> Bool {
        guard let watchedSeconds else { return false }
        return watchedSeconds.isFinite && watchedSeconds > 0
    }

    /// FE-9: what a news card read normally says (dwell, not a skip): nil below
    /// `Tuning.tasteNewsReadMinSeconds` or for anything but news.
    static func onNewsExit(item: FeedItem, dwellSeconds: Double) -> FeedSignal? {
        guard item.kind == .news, dwellSeconds >= Tuning.tasteNewsReadMinSeconds,
              Tuning.tasteNewsReadFullSeconds > 0 else { return nil }
        return .read(fraction: min(1, dwellSeconds / Tuning.tasteNewsReadFullSeconds))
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

// MARK: - Taste v2 value types

/// One learned value with the time it was last written; read through lazy decay.
nonisolated struct TasteAffinityEntry: Hashable, Sendable {
    /// The value as of `at`, −1…1.
    var value: Double
    var at: Date

    /// The value decayed to `now` (half-life in days; ≤ 0 means no decay).
    func value(at now: Date, halfLifeDays: Double = Tuning.feedTasteHalfLifeDays) -> Double {
        guard halfLifeDays > 0 else { return value }
        let days = max(0, now.timeIntervalSince(at) / 86_400)
        return value * pow(0.5, days / halfLifeDays)
    }

    /// `delta` added to the decayed value, clamped to −1…1, stamped `now`.
    func adding(_ delta: Double, now: Date, halfLifeDays: Double = Tuning.feedTasteHalfLifeDays) -> TasteAffinityEntry {
        let next = min(1, max(-1, value(at: now, halfLifeDays: halfLifeDays) + delta))
        return TasteAffinityEntry(value: next, at: max(at, now))
    }
}

/// A topic node's evidence: the signals' topic deltas summed, and the impressions
/// they came from (a card leaving the screen is one impression; a like, save or
/// share adds to the sum only), both decayed lazily from `at`. Each impression is
/// written net of what this learner usually gives a card of that kind (the kind's
/// mean delta per impression, `FeedTaste.kindTotals`), so the node's affinity, its
/// shrunk mean (`value`), reads "liked more than this learner usually likes": a node
/// is not liked merely because it was shown often, nor because of its format.
nonisolated struct TasteNodeEvidence: Hashable, Sendable {
    var sum: Double
    var weight: Double
    var at: Date
    /// Of `weight`, the impressions whose deltas were written RAW, per card kind (engine
    /// audit A1). The learner's usual delta for the kind is taken off when the node is
    /// READ (`FeedTaste.centred`), so the order of events no longer matters. Weight not
    /// listed here was written already centred (saves from before this field).
    var kinds: [FeedKind: Double] = [:]

    static func empty(_ now: Date) -> TasteNodeEvidence { TasteNodeEvidence(sum: 0, weight: 0, at: now) }

    /// Both totals decayed to `now` (half-life `feedTasteHalfLifeDays`).
    func decayed(to now: Date) -> TasteNodeEvidence {
        let halfLife = Tuning.feedTasteHalfLifeDays
        guard halfLife > 0, now > at else { return self }
        let k = pow(0.5, now.timeIntervalSince(at) / 86_400 / halfLife)
        return TasteNodeEvidence(sum: sum * k, weight: weight * k, at: now, kinds: kinds.mapValues { $0 * k })
    }

    /// A write: decayed to `now`, then the delta and impressions added.
    func adding(_ delta: Double, impressions: Double, kind: FeedKind? = nil, now: Date) -> TasteNodeEvidence {
        var next = decayed(to: now)
        next.sum += delta.isFinite ? delta : 0
        let seen = max(0, impressions.isFinite ? impressions : 0)
        next.weight += seen
        if let kind, seen > 0 { next.kinds[kind, default: 0] += seen }
        next.at = max(at, now)
        return next
    }

    /// The affinity −1…1 against the learner's mean delta per impression `mean`.
    func value(mean: Double, scale: Double = Tuning.tasteNodeMeanScale,
               shrink: Double = Tuning.tasteNodeEvidenceShrink) -> Double {
        let v = scale * (sum - mean * weight) / (weight + max(1e-9, shrink))
        return min(1, max(-1, v))
    }
}

/// A domain's bandit evidence (design §7.1): learned successes and failures; the
/// prior is added when the bandit is read (`TasteSnapshot`).
nonisolated struct TasteBeta: Hashable, Sendable {
    var successes: Double = 0
    var failures: Double = 0

    var evidence: Double { successes + failures }

    /// Adds outcomes; past `tasteBanditEvidenceCap` both shrink in proportion, so
    /// old evidence gives way to new.
    mutating func add(successes s: Double, failures f: Double) {
        successes += max(0, s.isFinite ? s : 0)
        failures += max(0, f.isFinite ? f : 0)
        let cap = Tuning.tasteBanditEvidenceCap
        if cap > 0, evidence > cap {
            let k = cap / evidence
            successes *= k
            failures *= k
        }
    }
}

/// A recent "not interested": the level-2 nodes and the creator it named (P̂n's nearBlocked).
nonisolated struct TasteNotInterestedMark: Hashable, Sendable {
    let nodes: [Int]
    let creatorKey: String
    let at: Date
    /// The card's level-1 topic (nil on marks saved before the field): what a domain mute counts.
    var topic: FeedTopic? = nil
}

/// What one signal does to taste v2 (design §7.1's table, build plan §2.6).
nonisolated struct TasteEffect: Hashable, Sendable {
    /// Delta on the item's nodes (spread to parents).
    var topic: Double = 0
    var creator: Double = 0
    var format: Double = 0
    /// Bandit successes and failures.
    var alpha: Double = 0
    var beta: Double = 0
    /// Engagement −1…1: moves the music appetite on music items; a positive one also
    /// counts toward how much of what the learner enjoys is music.
    var engagement: Double = 0
    /// Difficulty tolerance change.
    var tolerance: Double = 0

    /// The effect of a content-card signal, given where the card sat for the learner.
    /// `neutral` is the dwell that says nothing: this learner's usual watched (or read)
    /// fraction for the kind (`FeedTaste.dwellNeutral`), so a learner who finishes
    /// everything does not like every topic they are shown (dwell is read as surprise).
    static func of(_ signal: FeedSignal, fit: TasteFitClass,
                   neutral: Double = Tuning.feedTasteWatchedNeutralFraction) -> TasteEffect {
        let neutral = min(Tuning.tasteDwellNeutralRange.upperBound, max(Tuning.tasteDwellNeutralRange.lowerBound,
                                                                         neutral.isFinite ? neutral : Tuning.feedTasteWatchedNeutralFraction))
        func dwell(_ fraction: Double) -> TasteEffect {
            let f = min(1, max(0, fraction.isFinite ? fraction : 0))
            let scaled = (f - neutral) / max(1e-9, f >= neutral ? 1 - neutral : neutral)   // −1…1
            var e = TasteEffect()
            e.topic = Tuning.feedTasteWatchedWeight * (f - neutral)
            e.creator = Tuning.feedCreatorDeltaWatched * scaled
            e.format = Tuning.feedFormatDelta * scaled
            e.alpha = f >= Tuning.tasteCompleteFraction ? 1 : 0
            // Engine audit A6: leaving almost at once is the commonest real skip, and the
            // bandit never saw it (β only under two seconds of dwell).
            e.beta = f < Tuning.tasteBanditLeftEarlyFraction ? 1 : 0
            e.engagement = scaled >= 0 ? scaled : scaled * Tuning.tasteSkipEngagement
            return e
        }
        var e = TasteEffect()
        switch signal {
        case .watched(let fraction), .read(let fraction):
            return dwell(fraction)
        case .skippedFast:
            // §2.6: a skip on a card above the window is mostly "too hard", not "boring".
            let k = fit.isBelowWindow ? Tuning.feedSkipBelowWindowTasteFactor : 1
            e.topic = Tuning.feedTasteSkipDelta * k
            e.creator = Tuning.feedCreatorDeltaSkip * k
            e.format = -Tuning.feedFormatDelta * k
            e.beta = k
            e.engagement = -Tuning.tasteSkipEngagement * k
            e.tolerance = fit.isBelowWindow ? -Tuning.feedToleranceStep : 0
        case .liked:
            e.topic = Tuning.feedTasteLikeDelta
            e.creator = Tuning.feedCreatorDeltaWatched
            e.alpha = 1
            e.engagement = 1
        case .unliked:
            e.topic = -Tuning.feedTasteLikeDelta
            e.creator = -Tuning.feedCreatorDeltaWatched
        case .saved:
            e.topic = Tuning.feedTasteSaveDelta
            e.creator = Tuning.feedCreatorDeltaWatched
            e.alpha = 2
            e.engagement = 1
        case .unsaved:
            e.topic = -Tuning.feedTasteSaveDelta
            e.creator = -Tuning.feedCreatorDeltaWatched
        case .shared:
            e.topic = Tuning.feedTasteShareDelta
            e.creator = Tuning.feedCreatorDeltaWatched
            e.alpha = 2
            e.engagement = 1
        case .rewatched(let loops):
            let n = Double(min(max(loops, 0), Tuning.tasteRewatchMaxLoops))
            guard n > 0 else { return e }
            e.topic = Tuning.feedTasteRewatchDelta * n
            e.creator = Tuning.feedCreatorDeltaWatched * n
            e.format = Tuning.feedFormatDelta
            e.alpha = 1
            e.engagement = 1
        case .notInterested:
            e.topic = Tuning.feedTasteNotInterestedDelta
            e.creator = -2   // clamps to −1
            e.beta = Tuning.tasteBanditNotInterestedFailures
            e.engagement = -1
        case .openedFull:
            e.topic = Tuning.feedTasteOpenedFullDelta
            e.creator = Tuning.feedCreatorDeltaWatched * Tuning.tasteOpenedFullCreatorShare
            e.alpha = 1
            e.engagement = 1
        case .followed:
            e.topic = Tuning.tasteFollowTopicDelta
            e.creator = 2      // clamps to 1; the follow itself is read from the follow list
            e.alpha = 2
            e.engagement = 1
        case .unfollowed:
            e.creator = -Tuning.tasteFollowTopicDelta
        case .openedSource:
            e.topic = Tuning.sourcePageTopicDelta
            e.creator = Tuning.sourcePageCreatorDelta
        case .tooHard:
            e.tolerance = -Tuning.feedToleranceStep
        case .tooEasy:
            e.tolerance = Tuning.feedToleranceStep
        case .translateToggled(let on):
            e.tolerance = (on ? -1 : 1) * Tuning.tasteToleranceTranslateStep
        case .lookedUpWord, .learningCardSkipped, .learningCardAnswered:
            break
        }
        return e
    }
}

nonisolated struct FeedTaste: Codable, Hashable, Sendable {
    /// Affinity per topic, −1…1. Missing = 0 (neutral).
    private(set) var topicAffinity: [FeedTopic: Double] = [:]
    /// Card kinds the learner turned off in feed settings.
    var hiddenKinds: Set<FeedKind> = []
    /// "Stretch me": rank a level above the learner's best instead of at it.
    var stretch: Bool = false
    /// Even a choice that matches a default is a personal target's own preference.
    private(set) var hasExplicitFeedPreference = false
    /// Card ids recently shown, oldest first, capped at `Tuning.feedSeenCap`.
    private(set) var recentlySeen: [String] = []
    /// Card ids the learner liked, oldest first, capped at `Tuning.feedLikedCap`.
    private(set) var likedIds: [String] = []
    /// YouTube video ids the player refused on this device (docs/unavailable-videos.md),
    /// oldest first, capped at `Tuning.feedUnplayableCap`: never shown again, and sent to
    /// the server as exclusions. Not taste: a reset keeps it, and it stays this device's.
    private(set) var unplayableVideoIds: [String] = []
    /// Topics muted after repeated "not interested" (affinity at the mute threshold).
    private(set) var notInterestedTopics: Set<FeedTopic> = []
    /// Creators (`FeedSource.creatorKey`) the learner is not interested in.
    private(set) var notInterestedCreators: Set<String> = []
    /// The level the feed last celebrated (or first saw): a level-up progress card
    /// appears when the learner's level rises above it. Nil until the first build.
    var levelBaseline: CEFRLevel? = nil

    // MARK: Taste v2 (FE-9)

    /// Long-term evidence per topic-tree node (lazy decay); read with `nodeValue`.
    private(set) var nodeEvidence: [Int: TasteNodeEvidence] = [:]
    /// The learner's own totals per content kind over every signal (each item counted
    /// once, not spread): the mean delta per impression an impression is written against.
    private(set) var kindTotals: [FeedKind: TasteNodeEvidence] = [:]
    /// Creator and outlet affinity by `TasteItemFeatures.creatorKey`.
    private(set) var creatorAffinity: [String: TasteAffinityEntry] = [:]
    /// Format affinity per card kind (content formats and learning card kinds).
    private(set) var formatAffinity: [FeedKind: TasteAffinityEntry] = [:]
    /// Artists: creators of music items the learner engaged with.
    private(set) var artistAffinity: [String: TasteAffinityEntry] = [:]
    /// Engagement on music items (sum) and the music impressions it came from.
    private(set) var musicEngagement: TasteNodeEvidence? = nil
    /// Engagement on every content item and its impressions: the learner's own mean,
    /// which music's is read against (the appetite).
    private(set) var engagementTotals: TasteNodeEvidence? = nil
    /// The domain bandit, by level-1 node id.
    private(set) var domainBandit: [Int: TasteBeta] = [:]
    /// Difficulty tolerance τ (`feedToleranceRange`).
    private(set) var difficultyTolerance: Double = 0
    /// When τ last moved (the sync merge keeps the newer).
    private(set) var toleranceAt: Date? = nil
    /// Recent "not interested" marks, newest last.
    private(set) var notInterestedMarks: [TasteNotInterestedMark] = []
    /// This learner's usual dwell per content kind (watched or read fraction, a fast
    /// skip as 0), exponentially weighted; nil = `feedTasteWatchedNeutralFraction`.
    private(set) var dwellBaseline: [FeedKind: Double] = [:]
    /// Stable IDs travel with the same target's accumulated evidence.
    private var qualifiedEventIDs: Set<String> = []

    init() {}

    // MARK: Reading

    func affinity(for topic: FeedTopic) -> Double { topicAffinity[topic] ?? 0 }

    var allowsDeclaredInterestTieBreak: Bool {
        !hasExplicitFeedPreference && hiddenKinds.isEmpty && !stretch
            && notInterestedTopics.isEmpty && notInterestedCreators.isEmpty
            && (engagementTotals?.weight ?? 0) < 3
    }

    mutating func markExplicitFeedPreference() { hasExplicitFeedPreference = true }

    func hasSeen(_ id: String) -> Bool { recentlySeen.contains(id) }

    func isLiked(_ id: String) -> Bool { likedIds.contains(id) }

    /// Whether the player refused this YouTube video on this device.
    func isUnplayable(videoId: String) -> Bool { unplayableVideoIds.contains(videoId) }

    /// Remember a video the player refused, keeping the newest `Tuning.feedUnplayableCap`.
    mutating func markUnplayable(videoId: String) {
        guard !videoId.isEmpty else { return }
        unplayableVideoIds.removeAll { $0 == videoId }
        unplayableVideoIds.append(videoId)
        if unplayableVideoIds.count > Tuning.feedUnplayableCap {
            unplayableVideoIds.removeFirst(unplayableVideoIds.count - Tuning.feedUnplayableCap)
        }
    }

    /// Whether a kind is turned off. The Today card never is (`FeedKind.isHideable`).
    func isHidden(_ kind: FeedKind) -> Bool { kind.isHideable && hiddenKinds.contains(kind) }

    /// Whether a card may be shown at all: its kind is on, its topic is not
    /// muted, and its creator is not one the learner turned down.
    func allows(_ item: FeedItem) -> Bool {
        guard !isHidden(item.kind) else { return false }
        if let videoId = item.video?.videoId, isUnplayable(videoId: videoId) { return false }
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

    /// The learner's mean topic delta per impression for a kind, decayed to `now` (0 before any).
    /// Engine audit A1: watched and read impressions only (a like, a "not interested" or a
    /// fast skip is not what the learner "usually gives a card"), and shrunk toward 0 by `Tuning.tasteKindMeanShrink`
    /// impressions so one early card does not set the bar.
    func meanDelta(_ kind: FeedKind, now: Date) -> Double {
        guard let totals = kindTotals[kind]?.decayed(to: now), totals.weight > 1e-9 else { return 0 }
        return totals.sum / (totals.weight + max(0, Tuning.tasteKindMeanShrink))
    }

    /// A node's evidence (already decayed to `now`) as an affinity −1…1: its raw
    /// impressions are centred HERE on the learner's usual delta per kind as it stands
    /// now. It used to be subtracted when each impression was written, at whatever the
    /// mean was at that moment and never revisited, so the same events in two orders
    /// read −0.59 or +0.045 (engine audit A1).
    func centred(_ evidence: TasteNodeEvidence, now: Date) -> Double {
        var usual = 0.0
        for (kind, seen) in evidence.kinds where seen > 0 { usual += seen * meanDelta(kind, now: now) }
        return TasteNodeEvidence(sum: evidence.sum - usual, weight: evidence.weight, at: evidence.at).value(mean: 0)
    }

    /// A node's long-term affinity at `now`, −1…1 (0 when none): the shrunk mean of
    /// its (centred) deltas, decayed.
    func nodeValue(_ id: Int, now: Date) -> Double {
        guard let evidence = nodeEvidence[id] else { return 0 }
        return centred(evidence.decayed(to: now), now: now)
    }

    /// A creator's affinity decayed to `now` (0 when none).
    func creatorValue(_ key: String, now: Date) -> Double { creatorAffinity[key]?.value(at: now) ?? 0 }

    /// A format's affinity decayed to `now`.
    func formatValue(_ kind: FeedKind, now: Date) -> Double { formatAffinity[kind]?.value(at: now) ?? 0 }

    /// Every node's long-term affinity at `now` (what the back-off read uses).
    func decayedNodes(now: Date) -> [Int: Double] {
        var out: [Int: Double] = [:]
        for (id, evidence) in nodeEvidence {
            let v = centred(evidence.decayed(to: now), now: now)
            if v != 0 { out[id] = v }
        }
        return out
    }

    /// How the learner takes to music (−1…1): music cards' mean engagement against
    /// the learner's mean over every card, shrunk while there is little music evidence.
    func musicAppetiteValue(now: Date) -> Double {
        guard let music = musicEngagement?.decayed(to: now) else { return 0 }
        let totals = engagementTotals?.decayed(to: now)
        let mean = (totals?.weight ?? 0) > 1e-9 ? (totals?.sum ?? 0) / (totals?.weight ?? 1) : 0
        return music.value(mean: mean, scale: Tuning.tasteMusicAppetiteScale, shrink: Tuning.tasteMusicEvidenceShrink)
    }

    /// Music impressions behind the appetite, decayed to `now`.
    func musicEvidenceValue(now: Date) -> Double { musicEngagement?.decayed(to: now).weight ?? 0 }

    /// How much music the learner wants overall (0…1): the prior share, doubled per
    /// `1 / tasteMusicShareDoublings` of appetite (halved below zero), kept in range.
    func musicShareValue(now: Date) -> Double {
        let share = Tuning.tasteMusicSharePrior * pow(2, Tuning.tasteMusicShareDoublings * musicAppetiteValue(now: now))
        return min(Tuning.tasteMusicShareRange.upperBound, max(Tuning.tasteMusicShareRange.lowerBound, share))
    }

    /// The dwell that says nothing about taste for this kind (this learner's usual dwell).
    func dwellNeutral(_ kind: FeedKind) -> Double {
        let r = Tuning.tasteDwellNeutralRange
        return min(r.upperBound, max(r.lowerBound, dwellBaseline[kind] ?? Tuning.feedTasteWatchedNeutralFraction))
    }

    /// Artists by decayed affinity.
    func artistValues(now: Date) -> [String: Double] {
        var out: [String: Double] = [:]
        for (key, entry) in artistAffinity {
            let v = entry.value(at: now)
            if v != 0 { out[key] = v }
        }
        return out
    }

    /// Recent "not interested" marks within `tasteNearBlockedDays` of `now`.
    func recentNotInterested(now: Date) -> [TasteNotInterestedMark] {
        let horizon = Tuning.tasteNearBlockedDays * 86_400
        return notInterestedMarks.filter { now.timeIntervalSince($0.at) <= horizon }
    }

    // MARK: Learning

    @discardableResult
    mutating func recordQualified(_ signal: ScopedFeedTasteSignal, tree: FeedTopicTree, now: Date) -> Bool {
        guard signal.isEligible, signal.isQualified,
              signal.contentTargetLanguageCode == signal.scope.targetLanguageCode,
              !signal.id.isEmpty, signal.id.utf8.count <= Tuning.feedMaxIdentifierBytes,
              [now, signal.occurredAt, signal.expiresAt].allSatisfy({ $0.timeIntervalSinceReferenceDate.isFinite }),
              signal.occurredAt <= now, now < signal.expiresAt,
              signal.expiresAt.timeIntervalSince(signal.occurredAt) <= Tuning.feedTasteSignalMaxLifetime else {
            return false
        }
        let key: String
        switch signal.engagement {
        case .searchResult: key = "search:\(signal.id)"
        case .hashtag: key = "hashtag:\(signal.id)"
        case .sourceOpen: key = "source:\(signal.id)"
        }
        guard !qualifiedEventIDs.contains(key) else { return false }
        switch signal.engagement {
        case .searchResult(let topics), .hashtag(let topics):
            guard !topics.isEmpty, topics.count <= Tuning.searchTasteMaxNodes,
                  Set(topics.map(\.id)).count == topics.count,
                  topics.allSatisfy({ tree.isTaste($0.id) && $0.w.isFinite && $0.w > 0 }),
                  abs(topics.reduce(0) { $0 + $1.w } - 1) < 1e-6 else { return false }
            learnSearch(topics, delta: Tuning.feedSearchTasteDelta, tree: tree, now: signal.occurredAt)
        case .sourceOpen(let item):
            guard item.kind.isContent, item.topic != .learning, allows(item) else { return false }
            record(.openedSource, item: item, features: TasteItemFeatures(item: item, tree: tree),
                   tree: tree, now: signal.occurredAt)
        }
        qualifiedEventIDs.insert(key)
        return true
    }

    /// Apply one signal to the level-1 view (the bars, today's ranker) and the
    /// liked list. Practice cards (quick checks, speaking prompts) are not a
    /// taste: only likes reach them, so the heart stays filled.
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
            // Engine audit A4: a news card's creator is its whole OUTLET. One tap on one
            // story used to remove every article of that outlet, on every topic, for good;
            // the tap is about the story's topic (the 30-day mark below, `markNotInterested`).
            if !creator.isEmpty && item.source.platform != .okiri && item.kind != .news {
                notInterestedCreators.insert(creator)
            }
            // Engine audit A3: the level-1 bar still drops, but two taps no longer mute the
            // whole domain for ever (`refreshMutedTopics`).
            adjust(item.topic, by: Tuning.feedTasteNotInterestedDelta)
        case .openedFull:
            adjust(item.topic, by: Tuning.feedTasteOpenedFullDelta)
        case .lookedUpWord:
            // FE-9: a word tap is a difficulty signal, not taste (§2.6).
            break
        case .shared, .rewatched, .read, .followed, .unfollowed, .tooHard, .tooEasy, .translateToggled,
             .learningCardSkipped, .learningCardAnswered, .openedSource:
            // FE-9's signals teach taste v2 only; the level-1 view (the bars, today's ranker)
            // keeps its wave-1 inputs.
            break
        }
    }

    /// FE-9: apply one signal to the level-1 view and to taste v2. `features` are
    /// the card's taste facts, `fit` where it sat for the learner.
    mutating func record(_ signal: FeedSignal, item: FeedItem, features: TasteItemFeatures,
                         fit: TasteFitClass = .unknown, tree: FeedTopicTree, now: Date = Date()) {
        record(signal, item: item)
        learn(signal, features: features, fit: fit, tree: tree, now: now)
    }

    /// FE-9: the taste v2 rules for one signal (the level-1 view is untouched).
    mutating func learn(_ signal: FeedSignal, features f: TasteItemFeatures, fit: TasteFitClass = .unknown,
                        tree: FeedTopicTree, now: Date) {
        switch signal {
        case .learningCardAnswered(let kind):
            adjustFormat(kind, by: Tuning.tasteLearningFormatDelta, now: now)
            return
        case .learningCardSkipped(let kind):
            adjustFormat(kind, by: -Tuning.tasteLearningFormatDelta, now: now)
            return
        default:
            break
        }
        let effect = TasteEffect.of(signal, fit: fit, neutral: dwellNeutral(f.kind))
        if effect.tolerance != 0 { adjustTolerance(by: effect.tolerance, now: now) }
        guard f.kind.isContent, f.fallbackTopic != .learning else { return }
        if let dwell = Self.dwellFraction(signal) {
            let usual = dwellBaseline[f.kind] ?? Tuning.feedTasteWatchedNeutralFraction
            dwellBaseline[f.kind] = usual + Tuning.tasteDwellBaselineRate * (dwell - usual)
        }
        let nodes = tree.resolve(f.topics, fallback: f.fallbackTopic)
        // A card leaving the screen (dwell or fast skip) is one impression of its nodes.
        let impression: Double = Self.dwellFraction(signal) == nil ? 0 : 1
        // The topic delta is written RAW: a dwell against a fixed neutral, never the
        // adapting baseline, so what is stored does not depend on when it was stored.
        // What this learner usually gives a card of this kind comes off at read time
        // (`centred`), from impressions only (engine audit A1).
        let topicDelta: Double
        switch signal {
        case .watched(let fraction), .read(let fraction):
            let dwelt = min(1, max(0, fraction.isFinite ? fraction : 0))
            topicDelta = Tuning.feedTasteWatchedWeight * (dwelt - Tuning.tasteTopicNeutralFraction)
        case .skippedFast:
            // A fast skip is a rejection, not an amount of dwell: it is written at its
            // own weight and is NOT centred on the learner's usual dwell. Centred, a
            // learner who skips much of what they are shown (a beginner, most of it too
            // hard) had every skip read as "usual", and the domains they dislike kept
            // half their share. (Before the centring fix the mean carried every like, so
            // an ordinary skip was written at −0.5 and more; that strength, not its order
            // dependence, is kept.) A domain always skipped reads near −0.8; a skip of a
            // card above the window still counts `feedSkipBelowWindowTasteFactor` only.
            topicDelta = effect.topic * Tuning.tasteSkipTopicScale
        default:
            topicDelta = effect.topic
        }
        let dwelt = impression > 0 && signal != .skippedFast
        if (topicDelta != 0 || impression > 0) && !nodes.isEmpty {
            for t in nodes {
                applyNode(delta: topicDelta * t.w, impressions: impression * t.w, kind: dwelt ? f.kind : nil,
                          to: t.id, tree: tree, now: now)
            }
            if dwelt {
                kindTotals[f.kind] = (kindTotals[f.kind] ?? .empty(now)).adding(topicDelta, impressions: impression, now: now)
            }
        }
        if f.hasCreator, effect.creator != 0 {
            creatorAffinity[f.creatorKey] = (creatorAffinity[f.creatorKey] ?? TasteAffinityEntry(value: 0, at: now))
                .adding(effect.creator, now: now)
            Self.trim(&creatorAffinity, cap: Tuning.tasteCreatorCap, now: now)
        }
        if effect.format != 0 { adjustFormat(f.kind, by: effect.format, now: now) }
        if effect.alpha > 0 || effect.beta > 0 {
            var byDomain: [Int: Double] = [:]
            for t in nodes { if let d = tree.level1(of: t.id) { byDomain[d, default: 0] += t.w } }
            for (domain, w) in byDomain {
                var state = domainBandit[domain] ?? TasteBeta()
                state.add(successes: effect.alpha * w, failures: effect.beta * w)
                domainBandit[domain] = state
            }
        }
        if effect.engagement != 0 || impression > 0 {
            engagementTotals = (engagementTotals ?? .empty(now)).adding(effect.engagement, impressions: impression, now: now)
        }
        if f.isMusic { learnMusic(effect, impression: impression, features: f, now: now) }
        if signal == .notInterested {
            markNotInterested(nodes: nodes, creatorKey: f.creatorKey, topic: f.fallbackTopic, tree: tree, now: now)
        }
        if signal == .notInterested || !notInterestedTopics.isEmpty { refreshMutedTopics(now: now) }
    }

    /// FE-9: word taps on a card that has left: beyond `tasteToleranceFreeTaps` on a
    /// card inside the window, each tap is a difficulty signal (§2.6), never taste.
    mutating func learnWordTaps(_ count: Int, fit: TasteFitClass, now: Date) {
        guard fit == .comfort || fit == .easy, count > Tuning.tasteToleranceFreeTaps else { return }
        adjustTolerance(by: -Tuning.tasteToleranceTapStep * Double(count - Tuning.tasteToleranceFreeTaps), now: now)
    }

    /// FE-11: the tap calibration's τ move (`FeedTapCalibration`): word taps against the
    /// taps the estimate expects. Selection only; it never marks a word known.
    mutating func calibrateTolerance(by delta: Double, now: Date) { adjustTolerance(by: delta, now: now) }

    /// FE-16 (smart search, `SearchTaste`): a search raises its topics. Each node gets
    /// `delta × w` of long-term evidence with the parent rule (no impression: a search
    /// is not a card shown), and its level-1 domain moves the level-1 view the same way.
    mutating func learnSearch(_ topics: [FeedTopicWeight], delta: Double, tree: FeedTopicTree, now: Date) {
        guard delta.isFinite, delta != 0 else { return }
        for t in topics where t.w.isFinite && t.w > 0 && tree.isTaste(t.id) {
            applyNode(delta: delta * t.w, impressions: 0, to: t.id, tree: tree, now: now)
            if let topic = tree.feedTopic(of: t.id), topic != .learning {
                adjust(topic, by: delta * t.w)
            }
        }
    }

    /// The dwell a signal reports (a fast skip as 0), nil for every other signal.
    static func dwellFraction(_ signal: FeedSignal) -> Double? {
        switch signal {
        case .watched(let f), .read(let f): return min(1, max(0, f.isFinite ? f : 0))
        case .skippedFast: return 0
        default: return nil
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

    /// Forget what was learned: affinities (level-1 and v2), the bandit, τ, music,
    /// seen and liked cards, muted topics and creators. The learner's own settings
    /// (hidden kinds, stretch) and the level baseline stay.
    mutating func reset() {
        topicAffinity = [:]
        recentlySeen = []
        likedIds = []
        notInterestedTopics = []
        notInterestedCreators = []
        nodeEvidence = [:]
        kindTotals = [:]
        creatorAffinity = [:]
        formatAffinity = [:]
        artistAffinity = [:]
        musicEngagement = nil
        engagementTotals = nil
        domainBandit = [:]
        difficultyTolerance = 0
        toleranceAt = nil
        notInterestedMarks = []
        dwellBaseline = [:]
    }

    /// FE-9: the account mirror's merge (`user_feed_profile`, §2.12): per node,
    /// creator, format and artist the newer entry wins; the bandit keeps the side
    /// with more evidence per domain; τ the newer; the engagement totals (and music's)
    /// the newer side; marks and turned-down creators are united.
    /// Settings, seen and liked lists stay this device's.
    func merged(with other: FeedTaste) -> FeedTaste {
        var out = self
        func newer<K>(_ a: [K: TasteAffinityEntry], _ b: [K: TasteAffinityEntry]) -> [K: TasteAffinityEntry] {
            a.merging(b) { mine, theirs in theirs.at > mine.at ? theirs : mine }
        }
        out.nodeEvidence = nodeEvidence.merging(other.nodeEvidence) { mine, theirs in theirs.at > mine.at ? theirs : mine }
        out.kindTotals = kindTotals.merging(other.kindTotals) { mine, theirs in theirs.at > mine.at ? theirs : mine }
        out.qualifiedEventIDs.formUnion(other.qualifiedEventIDs)
        out.creatorAffinity = newer(creatorAffinity, other.creatorAffinity)
        out.formatAffinity = newer(formatAffinity, other.formatAffinity)
        out.artistAffinity = newer(artistAffinity, other.artistAffinity)
        if let theirs = other.engagementTotals, theirs.at > (engagementTotals?.at ?? .distantPast) {
            out.engagementTotals = theirs
            out.musicEngagement = other.musicEngagement
        }
        out.domainBandit = domainBandit.merging(other.domainBandit) { mine, theirs in theirs.evidence > mine.evidence ? theirs : mine }
        if let theirs = other.toleranceAt, theirs > (toleranceAt ?? .distantPast) {
            out.difficultyTolerance = other.difficultyTolerance
            out.toleranceAt = theirs
        }
        var marks = notInterestedMarks
        for mark in other.notInterestedMarks where !marks.contains(mark) { marks.append(mark) }
        out.notInterestedMarks = Array(marks.sorted { $0.at < $1.at }.suffix(Tuning.tasteNotInterestedMarkCap))
        out.notInterestedCreators = notInterestedCreators.union(other.notInterestedCreators)
        out.notInterestedTopics = notInterestedTopics.union(other.notInterestedTopics)
        return out
    }

    private mutating func adjust(_ topic: FeedTopic, by delta: Double) {
        guard delta.isFinite else { return }
        let range = Tuning.feedTasteAffinityRange
        let next = min(range.upperBound, max(range.lowerBound, affinity(for: topic) + delta))
        topicAffinity[topic] = next
    }

    // MARK: Taste v2 writes

    /// The write rule with lazy decay: the node gets the delta and the impressions,
    /// its parent `feedTasteParentShare` of both; siblings never.
    private mutating func applyNode(delta: Double, impressions: Double, kind: FeedKind? = nil, to id: Int, tree: FeedTopicTree, now: Date) {
        guard tree.contains(id) else { return }
        var writes: [(Int, Double)] = [(id, 1)]
        if let parent = tree.parent(of: id), Tuning.feedTasteParentShare != 0 { writes.append((parent, Tuning.feedTasteParentShare)) }
        for (node, share) in writes {
            nodeEvidence[node] = (nodeEvidence[node] ?? .empty(now))
                .adding(delta * share, impressions: impressions * share, kind: kind, now: now)
        }
        guard nodeEvidence.count > Tuning.tasteNodeCap else { return }
        // Keep the nodes with the most evidence (then the newest).
        let kept = nodeEvidence.sorted { a, b in
            let wa = a.value.decayed(to: now).weight + abs(a.value.decayed(to: now).sum)
            let wb = b.value.decayed(to: now).weight + abs(b.value.decayed(to: now).sum)
            if wa != wb { return wa > wb }
            if a.value.at != b.value.at { return a.value.at > b.value.at }
            return a.key < b.key
        }.prefix(Tuning.tasteNodeCap)
        nodeEvidence = Dictionary(uniqueKeysWithValues: kept.map { ($0.key, $0.value) })
    }

    private mutating func adjustFormat(_ kind: FeedKind, by delta: Double, now: Date) {
        guard delta.isFinite, delta != 0 else { return }
        formatAffinity[kind] = (formatAffinity[kind] ?? TasteAffinityEntry(value: 0, at: now)).adding(delta, now: now)
    }

    private mutating func adjustTolerance(by delta: Double, now: Date) {
        guard delta.isFinite else { return }
        let range = Tuning.feedToleranceRange
        difficultyTolerance = min(range.upperBound, max(range.lowerBound, difficultyTolerance + delta))
        toleranceAt = now
    }

    private mutating func learnMusic(_ effect: TasteEffect, impression: Double, features f: TasteItemFeatures, now: Date) {
        if effect.engagement != 0 || impression > 0 {
            musicEngagement = (musicEngagement ?? .empty(now)).adding(effect.engagement, impressions: impression, now: now)
        }
        if f.hasCreator, effect.creator != 0 {
            artistAffinity[f.creatorKey] = (artistAffinity[f.creatorKey] ?? TasteAffinityEntry(value: 0, at: now))
                .adding(effect.creator, now: now)
            Self.trim(&artistAffinity, cap: Tuning.tasteArtistCap, now: now)
        }
    }

    private mutating func markNotInterested(nodes: [FeedTopicWeight], creatorKey: String, topic: FeedTopic?,
                                            tree: FeedTopicTree, now: Date) {
        let level2 = nodes.map { t -> Int in
            (tree.depth(of: t.id) ?? 1) >= 3 ? (tree.parent(of: t.id) ?? t.id) : t.id
        }
        notInterestedMarks.append(TasteNotInterestedMark(nodes: Array(Set(level2)).sorted(), creatorKey: creatorKey, at: now,
                                                         topic: topic == .learning ? nil : topic))
        let horizon = Tuning.tasteNearBlockedDays * 86_400
        notInterestedMarks.removeAll { now.timeIntervalSince($0.at) > horizon }
        if notInterestedMarks.count > Tuning.tasteNotInterestedMarkCap {
            notInterestedMarks.removeFirst(notInterestedMarks.count - Tuning.tasteNotInterestedMarkCap)
        }
    }

    /// Engine audit A3: which level-1 topics are muted, re-read from the dated marks.
    /// A domain is muted only while the learner has turned down
    /// `Tuning.tasteDomainMuteNodes` DIFFERENT sub-topics of it within
    /// `Tuning.tasteNearBlockedDays`: it is the domain they do not want, not one corner
    /// of it. Two taps on boxing used to mute all of sports, football included, with no
    /// way back but a full reset; now the marks near-block boxing for 30 days and the
    /// mute, when one is earned, lapses with the marks behind it.
    private mutating func refreshMutedTopics(now: Date) {
        var turnedDown: [FeedTopic: Set<Int>] = [:]
        for mark in recentNotInterested(now: now) {
            guard let topic = mark.topic else { continue }
            turnedDown[topic, default: []].formUnion(mark.nodes)
        }
        notInterestedTopics = Set(turnedDown.filter { $0.value.count >= max(1, Tuning.tasteDomainMuteNodes) }.keys)
    }

    /// Keeps the `cap` entries of largest decayed magnitude (ties: newer, then key order).
    private static func trim<K: Hashable & Comparable>(_ map: inout [K: TasteAffinityEntry], cap: Int, now: Date) {
        guard cap >= 0, map.count > cap else { return }
        let kept = map.sorted { a, b in
            let va = abs(a.value.value(at: now)), vb = abs(b.value.value(at: now))
            if va != vb { return va > vb }
            if a.value.at != b.value.at { return a.value.at > b.value.at }
            return a.key < b.key
        }.prefix(cap)
        map = Dictionary(uniqueKeysWithValues: kept.map { ($0.key, $0.value) })
    }

    // MARK: Codable (raw strings, every field optional; unknown values dropped)

    private enum CodingKeys: String, CodingKey {
        case topicAffinity, hiddenKinds, stretch, recentlySeen, likedIds, notInterestedTopics, notInterestedCreators
        case levelBaseline
        case nodeEvidence, kindTotals, creatorAffinity, formatAffinity, artistAffinity, musicEngagement, engagementTotals
        case domainBandit, difficultyTolerance, toleranceAt, notInterestedMarks, dwellBaseline, nodeKinds
        case unplayableVideoIds, qualifiedEventIDs, hasExplicitFeedPreference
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
        hasExplicitFeedPreference = (try? c.decodeIfPresent(Bool.self, forKey: .hasExplicitFeedPreference)) ?? false
        recentlySeen = Array(((try? c.decodeIfPresent([String].self, forKey: .recentlySeen)) ?? []).suffix(Tuning.feedSeenCap))
        likedIds = Array(((try? c.decodeIfPresent([String].self, forKey: .likedIds)) ?? []).suffix(Tuning.feedLikedCap))
        unplayableVideoIds = Array(((try? c.decodeIfPresent([String].self, forKey: .unplayableVideoIds)) ?? []).suffix(Tuning.feedUnplayableCap))
        qualifiedEventIDs = Set((try? c.decodeIfPresent([String].self, forKey: .qualifiedEventIDs)) ?? [])
        let rawTopics = (try? c.decodeIfPresent([String].self, forKey: .notInterestedTopics)) ?? []
        notInterestedTopics = Set(rawTopics.compactMap { FeedTopic(rawValue: $0) })
        notInterestedCreators = Set((try? c.decodeIfPresent([String].self, forKey: .notInterestedCreators)) ?? [])
        let rawBaseline = (try? c.decodeIfPresent(String.self, forKey: .levelBaseline)) ?? nil
        levelBaseline = rawBaseline.flatMap { CEFRLevel(rawValue: $0) }

        // Taste v2: entries are [value, seconds since the reference date (2001-01-01, exact round trip)]; anything malformed is dropped.
        func entries(_ key: CodingKeys) -> [String: TasteAffinityEntry] {
            let raw = (try? c.decodeIfPresent([String: [Double]].self, forKey: key)) ?? [:]
            var out: [String: TasteAffinityEntry] = [:]
            for (k, pair) in raw { if let e = Self.entry(pair) { out[k] = e } }
            return out
        }
        func evidence(_ triple: [Double]) -> TasteNodeEvidence? {
            guard triple.count == 3, triple.allSatisfy(\.isFinite), triple[1] >= 0 else { return nil }
            return TasteNodeEvidence(sum: triple[0], weight: triple[1], at: Date(timeIntervalSinceReferenceDate: triple[2]))
        }
        let rawNodes = (try? c.decodeIfPresent([String: [Double]].self, forKey: .nodeEvidence)) ?? [:]
        for (k, triple) in rawNodes { if let id = Int(k), let e = evidence(triple) { nodeEvidence[id] = e } }
        let rawNodeKinds = (try? c.decodeIfPresent([String: [String: Double]].self, forKey: .nodeKinds)) ?? [:]
        for (k, seen) in rawNodeKinds {
            guard let id = Int(k), var e = nodeEvidence[id] else { continue }
            for (raw, w) in seen {
                if let kind = FeedKind(rawValue: raw), kind.isContent, w.isFinite, w > 0 { e.kinds[kind] = min(w, e.weight) }
            }
            nodeEvidence[id] = e
        }
        musicEngagement = ((try? c.decodeIfPresent([Double].self, forKey: .musicEngagement)) ?? nil).flatMap(evidence)
        engagementTotals = ((try? c.decodeIfPresent([Double].self, forKey: .engagementTotals)) ?? nil).flatMap(evidence)
        let rawTotals = (try? c.decodeIfPresent([String: [Double]].self, forKey: .kindTotals)) ?? [:]
        for (k, triple) in rawTotals {
            if let kind = FeedKind(rawValue: k), kind.isContent, let e = evidence(triple) { kindTotals[kind] = e }
        }
        creatorAffinity = entries(.creatorAffinity)
        formatAffinity = Dictionary(uniqueKeysWithValues: entries(.formatAffinity).compactMap { k, v in FeedKind(rawValue: k).map { ($0, v) } })
        artistAffinity = entries(.artistAffinity)
        let rawBandit = (try? c.decodeIfPresent([String: [Double]].self, forKey: .domainBandit)) ?? [:]
        var bandit: [Int: TasteBeta] = [:]
        for (k, pair) in rawBandit {
            guard let id = Int(k), pair.count == 2, pair.allSatisfy({ $0.isFinite && $0 >= 0 }) else { continue }
            bandit[id] = TasteBeta(successes: pair[0], failures: pair[1])
        }
        domainBandit = bandit
        if let tau = (try? c.decodeIfPresent(Double.self, forKey: .difficultyTolerance)) ?? nil, tau.isFinite {
            let r = Tuning.feedToleranceRange
            difficultyTolerance = min(r.upperBound, max(r.lowerBound, tau))
        }
        if let at = (try? c.decodeIfPresent(Double.self, forKey: .toleranceAt)) ?? nil, at.isFinite {
            toleranceAt = Date(timeIntervalSinceReferenceDate: at)
        }
        let rawDwell = (try? c.decodeIfPresent([String: Double].self, forKey: .dwellBaseline)) ?? [:]
        for (k, v) in rawDwell {
            guard let kind = FeedKind(rawValue: k), kind.isContent, v.isFinite else { continue }
            dwellBaseline[kind] = min(1, max(0, v))
        }
        let rawMarks = ((try? c.decodeIfPresent([LossyMark].self, forKey: .notInterestedMarks)) ?? []).compactMap(\.mark)
        notInterestedMarks = rawMarks.compactMap { m -> TasteNotInterestedMark? in
            guard m.t.isFinite else { return nil }
            return TasteNotInterestedMark(nodes: m.n ?? [], creatorKey: m.c ?? "", at: Date(timeIntervalSinceReferenceDate: m.t),
                                          topic: m.p.flatMap { FeedTopic(rawValue: $0) })
        }.suffix(Tuning.tasteNotInterestedMarkCap).map { $0 }
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        var rawAffinity: [String: Double] = [:]
        for (topic, value) in topicAffinity { rawAffinity[topic.rawValue] = value }
        try c.encode(rawAffinity, forKey: .topicAffinity)
        try c.encode(hiddenKinds.map { $0.rawValue }.sorted(), forKey: .hiddenKinds)
        try c.encode(stretch, forKey: .stretch)
        if hasExplicitFeedPreference { try c.encode(true, forKey: .hasExplicitFeedPreference) }
        try c.encode(recentlySeen, forKey: .recentlySeen)
        try c.encode(likedIds, forKey: .likedIds)
        if !unplayableVideoIds.isEmpty { try c.encode(unplayableVideoIds, forKey: .unplayableVideoIds) }
        if !qualifiedEventIDs.isEmpty { try c.encode(qualifiedEventIDs.sorted(), forKey: .qualifiedEventIDs) }
        try c.encode(notInterestedTopics.map { $0.rawValue }.sorted(), forKey: .notInterestedTopics)
        try c.encode(notInterestedCreators.sorted(), forKey: .notInterestedCreators)
        try c.encodeIfPresent(levelBaseline?.rawValue, forKey: .levelBaseline)

        func raw<K>(_ map: [K: TasteAffinityEntry], key: (K) -> String) -> [String: [Double]] {
            var out: [String: [Double]] = [:]
            for (k, e) in map { out[key(k)] = [e.value, e.at.timeIntervalSinceReferenceDate] }
            return out
        }
        if !nodeEvidence.isEmpty {
            var out: [String: [Double]] = [:]
            for (id, e) in nodeEvidence { out[String(id)] = [e.sum, e.weight, e.at.timeIntervalSinceReferenceDate] }
            try c.encode(out, forKey: .nodeEvidence)
            var kinds: [String: [String: Double]] = [:]
            for (id, e) in nodeEvidence where !e.kinds.isEmpty {
                kinds[String(id)] = Dictionary(uniqueKeysWithValues: e.kinds.map { ($0.key.rawValue, $0.value) })
            }
            if !kinds.isEmpty { try c.encode(kinds, forKey: .nodeKinds) }
        }
        if !kindTotals.isEmpty {
            var out: [String: [Double]] = [:]
            for (kind, e) in kindTotals { out[kind.rawValue] = [e.sum, e.weight, e.at.timeIntervalSinceReferenceDate] }
            try c.encode(out, forKey: .kindTotals)
        }
        if !creatorAffinity.isEmpty { try c.encode(raw(creatorAffinity) { $0 }, forKey: .creatorAffinity) }
        if !formatAffinity.isEmpty { try c.encode(raw(formatAffinity) { $0.rawValue }, forKey: .formatAffinity) }
        if !artistAffinity.isEmpty { try c.encode(raw(artistAffinity) { $0 }, forKey: .artistAffinity) }
        if let e = musicEngagement { try c.encode([e.sum, e.weight, e.at.timeIntervalSinceReferenceDate], forKey: .musicEngagement) }
        if let e = engagementTotals { try c.encode([e.sum, e.weight, e.at.timeIntervalSinceReferenceDate], forKey: .engagementTotals) }
        if !domainBandit.isEmpty {
            var out: [String: [Double]] = [:]
            for (id, b) in domainBandit { out[String(id)] = [b.successes, b.failures] }
            try c.encode(out, forKey: .domainBandit)
        }
        if difficultyTolerance != 0 { try c.encode(difficultyTolerance, forKey: .difficultyTolerance) }
        try c.encodeIfPresent(toleranceAt?.timeIntervalSinceReferenceDate, forKey: .toleranceAt)
        if !dwellBaseline.isEmpty {
            var out: [String: Double] = [:]
            for (kind, v) in dwellBaseline { out[kind.rawValue] = v }
            try c.encode(out, forKey: .dwellBaseline)
        }
        if !notInterestedMarks.isEmpty {
            try c.encode(notInterestedMarks.map { RawMark(n: $0.nodes, c: $0.creatorKey, t: $0.at.timeIntervalSinceReferenceDate,
                                                          p: $0.topic?.rawValue) },
                         forKey: .notInterestedMarks)
        }
    }

    /// A stored "not interested" mark: nodes, creator key, seconds since the reference date.
    private struct RawMark: Codable {
        let n: [Int]?
        let c: String?
        let t: Double
        /// The level-1 topic (absent on older marks).
        var p: String? = nil
    }

    /// A mark that failed to decode is skipped, never the list.
    private struct LossyMark: Decodable {
        let mark: RawMark?
        init(from decoder: Decoder) throws { mark = try? RawMark(from: decoder) }
    }

    private static func entry(_ pair: [Double]) -> TasteAffinityEntry? { entry(pair, clamp: true) }

    private static func entry(_ pair: [Double], clamp: Bool) -> TasteAffinityEntry? {
        guard pair.count == 2, pair[0].isFinite, pair[1].isFinite else { return nil }
        let value = clamp ? min(1, max(-1, pair[0])) : max(0, pair[0])
        return TasteAffinityEntry(value: value, at: Date(timeIntervalSinceReferenceDate: pair[1]))
    }
}

// MARK: - Engine accuracy tuning (audit A1, A3, A6)
//
// Beside their reader while `Tuning.swift` is a shared hot file (24-hour push).

nonisolated extension Tuning {
    /// Pseudo-impressions at delta 0 that the learner's usual delta per kind is shrunk by.
    static let tasteKindMeanShrink: Double = 3
    /// The watched (or read) fraction whose RAW topic delta is 0. The learner's own
    /// usual dwell is taken off at read time, so this only sets what a first card says:
    /// design §7.1 reads a 30–80 % watch as a small plus, never a minus.
    static let tasteTopicNeutralFraction: Double = 0.3
    /// What a fast skip's topic delta (`feedTasteSkipDelta`, × the above-window factor) is
    /// multiplied by when it is written to the topic nodes.
    static let tasteSkipTopicScale: Double = 2.5
    /// A card left below this watched fraction is one bandit failure for its domain.
    static let tasteBanditLeftEarlyFraction: Double = 0.15
    /// Different sub-topics of one domain turned down (inside `tasteNearBlockedDays`)
    /// before the whole domain is muted.
    static let tasteDomainMuteNodes: Int = 3
}
