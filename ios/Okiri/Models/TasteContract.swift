//
//  TasteContract.swift
//  Okiri
//
//  FE-9 (build plan §2.4, FE-9): the taste interface the value-model scorer
//  (FE-10), the composer (FE-11), the pool client (FE-8) and follows (FE-22)
//  build against. Taste v2 itself lives in `FeedTaste` (long-term, persisted per
//  target language), `FeedSession` (the session layer) and `TasteSnapshot` (one
//  read-only view per recompose, which conforms to `TasteScoring`).
//
//  What a reader gets for one candidate (`TasteScore`), every term named:
//   • topic taste on the topic tree: the long-term back-off A(t) (lazy decay,
//     a followed topic floored), the session layer S(t) and the profile layer
//     P(t) (declared interests, Kiri facts, search topics: the caller's priors),
//     combined as clamp(A + feedSessionAffinityWeight·S + feedProfileAffinityWeight·P);
//   • creator and outlet affinity Cr (1 while followed);
//   • format affinity Fm per card kind (learning card kinds included: a learner
//     who never answers Text scenes learns a negative Text bias);
//   • music: the learner's appetite for music (how much music they want), on
//     music items only; the genres and artists they end up liking are in
//     `TasteMusicProfile` and travel to candidate requests as hints;
//   • "near blocked": shares a level-2 node or a creator with a recent "not
//     interested".
//
//  Music (owner, 8 December 2026): a video is music when it is YouTube category
//  10 or carries a node of the topic tree's music domain. There are no
//  music-only controls; music is a type taste remembers, nothing more.
//
//  Privacy (§2.12): taste is the learner's own. It leaves the device only as the
//  request hints below (at most 20 topic nodes, domain samples, blocked ids, a
//  few genre nodes and artist channel keys) and as the account mirror. It never
//  holds search text or known words. Pure value types, view-free.
//

import Foundation

// MARK: - What taste reads of a candidate

/// The taste-relevant facts of one candidate, built once per item.
nonisolated struct TasteItemFeatures: Hashable, Sendable {
    let itemId: String
    /// The card kind: the format for content, the learning kind for inserts.
    let kind: FeedKind
    /// Topic nodes as the item carries them (the wire's `topics`); resolved against
    /// the tree at read time, unknown ids dropped.
    let topics: [FeedTopicWeight]
    /// The level-1 fallback (the item's `FeedTopic`) when no node is known.
    let fallbackTopic: FeedTopic?
    /// The key creator and outlet affinity is learned under: a YouTube channel id
    /// when the item carries one, an outlet id for an Okiri news summary, else the
    /// creator key (`FeedSource.creatorKey`). Empty for Okiri's own cards (no creator taste).
    let creatorKey: String
    /// Every key a follow of this creator or outlet may name (channel id, outlet id, creator key).
    let followKeys: Set<String>
    /// A music video (`TasteMusic.isMusic`; FE-8's `FeedItem.isMusic` agrees). Only videos are music.
    let isMusic: Bool

    init(itemId: String, kind: FeedKind, topics: [FeedTopicWeight] = [], fallbackTopic: FeedTopic?,
         creatorKey: String, followKeys: Set<String> = [], isMusic: Bool = false) {
        self.itemId = itemId
        self.kind = kind
        self.topics = topics
        self.fallbackTopic = fallbackTopic
        self.creatorKey = creatorKey
        var keys = followKeys
        if !creatorKey.isEmpty { keys.insert(creatorKey) }
        self.followKeys = keys
        self.isMusic = isMusic
    }

    /// A feed card, read from what FE-8's v2 card carries (`topics`, `channelId`, an
    /// Okiri summary's outlet, the music tag); a direct-path card has none of it and
    /// falls back to its `FeedTopic`. `youTubeCategoryId` tags music where a source
    /// kept the category. A summary's creator is its outlet, never "Okiri".
    init(item: FeedItem, youTubeCategoryId: String? = nil, tree: FeedTopicTree) {
        let channel = item.channelId.flatMap { $0.isEmpty ? nil : $0 }
        let outlet = item.newsCredit.flatMap { $0.outletId.isEmpty ? nil : $0.outletId }
        let key: String
        var follow: Set<String> = []
        if !item.kind.isContent {
            key = ""
        } else if let official = item.official {   // task #35: the account is a creator of its own
            key = official.tasteKey
            follow.insert(key)
        } else if let outlet {
            key = outlet
            follow.insert(outlet)
        } else if item.source.platform == .okiri {
            key = ""
        } else {
            key = channel ?? item.source.creatorKey
            if let channel { follow.insert(channel) }
            if !item.source.creatorKey.isEmpty { follow.insert(item.source.creatorKey) }
        }
        let music = item.kind.isVideo
            && (item.isMusicTagged || TasteMusic.isMusic(topics: item.topics, fallback: item.topic,
                                                         youTubeCategoryId: youTubeCategoryId, tree: tree))
        self.init(itemId: item.id, kind: item.kind, topics: item.topics, fallbackTopic: item.topic,
                  creatorKey: key, followKeys: follow, isMusic: music)
    }

    /// A v2 wire candidate; nil for a kind this build does not show. A news summary's
    /// creator is its outlet (`news.sourceOutlet.id`), never "Okiri".
    init?(wire: FeedV2Item, tree: FeedTopicTree) {
        guard let kind = wire.contentKind else { return nil }
        let outlet = wire.news?.sourceOutlet.id
        let channel = wire.channelId.flatMap { $0.isEmpty ? nil : $0 }
        let named = FeedSource.key(for: wire.source.creator)
        let key: String
        var follow: Set<String> = []
        if let official = wire.official.flatMap({ FeedOfficialCredit($0) }) {   // task #35
            key = official.tasteKey
            follow.insert(key)
        } else if let outlet, !outlet.isEmpty {
            key = outlet
            follow.insert(outlet)
        } else if wire.source.feedPlatform == .okiri {
            key = ""
        } else {
            key = channel ?? named
            if let channel { follow.insert(channel) }
            if !named.isEmpty { follow.insert(named) }
        }
        self.init(itemId: wire.id, kind: kind, topics: wire.topics, fallbackTopic: wire.feedTopic,
                  creatorKey: key, followKeys: follow,
                  isMusic: kind.isVideo && TasteMusic.isMusic(topics: wire.topics, fallback: wire.feedTopic,
                                                              youTubeCategoryId: nil, tree: tree))
    }

    /// No creator taste (Okiri's own cards).
    var hasCreator: Bool { !creatorKey.isEmpty }
}

