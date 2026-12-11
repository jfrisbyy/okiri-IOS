//
//  PoolFeedTests.swift
//  OkiriTests
//
//  FE-8: the v2 pool client and FeedItem v2. Decoding and mapping of the FE-0
//  fixtures (French and "xx"), the request built from the learner's state, the
//  safe fallback order (pool → direct → curated) and its circuit, the device
//  cache round trip of the new fields, the feed model on pool pages (server
//  windows kept, telemetry, lexical profiles, word taps and captured gaps), the
//  credit lines the cards print, and the entitlement-aware article opening.
//  Fixture text is placeholder; no target-language prose is authored here.
//

import Foundation
import Testing
@testable import Okiri

// MARK: - Stubs

/// A pool transport that answers from a script and records every request.
nonisolated final class StubPoolTransport: PoolFeedTransport, @unchecked Sendable {
    private let lock = NSLock()
    private var script: [PoolFetchResult]
    private(set) var requestsSeen: [FeedV2Request] = []
    /// The answer once the script runs out.
    let fallback: PoolFetchResult

    init(_ script: [PoolFetchResult], fallback: PoolFetchResult = .failed(.network)) {
        self.script = script
        self.fallback = fallback
    }

    var requests: [FeedV2Request] {
        lock.lock(); defer { lock.unlock() }
        return requestsSeen
    }

    func fetch(_ request: FeedV2Request) async -> PoolFetchResult { next(request) }

    private func next(_ request: FeedV2Request) -> PoolFetchResult {
        lock.lock(); defer { lock.unlock() }
        requestsSeen.append(request)
        return script.isEmpty ? fallback : script.removeFirst()
    }
}

private actor DelayedFrenchPoolTransport: PoolFeedTransport {
    let french: FeedV2Response
    let spanish: FeedV2Response
    private var frenchReply: CheckedContinuation<PoolFetchResult, Never>?
    private var start: CheckedContinuation<Void, Never>?

    init(french: FeedV2Response, spanish: FeedV2Response) {
        self.french = french
        self.spanish = spanish
    }

    func fetch(_ request: FeedV2Request) async -> PoolFetchResult {
        guard request.language == "fr" else { return .response(spanish) }
        return await withCheckedContinuation { continuation in
            frenchReply = continuation
            start?.resume()
            start = nil
        }
    }

    func waitForFrenchRequest() async {
        guard frenchReply == nil else { return }
        await withCheckedContinuation { start = $0 }
    }

    func finishFrenchRequest() {
        frenchReply?.resume(returning: .response(french))
        frenchReply = nil
    }
}

/// Counts the fallback paths' calls.
nonisolated final class FallbackLog: @unchecked Sendable {
    private let lock = NSLock()
    private var counts: [String: Int] = [:]
    private var lastPages: [String: Int] = [:]

    func hit(_ path: String, page: Int) {
        lock.lock(); defer { lock.unlock() }
        counts[path, default: 0] += 1
        lastPages[path] = page
    }

    func count(_ path: String) -> Int {
        lock.lock(); defer { lock.unlock() }
        return counts[path] ?? 0
    }

    func lastPage(_ path: String) -> Int? {
        lock.lock(); defer { lock.unlock() }
        return lastPages[path]
    }
}

/// A clock tests move by hand.
nonisolated final class StubClock: @unchecked Sendable {
    private let lock = NSLock()
    private var current: Date
    init(_ start: Date) { current = start }
    var now: Date {
        lock.lock(); defer { lock.unlock() }
        return current
    }
    func advance(_ seconds: Double) {
        lock.lock(); defer { lock.unlock() }
        current = current.addingTimeInterval(seconds)
    }
}

/// A rewrite transport with one canned answer.
nonisolated final class StubRewriteTransport: NewsRewriteTransport, @unchecked Sendable {
    private let lock = NSLock()
    private var calls = 0
    let answer: NewsRewriteResponse?
    init(_ answer: NewsRewriteResponse?) { self.answer = answer }
    var callCount: Int {
        lock.lock(); defer { lock.unlock() }
        return calls
    }
    func rewrite(_ request: NewsRewriteRequest) async -> NewsRewriteResponse? { count() }

    private func count() -> NewsRewriteResponse? {
        lock.lock(); defer { lock.unlock() }
        calls += 1
        return answer
    }
}

// MARK: - Tests

@MainActor
struct PoolFeedTests {
    let now = Date(timeIntervalSince1970: 1_796_000_000)   // December 2026
    let utc = TimeZone(identifier: "UTC")!

    private func tree() throws -> FeedTopicTree { try FeedTopicTreeTests.shippedTree() }

    private func fixture(_ language: TargetLanguageConfig) throws -> FeedV2Response {
        try FeedContractFixtures.decode(FeedV2Response.self, language.code == "xx" ? "feed_v2_response_xx.json" : "feed_v2_response.json")
    }

    private func page(_ language: TargetLanguageConfig) throws -> PoolPage {
        try #require(PoolFeedDecoding.page(try fixture(language), request: nil, language: language, tree: try tree()))
    }

    /// A wire item as JSON, edited, decoded again.
    private func wireItem(_ edit: (inout [String: Any]) -> Void) throws -> FeedV2Item {
        let response = try #require(FeedContractFixtures.json("feed_v2_response.json") as? [String: Any])
        var item = try #require((response["items"] as? [[String: Any]])?.first)
        edit(&item)
        return try JSONDecoder().decode(FeedV2Item.self, from: JSONSerialization.data(withJSONObject: item))
    }

    private func inputs(_ language: TargetLanguageConfig, taste: FeedTaste = FeedTaste()) -> PoolFeedInputs {
        PoolFeedInputs(requestId: "6f1c2a7e-0b4d-4c39-9a51-2e8f7d3b9c10", language: language, nativeLanguageCode: "en",
                       level: .A2, taste: taste, learningLemmaIds: Array(1...30),
                       exclude: ["yt:AAAAAAAAB01", "news:https://x.example/a b", "yt:AAAAAAAAB01"],
                       entitlement: .free, countryCode: "us", seed: 42)
    }

    // MARK: Decoding and mapping

