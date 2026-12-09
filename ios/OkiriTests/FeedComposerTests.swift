//
//  FeedComposerTests.swift
//  OkiriTests
//
//  FE-11: the composer's rules (build plan §2.5), exploration slots (§2.4 item 6)
//  and the per-swipe recompose (§2.6), over seeded pools of synthetic candidates
//  (ids, node ids and numbers only: no target-language text). French and the
//  synthetic language "xx".
//
//  `FeedRecomposeBudget` measures one recompose of 200 scored candidates; it is
//  asserted (≤ 5 ms) only in an optimised build:
//    ios/tools/linuxbuild/run.sh -c release -Xswiftc -enable-testing --filter FeedRecomposeBudget
//

import Foundation
import Testing
@testable import Okiri

// MARK: - Fixtures

enum ComposerFixtures {
    /// A pool of `count` candidates from the synthetic catalogue, as the pool's wire
    /// carries them: the item's node, its lexical profile, an origin.
    static func candidates(_ catalogue: SyntheticCatalogue, count: Int, seed: UInt64, band: CEFRLevel = .A2) -> [FeedItem] {
        var rng = SeededGenerator(seed: seed)
        let sources: [FeedCandidateSource] = [.interest, .interest, .interest, .adjacent, .trending, .fresh, .explore, .news]
        let eligible = catalogue.items.filter { $0.kind == .news || abs($0.band.order - band.order) <= 1 }
        var out: [FeedItem] = []
        var used = Set<Int>()
        while out.count < count && used.count < eligible.count {
            let item = eligible[Int(rng.uniform() * Double(eligible.count)) % eligible.count]
            guard used.insert(item.index).inserted else { continue }
            out.append(feedItem(item, catalogue: catalogue, source: sources[out.count % sources.count]))
        }
        return out
    }

    static func feedItem(_ item: SimItem, catalogue: SyntheticCatalogue, source: FeedCandidateSource) -> FeedItem {
        let creator = catalogue.creators[item.creator]
        var f = FeedItem(id: item.feedId, kind: item.kind, topic: item.topic, level: item.band,
                         title: "sim-title-\(item.index)",
                         source: FeedSource(creator: creator.name, platform: item.kind == .news ? .news : .youtube, url: nil),
                         publishedAt: EngineFixtures.now.addingTimeInterval(-Double(item.index % 20) * 3_600))
        if item.kind.isVideo {
            f.video = FeedVideo(videoId: item.videoId, durationSeconds: item.durationSeconds, isShort: item.kind == .short,
                                thumbnailUrl: "", isTargetLanguageAudio: true, requiresTargetTranscript: false)
        }
        f.topics = [FeedTopicWeight(id: SimTasteTree.nodeId(item.node), w: 1)]
        f.lex = catalogue.lexProfile(item)
        f.origin = FeedOrigin(source: source.rawValue, score: 0.5, propensity: 0.1)
        return f
    }

    /// A taste that has seen a few sessions: likes on two nodes, skips elsewhere.
    static func taste(_ catalogue: SyntheticCatalogue, liked: [Int], now: Date) -> FeedTaste {
        var taste = FeedTaste()
        for item in catalogue.items.prefix(400) where item.kind.isVideo {
            let features = SimTasteTree.features(item, catalogue: catalogue)
            let card = FeedItem(id: item.feedId, kind: item.kind, topic: item.topic, level: nil, title: "sim",
                                source: FeedSource(creator: catalogue.creator(of: item).name, platform: .youtube, url: nil))
            let signal: FeedSignal = liked.contains(item.node) ? .watched(fraction: 1) : .skippedFast
            taste.record(signal, item: card, features: features, fit: TasteFitClass(.comfort), tree: SimTasteTree.tree, now: now)
            if liked.contains(item.node) {
                taste.record(.liked, item: card, features: features, fit: TasteFitClass(.comfort), tree: SimTasteTree.tree, now: now)
            }
        }
        return taste
    }

    static func context(_ language: TargetLanguageConfig, taste: FeedTaste, now: Date, level: CEFRLevel = .A2) -> FeedRankContext {
        var context = FeedRankContext(level: level, taste: taste, now: now, watchingUnlocked: true, language: language)
        let vocabulary = VocabularySnapshot.prior(config: language, level: level)
        context.scoring = FeedScoringInputs(taste: TasteSnapshot(taste: taste, tree: SimTasteTree.tree, now: now),
                                            tree: SimTasteTree.tree, vocabulary: vocabulary,
                                            comprehension: Comprehensibility.context(config: language, level: level),
                                            profiles: [:], config: .tuning, flowSuccess: nil)
        // A swipe's recompose reads the basis's cache (filled by the compose before it).
        context.scoring?.comprehensionCache = FeedComprehensionCache()
        return context
    }