// MARK: - Music

/// The music type (owner, 8 December 2026): YouTube category 10 or the topic
/// tree's music domain. Language-neutral: the domain is found through its
/// `FeedTopic`, never a slug or a label.
nonisolated enum TasteMusic {
    /// The music domain's node id, nil when the tree has none.
    static func domain(in tree: FeedTopicTree) -> Int? { tree.level1Node(for: .music) }

    /// Whether a node is the music domain or below it.
    static func isMusicNode(_ id: Int, in tree: FeedTopicTree) -> Bool {
        guard let music = domain(in: tree) else { return false }
        return tree.level1(of: id) == music
    }

    /// Music when the YouTube category is music, any (known) node is in the music
    /// domain, or, with no known node, the item's level-1 topic is music.
    static func isMusic(topics: [FeedTopicWeight], fallback: FeedTopic?, youTubeCategoryId: String?,
                        tree: FeedTopicTree) -> Bool {
        if let category = youTubeCategoryId?.trimmingCharacters(in: .whitespaces),
           category == Tuning.tasteMusicYouTubeCategoryId { return true }
        let known = topics.filter { tree.contains($0.id) }
        if !known.isEmpty { return known.contains { isMusicNode($0.id, in: tree) } }
        return fallback == .music
    }

    /// The genre nodes among an item's topics: music nodes below the domain.
    static func genres(of topics: [FeedTopicWeight], in tree: FeedTopicTree) -> [FeedTopicWeight] {
        topics.filter { isMusicNode($0.id, in: tree) && (tree.depth(of: $0.id) ?? 1) >= 2 }
    }
}

// MARK: - What a reader passes in

/// The facts taste does not own: follows (FE-22) and profile priors (FE-17 declared
/// interests and Kiri facts, FE-16 search topics), already filtered for expiry.
nonisolated struct TasteReadContext: Hashable, Sendable {
    /// Followed channel ids, outlet ids or creator keys.
    var followedCreators: Set<String> = []
    /// Followed topic nodes (each gets the `feedFollowAffinityFloor`).
    var followedTopics: Set<Int> = []
    /// The profile layer P(t): node → weight 0…1.
    var profileTopics: [FeedTopicWeight] = []
    /// FE-15: the domain bandit's population prior p_d per level-1 node (the server's
    /// smoothed completion at the band); a domain missing here keeps the flat prior.
    var domainPriors: [Int: Double] = [:]

    init(followedCreators: Set<String> = [], followedTopics: Set<Int> = [], profileTopics: [FeedTopicWeight] = []) {
        self.followedCreators = followedCreators
        self.followedTopics = followedTopics
        self.profileTopics = profileTopics
    }
}

/// Where a card sat for the learner when they left it (the §2.6 disentangling):
/// a skip on a card above the learner's window counts less for taste and is a
/// difficulty signal instead.
nonisolated enum TasteFitClass: String, Hashable, Sendable {
    case comfort, easy, stretch, ineligible, unknown

    /// Stretch or ineligible: below the comfort window.
    var isBelowWindow: Bool { self == .stretch || self == .ineligible }

    /// From FE-6's coverage class.
    init(_ coverageClass: CoverageClass?) {
        switch coverageClass {
        case .comfort?: self = .comfort
        case .easy?: self = .easy
        case .stretch?: self = .stretch
        case .ineligible?: self = .ineligible
        case nil: self = .unknown
        }
    }

    /// From FE-12's slot zone (the flow controller's view of a card).
    init(zone: FeedSlotZone?) {
        switch zone {
        case .comfort?: self = .comfort
        case .stretch?: self = .stretch
        case .hard?: self = .ineligible
        case nil: self = .unknown
        }
    }
}

