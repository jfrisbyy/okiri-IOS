//
//  FeedTopicTree.swift
//  FluentFrenchIOS
//
//  The topic hierarchy (FE-4, build plan §2.3–§2.4): three levels — a domain
//  (level 1: the app's `FeedTopic` raw values, plus food, beauty & fashion,
//  animals & nature, history and learning the language), a topic (level 2) and a
//  niche (level 3). Items carry up to three nodes with weights summing to 1
//  (`FeedV2Item.topics`); `FeedTopic` stays the level-1 enum for the UI bars and
//  saved items, and every domain names the `FeedTopic` it shows as.
//
//  The tree is data: `Resources/FeedTopicTree.json`, a byte-identical copy of the
//  backend's `_shared/topic_tree_v1.json` (English labels and ids only, no
//  target-language text; language-neutral, so every target language shares it).
//  A newer copy from the server replaces it through `decode`. Unknown ids are
//  ignored safely: an item whose nodes this build does not know falls back to
//  the level-1 node of its `FeedTopic`.
//
//  `FeedTopicSpread` is the taste side (§2.4): the write rule (a delta on a node
//  adds the delta to it and `feedTasteParentShare` of it to its parent, never the
//  siblings) and the back-off read (A(t) = a[t] + parentShare·a[parent] +
//  grandShare·a[grandparent]), so a sibling gains only through the parent.
//  `FeedTopicAffinityMap` holds node affinities with those rules; taste v2 (FE-9)
//  keeps one per target language. Pure value types, view-free.
//

import Foundation

// MARK: - Nodes and the file

/// One node of the topic tree, as the file stores it.
nonisolated struct FeedTopicNode: Codable, Hashable, Sendable, Identifiable {
    let id: Int
    /// Nil for a level-1 domain.
    let parent: Int?
    /// Unique, lower snake case.
    let slug: String
    /// English label (the UI's own language).
    let label: String
    /// Level 1 only: the `FeedTopic` raw value the domain shows as.
    let feedTopic: String?
    /// False for nodes that are not a taste (Okiri's practice node). Nil means true.
    let taste: Bool?
    /// A sensitive theme; applies to the node and its descendants.
    let sensitive: Bool?
}

/// The tree file (`FeedTopicTree.json`). Extra fields (Wikipedia URLs,
/// descriptions, notes) are the server's and are ignored here.
nonisolated struct FeedTopicTreeFile: Decodable, Sendable {
    static let contract = "okiri.topic-tree"

    let contract: String
    let version: Int
    let youtubeCategories: [String: Int]
    let newsCategories: [String: Int]
    /// Nodes that decoded; a malformed node is skipped, never the whole tree.
    let nodes: [FeedTopicNode]
    /// Nodes in the file that failed to decode.
    let undecodableNodeCount: Int

    private enum CodingKeys: String, CodingKey {
        case contract, version, youtubeCategories, newsCategories, nodes
    }

    private struct Lossy: Decodable {
        let node: FeedTopicNode?
        init(from decoder: Decoder) throws {
            node = try? FeedTopicNode(from: decoder)
        }
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        contract = try c.decode(String.self, forKey: .contract)
        version = try c.decode(Int.self, forKey: .version)
        youtubeCategories = (try? c.decodeIfPresent([String: Int].self, forKey: .youtubeCategories)) ?? [:]
        newsCategories = (try? c.decodeIfPresent([String: Int].self, forKey: .newsCategories)) ?? [:]
        let lossy = try c.decode([Lossy].self, forKey: .nodes)
        nodes = lossy.compactMap(\.node)
        undecodableNodeCount = lossy.count - nodes.count
    }
}

// MARK: - The tree

