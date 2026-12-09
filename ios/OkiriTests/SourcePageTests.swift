//
//  SourcePageTests.swift
//  OkiriTests
//
//  Wave 5, source pages (pass 3 notes, 8 December 2026: "Source pages", "Moments inside episodes",
//  "On demand, not mirrored", "Every source gets a page; only checked content shows"): the wire,
//  the page model (header, sections by kind of source, "Easy for you" first, moments as chapters,
//  "Keep watching from here", what a tap plays, "more" pages), the request and answers, and
//  FeedModel's open signal, event and Follow. French and the synthetic "xx". Every title here is a
//  placeholder ("Episode 1"), never target text a learner would see.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct SourcePageTests {
    private let now = EngineFixtures.now
    private let languages: [TargetLanguageConfig] = [.french, .synthetic()]
    private let channel = "UC" + String(repeating: "a", count: 22)
    private let otherChannel = "UC" + String(repeating: "b", count: 22)

    private func vid(_ n: Int) -> String { "vid" + String(format: "%08d", n) }

    private func ref(_ kind: SourceRef.Kind = .video, id: String? = nil, name: String = "Channel") -> SourceRef {
        SourceRef(kind: kind, id: id ?? channel, platform: kind == .video ? .youtube : kind == .news ? .news : .okiri, name: name)
    }

    /// A pool clip's feed item, as the server builds it (placeholders only).
    private func clipItemJSON(_ n: Int, language: String, level: String = "A2") -> String {
        """
        {"v":2,"id":"yt:\(vid(n))","kind":"clip","language":"\(language)","topic":"entertainment","topics":[],
         "level":"\(level)","levelIsEstimate":true,"title":"Episode \(n)",
         "source":{"creator":"Channel","platform":"youtube","url":"https://www.youtube.com/watch?v=\(vid(n))"},
         "publishedAt":"2026-12-0\(n)T10:00:00Z",
         "video":{"videoId":"\(vid(n))","durationSeconds":1200,"clipStart":100,"clipEnd":160,"isShort":false,
                  "thumbnailUrl":"https://img.youtube.com/vi/\(vid(n))/mqdefault.jpg","isTargetLanguageAudio":true,
                  "requiresTargetTranscript":false},
         "difficulty":null,"lex":null,"priors":null,"origin":{"source":"source_page","score":0,"propensity":1},
         "starterBand":null,"sensitive":false,"channelId":"\(channel)","learnerFriendly":false}
        """
    }

    private func articleJSON(_ n: Int, language: String, level: String = "B1") -> String {
        """
        {"v":2,"id":"news:story\(n):\(language):\(level)","kind":"news","language":"\(language)","topic":"news","topics":[],
         "level":"\(level)","levelIsEstimate":false,"title":"Headline \(n)",
         "source":{"creator":"Okiri","platform":"okiri","url":"https://outlet.example/\(n)"},
         "publishedAt":"2026-12-0\(n)T08:00:00Z",
         "news":{"storyId":"story\(n)","summary":"Paragraph \(n).","summaryLevel":"\(level)",
                 "sourceOutlet":{"id":"outlet.example","name":"Outlet"},"originalUrl":"https://outlet.example/\(n)",
                 "sourceLanguage":"en","sourceHeadline":"Source \(n)","bucket":"intl","countryCodes":[],"image":null},
         "difficulty":null,"lex":null,"priors":null,"origin":{"source":"source_page","score":0,"propensity":1},
         "starterBand":null,"sensitive":false,"channelId":null,"learnerFriendly":true}
        """
    }

    /// A channel page: two pool clips (A2 with a moment; B2 with a moment), a never-played upload,
    /// a reverse video, and one malformed episode that must be dropped.
    private func channelPageJSON(language: String, layout: String = "shows", more: Bool = true) -> String {
        """
        {"v":1,"kind":"video","id":"\(channel)","language":"\(language)","level":"A2",
         "profile":{"name":"Channel","pictureUrl":"https://yt3.example/p.jpg","platform":"youtube","followerCount":12345,
                    "covers":["music","sports","film"],"levelRange":{"low":"A2","high":"B1"},"description":null},
         "layout":"\(layout)",
         "episodes":[
           {"videoId":"\(vid(1))","title":"Episode 1","thumbnailUrl":"https://img.youtube.com/vi/\(vid(1))/mqdefault.jpg",
            "durationSeconds":1200,"isShort":false,"publishedAt":"2026-12-01T10:00:00Z","viewCount":500,"level":"A2",
            "levelIsEstimate":true,"levelPending":false,"inPool":true,"reverse":false,"topic":"entertainment",
            "moments":[{"start":100,"end":160,"level":"A2"}],"item":\(clipItemJSON(1, language: language))},
           {"videoId":"\(vid(2))","title":"Episode 2","thumbnailUrl":"","durationSeconds":2400,"isShort":false,
            "publishedAt":"2026-12-02T10:00:00Z","viewCount":9000,"level":"B2","levelIsEstimate":true,"levelPending":false,
            "inPool":true,"reverse":false,"topic":"entertainment",
            "moments":[{"start":900,"end":960,"level":"B2"},{"start":300,"end":350,"level":"A2"}],"item":null},
           {"videoId":"\(vid(3))","title":"Upload 3","thumbnailUrl":"https://img.youtube.com/vi/\(vid(3))/mqdefault.jpg",
            "durationSeconds":600,"isShort":false,"publishedAt":"2026-12-03T10:00:00Z","viewCount":100000,"level":null,
            "levelIsEstimate":false,"levelPending":true,"inPool":false,"reverse":false,"topic":"music","moments":[],"item":null},
           {"videoId":"\(vid(4))","title":"Familiar 4","thumbnailUrl":"","durationSeconds":90,"isShort":true,
            "publishedAt":"2026-11-30T10:00:00Z","viewCount":2000000,"level":null,"levelIsEstimate":false,
            "levelPending":false,"inPool":true,"reverse":true,"topic":"film","moments":[],"item":null},
           {"videoId":"bad","durationSeconds":"none"}
         ],
         "articles":[],
         "sections":[{"id":"easy","ids":["\(vid(1))"]},{"id":"latest","ids":["\(vid(3))","\(vid(2))","\(vid(1))","\(vid(4))"]},
                     {"id":"popular","ids":["\(vid(4))","\(vid(3))","\(vid(2))","\(vid(1))"]}],
         "uploads":"fresh","more":\(more)}
        """
    }

    private func decode(_ json: String) throws -> SourcePageWire {
        try JSONDecoder().decode(SourcePageWire.self, from: Data(json.utf8))
    }

    private func clipCard(channelId: String, clipEnd: Double = 160, duration: Int = 1200, kind: FeedKind = .clip) -> FeedItem {
        var item = FeedItem(
            id: "yt:\(vid(1))", kind: kind, topic: .entertainment, level: .A2, title: "Episode 1",
            source: FeedSource(creator: "Channel", platform: .youtube, url: nil),
            video: FeedVideo(videoId: vid(1), durationSeconds: duration, clipStart: kind == .clip ? 100 : nil,
                             clipEnd: kind == .clip ? clipEnd : nil, isShort: kind == .short, thumbnailUrl: "",
                             isTargetLanguageAudio: true, requiresTargetTranscript: false))
        item.channelId = channelId
        return item
    }

    // MARK: - Wire

    @Test func thePageDecodesLeniently() throws {
        for language in languages {
            let wire = try decode(channelPageJSON(language: language.code))
            #expect(wire.v == SourcePageWire.version && wire.language == language.code)
            #expect(wire.episodes.count == 4, "the broken episode is dropped, never the page")
            #expect(wire.episodes[0].item != nil && wire.episodes[0].moments.count == 1)
            #expect(wire.profile.levelRange?.low == .A2 && wire.profile.covers == ["music", "sports", "film"])
            #expect(wire.more)
        }
    }

    // MARK: - The model

    @Test func aShowPageLeadsWithEasyForYouThenBestMomentsThenEpisodes() throws {
        for language in languages {
            let wire = try decode(channelPageJSON(language: language.code))
            let page = try #require(SourcePageModel.build(ref: ref(), wire: wire, language: language, learnerLevel: .A2))
            #expect(page.layout == .shows)
            #expect(page.sections.map(\.title) == ["Easy for you", "Best moments", "Episodes", "Popular"])
            #expect(page.sections[0].entries.map(\.videoId) == [vid(1)])
            // Moments: the A2 ones first (the B2 episode's easy moment is a chapter too), then the B2 one.
            let moments = page.sections[1].moments
            #expect(moments.map(\.moment.start) == [100, 300, 900])
            #expect(page.sections[2].entries.map(\.videoId) == [vid(3), vid(2), vid(1), vid(4)])
            let card = try #require(page.sections[0].entries.first?.card)
            #expect(card.video?.videoId == vid(1) && card.video?.clipEnd == 160, "the pool card decodes as a feed card")
            // Header.
            #expect(page.header.name == "Channel")
            #expect(page.header.pictureURL?.absoluteString == "https://yt3.example/p.jpg")
            #expect(page.header.followersText == "12.3K followers on YouTube")
            #expect(page.header.coversText == "Covers Music, Sports and Film & animation")
            #expect(page.header.levelText == "Mostly A2–B1")
            #expect(page.followHandle == FeedFollowHandle(kind: .channel, ref: channel, label: "Channel"))
            #expect(page.canLoadMore && page.notice == nil)
            // Entries.
            let upload = try #require(page.allEntries.first { $0.videoId == vid(3) })
            #expect(SourcePageText.level(of: upload) == "Level appears after first watch")
            #expect(SourcePageText.level(of: page.sections[0].entries[0]) == "≈ A2")
            let reverse = try #require(page.allEntries.first { $0.videoId == vid(4) })
            #expect(reverse.reverse && reverse.level == nil && SourcePageText.level(of: reverse) == nil)
            #expect(SourcePageText.reverseBadge(native: "en", target: language.code) == "EN → \(language.code.uppercased())")
            // Reverse videos off (kill switch or store mode): the page lists none, as the feed composes none.
            let noReverse = try #require(SourcePageModel.build(ref: ref(), wire: wire, language: language, learnerLevel: .A2,
                                                               allowsReverse: false))
            #expect(!noReverse.allEntries.contains { $0.reverse })
            #expect(noReverse.allEntries.contains { $0.videoId == vid(1) })
        }
    }

    @Test func theLayoutFollowsTheKindOfSource() throws {
        let fr = TargetLanguageConfig.french
        let shorts = try #require(SourcePageModel.build(ref: ref(), wire: decode(channelPageJSON(language: "fr", layout: "shorts")),
                                                        language: fr, learnerLevel: .A2))
        #expect(shorts.sections.map(\.style) == [.grid, .grid, .grid])
        #expect(shorts.sections.map(\.title) == ["Easy for you", "Latest", "Popular"])
        let podcast = try #require(SourcePageModel.build(ref: ref(), wire: decode(channelPageJSON(language: "fr", layout: "podcast")),
                                                         language: fr, learnerLevel: .A2))
        #expect(podcast.sections.map(\.title) == ["Easy for you", "Highlights", "Episodes", "Popular"])
        let music = try #require(SourcePageModel.build(ref: ref(), wire: decode(channelPageJSON(language: "fr", layout: "music")),
                                                       language: fr, learnerLevel: .A2))
        #expect(music.sections.map(\.title) == ["Easy for you", "Latest songs", "Popular songs"])
    }

    @Test func anOutletPageIsItsArticlesAtTheLearnersLevel() throws {
        for language in languages {
            let json = """
            {"v":1,"kind":"news","id":"outlet.example","language":"\(language.code)","level":"B1",
             "profile":{"name":"Outlet","pictureUrl":null,"platform":"news","followerCount":null,"covers":["news"],
                        "levelRange":{"low":"B1","high":"B1"},"description":null},
             "layout":"news","episodes":[],
             "articles":[\(articleJSON(1, language: language.code)),\(articleJSON(2, language: language.code)),{"broken":true}],
             "sections":[{"id":"latest","ids":["news:story2:\(language.code):B1","news:story1:\(language.code):B1"]}],
             "uploads":"none","more":false}
            """
            let page = try #require(SourcePageModel.build(ref: ref(.news, id: "outlet.example", name: "Outlet"),
                                                          wire: decode(json), language: language, learnerLevel: .B1))
            #expect(page.layout == .news)
            #expect(page.sections.map(\.title) == ["At your level"])
            #expect(page.sections[0].articles.map(\.id) == ["news:story2:\(language.code):B1", "news:story1:\(language.code):B1"])
            #expect(page.sections[0].articles.allSatisfy { $0.article != nil })
            #expect(page.header.levelText == "Rewritten at your level (B1)")
            #expect(page.header.platformLabel == "News outlet" && page.header.followersText == nil)
            #expect(page.followHandle.kind == .outlet && page.followHandle.ref == "outlet.example")
            #expect(!page.canLoadMore)
        }
    }

    @Test func anAnswerForAnotherSourceLanguageOrVersionIsRefused() throws {
        let wire = try decode(channelPageJSON(language: "fr"))
        #expect(SourcePageModel.build(ref: ref(), wire: wire, language: .synthetic(), learnerLevel: .A2) == nil)
        #expect(SourcePageModel.build(ref: ref(id: otherChannel), wire: wire, language: .french, learnerLevel: .A2) == nil)
        #expect(SourcePageModel.build(ref: ref(.news, id: channel.lowercased()), wire: wire, language: .french, learnerLevel: .A2) == nil)
        let future = try decode(channelPageJSON(language: "fr").replacingOccurrences(of: "{\"v\":1,", with: "{\"v\":9,"))
        #expect(SourcePageModel.build(ref: ref(), wire: future, language: .french, learnerLevel: .A2) == nil)
    }

    // MARK: - Moments inside episodes

    @Test func openedFromAClipThePageOffersToKeepWatchingFromWhereItEnded() throws {
        let wire = try decode(channelPageJSON(language: "fr"))
        let page = try #require(SourcePageModel.build(ref: ref(), wire: wire, language: .french, learnerLevel: .A2,
                                                      opening: clipCard(channelId: channel)))
        let resume = try #require(page.resume)
        #expect(resume.startSeconds == 160 && resume.videoId == vid(1))
        #expect(resume.heading == "You were watching Episode 1" && resume.action == "Keep watching from here")
        let target = page.playTarget(for: resume)
        #expect(target.startAt == 160 && !target.needsFirstPlay && target.video.durationSeconds == 1200)
        // Not from this source, a Short, or nothing left after the clip: no resume.
        #expect(SourcePageModel.resume(from: clipCard(channelId: otherChannel), ref: ref()) == nil)
        #expect(SourcePageModel.resume(from: clipCard(channelId: channel, kind: .short), ref: ref()) == nil)
        #expect(SourcePageModel.resume(from: clipCard(channelId: channel, clipEnd: 1190), ref: ref()) == nil)
        #expect(SourcePageModel.resume(from: nil, ref: ref()) == nil)
    }

    @Test func aTapPlaysTheEpisodeAndAHardOneOpensOnItsEasiestMoment() throws {
        let page = try #require(SourcePageModel.build(ref: ref(), wire: decode(channelPageJSON(language: "fr")),
                                                      language: .french, learnerLevel: .A2))
        let easy = try #require(page.allEntries.first { $0.videoId == vid(1) })
        #expect(page.playTarget(for: easy, learnerLevel: .A2).startAt == nil, "an easy episode plays from the start")
        let hard = try #require(page.allEntries.first { $0.videoId == vid(2) })
        #expect(hard.moments.first?.start == 300, "the B2 episode's A2 moment is its easiest")
        #expect(page.playTarget(for: hard, learnerLevel: .A2).startAt == 300, "a hard episode opens on its easiest moment")
        #expect(page.playTarget(for: hard, learnerLevel: .B2).startAt == nil, "not hard for a B2 learner")
        let original = page.originalTarget(for: hard)
        #expect(original.video.videoId == hard.videoId)
        #expect(original.startAt == nil && original.moment == nil)
        let upload = try #require(page.allEntries.first { $0.videoId == vid(3) })
        let first = page.playTarget(for: upload, learnerLevel: .A2)
        #expect(first.needsFirstPlay && first.channelId == channel, "a never-played upload is added to the pool on first play")
        let moment = try #require(page.sections.first { $0.style == .moments }?.moments.last)
        #expect(page.playTarget(for: moment).startAt == moment.moment.start)
        #expect(page.playTarget(for: moment).moment == ClipWindow(start: moment.moment.start, end: moment.moment.end))
    }

    @Test func moreUploadsJoinTheLatestListOnce() throws {
        let page = try #require(SourcePageModel.build(ref: ref(), wire: decode(channelPageJSON(language: "fr")),
                                                      language: .french, learnerLevel: .A2))
        let nextJSON = channelPageJSON(language: "fr", more: false)
            .replacingOccurrences(of: vid(3), with: vid(7))
        let next = try #require(SourcePageModel.build(ref: ref(), wire: decode(nextJSON), language: .french, learnerLevel: .A2))
        let merged = page.appending(next)
        let latest = try #require(merged.sections.first { $0.id == "latest" })
        #expect(latest.entries.map(\.videoId) == [vid(3), vid(2), vid(1), vid(4), vid(7)], "only the new upload is added")
        #expect(!merged.canLoadMore)
    }

    @Test func incrementalChannelAppendsOneEpisodeAndKeepsBothMomentsAndResume() throws {
        let firstWire = try decode("""
        {"v":1,"kind":"video","id":"\(channel)","language":"fr","profile":{"name":"Creator C"},
         "episodes":[{"videoId":"\(vid(1))","title":"Episode 1","durationSeconds":1200,"inPool":true,
                      "moments":[{"start":12,"end":25}]},
                     {"videoId":"\(vid(2))","title":"Episode 2","durationSeconds":1200,"inPool":true}],
         "sections":[{"id":"latest","ids":["\(vid(1))","\(vid(2))"]}],
         "pagination":{"state":"more","cursor":"opaque/+?="},"followHandle":{"kind":"channel","ref":"\(channel)"}}
        """)
        let lastWire = try decode("""
        {"v":1,"kind":"video","id":"\(channel)","language":"fr","profile":{"name":"Creator C"},
         "episodes":[{"videoId":"\(vid(1))","title":"Episode 1","durationSeconds":1200,"inPool":true,
                      "moments":[{"start":12,"end":25},{"start":49,"end":60}]},
                     {"videoId":"\(vid(3))","title":"Episode 3","durationSeconds":1200,"inPool":true}],
         "sections":[{"id":"latest","ids":["\(vid(1))","\(vid(3))","\(vid(3))","\(vid(4))"]}],
         "pagination":{"state":"end"},"followHandle":{"kind":"channel","ref":"\(channel)"}}
        """)
        let page = try #require(SourcePageModel.build(ref: ref(), wire: firstWire, language: .french, learnerLevel: .A2,
                                                      opening: clipCard(channelId: channel, clipEnd: 25)))
        let next = try #require(SourcePageModel.build(ref: ref(), wire: lastWire, language: .french, learnerLevel: .A2))
        #expect(firstWire.episodes.count == 2)
        #expect(page.allEntries.count == 2)
        #expect(page.sections.first { $0.id == "latest" }?.entries.count == 2)
        #expect(page.continuation == .more("opaque/+?="))
        #expect(page.eligibleFollowHandle?.ref == channel)
        let classroom = try #require(SourcePageModel.build(ref: ref(), wire: firstWire, language: .french,
                                                           learnerLevel: .A2, scope: .classroom("synthetic-class")))
        #expect(classroom.eligibleFollowHandle == nil)
        let merged = page.appending(next).appending(next)
        let episodes = try #require(merged.sections.first { $0.id == "latest" })
        #expect(lastWire.episodes.count == 2)
        #expect(merged.allEntries.count == 3)
        #expect(episodes.entries.map(\.id) == [vid(1), vid(2), vid(3)])
        #expect(episodes.entries.first?.moments.map(\.start) == [12, 49])
        let moments = try #require(merged.sections.first { $0.style == .moments })
        #expect(moments.moments.map(\.moment.start) == [12, 49])
        let later = try #require(moments.moments.last)
        let target = merged.playTarget(for: later)
        #expect(target.startAt == 49)
        #expect(target.entryCheck == .episode(id: vid(1), moment: ClipWindow(start: 49, end: 60)))
        let resume = try #require(merged.resume)
        #expect(merged.playTarget(for: resume).startAt == 25)
        #expect(merged.continuation == .end)
    }

    @Test func aSingletonAndAnEmptyTransientDeltaHaveDifferentContinuations() throws {
        let singleton = SourcePageWire(kind: "video", id: otherChannel, language: "fr", level: .A2,
                                       profile: SourceProfileWire(name: "Creator D", platform: "youtube"), layout: "shows",
                                       episodes: [SourceEpisodeWire(videoId: vid(1), title: "Episode 1", thumbnailUrl: "",
                                                                    durationSeconds: 240, isShort: false)],
                                       pagination: SourcePagePaginationWire(state: "end"))
        let page = try #require(SourcePageModel.build(ref: ref(id: otherChannel), wire: singleton,
                                                      language: .french, learnerLevel: .A2))
        #expect(singleton.episodes.count == 1)
        #expect(page.allEntries.count == 1)
        #expect(page.sections.first { $0.id == "latest" }?.entries.count == 1)
        #expect(page.continuation == .end)
        #expect(page.eligibleFollowHandle == nil)

        let transient = try decode("""
        {"v":1,"kind":"video","id":"\(otherChannel)","language":"fr","profile":{"name":"Creator D"},
         "pagination":{"state":"unavailable"},"more":false,"followHandle":{"kind":"topic","ref":"12"}}
        """)
        let next = try #require(SourcePageModel.build(ref: ref(id: otherChannel), wire: transient,
                                                      language: .french, learnerLevel: .A2))
        #expect(next.isEmpty)
        #expect(next.eligibleFollowHandle == nil)
        let merged = page.appending(next)
        #expect(merged.allEntries.count == 1)
        #expect(merged.continuation == .unavailable(nil))
        let initial = SourcePageQuery(ref: ref(id: otherChannel), languageCode: "fr", level: .A2,
                                      nativeCode: "en", countryCode: nil, pageVersion: 2)
        let previous = try #require(SourcePageContinuation.more("retry_me").nextQuery(from: initial))
        #expect(merged.continuation.nextQuery(from: initial) == initial)
        #expect(SourcePageContinuation.unavailable("retry_me").nextQuery(from: initial) == previous)
        #expect(page.continuation.nextQuery(from: initial) == nil)
    }

    @Test func incrementalPublisherAppendsArticleRevisionsByWireIDAndKeepsSeriesDistinct() throws {
        func wire(_ source: SourceRef, articles: [String], state: String) throws -> SourcePageWire {
            try decode("""
            {"v":1,"kind":"\(source.kind.rawValue)","id":"\(source.id)","language":"fr",
             "profile":{"name":"Le Phare","platform":"news"},"layout":"articles",
             "articles":[\(articles.joined(separator: ","))],"pagination":\(state)}
            """)
        }
        let publisher = ref(.news, id: "le-phare.example", name: "Le Phare")
        let series = ref(.story, id: "stories.okiri.app", name: "Le Phare")
        let first = try wire(publisher, articles: [articleJSON(1, language: "fr")],
                             state: #"{"state":"more","cursor":"page-2"}"#)
        let last = try wire(publisher, articles: [articleJSON(1, language: "fr"),
                                                 articleJSON(1, language: "fr", level: "B2"),
                                                 articleJSON(2, language: "fr")], state: #"{"state":"end"}"#)
        let page = try #require(SourcePageModel.build(ref: publisher, wire: first, language: .french, learnerLevel: .B1))
        let next = try #require(SourcePageModel.build(ref: publisher, wire: last, language: .french, learnerLevel: .B1))
        #expect(page.canLoadMore)
        let merged = page.appending(next)
        let articles = try #require(merged.sections.first?.articles)
        #expect(articles.map(\.id) == ["news:story1:fr:B1", "news:story1:fr:B2", "news:story2:fr:B1"])
        #expect(articles.map(\.newsCredit?.summaryLevel) == [.B1, .B2, .B1])
        #expect(!merged.canLoadMore)
        #expect(SourcePageModel.build(ref: series, wire: first, language: .french, learnerLevel: .B1) == nil)
    }

    @Test func incrementalRequestPreservesOpaqueCursorsAndLegacyMore() throws {
        let query = SourcePageQuery(ref: ref(), languageCode: "fr", level: .B1, nativeCode: "en",
                                    countryCode: nil, pageVersion: SourcePageWire.incrementalVersion)
        let cursor = "opaque/+?=&"
        let page2 = try #require(SourcePageContinuation.more(cursor).nextQuery(from: query))
        let queryItems = Dictionary(uniqueKeysWithValues: SourcePageRequests.queryItems(page2)
            .compactMap { item in item.value.map { (item.name, $0) } })
        #expect(queryItems["pageVersion"] == "2")
        #expect(queryItems["cursor"] == cursor)
        #expect(queryItems["more"] == nil)
        let legacy = try #require(SourcePageContinuation.legacyMore.nextQuery(from: query))
        #expect(SourcePageRequests.queryItems(legacy).contains(URLQueryItem(name: "more", value: "1")))
        #expect(SourcePageRequests.queryItems(legacy).allSatisfy { $0.name != "pageVersion" && $0.name != "cursor" })
        let malformed = try decode("""
        {"v":1,"kind":"video","id":"\(channel)","language":"fr","profile":{},
         "more":true,"pagination":{"state":"more"}}
        """)
        #expect(SourcePageContinuation(wire: malformed, kind: .video) == .unavailable(nil))
    }

    // MARK: - Text, requests, answers

    @Test func theTextIsPlainEnglishUICopy() {
        #expect(SourcePageText.compact(980) == "980" && SourcePageText.compact(12_345) == "12.3K")
        #expect(SourcePageText.compact(1_000_000) == "1M" && SourcePageText.compact(2_450_000_000) == "2.4B")
        #expect(SourcePageText.followers(1, platform: "okiri") == "1 follower")
        #expect(SourcePageText.duration(245) == "4:05" && SourcePageText.duration(3723) == "1:02:03")
        #expect(SourcePageText.moments(0) == nil && SourcePageText.moments(1) == "1 moment" && SourcePageText.moments(3) == "3 moments")
        #expect(SourcePageText.monogram("Okiri Stories") == "OS" && SourcePageText.monogram("—") == "?")
        #expect(SourcePageText.covers([]) == nil && SourcePageText.covers([.music]) == "Covers Music")
        #expect(SourcePageText.levelRange(nil, isArticles: false, learnerLevel: .A2) == nil)
        #expect(SourcePageText.platformLabel("okiri") == "By Okiri")
    }

    @Test func theRequestNamesTheSourceLanguageLevelAndNothingAboutTheLearner() {
        for language in languages {
            let q = SourcePageQuery(ref: ref(), languageCode: language.code, level: .B1, nativeCode: "en", countryCode: "fr", more: true)
            let items = Dictionary(uniqueKeysWithValues: SourcePageRequests.queryItems(q).map { ($0.name, $0.value ?? "") })
            #expect(items == ["kind": "video", "id": channel, "lang": language.code, "level": "B1", "native": "en",
                              "country": "FR", "more": "1"])
            let quiet = SourcePageQuery(ref: ref(.official, id: "news.okiri.app"), languageCode: language.code, level: .A1,
                                        nativeCode: language.code, countryCode: "Europe", more: false)
            #expect(Set(SourcePageRequests.queryItems(quiet).map(\.name)) == ["kind", "id", "lang", "level"])
            let body = SourcePageRequests.playBody(videoId: vid(3), channelId: channel, languageCode: language.code)
            #expect(body["action"] as? String == "play" && body["language"] as? String == language.code)
        }
    }

    @Test func eligibilityChecksPreserveExactArticleAndMomentIdentity() {
        let source = ref(.news, id: "le-phare.example")
        let query = SourcePageQuery(ref: source, languageCode: "fr", level: .B1, nativeCode: "en", countryCode: "FR",
                                    more: true, cursor: "unused")
        let article = SourcePageRequests.entryQueryItems(query, entry: .article(id: "news:story1:fr:B1"))
        #expect(article.contains(URLQueryItem(name: "entryId", value: "article:news:story1:fr:B1")))
        #expect(article.contains(URLQueryItem(name: "pageVersion", value: "2")))
        #expect(article.allSatisfy { $0.name != "cursor" && $0.name != "more" })
        let moment = SourcePageRequests.entryQueryItems(query, entry: .episode(id: vid(1), moment: .init(start: 49, end: 60)))
        #expect(moment.contains(URLQueryItem(name: "entryId", value: "episode:\(vid(1))")))
        #expect(moment.contains(URLQueryItem(name: "start", value: "49.0")))
        #expect(moment.contains(URLQueryItem(name: "end", value: "60.0")))
        let allowed = Data(#"{"status":"available"}"#.utf8)
        #expect(SourcePageAnswers.entryAvailable(status: 200, data: allowed))
        #expect(!SourcePageAnswers.entryAvailable(status: 404, data: allowed))
        #expect(!SourcePageAnswers.entryAvailable(status: 200, data: Data("{}".utf8)))
    }

#if DEBUG
    @Test func injectedCreatorPagesDeliverBothMomentsAndModelPlaybackRecovery() async throws {
        let source = ref(id: "UCabcdefghijklmnopqrstuv")
        let query = SourcePageQuery(ref: source, languageCode: "fr", level: .A2, nativeCode: "en", countryCode: nil,
                                    pageVersion: SourcePageWire.incrementalVersion)
        let sources = SourcePageSearchFixture.sources
        let installId = "synthetic-source-fixture"
        guard case .page(let firstWire) = await sources.page(query, installId: installId) else {
            Issue.record("The creator fixture first page should be present")
            return
        }
        let first = try #require(SourcePageModel.build(ref: source, wire: firstWire, language: .french, learnerLevel: .A2))
        let secondQuery = try #require(first.continuation.nextQuery(from: query))
        guard case .page(let nextWire) = await sources.page(secondQuery, installId: installId) else {
            Issue.record("The continuation should return the creator's second page")
            return
        }
        let next = try #require(SourcePageModel.build(ref: source, wire: nextWire, language: .french, learnerLevel: .A2))
        let page = first.appending(next)
        #expect(first.allEntries.count == 2)
        #expect(page.allEntries.map(\.videoId) == ["SRCFIX00001", "SRCFIX00002", "SRCFIX00003"])
        #expect(page.continuation == .end)
        #expect(await sources.page(secondQuery, installId: installId) == .page(nextWire))
        #expect(page.appending(next).allEntries == page.allEntries)
        let moments = try #require(page.sections.first { $0.style == .moments }?.moments)
        #expect(moments.map(\.moment.start) == [12, 49])
        let episode = try #require(page.allEntries.first { $0.videoId == "SRCFIX00001" })
        let full = page.playTarget(for: episode, learnerLevel: .A2)
        #expect(full.startAt == nil && full.moment == nil && !full.needsFirstPlay)
        #expect(await sources.entryAvailable(full.entryCheck, on: query, installId: installId))
        for moment in moments {
            let selected = page.playTarget(for: moment)
            #expect(selected.video.videoId == full.video.videoId)
            #expect(selected.startAt == moment.moment.start)
            #expect(await sources.entryAvailable(selected.entryCheck, on: query, installId: installId))
        }
        #expect(!(await sources.entryAvailable(.episode(id: "SRCFIX00002", moment: nil), on: query, installId: installId)))
        let upload = try #require(page.allEntries.first { $0.id == "SRCFIX00003" })
        let firstPlay = page.playTarget(for: upload, learnerLevel: .A2)
        #expect(firstPlay.needsFirstPlay)
        #expect(await sources.entryAvailable(firstPlay.entryCheck, on: query, installId: installId))
        let outcome = await sources.firstPlay(videoId: upload.id, channelId: source.id, languageCode: "fr",
                                              installId: installId)
        #expect(outcome == .refused && !outcome.mayPlay)
    }
#endif

    @Test func aClassroomPageDoesNotUseTheLivePublicEndpoint() async {
        let query = SourcePageQuery(ref: ref(), languageCode: "fr", level: .B1, nativeCode: "en", countryCode: nil,
                                    pageVersion: SourcePageWire.incrementalVersion, scope: .classroom("synthetic-class"))
        #expect(await LiveSourcePageSources().page(query, installId: "fixture-install") == .noPage)
    }

    @Test func answersReadAsPagesLimitsAndFirstPlays() throws {
        let data = Data(channelPageJSON(language: "fr").utf8)
        if case .page(let wire) = SourcePageAnswers.page(status: 200, data: data) { #expect(wire.id == channel) } else {
            Issue.record("a 200 is a page")
        }
        #expect(SourcePageAnswers.page(status: 200, data: Data("{}".utf8)) == .unavailable)
        #expect(SourcePageAnswers.page(status: 400, data: Data(), hasCursor: true) == .invalidCursor)
        #expect(SourcePageAnswers.page(status: 403, data: Data()) == .noPage)
        #expect(SourcePageAnswers.page(status: 404, data: Data()) == .noPage)
        #expect(SourcePageAnswers.page(status: 429, data: Data()) == .limited)
        #expect(SourcePageAnswers.page(status: 503, data: Data()) == .unavailable)
        #expect(SourcePageAnswers.firstPlay(status: 200, data: Data()) == .ready)
        #expect(SourcePageAnswers.firstPlay(status: 422, data: Data()) == .refused && !SourceFirstPlay.refused.mayPlay)
        #expect(SourcePageAnswers.firstPlay(status: 429, data: Data()).mayPlay, "a limit never stops the video playing")
    }

    // MARK: - FeedModel: the light taste signal, the event and Follow

    @Test func openingAPageIsALightTasteSignalAndAContractEvent() async throws {
        let store = EngineFixtures.store()
        let model = FeedModel(store: store, seed: 5)
        let card = clipCard(channelId: channel)
        let before = TasteEffect.of(.openedSource, fit: .unknown)
        let follow = TasteEffect.of(.followed, fit: .unknown)
        #expect(before.topic > 0 && before.topic < follow.topic, "lighter than a follow")
        #expect(before.creator > 0 && before.creator < 1)
        #expect(FeedCardAction(FeedSignal.openedSource) == nil, "not a card action")
        let pendingBefore = store.telemetry.pendingEvents.count
        model.openedSourcePage(ref(), from: card, origin: .card, layout: .shows, resumed: true, now: now)
        let events = Array(store.telemetry.pendingEvents.dropFirst(pendingBefore))
        let opened = try #require(events.first { $0.name == "source_page_open" })
        #expect(opened.properties["kind"] == .string("video") && opened.properties["from"] == .string("card"))
        #expect(opened.properties["layout"] == .string("shows") && opened.properties["resumed"] == .bool(true))
        #expect(opened.properties["itemId"] != nil)
        let contract = try FeedContractFixtures.eventsContract()
        let wire = try JSONDecoder().decode([String: WireJSON].self, from: JSONEncoder().encode(opened))
        #expect(TelemetryContractCheck.problems(wire, contract: contract).isEmpty)
        // From a card of another source: the event, but no taste signal on that card.
        model.openedSourcePage(ref(id: otherChannel), from: card, origin: .card, layout: nil, resumed: false, now: now)
        let other = try #require(store.telemetry.pendingEvents.last { $0.name == "source_page_open" })
        #expect(other.properties["itemId"] == nil)
    }

    @Test func sourcePageTasteAndFollowStayInTheQualifiedActivation() async throws {
        let store = AppStore(persistence: nil, languageRegistry: languages, allowsSyntheticLanguages: true)
        let card = clipCard(channelId: channel)
        let model = FeedModel(store: store, sources: FeedSources(
            fetch: { _ in FeedSourceBatch(items: [card]) }, transcript: { _ in .noCaptions }
        ), seed: 6)
        model.firstCardBudgetMs = 0
        await model.load(now: now)
        let composed = try #require(model.item(id: card.id))
        model.cardDidAppear(composed, awaitingFrame: true, now: now)
        let beforeUnqualifiedOpen = store.feedTaste
        model.openedSourcePage(ref(), from: composed, origin: .card, layout: .shows, resumed: false, now: now)
        #expect(store.feedTaste == beforeUnqualifiedOpen)
        model.cardPlaybackBecameUseful(composed, now: now)
        let qualifiedAt = now.addingTimeInterval(1)
        model.cardVisibilityChanged(composed, visibleShare: 1, now: qualifiedAt)
        let beforeQualifiedOpen = store.feedTaste
        model.openedSourcePage(ref(), from: composed, origin: .card, layout: .shows, resumed: false, now: qualifiedAt)
        #expect(store.feedTaste != beforeQualifiedOpen)

        let page = try #require(SourcePageModel.build(ref: ref(), wire: decode(channelPageJSON(language: "fr")),
                                                      language: .french, learnerLevel: .A2))
        #expect(model.toggleFollowSource(page, opening: composed, now: qualifiedAt) == .followed)
        try #require(store.switchTargetLanguage(to: "xx", now: qualifiedAt))
        try #require(store.switchTargetLanguage(to: "fr", now: qualifiedAt))
        let taste = store.feedTaste
        #expect(!model.isFollowingSource(page))
        #expect(model.toggleFollowSource(page, opening: composed, now: qualifiedAt) == nil)
        model.openedSourcePage(ref(), from: composed, origin: .card, layout: .shows, resumed: false, now: qualifiedAt)
        #expect(store.feedTaste == taste)
        let newFeed = FeedModel(store: store, seed: 6)
        #expect(newFeed.isFollowingSource(page))
    }

    @Test func followFromThePageUsesTheFollowList() throws {
        let store = EngineFixtures.store()
        let model = FeedModel(store: store, seed: 6)
        let page = try #require(SourcePageModel.build(ref: ref(), wire: decode(channelPageJSON(language: "fr")),
                                                      language: .french, learnerLevel: .A2))
        #expect(!model.isFollowingSource(page))
        #expect(model.toggleFollowSource(page, opening: nil, now: now) == .followed)
        #expect(model.isFollowingSource(page))
        let followEvent = try #require(store.telemetry.pendingEvents.last { $0.name == "follow" })
        #expect(followEvent.properties["surface"] == .string("source_page"))
        let contract = try FeedContractFixtures.eventsContract()
        let wire = try JSONDecoder().decode([String: WireJSON].self, from: JSONEncoder().encode(followEvent))
        #expect(TelemetryContractCheck.problems(wire, contract: contract).isEmpty)
        #expect(model.toggleFollowSource(page, opening: nil, now: now) == nil)
        #expect(!model.isFollowingSource(page))
        let q = model.sourcePageQuery(for: ref(), more: true)
        #expect(q.languageCode == model.language.code && q.level == store.learnerLevel && q.more)
    }
}