    static func plan(_ context: FeedRankContext, language: TargetLanguageConfig) -> FeedSlotPlan {
        let scoring = context.scoring!
        let zones = FeedValueZoneEstimator(snapshot: scoring.vocabulary!, context: scoring.comprehension!, language: language,
                                           profiles: [:], fallback: FeedLevelZoneEstimator(level: context.level))
        var plan = FeedSlotPlan.make(level: context.level, flow: FeedFlowState(), context: FeedContextSignals(hour: 12),
                                     zones: zones, targets: [:], profile: LearningPlannerProfile(level: context.level))
        plan.zonesFromScorer = true   // the same basis as the scorer's, as in the app
        return plan
    }

    static func facts(_ item: FeedItem) -> FeedComposerFacts {
        FeedComposer.facts(for: item, value: nil, tree: SimTasteTree.tree, taste: nil, followed: false)
    }
}

// MARK: - Rules

@MainActor
struct FeedComposerTests {
    @Test func frozenBasketballPoolReplaysTasteDiversityAndSeededExploration() throws {
        let now = EngineFixtures.now
        let tree = try FeedTopicTreeTests.shippedTree()
        let basketball = try #require(tree.id(forSlug: "basketball"))
        let tennis = try #require(tree.id(forSlug: "tennis"))
        func video(_ id: String, creator: String, topic: FeedTopic = .sports, node: Int) -> FeedItem {
            var item = FeedItem(id: id, kind: .short, topic: topic, level: .A2, title: id,
                                source: FeedSource(creator: creator, platform: .youtube, url: nil))
            item.topics = [FeedTopicWeight(id: node, w: 1)]
            item.origin = FeedOrigin(source: "adjacent", score: 0.5, propensity: 0.1)
            return item
        }
        let courtA = video("court-A", creator: "creator-a", node: basketball)
        let courtRepeat = video("court-repeat", creator: "creator-a", node: basketball)
        let courtB = video("court-B", creator: "creator-b", node: basketball)
        let racket = video("racket", creator: "creator-c", node: tennis)
        let candidates = [racket, courtRepeat, courtB, courtA]
        func context(_ taste: FeedTaste, target: TargetLanguageConfig = .french) -> FeedRankContext {
            var result = FeedRankContext(level: .A2, taste: taste, now: now, watchingUnlocked: false, language: target)
            result.scoring = FeedScoringInputs(taste: TasteSnapshot(taste: taste, tree: tree, now: now), tree: tree)
            return result
        }
        var enthusiastic = FeedTaste()
        let history = video("watched-basketball", creator: "creator-history", node: basketball)
        for _ in 0..<3 {
            enthusiastic.record(.watched(fraction: 1), item: history, features: TasteItemFeatures(item: history, tree: tree),
                                fit: .comfort, tree: tree, now: now)
        }
        let neutral = context(FeedTaste())
        let learned = context(enthusiastic)
        #expect(FeedRanker.baseScore(courtB, context: neutral).total == FeedRanker.baseScore(racket, context: neutral).total)
        #expect(FeedRanker.baseScore(courtB, context: learned).total > FeedRanker.baseScore(racket, context: learned).total)

        var initialCadence = FeedCadence()
        initialCadence.recentCreators = [courtA.source.creatorKey]
        let cadence = initialCadence
        func compose(_ context: FeedRankContext, seed: UInt64, cadence: FeedCadence) -> FeedComposition {
            var ranker = FeedRanker(seed: seed)
            return ranker.compose(candidates: candidates, quickChecks: [], speakPrompts: [], context: context,
                                  cadence: cadence, maxContent: 2)
        }
        let differentChoices = (1...256).map(UInt64.init).first { seed in
            compose(neutral, seed: seed, cadence: cadence).items.first?.id == racket.id
                && compose(learned, seed: seed, cadence: cadence).items.first?.id == courtB.id
        }
        let seed = try #require(differentChoices)
        let ranked = compose(learned, seed: seed, cadence: cadence)
        #expect(ranked.items.map(\.id) == [courtB.id, racket.id])

        var suppressed = enthusiastic
        suppressed.record(.notInterested, item: courtB, features: TasteItemFeatures(item: courtB, tree: tree),
                          fit: .comfort, tree: tree, now: now)
        #expect(!compose(context(suppressed), seed: seed, cadence: cadence).items.contains { $0.id == courtB.id })

        var exploration = FeedCadence()
        exploration.contentCards = Tuning.feedExplorationNoEarlyCards
        var first = FeedRanker(seed: 19)
        var repeatRun = FeedRanker(seed: 19)
        let tied = [courtA, courtB]
        let a = first.compose(candidates: tied, quickChecks: [], speakPrompts: [], context: neutral,
                              cadence: exploration, maxContent: 1)
        let b = repeatRun.compose(candidates: Array(tied.reversed()), quickChecks: [], speakPrompts: [], context: neutral,
                                  cadence: exploration, maxContent: 1)
        let picked = try #require(a.items.first)
        #expect(b.items.first?.id == picked.id)
        #expect(a.marks[picked.id]?.slotPropensity == 0.5)
        #expect(a.marks[picked.id]?.exploration == true)
    }