/// The topic tree with its lookups. Built only from sound nodes: a node whose
/// parent is unknown, that sits in a cycle or deeper than three levels, or a
/// domain that names no known `FeedTopic`, is dropped with its subtree.
nonisolated struct FeedTopicTree: Sendable {
    /// Deepest level a tree may have.
    static let maxDepth = 3

    let version: Int
    /// Level-1 node ids, in file order.
    let roots: [Int]
    private let nodesById: [Int: FeedTopicNode]
    private let childrenById: [Int: [Int]]
    private let depthById: [Int: Int]
    private let idBySlug: [String: Int]
    private let youtubeCategories: [String: Int]
    private let newsCategories: [String: Int]

    /// A tree with no nodes: every lookup misses and items fall back to their `FeedTopic`.
    static let empty = FeedTopicTree(version: 0, nodes: [], youtubeCategories: [:], newsCategories: [:])

    init(version: Int, nodes: [FeedTopicNode], youtubeCategories: [String: Int], newsCategories: [String: Int]) {
        var byId: [Int: FeedTopicNode] = [:]
        for node in nodes where byId[node.id] == nil { byId[node.id] = node }
        // Depth by walking up; nil for an orphan, a cycle, too deep, or a domain without a FeedTopic.
        var depth: [Int: Int] = [:]
        for id in byId.keys {
            var seen: Set<Int> = [id]
            var d = 1
            var current = byId[id]
            var sound = true
            while let parent = current?.parent {
                guard let next = byId[parent], !seen.contains(parent) else { sound = false; break }
                seen.insert(parent)
                d += 1
                current = next
            }
            if let root = current, root.parent == nil, root.feedTopic.flatMap(FeedTopic.init(rawValue:)) == nil { sound = false }
            if sound && d <= Self.maxDepth { depth[id] = d }
        }
        let kept = nodes.filter { depth[$0.id] != nil && byId[$0.id] == $0 }
        var children: [Int: [Int]] = [:]
        var slugs: [String: Int] = [:]
        var roots: [Int] = []
        var keptById: [Int: FeedTopicNode] = [:]
        for node in kept {
            keptById[node.id] = node
            if slugs[node.slug] == nil { slugs[node.slug] = node.id }
            if let parent = node.parent { children[parent, default: []].append(node.id) } else { roots.append(node.id) }
        }
        self.version = version
        self.roots = roots
        self.nodesById = keptById
        self.childrenById = children
        self.depthById = depth.filter { keptById[$0.key] != nil }
        self.idBySlug = slugs
        self.youtubeCategories = youtubeCategories.filter { keptById[$0.value] != nil }
        self.newsCategories = newsCategories.filter { keptById[$0.value] != nil }
    }

    init(file: FeedTopicTreeFile) {
        self.init(version: file.version, nodes: file.nodes,
                  youtubeCategories: file.youtubeCategories, newsCategories: file.newsCategories)
    }

    /// A tree from the file's JSON. Throws when it is not a topic-tree file.
    static func decode(_ data: Data) throws -> FeedTopicTree {
        let file = try JSONDecoder().decode(FeedTopicTreeFile.self, from: data)
        guard file.contract == FeedTopicTreeFile.contract else {
            throw DecodingError.dataCorrupted(.init(codingPath: [], debugDescription: "not a topic-tree file"))
        }
        return FeedTopicTree(file: file)
    }

    /// A tree from an explicit location (tests and the Linux harness, where
    /// `Bundle.main` is not the app bundle).
    static func load(from url: URL) throws -> FeedTopicTree {
        try decode(Data(contentsOf: url))
    }

    /// The tree bundled with the app, decoded once; `.empty` when it is missing.
    static let bundled: FeedTopicTree = {
        guard let url = Bundle.main.url(forResource: "FeedTopicTree", withExtension: "json"),
              let tree = try? load(from: url) else { return .empty }
        return tree
    }()

    // MARK: Lookups

    /// Number of nodes.
    var count: Int { nodesById.count }

    func node(_ id: Int) -> FeedTopicNode? { nodesById[id] }

    func contains(_ id: Int) -> Bool { nodesById[id] != nil }

    /// 1 for a domain, 2 for a topic, 3 for a niche; nil for an unknown id.
    func depth(of id: Int) -> Int? { depthById[id] }

    func parent(of id: Int) -> Int? { nodesById[id]?.parent }

    /// Parent, grandparent, … (nearest first); empty for a domain or an unknown id.
    func ancestors(of id: Int) -> [Int] {
        var out: [Int] = []
        var current = parent(of: id)
        while let p = current, out.count < Self.maxDepth {
            out.append(p)
            current = parent(of: p)
        }
        return out
    }

    /// The domain above (or at) `id`; nil for an unknown id.
    func level1(of id: Int) -> Int? {
        guard contains(id) else { return nil }
        return ancestors(of: id).last ?? id
    }

    func children(of id: Int) -> [Int] { childrenById[id] ?? [] }

    /// Nodes with the same parent. Domains have no siblings.
    func siblings(of id: Int) -> [Int] {
        guard let p = parent(of: id) else { return [] }
        return children(of: p).filter { $0 != id }
    }

    /// The `FeedTopic` of the node's domain; nil for an unknown id.
    func feedTopic(of id: Int) -> FeedTopic? {
        level1(of: id).flatMap { nodesById[$0]?.feedTopic }.flatMap(FeedTopic.init(rawValue:))
    }

    /// The domain whose slug is this `FeedTopic`'s raw value (moving an old
    /// per-`FeedTopic` taste onto the tree).
    func level1Node(for topic: FeedTopic) -> Int? {
        guard let id = idBySlug[topic.rawValue], parent(of: id) == nil else { return nil }
        return id
    }

    func id(forSlug slug: String) -> Int? { idBySlug[slug] }

    func label(of id: Int) -> String? { nodesById[id]?.label }

    /// Sensitive when the node or any ancestor is flagged.
    func isSensitive(_ id: Int) -> Bool {
        ([id] + ancestors(of: id)).contains { nodesById[$0]?.sensitive == true }
    }

    /// A node media may carry (known, and a taste: not Okiri's practice node).
    func isTaste(_ id: Int) -> Bool {
        contains(id) && ([id] + ancestors(of: id)).allSatisfy { nodesById[$0]?.taste != false }
    }

    /// The node for a YouTube videoCategoryId (the direct path's items).
    func node(forYouTubeCategoryId categoryId: String?) -> Int? {
        guard let categoryId else { return nil }
        return youtubeCategories[categoryId.trimmingCharacters(in: .whitespaces)]
    }

    /// The node for a news category.
    func node(forNewsCategory category: NewsCategory) -> Int? {
        newsCategories[category.rawValue]
    }

    /// An item's nodes as this build can use them: unknown and non-taste ids
    /// dropped and the rest renormalised; with none left, the domain of
    /// `fallback` at weight 1; empty when that is unknown too.
    func resolve(_ topics: [FeedTopicWeight], fallback: FeedTopic?) -> [FeedTopicWeight] {
        let known = topics.filter { isTaste($0.id) && $0.w.isFinite && $0.w > 0 }
        let total = known.reduce(0) { $0 + $1.w }
        if total > 0 { return known.map { FeedTopicWeight(id: $0.id, w: $0.w / total) } }
        guard let fallback, let root = level1Node(for: fallback), isTaste(root) else { return [] }
        return [FeedTopicWeight(id: root, w: 1)]
    }
}