    @Test func theFrenchFixtureMapsOntoFeedItems() throws {
        let page = try page(.french)
        #expect(page.items.map(\.id) == ["yt:AAAAAAAAB01", "yt:AAAAAAAAB02", "yt:AAAAAAAAB03", "yt:AAAAAAAAB04",
                                         "news:fixture-story-0001:fr:A2"])
        #expect(page.info.droppedItems == 1, "the unknown kind is skipped, never the page")
        #expect(page.info.countsBySource["follows"] == 1 && page.info.rankerConfigVersion == 1 && page.info.lexiconVersion == 1)

        let clip = page.items[0]
        #expect(clip.kind == .clip && clip.level == .A2 && clip.levelIsEstimate)
        #expect(clip.video?.clipWindow == ClipWindow(start: 104.5, end: 146.0), "the server's window is kept")
        #expect(clip.topics == [FeedTopicWeight(id: 1203, w: 0.7), FeedTopicWeight(id: 12, w: 0.3)])
        #expect(clip.lex?.forms["tok512"] == 512 && clip.priors?.n == 180)
        #expect(clip.origin?.candidateSource == .follows && clip.origin?.propensity == 0.3)
        #expect(clip.channelId == "UCfixtureChannel00000001" && clip.source.platform == .youtube)
        #expect(clip.publishedAt == ISO8601DateFormatter().date(from: "2026-12-06T12:00:00Z"))
        #expect(clip.contentType == .video && clip.contentType?.label == nil)

        let short = page.items[1]
        #expect(short.kind == .short && short.video?.clipWindow == nil && short.playWindow?.duration == 38)
        #expect(short.isMusic && short.contentType?.label == "Music", "category music: the small Music label")
        #expect(short.priors == nil && short.learnerFriendly)

        let foreign = page.items[2]
        #expect(foreign.lex == nil && foreign.video?.requiresTargetTranscript == true && foreign.video?.clipWindow == nil)
        #expect(foreign.publishedAt == nil)

        let travel = page.items[3]
        #expect(travel.starterBand == .A2 && travel.origin?.candidateSource == .vocab)
        #expect(travel.topics.map(\.id) == [5120, 999999], "unknown ids are kept raw and ignored when read")
    }

    @Test func aSummaryCarriesItsCreditImageAndArticle() throws {
        let news = try #require(try page(.french).items.last)
        #expect(news.kind == .news && news.contentType == .news && !news.isMusic)
        #expect(news.source.creator == "Okiri" && news.source.platform == .okiri, "a summary is never attributed to the outlet")
        #expect(news.source.creatorKey == "outlet:fixture-outlet-1", "spacing and not-interested go by outlet")
        #expect(FeedChromeRules.sourceLine(news.source) == "Okiri")
        let credit = try #require(news.newsCredit)
        #expect(credit.outletName == "Fixture Outlet One" && credit.outletId == "fixture-outlet-1")
        #expect(credit.originalUrl == "https://example.com/fixture-outlet-1/story-0001")
        #expect(news.newsCreditLine(locale: Locale(identifier: "en_US"), timeZone: utc)
                == "Okiri summary · Fixture Outlet One · Dec 7, 2026")
        #expect(news.newsCreditLine(locale: Locale(identifier: "en_GB"), timeZone: utc)
                == "Okiri summary · Fixture Outlet One · 7 Dec 2026")
        #expect(credit.imageCreditLine == "Image: Fixture Outlet One")
        let article = try #require(news.article)
        #expect(article.imageUrl == "https://images.example.com/lead.jpg" && article.imageCredit == "Image: Fixture Outlet One")
        #expect(article.url == credit.originalUrl && article.level == .A2 && !article.isLevelEstimated && !article.isExcerpt)
        #expect(article.creditLine(locale: Locale(identifier: "en_US"), timeZone: utc)
                == "Okiri summary · Fixture Outlet One · Dec 7, 2026")
        #expect(article.category == .sports && article.body.hasPrefix("FIXTURE SUMMARY BODY 0001"))
        #expect(news.followHandles(in: try tree()).first == FeedFollowHandle(kind: .outlet, ref: "fixture-outlet-1", label: "Fixture Outlet One"))
    }

    @Test func aSummaryWithoutADateShowsNone() throws {
        let item = try wireItem { item in
            item["id"] = "news:fixture-story-0002:fr:A2"
            item["kind"] = "news"
            item["video"] = NSNull()
            item["publishedAt"] = NSNull()
            item["news"] = ["storyId": "fixture-story-0002", "summary": "FIXTURE BODY", "summaryLevel": "A2",
                            "sourceOutlet": ["id": "fixture-outlet-2", "name": "Fixture Outlet Two"],
                            "originalUrl": "https://example.com/2", "sourceLanguage": "en", "sourceHeadline": NSNull(),
                            "bucket": "intl", "countryCodes": [] as [String]]
        }
        let card = try #require(PoolFeedDecoding.item(from: item, language: .french, tree: try tree()))
        #expect(card.newsCreditLine() == "Okiri summary · Fixture Outlet Two", "no date, no date shown")
        #expect(card.newsCredit?.imageCreditLine == nil && card.article?.imageCredit == nil)
    }

    @Test func malformedItemsAreDroppedOneByOne() throws {
        let language = TargetLanguageConfig.french
        let tree = try tree()
        let badId = try wireItem { item in
            var video = item["video"] as! [String: Any]
            video["videoId"] = "short"
            item["video"] = video
        }
        #expect(PoolFeedDecoding.item(from: badId, language: language, tree: tree) == nil)
        let outside = try wireItem { item in
            var video = item["video"] as! [String: Any]
            video["clipEnd"] = 9_999.0
            item["video"] = video
        }
        #expect(PoolFeedDecoding.item(from: outside, language: language, tree: tree)?.video?.clipWindow == nil,
                "a window outside the video is ClipFinder's to choose")
        let flagged = try wireItem { item in item["kind"] = "short" }
        #expect(PoolFeedDecoding.item(from: flagged, language: language, tree: tree) == nil, "isShort contradicts the kind")
        let badLex = try wireItem { item in
            var lex = item["lex"] as! [String: Any]
            lex["bands"] = [1, 2, 3, 9]
            item["lex"] = lex
        }
        #expect(PoolFeedDecoding.item(from: badLex, language: language, tree: tree)?.lex == nil)
        let otherLanguage = try wireItem { item in item["language"] = "xx" }
        #expect(PoolFeedDecoding.item(from: otherLanguage, language: language, tree: tree) == nil)
        let insecureNews = try wireItem { item in
            item["kind"] = "news"
            item["video"] = NSNull()
            item["news"] = ["storyId": "s", "summary": "FIXTURE", "summaryLevel": "A2",
                            "sourceOutlet": ["id": "o", "name": "O"], "originalUrl": "http://example.com",
                            "sourceLanguage": "en", "sourceHeadline": NSNull(), "bucket": "intl", "countryCodes": [] as [String]]
        }
        #expect(PoolFeedDecoding.item(from: insecureNews, language: language, tree: tree) == nil)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func aPageIsForItsLanguageAndRequest(_ language: TargetLanguageConfig) throws {
        let response = try fixture(language)
        let other: TargetLanguageConfig = language.code == "xx" ? .french : .synthetic()
        #expect(PoolFeedDecoding.page(response, request: nil, language: other, tree: try tree()) == nil)
        var request = try #require(PoolFeedRequests.request(inputs(language)))
        request.requestId = UUID().uuidString.lowercased()
        #expect(PoolFeedDecoding.page(response, request: request, language: language, tree: try tree()) == nil,
                "an answer to another request is refused")
        request.requestId = response.requestId.uppercased()
        #expect(PoolFeedDecoding.page(response, request: request, language: language, tree: try tree()) != nil)
    }

    @Test func theSyntheticFixtureMapsTooAndCarriesNoFrench() throws {
        let page = try page(.synthetic())
        #expect(page.items.map(\.id) == ["yt:XXXXXXXXX01", "yt:XXXXXXXXX02"] && page.info.droppedItems == 0)
        #expect(page.items[0].isMusic && page.items[0].starterBand == .B1)
        #expect(page.items[1].video?.clipWindow == ClipWindow(start: 300, end: 340))
        #expect(page.items.allSatisfy { $0.origin?.candidateSource == .starter })
        let handles = page.items[0].followHandles(in: try tree())
        #expect(handles.first == FeedFollowHandle(kind: .channel, ref: "UCxxFixtureChannel000001", label: "XX Fixture Channel"))
    }

    // MARK: Request

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theRequestIsBuiltFromTheLearnersState(_ language: TargetLanguageConfig) throws {
        var taste = FeedTaste()
        taste.setHiddenForTest(.news)
        let request = try #require(PoolFeedRequests.request(inputs(language, taste: taste), tree: try tree()))
        #expect(request.v == 2 && request.language == language.code && request.nativeLanguage == "en" && request.level == .A2)
        #expect(request.kinds == [.short, .clip], "a hidden kind is not asked for")
        #expect(request.learningLemmaIds.count == FeedContract.maxLearningLemmas)
        #expect(request.exclude == ["yt:AAAAAAAAB01"], "malformed ids and repeats are not sent")
        #expect(request.news.countryCode == "US" && request.entitlement == "free" && request.limit == Tuning.feedPoolCandidateLimit)
        let json = try #require(try JSONSerialization.jsonObject(with: JSONEncoder().encode(request)) as? [String: Any])
        let backendKeys: Set<String> = ["v", "requestId", "language", "nativeLanguage", "level", "stretch", "kinds", "follows",
                                        "topics", "domainSamples", "blocked", "searchTopics", "profileTopics",
                                        "learningLemmaIds", "news", "starter", "exclude", "limit", "seed", "arms", "entitlement"]
        #expect(Set(json.keys).isSubset(of: backendKeys), "the server refuses unknown fields")
        var noCountry = inputs(language)
        noCountry.countryCode = "USA"
        let bare = try #require(PoolFeedRequests.request(noCountry))
        let news = try #require((try JSONSerialization.jsonObject(with: JSONEncoder().encode(bare)) as? [String: Any])?["news"] as? [String: Any])
        #expect(news["countryCode"] is NSNull, "an unknown country is sent as null, never omitted")
    }

    @Test func nothingToAskMeansNoRequest() {
        var taste = FeedTaste()
        for kind in [FeedKind.short, .clip, .news] { taste.setHiddenForTest(kind) }
        #expect(PoolFeedRequests.request(inputs(.french, taste: taste)) == nil)
        var same = inputs(.french)
        same.nativeLanguageCode = "fr"
        #expect(PoolFeedRequests.request(same) == nil)
    }

    @Test func tasteHintsReplaceTheDomainMappingAndKeepNamesOnTheDevice() throws {
        var withHints = inputs(.french)
        withHints.tasteHints = PoolTasteHints(topics: [FeedNodeAffinity(id: 1203, a: 0.8)], domainSamples: ["sports": 1.4],
                                              blockedTopics: [31], blockedCreators: ["UCfixtureChannel00000009", "Some Name"])
        let request = try #require(PoolFeedRequests.request(withHints))
        #expect(request.topics == [FeedNodeAffinity(id: 1203, a: 0.8)] && request.domainSamples == ["sports": 1])
        #expect(request.blocked == FeedV2Blocked(topics: [31], creators: ["UCfixtureChannel00000009"]))
        #expect(PoolFeedRequests.exclusions(held: ["a", "b"], seen: ["old", "new"]) == ["a", "b", "new", "old"])
        #expect(PoolFeedRequests.seed(from: "abc") == PoolFeedRequests.seed(from: "abc") && PoolFeedRequests.seed(from: "abc") >= 0)
    }

    // MARK: Fallback order

    private func source(_ transport: StubPoolTransport, circuit: PoolFeedCircuit, clock: StubClock, log: FallbackLog,
                        directFallback: Bool = true) throws -> @Sendable (FeedSourceRequest) async -> FeedSourceBatch {
        let curatedCard = FeedItem(id: "news:curated", kind: .news, topic: .news, level: .B1, title: "c",
                                   source: FeedSource(creator: "c", platform: .news, url: nil),
                                   article: NewsArticle(id: "curated", title: "c", summary: "", source: "c", category: nil, region: nil,
                                                        imageUrl: nil, publishedAt: nil, body: "x"))
        return PoolFeedService.poolFirst(
            transport: transport, circuit: circuit, tree: try tree(), enabled: true, directFallback: directFallback,
            direct: { request in
                log.hit("direct", page: request.page)
                var batch = FeedSourceBatch()
                batch.fallbackLanguageCode = request.language.code
                batch.items = [FeedItem(id: "yt:DIRECT00001", kind: .short, topic: .comedy, level: nil, title: "d",
                                        source: FeedSource(creator: "d", platform: .youtube, url: nil),
                                        video: FeedVideo(videoId: "DIRECT00001", durationSeconds: 30, isShort: true, thumbnailUrl: "",
                                                         isTargetLanguageAudio: true, requiresTargetTranscript: false))]
                return batch
            },
            curated: { request in
                log.hit("curated", page: request.page)
                var batch = FeedSourceBatch()
                batch.fallbackLanguageCode = request.language.code
                batch.items = [curatedCard]
                return batch
            },
            clock: { clock.now })
    }

    private func request(_ language: TargetLanguageConfig, page: Int = 0, requestId: String) throws -> FeedSourceRequest {
        var poolInputs = inputs(language)
        poolInputs.requestId = requestId
        poolInputs.exclude = []
        let wire: FeedV2Request = try #require(PoolFeedRequests.request(poolInputs))
        var request = FeedSourceRequest(language: language, page: page)
        request.pool = wire
        return request
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func thePoolAnswersFirst(_ language: TargetLanguageConfig) async throws {
        let response = try fixture(language)
        let transport = StubPoolTransport([.response(response)])
        let log = FallbackLog()
        let fetch = try source(transport, circuit: PoolFeedCircuit(), clock: StubClock(now), log: log)
        let batch = await fetch(try request(language, requestId: response.requestId))
        #expect(batch.pool?.requestId == response.requestId && batch.poolFailure == nil && !batch.isFallback)
        #expect(batch.items.count == (language.code == "xx" ? 2 : 5) && log.count("direct") == 0 && log.count("curated") == 0)
        #expect(batch.chartTokens.isEmpty)
    }

    // MARK: Guest fallback (store phase B)

    /// A guest's source: no session, one retry, the bundled starter set; the direct and curated paths are logged.
    private func guestSource(_ transport: StubPoolTransport, circuit: PoolFeedCircuit, clock: StubClock, log: FallbackLog,
                             signedIn: Bool = false) throws -> @Sendable (FeedSourceRequest) async -> FeedSourceBatch {
        PoolFeedService.poolFirst(
            transport: transport, circuit: circuit, tree: try tree(), enabled: true, directFallback: true,
            guestRetries: 1, hasSession: { signedIn },
            direct: { request in log.hit("direct", page: request.page); return FeedSourceBatch() },
            curated: { request in log.hit("curated", page: request.page); return FeedSourceBatch() },
            guestStarter: { request, failure in
                log.hit("starter", page: request.page)
                return GuestFeedFallback.starterBatch(request, failure: failure)
            },
            clock: { clock.now })
    }

    @Test func aGuestsFeedAsksThePoolAgainBeforeFallingBack() async throws {
        let response = try fixture(.french)
        let transport = StubPoolTransport([.failed(.timedOut), .response(response)])
        let log = FallbackLog()
        let fetch = try guestSource(transport, circuit: PoolFeedCircuit(), clock: StubClock(now), log: log)
        let batch = await fetch(try request(.french, requestId: response.requestId))
        #expect(transport.requests.count == 2 && batch.pool?.requestId == response.requestId && batch.poolFailure == nil)
        #expect(log.count("starter") == 0 && log.count("direct") == 0)
    }

    @Test func aGuestGetsTheStarterSetNeverTheDirectPathAndAShortRest() async throws {
        let response = try fixture(.french)
        let transport = StubPoolTransport([.failed(.network), .failed(.network), .response(response)])
        let log = FallbackLog()
        let clock = StubClock(now)
        let fetch = try guestSource(transport, circuit: PoolFeedCircuit(retryAfter: 300), clock: clock, log: log)

        let first = await fetch(try request(.french, requestId: response.requestId))
        #expect(transport.requests.count == 2, "one retry, then the starter set")
        #expect(first.poolFailure == .network && first.pool == nil && first.videoFailure == .offline,
                "the reason is honest: never the no-key copy")
        #expect(log.count("starter") == 1 && log.count("direct") == 0 && log.count("curated") == 0)

        let resting = await fetch(try request(.french, requestId: response.requestId))
        #expect(resting.poolFailure == .skipped && transport.requests.count == 2 && log.count("starter") == 2)

        clock.advance(Tuning.feedPoolGuestRetryAfterSeconds + 1)
        let later = await fetch(try request(.french, requestId: response.requestId))
        #expect(later.pool != nil && later.poolFailure == nil, "a guest's pool rests for seconds, not minutes")
    }

    @Test func aSignedInLearnerKeepsTheDirectPathAndNoRetry() async throws {
        let transport = StubPoolTransport([.failed(.timedOut)])
        let log = FallbackLog()
        let fetch = try guestSource(transport, circuit: PoolFeedCircuit(), clock: StubClock(now), log: log, signedIn: true)
        let batch = await fetch(try request(.french, requestId: "6f1c2a7e-0b4d-4c39-9a51-2e8f7d3b9c10"))
        #expect(transport.requests.count == 1 && batch.poolFailure == .timedOut)
        #expect(log.count("direct") == 1 && log.count("starter") == 0)
    }

    @Test func theGuestFallbackRetriesOnlyPassingFailuresAndNamesAnHonestReason() {
        #expect(GuestFeedFallback.isTransient(.timedOut) && GuestFeedFallback.isTransient(.network)
                && GuestFeedFallback.isTransient(.http(503)))
        for failure in [PoolFetchFailure.http(400), .http(429), .notConfigured, .invalidResponse, .emptyFirstPage, .skipped, .disabled] {
            #expect(!GuestFeedFallback.isTransient(failure))
        }
        #expect(GuestFeedFallback.mediaFailure(for: .network) == .offline)
        for failure in [PoolFetchFailure.timedOut, .http(500), .invalidResponse, .emptyFirstPage, .skipped] {
            #expect(GuestFeedFallback.mediaFailure(for: failure) == .serviceError)
        }
        var newsOnly = FeedSourceRequest(language: .french, page: 0)
        newsOnly.kinds = [.news]
        #expect(GuestFeedFallback.starterBatch(newsOnly, failure: .network).videoFailure == nil)
        #expect(GuestFeedFallback.starterBatch(FeedSourceRequest(language: .french, page: 0), failure: .timedOut).newsFailure == nil,
                "no sample news in the starter set")
    }

    /// The bundled starter set: with no content at all, a guest's first page is Today and Okiri's own practice
    /// cards, with an honest notice. (This guest has answered nothing, so no concept has a scene or a Say-it line
    /// to offer yet; `sceneAndSayItCardsAreComposedForAGuestToo` covers a guest who has.)
    @Test func aGuestWithNoPoolStillGetsOkirisOwnCards() async throws {
        let store = EngineFixtures.store()
        let transport = StubPoolTransport([], fallback: .failed(.network))
        let sources = FeedSources(
            fetch: try guestSource(transport, circuit: PoolFeedCircuit(), clock: StubClock(now), log: FallbackLog()),
            transcript: { _ in .noCaptions })
        let model = FeedModel(store: store, language: .french, sources: sources, seed: 3)
        await model.load(now: now)
        let kinds = model.items.map(\.kind)
        #expect(kinds.first == .today && kinds.filter { $0 == .today }.count == 1, "kinds: \(kinds.map(\.rawValue))")
        #expect(kinds.contains { $0 == .microLesson || $0 == .quickCheck || $0 == .speakPrompt }, "kinds: \(kinds.map(\.rawValue))")
        #expect(!model.items.contains { $0.kind.isContent })
        #expect(model.fallbackNotice == VideoFeedCopy.title(.offline), "never the no-key notice")
    }

    @Test func poolCountsDescribeRetainedCandidatesAfterExclusion() async throws {
        let response = try fixture(.french)
        let transport = StubPoolTransport([.response(response)])
        let fetch = try source(transport, circuit: PoolFeedCircuit(), clock: StubClock(now), log: FallbackLog())
        var request = try request(.french, requestId: response.requestId)
        request.pool?.exclude = ["yt:AAAAAAAAB01"]
        let batch = await fetch(request)
        #expect(batch.items.map(\.id) == ["yt:AAAAAAAAB02", "yt:AAAAAAAAB03", "yt:AAAAAAAAB04", "news:fixture-story-0001:fr:A2"])
        #expect(batch.pool?.countsBySource == ["interest": 1, "explore": 1, "vocab": 1, "news": 1])
        #expect(batch.pool?.droppedItems == 2)
    }

    /// A guest is shown every card kind (owner, 11 December 2026): scene and Say-it cards are composed with no
    /// account too. The card asks to sign in when its action is tapped (`GuestCardGate`); the feed no longer
    /// leaves the card out.
    @Test func sceneAndSayItCardsAreComposedForAGuestToo() async throws {
        let concepts = ["present-er-verbs", "definite-articles", "negation", "questions"]
        let store = EngineFixtures.store()
        store.foundationContent = EngineFixtures.syntheticContent(for: concepts, itemsEach: 6)
        store.gaps = store.foundationContent(now)
        // Each concept answered once, so the feed has concepts to prove (scenes and Say-it lines are built on them).
        for id in concepts { store.recordConceptAnswer(conceptId: id, correct: true, evidence: [.recognition], now: now) }
        #expect(store.isGuest && FeatureGate.guestAccess(isGuest: store.isGuest, surface: .card).asksToSignIn)
        // Micro lessons and quick checks off (feed settings), so the learning slots show the cards under test.
        var taste = store.feedTaste
        taste.setHiddenForTest(.microLesson)
        taste.setHiddenForTest(.quickCheck)
        store.feedTaste = taste
        let sources = FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                guard request.page < 6 else { return batch }
                batch.items = (0..<Tuning.feedPageSize).map { i in
                    FeedItem(id: "news:guest-\(request.page)-\(i)", kind: .news, topic: .news, level: .A1, title: "t",
                             source: FeedSource(creator: "outlet-\(request.page)-\(i)", platform: .news, url: nil))
                }
                return batch
            },
            transcript: { _ in .noCaptions })
        let model = FeedModel(store: store, language: .french, sources: sources, seed: 21)
        await model.load(now: now)
        for index in 0..<60 { await model.loadMoreIfNeeded(currentIndex: index, now: now) }
        let kinds = model.items.map(\.kind.rawValue)
        #expect(model.items.contains { $0.kind == .talkScene || $0.kind == .textScene }, "kinds: \(kinds)")
        #expect(model.items.contains { $0.sayIt != nil }, "kinds: \(kinds)")
        #expect(model.items.contains { $0.kind.isContent })
        // What the card's action does for this guest: the sign-in call to action, never the call or the reply.
        for card in model.items where card.kind == .talkScene || card.kind == .textScene || card.kind == .speakPrompt {
            #expect(GuestCardGate.signInFeature(for: card, access: .signInPrompt) != nil)
        }
    }

    @Test func aFailedPoolFallsBackAndRestsBeforeAskingAgain() async throws {
        let response = try fixture(.french)
        let transport = StubPoolTransport([.failed(.http(500)), .response(response)])
        let log = FallbackLog()
        let clock = StubClock(now)
        let circuit = PoolFeedCircuit(retryAfter: 300)
        let fetch = try source(transport, circuit: circuit, clock: clock, log: log)

        let first = await fetch(try request(.french, page: 0, requestId: response.requestId))
        #expect(first.poolFailure == .http(500) && first.pool == nil && first.items.map(\.id) == ["yt:DIRECT00001"])
        let second = await fetch(try request(.french, page: 1, requestId: response.requestId))
        #expect(second.poolFailure == .skipped && transport.requests.count == 1, "the circuit is open: the pool is not asked")
        #expect(log.lastPage("direct") == 0, "with no chart tokens the direct path starts its charts again")
        clock.advance(301)
        let third = await fetch(try request(.french, page: 2, requestId: response.requestId))
        #expect(third.pool != nil && transport.requests.count == 2, "after the rest the pool answers again")
    }

    @Test func withoutTheDirectFallbackTheCuratedStandInsAnswer() async throws {
        let transport = StubPoolTransport([.failed(.timedOut)])
        let log = FallbackLog()
        let fetch = try source(transport, circuit: PoolFeedCircuit(), clock: StubClock(now), log: log, directFallback: false)
        let batch = await fetch(try request(.french, requestId: "6f1c2a7e-0b4d-4c39-9a51-2e8f7d3b9c10"))
        #expect(batch.poolFailure == .timedOut && log.count("curated") == 1 && log.count("direct") == 0)
        #expect(batch.items.map(\.id) == ["news:curated"])
    }

    @Test func anEmptyFirstPageMeansThePoolIsNotStockedYet() async throws {
        let empty = try JSONDecoder().decode(FeedV2Response.self, from: Data("""
        {"v":2,"requestId":"6f1c2a7e-0b4d-4c39-9a51-2e8f7d3b9c10","language":"fr","level":"A2","seed":1,
         "rankerConfigVersion":1,"lexiconVersion":null,"countsBySource":{},"items":[],"packs":[]}
        """.utf8))
        let transport = StubPoolTransport([.response(empty), .response(empty)])
        let log = FallbackLog()
        let circuit = PoolFeedCircuit(retryAfter: 300)
        let clock = StubClock(now)
        let scope = PoolFeedScope(languageCode: "fr")
        let fetch = try source(transport, circuit: circuit, clock: clock, log: log)
        let later = await fetch(try request(.french, page: 3, requestId: empty.requestId))
        #expect(later.poolFailure == .emptyFirstPage && circuit.allows(clock.now, scope: scope), "a later page that ran dry keeps the pool on")
        let first = await fetch(try request(.french, page: 0, requestId: empty.requestId))
        #expect(first.poolFailure == .emptyFirstPage && !circuit.allows(clock.now, scope: scope) && log.count("direct") == 2)
        let mismatched = StubPoolTransport([.response(try fixture(.synthetic()))])
        let other = try source(mismatched, circuit: PoolFeedCircuit(), clock: clock, log: log)
        #expect(await other(try request(.french, requestId: empty.requestId)).poolFailure == .invalidResponse)
        let noPool = await other(FeedSourceRequest(language: .french, page: 0))
        #expect(noPool.poolFailure == .disabled && mismatched.requests.count == 1)
    }

    @Test func lateFrenchWithdrawalDoesNotRestTheSpanishPool() async throws {
        let french = try scopedTwinResponse("fr")
        let spanish = try scopedTwinResponse("es")
        let tree = try tree()
        let stableID = try #require(french.items.first?.id)
        let creator = try #require(french.items.first?.channelId)
        let transport = DelayedFrenchPoolTransport(french: french, spanish: spanish)
        let clock = StubClock(now)
        let fetch = PoolFeedService.poolFirst(transport: transport, circuit: PoolFeedCircuit(), tree: tree, enabled: true,
                                              directFallback: true, direct: { _ in FeedSourceBatch() },
                                              curated: { _ in FeedSourceBatch() }, clock: { clock.now })
        var frenchRequest = try request(.french, requestId: french.requestId)
        frenchRequest.pool?.exclude = [stableID]
        frenchRequest.pool?.blocked.creators = [creator]
        let frenchTask = Task { [frenchRequest] in await fetch(frenchRequest) }
        await transport.waitForFrenchRequest()

        let spanishRequest = try request(.synthetic("es"), requestId: spanish.requestId)
        let beforeLateFrench = await fetch(spanishRequest)
        await transport.finishFrenchRequest()
        let lateFrench = await frenchTask.value
        let afterLateFrench = await fetch(spanishRequest)
        #expect(beforeLateFrench.items.map(\.id) == [stableID])
        #expect(beforeLateFrench.items.first?.channelId == creator)
        #expect(lateFrench.items.isEmpty && lateFrench.poolFailure == .emptyFirstPage)
        #expect(afterLateFrench.items == beforeLateFrench.items && afterLateFrench.poolFailure == nil)
    }

    @Test func failuresKeepSeenUnavailableAndBlockedCardsOutOfTheFallback() async throws {
        let wire = try scopedTwinResponse("fr")
        let template = try #require(wire.items.first)
        let card = try #require(PoolFeedDecoding.item(from: template, language: .french, tree: try tree()))
        func sibling(_ id: String, channel: String? = nil, video: FeedVideo? = nil) -> FeedItem {
            var item = FeedItem(id: id, kind: card.kind, topic: card.topic, level: card.level, title: card.title,
                                source: card.source, video: video)
            item.channelId = channel
            return item
        }
        let allowed = sibling("yt:ALLOWVIDEO1", channel: "UCallowed00000000000000a")
        let seen = sibling("yt:SEENVIDEO01", channel: allowed.channelId)
        let unavailable = sibling("yt:OFFVIDEO001", channel: allowed.channelId, video: card.video)
        let unidentified = sibling("yt:NOCHAN00001")
        var taste = FeedTaste()
        taste.markSeen(seen.id)
        taste.markUnplayable(videoId: try #require(card.video?.videoId))
        var request = try request(.french, requestId: wire.requestId)
        request.pool?.blocked.creators = [try #require(card.channelId)]
        request.poolEligibility = PoolFeedEligibility(taste: taste, excludedIds: [])
        let transport = StubPoolTransport([.failed(.network)])
        let fallback = PoolFeedService.poolFirst(transport: transport, circuit: PoolFeedCircuit(), tree: try tree(), enabled: true,
                                                  directFallback: true, direct: { _ in
            FeedSourceBatch(items: [allowed, seen, unavailable, card, unidentified], chartTokens: ["all": "french-token"],
                            fallbackLanguageCode: "fr")
        }, curated: { _ in FeedSourceBatch() })
        let frozen = await fallback(request)
        #expect(frozen.items.map(\.id) == [allowed.id] && frozen.poolFailure == .network)

        let spanish = try self.request(.synthetic("es"), requestId: wire.requestId)
        let wrongLanguage = await fallback(spanish)
        #expect(wrongLanguage.items.isEmpty && wrongLanguage.chartTokens.isEmpty,
                "a French fallback batch cannot answer or advance a Spanish request")
    }

    private func scopedTwinResponse(_ language: String) throws -> FeedV2Response {
        var response = try #require(FeedContractFixtures.json("feed_v2_response.json") as? [String: Any])
        var twin = try #require((response["items"] as? [[String: Any]])?.first)
        twin["language"] = language
        response["language"] = language
        response["items"] = [twin]
        response["countsBySource"] = ["follows": 1]
        return try PoolFeedDecoding.response(from: JSONSerialization.data(withJSONObject: response))
    }

    @Test func theTimeoutRaceGivesUp() async {
        let result = await PoolTimeout.race(seconds: 0.05, timedOut: PoolFetchResult.failed(.timedOut)) {
            try? await Task.sleep(nanoseconds: 2_000_000_000)
            return .failed(.network)
        }
        #expect(result == .failed(.timedOut))
    }

    // MARK: Cache

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theCacheKeepsEveryV2Field(_ language: TargetLanguageConfig) throws {
        let items = try page(language).items
        let snapshot = FeedCacheRules.snapshot(items: items, from: 0, language: language, now: now)
        let restored = FeedCacheRules.items(from: try JSONDecoder().decode(FeedCacheSnapshot.self, from: JSONEncoder().encode(snapshot)),
                                            language: language, now: now)
        #expect(restored == items, "topics, lex, priors, origin, flags, credits and the server window survive a relaunch")
        let old = Data(#"{"savedAt":0,"languageCode":"fr","cards":[{"id":"yt:AAAAAAAAB01","kind":"clip","topic":"sports","title":"t","creator":"c","platform":"youtube","video":{"videoId":"AAAAAAAAB01","durationSeconds":600,"isShort":false,"thumbnailUrl":"","isTargetLanguageAudio":true,"requiresTargetTranscript":false},"v2":{"lex":"broken","channelId":"UCx"}}]}"#.utf8)
        let decoded = try JSONDecoder().decode(FeedCacheSnapshot.self, from: old)
        #expect(decoded.cards.first?.item?.channelId == "UCx" && decoded.cards.first?.item?.lex == nil,
                "a bad v2 field is dropped, the card kept")
    }

    // MARK: The feed model on pool pages

    /// A feed model whose source is the pool (echoing the fixture) with empty fallbacks.
    private func poolModel(_ store: AppStore, _ language: TargetLanguageConfig, transport: EchoPoolTransport,
                           seed: UInt64, transcript: TranscriptResult = .noCaptions) throws -> FeedModel {
        let start = now
        let sources = FeedSources(
            fetch: PoolFeedService.poolFirst(transport: transport, circuit: PoolFeedCircuit(), tree: try tree(), enabled: true,
                                             directFallback: true, direct: { _ in FeedSourceBatch() },
                                             curated: { _ in FeedSourceBatch() }, clock: { start }),
            transcript: { _ in transcript })
        return FeedModel(store: store, language: language, sources: sources, seed: seed)
    }

    @Test func practiceOnlyFeedShowsEmptyInventoryUntilThePoolRecovers() async throws {
        let store = EngineFixtures.store()
        let transport = EchoPoolTransport(fixture: try fixture(.french), emptyRequests: 2)
        let clock = StubClock(now)
        let fetch = PoolFeedService.poolFirst(
            transport: transport, circuit: PoolFeedCircuit(retryAfter: 300), tree: try tree(), enabled: true,
            directFallback: false, direct: { _ in FeedSourceBatch() },
            curated: { FeedSourceBatch(fallbackLanguageCode: $0.language.code) }, clock: { clock.now })
        let model = FeedModel(store: store, sources: FeedSources(fetch: fetch, transcript: { _ in .noCaptions }), seed: 11)

        await model.load(now: now)
        #expect(model.items.contains { $0.kind == .today })
        #expect(model.isExhausted && !model.items.contains { $0.kind.isContent })
        #expect(model.emptyInventoryMessage == "There are no videos or stories available for this feed right now.")
        let requests = transport.requests.count
        await model.refresh(now: now)
        #expect(transport.requests.count == requests, "refresh respects the scoped circuit")
        #expect(model.emptyInventoryMessage == "There are no videos or stories available for this feed right now.")

        clock.advance(301)
        await model.refresh(now: clock.now)
        #expect(model.items.contains { $0.kind.isContent })
        #expect(!model.isExhausted && model.emptyInventoryMessage == nil)
    }

    @Test(arguments: [false, true])
    func emptyFeedDistinguishesSourceFailureFromOffline(_ offline: Bool) async throws {
        let transport = EchoPoolTransport(fixture: try fixture(.french), firstFailure: .timedOut)
        let clock = StubClock(now)
        let fetch = PoolFeedService.poolFirst(
            transport: transport, circuit: PoolFeedCircuit(retryAfter: 300), tree: try tree(), enabled: true,
            directFallback: false, direct: { _ in FeedSourceBatch() },
            curated: { FeedSourceBatch(videoFailure: offline ? .offline : nil, fallbackLanguageCode: $0.language.code) },
            clock: { clock.now })
        let model = FeedModel(store: EngineFixtures.store(),
                              sources: FeedSources(fetch: fetch, transcript: { _ in .noCaptions }), seed: 12)
        await model.load(now: now)
        #expect(model.items.contains { $0.kind == .today })
        #expect(model.isExhausted && !model.items.contains { $0.kind.isContent })
        #expect(model.videoFailure == (offline ? .offline : nil))
        #expect(model.emptyInventoryMessage == (offline ? nil : "Videos and stories are temporarily unavailable. Try again in a moment."))

        clock.advance(301)
        await model.refresh(now: clock.now)
        #expect(model.items.contains { $0.kind.isContent })
        #expect(!model.isExhausted && model.videoFailure == nil && model.emptyInventoryMessage == nil)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theFeedShowsPoolCardsAndKeepsServerWindows(_ language: TargetLanguageConfig) async throws {
        let store = EngineFixtures.store()
        let transport = EchoPoolTransport(fixture: try fixture(language))
        let line = TranscriptSegment(id: "l1", text: "line", start: 0, duration: 3)
        let model = try poolModel(store, language, transport: transport, seed: 11,
                                  transcript: .segments([line], language: .french, origin: .nativeFrench))
        await model.load(now: now)
        let content = model.items.filter { $0.kind.isContent }
        #expect(!content.isEmpty && content.allSatisfy { $0.origin != nil }, "every content card came from the pool")
        #expect(model.lastFetchUsedPool)
        let sent = try #require(transport.requests.first)
        #expect(sent.language == language.code && sent.v == 2)

        // The feed_request event names the pool and its counts, under the request's id.
        let event = try #require(store.telemetry.pendingEvents.first { $0.name == "feed_request" })
        #expect(event.properties["fallback"] == .string("pool"))
        #expect(event.properties["requestId"] == .string(sent.requestId))

        // A server window is kept; subtitles are still fetched.
        let windowed = try #require(content.first { $0.kind == .clip && $0.video?.clipWindow != nil })
        let window = windowed.video?.clipWindow
        await model.prepareClip(for: windowed)
        #expect(model.item(id: windowed.id)?.video?.clipWindow == window, "prepareClip keeps the server's window")
        #expect((model.subtitleSegments(for: windowed) != nil) == language.accepts(.french))

        // FE-10 switched lexical profiles on for the flow controller, with its ranking by f(c) (Appendix G).
        #expect(!model.lexProfiles.isEmpty)
    }

    @Test func lexProfilesFillWhenSwitchedOn() async throws {
        let store = EngineFixtures.store()
        let model = try poolModel(store, .french, transport: EchoPoolTransport(fixture: try fixture(.french)), seed: 12)
        model.fillsLexProfiles = true
        await model.load(now: now)
        #expect(model.lexProfiles["yt:AAAAAAAAB01"]?.lemmaIds == [12, 512, 1877, 9001])
        #expect(model.lexProfiles["yt:AAAAAAAAB03"] == nil, "no profile, no entry: the level stub decides")
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func aTapResolvesItsLemmaAndACapturedGapIsStamped(_ language: TargetLanguageConfig) async throws {
        let gap = EngineFixtures.gap("captured", concept: nil, category: .vocabulary)
        let store = EngineFixtures.store(concepts: [], gaps: [gap])
        let model = try poolModel(store, language, transport: EchoPoolTransport(fixture: try fixture(language)), seed: 13)
        await model.load(now: now)
        let card = try #require(model.items.first { $0.lex != nil })
        let lex = try #require(card.lex)
        let (form, lemma) = try #require(lex.forms.sorted { $0.key < $1.key }.first.map { ($0.key, $0.value) })
        #expect(model.lookedUpWord(form: form.uppercased() + ",", on: card, lex: card.lex, atSeconds: 1, now: now) == lemma)
        #expect(model.capturedWord(.saved(gap), form: form, onItemId: card.id))
        let stamped = try #require(store.gaps.first { $0.id == gap.id })
        #expect(stamped.lemmaId == lemma && stamped.frequencyBand == lex.bands[lex.lemmaIds.firstIndex(of: lemma)!])
        #expect(!model.capturedWord(.saved(gap), form: "not-in-the-map", onItemId: card.id))
        #expect(!model.capturedWord(.rejected, form: form, onItemId: card.id))
    }

    // MARK: FE-1 through the wire

    @Test func theSimulationsV2DoubleRunsThroughTheRealDecoder() throws {
        let source = SimCandidateSource(catalogue: SimWorld.french, mode: .v2Quotas, dayZero: EngineFixtures.now)
        source.setContext(SimRequestContext(day: 5, level: .A2))
        let batch = source.fetch(FeedSourceRequest(language: .french, page: 0))
        let info = try #require(batch.pool, "the page went through FeedV2Response and PoolFeedDecoding")
        #expect(info.droppedItems == 0 && batch.items.count == SimCandidateSource.v2Limit)
        #expect(batch.items.allSatisfy { $0.origin?.candidateSource == source.origin(of: $0.id) })
        #expect(batch.items.filter { $0.kind == .news }.allSatisfy { $0.newsCredit != nil && $0.source.creator == "Okiri" })
    }

    // MARK: Entitlement-aware opening

    private func rewrite(_ originalId: String, language: String = "fr") -> NewsRewriteResponse {
        let json = """
        {"rewrite":{"originalId":"\(originalId)","version":"personal","targetLanguage":"\(language)","nativeLanguage":"en",
          "level":"A2","headline":"PERSONAL HEADLINE","paragraphs":["P ONE","P TWO"],
          "images":[{"url":"https://images.example.com/p.jpg","lead":true,"afterParagraph":null,"credit":"Image: Fixture Outlet One","creditUrl":null,"alt":null,"width":null,"height":null}],
          "credit":{"kind":"okiri_summary","outletName":"Fixture Outlet One","url":"https://example.com/o","sources":[],"shareAlikeNotice":false},
          "notes":[],"targetWordsUsed":[],"publishedAt":null,"generatedAt":"2026-12-08T00:00:00Z"},
         "cached":false,"version":"personal"}
        """
        return try! JSONDecoder().decode(NewsRewriteResponse.self, from: Data(json.utf8))
    }

    private func summaryCard(storyId: String) throws -> FeedItem {
        var card = try #require(try page(.french).items.last)
        let credit = try #require(card.newsCredit)
        card.newsCredit = FeedNewsCredit(storyId: storyId, outletId: credit.outletId, outletName: credit.outletName,
                                         originalUrl: credit.originalUrl, summaryLevel: credit.summaryLevel,
                                         sourceLanguage: credit.sourceLanguage, bucket: credit.bucket, image: credit.image)
        return card
    }

    @Test func onlyAPaidLearnerAsksForAPersonalRewrite() throws {
        let uuid = "3f0e9b2a-1c4d-4e5f-8a6b-7c8d9e0f1a2b"
        let card = try summaryCard(storyId: uuid)
        #expect(NewsRewrites.request(for: card, entitlement: .free, language: .french, nativeLanguageCode: "en",
                                     level: .A2, weakConceptIds: []) == nil)
        let request = try #require(NewsRewrites.request(for: card, entitlement: .paid, language: .french, nativeLanguageCode: "en",
                                                        level: .A2, weakConceptIds: ["passe_compose", "Bad Id"]))
        #expect(request.originalId == uuid && request.entitlement == "paid" && request.tailoring.weakConceptIds == ["passe_compose"])
        #expect(NewsRewrites.request(for: try summaryCard(storyId: "fixture-story-0001"), entitlement: .paid, language: .french,
                                     nativeLanguageCode: "en", level: .A2, weakConceptIds: []) == nil, "the server takes uuids only")

        let article = try #require(NewsRewrites.article(from: rewrite(uuid).rewrite, for: card, language: .french))
        #expect(article.title == "PERSONAL HEADLINE" && article.body == "P ONE\n\nP TWO" && article.summary == "P ONE")
        #expect(article.okiriSummaryOutlet == "Fixture Outlet One" && article.imageCredit == "Image: Fixture Outlet One")
        #expect(article.publishedAt == card.publishedAt, "no source date in the rewrite: the card's, never generatedAt")
        #expect(NewsRewrites.article(from: rewrite("00000000-0000-4000-8000-000000000000").rewrite, for: card, language: .french) == nil)
        #expect(NewsRewrites.article(from: rewrite(uuid, language: "xx").rewrite, for: card, language: .french) == nil)
    }

    @Test func aRewriteBringsItsPhotosSourcesAndKindToTheReader() throws {
        let uuid = "3f0e9b2a-1c4d-4e5f-8a6b-7c8d9e0f1a2b"
        let card = try summaryCard(storyId: uuid)
        let json = """
        {"rewrite":{"originalId":"\(uuid)","version":"level","targetLanguage":"fr","nativeLanguage":null,
          "level":"B1","headline":"H","paragraphs":["P ONE","P TWO","P THREE"],
          "images":[{"url":"https://upload.wikimedia.org/a.jpg","lead":true,"afterParagraph":null,"credit":"Ann Lee","creditUrl":"https://commons.wikimedia.org/a","alt":"A bridge","width":1200,"height":800,"origin":"wikimedia","license":"cc-by-sa-4.0"},
                    {"url":"https://upload.wikimedia.org/b.jpg","lead":false,"afterParagraph":1,"credit":"Bo Kim","creditUrl":null,"alt":null,"width":600,"height":900,"origin":"wikimedia","license":"cc-by-4.0"}],
          "credit":{"kind":"okiri_piece","outletName":"Fixture Outlet One","url":"https://example.com/o",
                    "sources":[{"url":"https://en.wikipedia.org/wiki/Bridge","title":"Bridge","host":"en.wikipedia.org","shareAlike":true}],
                    "shareAlikeNotice":true},
          "notes":[{"code":"simplified_for_level","defaultText":"Simplified"}],"targetWordsUsed":[],"publishedAt":null,"generatedAt":"2026-12-08T00:00:00Z"},
         "cached":true,"version":"level"}
        """
        let reply = try JSONDecoder().decode(NewsRewriteResponse.self, from: Data(json.utf8))
        let article = try #require(NewsRewrites.article(from: reply.rewrite, for: card, language: .french))
        #expect(article.kind == .discover && article.shareAlikeNotice && article.simplifiedForLevel)
        #expect(article.images.count == 2 && article.hasInlineImages)
        #expect(article.leadImage?.creditLine == "Photo: Ann Lee · CC BY-SA 4.0")
        #expect(article.sources.map(\.host) == ["en.wikipedia.org"])
        let plan = ArticleLayout.plan(paragraphs: ArticleLayout.paragraphs(from: article.body), images: article.allImages)
        #expect(plan.inlineImages.first?.afterParagraph == 1)

        let level = try #require(NewsRewrites.levelRequest(for: card, language: .french, nativeLanguageCode: "EN", level: .B2))
        #expect(level.entitlement == "guest" && level.tailoring.level == .B2 && level.originalId == uuid
                && level.tailoring.nativeLanguage == "en")
        #expect(NewsRewrites.levelRequest(for: try summaryCard(storyId: "fixture-story-0001"), language: .french,
                                          nativeLanguageCode: "en", level: .B2) == nil, "the server takes uuids only")
    }

    @Test func theLevelSwitchOpensTheStorysLevelVersion() async throws {
        let store = EngineFixtures.store()
        let transport = StubRewriteTransport(rewrite("3f0e9b2a-1c4d-4e5f-8a6b-7c8d9e0f1a2b"))
        let client = NewsRewriteClient(transport: transport)
        let card = try summaryCard(storyId: "3f0e9b2a-1c4d-4e5f-8a6b-7c8d9e0f1a2b")
        let switched = await client.levelArticle(for: card, level: .A2, store: store, language: .french)
        #expect(switched?.title == "PERSONAL HEADLINE" && transport.callCount == 1)
        let none = NewsRewriteClient(transport: StubRewriteTransport(nil))
        #expect(await none.levelArticle(for: card, level: .A2, store: store, language: .french) == nil)
    }

    @Test func aGuestOpensTheSharedVersionWithoutAsking() async throws {
        let store = EngineFixtures.store()
        let transport = StubRewriteTransport(rewrite("3f0e9b2a-1c4d-4e5f-8a6b-7c8d9e0f1a2b"))
        let client = NewsRewriteClient(transport: transport)
        let card = try summaryCard(storyId: "3f0e9b2a-1c4d-4e5f-8a6b-7c8d9e0f1a2b")
        let opened = await client.readableArticle(for: card, store: store, language: .french, now: now)
        #expect(opened == card.article && transport.callCount == 0)
    }
}

