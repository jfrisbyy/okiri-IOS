//
//  SmartSearchTests.swift
//  OkiriTests
//
//  Smart search (docs/smart-search.md): the intent classifier, one merged and
//  ranked results page with a Best match that does not jump, the three sources'
//  wire conversions, the on-device Library and lesson rows, the web page reader's
//  extraction, signed-out requests, the on-device history (clearable, topics
//  expire), and FE-16: a search raises its topic in For you, opened rows outweigh
//  shown ones, and no query text ever reaches an event.
//
//  Every query and title here is a synthetic token ("zorp", "Topic A"), not
//  learner-facing target-language text.
//

import Foundation
import Testing
@testable import Okiri

// MARK: - Fixtures

private enum SS {
    static let now = Date(timeIntervalSince1970: 1_800_000_000)

    static func context(saved: Set<String> = [], known: Set<String> = []) -> SmartSearchIntentContext {
        SmartSearchIntentContext(
            targetLanguageName: "Zedish",
            concepts: [SmartSearchConceptName(id: "c.subj", name: "Present subjunctive"),
                       SmartSearchConceptName(id: "c.past", name: "Compound past tense"),
                       SmartSearchConceptName(id: "c.neg", name: "Negation with two parts")],
            savedKeys: saved, knownTargetWords: known)
    }

    static func row(_ id: String, _ kind: SmartSearchKind, title: String, rank: Int = 0, thumb: String? = nil,
                    target: SmartSearchTarget? = nil, topics: [FeedTopicWeight] = [], fallback: FeedTopic? = nil) -> SmartSearchResult {
        SmartSearchResult(id: id, kind: kind, title: title, detail: "", thumbnailUrl: thumb,
                          target: target ?? .web(url: "https://\(id).example/p", site: "\(id).example"),
                          sourceRank: rank, topics: topics, fallbackTopic: fallback)
    }

    static func video(_ videoId: String, title: String, rank: Int = 0, fallback: FeedTopic? = nil) -> SmartSearchResult {
        let v = SmartSearchVideo(videoId: videoId, title: title, channel: "Channel", thumbnailUrl: "https://img/\(videoId)",
                                 durationSeconds: 90)
        return SmartSearchResult(id: "video:\(videoId)", kind: .video, title: title, detail: "", thumbnailUrl: v.thumbnailUrl,
                                 target: .video(v), sourceRank: rank, fallbackTopic: fallback)
    }

    static func tree() throws -> FeedTopicTree { try FeedTopicTreeTests.shippedTree() }

    static func defaults() -> UserDefaults {
        let name = "SmartSearchTests.\(UUID().uuidString)"
        let d = UserDefaults(suiteName: name)!
        d.removePersistentDomain(forName: name)
        return d
    }
}

// MARK: - Intent classifier

struct SmartSearchIntentTests {
    @Test func howDoYouSayIsATranslationOfTheEnglishPhrase() {
        let c = SS.context()
        #expect(SmartSearchIntentClassifier.classify("how do you say good morning", context: c) == .translation(english: "good morning"))
        #expect(SmartSearchIntentClassifier.classify("How do you say \"Thank you\" in Zedish?", context: c)
                == .translation(english: "Thank you"))
        #expect(SmartSearchIntentClassifier.classify("good night in zedish", context: c) == .translation(english: "good night"))
        #expect(SmartSearchIntentClassifier.classify("say hello in Zedish", context: c) == .translation(english: "hello"))
        #expect(SmartSearchIntentClassifier.classify("translate see you soon", context: c) == .translation(english: "see you soon"))
    }

    @Test func sayWithoutTheLanguageIsNotATranslation() {
        #expect(SmartSearchIntentClassifier.classify("say anything", context: SS.context()) == .topic)
        #expect(SmartSearchIntentClassifier.classify("how do you say", context: SS.context()) == .topic)
    }

    @Test func meaningQuestionsAndKnownOrAccentedWordsAreMeaningLookups() {
        let c = SS.context(known: ["zorp"])
        #expect(SmartSearchIntentClassifier.classify("what does blat mean", context: c) == .meaning(term: "blat"))
        #expect(SmartSearchIntentClassifier.classify("meaning of blat quix", context: c) == .meaning(term: "blat quix"))
        #expect(SmartSearchIntentClassifier.classify("Zorp", context: c) == .meaning(term: "Zorp"))
        #expect(SmartSearchIntentClassifier.classify("xé blat", context: c) == .meaning(term: "xé blat"))
    }

    @Test func aLongQueryWithAccentsIsATopicNotAWordLookup() {
        #expect(SmartSearchIntentClassifier.classify("xé one two three four five", context: SS.context()) == .topic)
    }

    @Test func grammarConceptsMatchByName() {
        let c = SS.context()
        #expect(SmartSearchIntentClassifier.classify("present subjunctive", context: c) == .concept(id: "c.subj"))
        #expect(SmartSearchIntentClassifier.classify("when to use the subjunctive", context: c) == .concept(id: "c.subj"))
        #expect(SmartSearchIntentClassifier.classify("compound past", context: c) == .concept(id: "c.past"))
        #expect(SmartSearchIntentClassifier.classify("negation grammar", context: c) == .concept(id: "c.neg"))
    }

    @Test func topicQueriesStayTopics() {
        let c = SS.context()
        #expect(SmartSearchIntentClassifier.classify("chicken recipes", context: c) == .topic)
        #expect(SmartSearchIntentClassifier.classify("basketball highlights", context: c) == .topic)
        // One shared word in a long topic query is not a concept.
        #expect(SmartSearchIntentClassifier.classify("present ideas for my brother birthday", context: c) == .topic)
    }

    @Test func somethingSavedIsALibraryMatchBeforeAMeaningLookup() {
        let c = SS.context(saved: ["zorp"], known: ["zorp"])
        #expect(SmartSearchIntentClassifier.classify("  ZORP ", context: c) == .library)
    }

    @Test func aTranslationQuestionWinsOverConceptWords() {
        #expect(SmartSearchIntentClassifier.classify("how do you say present tense", context: SS.context())
                == .translation(english: "present tense"))
    }

    @Test func telemetryNamesAreFixedTokensNeverTheQuery() {
        let intents: [SmartSearchIntent] = [.translation(english: "secret words"), .meaning(term: "secret"),
                                            .concept(id: "c.secret"), .library, .topic]
        for intent in intents { #expect(!intent.telemetryName.contains("secret")) }
        #expect(Set(intents.map(\.telemetryName)) == ["translation", "meaning", "concept", "library", "topic"])
    }
}

// MARK: - Ranking and merging

struct SmartSearchRankingTests {
    @Test func catalogueRanksCanonicalTagsThenExactSourcesAndKeepsDistinctIdentities() {
        let tag = SmartSearchCatalogueHit(kind: .tag, title: "Topic", target: .topic(id: 1104), follow: nil)
        let video = SmartSearchCatalogueHit(kind: .video, title: "Le Phare", target: .video(id: "aaaaaaaaaaa"), follow: nil)
        let publisher = SmartSearchCatalogueHit(kind: .source, title: "Le Phare",
                                                target: .source(kind: "news", id: "le-phare.example"), follow: nil)
        let series = SmartSearchCatalogueHit(kind: .source, title: "Le Phare",
                                             target: .source(kind: "story", id: "stories.okiri.app"), follow: nil)
        let result = SmartSearchRanking.catalogue([video, publisher, series, publisher, tag], query: "LE PHARE")
        #expect(result == [tag, publisher, series, video])
    }

    @Test func textMatchFoldsCaseAndAccentsAndRewardsTheWholePhrase() {
        let full = SmartSearchRanking.textMatch(title: "Topic Alpha: the guide", query: "topic alpha")
        let partial = SmartSearchRanking.textMatch(title: "Topic beta", query: "topic alpha")
        let none = SmartSearchRanking.textMatch(title: "Unrelated", query: "topic alpha")
        #expect(full > partial && partial > none)
        #expect(none == 0)
        #expect(SmartSearchRanking.textMatch(title: "TÓPIC ÁLPHA", query: "topic alpha") > partial)
    }