// MARK: - Spread (the taste rules of §2.4)

/// The write rule and the back-off read. Mirrors `spreadDelta` and
/// `backOffAffinity` in the backend's `_shared/topics.ts`.
nonisolated enum FeedTopicSpread {
    /// What a signal's delta on `id` writes: the delta on the node and
    /// `parentShare` of it on the parent. Siblings are never written. Empty for an unknown id.
    static func writes(delta: Double, to id: Int, in tree: FeedTopicTree,
                       parentShare: Double = Tuning.feedTasteParentShare) -> [Int: Double] {
        guard tree.contains(id), delta.isFinite else { return [:] }
        var out = [id: delta]
        if let parent = tree.parent(of: id), parentShare != 0 { out[parent] = delta * parentShare }
        return out
    }

    /// A(t) = a[t] + parentShare·a[parent] + grandShare·a[grandparent]; 0 for an unknown id.
    static func backOff(_ id: Int, in tree: FeedTopicTree, affinity: (Int) -> Double,
                        parentShare: Double = Tuning.feedTasteParentShare,
                        grandShare: Double = Tuning.feedTasteGrandShare) -> Double {
        guard tree.contains(id) else { return 0 }
        let up = tree.ancestors(of: id)
        var a = affinity(id)
        if up.count > 0 { a += parentShare * affinity(up[0]) }
        if up.count > 1 { a += grandShare * affinity(up[1]) }
        return a
    }

    /// An item's taste: Σ w·A(t) over its (resolved) nodes, clamped to −1…1.
    static func itemAffinity(_ topics: [FeedTopicWeight], in tree: FeedTopicTree, affinity: (Int) -> Double) -> Double {
        let sum = topics.reduce(0) { $0 + $1.w * backOff($1.id, in: tree, affinity: affinity) }
        return min(1, max(-1, sum))
    }
}

