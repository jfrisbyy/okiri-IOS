//
//  TasteSnapshot.swift
//  Okiri
//
//  FE-9: the read side of taste v2, built once per recompose (build plan §2.4).
//  It decays the long-term values to `now`, floors followed topics at
//  `tasteFollowTopicFloor`, adds the session layer and the caller's profile
//  priors, and answers `TasteScoring` (`TasteContract.swift`) for the scorer and
//  the composer: a named `TasteScore` per candidate, the difficulty tolerance τ,
//  the music profile, the session state and the domain bandit (Thompson samples
//  with a Beta(1 + s·p, 1 + s·(1 − p)) prior, design §7.1). It also builds the
//  taste part of a candidate request (`TasteRequestHints`): the merged top nodes
//  with a few places kept for the learner's music genres, the bandit samples,
//  what is blocked, and the music hints. Pure, view-free.
//

import Foundation

nonisolated struct TasteSnapshot: TasteScoring {
    let tree: FeedTopicTree
    let now: Date
    let difficultyTolerance: Double
    let music: TasteMusicProfile
    let session: TasteSessionState

    /// Long-term node values, decayed, followed topics floored.
    private let longTerm: [Int: Double]
    /// Decayed impressions per node.
    private let nodeWeights: [Int: Double]
    private let sessionNodes: [Int: Double]
    private let profile: [Int: Double]
    private let creators: [String: Double]
    private let formats: [FeedKind: Double]
    private let followedCreators: Set<String>
    private let followedTopics: Set<Int>
    private let bandit: [Int: TasteBeta]
    private let nearBlockedNodes: Set<Int>
    private let nearBlockedCreators: Set<String>
    private let mutedDomains: Set<Int>
    /// The level-1 view (per `FeedTopic`): what an item no known node resolves to reads,
    /// so taste still works at the domain grain without a loaded tree.
    private let levelOne: [FeedTopic: Double]
    private let blockedCreatorKeys: [String]
    /// FE-15: population priors p_d per domain (`TasteReadContext.domainPriors`).
    private let domainPriors: [Int: Double]
    /// FE-11: per-node reads, worked out once per snapshot (a recompose scores ~200 items
    /// over a few dozen nodes; the snapshot never changes, so a node's reads never do).
    private let memo = TasteSnapshotMemo()

    init(taste: FeedTaste, session: FeedSession? = nil, context: TasteReadContext = TasteReadContext(),
         tree: FeedTopicTree, now: Date) {
        self.tree = tree
        self.now = now
        domainPriors = context.domainPriors
        var long = taste.decayedNodes(now: now)
        for id in context.followedTopics where tree.contains(id) {
            long[id] = max(long[id] ?? 0, Tuning.tasteFollowTopicFloor)
        }
        longTerm = long
        nodeWeights = taste.nodeEvidence.compactMapValues { e in
            let w = e.decayed(to: now).weight
            return w > 0 ? w : nil
        }
        let liveSession = session.flatMap { $0.isIdle(at: now) ? nil : $0 }
        sessionNodes = liveSession?.nodeAffinity ?? [:]
        self.session = liveSession?.state ?? .fresh
        var prof: [Int: Double] = [:]
        for p in context.profileTopics where p.w.isFinite && tree.contains(p.id) {
            prof[p.id] = min(1, max(prof[p.id] ?? 0, max(0, p.w)))
        }
        profile = prof
        var cr: [String: Double] = [:]
        for (key, entry) in taste.creatorAffinity {
            let v = entry.value(at: now)
            if v != 0 { cr[key] = v }
        }
        creators = cr
        var fm: [FeedKind: Double] = [:]
        for kind in FeedKind.allCases {
            let v = taste.formatValue(kind, now: now)
            if v != 0 { fm[kind] = v }
        }
        formats = fm
        followedCreators = context.followedCreators
        followedTopics = context.followedTopics
        bandit = taste.domainBandit
        let marks = taste.recentNotInterested(now: now)
        nearBlockedNodes = Set(marks.flatMap(\.nodes))
        nearBlockedCreators = Set(marks.map(\.creatorKey).filter { !$0.isEmpty })
        mutedDomains = Set(taste.notInterestedTopics.compactMap { tree.level1Node(for: $0) })
        var view: [FeedTopic: Double] = [:]
        for topic in FeedTopic.tasteTopics where taste.affinity(for: topic) != 0 { view[topic] = taste.affinity(for: topic) }
        levelOne = view
        blockedCreatorKeys = taste.notInterestedCreators.sorted()
        difficultyTolerance = taste.difficultyTolerance

        // Music: genres are the music nodes below the domain; artists the music creators.
        let genres = long.filter { $0.value > 0 && TasteMusic.isMusicNode($0.key, in: tree) && (tree.depth(of: $0.key) ?? 1) >= 2 }
            .sorted { $0.value != $1.value ? $0.value > $1.value : $0.key < $1.key }
            .prefix(Tuning.tasteMusicGenreHints)
            .map { FeedNodeAffinity(id: $0.key, a: $0.value) }
        let artists = taste.artistValues(now: now).filter { $0.value > 0 }
            .sorted { $0.value != $1.value ? $0.value > $1.value : $0.key < $1.key }
            .prefix(Tuning.tasteMusicArtistHints)
            .map { TasteKeyedAffinity(key: $0.key, a: $0.value) }
        music = TasteMusicProfile(appetite: taste.musicAppetiteValue(now: now), preferredShare: taste.musicShareValue(now: now),
                                  evidence: taste.musicEvidenceValue(now: now), genres: Array(genres), artists: Array(artists))
    }

    // MARK: TasteScoring

    /// FE-11: one node's reads (the back-off over long-term, session and profile, whether it or
    /// an ancestor is followed, its level-2 and level-1 nodes, its evidence), memoised.
    private func nodeRead(_ id: Int) -> TasteNodeRead {
        if let hit = memo.get(id) { return hit }
        let read = TasteNodeRead(
            long: FeedTopicSpread.backOff(id, in: tree) { longTerm[$0] ?? 0 },
            session: FeedTopicSpread.backOff(id, in: tree) { sessionNodes[$0] ?? 0 },
            profile: FeedTopicSpread.backOff(id, in: tree) { profile[$0] ?? 0 },
            followed: ([id] + tree.ancestors(of: id)).contains { followedTopics.contains($0) },
            level2: (tree.depth(of: id) ?? 1) >= 3 ? (tree.parent(of: id) ?? id) : id,
            level1: tree.level1(of: id),
            evidence: (nodeWeights[id] ?? 0) + Tuning.feedTasteParentShare * (tree.parent(of: id).flatMap { nodeWeights[$0] } ?? 0))
        memo.set(id, read)
        return read
    }

    func score(_ item: TasteItemFeatures) -> TasteScore {
        let nodes = tree.resolve(item.topics, fallback: item.fallbackTopic)
        let reads = nodes.map { ($0.w, nodeRead($0.id)) }
        func read(_ map: [Int: Double], _ value: (TasteNodeRead) -> Double) -> Double {
            map.isEmpty ? 0 : min(1, max(-1, reads.reduce(0) { $0 + $1.0 * value($1.1) }))
        }
        var s = TasteScore()
        // No node this tree knows (no tree loaded, or a direct-path card of an unknown
        // domain): the level-1 view of the item's `FeedTopic` stands in.
        s.longTerm = nodes.isEmpty ? min(1, max(-1, item.fallbackTopic.flatMap { levelOne[$0] } ?? 0)) : read(longTerm, \.long)
        s.session = read(sessionNodes, \.session)
        s.profile = read(profile, \.profile)
        s.combined = min(1, max(-1, s.longTerm + Tuning.feedSessionAffinityWeight * s.session
                                + Tuning.feedProfileAffinityWeight * s.profile))
        s.followedCreator = !item.followKeys.isDisjoint(with: followedCreators)
        s.creator = s.followedCreator ? 1 : (item.hasCreator ? (creators[item.creatorKey] ?? 0) : 0)
        s.format = formats[item.kind] ?? 0
        s.music = item.isMusic ? music.appetite : 0
        s.followedTopic = reads.contains { $0.1.followed }
        s.nearBlocked = !s.followedCreator
            && (reads.contains { nearBlockedNodes.contains($0.1.level2) }
                || (item.hasCreator && nearBlockedCreators.contains(item.creatorKey)))
        s.domain = nodes.max { $0.w != $1.w ? $0.w < $1.w : $0.id > $1.id }.flatMap { nodeRead($0.id).level1 }
        s.evidence = reads.reduce(0) { $0 + $1.0 * $1.1.evidence }
        return s
    }

    func hasLowEvidence(domain: Int) -> Bool {
        let b = posterior(domain)
        return b.alpha + b.beta < Tuning.tasteBanditLowEvidence
    }

    /// Engine audit A5: a domain is worth an exploration slot while its bandit evidence
    /// is low AND its long-term read is neither already positive
    /// (`Tuning.tasteExploreLikedAbove`: what the learner demonstrably likes is shown
    /// for its value, not as "something new") nor already negative
    /// (`tasteExploreDislikedBelow`: the least-seen domain is often the one being skipped). The answer is how much of it they have seen.
    func explorationNovelty(domain: Int) -> Double? {
        let read = longTermBackOff(domain)
        guard hasLowEvidence(domain: domain), read <= Tuning.tasteExploreLikedAbove,
              read >= Tuning.tasteExploreDislikedBelow else { return nil }
        return nodeWeights[domain] ?? 0
    }

    func domainSamples<G: RandomNumberGenerator>(using rng: inout G) -> [Int: Double] {
        var out: [Int: Double] = [:]
        for root in tree.roots where tree.isTaste(root) && !mutedDomains.contains(root) {
            let b = posterior(root)
            out[root] = Self.betaSample(alpha: b.alpha, beta: b.beta, using: &rng)
        }
        return out
    }

    /// The domain's posterior: the learned evidence on the population prior.
    func posterior(_ domain: Int) -> (alpha: Double, beta: Double) {
        let s = Tuning.feedBanditPriorStrength
        let p = min(1, max(0, domainPriors[domain] ?? Tuning.tasteBanditPriorCompletion))   // FE-15: p_d
        let learned = bandit[domain] ?? TasteBeta()
        return (1 + s * p + learned.successes, 1 + s * (1 - p) + learned.failures)
    }

    /// The long-term back-off read of one node (followed topics floored).
    func longTermBackOff(_ id: Int) -> Double {
        FeedTopicSpread.backOff(id, in: tree) { longTerm[$0] ?? 0 }
    }

    // MARK: Request hints

    /// The taste part of a candidate request (§2.2): the strongest nodes of long-term
    /// and session affinity merged (≤ `FeedContract.maxRequestTopics`), keeping places
    /// for the learner's top music genres while their appetite is not negative; the
    /// bandit's samples by domain slug; what is blocked; and the music hints.
    func requestHints<G: RandomNumberGenerator>(using rng: inout G) -> TasteRequestHints {
        var merged = longTerm
        for (id, v) in sessionNodes { merged[id, default: 0] += Tuning.feedSessionAffinityWeight * v }
        let limit = FeedContract.maxRequestTopics
        var top = merged.filter { $0.value != 0 }
            .sorted { abs($0.value) != abs($1.value) ? abs($0.value) > abs($1.value) : $0.key < $1.key }
            .map { FeedNodeAffinity(id: $0.key, a: min(1, max(-1, $0.value))) }
        let musicWanted = music.appetite >= 0 && !music.genres.isEmpty
        if musicWanted {
            let keep = music.genres.prefix(Tuning.tasteMusicGenreRequestSlots)
            let missing = keep.filter { g in !top.prefix(limit).contains { $0.id == g.id } }
            if !missing.isEmpty {
                top.removeAll { t in missing.contains { $0.id == t.id } }
                let room = max(0, limit - missing.count)
                top = Array(top.prefix(room)) + missing.map { FeedNodeAffinity(id: $0.id, a: min(1, max(-1, merged[$0.id] ?? $0.a))) }
            }
        }
        var samples: [String: Double] = [:]
        for (root, sample) in domainSamples(using: &rng) {
            if let slug = tree.node(root)?.slug { samples[slug] = sample }
        }
        return TasteRequestHints(
            topics: Array(top.prefix(limit)),
            domainSamples: samples,
            blockedTopics: mutedDomains.sorted(),
            blockedCreators: blockedCreatorKeys,
            musicGenres: musicWanted ? music.genres.map(\.id) : [],
            musicArtists: music.appetite >= 0 ? music.artists.map(\.key) : [],
            musicShare: music.preferredShare)
    }

    // MARK: Sampling

    /// A Beta(α, β) draw from two Gamma draws.
    static func betaSample<G: RandomNumberGenerator>(alpha: Double, beta: Double, using rng: inout G) -> Double {
        let a = max(1e-3, alpha.isFinite ? alpha : 1), b = max(1e-3, beta.isFinite ? beta : 1)
        let x = gammaSample(shape: a, using: &rng)
        let y = gammaSample(shape: b, using: &rng)
        let total = x + y
        return total > 0 ? x / total : 0.5
    }

    /// Marsaglia–Tsang Gamma(shape, 1).
    static func gammaSample<G: RandomNumberGenerator>(shape: Double, using rng: inout G) -> Double {
        if shape < 1 {
            let u = max(1e-12, Double.random(in: 0..<1, using: &rng))
            return gammaSample(shape: shape + 1, using: &rng) * pow(u, 1 / shape)
        }
        let d = shape - 1.0 / 3.0
        let c = 1 / (9 * d).squareRoot()
        for _ in 0..<1_000 {
            var x = 0.0, v = 0.0
            repeat {
                let u1 = max(1e-12, Double.random(in: 0..<1, using: &rng))
                let u2 = Double.random(in: 0..<1, using: &rng)
                x = (-2 * log(u1)).squareRoot() * cos(2 * Double.pi * u2)
                v = 1 + c * x
            } while v <= 0
            v = v * v * v
            let u = Double.random(in: 0..<1, using: &rng)
            if u < 1 - 0.0331 * x * x * x * x { return d * v }
            if log(max(1e-300, u)) < 0.5 * x * x + d * (1 - v + log(v)) { return d * v }
        }
        return d
    }
}