    @Test func declaredInterestReordersOnlyEligibleEquivalentCandidates() throws {
        let now = EngineFixtures.now
        let board = FeedItem(id: "board", kind: .short, topic: .sports, level: .A2, title: "board",
                             source: FeedSource(creator: "b", platform: .youtube, url: nil))
        let song = FeedItem(id: "song", kind: .short, topic: .music, level: .A2, title: "song",
                            source: FeedSource(creator: "s", platform: .youtube, url: nil))
        let es = TargetLanguageConfig.synthetic("es")
        let context = FeedRankContext(level: .A2, taste: FeedTaste(), now: now, watchingUnlocked: false, language: es)
        let boardValue = FeedScorer(context: context).value(board)
        let score = FeedScore(total: boardValue.total, reason: boardValue.reason, value: boardValue)
        let facts = FeedComposerFacts(nodeKey: "", domainKey: "")
        let base = FeedComposerCandidate(item: song, score: score, zone: .comfort, facts: facts)
        var interest = FeedComposerCandidate(item: board, score: score, zone: .comfort, facts: facts)
        func pick(_ interests: Set<FeedTopic>) -> Int? {
            FeedComposer.nextChoice(in: [base, interest], state: FeedCadence(), wanted: .comfort,
                                    context: FeedComposerContext(), declaredInterests: interests)?.index
        }
        #expect(pick([]) == 0)
        #expect(pick([.sports]) == 1)
        interest.zone = .stretch
        #expect(pick([.sports]) == 0)
        interest.zone = .comfort
        interest.facts.coverageClass = .ineligible
        #expect(pick([.sports]) == 0)
        interest.facts.coverageClass = base.facts.coverageClass
        interest.facts.sensitive = true
        #expect(pick([.sports]) == 0)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func everyRuleHoldsOverSeededPoolsOrRelaxesInOrder(_ language: TargetLanguageConfig) {
        let catalogue = SimWorld.catalogue(for: language)
        let now = EngineFixtures.now
        let taste = ComposerFixtures.taste(catalogue, liked: [SimTopicTree.node(domain: 0, slot: 0), SimTopicTree.node(domain: 1, slot: 1)], now: now)
        let context = ComposerFixtures.context(language, taste: taste, now: now)
        let plan = ComposerFixtures.plan(context, language: language)
        var topicRunBreaks = 0, newsOver = 0, exploreEarly = 0, exploreAdjacent = 0, exploreOverCap = 0, spacingBreaks = 0
        var pagesWithExploration = 0
        for seed in 0..<60 {   // 60 pools × a session of 4 pages
            let pool = ComposerFixtures.candidates(catalogue, count: 150, seed: UInt64(seed + 1))
            var ranker = FeedRanker(seed: UInt64(seed))
            var cadence = FeedCadence()
            var shown: [FeedItem] = []
            var marks: [FeedComposerMark] = []
            for _ in 0..<4 {
                let page = ranker.compose(candidates: pool, quickChecks: [], speakPrompts: [], context: context,
                                          cadence: cadence, maxContent: Tuning.feedPageSize,
                                          excluding: Set(shown.map(\.id)), plan: plan)
                cadence = page.cadence
                for item in page.items where item.kind.isContent {
                    shown.append(item)
                    if let mark = page.marks[item.id] { marks.append(mark) }
                }
            }
            let content = shown.filter { $0.kind.isContent }
            #expect(marks.count == content.count)
            // Topic run: never more than feedTopicRunMax in a row from one level-2 node.
            for i in Tuning.feedTopicRunMax..<marks.count {
                let run = marks[(i - Tuning.feedTopicRunMax)...i]
                if Set(run.map(\.nodeKey)).count == 1 { topicRunBreaks += 1 }
            }
            // News share: never above the cap at any point (followed outlets aside).
            var news = 0
            for (i, m) in marks.enumerated() {
                if m.isNews { news += 1 }
                // The first one is free; then at most the share (FeedComposer.newsOK).
                if news > max(1, Int((Tuning.feedNewsShareMax * Double(i + 1) + 1e-9).rounded(.down))) { newsOver += 1 }
            }
            // Exploration slots: never in the first cards, never adjacent, ≤ feedExplorationPerPage per window.
            for (i, m) in marks.enumerated() where m.exploration {
                if i < Tuning.feedExplorationNoEarlyCards { exploreEarly += 1 }
                if i > 0 && marks[i - 1].exploration { exploreAdjacent += 1 }
                let window = marks[max(0, i - Tuning.feedDomainWindowCards + 1)...i]
                if window.filter(\.exploration).count > Tuning.feedExplorationPerPage { exploreOverCap += 1 }
            }
            if marks.contains(where: \.exploration) { pagesWithExploration += 1 }
            // Creator spacing never relaxes.
            for i in 1..<content.count {
                let recent = content[max(0, i - Tuning.feedCreatorSpacing + 1)..<i].map(\.source.creatorKey)
                if recent.contains(content[i].source.creatorKey) { spacingBreaks += 1 }
            }
        }
        #expect(topicRunBreaks == 0, "topic run broken \(topicRunBreaks) times")
        #expect(newsOver == 0, "news share exceeded \(newsOver) times")
        #expect(exploreEarly == 0 && exploreAdjacent == 0 && exploreOverCap == 0,
                "exploration slots: early \(exploreEarly), adjacent \(exploreAdjacent), over cap \(exploreOverCap)")
        #expect(pagesWithExploration > 50, "exploration slots are used: \(pagesWithExploration)/60")
        #expect(spacingBreaks == 0)
    }

    @Test func theDomainWindowHoldsUnlessFewDomainsAreLiked() {
        let tree = SimTasteTree.tree
        var state = FeedCadence()
        let sports = FeedComposerFacts(nodeKey: "n:\(SimTasteTree.nodeId(0))", domainKey: "d:\(SimTasteTree.domainId(0))")
        let cap = Int((Tuning.feedDomainWindowShareMax * Double(Tuning.feedDomainWindowCards)).rounded(.down))
        for i in 0..<cap {
            var f = sports
            f.nodeKey = "n:\(SimTasteTree.nodeId(i % 6))"
            state.recentMarks.append(FeedComposerMark(nodeKey: f.nodeKey, domainKey: f.domainKey, coverageClass: nil,
                                                      sensitive: false, followed: false, exploration: false, isNews: false))
        }
        let many = FeedComposerContext(positiveDomains: 5)
        #expect(!FeedComposer.domainOK(sports, state: state, context: many))
        #expect(FeedComposer.domainOK(sports, state: state, context: FeedComposerContext(positiveDomains: 2)),
                "fewer than 3 liked domains: the cap does not apply")
        var followed = sports
        followed.followed = true
        // Followed items count at half weight: a followed card still fits under the cap.
        var halfState = FeedCadence()
        for _ in 0..<cap { halfState.recentMarks.append(FeedComposerMark(nodeKey: "x", domainKey: sports.domainKey, coverageClass: nil, sensitive: false, followed: true, exploration: false, isNews: false)) }
        #expect(FeedComposer.domainOK(followed, state: halfState, context: many))
        #expect(tree.count > 0)
    }

    @Test func theLevelMixCapsEasyAndStretchPerWindow() {
        var state = FeedCadence()
        let window = Tuning.feedDomainWindowCards
        let easyCap = Int(Tuning.feedLevelMixEasy * Double(window))
        for _ in 0..<easyCap {
            state.recentMarks.append(FeedComposerMark(nodeKey: "a", domainKey: "b", coverageClass: .easy, sensitive: false,
                                                      followed: false, exploration: false, isNews: false))
        }
        var easy = FeedComposerFacts(nodeKey: "n", domainKey: "d")
        easy.coverageClass = .easy
        var comfort = easy
        comfort.coverageClass = .comfort
        #expect(!FeedComposer.levelMixOK(easy, state: state, context: FeedComposerContext()))
        #expect(FeedComposer.levelMixOK(comfort, state: state, context: FeedComposerContext()))
        var stretch = easy
        stretch.coverageClass = .stretch
        #expect(FeedComposer.levelMixOK(stretch, state: FeedCadence(), context: FeedComposerContext()))
        #expect(!FeedComposer.levelMixOK(stretch, state: FeedCadence(), context: FeedComposerContext(struggling: true)),
                "struggling: no below-window card")
    }

    @Test func aBoredLearnerGetsAnExplorationSlotNext() {
        var state = FeedCadence()
        state.contentCards = 5
        state.explorationCards = 1
        for _ in 0..<5 { state.recentMarks.append(FeedComposerMark(nodeKey: "a", domainKey: "b", coverageClass: nil, sensitive: false, followed: false, exploration: false, isNews: false)) }
        #expect(!FeedComposer.isExplorationSlot(state, context: FeedComposerContext()))
        #expect(FeedComposer.isExplorationSlot(state, context: FeedComposerContext(bored: true)))
        var early = FeedCadence()
        early.contentCards = 1
        #expect(!FeedComposer.isExplorationSlot(early, context: FeedComposerContext(bored: true)), "never in the first cards")
    }

    @Test func theSensitiveCapIsOnePerWindow() {
        var state = FeedCadence()
        var f = FeedComposerFacts(nodeKey: "n", domainKey: "d")
        f.sensitive = true
        #expect(FeedComposer.sensitiveOK(f, state: state))
        state.recentMarks.append(FeedComposerMark(nodeKey: "n", domainKey: "d", coverageClass: nil, sensitive: true,
                                                  followed: false, exploration: false, isNews: false))
        #expect(!FeedComposer.sensitiveOK(f, state: state))
    }
}