    @Test func mergeKeepsOneCopyOfTheSameVideoOrPage() {
        let pool = SS.video("v1", title: "Topic alpha", rank: 0)
        let liveCopy = SS.video("v1", title: "Topic alpha", rank: 5)
        let web = SS.row("w1", .web, title: "Topic alpha page", target: .web(url: "https://www.site.example/a/", site: "site.example"))
        let news = SS.row("n1", .news, title: "Topic alpha page",
                          target: .original(id: "n1", url: "https://site.example/a#top", outlet: "Site"))
        let merged = SmartSearchRanking.merge([[pool], [liveCopy], [web, news]], query: "topic alpha", intent: .topic)
        #expect(merged.filter { $0.kind == .video }.count == 1)
        #expect(merged.first { $0.kind == .video }?.sourceRank == 0, "the better-ranked copy is kept")
        #expect(merged.filter { $0.kind == .web || $0.kind == .news }.count == 1, "one page, whichever source sent it")
    }

    @Test func theIntentDecidesWhichKindLeads() {
        let video = SS.video("v1", title: "Present subjunctive", rank: 0)
        let lesson = SS.row("l1", .lesson, title: "Present subjunctive", target: .lesson(conceptId: "c.subj"))
        let topic = SmartSearchRanking.merge([[video], [lesson]], query: "present subjunctive", intent: .topic)
        let concept = SmartSearchRanking.merge([[video], [lesson]], query: "present subjunctive", intent: .concept(id: "c.subj"))
        #expect(topic.first?.kind == .video)
        #expect(concept.first?.kind == .lesson)
    }

    @Test func aSourcesOwnOrderIsKeptWhenTitlesMatchEqually() {
        let rows = (0..<5).map { SS.video("v\($0)", title: "Topic alpha \($0)", rank: $0) }
        let merged = SmartSearchRanking.merge([rows.reversed()], query: "topic alpha", intent: .topic)
        #expect(merged.map(\.id) == rows.map(\.id))
    }

    @Test func mergeIsDeterministicWhateverOrderSourcesArriveIn() {
        let a = [SS.video("v1", title: "Topic alpha", rank: 0), SS.video("v2", title: "Other", rank: 1)]
        let b = [SS.row("w1", .web, title: "Topic alpha guide", rank: 0), SS.row("w2", .web, title: "Topic", rank: 1)]
        let c = [SS.row("l1", .library, title: "topic alpha", target: .libraryWord(word: "topic alpha"))]
        let one = SmartSearchRanking.merge([a, b, c], query: "topic alpha", intent: .topic).map(\.id)
        let two = SmartSearchRanking.merge([c, b, a], query: "topic alpha", intent: .topic).map(\.id)
        #expect(one == two)
    }

    @Test func bestMatchIsTheTopContentRowWithAPicture() {
        let lesson = SS.row("l1", .lesson, title: "Topic alpha", target: .lesson(conceptId: "c"))
        let bare = SS.row("w1", .web, title: "Topic alpha")
        let pictured = SS.video("v1", title: "Topic alpha")
        #expect(SmartSearchRanking.bestMatch([lesson, bare, pictured])?.id == "video:v1")
        #expect(SmartSearchRanking.bestMatch([lesson, bare])?.id == "w1")
        #expect(SmartSearchRanking.bestMatch([lesson]) == nil, "no hero on a page of lessons")
    }

    @Test func theBestMatchDoesNotJumpWhenWebRowsArriveLater() {
        var page = SmartSearchPage(query: "topic alpha", intent: .topic)
        page.receive([SS.row("l1", .library, title: "topic alpha", target: .libraryWord(word: "topic alpha"))], from: "0-device")
        #expect(page.bestMatch == nil)
        page.receive([SS.video("v1", title: "Topic alpha clip")], from: "1-videos")
        page.lockBestMatch()
        #expect(page.bestMatch?.id == "video:v1")
        let strongerWeb = SS.row("w1", .web, title: "Topic alpha", rank: 0, thumb: "https://img/w1")
        page.receive([strongerWeb], from: "3-web")
        #expect(page.bestMatch?.id == "video:v1", "the hero stays")
        #expect(page.rows.contains { $0.id == "w1" }, "the web row joins the list")
        #expect(!page.rows.contains { $0.id == "video:v1" }, "the hero is not listed twice")
    }

    @Test func aPageWithNoHeroYetTakesTheFirstContentRowThatArrives() {
        var page = SmartSearchPage(query: "topic alpha", intent: .topic)
        page.receive([], from: "1-videos")
        page.lockBestMatch()
        #expect(page.bestMatch == nil)
        page.receive([SS.row("w1", .web, title: "Topic alpha")], from: "3-web")
        #expect(page.bestMatch?.id == "w1")
    }

    @Test func theFilterNarrowsTheListToOneKind() {
        var page = SmartSearchPage(query: "topic", intent: .topic)
        page.receive([SS.video("v1", title: "Topic"), SS.video("v2", title: "Topic two", rank: 1)], from: "1-videos")
        page.receive([SS.row("w1", .web, title: "Topic"), SS.row("n1", .news, title: "Topic news",
                                                                     target: .original(id: "n1", url: nil, outlet: nil))], from: "3-web")
        page.lockBestMatch()
        #expect(page.filterKinds == [.video, .web, .news])
        page.filter = .video
        #expect(page.rows.map(\.kind) == [.video, .video], "with a filter on, the hero joins its kind's list")
        page.filter = .news
        #expect(page.rows.map(\.id) == ["n1"])
        page.filter = nil
        #expect(page.rows.count == 3)
        #expect(page.shown.count == 4)
    }
}

// MARK: - Sources' wire conversions

struct SmartSearchWireTests {
    @Test func videoItemsBecomeVideoRowsInTheFunctionsOrder() throws {
        let json = """
        {"query":"q","items":[
          {"id":"yt:a1","kind":"short","topic":"sports","title":"Clip A","level":"A2","source":{"creator":"Chan"},
           "video":{"videoId":"a1","durationSeconds":40,"isShort":true,"thumbnailUrl":"https://t/a1"}},
          {"id":"yt:b2","kind":"clip","topic":"nope","title":"Clip B","source":{"creator":"Chan"},
           "video":{"videoId":"b2","durationSeconds":125,"clipStart":30,"isShort":false}},
          {"id":"yt:c3","kind":"clip","title":"","video":{"videoId":"c3"}}
        ],"live":{"status":"cache"}}
        """
        let rows = try JSONDecoder().decode(SmartSearchVideoWire.self, from: Data(json.utf8)).rows()
        #expect(rows.map(\.id) == ["video:a1", "video:b2"], "an untitled item is dropped")
        #expect(rows[0].detail == "Chan · Short · A2")
        #expect(rows[0].fallbackTopic == .sports)
        #expect(rows[1].fallbackTopic == nil)
        #expect(rows[1].thumbnailUrl == "https://img.youtube.com/vi/b2/mqdefault.jpg")
        #expect(rows[1].detail == "Chan · 2:05")
        #expect(rows.map(\.sourceRank) == [0, 1])
    }