// MARK: - What a reader gets

/// Taste of one candidate, every term named (§2.4). FE-10 turns these into P̂s.
nonisolated struct TasteScore: Hashable, Sendable {
    /// Σ w·A(t): long-term back-off over the item's nodes (decayed; followed topics floored).
    var longTerm: Double = 0
    /// Σ w·S(t): this session's layer.
    var session: Double = 0
    /// Σ w·P(t): the profile priors passed in.
    var profile: Double = 0
    /// clamp(longTerm + feedSessionAffinityWeight·session + feedProfileAffinityWeight·profile, −1, 1).
    var combined: Double = 0
    /// Creator or outlet affinity Cr, −1…1; 1 while followed.
    var creator: Double = 0
    /// Format affinity Fm of the card's kind, −1…1.
    var format: Double = 0
    /// Music appetite for a music item (−1…1); 0 for anything else.
    var music: Double = 0
    var followedCreator = false
    var followedTopic = false
    /// Shares a level-2 node or a creator with a "not interested" in the last `tasteNearBlockedDays`.
    var nearBlocked = false
    /// The item's level-1 domain node (bandit, spacing), nil when unknown.
    var domain: Int? = nil
    /// Decayed impressions behind `longTerm` (its nodes, and their parents at the
    /// parent share): how sure the taste is. Low evidence is what exploration is for.
    var evidence: Double = 0
}

/// A creator, outlet or artist with its affinity.
nonisolated struct TasteKeyedAffinity: Hashable, Sendable {
    let key: String
    let a: Double
}

/// What taste knows about music for this learner.
nonisolated struct TasteMusicProfile: Hashable, Sendable {
    /// How much they take to music when it comes (−1…1), from music outcomes.
    let appetite: Double
    /// How much music they want overall, as a share of content cards: the prior
    /// (`tasteMusicSharePrior`) scaled up or down by the appetite.
    let preferredShare: Double
    /// Decayed music impressions behind `appetite`.
    let evidence: Double
    /// Genre nodes they like, strongest first (positive only).
    let genres: [FeedNodeAffinity]
    /// Artists (music creators) they like, strongest first (positive only).
    let artists: [TasteKeyedAffinity]

    static let none = TasteMusicProfile(appetite: 0, preferredShare: Tuning.tasteMusicSharePrior, evidence: 0,
                                        genres: [], artists: [])
}

/// The session's state as the composer reads it (§2.6 step 4).
nonisolated struct TasteSessionState: Hashable, Sendable {
    /// Content cards left this session.
    let contentCards: Int
    /// `feedBoredSkipRun` fast skips in a row: the next slot should explore.
    let isBored: Bool
    /// Struggling: prefer the easy class for `easyCardsLeft` more cards.
    let isStruggling: Bool
    let easyCardsLeft: Int

    static let fresh = TasteSessionState(contentCards: 0, isBored: false, isStruggling: false, easyCardsLeft: 0)
}

/// What a candidate request carries from taste (FE-8 copies it into `FeedV2Request`).
nonisolated struct TasteRequestHints: Hashable, Sendable {
    /// ≤ `FeedContract.maxRequestTopics` nodes, long-term and session merged; the
    /// learner's top music genres keep a few places while their appetite is positive.
    let topics: [FeedNodeAffinity]
    /// Level-1 domain slug → a Thompson sample from the domain bandit (0…1).
    let domainSamples: [String: Double]
    /// Muted domains and turned-down creators.
    let blockedTopics: [Int]
    let blockedCreators: [String]
    /// Music hints: genre nodes and artist keys they like, and the music share they want.
    let musicGenres: [Int]
    let musicArtists: [String]
    let musicShare: Double
}

// MARK: - The interface

/// The read-only taste FE-10's scorer and FE-11's composer consume, built once per
/// recompose (`TasteSnapshot` is the implementation).
nonisolated protocol TasteScoring: Sendable {
    /// Taste of one candidate.
    func score(_ item: TasteItemFeatures) -> TasteScore
    /// The learner's difficulty tolerance τ (`feedToleranceRange`): shifts FE-6's window.
    var difficultyTolerance: Double { get }
    var music: TasteMusicProfile { get }
    var session: TasteSessionState { get }
    /// The domain bandit has little evidence on this level-1 node (exploration slots).
    func hasLowEvidence(domain: Int) -> Bool
    /// Engine audit A5: how much the learner has seen of a domain that is still worth an
    /// exploration slot (decayed impressions; lower is newer), nil when it is not one:
    /// it has enough evidence, or the learner already likes it.
    func explorationNovelty(domain: Int) -> Double?
    /// One Thompson sample per level-1 taste domain (node id → 0…1).
    func domainSamples<G: RandomNumberGenerator>(using rng: inout G) -> [Int: Double]
}

nonisolated extension TasteScoring {
    /// By default every low-evidence domain is equally new.
    func explorationNovelty(domain: Int) -> Double? { hasLowEvidence(domain: domain) ? 0 : nil }
}