// MARK: - Per-swipe recompose

@MainActor
struct FeedRecomposeTests {
    private func model(_ language: TargetLanguageConfig, archetype: SimArchetype = .a2MusicFood)
        -> (FeedModel, SimCandidateSource, AppStore) {
        let store = EngineFixtures.store()
        let source = SimCandidateSource(catalogue: SimWorld.catalogue(for: language), mode: .v2Quotas, dayZero: EngineFixtures.now)
        var context = SimRequestContext(day: 1, level: .A2)
        context.domainAffinity = [:]
        source.setContext(context)
        let model = FeedModel(store: store, language: language, sources: source.feedSources, seed: 7)
        model.tasteTree = SimTasteTree.tree
        return (model, source, store)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func lockedCardsNeverChangeAndTheTailFollowsTheSwipe(_ language: TargetLanguageConfig) async throws {
        let (model, _, _) = model(language)
        var t = EngineFixtures.now
        await model.load(now: t)
        #expect(model.items.contains { $0.kind.isContent })
        var recomposed = 0
        for position in 0..<20 {
            guard position < model.items.count else { break }
            let item = model.items[position]
            model.cardDidAppear(item, now: t)
            let locked = Array(model.items.prefix(position + 1 + Tuning.feedLockedAhead).map(\.id))
            let before = model.recomposeMillis.count
            t = t.addingTimeInterval(item.kind.isContent ? 1 : 3)
            model.cardDidDisappear(item, watchedSeconds: item.kind.isVideo ? 0.5 : nil, now: t)   // a fast skip
            if model.recomposeMillis.count > before { recomposed += 1 }
            else if item.kind.isContent { print("FE-11 no recompose at \(position): \(model.lastRecomposeSkip ?? "-"), items \(model.items.count)") }
            // No comprehension-check source here, so nothing but FE-23's profiling asks (inserted
            // just after the next card by design) may be slotted in: the locked cards stay put, in order.
            let isAsk = { (id: String) in id.hasPrefix(ProfilingCards.idPrefix) }
            let lockedNow = model.items.map(\.id).filter { !isAsk($0) }.prefix(locked.filter { !isAsk($0) }.count)
            #expect(Array(lockedNow) == locked.filter { !isAsk($0) }, "locked cards stay put")
            #expect(Set(model.items.map(\.id)).count == model.items.count, "no card twice")
            await model.loadMoreIfNeeded(currentIndex: position + 1, now: t)
        }
        #expect(recomposed > 5, "content swipes recompose the tail (\(recomposed))")
    }

    @Test func notInterestedLeavesTheTailAtOnce() async throws {
        let (model, _, store) = model(.french)
        let t = EngineFixtures.now
        await model.load(now: t)
        let first = try #require(model.items.first { $0.kind.isContent })
        model.cardDidAppear(first, now: t)
        model.notInterested(first, now: t.addingTimeInterval(2))
        let creator = first.source.creatorKey
        let upcoming = model.items.dropFirst((model.items.firstIndex { $0.id == first.id } ?? 0) + 1)
        #expect(!upcoming.contains { $0.source.creatorKey == creator && $0.kind.isContent })
        #expect(!store.feedTaste.allows(first))
    }

    @Test func backscrollAndRapidFeedbackLeaveTheShownPrefixInPlace() async throws {
        let (model, _, _) = model(.french)
        let now = EngineFixtures.now
        await model.load(now: now)
        let first = try #require(model.items.first { $0.kind.isContent })
        let laterIndex = try #require(model.items.indices.last { $0 < 12 && model.items[$0].kind.isContent })
        let locked = model.items.prefix(laterIndex + 1).map(\.id)
        model.cardDidAppear(model.items[laterIndex], now: now)
        model.cardDidAppear(first, now: now.addingTimeInterval(1))
        model.toggleLike(first, now: now.addingTimeInterval(1.1))
        model.notInterested(first, now: now.addingTimeInterval(1.2))
        model.cardDidDisappear(first, watchedSeconds: 0.5, now: now.addingTimeInterval(1.3))

        #expect(!model.recomposeMillis.isEmpty)
        #expect(model.items.prefix(locked.count).map(\.id) == locked)
        #expect(Set(model.items.map(\.id)).count == model.items.count)
    }

    @Test func exactReturnAndDuePracticeFollowTheSelectedTarget() async throws {
        let now = EngineFixtures.now
        let dayTwo = now.addingTimeInterval(EngineFixtures.day)
        let spanish = TargetLanguageConfig.synthetic("es")
        let store = AppStore(persistence: nil, languageRegistry: [.french, spanish])
        let conceptID = "present-er-verbs"
        store.foundationContent = EngineFixtures.syntheticContent(for: [conceptID], itemsEach: 6)
        store.gaps = store.foundationContent(now)
        store.recordConceptCheck(conceptId: conceptID, format: .multipleChoice, correct: true, now: now)
        let clip = FeedItem(id: "clip:shared-id", kind: .clip, topic: .travel, level: .A1, title: "synthetic clip",
                            source: FeedSource(creator: "synthetic creator", platform: .youtube, url: nil),
                            video: FeedVideo(videoId: "fixture-video", durationSeconds: 60, isShort: false,
                                             thumbnailUrl: "", isTargetLanguageAudio: false, requiresTargetTranscript: true))
        let sources = FeedSources(fetch: { request in
            var batch = FeedSourceBatch()
            batch.items = (0..<(Tuning.feedPageSize * 2)).map { index in
                FeedItem(id: "news:fixture-\(request.page)-\(index)", kind: .news, topic: .news, level: .A1, title: "fixture",
                         source: FeedSource(creator: "fixture-\(index)", platform: .news, url: nil))
            }
            batch.items.append(clip)
            return batch
        }, transcript: { _ in .noCaptions })
        store.feedTaste.markSeen(clip.id)
        let original = FeedModel(store: store, sources: sources, seed: 25)
        let originalRequest = FeedScopedReturn(id: UUID(), scope: original.followScope, itemID: clip.id)
        #expect(original.stageReturn(originalRequest) == nil)
        await original.load(now: dayTwo)
        #expect(original.items.first(where: { $0.kind.isContent })?.id == clip.id)
        #expect(original.items.contains { $0.quickCheck?.recall?.conceptId == conceptID })

        #expect(store.switchTargetLanguage(to: spanish.code, now: dayTwo))
        #expect(!store.feedTaste.hasSeen(clip.id))
        let baseline = FeedModel(store: store, sources: sources, seed: 25)
        await baseline.load(now: dayTwo)
        let switched = FeedModel(store: store, sources: sources, seed: 25)
        #expect(switched.stageReturn(originalRequest) == nil)
        await switched.load(now: dayTwo)
        #expect(switched.items.map(\.id) == baseline.items.map(\.id))
        #expect(!switched.items.contains { $0.quickCheck?.recall?.conceptId == conceptID })

        #expect(store.switchTargetLanguage(to: "fr", now: dayTwo))
        let restored = FeedModel(store: store, sources: sources, seed: 25)
        restored.remoteConfig = {
            var config = RemoteConfig.defaults
            config.storeMode = false
            return config
        }
        let current = FeedScopedReturn(id: UUID(), scope: restored.followScope, itemID: clip.id)
        var reached: [FeedScopedReturn] = []
        restored.onQualifiedReturn = { receipt in
            reached.append(receipt.request)
            return true
        }
        #expect(restored.stageReturn(current) == nil)
        await restored.load(now: dayTwo)
        #expect(restored.items.first(where: { $0.kind.isContent })?.id == clip.id)
        #expect(restored.items.contains { $0.proving?.requirement == .recall && $0.proving?.conceptId == conceptID })

        let concepts = store.concepts
        let gaps = store.gaps
        let taste = store.feedTaste
        await restored.prepareClip(for: clip)
        #expect(restored.preparation[clip.id] == .unavailable)
        #expect(!restored.canMountPlayer(for: clip))
        #expect(reached.isEmpty && restored.stageReturn(current) == nil)
        #expect(store.concepts == concepts && store.gaps == gaps && store.feedTaste == taste)
    }

    @Test func theMediaShareHoldsAfterEveryRecompose() async throws {
        let (model, _, _) = model(.french)
        var t = EngineFixtures.now
        await model.load(now: t)
        var position = 0
        while position < 40 && position < model.items.count {
            let item = model.items[position]
            model.cardDidAppear(item, now: t)
            t = t.addingTimeInterval(item.kind.isContent ? 20 : 2)
            model.cardDidDisappear(item, watchedSeconds: item.kind.isVideo ? 20 : nil, now: t)
            position += 1
            await model.loadMoreIfNeeded(currentIndex: position, now: t)
            let counted = model.items.filter { $0.kind != .today }
            let media = Double(counted.filter { $0.kind.isContent }.count) / Double(max(1, counted.count))
            #expect(media >= 1 - Tuning.feedMaxInsertShare / (1 + Tuning.feedMaxInsertShare) - 0.02,
                    "media share \(media) after a recompose")
        }
    }
}

