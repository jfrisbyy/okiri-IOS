//
//  LanguagePlumbingTests.swift
//  OkiriTests
//
//  FE-21: French is just the first configuration. The French config keeps
//  every value the feed always used (behaviour identical); the pickers offer
//  exactly the shipped configs; readiness and support defaults follow the data
//  a language has; the synthetic language "xx" runs through the real FeedModel
//  with stub sources and degrades to media only; and the feed taste is keyed by
//  target language, with an old single-language save migrating under "fr".
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct LanguagePlumbingTests {
    private let now = EngineFixtures.now

    // MARK: - French keeps its values

    @Test func frenchKeepsEverySourceParameterTheFeedUsed() {
        let fr = TargetLanguageConfig.french
        #expect(fr.code == "fr" && fr.regionCode == "FR" && fr.relevanceLanguage == "fr")
        #expect(fr.displayName == "French" && fr.regionName == "France")
        #expect(fr.chartCategoryIds == [nil, "27", "10", "24", "17", "22", "23", "26", "28"])
        #expect(fr.shortsQueries == WatchCatalog.suggestedSearches.map { $0.query }, "existing queries, none authored")
        #expect(fr.newsCategories == NewsCategory.allCases)
        #expect(Set(fr.newsQueries.keys) == Set(NewsCategory.allCases), "every category keeps its NewsAPI terms")
        #expect(fr.newsQueries.values.allSatisfy { !$0.trimmingCharacters(in: .whitespaces).isEmpty })
        #expect(fr.newsApiLanguage == "fr")
        #expect(fr.accepts(.french) && !fr.accepts(.english))
        #expect(FeedLanguage.french == TargetLanguageConfig.french, "the old name is an alias")
    }

    @Test func pickersOfferExactlyTheShippedConfigs() {
        #expect(LanguagePair.availableTarget == [.french])
        #expect(TargetLanguageConfig.shipped.map(\.code) == ["fr"])
        #expect(TargetLanguageConfig.config(for: .french) == .french)
        #expect(TargetLanguageConfig.config(for: .spanish) == nil, "no config, not learnable")
        #expect(TargetLanguageConfig.config(code: " FR ") == .french)
        #expect(TargetLanguageConfig.default == .french)
        #expect(TargetLanguageConfig.legacySaveLanguageCode == "fr", "old saves were French")
        let codes = AppLanguage.allCases.map(\.code)
        #expect(Set(codes).count == codes.count && codes.allSatisfy { $0.count == 2 })
        #expect(EngineFixtures.store().currentTargetLanguage == .french)
        #expect(!TargetLanguageConfig.shipped.contains { $0.code == TargetLanguageConfig.synthetic().code }, "xx is test-only")
    }

    // MARK: - Readiness, support, bands

    @Test func readinessFollowsTheDataALanguageHas() {
        let fr = TargetLanguageConfig.french.readiness
        #expect(fr.offersConceptCards && fr.offersProduction)
        #expect(!fr.usesLexicalCoverage, "no lexicon until FE-5")
        #expect(!fr.isFeedReady, "no lexicon, starter set or outlet scope yet")
        #expect(fr.missing == [.lexicon, .packs, .starterSet, .outletCatalogue])

        let xx = TargetLanguageConfig.synthetic().readiness
        #expect(!xx.offersConceptCards && !xx.offersProduction && !xx.usesLexicalCoverage && !xx.isFeedReady)
        #expect(xx.missing == LanguageCapability.allCases)

        let ready = TargetLanguageConfig.synthetic(capabilities: Set(LanguageReadiness.feedReadyRequirements)).readiness
        #expect(ready.isFeedReady && ready.usesLexicalCoverage && !ready.offersConceptCards)
    }

    @Test func supportDefaultsFallBackToTheNearestLowerLevel() throws {
        let fr = TargetLanguageConfig.french
        let dayOne = try #require(fr.support(for: nil))
        #expect(dayOne.subtitles == .dual && dayOne.playbackSpeed == 0.75)
        #expect(fr.support(for: .A2)?.subtitles == .targetNativeOnTap)
        #expect(fr.support(for: .C2) == fr.support(for: .B1))
        let xx = TargetLanguageConfig.synthetic()
        #expect(xx.support(for: .A2) == xx.support(for: .A1), "A2 has no entry: A1's")
        #expect(xx.support(for: .C1)?.subtitles == .target, "C1 takes B2's")
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func bandsComeFromTheLanguagesOwnEdges(_ language: TargetLanguageConfig) {
        #expect(language.bandEdges.count == 7, "edges of bands 1…7; 8 is beyond")
        #expect(zip(language.bandEdges, language.bandEdges.dropFirst()).allSatisfy { $0 < $1 })
        #expect(language.band(forRank: 1) == 1)
        #expect(language.band(forRank: language.bandEdges[0]) == 1)
        #expect(language.band(forRank: language.bandEdges[0] + 1) == 2)
        #expect(language.band(forRank: language.bandEdges[6]) == 7)
        #expect(language.band(forRank: language.bandEdges[6] + 1) == 8)
        #expect(FeedContract.lexBands.contains(language.band(forRank: Int.max)))
    }

    // MARK: - The engine under the synthetic language

    /// Pages of content: Shorts and news, enough for several loads.
    private func stubSources(log: FeedRequestLog, prefix: String) -> FeedSources {
        FeedSources(
            fetch: { request in
                log.append(request)
                var batch = FeedSourceBatch()
                guard request.page < 4 else { return batch }
                batch.items = (0..<Tuning.feedPageSize).map { i in
                    let id = "\(prefix)\(request.page)x\(i)"
                    if i % 3 == 2 {
                        return FeedItem(id: "news:\(id)", kind: .news, topic: .news, level: .A1, title: "t-\(id)",
                                        source: FeedSource(creator: "outlet-\(id)", platform: .news, url: nil))
                    }
                    let videoId = String((id + "___________").prefix(11))
                    return FeedItem(id: "yt:\(videoId)", kind: .short, topic: .music, level: nil, title: "t-\(id)",
                                    source: FeedSource(creator: "c-\(id)", platform: .youtube, url: nil),
                                    video: FeedVideo(videoId: videoId, durationSeconds: 40, isShort: true,
                                                     thumbnailUrl: "", isTargetLanguageAudio: true,
                                                     requiresTargetTranscript: false))
                }
                return batch
            },
            transcript: { _ in .noCaptions }
        )
    }

    /// A store that teaches one authored concept, so French gets concept cards.
    private func teachingStore() -> AppStore {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: ["present-er-verbs"], itemsEach: 6)
        s.gaps = s.foundationContent(now)
        return s
    }

    @Test func theSyntheticLanguageRunsThroughTheFeedAndDegradesToMedia() async {
        let log = FeedRequestLog()
        let model = FeedModel(store: teachingStore(), language: .synthetic(), sources: stubSources(log: log, prefix: "x"), seed: 9)
        await model.load(now: now)
        #expect(model.language.code == "xx")
        #expect(log.requests.first?.language.code == "xx", "sources are asked for the synthetic language")
        #expect(model.items.contains { $0.kind.isContent }, "never an empty feed")
        let conceptKinds: Set<FeedKind> = [.microLesson, .quickCheck, .speakPrompt]
        #expect(!model.items.contains { conceptKinds.contains($0.kind) },
                "no concept map, no prompts, no speech: packs and media only (§2.15)")
        for _ in 0..<3 { await model.loadMoreIfNeeded(currentIndex: model.items.count - 1, now: now) }
        #expect(!model.items.contains { conceptKinds.contains($0.kind) })
        #expect(Set(model.items.map(\.id)).count == model.items.count)
    }

    @Test func theSameStoreUnderFrenchStillGetsItsConceptCards() async {
        let model = FeedModel(store: teachingStore(), language: .french, sources: stubSources(log: FeedRequestLog(), prefix: "f"), seed: 9)
        await model.load(now: now)
        #expect(model.items.contains { $0.kind == .microLesson }, "French behaviour unchanged")
    }

    @Test func aFeedModelWithNoLanguageUsesTheStoresTarget() {
        let model = FeedModel(store: EngineFixtures.store(), sources: stubSources(log: FeedRequestLog(), prefix: "d"))
        #expect(model.language == .french)
    }

    // MARK: - Language-keyed taste

    private func taste(stretch: Bool, baseline: CEFRLevel) -> FeedTaste {
        var t = FeedTaste()
        t.stretch = stretch
        t.levelBaseline = baseline
        t.hiddenKinds = [.news]
        return t
    }

    private func encoder() -> JSONEncoder {
        let e = JSONEncoder()
        e.dateEncodingStrategy = .iso8601
        return e
    }

    @Test func aSingleLanguageSaveMigratesUnderFrench() throws {
        let scratch = ScratchDefaults()
        let old = taste(stretch: true, baseline: .B1)
        scratch.defaults.set(try encoder().encode(old), forKey: "ff.feedTaste.v1")

        let store = AppStore(persistence: scratch.defaults)
        #expect(store.feedTaste == old, "the old taste is the French taste")
        #expect(store.feedTasteLanguageCode == "fr")
        #expect(store.allFeedTastes.languageCodes == ["fr"])

        store.save(pushToCloud: false)
        store.flush()
        #expect(scratch.defaults.data(forKey: "ff.feedTaste.v2") != nil, "written keyed")
        #expect(scratch.defaults.data(forKey: "ff.feedTaste.v1") == nil, "the old key is retired")
        let relaunched = AppStore(persistence: scratch.defaults)
        #expect(relaunched.feedTaste == old)
    }

    @Test func frenchLegacyTasteDoesNotBecomeTheActiveSpanishTaste() throws {
        let scratch = ScratchDefaults()
        let es = TargetLanguageConfig.synthetic("es", capabilities: Set(LanguageReadiness.feedReadyRequirements))
        let legacy = taste(stretch: true, baseline: .B1)
        scratch.defaults.set(try encoder().encode(legacy), forKey: "ff.feedTaste.v1")
        scratch.defaults.set(try encoder().encode(LearnerLanguages(active: "es", others: ["fr"])),
                             forKey: AppStore.learnerLanguagesKey)

        let store = AppStore(persistence: scratch.defaults, languageRegistry: [.french, es], allowsSyntheticLanguages: true)
        #expect(store.currentTargetLanguage.code == "es")
        #expect(store.feedTaste == FeedTaste())
        #expect(store.allFeedTastes[TargetLanguageConfig.legacySaveLanguageCode] == legacy)
        try #require(store.switchTargetLanguage(to: "fr", now: now))
        #expect(store.feedTaste == legacy)
    }

    @Test func anotherLanguagesTasteIsKeptAndNeverMixed() throws {
        let scratch = ScratchDefaults()
        let french = taste(stretch: true, baseline: .A2)
        let synthetic = taste(stretch: false, baseline: .C1)
        let keyed = LanguageKeyed<FeedTaste>(values: ["fr": french, "xx": synthetic])
        scratch.defaults.set(try encoder().encode(keyed), forKey: "ff.feedTaste.v2")

        let store = AppStore(persistence: scratch.defaults)
        #expect(store.feedTaste == french, "the current language's taste is live")
        #expect(store.allFeedTastes["xx"] == synthetic, "the other waits, untouched")

        var changed = store.feedTaste
        changed.stretch = false
        store.feedTaste = changed
        store.save(pushToCloud: false)
        store.flush()
        let relaunched = AppStore(persistence: scratch.defaults)
        #expect(relaunched.feedTaste == changed)
        #expect(relaunched.allFeedTastes["xx"] == synthetic, "a French change never touches xx")

        relaunched.clearForSignOut()
        #expect(relaunched.allFeedTastes.languageCodes == ["fr"] && relaunched.feedTaste == FeedTaste(),
                "sign-out wipes every language's taste")
    }

    @Test func languageKeyedValuesMigrateAndRoundTrip() throws {
        #expect(LanguageKeyed<Int>.migrating(legacy: nil, to: "fr").languageCodes.isEmpty)
        var keyed = LanguageKeyed<Int>.migrating(legacy: 3, to: "fr")
        keyed["xx"] = 4
        #expect(keyed.languageCodes == ["fr", "xx"] && keyed["fr"] == 3)
        let back = try JSONDecoder().decode(LanguageKeyed<Int>.self, from: JSONEncoder().encode(keyed))
        #expect(back == keyed)
        #expect(LanguageScopedKey.key("ff.follows.v1", language: "xx") == "ff.follows.v1.xx")
    }

    @Test func scopedBasketballReplayLeavesSpanishSchoolAndPlaybackFailureNeutral() throws {
        let scratch = ScratchDefaults()
        let es = TargetLanguageConfig.synthetic("es", capabilities: Set(LanguageReadiness.feedReadyRequirements))
        let store = AppStore(persistence: scratch.defaults, languageRegistry: [.french, es], allowsSyntheticLanguages: true)
        let tree = try FeedTopicTreeTests.shippedTree()
        let basketball = try #require(tree.id(forSlug: "basketball"))
        let frenchScope = store.feedTasteScope(targetLanguageCode: "fr")
        let school = store.feedTasteScope(targetLanguageCode: "fr", context: .school(classID: "class-fixture"))
        let model = FeedModel(store: store, seed: 4)
        model.tasteTree = tree
        func video(_ id: String) -> FeedItem {
            var item = FeedItem(id: id, kind: .short, topic: .sports, level: .A2, title: id,
                                source: FeedSource(creator: "synthetic", platform: .youtube, url: nil),
                                video: FeedVideo(videoId: id, durationSeconds: 20, isShort: true, thumbnailUrl: "",
                                                 isTargetLanguageAudio: true, requiresTargetTranscript: false))
            item.topics = [FeedTopicWeight(id: basketball, w: 1)]
            return item
        }
        let mastery = store.concepts
        for i in 0..<3 {
            let item = video("fr-play-\(i)")
            let appeared = now.addingTimeInterval(Double(i * 30))
            model.cardDidAppear(item, now: appeared)
            model.cardDidDisappear(item, watchedSeconds: 20, now: appeared.addingTimeInterval(20))
        }
        #expect(store.feedTaste.affinity(for: .sports) > 0)
        #expect(store.concepts == mastery)

        let stalled = video("fr-stall")
        let beforeStall = store.feedTaste
        model.cardDidAppear(stalled, awaitingFrame: true, now: now.addingTimeInterval(100))
        model.cardDidDisappear(stalled, watchedSeconds: 0, now: now.addingTimeInterval(100.1))
        #expect(store.feedTaste == beforeStall)
        #expect(store.concepts == mastery)

        let topic = FeedFollowHandle(kind: .topic, ref: String(basketball), label: "Basketball")
        #expect(store.follows.follow(topic, scope: school, now: now) == .invalid)
        #expect(store.follows.list(scope: school).isEmpty)
        #expect(model.follow(topic, scope: frenchScope, now: now) == .followed)
        #expect(store.follows.list(scope: frenchScope).isFollowing(topic))

        func search(_ id: String, scope: FeedTasteScope? = nil, target: String = "fr",
                    eligible: Bool = true, qualified: Bool = true, lifetime: TimeInterval = 600) -> ScopedFeedTasteSignal {
            ScopedFeedTasteSignal(id: id, scope: scope ?? frenchScope, contentTargetLanguageCode: target,
                                  isEligible: eligible, isQualified: qualified,
                                  occurredAt: now, expiresAt: now.addingTimeInterval(lifetime),
                                  engagement: .searchResult(topics: [FeedTopicWeight(id: basketball, w: 1)]))
        }
        let accepted = search("qualified-result")
        let delayed = search("delayed-result")
        #expect(!store.receiveFeedTasteSignal(search("class", scope: school), tree: tree, now: now))
        #expect(!store.receiveFeedTasteSignal(search("wrong-language", target: "es"), tree: tree, now: now))
        #expect(!store.receiveFeedTasteSignal(search("expired", lifetime: 0), tree: tree, now: now))
        #expect(!store.receiveFeedTasteSignal(search("ineligible", eligible: false), tree: tree, now: now))
        #expect(!store.receiveFeedTasteSignal(search("unqualified", qualified: false), tree: tree, now: now))
        #expect(store.receiveFeedTasteSignal(accepted, tree: tree, now: now))
        #expect(!store.receiveFeedTasteSignal(accepted, tree: tree, now: now))
        let frenchTaste = store.feedTaste

        let immediatelyRelaunched = AppStore(persistence: scratch.defaults, languageRegistry: [.french, es], allowsSyntheticLanguages: true)
        let freshScope = immediatelyRelaunched.feedTasteScope(targetLanguageCode: "fr")
        #expect(immediatelyRelaunched.feedTaste == frenchTaste)
        #expect(!immediatelyRelaunched.receiveFeedTasteSignal(search(accepted.id, scope: freshScope), tree: tree, now: now))
        #expect(store.hasPendingWrite)
        store.flush()
        let flushed = AppStore(persistence: scratch.defaults, languageRegistry: [.french, es], allowsSyntheticLanguages: true)
        #expect(flushed.feedTaste == frenchTaste)

        try #require(store.switchTargetLanguage(to: "es", now: now))
        let spanishScope = store.feedTasteScope(targetLanguageCode: "es")
        #expect(store.feedTaste == FeedTaste())
        #expect(store.declaredFeedInterestSeed(in: spanishScope).isEmpty)
        #expect(store.follows.list(scope: spanishScope).isEmpty)
        #expect(!store.receiveFeedTasteSignal(delayed, tree: tree, now: now))
        model.record(.liked, for: stalled, now: now)
        #expect(store.feedTaste == FeedTaste())
        try #require(store.switchTargetLanguage(to: "fr", now: now))
        #expect(!store.receiveFeedTasteSignal(delayed, tree: tree, now: now))
        #expect(store.feedTaste == frenchTaste)
        #expect(store.followList.isFollowing(topic))

        let relaunched = AppStore(persistence: scratch.defaults, languageRegistry: [.french, es], allowsSyntheticLanguages: true)
        let renewed = relaunched.feedTasteScope(targetLanguageCode: "fr")
        #expect(relaunched.feedTaste == frenchTaste)
        #expect(!relaunched.receiveFeedTasteSignal(search(accepted.id, scope: renewed), tree: tree, now: now))
        #expect(relaunched.followList.isFollowing(topic))
    }

    @Test func reusedMediaAndReceiptsStayWithTheirOwnTargetAcrossRestart() async throws {
        let scratch = ScratchDefaults()
        let spanish = TargetLanguageConfig.synthetic("es", capabilities: Set(LanguageReadiness.feedReadyRequirements))
        let languages = [TargetLanguageConfig.french, spanish]
        let store = AppStore(persistence: scratch.defaults, languageRegistry: languages, allowsSyntheticLanguages: true)
        let tree = try FeedTopicTreeTests.shippedTree()
        let basketball = try #require(tree.id(forSlug: "basketball"))
        let tennis = try #require(tree.id(forSlug: "tennis"))
        let fixture = try #require(FeedContractFixtures.data("feed_v2_response.json"))
        let transport = ScopedFixtureFeedTransport(fixture: fixture)
        let sources = transport.sources(tree: tree, now: now)
        func feed(_ store: AppStore) -> FeedModel {
            let model = FeedModel(store: store, sources: sources, seed: 9)
            model.tasteTree = tree
            return model
        }
        let sharedMediaID = "yt:AAAAAAAAB02"
        let started = now.addingTimeInterval(1)
        func steering(_ scope: FeedTasteScope, topic: Int) -> ScopedFeedTasteSignal {
            ScopedFeedTasteSignal(id: "same-catalogue-engagement", scope: scope,
                                  contentTargetLanguageCode: scope.targetLanguageCode, isEligible: true, isQualified: true,
                                  occurredAt: started, expiresAt: now.addingTimeInterval(600),
                                  engagement: .hashtag(topics: [FeedTopicWeight(id: topic, w: 1)]))
        }

        let french = feed(store)
        await french.refresh(now: now)
        let frenchCard = try #require(french.item(id: sharedMediaID))
        french.cardDidAppear(frenchCard, awaitingFrame: true, now: now)
        french.cardPlaybackBecameUseful(frenchCard, now: now)
        french.cardVisibilityChanged(frenchCard, visibleShare: 1, now: started)
        #expect(store.feedTaste.hasSeen(sharedMediaID))
        #expect(store.receiveFeedTasteSignal(steering(french.followScope, topic: basketball), tree: tree, now: started))

        try #require(store.switchTargetLanguage(to: "es", now: started))
        let firstSpanish = feed(store)
        await firstSpanish.refresh(now: started)
        let spanishRequests = await transport.requests
        let freshSpanish = try #require(spanishRequests.last)
        #expect(freshSpanish.language == "es")
        #expect(!freshSpanish.exclude.contains(sharedMediaID))
        #expect(!freshSpanish.topics.contains { $0.id == basketball })
        #expect(firstSpanish.item(id: sharedMediaID) != nil)
        #expect(store.receiveFeedTasteSignal(steering(firstSpanish.followScope, topic: tennis), tree: tree, now: started))

        let restarted = AppStore(persistence: scratch.defaults, languageRegistry: languages, allowsSyntheticLanguages: true)
        let restartedSpanish = feed(restarted)
        #expect(restartedSpanish.language.code == "es")
        #expect(!restarted.receiveFeedTasteSignal(steering(restartedSpanish.followScope, topic: tennis), tree: tree, now: started))
        await restartedSpanish.refresh(now: started)
        let restartedRequests = await transport.requests
        let nextSpanish = try #require(restartedRequests.last)
        #expect(nextSpanish.language == "es")
        #expect(nextSpanish.topics.contains { $0.id == tennis && $0.a > 0 })
        #expect(!nextSpanish.topics.contains { $0.id == basketball })
        #expect(restartedSpanish.item(id: sharedMediaID) != nil)

        try #require(restarted.switchTargetLanguage(to: "fr", now: started))
        let restoredFrench = feed(restarted)
        #expect(!restarted.receiveFeedTasteSignal(steering(restoredFrench.followScope, topic: basketball), tree: tree, now: started))
        await restoredFrench.refresh(now: started)
        let restoredRequests = await transport.requests
        let nextFrench = try #require(restoredRequests.last)
        #expect(nextFrench.language == "fr")
        #expect(nextFrench.exclude.contains(sharedMediaID))
        #expect(nextFrench.topics.contains { $0.id == basketball && $0.a > 0 })
        #expect(!nextFrench.topics.contains { $0.id == tennis })
        #expect(restoredFrench.item(id: sharedMediaID) == nil)
    }

    @Test func expiredAndClassSteeringNeverReachThePersonalPoolRequest() async throws {
        let store = EngineFixtures.store()
        let tree = try FeedTopicTreeTests.shippedTree()
        let basketball = try #require(tree.id(forSlug: "basketball"))
        let tennis = try #require(tree.id(forSlug: "tennis"))
        let music = try #require(tree.id(forSlug: "music"))
        let fixture = try #require(FeedContractFixtures.data("feed_v2_response.json"))
        let transport = ScopedFixtureFeedTransport(fixture: fixture)
        let model = FeedModel(store: store, sources: transport.sources(tree: tree, now: now), seed: 9)
        model.tasteTree = tree
        await model.refresh(now: now)
        let initialRequests = await transport.requests
        let initial = try #require(initialRequests.last)
        let initialTaste = store.feedTaste

        let personal = model.followScope
        let classroom = store.feedTasteScope(targetLanguageCode: "fr", context: .school(classID: "class-fixture"))
        func steering(_ id: String, scope: FeedTasteScope, topic: Int, at: Date, expiry: Date) -> ScopedFeedTasteSignal {
            ScopedFeedTasteSignal(id: id, scope: scope, contentTargetLanguageCode: "fr", isEligible: true, isQualified: true,
                                  occurredAt: at, expiresAt: expiry,
                                  engagement: .searchResult(topics: [FeedTopicWeight(id: topic, w: 1)]))
        }

        let expiry = now.addingTimeInterval(60)
        let old = steering("yesterday", scope: personal, topic: basketball,
                           at: now.addingTimeInterval(-86_400), expiry: now.addingTimeInterval(-1))
        let classSignal = steering("school-today", scope: classroom, topic: tennis, at: now, expiry: expiry)
        let oldClass = steering("school-yesterday", scope: classroom, topic: tennis,
                                at: now.addingTimeInterval(-86_400), expiry: now.addingTimeInterval(-1))
        #expect(!store.receiveFeedTasteSignal(old, tree: tree, now: now))
        #expect(!store.receiveFeedTasteSignal(classSignal, tree: tree, now: now))
        #expect(!store.receiveFeedTasteSignal(oldClass, tree: tree, now: now))
        #expect(store.feedTaste == initialTaste)
        await model.refresh(now: now)
        let unchangedRequests = await transport.requests
        let unchanged = try #require(unchangedRequests.last)
        #expect(unchangedRequests.count > initialRequests.count)
        #expect(unchanged.language == "fr")
        #expect(unchanged.topics == initial.topics)
        #expect(unchanged.profileTopics == initial.profileTopics)
        #expect(unchanged.follows == initial.follows)
        #expect(unchanged.searchTopics.isEmpty)

        let current = steering("personal-today", scope: personal, topic: music, at: now, expiry: expiry)
        #expect(store.receiveFeedTasteSignal(current, tree: tree, now: now))
        await model.refresh(now: now)
        let updatedRequests = await transport.requests
        let updated = try #require(updatedRequests.last)
        #expect(updatedRequests.count > unchangedRequests.count)
        #expect(updated.topics.contains { $0.id == music && $0.a > 0 })
        #expect(!updated.topics.contains { $0.id == basketball || $0.id == tennis })
        #expect(updated.searchTopics.isEmpty)
    }

    @Test func declaredBroadInterestsCopyOnceAndLoseToTargetSettings() throws {
        let es = TargetLanguageConfig.synthetic("es", capabilities: Set(LanguageReadiness.feedReadyRequirements))
        let de = TargetLanguageConfig.synthetic("de", capabilities: Set(LanguageReadiness.feedReadyRequirements))
        let store = AppStore(persistence: nil, languageRegistry: [.french, es, de], allowsSyntheticLanguages: true)
        let tree = try FeedTopicTreeTests.shippedTree()
        let french = store.feedTasteScope(targetLanguageCode: "fr")
        let parkedFrenchModel = FeedModel(store: store)
        parkedFrenchModel.tasteTree = tree
        #expect(parkedFrenchModel.futureTargetInterestOptions.contains(.sports))
        #expect(!parkedFrenchModel.futureTargetInterestOptions.contains(.politics))
        #expect(parkedFrenchModel.futureTargetInterests.isEmpty)
        parkedFrenchModel.setFutureTargetInterests([.sports, .politics])
        #expect(parkedFrenchModel.futureTargetInterests == [.sports])
        #expect(store.declaredFeedInterestSeed(in: french).isEmpty)
        #expect(store.feedTaste == FeedTaste())
        try #require(store.switchTargetLanguage(to: "es", now: now))
        let spanish = store.feedTasteScope(targetLanguageCode: "es")
        let spanishModel = FeedModel(store: store)
        spanishModel.tasteTree = tree
        #expect(store.feedTaste == FeedTaste())
        #expect(store.declaredFeedInterestSeed(in: spanish) == [.sports])

        let school = store.feedTasteScope(targetLanguageCode: "es", context: .school(classID: "class-fixture"))
        #expect(store.declaredFeedInterestSeed(in: school).isEmpty)
        #expect(store.declaredFeedInterests(in: school).isEmpty)
        store.setDeclaredFeedInterests([.science], in: school, tree: tree)
        #expect(spanishModel.futureTargetInterests == [.sports])
        #expect(parkedFrenchModel.futureTargetInterestOptions.isEmpty)
        parkedFrenchModel.setFutureTargetInterests([.travel])
        #expect(spanishModel.futureTargetInterests == [.sports])

        spanishModel.setFutureTargetInterests([.music])
        #expect(spanishModel.futureTargetInterests == [.music])
        #expect(store.declaredFeedInterestSeed(in: spanish) == [.sports])
        spanishModel.setFutureTargetInterests([])
        #expect(spanishModel.futureTargetInterests.isEmpty)
        #expect(store.declaredFeedInterestSeed(in: spanish) == [.sports])
        try #require(store.switchTargetLanguage(to: "de", now: now))
        let german = store.feedTasteScope(targetLanguageCode: "de")
        #expect(store.declaredFeedInterestSeed(in: german).isEmpty)
        try #require(store.switchTargetLanguage(to: "es", now: now))
        let restoredSpanish = store.feedTasteScope(targetLanguageCode: "es")
        #expect(store.declaredFeedInterestSeed(in: restoredSpanish) == [.sports])
        parkedFrenchModel.setStretch(true)
        #expect(store.declaredFeedInterestSeed(in: restoredSpanish) == [.sports])
        FeedModel(store: store).setStretch(false)
        #expect(store.declaredFeedInterestSeed(in: restoredSpanish).isEmpty)
        try #require(store.switchTargetLanguage(to: "fr", now: now))
        try #require(store.switchTargetLanguage(to: "es", now: now))
        #expect(store.declaredFeedInterestSeed(in: store.feedTasteScope(targetLanguageCode: "es")).isEmpty)
    }

    @Test func reliableSpanishPlaybackRetiresTheCopiedInterest() throws {
        let es = TargetLanguageConfig.synthetic("es", capabilities: Set(LanguageReadiness.feedReadyRequirements))
        let store = AppStore(persistence: nil, languageRegistry: [.french, es], allowsSyntheticLanguages: true)
        let tree = try FeedTopicTreeTests.shippedTree()
        let music = try #require(tree.id(forSlug: "music"))
        let french = store.feedTasteScope(targetLanguageCode: "fr")
        store.setDeclaredFeedInterests([.sports], in: french, tree: tree)
        try #require(store.switchTargetLanguage(to: "es", now: now))

        let model = FeedModel(store: store, seed: 9)
        model.tasteTree = tree
        let spanish = model.followScope
        #expect(store.declaredFeedInterestSeed(in: spanish) == [.sports])
        for index in 0..<4 {
            let id = "es-music-\(index)_"
            var item = FeedItem(id: id, kind: .short, topic: .music, level: .A2, title: id,
                                source: FeedSource(creator: "Spanish music fixture", platform: .youtube, url: nil),
                                video: FeedVideo(videoId: id, durationSeconds: 20, isShort: true, thumbnailUrl: "",
                                                 isTargetLanguageAudio: true, requiresTargetTranscript: false))
            item.topics = [FeedTopicWeight(id: music, w: 1)]
            let start = now.addingTimeInterval(Double(index * 30))
            model.cardDidAppear(item, now: start)
            model.cardDidDisappear(item, watchedSeconds: 20, now: start.addingTimeInterval(20))
            if index == 0 { #expect(store.declaredFeedInterestSeed(in: spanish) == [.sports]) }
        }
        #expect(store.feedTaste.affinity(for: .music) > 0)
        #expect(store.declaredFeedInterestSeed(in: spanish).isEmpty)
        #expect(store.allFeedTastes["fr"] == FeedTaste())
    }

    @Test func aDeviceWipeRemovesPersonalInterestCopies() throws {
        let scratch = ScratchDefaults()
        let es = TargetLanguageConfig.synthetic("es", capabilities: Set(LanguageReadiness.feedReadyRequirements))
        let tree = try FeedTopicTreeTests.shippedTree()
        let store = AppStore(persistence: scratch.defaults, languageRegistry: [.french, es], allowsSyntheticLanguages: true)
        store.beginSession(userId: "wiped-learner")
        let french = store.feedTasteScope(targetLanguageCode: "fr")
        store.setDeclaredFeedInterests([.sports], in: french, tree: tree)
        try #require(store.switchTargetLanguage(to: "es", now: now))
        #expect(store.declaredFeedInterestSeed(in: store.feedTasteScope(targetLanguageCode: "es")) == [.sports])

        store.clearForSignOut()
        let relaunched = AppStore(persistence: scratch.defaults, languageRegistry: [.french, es], allowsSyntheticLanguages: true)
        relaunched.beginSession(userId: "wiped-learner")
        #expect(relaunched.currentTargetLanguage == es)
        #expect(relaunched.declaredFeedInterestSeed(in: relaunched.feedTasteScope(targetLanguageCode: "es")).isEmpty)
    }

    @Test func qualifiedEventKeysAreIndependentAcrossLearnersWithBoundedTimes() throws {
        let store = AppStore(persistence: nil)
        let tree = try FeedTopicTreeTests.shippedTree()
        let music = try #require(tree.id(forSlug: "music"))
        store.beginSession(userId: "fixture-learner-a")
        let first = store.feedTasteScope(targetLanguageCode: "fr")
        func signal(scope: FeedTasteScope, occurredAt: Date, expiresAt: Date) -> ScopedFeedTasteSignal {
            ScopedFeedTasteSignal(id: "music-hashtag-1", scope: scope, contentTargetLanguageCode: "fr",
                                  isEligible: true, isQualified: true, occurredAt: occurredAt, expiresAt: expiresAt,
                                  engagement: .hashtag(topics: [FeedTopicWeight(id: music, w: 1)]))
        }
        let expiry = now.addingTimeInterval(60)
        let future = signal(scope: first, occurredAt: now.addingTimeInterval(1), expiresAt: expiry)
        let tooLong = signal(scope: first, occurredAt: now, expiresAt: now.addingTimeInterval(86_401))
        let nonFinite = signal(scope: first, occurredAt: Date(timeIntervalSinceReferenceDate: .infinity), expiresAt: expiry)
        #expect(!store.receiveFeedTasteSignal(future, tree: tree, now: now))
        #expect(!store.receiveFeedTasteSignal(tooLong, tree: tree, now: now))
        #expect(!store.receiveFeedTasteSignal(nonFinite, tree: tree, now: now))

        let accepted = signal(scope: first, occurredAt: now, expiresAt: expiry)
        #expect(store.receiveFeedTasteSignal(accepted, tree: tree, now: now))
        #expect(!store.receiveFeedTasteSignal(accepted, tree: tree, now: now))
        #expect(store.feedTaste.affinity(for: .music) > 0)
        #expect(store.beginSession(userId: "fixture-learner-b"))
        #expect(store.feedTaste == FeedTaste())

        let second = store.feedTasteScope(targetLanguageCode: "fr")
        let wrongLearner = FeedTasteScope(learnerID: first.learnerID, targetLanguageCode: "fr", context: .personal,
                                         activationID: second.activationID)
        #expect(!store.receiveFeedTasteSignal(signal(scope: wrongLearner, occurredAt: now, expiresAt: expiry),
                                             tree: tree, now: now))
        #expect(store.receiveFeedTasteSignal(signal(scope: second, occurredAt: now, expiresAt: expiry),
                                            tree: tree, now: now))
        #expect(store.feedTaste.affinity(for: .music) > 0)
    }
}

