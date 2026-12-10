//
//  SyntheticCatalogue.swift
//  OkiriTests
//
//  FE-1 (build plan §3, FE-1): the synthetic world the feed simulation runs in.
//  A topic tree of 12 domains × 6 level-2 nodes, 400 creators, and N items
//  (default 5,000) — 55% Shorts, 35% clips, 10% news — over the bands A1–C1,
//  each with a duration, a hidden quality, a publication day and a lexical
//  profile: lemma ranks drawn from a Zipf distribution over a synthetic
//  vocabulary whose size and band edges are the TARGET LANGUAGE'S OWN
//  (`TargetLanguageConfig.bandEdges`), harder bands reaching rarer ranks.
//
//  No target-language text anywhere: ids, numbers and "sim-…" tokens only.
//  Ranks are ground truth for the simulation (the "server"); they never reach a
//  FeedItem. `lexProfile` emits the wire shape (opaque ids and bands, no ranks)
//  for the packages that consume lexical profiles (FE-6, FE-8).
//

import Foundation
@testable import Okiri

// MARK: - Topic tree

/// The synthetic topic tree: 12 level-1 domains, each a distinct `FeedTopic` (the
/// grain today's engine sees), with 6 level-2 nodes each (the grain the learner's
/// true taste lives at, which today's engine cannot see). Node ids are
/// `domain × nodesPerDomain + slot`.
enum SimTopicTree {
    static let domainTopics: [FeedTopic] = [
        .sports, .music, .comedy, .film, .gaming, .travel,
        .lifestyle, .science, .technology, .politics, .economy, .society,
    ]
    static let nodesPerDomain = 6
    static var domainCount: Int { domainTopics.count }
    static var nodeCount: Int { domainCount * nodesPerDomain }

    /// Domains that publish news (the rest are video-only).
    static let newsDomains: [Int] = [0, 7, 8, 9, 10, 11]

    static func domain(ofNode node: Int) -> Int { node / nodesPerDomain }
    static func node(domain: Int, slot: Int) -> Int { domain * nodesPerDomain + slot }
    static func nodes(inDomain domain: Int) -> [Int] { (0..<nodesPerDomain).map { node(domain: domain, slot: $0) } }
    static func topic(ofDomain domain: Int) -> FeedTopic { domainTopics[domain] }
    static func domain(of topic: FeedTopic) -> Int? { domainTopics.firstIndex(of: topic) }
}

// MARK: - Items and creators

/// A creator: a YouTube channel or a news outlet, with a home domain, one or two
/// home nodes and a popularity.
struct SimCreator: Hashable, Sendable {
    let index: Int
    let isOutlet: Bool
    let homeDomain: Int
    let homeNodes: [Int]
    let popularity: Double
    /// Makes level-friendly content (A1/A2 heavy), as learner channels do.
    let learnerFriendly: Bool

    var name: String { isOutlet ? "sim-outlet-\(index)" : "sim-creator-\(index)" }
    var creatorKey: String { FeedSource.key(for: name) }
}

/// One catalogue item. Everything here is ground truth the engine never reads
/// directly; it sees only the `FeedItem` a candidate source makes of it.
struct SimItem: Hashable, Sendable {
    let index: Int
    let kind: FeedKind
    let node: Int
    let creator: Int
    /// The item's true difficulty band.
    let band: CEFRLevel
    /// Shorts: the whole length; clips: the source video's length; news: reading seconds.
    let durationSeconds: Int
    /// Hidden quality, about N(0, 1).
    let quality: Double
    /// Sim day of publication (negative = before the run starts).
    let publishDay: Double
    /// Unique lemma ranks in the played window (ground truth, never on the wire).
    let ranks: [Int]
    /// Token count per rank, parallel to `ranks`.
    let counts: [Int]
    let learnerFriendly: Bool

    var domain: Int { SimTopicTree.domain(ofNode: node) }
    var topic: FeedTopic { SimTopicTree.topic(ofDomain: domain) }
    var tokenCount: Int { counts.reduce(0, +) }