// MARK: - The recompose budget (G13)

/// FE-11's budget: one recompose of `FeedSimGates.recomposeCandidates` scored candidates
/// through the real composer, with taste v2, FE-6's vocabulary basis and the slot plan.
enum FeedRecomposeBench {
    struct CacheTiming {
        let cold: Double
        let warm: Double
    }

    /// Median of `runs` recomposes, ms (the first run warms up and is dropped).
    @MainActor
    static func millis(runs: Int = 7) -> Double {
        let language = TargetLanguageConfig.french
        let catalogue = SimWorld.french
        let now = EngineFixtures.now
        let taste = ComposerFixtures.taste(catalogue, liked: [SimTopicTree.node(domain: 1, slot: 0), SimTopicTree.node(domain: 6, slot: 2)], now: now)
        let context = ComposerFixtures.context(language, taste: taste, now: now)
        let plan = ComposerFixtures.plan(context, language: language)
        let candidates = ComposerFixtures.candidates(catalogue, count: FeedSimGates.recomposeCandidates, seed: 11)
        let clock = ContinuousClock()
        var samples: [Double] = []
        for i in 0...runs {
            var ranker = FeedRanker(seed: UInt64(i))
            let start = clock.now
            _ = ranker.compose(candidates: candidates, quickChecks: [], speakPrompts: [], context: context,
                               maxContent: Tuning.feedRecomposeMinContent, plan: plan)
            let d = clock.now - start
            if i > 0 { samples.append(Double(d.components.seconds) * 1_000 + Double(d.components.attoseconds) / 1e15) }
        }
        return samples.sorted()[samples.count / 2]
    }

