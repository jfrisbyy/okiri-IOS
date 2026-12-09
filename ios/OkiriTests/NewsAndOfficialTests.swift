//
//  NewsAndOfficialTests.swift
//  OkiriTests
//
//  FE-14 on the device and task #35:
//   • NewsAPI is retired: `NewsService` makes no call, the feed's direct path carries
//     no invented stories in a configured build, and Read's news comes from the pool;
//   • the news mix: emphasis, country, the learned drift (within ±feedNewsMixDrift,
//     summing to 1), every pool request carrying it, per language;
//   • the acceptance "a mix of 0.2 / 0.6 / 0.2 gets about 60% country news": the
//     request carries the mix the server splits its news quota by (backend test);
//   • official Okiri accounts: decoded from the wire with the account as creator and
//     the "By Okiri" badge, followed as an outlet, their own taste key, cached across
//     a relaunch, and capped by `OfficialShare` in the composer's candidates.
//  French and the synthetic "xx" throughout. No target-language text.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct NewsAndOfficialTests {
    private let now = EngineFixtures.now

    private func summary(_ id: String, bucket: String, outlet: String = "example.com") -> FeedItem {
        var item = FeedItem(id: "news:\(id):fr:A2", kind: .news, topic: .news, level: .A2, title: "t-\(id)",
                            source: FeedSource(creator: "Okiri", platform: .okiri, url: nil))
        item.newsCredit = FeedNewsCredit(storyId: id, outletId: outlet, outletName: "Outlet", originalUrl: "https://\(outlet)/a",
                                         summaryLevel: .A2, sourceLanguage: "en", bucket: bucket)
        return item
    }

    private func official(_ id: String, account: String = "sports") -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        var item = FeedItem(id: "yt:\(videoId)", kind: .short, topic: .sports, level: .A2, title: "t-\(id)",
                            source: FeedSource(creator: "Okiri Sports", platform: .youtube, url: nil,
                                               groupKey: "official:\(account).okiri.app"),
                            video: FeedVideo(videoId: videoId, durationSeconds: 30, isShort: true, thumbnailUrl: "",
                                             isTargetLanguageAudio: true, requiresTargetTranscript: false))
        item.official = FeedOfficialCredit(account: account, name: "Okiri Sports", followRef: "\(account).okiri.app")
        return item
    }

    private func video(_ id: String) -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        return FeedItem(id: "yt:\(videoId)", kind: .short, topic: .sports, level: .A2, title: "t-\(id)",
                        source: FeedSource(creator: "c-\(id)", platform: .youtube, url: nil),
                        video: FeedVideo(videoId: videoId, durationSeconds: 30, isShort: true, thumbnailUrl: "",
                                         isTargetLanguageAudio: true, requiresTargetTranscript: false))
    }

    // MARK: - NewsAPI retired

    @Test func newsServiceMakesNoCallAndTheFeedCarriesNoInventedStoriesWhenConfigured() async {
        #expect(!NewsService.hasKey)
        let result = await NewsService.fetch(category: .sports)
        #expect(result.failure == .notConfigured && !result.articles.isEmpty, "samples, with the reason")
        // Tests run without a backend, so the samples may stand in; a configured build never uses them.
        #expect(NewsService.feedMayUseSamples == !ProxyClient.isAvailable)
        let search = await NewsService.search("zzzz-none")
        #expect(search == .noResults)
    }

    // MARK: - The news mix

    @Test func theMixFollowsEmphasisAndSumsToOne() {
        var prefs = NewsPreferences()
        #expect(abs(prefs.statedMix.intl - Tuning.feedNewsMixDefault.intl) < 1e-9)
        #expect(prefs.isDefault)
        prefs.setEmphasis(.less, for: .intl)
        prefs.setEmphasis(.more, for: .country)
        prefs.setEmphasis(.less, for: .interests)
        let mix = prefs.statedMix
        #expect(abs(mix.intl + mix.country + mix.interests - 1) < 1e-9)
        // About the plan's 0.2 / 0.6 / 0.2 learner.
        #expect(abs(mix.country - 0.6) < 0.05 && abs(mix.intl - 0.2) < 0.05 && abs(mix.interests - 0.2) < 0.06)
        prefs.setEmphasis(.normal, for: .intl)
        #expect(prefs.emphasis[NewsMixBucket.intl.rawValue] == nil, "normal is stored as nothing")
    }

    @Test func learnedDriftStaysWithinTheBandAndPersistentAvoidanceLowersABucket() {
        var prefs = NewsPreferences()
        let stated = prefs.statedMix
        for _ in 0..<200 {
            prefs.record(.skippedFast, bucket: .country)
            prefs.record(.read(fraction: 1), bucket: .intl)
            prefs.record(.liked, bucket: .interests)
        }
        let learned = prefs.effectiveMix
        #expect(abs(learned.intl + learned.country + learned.interests - 1) < 1e-9)
        #expect(learned.country < stated.country - 0.05, "avoided: lower")
        for bucket in NewsMixBucket.allCases {
            #expect(abs(learned[bucket] - stated[bucket]) <= Tuning.feedNewsMixDrift + 1e-6, "\(bucket)")
            #expect(learned[bucket] >= 0)
        }
        // A short read and a word lookup say nothing.
        var quiet = NewsPreferences()
        let shortRead = quiet.record(.read(fraction: 0.1), bucket: .intl)
        let lookup = quiet.record(.lookedUpWord, bucket: .intl)
        #expect(!shortRead && !lookup)
        #expect(quiet.effectiveMix == quiet.statedMix)
    }

    @Test func theCountryIsTheLearnersChoiceElseTheDeviceRegion() {
        var prefs = NewsPreferences()
        #expect(prefs.country(deviceRegion: "fr") == "FR")
        #expect(prefs.country(deviceRegion: "419") == nil, "not a two-letter region")
        prefs.countryOverride = "ke"
        #expect(prefs.country(deviceRegion: "FR") == "KE")
        let wire = prefs.wire(deviceRegion: "FR", outlets: ["example.com"])
        #expect(wire.countryCode == "KE" && wire.outlets == ["example.com"])
        #expect(abs(wire.intl + wire.country + wire.interests - 1) < 1e-9)
    }

    @Test func everyPoolRequestCarriesTheLanguagesMixAndOnlyThatLanguages() throws {
        for language in TargetLanguageConfig.testRuns {
            let store = EngineFixtures.store()
            store.newsPreferences.update(language: language.code) {
                $0.setEmphasis(.more, for: .country)
                $0.countryOverride = "SN"
            }
            let inputs = store.poolFeedInputs(language: language, requestId: UUID().uuidString.lowercased(), held: [])
            let request = try #require(PoolFeedRequests.request(inputs))
            let expected = store.newsPreferences.preferences(language: language.code).effectiveMix
            #expect(abs(request.news.country - expected.country) < 1e-9, "\(language.code)")
            #expect(request.news.countryCode == "SN")
            let other = language.code == "fr" ? "xx" : "fr"
            #expect(store.newsPreferences.preferences(language: other).isDefault, "one language never leaks into another")
            // Without preferences the request keeps FE-8's defaults.
            var plain = inputs
            plain.newsPrefs = nil
            let defaultRequest = try #require(PoolFeedRequests.request(plain))
            #expect(defaultRequest.news.intl == Tuning.feedPoolNewsIntl)
        }
    }

    @Test func aSignalOnANewsCardTeachesItsBucketThroughTheFeedModel() async {
        for language in TargetLanguageConfig.testRuns {
            let store = EngineFixtures.store(selecting: language)
            let story = summary("s1", bucket: "country")
            let sources = FeedSources(fetch: { request in
                var batch = FeedSourceBatch()
                batch.items = request.page == 0 ? [story] : []
                return batch
            }, transcript: { _ in .noCaptions })
            let model = FeedModel(store: store, language: language, sources: sources, seed: 3)
            await model.load(now: now)
            model.record(.skippedFast, for: story, now: now)
            let prefs = store.newsPreferences.preferences(language: language.code)
            #expect((prefs.engagement[NewsMixBucket.country.rawValue] ?? 0) < 0, "\(language.code)")
            // A video card leaves the mix alone.
            model.record(.skippedFast, for: video("v1"), now: now)
            #expect(store.newsPreferences.preferences(language: language.code).engagement.count == 1)
        }
    }

    @Test func preferencesPersistAndResetWithTheRecord() throws {
        let suite = "news-prefs-\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let a = NewsPreferenceStore(defaults: defaults)
        a.update(language: "xx") { $0.setEmphasis(.less, for: .intl) }
        let b = NewsPreferenceStore(defaults: defaults)
        #expect(b.preferences(language: "xx").emphasis(for: .intl) == .less)
        #expect(b.preferences(language: "fr").isDefault)
        b.reset()
        #expect(NewsPreferenceStore(defaults: defaults).preferences(language: "xx").isDefault)
    }

    // MARK: - Read from the pool

    @Test func readAsksThePoolForNewsOnlyAndShowsOkiriSummaries() async throws {
        for (language, name) in [(TargetLanguageConfig.french, "feed_v2_response.json"),
                                 (TargetLanguageConfig.synthetic(), "feed_v2_response_xx.json")] {
            let fixture = try FeedContractFixtures.decode(FeedV2Response.self, name)
            let transport = EchoPoolTransport(fixture: fixture)
            let store = EngineFixtures.store()
            var inputs = store.poolFeedInputs(language: language, requestId: UUID().uuidString.lowercased(),
                                              held: ["yt:held0000001"])
            inputs.starter = true
            let result = await PoolNewsService.fetch(inputs: inputs, category: .all, transport: transport, enabled: true)
            let sent = try #require(transport.requests.first)
            #expect(sent.kinds == [.news] && sent.exclude.isEmpty && !sent.starter, "\(language.code)")
            let fixtureHasNews = fixture.items.contains { $0.kind == "news" }
            if !fixtureHasNews {
                // The pool answered with no news at all: the samples stand in, with the reason.
                #expect(result.failure == .serviceError, "\(language.code)")
            } else if case .live(let stories) = result {
                #expect(!stories.isEmpty)
                #expect(stories.allSatisfy { $0.okiriSummaryOutlet != nil && ($0.url ?? "").hasPrefix("https://") })
                let hit = PoolNewsService.search(String(stories[0].title.prefix(3)), in: stories, unavailable: .serviceError)
                if case .results(let found) = hit { #expect(found.contains(stories[0])) } else { Issue.record("search missed") }
            } else {
                Issue.record("expected live pool news for \(language.code)")
            }
            // A failure falls back to the samples with the reason; no stories at all is not "nothing found".
            let failed = await PoolNewsService.fetch(inputs: inputs, category: .all,
                                                     transport: StubPoolTransport([.failed(.network)]), enabled: true)
            #expect(failed.failure == .offline)
            let off = await PoolNewsService.fetch(inputs: inputs, category: .all, transport: transport, enabled: false)
            #expect(off.failure == .notConfigured)
            #expect(PoolNewsService.search("x", in: [], unavailable: .offline) == .failed(.offline))
        }
    }

    // MARK: - Official accounts

    @Test func anOfficialItemDecodesWithTheAccountAsCreatorAndTheBadge() throws {
        for (language, name) in [(TargetLanguageConfig.french, "feed_v2_response.json"),
                                 (TargetLanguageConfig.synthetic(), "feed_v2_response_xx.json")] {
            let data = try #require(FeedContractFixtures.data(name))
            var json = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
            var items = try #require(json["items"] as? [[String: Any]])
            let index = try #require(items.firstIndex { ($0["kind"] as? String) == "short" || ($0["kind"] as? String) == "clip" })
            items[index]["official"] = ["account": "sports", "name": "Okiri Sports", "followRef": "sports.okiri.app"]
            items[index]["origin"] = ["source": "official", "score": 1.0, "propensity": 0.04]
            var source = try #require(items[index]["source"] as? [String: Any])
            source["creator"] = "Okiri Sports"
            items[index]["source"] = source
            // A second item claims an account with a ref outside okiri.app: not official.
            let other = try #require(items.indices.first { $0 != index && (items[$0]["kind"] as? String) != "news" && (items[$0]["kind"] as? String) != "podcast" })
            items[other]["official"] = ["account": "news", "name": "Okiri News", "followRef": "example.com"]
            json["items"] = items
            let response = try PoolFeedDecoding.response(from: JSONSerialization.data(withJSONObject: json))
            let page = try #require(PoolFeedDecoding.page(response, request: nil, language: language))
            let id = try #require(items[index]["id"] as? String)
            let card = try #require(page.items.first { $0.id == id })
            #expect(card.official == FeedOfficialCredit(account: "sports", name: "Okiri Sports", followRef: "sports.okiri.app"))
            #expect(card.source.creator == "Okiri Sports" && card.origin?.candidateSource == .official, "\(language.code)")
            #expect(card.source.creatorKey == "official:sports.okiri.app")
            #expect(card.followHandles().first == FeedFollowHandle(kind: .outlet, ref: "sports.okiri.app", label: "Okiri Sports"))
            #expect(card.followHandles().allSatisfy { $0.kind != .channel }, "an account is never followed as its YouTube channel")
            let otherId = try #require(items[other]["id"] as? String)
            #expect(page.items.first { $0.id == otherId }?.official == nil)
            // Its own taste key, on the card and on the wire.
            let tree = try FeedTopicTreeTests.shippedTree()
            #expect(TasteItemFeatures(item: card, tree: tree).creatorKey == "sports.okiri.app")
            let wire = try #require(response.items.first { $0.id == id })
            #expect(TasteItemFeatures(wire: wire, tree: tree)?.creatorKey == "sports.okiri.app")
            // The badge survives a relaunch (the cache).
            var restored = card
            restored.official = nil
            CachedFeedV2(item: card)?.apply(to: &restored)
            #expect(restored.official == card.official)
            let encoded = try JSONEncoder().encode(CachedFeedV2(item: card))
            #expect(try JSONDecoder().decode(CachedFeedV2.self, from: encoded).official == card.official)
        }
    }

    @Test func followingAnAccountMatchesItsCards() {
        var list = FollowList()
        let card = official("o1")
        #expect(!list.follows(card, tree: .bundled))
        #expect(list.follow(card.official!.handle, at: now) == .followed, "a valid outlet ref for FE-22")
        #expect(list.follows(card, tree: .bundled))
        #expect(list.followedCreatorHandle(of: card)?.ref == "sports.okiri.app")
        #expect(!list.follows(official("o2", account: "news"), tree: .bundled), "one account, not all of Okiri")
    }

    @Test func theShareCapKeepsOfficialCardsAMinority() {
        let others = (0..<40).map { video("v\($0)") }
        let pool = (0..<6).map { official("p\($0)") } + others
        // Nothing shown yet: one per compose.
        let first = OfficialShare.candidates(pool, shown: [], follows: FollowList())
        #expect(first.filter { $0.official != nil }.count == Tuning.feedOfficialMaxPerCompose)
        #expect(first.filter { $0.official == nil }.count == others.count, "every other card stays")
        // A recent window already at the cap: none.
        let window = Tuning.feedOfficialShareWindow
        let capped = Int((Tuning.feedOfficialShareMax * Double(window)).rounded(.down))
        let shown = (0..<capped).map { official("s\($0)") } + (0..<(window - capped)).map { video("w\($0)") }
        #expect(OfficialShare.room(shown: shown, followsAnOfficialAccount: false) == 0)
        #expect(OfficialShare.candidates(pool, shown: shown, follows: FollowList()).allSatisfy { $0.official == nil })
        // Following an account raises the cap and puts its cards first.
        var list = FollowList()
        list.follow(FeedFollowHandle(kind: .outlet, ref: "news.okiri.app", label: "Okiri News"), at: now)
        #expect(OfficialShare.room(shown: shown, followsAnOfficialAccount: true) > 0)
        let mixed = [official("a1", account: "sports"), official("a2", account: "news")] + others
        let chosen = OfficialShare.candidates(mixed, shown: shown, follows: list).filter { $0.official != nil }
        #expect(chosen.first?.official?.account == "news")
        // A pool with no official card is passed through untouched.
        #expect(OfficialShare.candidates(others, shown: [], follows: FollowList()) == others)
    }

    @Test func theFeedNeverShowsMoreThanTheCapOverASession() async {
        for language in TargetLanguageConfig.testRuns {
            let store = EngineFixtures.store()
            let officials = (0..<30).map { official("q\($0)") }
            let others = (0..<120).map { video("r\($0)-\(language.code)") }
            let sources = FeedSources(fetch: { request in
                var batch = FeedSourceBatch()
                batch.items = request.page == 0 ? officials + others : []
                return batch
            }, transcript: { _ in .noCaptions })
            let model = FeedModel(store: store, language: language, sources: sources, seed: 5)
            await model.load(now: now)
            let content = model.items.filter { $0.kind.isContent }
            let shown = content.filter { $0.official != nil }.count
            let window = max(1, Tuning.feedOfficialShareWindow)
            let bound = Int((Tuning.feedOfficialShareMax * Double(window)).rounded(.down)) * max(1, Int(ceil(Double(content.count) / Double(window))))
            #expect(shown <= max(bound, Tuning.feedOfficialMaxPerCompose), "\(language.code): \(shown) of \(content.count)")
        }
    }
}