    @Test func webResultsBecomeRowsAndTheAnswerNeedsSources() throws {
        let json = """
        {"query":"q","language":"zz","level":"A2","cached":false,
         "results":[{"title":"Page A","site":"a.example","url":"https://www.a.example/x","date":"2026-12-01","imageUrl":"https://i/a"},
                    {"title":"","site":"b.example","url":"https://b.example/y","date":null,"imageUrl":null},
                    {"title":"No HTTPS","site":"c.example","url":"http://c.example"},
                    {"title":"Bad","site":"c","url":"javascript:alert(1)","date":null,"imageUrl":null}],
         "answer":{"label":"AI","text":"Short answer.","level":"A2","sources":[{"title":"Page A","site":"a.example","url":"https://www.a.example/x"}]}}
        """
        let wire = try JSONDecoder().decode(SmartSearchWebWire.self, from: Data(json.utf8))
        let rows = wire.rows()
        #expect(rows.count == 2)
        #expect(rows[0].kind == .web && rows[0].thumbnailUrl == "https://i/a")
        #expect(rows[1].title == "b.example", "an untitled page is titled by its site")
        #expect(wire.aiAnswer?.sources.count == 1)
        #expect(wire.aiAnswer?.level == .A2)

        let noSources = """
        {"results":[],"answer":{"label":"AI","text":"Unsourced.","level":"A2","sources":[]}}
        """
        #expect(try JSONDecoder().decode(SmartSearchWebWire.self, from: Data(noSources.utf8)).aiAnswer == nil,
                "an AI answer is never shown without sources")
        let insecure = json.replacingOccurrences(of: "https://www.a.example", with: "http://www.a.example")
        #expect(try JSONDecoder().decode(SmartSearchWebWire.self, from: Data(insecure.utf8)).aiAnswer == nil)
    }

    @Test func originalsBecomeNewsAndPostsWithTheirTopicNodes() throws {
        let json = """
        {"items":[
          {"id":"0b7a6a52-0000-4000-8000-000000000001","kind":"news","language":"en","headline":"Story A","excerpt":null,
           "lead":{"url":"https://i/1"},"topics":[],"topicIds":[1203,12],"countries":[],"genre":null,"outletId":"o.example",
           "outletName":"Outlet","url":"https://o.example/a","publishedAt":"2026-12-01T08:00:00Z","hasFullText":true},
          {"id":"0b7a6a52-0000-4000-8000-000000000002","kind":"story","language":"en","headline":"Story B","lead":null,
           "topicIds":[],"outletName":null,"url":null,"publishedAt":null,"hasFullText":false}
        ]}
        """
        let rows = try JSONDecoder().decode(SmartSearchOriginalsWire.self, from: Data(json.utf8)).rows()
        #expect(rows.map(\.kind) == [.news, .post])
        #expect(rows[0].topics == [FeedTopicWeight(id: 1203, w: 0.5), FeedTopicWeight(id: 12, w: 0.5)])
        #expect(rows[0].detail.hasPrefix("Outlet"))
        #expect(rows[1].detail == "Okiri")
    }

    @Test func queryWordsNameTopicNodesForTheNewsSearch() throws {
        let tree = try SS.tree()
        #expect(SmartSearchTopicMatch.nodes(for: "basketball", in: tree).first == 1203)
        #expect(SmartSearchTopicMatch.nodes(for: "the", in: tree).isEmpty)
    }
}

// MARK: - On-device rows

@MainActor
struct SmartSearchLocalTests {
    @Test func libraryRowsMatchTheWordOrItsMeaningExactWordFirst() {
        var saved = EngineFixtures.gap("zorp", concept: nil, sourceType: .reading)
        saved.frenchWord = "zorp"
        saved.englishTranslation = "a widget"
        var longer = EngineFixtures.gap("zorp2", concept: nil, sourceType: .reading)
        longer.frenchWord = "zorp blat"
        longer.englishTranslation = "two widgets"
        var unmet = EngineFixtures.gap("zorp3", concept: nil, sourceType: .foundation)
        unmet.frenchWord = "zorp"
        let rows = SmartSearchLocal.library(query: "zorp", cards: [longer, unmet, saved], clips: [])
        #expect(rows.first?.title == "zorp")
        #expect(rows.allSatisfy { $0.kind == .library })
        #expect(rows.count == 2, "seeded curriculum nobody has met is not in the Library")
        #expect(SmartSearchLocal.library(query: "widget", cards: [saved], clips: []).count == 1)
    }

    @Test func lessonRowsPutTheNamedConceptFirst() {
        let concepts = [
            LibraryConcept(id: "c.a", name: "Topic negation", summary: "s", category: .grammar, level: .A2, status: .learning,
                           mastery: 0.4, passedFullLesson: false, metCards: 2),
            LibraryConcept(id: "c.b", name: "Negation with two parts", summary: "s", category: .grammar, level: .A1,
                           status: .notStarted, mastery: 0, passedFullLesson: false, metCards: 0),
        ]
        let rows = SmartSearchLocal.lessons(query: "negation", concepts: concepts, intent: .concept(id: "c.b"))
        #expect(rows.first?.id == "lesson:c.b")
        #expect(rows.first?.detail == "A1 · Not started")
    }
}

// MARK: - Web page reader

struct WebPageExtractorTests {
    static let para = String(repeating: "Lorem ipsum dolor sit amet, words for the reader to read here. ", count: 3)

    @Test func anArticleIsReadWithoutNavigationScriptsOrFooters() {
        let html = """
        <html><head><title>Fallback</title><meta property="og:title" content="Page &amp; Title">
        <meta property="og:site_name" content="Site Name"><meta property="og:image" content="https://img/x.jpg">
        <script>var x = "<p>not this</p>";</script><style>p{}</style></head>
        <body><nav><p>\(Self.para) MENU</p></nav><header><p>\(Self.para) HEADER</p></header>
        <article><h1>Page &amp; Title</h1><h2>Section&nbsp;one</h2><p>\(Self.para)</p><p>Too short.</p>
        <p>\(Self.para) second &#233;&#x00E8; &rsquo;</p><!-- <p>\(Self.para) COMMENT</p> --></article>
        <footer><p>\(Self.para) FOOTER</p></footer></body></html>
        """
        guard case .readable(let page) = WebPageExtractor.extract(html: html, minChars: 200) else {
            Issue.record("expected a readable page")
            return
        }
        #expect(page.title == "Page & Title")
        #expect(page.siteName == "Site Name")
        #expect(page.imageUrl == "https://img/x.jpg")
        let lines = page.body.components(separatedBy: "\n\n")
        #expect(lines.first == "## Section one", "the title is not repeated as a heading")
        #expect(lines.count == 3)
        #expect(lines.last?.hasSuffix("second \u{00E9}\u{00E8} \u{2019}") == true)
        for word in ["MENU", "HEADER", "FOOTER", "COMMENT", "not this", "Too short"] { #expect(!page.body.contains(word)) }
    }

    @Test func tooLittleTextIsBlockedAndOpensInTheBrowser() {
        let html = "<html><body><div id=app></div><p>Subscribe to read.</p></body></html>"
        #expect(WebPageExtractor.extract(html: html) == .blocked)
    }

    @Test func theReaderTakesAtMostItsCap() {
        let html = "<body>" + String(repeating: "<p>\(Self.para)</p>", count: 200) + "</body>"
        guard case .readable(let page) = WebPageExtractor.extract(html: html, maxChars: 1_000) else {
            Issue.record("expected a readable page")
            return
        }
        #expect(page.body.count <= 1_000)
    }

    @Test func pagesAreDecodedWithTheirCharset() {
        let latin = Data([0x63, 0x61, 0x66, 0xE9])   // "caf" + é in Latin-1
        #expect(WebPageExtractor.decode(latin, contentType: "text/html; charset=ISO-8859-1") == "caf\u{00E9}")
        #expect(WebPageExtractor.decode(Data("caf\u{00E9}".utf8), contentType: "text/html") == "caf\u{00E9}")
    }
}

// MARK: - Requests (signed out)

struct SmartSearchRequestTests {
    @Test func aSignedOutRequestCarriesTheProjectKeyAndTheInstallIdButNoUser() throws {
        let request = try #require(SmartSearchRequests.post(
            function: "web-search",
            body: SmartSearchRequests.webBody(query: "topic", languageCode: "zz", level: .A2, answer: true, webConsent: true),
            anonKey: "anon-key", sessionToken: nil, installId: "inst-1", timeout: 5))
        #expect(request.value(forHTTPHeaderField: "apikey") == "anon-key")
        #expect(request.value(forHTTPHeaderField: "Authorization") == "Bearer anon-key")
        #expect(request.value(forHTTPHeaderField: SmartSearchRequests.installHeader) == "inst-1")
        #expect(request.url?.path.hasSuffix("/functions/v1/web-search") == true)
        let body = try #require(request.httpBody.flatMap { try JSONSerialization.jsonObject(with: $0) as? [String: Any] })
        #expect(Set(body.keys) == ["q", "language", "level", "answer", "webConsent"])
        #expect(body["webConsent"] as? Bool == true)
        #expect(body["level"] as? String == "A2")
    }

    @Test func aSignedInRequestUsesTheSession() throws {
        let request = try #require(SmartSearchRequests.post(function: "search", body: ["q": "x"], anonKey: "anon-key",
                                                            sessionToken: "session", installId: "inst-1", timeout: 5))
        #expect(request.value(forHTTPHeaderField: "Authorization") == "Bearer session")
    }

    @Test func webFailuresReadAsALimitOrAServiceProblem() {
        #expect(SmartSearchRequests.webFailure(status: 429) == .limit)
        #expect(SmartSearchRequests.webFailure(status: 502) == .service)
        #expect(SmartSearchRequests.webFailure(status: 503, data: Data(#"{"error":"budget"}"#.utf8)) == .limit)
        #expect(SmartSearchRequests.webFailure(status: 503, data: Data(#"{"error":"limiter_unavailable"}"#.utf8)) == .service)
        #expect(SmartSearchRequests.webFailure(status: 503, data: Data(#"{"error":"no_key"}"#.utf8)) == .notConfigured)
    }
}