    /// Compare the first compose after a vocabulary update with the following
    /// cached compose. Each arm gets its own cache, and the order alternates.
    @MainActor
    static func pairedVocabularyMillis(_ candidates: [FeedItem], control: FeedRankContext,
                                       adjusted: FeedRankContext) -> (control: CacheTiming, adjusted: CacheTiming) {
        let controlPlan = ComposerFixtures.plan(control, language: control.language)
        let adjustedPlan = ComposerFixtures.plan(adjusted, language: adjusted.language)
        let clock = ContinuousClock()

        func sample(_ context: FeedRankContext, plan: FeedSlotPlan, seed: UInt64) -> CacheTiming {
            var context = context
            context.scoring?.comprehensionCache = FeedComprehensionCache()
            func compose() -> Double {
                var ranker = FeedRanker(seed: seed)
                let start = clock.now
                _ = ranker.compose(candidates: candidates, quickChecks: [], speakPrompts: [], context: context,
                                   maxContent: Tuning.feedRecomposeMinContent, plan: plan)
                let duration = (clock.now - start).components
                return Double(duration.seconds) * 1_000 + Double(duration.attoseconds) / 1e15
            }
            let cold = compose()
            return CacheTiming(cold: cold, warm: compose())
        }

        // Warm up both implementations before keeping any timings.
        _ = sample(control, plan: controlPlan, seed: 0)
        _ = sample(adjusted, plan: adjustedPlan, seed: 0)
        var controlSamples: [CacheTiming] = []
        var adjustedSamples: [CacheTiming] = []
        for seed: UInt64 in 1...7 {
            if seed.isMultiple(of: 2) {
                controlSamples.append(sample(control, plan: controlPlan, seed: seed))
                adjustedSamples.append(sample(adjusted, plan: adjustedPlan, seed: seed))
            } else {
                adjustedSamples.append(sample(adjusted, plan: adjustedPlan, seed: seed))
                controlSamples.append(sample(control, plan: controlPlan, seed: seed))
            }
        }
        func median(_ samples: [CacheTiming]) -> CacheTiming {
            CacheTiming(cold: samples.map(\.cold).sorted()[samples.count / 2],
                        warm: samples.map(\.warm).sorted()[samples.count / 2])
        }
        return (median(controlSamples), median(adjustedSamples))
    }

