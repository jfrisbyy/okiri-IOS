//
//  FeedTopicTreeTests.swift
//  FluentFrenchIOSTests
//
//  FE-4: the topic hierarchy on the device. The bundled tree decodes, is sound
//  and agrees with the app's own FeedTopic mappings (YouTube category ids, news
//  categories); every domain shows as a FeedTopic; unknown or broken nodes are
//  dropped safely and an item whose nodes this build does not know falls back to
//  its level-1 domain (the FE-0 fixture has one); the spread writes the parent
//  and never the siblings; and node affinities are kept per target language
//  (French and the synthetic "xx").
//

import Foundation
import Testing
@testable import FluentFrenchIOS

struct FeedTopicTreeTests {
    /// The shipped tree: next to the source on the Mac, under the harness's `Resources/` on Linux.
    static func shippedTree() throws -> FeedTopicTree {
        let candidates = [
            URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
                .appendingPathComponent("FluentFrenchIOS/Resources/FeedTopicTree.json"),
            URL(fileURLWithPath: FileManager.default.currentDirectoryPath).appendingPathComponent("Resources/FeedTopicTree.json"),
        ]
        let url = try #require(candidates.first { FileManager.default.fileExists(atPath: $0.path) })
        return try FeedTopicTree.load(from: url)
    }

    private func node(_ id: Int, _ parent: Int?, _ slug: String, feedTopic: String? = nil, taste: Bool? = nil) -> FeedTopicNode {
        FeedTopicNode(id: id, parent: parent, slug: slug, label: slug.capitalized, feedTopic: feedTopic, taste: taste, sensitive: nil)
    }

    // MARK: - The shipped tree

    @Test func shippedTreeDecodesWithThreeLevelsAndEveryFeedTopicAsADomain() throws {
        let tree = try Self.shippedTree()
        #expect(tree.version == 1)
        let depths = Dictionary(grouping: (0..<100_000).filter { tree.contains($0) }) { tree.depth(of: $0)! }
        #expect((20...30).contains(depths[1]?.count ?? 0), "about 25 domains")
        #expect((150...250).contains(depths[2]?.count ?? 0), "150–250 topics")
        #expect((depths[3]?.count ?? 0) > 0, "some niches")
        #expect(depths.keys.sorted() == [1, 2, 3])
        for topic in FeedTopic.allCases {
            let root = try #require(tree.level1Node(for: topic), "\(topic) is a level-1 slug")
            #expect(tree.feedTopic(of: root) == topic)
        }
        for root in tree.roots {
            #expect(tree.feedTopic(of: root) != nil, "every domain shows as a FeedTopic")
            #expect(tree.parent(of: root) == nil && tree.siblings(of: root).isEmpty)
        }
        for slug in ["food", "beauty_fashion", "animals_nature", "history", "language_learning"] {
            let id = try #require(tree.id(forSlug: slug))
            #expect(tree.depth(of: id) == 1, "new domain \(slug) (owner decision 10)")
        }
        // Practice cards are a domain, never a taste on media.
        let practice = try #require(tree.level1Node(for: .learning))
        #expect(!tree.isTaste(practice))
        #expect(tree.children(of: practice).isEmpty)
    }

    @Test func treeMappingsAgreeWithTheAppsFeedTopicMappings() throws {
        let tree = try Self.shippedTree()
        for id in 0...50 {
            let raw = String(id)
            guard let legacy = FeedTopic(youTubeCategoryId: raw) else { continue }
            let node = try #require(tree.node(forYouTubeCategoryId: raw), "category \(raw) is mapped")
            #expect(tree.feedTopic(of: node) == legacy, "category \(raw)")
        }
        #expect(tree.node(forYouTubeCategoryId: " 17 ") == tree.level1Node(for: .sports))
        #expect(tree.node(forYouTubeCategoryId: nil) == nil)
        for category in NewsCategory.allCases {
            let node = try #require(tree.node(forNewsCategory: category))
            #expect(tree.feedTopic(of: node) == FeedTopic(newsCategory: category), "\(category)")
        }
    }

    @Test func lookupsWalkTheTree() throws {
        let tree = try Self.shippedTree()
        let basketball = try #require(tree.id(forSlug: "basketball"))
        let football = try #require(tree.id(forSlug: "football"))
        let sports = try #require(tree.level1Node(for: .sports))
        let pro = try #require(tree.children(of: basketball).first)
        #expect(tree.ancestors(of: pro) == [basketball, sports])
        #expect(tree.level1(of: pro) == sports)
        #expect(tree.siblings(of: basketball).contains(football) && !tree.siblings(of: basketball).contains(basketball))
        #expect(tree.label(of: basketball) == "Basketball")
        #expect(tree.isSensitive(try #require(tree.id(forSlug: "war_conflict"))))
        #expect(!tree.isSensitive(basketball))
        #expect(tree.depth(of: 999_999) == nil && tree.level1(of: 999_999) == nil && tree.feedTopic(of: 999_999) == nil)
    }