// MARK: - History (FE-16, privacy)

struct SearchHistoryTests {
    @Test func aRepeatMovesToTheTopAndTheListIsCapped() {
        var h = SearchHistory()
        for i in 0..<(Tuning.searchHistoryCap + 5) { h.record(query: "q\(i)", languageCode: "zz", now: SS.now) }
        #expect(h.entries.count == Tuning.searchHistoryCap)
        h.record(query: "  Q10 ", languageCode: "zz", now: SS.now)
        #expect(h.entries.first?.query == "Q10")
        #expect(h.entries.filter { SmartSearchText.fold($0.query) == "q10" }.count == 1)
    }

    @Test func recentSearchesAreKeptPerTargetLanguage() {
        var h = SearchHistory()
        h.record(query: "one", languageCode: "zz", now: SS.now)
        h.record(query: "two", languageCode: "yy", now: SS.now)
        #expect(h.recent(languageCode: "zz").map(\.query) == ["one"])
    }

    @Test func searchTopicsExpireAfterTheirDays() {
        var h = SearchHistory()
        h.addTopics([1203], now: SS.now)
        #expect(h.activeTopicIds(now: SS.now.addingTimeInterval(86_400)) == [1203])
        #expect(h.activeTopicIds(now: SS.now.addingTimeInterval((Tuning.feedSearchTopicDays + 0.1) * 86_400)).isEmpty)
    }

    @Test func searchTopicsAreCappedNewestFirst() {
        var h = SearchHistory()
        for i in 1...(Tuning.feedSearchTopicsMax + 5) { h.addTopics([i], now: SS.now.addingTimeInterval(Double(i))) }
        let active = h.activeTopicIds(now: SS.now.addingTimeInterval(100))
        #expect(active.count == Tuning.feedSearchTopicsMax)
        #expect(active.first == Tuning.feedSearchTopicsMax + 5)
    }

    @Test func clearingHistoryClearsSearchTopics() {
        var h = SearchHistory()
        h.record(query: "one", languageCode: "zz", now: SS.now)
        h.addTopics([12], now: SS.now)
        h.clear()
        #expect(h.entries.isEmpty)
        #expect(h.activeTopicIds(now: SS.now).isEmpty)
    }

    @Test func theStoreRoundTripsAndANilStoreKeepsNothing() {
        let store = SearchHistoryStore(defaults: SS.defaults())
        store.update { $0.record(query: "one", languageCode: "zz", now: SS.now); $0.addTopics([12], now: SS.now) }
        #expect(store.load().entries.map(\.query) == ["one"])
        #expect(store.activeTopicIds(now: SS.now).isEmpty)
        let none = SearchHistoryStore(defaults: nil)
        none.update { $0.record(query: "one", languageCode: "zz", now: SS.now) }
        #expect(none.load().entries.isEmpty)
    }

    @Test func personalPartitionsSeparateGuestAccountAndTarget() {
        let defaults = SS.defaults()
        let store = SearchHistoryStore(defaults: defaults)
        let personal = SearchHistoryScope(accountID: "synthetic-user", languageCode: "fr")
        let guest = SearchHistoryScope(accountID: nil, languageCode: "fr")
        let otherTarget = SearchHistoryScope(accountID: "synthetic-user", languageCode: "es")
        let otherAccount = SearchHistoryScope(accountID: "other-user", languageCode: "fr")
        store.update { $0.record(query: "old unowned query", languageCode: "fr", now: SS.now) }
        store.scoped(to: personal).update {
            $0.record(query: "reviewed alias", languageCode: "fr", now: SS.now)
            $0.addTopics([1104], now: SS.now)
        }
        let reopened = SearchHistoryStore(defaults: defaults)
        #expect(reopened.scoped(to: personal).load().entries.map(\.query) == ["reviewed alias"])
        #expect(reopened.activeTopicIds(for: personal, now: SS.now) == [1104])
        for scope in [guest, otherTarget, otherAccount] {
            #expect(reopened.scoped(to: scope).load().entries.isEmpty)
            #expect(reopened.activeTopicIds(for: scope, now: SS.now).isEmpty)
        }
    }

    @Test func recentExactTagsKeepAccentDistinctions() {
        var history = SearchHistory()
        history.record(query: "#éCOUTE", languageCode: "fr", now: SS.now)
        history.record(query: "#ecoute", languageCode: "fr", now: SS.now)
        history.record(query: "#e\u{301}coute", languageCode: "fr", now: SS.now)
        #expect(history.recent(languageCode: "fr").count == 2)
    }
}

// MARK: - Search as a taste signal (FE-16)

struct SearchTasteTests {
    @Test func openedRowsOutweighMerelyShownOnes() throws {
        let tree = try SS.tree()
        let shown = [SS.video("a", title: "A", fallback: .music), SS.video("b", title: "B", fallback: .comedy),
                     SS.row("n", .news, title: "N", target: .original(id: "n", url: nil, outlet: nil),
                            topics: [FeedTopicWeight(id: 1203, w: 1)])]
        let opened = [shown[2]]
        let fromOpened = SearchTaste.topics(opened: opened, shown: shown, tree: tree)
        #expect(fromOpened.map(\.id) == [1203], "only what was opened counts once something was")
        let fromShown = SearchTaste.topics(opened: [], shown: shown, tree: tree)
        #expect(fromShown.count == 3)
        #expect(fromShown.first?.id == tree.level1Node(for: .music), "the first shown row leads")
        #expect(abs(fromShown.reduce(0) { $0 + $1.w } - 1) < 1e-9)
    }

    @Test func applyingASearchRaisesTheTopicLongTermAndItsDomain() throws {
        let tree = try SS.tree()
        var taste = FeedTaste()
        let before = taste.nodeValue(1203, now: SS.now)
        SearchTaste.apply([FeedTopicWeight(id: 1203, w: 1)], to: &taste, tree: tree, now: SS.now)
        #expect(taste.nodeValue(1203, now: SS.now) > before)
        #expect(taste.nodeValue(12, now: SS.now) > 0, "the parent rule")
        #expect(taste.affinity(for: .sports) > 0, "the level-1 view moves too")
        #expect(taste.nodeValue(1201, now: SS.now) == 0, "siblings never")
    }

    @Test func theEventCarriesIdsOnlyNeverTheQuery() {
        let record = SearchTaste.event(intent: .translation(english: "secret phrase"), resultCount: 7,
                                       topics: [FeedTopicWeight(id: 1203, w: 1)])
        #expect(record.name == .searchSubmit)
        #expect(Set(record.properties.keys) == ["intent", "resultCount", "topicIds"])
        #expect(!String(describing: record.properties).contains("secret"))
    }
}