    static var isOptimised: Bool {
        #if DEBUG
        return false
        #else
        return true
        #endif
    }
}

@MainActor
struct FeedRecomposeBudget {
    @Test func recomposeOf200CandidatesFitsTheBudget() {
        let ms = FeedRecomposeBench.millis()
        print("G13 recompose of \(FeedSimGates.recomposeCandidates) candidates: \(String(format: "%.2f", ms)) ms (\(FeedRecomposeBench.isOptimised ? "release" : "debug") build)")
        if FeedRecomposeBench.isOptimised {
            #expect(ms <= FeedSimGates.recomposeBudgetMillis, "G13: \(ms) ms > \(FeedSimGates.recomposeBudgetMillis) ms")
        }
    }

    @Test func beginnerCoverageRecomposeOf200CandidatesFitsTheBudget() throws {
        let catalogue = BeginnerInventoryPartition.development(SimWorld.french)
        let candidates = ComposerFixtures.candidates(catalogue, count: FeedSimGates.recomposeCandidates, seed: 11, band: .A1)
        try #require(candidates.count == FeedSimGates.recomposeCandidates)
        try #require(Set(candidates.map(\.id)).count == candidates.count)

        let now = EngineFixtures.now
        let control = ComposerFixtures.context(catalogue.language, taste: FeedTaste(), now: now, level: .A1)
        let snapshot = try #require(control.scoring?.vocabulary)
        let band = 1
        var evidence = BeginnerCoverageEvidence()
        for lemmaID in [1, 2] {
            evidence.observe(.graded(lemmaId: lemmaID, band: band, correct: false, kinds: [.recall], day: snapshot.day))
        }
        try #require(evidence.support(for: band, on: snapshot.day) == .paired)
        let corrected = evidence.adjusted(snapshot)
        try #require(corrected.textBandKnown[band - 1] < snapshot.textBandKnown[band - 1])
        var adjusted = control
        adjusted.scoring?.vocabulary = corrected
        adjusted.scoring?.comprehensionCache = FeedComprehensionCache()

        let before = FeedScorer(context: control)
        let after = FeedScorer(context: adjusted)
        let probe = try #require(candidates.first { $0.lex?.bands.contains(band) == true })
        let controlCoverage = try #require(before.assess(probe).coverage)
        let adjustedCoverage = try #require(after.assess(probe).coverage)
        try #require(adjustedCoverage < controlCoverage)

        let times = FeedRecomposeBench.pairedVocabularyMillis(candidates, control: control, adjusted: adjusted)
        let budget = FeedSimGates.recomposeBudgetMillis
        let build = FeedRecomposeBench.isOptimised ? "release" : "debug"
        func ms(_ value: Double) -> String { String(format: "%.3f", value) }
        print("BEGINNER G13 \(build) candidates=\(candidates.count) releaseBudget=\(ms(budget)) ms warmControlMedian=\(ms(times.control.warm)) ms warmAdjustedMedian=\(ms(times.adjusted.warm)) ms coldControlMedian=\(ms(times.control.cold)) ms coldAdjustedMedian=\(ms(times.adjusted.cold)) ms")
        if FeedRecomposeBench.isOptimised {
            #expect(times.control.warm <= budget, "The control meets the established warm recompose budget")
            #expect(times.adjusted.warm <= budget, "Subsequent recomposes reuse the updated vocabulary cache")
        }
    }