/// The production pool client sees the same synthetic inventory IDs for both targets.
/// The conformance sits in the extension below the actor: declared on the actor itself, the compiler takes
/// `nonisolated` from the `nonisolated protocol` onto the actor and its initializer when another file
/// (`FollowsTests`) is checked first, and Xcode then refuses the actor ("'nonisolated' modifier cannot be applied").
actor ScopedFixtureFeedTransport {
    private let fixture: Data
    private(set) var requests: [FeedV2Request] = []

    init(fixture: Data) {
        self.fixture = fixture
    }

    nonisolated func sources(tree: FeedTopicTree, now: Date) -> FeedSources {
        FeedSources(fetch: PoolFeedService.poolFirst(
            transport: self, circuit: PoolFeedCircuit(), tree: tree, enabled: true, directFallback: false,
            direct: { _ in FeedSourceBatch() }, curated: { FeedSourceBatch(fallbackLanguageCode: $0.language.code) },
            clock: { now }), transcript: { _ in .noCaptions })
    }

    func fetch(_ request: FeedV2Request) async -> PoolFetchResult {
        requests.append(request)
        guard var response = (try? JSONSerialization.jsonObject(with: fixture)) as? [String: Any],
              let items = response["items"] as? [[String: Any]] else { return .failed(.invalidResponse) }
        response["language"] = request.language
        response["requestId"] = request.requestId
        response["items"] = items.map { item in
            var scoped = item
            scoped["language"] = request.language
            return scoped
        }
        guard let data = try? JSONSerialization.data(withJSONObject: response),
              let wire = try? PoolFeedDecoding.response(from: data) else { return .failed(.invalidResponse) }
        return .response(wire)
    }
}

extension ScopedFixtureFeedTransport: PoolFeedTransport {}
