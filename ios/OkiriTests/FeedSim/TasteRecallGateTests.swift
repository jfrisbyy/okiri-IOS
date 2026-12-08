//
//  TasteRecallGateTests.swift
//  OkiriTests
//
//  FE-9's FE-1 gate (build plan FE-9 "Acceptance": the taste-recall gate, time to
//  personalise improves over the baseline). The synthetic learners of FE-1 scroll
//  sessions of content cards; the ENGINE's taste v2 — `FeedTaste.learn` and
//  `FeedSession` fed only the signals a learner gives (dwell, replays, skips,
//  likes, saves, shares, "not interested"), read through `TasteSnapshot` — picks
//  every next card from the session's candidate pool, re-ranked after every
//  swipe. Recall is the share of content cards in the learner's TRUE top-3
//  level-2 nodes (the FE-1 metric), for session 1 cards 1–15 and sessions 3+.
//
//  This is a component gate: cards are ranked by taste alone (plus slot-based
//  exploration on the domain bandit's samples and creator spacing), from a
//  candidate pool a test double of the v2 server builds from the engine's own
//  request hints (`TasteRequestHints`: interest nodes ∝ affinity, adjacent nodes,
//  explore domains, the rest at random), restricted to the band window and to
//  items the learner can follow (FE-6's gate shows the engine selects those).
//  The feed-level G4 (through the real FeedModel and ranker) needs FE-10's scorer
//  to read taste v2 and FE-11's slots, so its marker moves to FE-10.
//
//  The control is the same machinery with the level-1 view only (today's
//  per-`FeedTopic` taste, flat over 12 domains): what FE-9's grain adds.
//
//  No target-language text: ids, numbers and "sim-…" labels only.
//

import Foundation
import Testing
@testable import Okiri

/// The synthetic topic tree as a real `FeedTopicTree` (12 domains × 6 level-2 nodes).
enum SimTasteTree {
    static func domainId(_ domain: Int) -> Int { 100 + domain }
    static func nodeId(_ node: Int) -> Int { 1_000 + node }

    static let tree: FeedTopicTree = {
        var nodes: [FeedTopicNode] = []
        for d in 0..<SimTopicTree.domainCount {
            let topic = SimTopicTree.topic(ofDomain: d)
            nodes.append(FeedTopicNode(id: domainId(d), parent: nil, slug: topic.rawValue, label: "sim-domain-\(d)",
                                       feedTopic: topic.rawValue, taste: nil, sensitive: nil))
            for n in SimTopicTree.nodes(inDomain: d) {
                nodes.append(FeedTopicNode(id: nodeId(n), parent: domainId(d), slug: "sim_node_\(n)", label: "sim-node-\(n)",
                                           feedTopic: nil, taste: nil, sensitive: nil))
            }
        }
        return FeedTopicTree(version: 1, nodes: nodes, youtubeCategories: [:], newsCategories: [:])
    }()

    static func features(_ item: SimItem, catalogue: SyntheticCatalogue) -> TasteItemFeatures {
        TasteItemFeatures(itemId: item.feedId, kind: item.kind, topics: [FeedTopicWeight(id: nodeId(item.node), w: 1)],
                          fallbackTopic: item.topic, creatorKey: catalogue.creator(of: item).creatorKey,
                          isMusic: item.kind.isVideo && item.topic == .music)
    }
}

/// Which ranking picks the cards.
enum SimTasteArm: String, Sendable {
    /// Taste v2 (the engine under test).
    case v2
    /// The level-1 view only (today's per-`FeedTopic` taste): the control.
    case levelOne
    /// The truth: every followable unseen item, the learner's true top nodes first (the inventory's ceiling).
    case oracle
}

