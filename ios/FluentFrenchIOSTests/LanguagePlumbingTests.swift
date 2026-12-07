//
//  LanguagePlumbingTests.swift
//  FluentFrenchIOSTests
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
@testable import FluentFrenchIOS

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
}