// MARK: - The screen's model (stub sources)

private struct StubSources: SmartSearchSources {
    var videoRows: [SmartSearchResult] = []
    var web: SmartSearchWebOutcome = .results([], answer: nil)
    var newsRows: [SmartSearchResult] = []

    func videos(query: String, languageCode: String, installId: String) async -> [SmartSearchResult] { videoRows }
    func web(query: String, languageCode: String, level: CEFRLevel, answer: Bool, webConsent: Bool, installId: String) async -> SmartSearchWebOutcome { web }
    func originals(topicIds: [Int]) async -> [SmartSearchResult] { newsRows }
}

private actor DelayedSearchSources: SmartSearchSources {
    private var videoCalls: [String: CheckedContinuation<[SmartSearchResult], Never>] = [:]

    func videos(query: String, languageCode: String, installId: String) async -> [SmartSearchResult] {
        await withCheckedContinuation { videoCalls["\(languageCode):\(query)"] = $0 }
    }

    func web(query: String, languageCode: String, level: CEFRLevel, answer: Bool, webConsent: Bool,
             installId: String) async -> SmartSearchWebOutcome { .results([], answer: nil) }

    func originals(topicIds: [Int]) async -> [SmartSearchResult] { [] }

    func waitForVideo(_ key: String) async -> Bool {
        // Counted, and each pass hops through the main actor that drives the model, so a loaded
        // full run slows the loop instead of exhausting it.
        for _ in 0..<2000 {
            if videoCalls[key] != nil { return true }
            await MainActor.run {}
            try? await Task.sleep(for: .milliseconds(5))
        }
        return false
    }

    func releaseVideo(_ key: String, row: SmartSearchResult) {
        videoCalls.removeValue(forKey: key)?.resume(returning: [row])
    }
}

private actor CatalogueSourcesSpy: SmartSearchSources, SmartSearchTypedSources {
    private let cases: [String: SmartSearchCatalogueResponse]
    private var classBState = "Class B class-only catalogue"
    private var pauseSourceOpen = false
    private var pausedSourceOpen: CheckedContinuation<Void, Never>?
    private var holdClassBPage = false
    private var heldClassBPage: CheckedContinuation<Void, Never>?
    private var publisherEntryAvailable = true
    private var limited = false
    private(set) var webQueries: [String] = []
    private(set) var legacyCalls = 0
    private(set) var searchCalls: [SmartSearchCatalogueScope] = []
    private(set) var opened: [SmartSearchCatalogueTarget] = []

    init(fixture: Data) throws {
        let root = try #require(JSONSerialization.jsonObject(with: fixture) as? [String: Any])
        let entries = try #require(root["cases"] as? [[String: Any]])
        var decoded: [String: SmartSearchCatalogueResponse] = [:]
        for entry in entries {
            guard let name = entry["name"] as? String, let response = entry["response"] else { continue }
            let data = try JSONSerialization.data(withJSONObject: response)
            decoded[name] = try JSONDecoder().decode(SmartSearchCatalogueResponse.self, from: data)
        }
        cases = decoded
    }

    func changeClassBState(to name: String) { classBState = name }
    func withdrawPublisherEntry() { publisherEntryAvailable = false }
    func limitCatalogue(_ value: Bool) { limited = value }

    func delayClassBPage() { holdClassBPage = true }

    func waitForClassBPage() async throws -> Bool {
        for _ in 0..<1000 where heldClassBPage == nil {
            await MainActor.run {}
            try await Task.sleep(for: .milliseconds(10))
        }
        return heldClassBPage != nil
    }

    func releaseClassBPage() {
        holdClassBPage = false
        heldClassBPage?.resume()
        heldClassBPage = nil
    }

    func delaySourceOpen() { pauseSourceOpen = true }

    func waitForSourceOpen() async -> Bool {
        // Counted, and each pass hops through the main actor that drives the model, so a loaded
        // full run slows the loop instead of exhausting it.
        for _ in 0..<2000 {
            if pausedSourceOpen != nil { return true }
            await MainActor.run {}
            try? await Task.sleep(for: .milliseconds(5))
        }
        return false
    }

    func releaseSourceOpen() {
        pauseSourceOpen = false
        pausedSourceOpen?.resume()
        pausedSourceOpen = nil
    }

    private var creator: SmartSearchCatalogueHit {
        SmartSearchCatalogueHit(kind: .source, title: "Fixture Creator",
                                target: .source(kind: "video", id: "UCabcdefghijklmnopqrstuv"), follow: nil)
    }

    private var publisherEntry: SmartSearchCatalogueHit {
        SmartSearchCatalogueHit(kind: .publisherItem, title: "Fixture interview",
                                target: .publisherItem(id: "74bced75-21a3-4a7c-ba07-f4a27d7c2223"), follow: nil)
    }

    func videos(query: String, languageCode: String, installId: String) async -> [SmartSearchResult] {
        legacyCalls += 1
        return []
    }

    func web(query: String, languageCode: String, level: CEFRLevel, answer: Bool, webConsent: Bool,
             installId: String) async -> SmartSearchWebOutcome {
        legacyCalls += 1
        webQueries.append(query)
        #expect(webConsent)
        return .unavailable(.service)
    }

    func originals(topicIds: [Int]) async -> [SmartSearchResult] {
        legacyCalls += 1
        return []
    }

    func catalogue(query: SmartSearchTypedQuery, languageCode: String, scope: SmartSearchCatalogueScope,
                   installId: String) async -> SmartSearchCatalogueResponse? {
        searchCalls.append(scope)
        if limited {
            return SmartSearchCatalogueResponse.decode(Data(), languageCode: languageCode, scope: scope,
                                                       queryKind: query.kind, httpStatus: 429)
        }
        if query == .text("Le Phare catalogue"), languageCode == "fr", scope == .personal {
            let publishers = cases["French NFC and case"]?.hits.filter {
                $0.target == .source(kind: "news", id: "le-phare.example")
            } ?? []
            return SmartSearchCatalogueResponse(v: 1, language: languageCode, scope: scope, queryKind: .text,
                                                status: .matched, hits: publishers + [creator])
        }
        guard query == .hashtag("#écoute") else { return nil }
        switch scope {
        case .personal: return cases[languageCode == "fr" ? "French NFC and case" : "Second target has its own catalogue"]
        case .class("A"): return cases["Class A empty"]
        case .class("B"):
            let response = cases[classBState]
            if holdClassBPage {
                await withCheckedContinuation { heldClassBPage = $0 }
            }
            return response
        default: return nil
        }
    }

    func catalogueTarget(_ target: SmartSearchCatalogueTarget, purpose: SmartSearchCataloguePurpose,
                         languageCode: String, scope: SmartSearchCatalogueScope,
                         installId: String) async -> SmartSearchCatalogueResponse? {
        if purpose == .open { opened.append(target) }
        if case .source = target, pauseSourceOpen, purpose == .open {
            await withCheckedContinuation { pausedSourceOpen = $0 }
        }
        if target == publisherEntry.target {
            return SmartSearchCatalogueResponse(v: 1, language: languageCode, scope: scope, queryKind: nil,
                                                status: publisherEntryAvailable ? .matched : .empty,
                                                hits: publisherEntryAvailable ? [publisherEntry] : [])
        }
        let key = scope == .personal ? "French NFC and case" : classBState
        guard let source = cases[key] else { return nil }
        let hits: [SmartSearchCatalogueHit]
        if case .topic = target {
            hits = source.hits
        } else {
            hits = (source.hits + [creator]).filter { $0.target == target }
        }
        return SmartSearchCatalogueResponse(v: 1, language: languageCode, scope: scope, queryKind: nil,
                                            status: hits.isEmpty ? source.status : .matched, hits: hits)
    }
}

@MainActor
struct SmartSearchModelTests {
    private let guestFrench = SearchHistoryScope(accountID: nil, languageCode: "fr")