/// Answers every request with the fixture, under the request's own id.
nonisolated final class EchoPoolTransport: PoolFeedTransport, @unchecked Sendable {
    private let lock = NSLock()
    private let fixture: Data
    private let emptyRequests: Int
    private let firstFailure: PoolFetchFailure?
    private var seen: [FeedV2Request] = []

    init(fixture: FeedV2Response, emptyRequests: Int = 0, firstFailure: PoolFetchFailure? = nil) {
        // Re-read the bytes so the request id can be swapped in.
        let name = fixture.language == "xx" ? "feed_v2_response_xx.json" : "feed_v2_response.json"
        self.fixture = FeedContractFixtures.data(name) ?? Data()
        self.emptyRequests = emptyRequests
        self.firstFailure = firstFailure
    }

    var requests: [FeedV2Request] {
        lock.lock(); defer { lock.unlock() }
        return seen
    }

    func fetch(_ request: FeedV2Request) async -> PoolFetchResult { answer(request) }

    private func answer(_ request: FeedV2Request) -> PoolFetchResult {
        lock.lock(); defer { lock.unlock() }
        seen.append(request)
        if seen.count == 1, let firstFailure { return .failed(firstFailure) }
        guard var json = (try? JSONSerialization.jsonObject(with: fixture)) as? [String: Any] else { return .failed(.network) }
        json["requestId"] = request.requestId
        if seen.count <= emptyRequests {
            json["items"] = []
            json["packs"] = []
            json["countsBySource"] = [:]
        }
        guard let data = try? JSONSerialization.data(withJSONObject: json),
              let response = try? PoolFeedDecoding.response(from: data) else { return .failed(.network) }
        return .response(response)
    }
}

extension FeedTaste {
    /// Test helper: hide a kind (what feed settings do).
    mutating func setHiddenForTest(_ kind: FeedKind) { hiddenKinds.insert(kind) }
}