struct SimTasteRecallResult {
    let archetype: SimArchetype
    let languageCode: String
    let arm: SimTasteArm
    /// Followable items in the true top-3 nodes (the inventory recall is bounded by).
    let topInventory: Int
    /// Share of the true top-3 nodes among the engine's 10 highest level-2 nodes at the end (chance: 10 of 72).
    let learnedTopHit10: Double
    let session1To15: Double
    let fromSession3: Double
    let bySession: [Double]
    /// Music archetype only: the engine's music profile at the end.
    let musicAppetite: Double
    let musicShare: Double
    let topGenreIsTrue: Bool
}

enum SimTasteRecallGate {
    static let sessions = 5
    static let cardsPerSession = 30
    static let poolSize = 150
    /// Server double quotas (§2.2 shape): interest, adjacent, explore; the rest at random.
    static let interestShare = 0.45
    static let adjacentShare = 0.10
    static let exploreShare = 0.15
    static let interestSampleTopics = 8
    /// Device: exploration slots (§2.4: 15%, never the first 2 cards), creator spacing 4.
    static let explorationEvery = 7
    static let creatorSpacing = 4
    /// The ranking's taste weights (a stand-in for FE-10's P̂c terms, β_aff : β_cre : β_fmt).
    static let creatorWeight = 0.4
    static let formatWeight = 0.25
    /// Spread of the bandit draw on a node with no evidence.
    static let drawScale = 0.3
    /// Gate margins (test constants): recall from session 3 at least this many times the
    /// level-1 view's, and this far above the wave-1 baseline; the learned ranking's
    /// top-3-in-top-10 at least this many times chance.
    static let controlFactor = 1.5
    static let baselineMargin = 0.05
    static let hitFactor = 2.0