    /// The whole per-swipe path on the main actor (`FeedModel.recomposeTail`: the tail back to its
    /// pools, a fresh taste snapshot, the scorer and the composer), measured in one simulated
    /// session on the pool path. Reported in every build; in release the median is held to the
    /// device budget (`Tuning.feedRecomposeBudgetMs`, iPhone 12 class): G13's 5 ms is the
    /// composer's own proxy above. The tail of the distribution is the swipe after an answer,
    /// which reads the store's insert pools again (reported, not asserted).
    @Test func thePerSwipeRecomposeOnTheMainActorFitsTheBudget() async {
        let config = SimRunConfig(language: .french, mode: .v2Quotas, days: 1, cardsPerSession: 40, seed: 1)
        let sim = FeedSimulation(archetype: .a2MusicFood, catalogue: SimWorld.french, config: config)
        await sim.run()
        let samples = sim.sessions.flatMap(\.recomposeMillis).sorted()
        #expect(samples.count >= 10, "the session recomposed on its swipes")
        guard !samples.isEmpty else { return }
        let median = samples[samples.count / 2]
        let p90 = samples[min(samples.count - 1, Int(Double(samples.count) * 0.9))]
        print("G13 per-swipe recompose on the main actor: median \(String(format: "%.2f", median)) ms, p90 \(String(format: "%.2f", p90)) ms over \(samples.count) swipes (\(FeedRecomposeBench.isOptimised ? "release" : "debug") build)")
        if FeedRecomposeBench.isOptimised {
            #expect(median <= Tuning.feedRecomposeBudgetMs, "per swipe: median \(median) ms > \(Tuning.feedRecomposeBudgetMs) ms")
        }
    }
}

// MARK: - Tap calibration (§2.6 step 1)

@MainActor
struct FeedTapCalibrationTests {
    @Test func fewerTapsThanExpectedRaiseTauAndMoreLowerIt() {
        // 24 expected unknown types at about one tap per 8: three taps expected on a full watch.
        let quiet = FeedTapCalibration.toleranceDelta(observedTaps: 0, expectedUnknownTypes: 24, watchedFraction: 1)
        let busy = FeedTapCalibration.toleranceDelta(observedTaps: 6, expectedUnknownTypes: 8, watchedFraction: 1)
        let matched = FeedTapCalibration.toleranceDelta(observedTaps: 1, expectedUnknownTypes: 8, watchedFraction: 1)
        #expect(quiet > 0, "no taps where three were expected: the learner knows more")
        #expect(busy < 0, "more taps than expected: the learner knows less")
        #expect(matched == 0, "taps as expected: no move")
        #expect(abs(quiet) <= Tuning.feedTapCalibrationMaxStep && abs(busy) <= Tuning.feedTapCalibrationMaxStep, "one card never swings τ")
    }

    @Test func aBarelyWatchedCardTeachesNothingAndExpectationsAreCapped() {
        #expect(FeedTapCalibration.toleranceDelta(observedTaps: 0, expectedUnknownTypes: 40,
                                                  watchedFraction: Tuning.feedTapCalibrationMinWatched / 2) == 0)
        #expect(FeedTapCalibration.toleranceDelta(observedTaps: 0, expectedUnknownTypes: .nan, watchedFraction: 1) == 0)
        let huge = FeedTapCalibration.toleranceDelta(observedTaps: Int(Tuning.feedTapCalibrationExpectedCap), expectedUnknownTypes: 10_000, watchedFraction: 1)
        #expect(huge == 0, "a card can only be expected to draw `feedTapCalibrationExpectedCap` taps")
    }

    /// τ stays within its range however one-sided the taps are, and the move is the learner's
    /// own (a feed in French never moves another language's τ: taste is per language).
    @Test(arguments: TargetLanguageConfig.testRuns)
    func tauStaysInRange(_ language: TargetLanguageConfig) {
        var taste = FeedTaste()
        for _ in 0..<200 {
            taste.calibrateTolerance(by: FeedTapCalibration.toleranceDelta(observedTaps: 0, expectedUnknownTypes: 30, watchedFraction: 1),
                                     now: EngineFixtures.now)
        }
        #expect(taste.difficultyTolerance <= Tuning.feedToleranceRange.upperBound + 1e-12)
        for _ in 0..<400 {
            taste.calibrateTolerance(by: FeedTapCalibration.toleranceDelta(observedTaps: 3, expectedUnknownTypes: 0, watchedFraction: 1),
                                     now: EngineFixtures.now)
        }
        #expect(taste.difficultyTolerance >= Tuning.feedToleranceRange.lowerBound - 1e-12)
        #expect(!language.code.isEmpty)
    }
}