    /// The feed id: `yt:<11 chars>` for videos, `news:sim-<n>` for news.
    var feedId: String { kind == .news ? "news:sim-\(index)" : "yt:\(videoId)" }
    /// An 11-character video id ("s" + 10 digits).
    var videoId: String {
        let digits = String(index)
        return "s" + String(repeating: "0", count: max(0, 10 - digits.count)) + digits
    }
}

// MARK: - Catalogue

/// The generated world for one target language. Deterministic for a seed.
struct SyntheticCatalogue: Sendable {
    let language: TargetLanguageConfig
    let creators: [SimCreator]
    let items: [SimItem]
    /// Synthetic vocabulary size: the language's last band edge (ranks above it are band 8).
    let vocabularySize: Int
    /// Array offset by feed id.
    let indexById: [String: Int]
    /// The Zipf tables for this vocabulary (also used to rewrite news at a level).
    let sampler: ZipfSampler

    /// The default catalogue size (build plan FE-1).
    static let defaultItemCount = 5_000
    static let defaultCreatorCount = 400
    /// Of the creators, how many are news outlets.
    static let outletCount = 30
    /// Kind mix: Shorts, clips, news.
    static let kindShares: [(FeedKind, Double)] = [(.short, 0.55), (.clip, 0.35), (.news, 0.10)]
    /// Band mix for native video content (A1…C1), and for learner-friendly creators.
    static let nativeBandShares: [Double] = [0.08, 0.15, 0.27, 0.30, 0.20]
    static let friendlyBandShares: [Double] = [0.45, 0.35, 0.15, 0.05, 0.0]
    /// News is written for adults: B1–C1 (the v1 world; FE-14 rewrites at the level).
    static let newsBandShares: [Double] = [0.0, 0.05, 0.40, 0.42, 0.13]
    static let bands: [CEFRLevel] = [.A1, .A2, .B1, .B2, .C1]
    /// Share of video creators that are learner-friendly.
    static let friendlyCreatorShare = 0.12
    /// Publication days are spread over this range around the run's day 0.
    static let publishDayRange: ClosedRange<Double> = -60...70

    // Lexical model (calibrated so an item at a learner's band sits near the learner's
    // comfort plateau and two bands up falls below its floor; see FeedSimulationTests).
    /// Zipf exponent per band (easier = steeper head).
    static let zipfExponent: [CEFRLevel: Double] = [.A1: 1.45, .A2: 1.25, .B1: 1.12, .B2: 1.03, .C1: 0.97]
    /// Highest rank a band draws from, as a share of the vocabulary.
    static let zipfReach: [CEFRLevel: Double] = [.A1: 1.0 / 6, .A2: 1.0 / 3, .B1: 2.0 / 3, .B2: 1.0, .C1: 1.0]
    /// Per-item chance range of a rare token (from the upper half of the vocabulary).
    static let rareTokenShareMax = 0.04
    /// Tokens in the played window by kind.
    static let tokenRange: [FeedKind: ClosedRange<Int>] = [.short: 40...100, .clip: 120...260, .news: 80...160]