    static func run(_ archetype: SimArchetype, catalogue: SyntheticCatalogue, seed: UInt64, arm: SimTasteArm) -> SimTasteRecallResult {
        let tasteV2 = arm != .levelOne
        let tree = SimTasteTree.tree
        let viewer = SyntheticViewer(archetype: archetype, catalogue: catalogue, seed: seed)
        let level = archetype.spec.level
        let top = Set(viewer.topNodes(3))
        var rng = SeededGenerator(seed: seed &* 7_919 &+ UInt64(archetype.spec.number) &+ (arm == .v2 ? 0 : arm == .levelOne ? 1 : 2))
        var taste = FeedTaste()
        var session = FeedSession()
        var seen = Set<String>()
        let base = EngineFixtures.now
        // What the learner can follow in the band window (FE-6's engine selects these).
        let followable = catalogue.items.filter {
            SimComprehensibilityGate.inWindow($0.band, level: level) && viewer.fitOf($0) >= SimBehaviour.tooHardFit
        }
        var recallBySession: [Double] = []
        var first15: [Bool] = []
        var later: [Bool] = []

        for s in 0..<sessions {
            let start = base.addingTimeInterval(Double(s) * 86_400)
            session.touch(start)
            let snapshot = TasteSnapshot(taste: taste, session: session, tree: tree, now: start)
            let hints = snapshot.requestHints(using: &rng)
            let unseen = followable.filter { !seen.contains($0.feedId) }
            var pool = arm == .oracle ? unseen
                : nominate(from: unseen, hints: hints, tasteV2: tasteV2, taste: taste, snapshot: snapshot, rng: &rng)
            var recentCreators: [Int] = []
            var hits = 0, shown = 0
            for card in 0..<cardsPerSession {
                guard !pool.isEmpty else { break }
                let now = start.addingTimeInterval(Double(card) * 40)
                let snap = TasteSnapshot(taste: taste, session: session, tree: tree, now: now)
                let explore = card >= 2 && (card % explorationEvery == explorationEvery - 1 || session.isBored)
                let spaced = pool.indices.filter { !recentCreators.suffix(creatorSpacing).contains(pool[$0].creator) }
                let candidates = spaced.isEmpty ? Array(pool.indices) : spaced
                let pick: Int
                if arm == .oracle {
                    pick = candidates.max { a, b in
                        let ta = (top.contains(pool[a].node) ? 10 : 0) + viewer.taste(pool[a])
                        let tb = (top.contains(pool[b].node) ? 10 : 0) + viewer.taste(pool[b])
                        return ta != tb ? ta < tb : pool[a].index > pool[b].index
                    } ?? candidates[0]
                } else if explore, let index = exploreIndex(candidates, pool: pool, snapshot: snap, rng: &rng) {
                    pick = index
                } else {
                    // Taste v2 is read the way a bandit reads it: the value plus a draw whose
                    // spread shrinks with the evidence behind it (`TasteScore.evidence`).
                    let scored = candidates.map { i -> (Int, Double) in
                        (i, value(pool[i], snap: snap, taste: taste, tasteV2: tasteV2, catalogue: catalogue, now: now,
                                  draw: tasteV2 ? SyntheticCatalogue.normal(&rng) : 0))
                    }
                    pick = scored.max { $0.1 != $1.1 ? $0.1 < $1.1 : $0.0 > $1.0 }?.0 ?? candidates[0]
                }
                let item = pool.remove(at: pick)
                seen.insert(item.feedId)
                recentCreators.append(item.creator)
                let hit = top.contains(item.node)
                hits += hit ? 1 : 0
                shown += 1
                if s == 0 && card < 15 { first15.append(hit) }
                if s >= 2 { later.append(hit) }

                // The learner reacts; the engine learns from the signals only.
                let r = viewer.react(to: item, playSeconds: Double(item.durationSeconds))
                let features = SimTasteTree.features(item, catalogue: catalogue)
                let fit = TasteFitClass(r.coverageClass == .comfort ? .comfort : r.coverageClass == .easy ? .easy
                                        : r.coverageClass == .stretch ? .stretch : .ineligible)
                var signals: [FeedSignal] = []
                if r.fastSkip { signals.append(.skippedFast) }
                else { signals.append(item.kind == .news ? .read(fraction: r.fraction) : .watched(fraction: r.fraction)) }
                if r.liked { signals.append(.liked) }
                if r.saved { signals.append(.saved) }
                if r.shared { signals.append(.shared) }
                if r.notInterested { signals.append(.notInterested) }
                let neutral = taste.dwellNeutral(item.kind)
                for signal in signals {
                    let feedItem = FeedItem(id: item.feedId, kind: item.kind, topic: item.topic, level: nil, title: "sim-\(item.index)",
                                            source: FeedSource(creator: catalogue.creator(of: item).name, platform: item.kind == .news ? .news : .youtube, url: nil))
                    taste.record(signal, item: feedItem, features: features, fit: fit, tree: tree, now: now)
                    session.learn(signal, features: features, fit: fit, neutral: neutral, tree: tree, now: now)
                }
                taste.learnWordTaps(r.wordTaps, fit: fit, now: now)
                session.contentCardLeft(FeedSessionOutcome(fastSkip: r.fastSkip, tooHard: r.tooHard), now: now)
                if r.notInterested { pool.removeAll { $0.creator == item.creator } }
            }
            recallBySession.append(shown == 0 ? 0 : Double(hits) / Double(shown))
        }
        let end = TasteSnapshot(taste: taste, tree: tree, now: base.addingTimeInterval(Double(sessions) * 86_400))
        var learned: [(node: Int, value: Double)] = []
        for node in 0..<SimTopicTree.nodeCount {
            let domainTopic = SimTopicTree.topic(ofDomain: SimTopicTree.domain(ofNode: node))
            let v: Double = tasteV2 ? end.longTermBackOff(SimTasteTree.nodeId(node)) : taste.affinity(for: domainTopic)
            learned.append((node, v))
        }
        learned.sort { a, b in a.value != b.value ? a.value > b.value : a.node < b.node }
        let topLearned = Set(learned.prefix(10).map { $0.node })
        let hits10 = top.filter { topLearned.contains($0) }.count
        let hit10: Double = arm == .oracle ? 1 : Double(hits10) / Double(max(1, top.count))
        let trueGenres = Set(viewer.topNodes(6).filter { SimTopicTree.domain(ofNode: $0) == 1 }.map(SimTasteTree.nodeId))
        func share(_ xs: [Bool]) -> Double { xs.isEmpty ? 0 : Double(xs.filter { $0 }.count) / Double(xs.count) }
        return SimTasteRecallResult(archetype: archetype, languageCode: catalogue.language.code, arm: arm,
                                    topInventory: followable.filter { top.contains($0.node) }.count, learnedTopHit10: hit10,
                                    session1To15: share(first15), fromSession3: share(later), bySession: recallBySession,
                                    musicAppetite: end.music.appetite, musicShare: end.music.preferredShare,
                                    topGenreIsTrue: end.music.genres.first.map { trueGenres.contains($0.id) } ?? false)
    }