// MARK: - FE-11: per-node reads, memoised per snapshot

/// One node's taste reads (`TasteSnapshot.nodeRead`).
nonisolated struct TasteNodeRead: Sendable {
    let long: Double
    let session: Double
    let profile: Double
    let followed: Bool
    let level2: Int
    let level1: Int?
    let evidence: Double
}

/// The memo a snapshot shares across its copies (a snapshot is immutable, so a node's reads
/// are too). Locked: a snapshot is `Sendable` and may be read from any context.
nonisolated final class TasteSnapshotMemo: @unchecked Sendable {
    private var reads: [Int: TasteNodeRead] = [:]
    private let lock = NSLock()

    func get(_ id: Int) -> TasteNodeRead? {
        lock.lock(); defer { lock.unlock() }
        return reads[id]
    }

    func set(_ id: Int, _ read: TasteNodeRead) {
        lock.lock(); defer { lock.unlock() }
        reads[id] = read
    }
}

// Engine accuracy tuning (audit A5); beside its reader while `Tuning.swift` is a shared hot file.
nonisolated extension Tuning {
    /// A domain whose long-term affinity is above this is liked already: not an exploration target.
    static let tasteExploreLikedAbove: Double = 0.15
    /// A domain whose long-term affinity is below this has been turned down: not one either.
    static let tasteExploreDislikedBelow: Double = -0.05
}