    private func settle(_ model: SmartSearchModel) async {
        for _ in 0..<3000 where model.phase != .results || model.webState == .loading || model.catalogueState == .loading {
            try? await Task.sleep(nanoseconds: 10_000_000)
        }
    }

    private func catalogueSpy() throws -> CatalogueSourcesSpy {
        let name = "typed_catalogue_v1.json"
        let checkout = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
        let fixture = checkout.appendingPathComponent("Fixtures").appendingPathComponent(name)
        if let data = try? Data(contentsOf: fixture) { return try CatalogueSourcesSpy(fixture: data) }
        return try CatalogueSourcesSpy(fixture: Data(contentsOf: URL(fileURLWithPath: "Fixtures/\(name)")))
    }

    @Test func aTopicSearchShowsEverySourceOnOnePageAndRaisesTheTopicInForYou() async throws {
        let store = AppStore(persistence: nil)
        let history = SearchHistoryStore(defaults: SS.defaults())
        let answer = SmartSearchAIAnswer(text: "Short.", level: .A2,
                                         sources: [SmartSearchSource(title: "A", site: "a.example", url: "https://a.example")])
        let sources = StubSources(videoRows: [SS.video("v1", title: "Basketball tricks", fallback: .sports)],
                                  web: .results([SS.row("w1", .web, title: "Basketball page")], answer: answer),
                                  newsRows: [SS.row("n1", .news, title: "Basketball news", target: .original(id: "n1", url: nil, outlet: nil),
                                                    topics: [FeedTopicWeight(id: 1203, w: 1)])])
        let model = SmartSearchModel(store: store, sources: sources, historyStore: history, tree: try SS.tree())
        let before = store.feedTaste.affinity(for: .sports)
        model.allowWebSearch(in: try #require(model.currentContext))

        model.submit("basketball")
        await settle(model)
        #expect(model.phase == .results)
        #expect(model.intent == .topic)
        #expect(model.topAnswer == .ai(answer))
        #expect(model.page?.bestMatch?.id == "video:v1")
        #expect(Set(model.page?.ranked.map(\.kind) ?? []) == [.video, .web, .news])
        #expect(model.recent.first?.query == "basketball")

        if let news = model.page?.ranked.first(where: { $0.kind == .news }) {
            model.didOpen(news, generation: model.generation)
        }
        model.close()
        #expect(store.feedTaste.affinity(for: .sports) > before)
        #expect(history.activeTopicIds(for: guestFrench).contains(1203))
    }

    @Test func webSearchRequiresExplicitConsentAndWithdrawalPreservesOtherResults() async throws {
        let store = AppStore(persistence: nil)
        let video = SS.video("v1", title: "Basketball tricks", fallback: .sports)
        let web = SS.row("w1", .web, title: "Basketball page")
        let source = SmartSearchSource(title: "A", site: "a.example", url: "https://a.example")
        let answer = SmartSearchAIAnswer(text: "Short.", level: .A2, sources: [source])
        let model = SmartSearchModel(store: store, sources: StubSources(videoRows: [video], web: .results([web], answer: answer)),
                                     historyStore: SearchHistoryStore(defaults: nil), tree: try SS.tree())
        model.submit("basketball")
        await settle(model)
        #expect(!model.webSearchEnabled)
        #expect(model.webState == .idle)
        #expect(model.page?.ranked.map(\.kind) == [.video])
        let context = try #require(model.currentContext)
        model.allowWebSearch(in: context)
        await settle(model)
        #expect(model.topAnswer == .ai(answer))
        #expect(model.canOpen(source, generation: model.generation))
        model.setFilter(.web)
        model.disableWebSearch()
        #expect(!model.canOpen(source, generation: model.generation))
        #expect(model.page?.filter == nil)
        #expect(model.page?.ranked.map(\.kind) == [.video])
        var saved = EngineFixtures.gap("saved", concept: nil, sourceType: .reading)
        saved.englishTranslation = "another topic"
        store.gaps = [saved]
        model.submit("another topic")
        await settle(model)
        #expect(model.webState == .idle)
        #expect(model.page?.ranked.contains(where: { $0.kind == .library }) == true)
        model.allowWebSearch(in: context)
        model.close()
        #expect(!model.webSearchEnabled)
    }

    @Test func webSearchNeverUsesDraftsOrAStaleAccountsApproval() async throws {
        let spy = try catalogueSpy()
        let store = AppStore(persistence: nil)
        var account = SmartSearchModel.Account.guest
        let model = SmartSearchModel(store: store, sources: spy, historyStore: SearchHistoryStore(defaults: nil),
                                     tree: try SS.tree(), account: { account })
        let guest = try #require(model.currentContext)
        model.edit("draft only", isComposing: false)
        model.allowWebSearch(in: guest)
        try await Task.sleep(for: .milliseconds(400))
        #expect(await spy.webQueries.isEmpty)
        model.submit("first query")
        await settle(model)
        #expect(await spy.webQueries == ["first query"])
        _ = store.beginSession(userId: "member")
        account = .signedIn("member")
        model.allowWebSearch(in: guest)
        model.submit("second query")
        await settle(model)
        #expect(!model.webSearchEnabled)
        #expect(await spy.webQueries == ["first query"])
    }

    @Test func aTranslationSearchStartsItsCardBeforeAnyNetworkSourceAndAWebFailureIsQuiet() async throws {
        let store = AppStore(persistence: nil)
        let model = SmartSearchModel(store: store, sources: StubSources(web: .unavailable(.limit)),
                                     historyStore: SearchHistoryStore(defaults: SS.defaults()), tree: try SS.tree())
        model.allowWebSearch(in: try #require(model.currentContext))
        model.submit("how do you say good morning")
        #expect(model.topAnswer == .translation(english: "good morning"), "the card starts at once")
        await settle(model)
        #expect(model.webState == .unavailable(.limit))
        #expect(model.phase == .results)
    }

    @Test func clearingHistoryForgetsSearchesAndTheirTopics() async throws {
        let store = AppStore(persistence: nil)
        let history = SearchHistoryStore(defaults: SS.defaults())
        let sources = StubSources(newsRows: [SS.row("n1", .news, title: "Basketball", target: .original(id: "n1", url: nil, outlet: nil),
                                                    topics: [FeedTopicWeight(id: 1203, w: 1)])])
        let model = SmartSearchModel(store: store, sources: sources, historyStore: history, tree: try SS.tree())
        model.submit("basketball")
        await settle(model)
        model.close()
        #expect(!history.activeTopicIds(for: guestFrench).isEmpty)
        model.clearHistory()
        #expect(model.recent.isEmpty)
        #expect(history.activeTopicIds(for: guestFrench).isEmpty)
    }

    @Test func aTooShortQueryDoesNothing() throws {
        let model = SmartSearchModel(store: AppStore(persistence: nil), sources: StubSources(),
                                     historyStore: SearchHistoryStore(defaults: SS.defaults()), tree: try SS.tree())
        model.edit(" a ", isComposing: false)
        #expect(!model.submit())
        #expect(model.text == " a ")
        #expect(model.phase == .history)
        #expect(model.recent.isEmpty)
    }

    @Test func rapidSearchAcrossTargetsRejectsLateResultsAndPriorActions() async throws {
        let store = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        let history = SearchHistoryStore(defaults: SS.defaults())
        let sources = DelayedSearchSources()
        var now = SS.now
        let model = SmartSearchModel(store: store, sources: sources, historyStore: history,
                                     tree: try SS.tree(), clock: { now })
        let stale = SS.video("stale", title: "Old target", fallback: .sports)
        let current = SS.video("current", title: "Current target", fallback: .music)
        let firstKey = "\(store.currentTargetLanguage.code):first search"
        model.submit("first search")
        let oldGeneration = model.generation
        #expect(await sources.waitForVideo(firstKey))

        try #require(store.switchTargetLanguage(to: "xx", now: now))
        model.submit("second search")
        #expect(await sources.waitForVideo("xx:second search"))
        now = now.addingTimeInterval(1)
        await sources.releaseVideo("xx:second search", row: current)
        await settle(model)
        await sources.releaseVideo(firstKey, row: stale)
        for _ in 0..<10 { await Task.yield() }

        #expect(model.phase == .results)
        #expect(model.page?.ranked.map(\.id) == [current.id])
        #expect(model.recent.map(\.query) == ["second search"])
        #expect(model.canOpen(current, generation: model.generation))
        #expect(!model.canOpen(stale, generation: model.generation))
        #expect(!model.canOpen(current, generation: oldGeneration))
        model.close()
        #expect(store.feedTaste.affinity(for: .sports) == 0)
        #expect(!model.canOpen(current, generation: model.generation))
    }

    @Test func accountSwitchAndCloseDiscardUnfinishedSearches() async throws {
        let store = AppStore(persistence: nil)
        let history = SearchHistoryStore(defaults: SS.defaults())
        let sources = DelayedSearchSources()
        var account = SmartSearchModel.Account.guest
        let tree = try SS.tree()
        let model = SmartSearchModel(store: store, sources: sources, historyStore: history,
                                     tree: tree, account: { account }, clock: { SS.now })
        let row = SS.video("late", title: "Late response", fallback: .sports)
        let initialKey = "\(store.currentTargetLanguage.code):guest query"
        model.submit("guest query")
        #expect(await sources.waitForVideo(initialKey))

        account = .signedIn("synthetic-account")
        model.synchronizeContext()
        #expect(model.currentContext == nil, "record has not bound to the new account")
        #expect(model.page == nil)
        _ = store.beginSession(userId: "synthetic-account")
        let nextKey = "\(store.currentTargetLanguage.code):signed in query"
        model.submit("signed in query")
        #expect(await sources.waitForVideo(nextKey))
        model.close()
        await sources.releaseVideo(initialKey, row: row)
        await sources.releaseVideo(nextKey, row: row)
        for _ in 0..<10 { await Task.yield() }

        #expect(model.page == nil)
        #expect(history.activeTopicIds(for: guestFrench, now: SS.now).isEmpty)
        #expect(store.feedTaste.affinity(for: .sports) == 0)
    }

    @Test func canonicalPersonalTagOpensItsItemAndFollowsThroughRelaunch() async throws {
        let spy = try catalogueSpy()
        let defaults = SS.defaults()
        let store = AppStore(persistence: defaults, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        let model = SmartSearchModel(store: store, sources: spy, historyStore: SearchHistoryStore(defaults: defaults),
                                     tree: try SS.tree())
        model.edit("#e\u{301}COUTE", isComposing: false)
        #expect(model.submit())
        let submittedGeneration = model.generation
        #expect(model.submit())
        #expect(model.generation == submittedGeneration)
        await settle(model)
        let tag = try #require(model.catalogueHits.first)
        #expect(tag.target == .topic(id: 1104))
        #expect(tag.follow?.ref == "1104")
        let generation = model.generation
        let results = model.catalogueHits
        #expect(await model.resolveCatalogue(tag, generation: generation)?.target == tag.target)
        let topic = try #require(model.catalogueTopic)
        let item = try #require(topic.items.first(where: { $0.kind == .video }))
        #expect(await model.resolveCatalogue(item, generation: generation, in: topic.id)?.target == .video(id: "aaaaaaaaaaa"))
        #expect(model.catalogueTopic == topic)
        #expect(model.catalogueHits == results)
        #expect(model.generation == generation)
        await model.setFollowing(true, hit: topic.hit, generation: generation)
        await model.setFollowing(true, hit: topic.hit, generation: generation)
        let follows = store.telemetry.pendingEvents.filter { $0.name == "follow" }
        #expect(follows.count == 1)
        #expect(follows.first?.properties["ref"] == .string("1104"))
        #expect(follows.first?.properties["targetLanguage"] == .string("fr"))
        #expect(follows.first?.properties["surface"] == .string("search"))
        #expect(model.isFollowing(tag, generation: generation))
        model.dismissCatalogueTopic()
        #expect(model.catalogueHits == results)
        #expect(model.page?.query == "#e\u{301}COUTE")
        #expect(await spy.searchCalls == [.personal])
        #expect(await spy.opened == [.topic(id: 1104), .video(id: "aaaaaaaaaaa")])
        #expect(await spy.legacyCalls == 0)

        let relaunched = AppStore(persistence: defaults, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        #expect(relaunched.follows.list(language: "fr").followedTopics == [1104])
        #expect(relaunched.follows.list(language: "xx").followedTopics.isEmpty)
        let next = SmartSearchModel(store: relaunched, sources: spy, historyStore: SearchHistoryStore(defaults: defaults),
                                    tree: try SS.tree())
        next.submit("#ÉCOUTE")
        await settle(next)
        let reopened = try #require(next.catalogueHits.first)
        #expect(await next.resolveCatalogue(reopened, generation: next.generation)?.target == tag.target)
        await next.setFollowing(false, hit: reopened, generation: next.generation)
        await next.setFollowing(false, hit: reopened, generation: next.generation)
        let unfollows = relaunched.telemetry.pendingEvents.filter { $0.name == "unfollow" }
        #expect(unfollows.count == 1)
        #expect(unfollows.first?.properties["ref"] == .string("1104"))
        #expect(unfollows.first?.properties["targetLanguage"] == .string("fr"))
        #expect(relaunched.follows.list(language: "fr").followedTopics.isEmpty)
    }

    @Test func retryingLimitedCatalogueKeepsOtherResultsAndDoesNotRepeatProviderCalls() async throws {
        let spy = try catalogueSpy()
        await spy.limitCatalogue(true)
        let model = SmartSearchModel(store: AppStore(persistence: nil), sources: spy,
                                     historyStore: SearchHistoryStore(defaults: nil), tree: try SS.tree())
        model.submit("Le Phare catalogue")
        await settle(model)
        #expect(model.catalogueState == .limited)
        #expect(model.catalogueHits.isEmpty)
        let calls = await spy.legacyCalls
        let generation = model.generation
        #expect(calls > 0)
        await spy.limitCatalogue(false)
        model.submit()
        await settle(model)
        #expect(model.generation == generation)
        #expect(model.catalogueState == .ready)
        #expect(!model.catalogueHits.isEmpty)
        #expect(await spy.legacyCalls == calls)
        #expect(await spy.searchCalls == [.personal, .personal])
    }

    @Test func typedPublisherAndCreatorTapCreateScopedProfilesAndReturnToSearch() async throws {
        let spy = try catalogueSpy()
        let store = AppStore(persistence: nil)
        let model = SmartSearchModel(store: store, sources: spy, historyStore: SearchHistoryStore(defaults: nil),
                                     tree: try SS.tree())
        model.submit("Le Phare catalogue")
        await settle(model)
        let hits = model.catalogueHits
        let generation = model.generation
        let publisher = try #require(hits.first { $0.target == .source(kind: "news", id: "le-phare.example") })
        let creator = try #require(hits.first { $0.target == .source(kind: "video", id: "UCabcdefghijklmnopqrstuv") })
        #expect(model.catalogueSource == nil)
        #expect(await spy.opened.isEmpty)

        await model.openCatalogueSource(publisher, generation: generation)
        let outlet = try #require(model.catalogueSource)
        #expect(outlet.ref.key == "news:le-phare.example")
        #expect(outlet.ref.platform == .news)
        #expect(outlet.context.language.code == "fr")
        #expect(outlet.context.resource == .personal)
        #expect(model.isCurrentCatalogueSource(outlet))
        let storyID = "74bced75-21a3-4a7c-ba07-f4a27d7c2223"
        var article = FeedItem(id: "news:\(storyID):fr:A2", kind: .news, topic: .news, level: .A2,
                               title: "Fixture interview", source: FeedSource(creator: "Okiri", platform: .okiri, url: nil))
        article.newsCredit = FeedNewsCredit(storyId: storyID, outletId: outlet.ref.id, outletName: outlet.ref.name,
                                            originalUrl: "https://le-phare.example/interview", summaryLevel: .A2,
                                            sourceLanguage: "fr", bucket: "intl")
        #expect(await model.revalidatePublisherEntry(article, for: outlet))
        await spy.withdrawPublisherEntry()
        #expect(!(await model.revalidatePublisherEntry(article, for: outlet)))
        model.dismissCatalogueSource(id: outlet.id)
        #expect(!model.isCurrentCatalogueSource(outlet))
        #expect(!(await model.revalidatePublisherEntry(article, for: outlet)))
        #expect(model.page?.query == "Le Phare catalogue")
        #expect(model.catalogueHits == hits)
        #expect(model.generation == generation)

        await model.openCatalogueSource(creator, generation: generation)
        let channel = try #require(model.catalogueSource)
        #expect(channel.ref.key == "video:UCabcdefghijklmnopqrstuv")
        #expect(channel.ref.platform == .youtube)
        model.dismissCatalogueSource(id: outlet.id)
        #expect(model.isCurrentCatalogueSource(channel))
        #expect(await spy.opened == [publisher.target, .publisherItem(id: storyID),
                                     .publisherItem(id: storyID), creator.target])
    }

    @Test func lateSourceOpenIsRejectedAfterScopeChangeAndClassCannotStartIt() async throws {
        let spy = try catalogueSpy()
        let store = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        var account = SmartSearchModel.Account.guest
        var resource = SmartSearchModel.Resource.personal
        let model = SmartSearchModel(store: store, sources: spy, historyStore: SearchHistoryStore(defaults: nil),
                                     tree: try SS.tree(), account: { account }, resource: { resource })
        model.submit("Le Phare catalogue")
        await settle(model)
        let publisher = try #require(model.catalogueHits.first { $0.target == .source(kind: "news", id: "le-phare.example") })
        let generation = model.generation
        await spy.delaySourceOpen()
        let opening = Task { await model.openCatalogueSource(publisher, generation: generation) }
        #expect(await spy.waitForSourceOpen())
        #expect(store.switchTargetLanguage(to: "xx"))
        model.synchronizeContext()
        await spy.releaseSourceOpen()
        await opening.value
        #expect(model.catalogueSource == nil)

        #expect(store.switchTargetLanguage(to: "fr"))
        _ = store.beginSession(userId: "synthetic-source-class")
        account = .signedIn("synthetic-source-class")
        resource = .classCatalogue(id: "A")
        model.submit("#éCOUTE")
        await settle(model)
        #expect(!model.canOpenCatalogueSource(publisher))
        await model.openCatalogueSource(publisher, generation: model.generation)
        #expect(model.catalogueSource == nil)
        #expect(await spy.opened == [publisher.target])
    }

    @Test func classEmptyTimeoutAndRevokedNeverUseLegacyOrPersonalWrites() async throws {
        let spy = try catalogueSpy()
        let store = AppStore(persistence: nil)
        _ = store.beginSession(userId: "synthetic-member")
        let history = SearchHistoryStore(defaults: SS.defaults())
        var resource = SmartSearchModel.Resource.classCatalogue(id: "A")
        let model = SmartSearchModel(store: store, sources: spy, historyStore: history, tree: try SS.tree(),
                                     account: { .signedIn("synthetic-member") }, resource: { resource })
        model.submit("#éCOUTE")
        await settle(model)
        #expect(model.catalogueState == .empty)
        #expect(model.recent.isEmpty)

        await spy.changeClassBState(to: "Class B timeout")
        resource = .classCatalogue(id: "B")
        model.submit("#éCOUTE")
        await settle(model)
        #expect(model.catalogueState == .unavailable)
        #expect(model.catalogueHits.isEmpty)

        await spy.changeClassBState(to: "Class B class-only catalogue")
        model.submit("#éCOUTE")
        await settle(model)
        let tag = try #require(model.catalogueHits.first)
        #expect(!model.canFollow(tag, generation: model.generation))
        await model.setFollowing(true, hit: tag, generation: model.generation)
        #expect(model.topAnswer == nil)
        #expect(await model.resolveCatalogue(tag, generation: model.generation)?.target == .topic(id: 1104))
        let topic = try #require(model.catalogueTopic)
        let item = try #require(topic.items.first)
        await spy.changeClassBState(to: "Class B membership revoked")
        #expect(await model.resolveCatalogue(item, generation: model.generation, purpose: .preview, in: topic.id) == nil)
        #expect(model.catalogueState == .forbidden)
        #expect(model.catalogueTopic == nil)
        #expect(model.catalogueHits.isEmpty)
        #expect(await model.resolveCatalogue(item, generation: model.generation, in: topic.id) == nil)
        model.close()
        #expect(await spy.legacyCalls == 0)
        #expect(await spy.searchCalls == [.class(id: "A"), .class(id: "B"), .class(id: "B")])
        #expect(store.follows.list(language: "fr").followedTopics.isEmpty)
        let scope = SearchHistoryScope(accountID: "synthetic-member", languageCode: "fr")
        #expect(history.scoped(to: scope).load().entries.isEmpty)
        #expect(history.activeTopicIds(for: scope).isEmpty)
    }

    @Test func composingAndDebouncedDraftsDoNotCreateHistoryOrFeedback() async throws {
        let spy = try catalogueSpy()
        let store = AppStore(persistence: nil)
        let history = SearchHistoryStore(defaults: SS.defaults())
        var feedback: [SearchTaste.Feedback] = []
        let model = SmartSearchModel(store: store, sources: spy, historyStore: history, tree: try SS.tree(),
                                     receiveFeedback: { feedback.append($0); return true })
        model.edit("#éCOUTE", isComposing: true)
        #expect(!model.submit())
        #expect(model.text == "#éCOUTE")
        try await Task.sleep(for: .milliseconds(350))
        #expect(await spy.searchCalls.isEmpty)
        #expect(model.recent.isEmpty)

        model.edit("#écoute", isComposing: false)
        #expect(await spy.searchCalls.isEmpty)
        for _ in 0..<3000 where model.catalogueState != .ready {
            try await Task.sleep(for: .milliseconds(10))
        }
        await settle(model)
        let tag = try #require(model.catalogueHits.first)
        #expect(await model.resolveCatalogue(tag, generation: model.generation) != nil)
        let topic = try #require(model.catalogueTopic)
        model.didPresentCatalogueTopic(topic, generation: model.generation)
        model.close()
        #expect(await spy.searchCalls == [.personal])
        #expect(feedback.isEmpty)
        #expect(history.scoped(to: guestFrench).load().entries.isEmpty)
    }

    @Test func revokedClassDropsAnOutstandingPageAndRejectsSubmission() async throws {
        let spy = try catalogueSpy()
        let store = AppStore(persistence: nil)
        _ = store.beginSession(userId: "synthetic-member")
        let history = SearchHistoryStore(defaults: SS.defaults())
        var resource = SmartSearchModel.Resource.classCatalogue(id: "B")
        let model = SmartSearchModel(store: store, sources: spy, historyStore: history, tree: try SS.tree(),
                                     account: { .signedIn("synthetic-member") }, resource: { resource })
        await spy.delayClassBPage()
        defer { Task { await spy.releaseClassBPage() } }
        try #require(model.submit("#éCOUTE"))
        try #require(try await spy.waitForClassBPage())

        resource = .unavailable
        model.synchronizeContext()
        model.edit("#éCOUTE", isComposing: false)
        #expect(!model.submit())
        await spy.releaseClassBPage()
        for _ in 0..<10 { await Task.yield() }

        #expect(model.scopedSearchUnavailable)
        #expect(model.catalogueHits.isEmpty)
        #expect(model.catalogueTopic == nil)
        #expect(model.recent.isEmpty)
        #expect(await spy.searchCalls == [.class(id: "B")])
        #expect(await spy.legacyCalls == 0)
    }
}