    init(language: TargetLanguageConfig, seed: UInt64, itemCount: Int = defaultItemCount,
         creatorCount: Int = defaultCreatorCount) {
        self.language = language
        let vocab = language.bandEdges.last ?? 12_000
        vocabularySize = vocab
        var rng = SeededGenerator(seed: seed)

        // Creators: outlets live in news domains; channels spread over all domains.
        var creators: [SimCreator] = []
        for i in 0..<creatorCount {
            let isOutlet = i < Self.outletCount
            let domain = isOutlet
                ? SimTopicTree.newsDomains[Int(rng.next() % UInt64(SimTopicTree.newsDomains.count))]
                : Int(rng.next() % UInt64(SimTopicTree.domainCount))
            let first = SimTopicTree.node(domain: domain, slot: Int(rng.next() % UInt64(SimTopicTree.nodesPerDomain)))
            var nodes = [first]
            if rng.uniform() < 0.4 {
                let second = SimTopicTree.node(domain: domain, slot: Int(rng.next() % UInt64(SimTopicTree.nodesPerDomain)))
                if second != first { nodes.append(second) }
            }
            // Popularity: log-normal-ish, a few big channels.
            let popularity = Self.normal(&rng) * 0.8 + (rng.uniform() < 0.05 ? 1.5 : 0)
            let friendly = !isOutlet && rng.uniform() < Self.friendlyCreatorShare
            creators.append(SimCreator(index: i, isOutlet: isOutlet, homeDomain: domain, homeNodes: nodes,
                                       popularity: popularity, learnerFriendly: friendly))
        }
        self.creators = creators
        let outlets = creators.filter { $0.isOutlet }
        let channels = creators.filter { !$0.isOutlet }

        let sampler = ZipfSampler(vocabularySize: vocab)
        self.sampler = sampler
        var items: [SimItem] = []
        items.reserveCapacity(itemCount)
        for index in 0..<itemCount {
            let kind = Self.pick(Self.kindShares.map { $0.1 }, &rng).map { Self.kindShares[$0].0 } ?? .short
            let creator = kind == .news
                ? outlets[Int(rng.next() % UInt64(outlets.count))]
                : channels[Int(rng.next() % UInt64(channels.count))]
            // Mostly the creator's home nodes; sometimes another node of the domain.
            let node = rng.uniform() < 0.8
                ? creator.homeNodes[Int(rng.next() % UInt64(creator.homeNodes.count))]
                : SimTopicTree.node(domain: creator.homeDomain, slot: Int(rng.next() % UInt64(SimTopicTree.nodesPerDomain)))
            let shares = kind == .news ? Self.newsBandShares
                : (creator.learnerFriendly ? Self.friendlyBandShares : Self.nativeBandShares)
            let band = Self.bands[Self.pick(shares, &rng) ?? 2]
            let duration: Int
            switch kind {
            case .short: duration = 15 + Int(rng.next() % 46)
            case .clip: duration = 240 + Int(rng.next() % 1_260)
            default: duration = 40 + Int(rng.next() % 80)
            }
            let quality = Self.normal(&rng) + 0.3 * creator.popularity
            let publish = rng.uniform(in: Self.publishDayRange)
            let tokens = Self.tokenRange[kind].map { $0.lowerBound + Int(rng.next() % UInt64($0.count)) } ?? 80
            let rare = rng.uniform() * Self.rareTokenShareMax
            let lex = sampler.profile(band: band, tokens: tokens, rareShare: rare, rng: &rng)
            items.append(SimItem(index: index, kind: kind, node: node, creator: creator.index, band: band,
                                 durationSeconds: duration, quality: quality, publishDay: publish,
                                 ranks: lex.ranks, counts: lex.counts, learnerFriendly: creator.learnerFriendly))
        }
        self.items = items
        indexById = Self.offsets(for: items)
    }

    /// Preserve stable item, creator and lemma identities in inventory-only experiments.
    func withInventory(_ items: [SimItem]) -> Self {
        Self(language: language, creators: creators, items: items, vocabularySize: vocabularySize, sampler: sampler)
    }

    private init(language: TargetLanguageConfig, creators: [SimCreator], items: [SimItem], vocabularySize: Int,
                 sampler: ZipfSampler) {
        self.language = language
        self.creators = creators
        self.items = items
        self.vocabularySize = vocabularySize
        self.sampler = sampler
        indexById = Self.offsets(for: items)
    }

    private static func offsets(for items: [SimItem]) -> [String: Int] {
        Dictionary(items.enumerated().map { ($0.element.feedId, $0.offset) }, uniquingKeysWith: { first, _ in first })
    }