    /// The ranking value: taste v2's combined taste plus creator and format terms, or
    /// (control) the level-1 view of the item's `FeedTopic`. A tiny seeded jitter breaks ties.
    static func value(_ item: SimItem, snap: TasteSnapshot, taste: FeedTaste, tasteV2: Bool, catalogue: SyntheticCatalogue,
                      now: Date, draw: Double) -> Double {
        let tie = Double((item.index &* 2_654_435_761) % 1_000) / 1_000_000
        guard tasteV2 else { return taste.affinity(for: item.topic) + tie }
        let s = snap.score(SimTasteTree.features(item, catalogue: catalogue))
        return s.combined + creatorWeight * s.creator + formatWeight * s.format + 0.3 * s.music - (s.nearBlocked ? 1 : 0)
            + drawScale * draw / (1 + s.evidence).squareRoot() + tie
    }

    /// An exploration slot: the low-evidence domain with the highest bandit sample, its best-valued item.
    static func exploreIndex(_ candidates: [Int], pool: [SimItem], snapshot: TasteSnapshot, rng: inout SeededGenerator) -> Int? {
        let samples = snapshot.domainSamples(using: &rng)
        let ranked = samples.filter { snapshot.hasLowEvidence(domain: $0.key) }.sorted { $0.value > $1.value }
        for (domain, _) in ranked {
            if let index = candidates.first(where: { SimTasteTree.domainId(pool[$0].domain) == domain }) { return index }
        }
        return nil
    }

    /// The server double: interest nodes sampled ∝ affinity from the request's topics,
    /// adjacent nodes (siblings of the top level-2 nodes), explore domains (the
    /// highest bandit samples), then the rest at random, `poolSize` in all.
    static func nominate(from eligible: [SimItem], hints: TasteRequestHints, tasteV2: Bool, taste: FeedTaste,
                         snapshot: TasteSnapshot, rng: inout SeededGenerator) -> [SimItem] {
        let tree = SimTasteTree.tree
        var shuffled = eligible
        shuffled.shuffle(using: &rng)
        var out: [SimItem] = []
        var taken = Set<String>()
        func take(_ quota: Int, where match: (SimItem) -> Bool) {
            var n = 0
            for item in shuffled where n < quota && !taken.contains(item.feedId) && match(item) {
                out.append(item)
                taken.insert(item.feedId)
                n += 1
            }
        }
        // Interest: the control's request carries per-domain affinities only (today's taste).
        let topics: [FeedNodeAffinity] = tasteV2 ? hints.topics
            : FeedTopic.allCases.compactMap { t in
                let a = taste.affinity(for: t)
                guard a != 0, let id = tree.level1Node(for: t) else { return nil }
                return FeedNodeAffinity(id: id, a: a)
            }
        let positive = topics.filter { $0.a > 0.02 }
        let keyed = positive.map { ($0.id, pow(max(1e-12, rng.uniform()), 1 / $0.a)) }.sorted { $0.1 > $1.1 }
        let sampled = keyed.prefix(interestSampleTopics).map(\.0)
        var interestNodes = Set<Int>()
        for id in sampled { interestNodes.insert(id); for c in tree.children(of: id) { interestNodes.insert(c) } }
        take(Int(Double(poolSize) * interestShare)) { interestNodes.contains(SimTasteTree.nodeId($0.node)) }
        // Adjacent: siblings of the top level-2 nodes.
        let level2 = positive.filter { tree.depth(of: $0.id) == 2 }.sorted { $0.a > $1.a }.prefix(3).map(\.id)
        let adjacent = Set(level2.flatMap { tree.siblings(of: $0) }).subtracting(interestNodes)
        take(Int(Double(poolSize) * adjacentShare)) { adjacent.contains(SimTasteTree.nodeId($0.node)) }
        // Explore: the bandit's highest samples among low-evidence domains.
        let explore = hints.domainSamples.compactMap { slug, sample -> (Int, Double)? in
            guard let id = tree.id(forSlug: slug), snapshot.hasLowEvidence(domain: id) else { return nil }
            return (id, sample)
        }.sorted { $0.1 > $1.1 }.prefix(3).map(\.0)
        take(Int(Double(poolSize) * exploreShare)) { explore.contains(SimTasteTree.domainId($0.domain)) }
        take(poolSize - out.count) { _ in true }
        return out
    }

