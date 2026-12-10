//
//  SimRequestHints.swift
//  OkiriTests
//
//  FE-11 (wave 3 follow-up, "the simulation must use the real topic-tree path"):
//  what the v2 double reads from the engine's own pool request when the device
//  has a topic tree loaded (`FeedModel.tasteTree = SimTasteTree.tree`): taste v2's
//  merged node affinities (node ids of the synthetic tree), the domain bandit's
//  samples (by domain slug), and what is blocked. The double serves interest,
//  adjacent and explore from these, as FE-7's `feed_candidates_v2` does, so the
//  FE-1 numbers come from the path the iPhone runs.
//
//  Ids and numbers only.
//

import Foundation
@testable import Okiri

struct SimRequestHints: Sendable {
    /// Level-2 node (sim index) → affinity, from the request's topics.
    var nodes: [Int: Double] = [:]
    /// Level-1 domain (sim index) → affinity, from the request's topics.
    var domains: [Int: Double] = [:]
    /// Domain (sim index) → bandit sample.
    var domainSamples: [Int: Double] = [:]
    var blockedNodes: Set<Int> = []
    var blockedDomains: Set<Int> = []
    var blockedCreators: Set<Int> = []

    init() {}

    init(_ request: FeedV2Request) {
        for t in request.topics {
            if let node = Self.node(ofId: t.id) { nodes[node] = t.a }
            else if let domain = Self.domain(ofId: t.id) { domains[domain] = t.a }
        }
        for (slug, sample) in request.domainSamples {
            if let d = SimTopicTree.domainTopics.firstIndex(where: { $0.rawValue == slug }) { domainSamples[d] = sample }
        }
        for id in request.blocked.topics {
            if let node = Self.node(ofId: id) { blockedNodes.insert(node) }
            else if let domain = Self.domain(ofId: id) { blockedDomains.insert(domain) }
        }
        blockedCreators = Set(request.blocked.creators.compactMap(SimFollows.creator(channelId:)))
    }

    static func node(ofId id: Int) -> Int? {
        let n = id - SimTasteTree.nodeId(0)
        return n >= 0 && n < SimTopicTree.nodeCount ? n : nil
    }

    static func domain(ofId id: Int) -> Int? {
        let d = id - SimTasteTree.domainId(0)
        return d >= 0 && d < SimTopicTree.domainCount ? d : nil
    }

    /// The request named any node or domain (the tree path).
    var hasTopics: Bool { !nodes.isEmpty || !domains.isEmpty }

    /// The level-1 view the server's news ordering and fallbacks read: a domain's own
    /// affinity or its best node's, whichever is larger.
    var domainAffinity: [Int: Double] {
        var out = domains
        for (node, a) in nodes {
            let d = SimTopicTree.domain(ofNode: node)
            out[d] = max(out[d] ?? -1, a)
        }
        return out
    }

    func blocks(_ item: SimItem) -> Bool {
        blockedNodes.contains(item.node) || blockedDomains.contains(item.domain) || blockedCreators.contains(item.creator)
    }

    /// The affinity the interest source reads for an item's node: the node's own, else
    /// half its domain's (children of a hinted domain).
    func interestAffinity(node: Int) -> Double {
        if let a = nodes[node] { return a }
        return 0.5 * (domains[SimTopicTree.domain(ofNode: node)] ?? 0)
    }

    /// The top positive level-2 nodes, strongest first.
    func topNodes(_ count: Int) -> [Int] {
        nodes.filter { $0.value > 0 }
            .sorted { $0.value != $1.value ? $0.value > $1.value : $0.key < $1.key }
            .prefix(count).map(\.key)
    }

    /// §2.2 adjacent: siblings of the top level-2 nodes the learner has not engaged with.
    func adjacentNodes(top: Int = 3) -> Set<Int> {
        var out = Set<Int>()
        for node in topNodes(top) {
            for sibling in SimTopicTree.nodes(inDomain: SimTopicTree.domain(ofNode: node)) where nodes[sibling] == nil {
                out.insert(sibling)
            }
        }
        return out
    }

    /// §2.2 explore: domains by bandit sample, highest first, leaving out the domains
    /// of the learner's top nodes (those are interest's).
    func exploreDomains(count: Int = 4) -> [Int] {
        let own = Set(topNodes(3).map(SimTopicTree.domain(ofNode:)))
        return domainSamples.filter { !own.contains($0.key) }
            .sorted { $0.value != $1.value ? $0.value > $1.value : $0.key < $1.key }
            .prefix(count).map(\.key)
    }

    /// §2.2 interest: items on the hinted nodes (or children of hinted domains), the quota
    /// shared in proportion to affinity; within a node, quality and freshness first.
    func interest(_ eligible: [SimItem], want: Int, fresh: (SimItem) -> Double,
                  quality: (SimItem) -> Double = { $0.quality }) -> [SimItem] {
        guard want > 0 else { return [] }
        var byNode: [Int: [SimItem]] = [:]
        for item in eligible where interestAffinity(node: item.node) > 0 { byNode[item.node, default: []].append(item) }
        for key in byNode.keys {
            byNode[key]!.sort { a, b in
                let sa = 0.5 * quality(a) + 0.5 * fresh(a), sb = 0.5 * quality(b) + 0.5 * fresh(b)
                return sa != sb ? sa > sb : a.index < b.index
            }
        }
        let weights = byNode.keys.map { ($0, interestAffinity(node: $0)) }
            .sorted { $0.1 != $1.1 ? $0.1 > $1.1 : $0.0 < $1.0 }
        let total = weights.map(\.1).reduce(0, +)
        guard total > 0 else { return [] }
        var out: [SimItem] = []
        var cursor: [Int: Int] = [:]
        for (node, w) in weights {
            let share = max(1, Int((Double(want) * w / total).rounded()))
            let items = byNode[node] ?? []
            let take = min(items.count, share, want - out.count)
            guard take > 0 else { continue }
            out += items.prefix(take)
            cursor[node] = take
        }
        // Whatever a thin node could not fill goes to the strongest nodes with items left.
        var progressed = true
        while out.count < want && progressed {
            progressed = false
            for (node, _) in weights where out.count < want {
                let i = cursor[node] ?? 0
                if let items = byNode[node], i < items.count {
                    out.append(items[i])
                    cursor[node] = i + 1
                    progressed = true
                }
            }
        }
        return out
    }
}