    func item(feedId: String) -> SimItem? { indexById[feedId].map { items[$0] } }
    func creator(of item: SimItem) -> SimCreator { creators[item.creator] }

    /// The frequency band (1…8) of a rank, from the language's own edges.
    func band(ofRank rank: Int) -> Int { language.band(forRank: rank) }

    /// The wire lexical profile (FE-0 contract): opaque lemma ids, counts and bands,
    /// surface forms as tokens — no ranks.
    func lexProfile(_ item: SimItem) -> FeedLexProfile {
        let ids = item.ranks.map { Self.opaqueId(rank: $0) }
        var forms: [String: Int] = [:]
        for id in ids { forms["w\(id)"] = id }
        return FeedLexProfile(lemmaIds: ids, counts: item.counts, bands: item.ranks.map { band(ofRank: $0) },
                              forms: forms, wps: nil, sps: nil)
    }

    /// A rank → opaque id bijection (the server's lemma ids are not ranks).
    static func opaqueId(rank: Int) -> Int { (rank &* 7_919) % 1_000_003 + 1 }

    // MARK: Random helpers

    /// Index drawn with the given weights; nil when they sum to zero.
    static func pick(_ weights: [Double], _ rng: inout SeededGenerator) -> Int? {
        let total = weights.reduce(0, +)
        guard total > 0 else { return nil }
        var roll = rng.uniform() * total
        for (i, w) in weights.enumerated() {
            roll -= w
            if roll < 0 { return i }
        }
        return weights.lastIndex { $0 > 0 }
    }

    /// A standard normal draw (Box–Muller).
    static func normal(_ rng: inout SeededGenerator) -> Double {
        let u1 = max(1e-12, rng.uniform())
        let u2 = rng.uniform()
        return (-2 * log(u1)).squareRoot() * cos(2 * Double.pi * u2)
    }
}

// MARK: - Zipf sampling

/// Truncated Zipf draws over ranks 1…reach(band), one cumulative table per band.
struct ZipfSampler: Sendable {
    let vocabularySize: Int
    private let tables: [CEFRLevel: [Double]]

    init(vocabularySize: Int) {
        self.vocabularySize = vocabularySize
        var tables: [CEFRLevel: [Double]] = [:]
        for band in SyntheticCatalogue.bands {
            let reach = max(10, Int(Double(vocabularySize) * (SyntheticCatalogue.zipfReach[band] ?? 1)))
            let s = SyntheticCatalogue.zipfExponent[band] ?? 1
            var cumulative: [Double] = []
            cumulative.reserveCapacity(reach)
            var total = 0.0
            for rank in 1...reach {
                total += 1 / pow(Double(rank), s)
                cumulative.append(total)
            }
            tables[band] = cumulative.map { $0 / total }
        }
        self.tables = tables
    }

    /// One rank for a band.
    func rank(band: CEFRLevel, rng: inout SeededGenerator) -> Int {
        guard let table = tables[band], !table.isEmpty else { return 1 }
        let u = rng.uniform()
        var lo = 0, hi = table.count - 1
        while lo < hi {
            let mid = (lo + hi) / 2
            if table[mid] < u { lo = mid + 1 } else { hi = mid }
        }
        return lo + 1
    }

    /// A window's unique ranks and counts.
    func profile(band: CEFRLevel, tokens: Int, rareShare: Double, rng: inout SeededGenerator) -> (ranks: [Int], counts: [Int]) {
        var counts: [Int: Int] = [:]
        let rareFloor = max(1, vocabularySize / 2)
        for _ in 0..<max(1, tokens) {
            let r: Int
            if rng.uniform() < rareShare {
                r = rareFloor + Int(rng.next() % UInt64(max(1, vocabularySize - rareFloor)))
            } else {
                r = rank(band: band, rng: &rng)
            }
            counts[r, default: 0] += 1
        }
        let ranks = counts.keys.sorted()
        return (ranks, ranks.map { counts[$0] ?? 0 })
    }
}