// MARK: - Node affinities

/// Long-term affinity per node (−1…1), written with the spread rule and read
/// with the back-off. Taste v2 (FE-9) keeps one per target language
/// (`LanguageKeyed`) and adds decay and the session layer on top.
nonisolated struct FeedTopicAffinityMap: Codable, Hashable, Sendable {
    /// Affinity by node id.
    private(set) var values: [Int: Double] = [:]

    init(values: [Int: Double] = [:]) {
        self.values = values.mapValues { min(1, max(-1, $0)) }.filter { $0.value != 0 }
    }

    /// The stored value of a node (0 when none).
    func value(_ id: Int) -> Double { values[id] ?? 0 }

    /// Applies a signal's delta on `id` with the write rule; each written node is clamped to −1…1.
    mutating func apply(delta: Double, to id: Int, in tree: FeedTopicTree) {
        for (node, d) in FeedTopicSpread.writes(delta: delta, to: id, in: tree) {
            let next = min(1, max(-1, value(node) + d))
            values[node] = next == 0 ? nil : next
        }
    }

    /// Applies a signal on an item: each of its resolved nodes gets `delta × weight`.
    mutating func apply(delta: Double, toItem topics: [FeedTopicWeight], fallback: FeedTopic?, in tree: FeedTopicTree) {
        for t in tree.resolve(topics, fallback: fallback) { apply(delta: delta * t.w, to: t.id, in: tree) }
    }

    /// The back-off read for one node.
    func backOff(_ id: Int, in tree: FeedTopicTree) -> Double {
        FeedTopicSpread.backOff(id, in: tree) { value($0) }
    }

    /// The taste of an item from its nodes (falling back to its `FeedTopic`'s domain).
    func affinity(forItem topics: [FeedTopicWeight], fallback: FeedTopic?, in tree: FeedTopicTree) -> Double {
        FeedTopicSpread.itemAffinity(tree.resolve(topics, fallback: fallback), in: tree) { value($0) }
    }

    /// The strongest nodes by magnitude, for a candidate request's `topics` (at most `limit`).
    func top(_ limit: Int = FeedContract.maxRequestTopics) -> [FeedNodeAffinity] {
        values.sorted { abs($0.value) != abs($1.value) ? abs($0.value) > abs($1.value) : $0.key < $1.key }
            .prefix(max(0, limit))
            .map { FeedNodeAffinity(id: $0.key, a: $0.value) }
    }

    /// Per-`FeedTopic` values for the "What it learned about you" bars: each
    /// domain's own value, and where several domains show as one `FeedTopic`
    /// (food, beauty & fashion and animals & nature show as Lifestyle until the
    /// owner promotes them), the one of largest magnitude.
    func byFeedTopic(in tree: FeedTopicTree) -> [FeedTopic: Double] {
        var out: [FeedTopic: Double] = [:]
        for root in tree.roots {
            guard let topic = tree.feedTopic(of: root) else { continue }
            let v = value(root)
            guard v != 0 else { continue }
            if abs(v) > abs(out[topic] ?? 0) { out[topic] = v }
        }
        return out
    }

    /// An old per-`FeedTopic` taste moved onto the tree: each value goes to its domain.
    static func migrating(legacy: [FeedTopic: Double], in tree: FeedTopicTree) -> FeedTopicAffinityMap {
        var values: [Int: Double] = [:]
        for (topic, v) in legacy {
            guard let root = tree.level1Node(for: topic) else { continue }
            values[root] = v
        }
        return FeedTopicAffinityMap(values: values)
    }

    /// A new target language's starting map from another language's: the same
    /// nodes at `share` of the weight (topics are language-neutral; §2.15).
    func seeded(share: Double = Tuning.feedTopicSeedShare) -> FeedTopicAffinityMap {
        FeedTopicAffinityMap(values: values.mapValues { $0 * share })
    }
}