    // MARK: - Unknown and broken nodes

    @Test func unknownNodesInTheContractFixtureFallBackToLevelOne() throws {
        let tree = try Self.shippedTree()
        let response = try FeedContractFixtures.decode(FeedV2Response.self, "feed_v2_response.json")
        for item in response.contentItems {
            let resolved = tree.resolve(item.topics, fallback: item.feedTopic)
            #expect(!resolved.isEmpty, "\(item.id) keeps at least its domain")
            #expect(abs(resolved.reduce(0) { $0 + $1.w } - 1) < 1e-9)
            #expect(resolved.allSatisfy { tree.isTaste($0.id) })
            if let topic = item.feedTopic, item.topics.allSatisfy({ !tree.contains($0.id) }) {
                #expect(resolved == [FeedTopicWeight(id: tree.level1Node(for: topic)!, w: 1)], "\(item.id) falls back to \(topic)")
            }
        }
        // The fixture's travel clip names only nodes this tree does not know (5120, 999999).
        let travel = try #require(response.contentItems.first { $0.topics.contains { $0.id == 999_999 } })
        #expect(tree.resolve(travel.topics, fallback: travel.feedTopic) == [FeedTopicWeight(id: tree.level1Node(for: .travel)!, w: 1)])
        #expect(tree.resolve([FeedTopicWeight(id: 999_999, w: 1)], fallback: nil).isEmpty)
        #expect(FeedTopicTree.empty.resolve([FeedTopicWeight(id: 1203, w: 1)], fallback: .sports).isEmpty,
                "no tree: the engine keeps using the item's FeedTopic")
    }

    @Test func brokenNodesAreDroppedWithTheirSubtrees() {
        let tree = FeedTopicTree(version: 2, nodes: [
            node(1, nil, "sports", feedTopic: "sports"),
            node(101, 1, "basketball"),
            node(1011, 101, "pro"),
            node(10111, 1011, "too_deep"),            // level 4
            node(102, 77, "orphan"),                  // parent unknown
            node(5, 6, "loop_a"), node(6, 5, "loop_b"), // a cycle
            node(9, nil, "mystery", feedTopic: "not_a_feed_topic"),
            node(901, 9, "under_mystery"),
            node(1, nil, "duplicate", feedTopic: "music"),
        ], youtubeCategories: ["17": 1, "99": 102], newsCategories: ["sports": 101])
        #expect(tree.count == 3)
        #expect([1, 101, 1011].allSatisfy(tree.contains))
        #expect([10111, 102, 5, 6, 9, 901].allSatisfy { !tree.contains($0) })
        #expect(tree.roots == [1])
        #expect(tree.node(forYouTubeCategoryId: "17") == 1 && tree.node(forYouTubeCategoryId: "99") == nil)
        #expect(tree.node(forNewsCategory: .sports) == 101)
        #expect(tree.label(of: 1) == "Sports", "the first of two duplicate ids wins")
    }

    @Test func decodingSkipsAMalformedNodeAndRefusesAnotherFile() throws {
        let json = """
        {"contract": "okiri.topic-tree", "version": 3, "x-future": true, "youtubeCategories": {"17": 12},
         "newsCategories": {}, "nodes": [
          {"id": 12, "parent": null, "slug": "sports", "label": "Sports", "feedTopic": "sports", "wikipedia": ["u"]},
          {"id": "bad", "parent": 12},
          {"id": 1203, "parent": 12, "slug": "basketball", "label": "Basketball", "description": "d"}
        ]}
        """
        let file = try JSONDecoder().decode(FeedTopicTreeFile.self, from: Data(json.utf8))
        #expect(file.undecodableNodeCount == 1)
        let tree = try FeedTopicTree.decode(Data(json.utf8))
        #expect(tree.version == 3 && tree.count == 2 && tree.parent(of: 1203) == 12)
        let other = #"{"contract": "something-else", "version": 1, "youtubeCategories": {}, "newsCategories": {}, "nodes": []}"#
        #expect(throws: (any Error).self) { try FeedTopicTree.decode(Data(other.utf8)) }
    }

    // MARK: - The spread

    @Test func writesReachTheParentNeverTheSiblings() throws {
        let tree = try Self.shippedTree()
        let basketball = try #require(tree.id(forSlug: "basketball"))
        let football = try #require(tree.id(forSlug: "football"))
        let sports = try #require(tree.level1Node(for: .sports))
        let writes = FeedTopicSpread.writes(delta: 0.4, to: basketball, in: tree)
        #expect(writes == [basketball: 0.4, sports: 0.4 * Tuning.feedTasteParentShare])
        #expect(writes[football] == nil)
        #expect(FeedTopicSpread.writes(delta: 0.4, to: sports, in: tree) == [sports: 0.4])
        #expect(FeedTopicSpread.writes(delta: 0.4, to: 999_999, in: tree).isEmpty)

        var map = FeedTopicAffinityMap()
        map.apply(delta: 0.4, to: basketball, in: tree)
        #expect(map.value(football) == 0)
        #expect(abs(map.backOff(basketball, in: tree) - (0.4 + 0.5 * 0.2)) < 1e-9)
        #expect(abs(map.backOff(football, in: tree) - 0.5 * 0.2) < 1e-9, "a sibling gains only through the parent")
        let clubFootball = try #require(tree.children(of: football).first)
        #expect(abs(map.backOff(clubFootball, in: tree) - Tuning.feedTasteGrandShare * 0.2) < 1e-9)
        #expect(map.backOff(try #require(tree.level1Node(for: .music)), in: tree) == 0)
    }

    @Test func affinityMapClampsMigratesSummarisesAndRoundTrips() throws {
        let tree = try Self.shippedTree()
        let basketball = try #require(tree.id(forSlug: "basketball"))
        let sports = try #require(tree.level1Node(for: .sports))
        var map = FeedTopicAffinityMap()
        for _ in 0..<10 { map.apply(delta: 0.3, to: basketball, in: tree) }
        #expect(map.value(basketball) == 1 && map.value(sports) == 1, "clamped to 1")
        #expect(map.affinity(forItem: [FeedTopicWeight(id: basketball, w: 1)], fallback: nil, in: tree) == 1)
        #expect(map.affinity(forItem: [FeedTopicWeight(id: 999_999, w: 1)], fallback: .sports, in: tree) == 1,
                "an unknown node reads its item's domain")
        map.apply(delta: -0.4, toItem: [FeedTopicWeight(id: 999_999, w: 1)], fallback: .music, in: tree)
        #expect(map.value(try #require(tree.level1Node(for: .music))) == -0.4)
        #expect(map.top(2).map(\.id) == [sports, basketball], "ties by magnitude go to the lower id")
        #expect(map.top(0).isEmpty)

        // Food, beauty & fashion and animals & nature show as Lifestyle: the strongest wins the bar.
        var bars = FeedTopicAffinityMap()
        bars.apply(delta: 0.2, to: try #require(tree.id(forSlug: "food")), in: tree)
        bars.apply(delta: -0.6, to: try #require(tree.id(forSlug: "beauty_fashion")), in: tree)
        #expect(bars.byFeedTopic(in: tree) == [.lifestyle: -0.6])

        let legacy: [FeedTopic: Double] = [.sports: 0.7, .music: -0.2]
        let migrated = FeedTopicAffinityMap.migrating(legacy: legacy, in: tree)
        #expect(migrated.byFeedTopic(in: tree) == legacy, "the old bars are unchanged after the move")
        #expect(FeedTopicAffinityMap.migrating(legacy: legacy, in: .empty).values.isEmpty)

        let data = try JSONEncoder().encode(map)
        #expect(try JSONDecoder().decode(FeedTopicAffinityMap.self, from: data) == map)
    }

    @Test func nodeAffinitiesAreKeptPerTargetLanguage() throws {
        let tree = try Self.shippedTree()
        let basketball = try #require(tree.id(forSlug: "basketball"))
        var keyed = LanguageKeyed<FeedTopicAffinityMap>()
        for language in TargetLanguageConfig.testRuns {
            #expect(keyed[language.code] == nil, "\(language.code) starts empty")
        }
        let first = TargetLanguageConfig.testRuns[0].code
        let second = TargetLanguageConfig.testRuns[1].code
        var map = FeedTopicAffinityMap()
        map.apply(delta: 0.8, to: basketball, in: tree)
        keyed[first] = map
        // A second language starts from the first at half weight; the tree itself is shared.
        keyed[second] = try #require(keyed[first]).seeded()
        #expect(keyed[second]?.value(basketball) == 0.8 * Tuning.feedTopicSeedShare)
        keyed[second]?.apply(delta: -0.4, to: basketball, in: tree)
        #expect(keyed[first]?.value(basketball) == 0.8, "learning in one language never moves another's taste")
        #expect(keyed[second]?.value(basketball) == 0)
        #expect(keyed.languageCodes == [first, second].sorted())
    }
}
