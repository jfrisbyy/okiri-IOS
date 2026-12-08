//
//  FeedContractTests.swift
//  OkiriTests
//
//  FE-0: the v2 wire contract on the device side. The fixtures are the same
//  bytes the backend tests read (hash-checked against the shared manifest), the
//  Swift wire types decode every one of them in French and in the synthetic
//  language "xx", a request re-encodes to the same JSON, and a response follows
//  the client rules: unknown kinds and fields are skipped, a broken item drops
//  alone, news summaries are Okiri's and name their outlet only structurally.
//  Fixture text is placeholder, never target-language prose.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct FeedContractTests {
    // MARK: - Same bytes on both sides

    @Test func sha256MatchesTheStandardVectors() {
        #expect(FixtureSHA256.hex(Data()) == "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855")
        #expect(FixtureSHA256.hex(Data("abc".utf8)) == "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad")
        let long = Data("abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq".utf8)
        #expect(FixtureSHA256.hex(long) == "248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1")
    }

    @Test func everyFixtureMatchesTheSharedManifest() throws {
        let manifest = try FeedContractFixtures.manifest()
        #expect(manifest.v == FeedContract.version)
        #expect(Set(manifest.files.keys) == Set(FeedContractFixtures.files))
        for name in FeedContractFixtures.files {
            let data = try #require(FeedContractFixtures.data(name), "\(name) must be readable")
            #expect(FixtureSHA256.hex(data) == manifest.files[name],
                    "\(name) drifted from the backend copy: run ios/tools/sync_feed_fixtures.py")
        }
    }

    // MARK: - Requests

    @Test(arguments: ["feed_v2_request.json", "feed_v2_request_xx.json"])
    func aRequestDecodesAndReEncodesToTheSameJSON(_ name: String) throws {
        let request = try FeedContractFixtures.decode(FeedV2Request.self, name)
        #expect(request.v == FeedContract.version)
        #expect(request.language != request.nativeLanguage)
        #expect(request.kinds.allSatisfy { $0.isContent })
        #expect(request.topics.count <= FeedContract.maxRequestTopics)
        #expect(request.learningLemmaIds.count <= FeedContract.maxLearningLemmas)
        let mix = request.news.intl + request.news.country + request.news.interests
        #expect(abs(mix - 1) < 0.011, "the news mix sums to 1")

        let encoded = try JSONEncoder().encode(request)
        let again = try JSONSerialization.jsonObject(with: encoded)
        let original = try #require(FeedContractFixtures.json(name))
        #expect(Self.jsonEqual(again, original), "\(name): the Swift encoding is the wire format, nulls included")
    }

    @Test func theTwoRequestsAreForTwoLanguages() throws {
        let fr = try FeedContractFixtures.decode(FeedV2Request.self, "feed_v2_request.json")
        let xx = try FeedContractFixtures.decode(FeedV2Request.self, "feed_v2_request_xx.json")
        #expect(fr.language == TargetLanguageConfig.french.code)
        #expect(xx.language == TargetLanguageConfig.synthetic().code)
        #expect(xx.news.countryCode == nil && fr.news.countryCode == "US")
        #expect(fr.arms["holdout"] == .bool(false))
    }

    // MARK: - Responses

    @Test func theFrenchResponseDecodesWithTheClientRules() throws {
        let request = try FeedContractFixtures.decode(FeedV2Request.self, "feed_v2_request.json")
        let response = try FeedContractFixtures.decode(FeedV2Response.self, "feed_v2_response.json")
        #expect(response.v == FeedContract.version)
        #expect(response.requestId == request.requestId && response.language == request.language)
        #expect(response.level == request.level && response.seed == request.seed)
        #expect(response.undecodableItemCount == 0)
        #expect(response.items.allSatisfy { $0.language == response.language && $0.v == FeedContract.version })
        #expect(response.countsBySource.values.reduce(0, +) == response.items.count)

        let unknown = response.items.filter { $0.contentKind == nil }
        #expect(unknown.map(\.kind) == ["podcast"], "a future kind decodes and is skipped")
        #expect(response.contentItems.count == response.items.count - 1)
        #expect(Set(response.contentItems.compactMap(\.contentKind)) == [.short, .clip, .news])
        #expect(response.items.allSatisfy { $0.origin.candidateSource != nil })
        #expect(response.items.allSatisfy { $0.origin.propensity >= 0 && $0.origin.propensity <= 1 })
        #expect(response.items.contains { $0.topics.contains { $0.id == 999_999 } }, "an unknown topic id decodes")

        for item in response.contentItems {
            #expect(item.topics.count <= FeedContract.maxTopicsPerItem)
            if !item.topics.isEmpty { #expect(abs(item.topics.map(\.w).reduce(0, +) - 1) < 0.011) }
            if let lex = item.lex { #expect(lex.isWellFormed, "\(item.id): lexical profile") }
            if let video = item.video {
                #expect(item.id == "yt:\(video.videoId)")
                #expect(video.isShort == (item.contentKind == .short))
            }
            #expect(item.feedTopic != nil, "level 1 stays a FeedTopic raw value")
        }
        #expect(response.contentItems.contains { $0.lex == nil }, "an item still being prepared has no profile")
        #expect(response.items.first { $0.id == "yt:AAAAAAAAB01" }?.publishedDate != nil)

        let news = try #require(response.contentItems.first { $0.contentKind == .news }?.news)
        let newsItem = try #require(response.contentItems.first { $0.contentKind == .news })
        #expect(newsItem.source.feedPlatform == .okiri, "a summary is Okiri's")
        #expect(newsItem.source.creator != news.sourceOutlet.name, "never attributed to the outlet")
        #expect(!news.summary.contains(news.sourceOutlet.name), "the label is built by the app, not the text")
        #expect(news.summaryLevel == .A2 && !news.originalUrl.isEmpty && news.bucket == "country")
        #expect(newsItem.id == "news:\(news.storyId):\(newsItem.language):\(news.summaryLevel.rawValue)")

        #expect(response.packs.map(\.kind) == ["word", "scenario"])
        #expect(response.packs.allSatisfy { $0.origin.candidateSource == .packs })
    }

    /// Wave 2: every news item shows the date its SOURCE published it, carried from the
    /// news search through the level version into the wire item's `publishedAt`.
    @Test func aNewsSummaryCreditsTheOutletAndTheSourcesPublicationDate() throws {
        let response = try FeedContractFixtures.decode(FeedV2Response.self, "feed_v2_response.json")
        let item = try #require(response.contentItems.first { $0.contentKind == .news })
        let gb = Locale(identifier: "en_GB"), utc = try #require(TimeZone(identifier: "UTC"))
        #expect(item.publishedAt == "2026-12-07T08:00:00Z")
        #expect(item.newsCreditLine(locale: gb, timeZone: utc) == "Okiri summary · Fixture Outlet One · 7 Dec 2026")
        #expect(PublishedDate.label(item.publishedDate, locale: Locale(identifier: "en_US"), timeZone: utc) == "Dec 7, 2026",
                "locale-aware")

        // A story with no date shows none — never the fetch time in its place.
        var object = try #require(FeedContractFixtures.json("feed_v2_response.json") as? [String: Any])
        var items = try #require(object["items"] as? [[String: Any]])
        let index = try #require(items.firstIndex { ($0["kind"] as? String) == "news" })
        items[index]["publishedAt"] = NSNull()
        object["items"] = items
        let undated = try JSONDecoder().decode(FeedV2Response.self, from: JSONSerialization.data(withJSONObject: object))
        let undatedItem = try #require(undated.contentItems.first { $0.contentKind == .news })
        #expect(undatedItem.publishedDate == nil)
        #expect(undatedItem.newsCreditLine(locale: gb, timeZone: utc) == "Okiri summary · Fixture Outlet One")
        #expect(response.contentItems.first { $0.contentKind == .clip }?.newsCreditLine() == nil, "only news has one")
        #expect(PublishedDate.label(nil) == nil)
        #expect(PublishedDate.creditLine(["Le Monde", nil, " "]) == "Le Monde")
    }

    @Test func theSyntheticResponseDecodes() throws {
        let response = try FeedContractFixtures.decode(FeedV2Response.self, "feed_v2_response_xx.json")
        #expect(response.language == "xx" && response.lexiconVersion == nil)
        #expect(response.items.count == 2 && response.undecodableItemCount == 0)
        #expect(response.items.allSatisfy { $0.origin.candidateSource == .starter && $0.starterBand == .B1 })
        #expect(response.packs.isEmpty)
    }

    @Test func aBrokenItemDropsAloneNotThePage() throws {
        var object = try #require(FeedContractFixtures.json("feed_v2_response.json") as? [String: Any])
        var items = try #require(object["items"] as? [Any])
        items.append(["id": 5, "kind": "clip"])
        object["items"] = items
        let data = try JSONSerialization.data(withJSONObject: object)
        let response = try JSONDecoder().decode(FeedV2Response.self, from: data)
        #expect(response.undecodableItemCount == 1)
        #expect(response.items.count == items.count - 1)
    }

    // MARK: - Events

    @Test func theEventCatalogueCoversTheMeasurementPlan() throws {
        let contract = try FeedContractFixtures.eventsContract()
        #expect(contract.v == FeedContract.version)
        #expect(contract.common.properties.required["targetLanguage"] == "language", "every event names its language")
        for name in ["feed_request", "feed_card_view", "feed_card_exit", "feed_card_action", "word_tap",
                     "learning_card_view", "learning_card_answer", "learning_card_skip", "pack_answer", "news_open",
                     "follow", "unfollow", "profile_ask_shown", "profile_ask_answered", "profile_ask_skipped",
                     "search_submit", "feed_reset", "level_up"] {
            #expect(contract.catalog[name] != nil, "\(name)")
        }
        #expect(contract.catalog["search_submit"]?.forbidden?.contains("query") == true, "search text never leaves")
        #expect(contract.catalog["feed_card_view"]?.status == nil, "the impression stays the live v1 event")
    }

    @Test func everyExampleEventNamesACataloguedEventAndItsLanguage() throws {
        let contract = try FeedContractFixtures.eventsContract()
        let root = try #require(FeedContractFixtures.json("events_v2.json") as? [String: Any])
        let batch = try #require((root["batch"] as? [String: Any])?["events"] as? [[String: Any]])
        var languages = Set<String>()
        for event in batch {
            let name = try #require(event["name"] as? String)
            #expect(contract.catalog[name] != nil, "\(name) is catalogued")
            let properties = try #require(event["properties"] as? [String: Any])
            let language = try #require(properties["targetLanguage"] as? String, "\(name) names its language")
            languages.insert(language)
            for field in contract.common.fields.required { #expect(event[field] != nil, "\(name).\(field)") }
        }
        #expect(languages == ["fr", "xx"])
    }

    // MARK: - JSON comparison

    /// Structural JSON equality: objects by key, arrays in order, numbers by value.
    static func jsonEqual(_ a: Any, _ b: Any) -> Bool {
        if let x = a as? [String: Any], let y = b as? [String: Any] {
            return Set(x.keys) == Set(y.keys) && x.allSatisfy { key, value in y[key].map { jsonEqual(value, $0) } ?? false }
        }
        if let x = a as? [Any], let y = b as? [Any] {
            return x.count == y.count && zip(x, y).allSatisfy { jsonEqual($0, $1) }
        }
        if a is NSNull || b is NSNull { return a is NSNull && b is NSNull }
        if let x = a as? String, let y = b as? String { return x == y }
        if a is String || b is String { return false }
        if let x = number(a), let y = number(b) { return x == y }
        return false
    }

    /// A JSON number or boolean as a Double (Foundation bridges them differently per platform).
    private static func number(_ v: Any) -> Double? {
        if let n = v as? NSNumber { return n.doubleValue }
        if let b = v as? Bool { return b ? 1 : 0 }
        if let i = v as? Int { return Double(i) }
        if let d = v as? Double { return d }
        return nil
    }
}