    static func report(_ results: [SimTasteRecallResult]) -> String {
        func pct(_ x: Double) -> String { String(format: "%5.1f%%", x * 100) }
        var lines = ["=== FE-9 taste-recall gate (taste-ranked cards, true top-3 level-2 nodes) ===",
                     "lang archetype            arm       top inv  hit@10  s1 c1–15  s3+     by session"]
        for r in results {
            lines.append("\(r.languageCode.padding(toLength: 4, withPad: " ", startingAt: 0)) \(r.archetype.rawValue.padding(toLength: 20, withPad: " ", startingAt: 0)) \(r.arm.rawValue.padding(toLength: 9, withPad: " ", startingAt: 0)) \(String(format: "%5d", r.topInventory))   \(pct(r.learnedTopHit10))  \(pct(r.session1To15))  \(pct(r.fromSession3))  \(r.bySession.map(pct).joined(separator: " "))")
        }
        return lines.joined(separator: "\n")
    }
}

@MainActor
struct FeedSimTasteRecallGateTests {
    @Test func tasteV2PersonalisesFasterThanTheLevelOneView() {
        var v2: [SimTasteRecallResult] = [], v1: [SimTasteRecallResult] = [], oracle: [SimTasteRecallResult] = []
        for catalogue in [SimWorld.french, SimWorld.synthetic] {
            for archetype in SimArchetype.allCases {
                v2.append(SimTasteRecallGate.run(archetype, catalogue: catalogue, seed: 1, arm: .v2))
                v1.append(SimTasteRecallGate.run(archetype, catalogue: catalogue, seed: 1, arm: .levelOne))
                oracle.append(SimTasteRecallGate.run(archetype, catalogue: catalogue, seed: 1, arm: .oracle))
            }
        }
        print(SimTasteRecallGate.report(v2 + v1 + oracle))
        func mean(_ rs: [SimTasteRecallResult], _ key: (SimTasteRecallResult) -> Double) -> Double {
            rs.isEmpty ? 0 : rs.map(key).reduce(0, +) / Double(rs.count)
        }
        let s3 = v2.map(\.fromSession3), s1 = v2.map(\.session1To15)
        func pct(_ x: Double?) -> String { String(format: "%.1f%%", (x ?? 0) * 100) }
        let chanceHit10 = 10.0 / Double(SimTopicTree.nodeCount)
        // Asserted: taste v2 personalises clearly faster than the level-1 view it replaces and
        // than the wave-1 baseline, and its learned ranking finds the learners' true top nodes.
        let gate = SimGate(
            id: "G4·FE-9",
            text: "taste recall (component, fr + xx): taste v2's recall from session 3 ≥ \(SimTasteRecallGate.controlFactor)× the level-1 view's and ≥ the wave-1 baseline + \(pct(SimTasteRecallGate.baselineMargin)); session 1 cards 1–15 above both; true top-3 nodes in the engine's top 10 ≥ \(SimTasteRecallGate.hitFactor)× chance and above the level-1 view",
            expectedToFailUntil: nil,
            passed: mean(v2, \.fromSession3) >= SimTasteRecallGate.controlFactor * mean(v1, \.fromSession3)
                && mean(v2, \.fromSession3) >= FeedSimBaseline.tasteRecallFromSession3 + SimTasteRecallGate.baselineMargin
                && mean(v2, \.session1To15) > mean(v1, \.session1To15)
                && mean(v2, \.session1To15) > FeedSimBaseline.tasteRecallSession1
                && mean(v2, \.learnedTopHit10) >= SimTasteRecallGate.hitFactor * chanceHit10
                && mean(v2, \.learnedTopHit10) > mean(v1, \.learnedTopHit10),
            detail: "taste v2: s1 c1–15 \(pct(mean(v2, \.session1To15))), s3+ \(pct(mean(v2, \.fromSession3))) (min \(pct(s3.min()))), top-3 in top 10 \(pct(mean(v2, \.learnedTopHit10))); level-1 view: \(pct(mean(v1, \.session1To15))), \(pct(mean(v1, \.fromSession3))), \(pct(mean(v1, \.learnedTopHit10))); chance \(pct(chanceHit10)); inventory ceiling (oracle) s3+ \(pct(mean(oracle, \.fromSession3))); wave-1 baseline \(pct(FeedSimBaseline.tasteRecallSession1)), \(pct(FeedSimBaseline.tasteRecallFromSession3))")
        // The plan's absolute G4 thresholds, reported. In this component world they are bounded by
        // the inventory (the oracle above) and, in session 1, by the cold start: FE-15's first
        // session (starter set) and FE-11's exploration slots carry them; the feed-level G4 is FE-10's.
        let absolute = SimGate(
            id: "G4·FE-9 abs",
            text: "taste recall ≥ \(FeedSimGates.tasteRecallSession1) by content card 15 of session 1 and ≥ \(FeedSimGates.tasteRecallFromSession3) from session 3, every learner",
            expectedToFailUntil: "FE-15",
            passed: s1.allSatisfy { $0 >= FeedSimGates.tasteRecallSession1 } && s3.allSatisfy { $0 >= FeedSimGates.tasteRecallFromSession3 },
            detail: "s1 min \(pct(s1.min())), s3+ min \(pct(s3.min()))")
        print(FeedSimulationTests.gateReport([gate, absolute]))
        #expect(gate.passed, "\(gate.id): \(gate.detail)")

        // Music: the engine's music profile at the end, for the music lover and the news junkie.
        let musicLover = v2.filter { $0.archetype == .a2MusicFood }
        let junkie = v2.filter { $0.archetype == .b1NewsJunkie }
        print("music: " + (musicLover + junkie).map { "\($0.languageCode)/\($0.archetype.rawValue) appetite \(String(format: "%.2f", $0.musicAppetite)) share \(pct($0.musicShare)) top genre true \($0.topGenreIsTrue)" }.joined(separator: "; "))
        // Reported, not asserted: in this world the music lover truly likes two of the six music
        // nodes (the rest at about a quarter of that), so the music TYPE's appetite against their
        // own mean depends on which music the session happened to show; the mechanics are
        // asserted in TasteV2Tests.
        #expect((musicLover + junkie).allSatisfy { $0.musicShare >= Tuning.tasteMusicShareRange.lowerBound
                                                    && $0.musicShare <= Tuning.tasteMusicShareRange.upperBound })
    }
}
