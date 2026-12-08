//
//  PlaybackAvailabilityTests.swift
//  OkiriTests
//
//  Unavailable videos are never displayed (docs/unavailable-videos.md), and scrolling
//  is instant: the player error codes, the device country, the player pool plan (which
//  cards hold one of the reusable players, and which player each gets), the
//  swipe-to-first-frame clock, the device's unplayable list (never shown again, sent as
//  exclusions, kept across a reset and a relaunch) and the feed dropping a refused card
//  without a taste signal, with one `playback_unavailable` report per video.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct PlaybackAvailabilityTests {
    private let t0 = EngineFixtures.now

    private func short(_ id: String) -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        return FeedItem(id: "yt:\(videoId)", kind: .short, topic: .music, level: nil, title: "t-\(id)",
                        source: FeedSource(creator: "c-\(id)", platform: .youtube, url: nil),
                        video: FeedVideo(videoId: videoId, durationSeconds: 40, isShort: true, thumbnailUrl: "",
                                         isTargetLanguageAudio: true, requiresTargetTranscript: false))
    }

    private func news(_ id: String) -> FeedItem {
        FeedItem(id: "news:\(id)", kind: .news, topic: .news, level: .A1, title: "t-\(id)",
                 source: FeedSource(creator: "outlet-\(id)", platform: .news, url: nil))
    }

    // MARK: - Codes and country

    @Test func everyDocumentedCodeHasAReasonAndUnknownCodesStillRead() {
        #expect(PlaybackAvailability.knownCodes == [2, 5, 100, 101, 150, 153])
        for code in PlaybackAvailability.knownCodes {
            #expect(!PlaybackAvailability.reason(for: code).hasPrefix("player error"), "\(code)")
        }
        #expect(PlaybackAvailability.reason(for: 999) == "player error 999")
        #expect(PlaybackFailure(videoId: "abcdefghijk", code: 150).reason.contains("embedding"))
    }

    @Test func countryCodesAreAlpha2UpperCased() {
        #expect(PlaybackAvailability.countryCode("us") == "US")
        #expect(PlaybackAvailability.countryCode(" fr ") == "FR")
        #expect(PlaybackAvailability.countryCode("XX") == nil)
        #expect(PlaybackAvailability.countryCode("USA") == nil)
        #expect(PlaybackAvailability.countryCode("1A") == nil)
        #expect(PlaybackAvailability.countryCode(nil) == nil)
        #expect(PlaybackAvailability.deviceCountry(Locale(identifier: "en_US")) == "US")
        #expect(PlaybackAvailability.isVideoId("abcdefghijk") && !PlaybackAvailability.isVideoId("abc"))
    }

    // MARK: - Player pool plan

    @Test func thePoolHoldsTheCardOnScreenTheNextAndThePrevious() {
        let items = [short("a"), short("b"), news("n"), short("c"), short("d"), short("e")]
        let wanted = FeedPlayerPoolPlan.wanted(in: items, currentIndex: 1, capacity: 3, ahead: 2)
        #expect(wanted.map(\.id) == [items[1].id, items[3].id, items[0].id], "on screen, next video (skipping news), previous")
        #expect(wanted.map(\.role) == [.current, .next, .previous])
        #expect(wanted.map(\.primes) == [true, true, false])
        let roomy = FeedPlayerPoolPlan.wanted(in: items, currentIndex: 1, capacity: 4, ahead: 2)
        #expect(roomy.map(\.id) == [items[1].id, items[3].id, items[0].id, items[4].id], "a fourth slot cues the card after next")
        #expect(roomy.last?.role == .ahead && roomy.last?.primes == false)
    }

    @Test func onANonVideoCardThePoolPreloadsAhead() {
        let items = [short("a"), news("n"), short("b"), short("c")]
        let wanted = FeedPlayerPoolPlan.wanted(in: items, currentIndex: 1, capacity: 3, ahead: 2)
        #expect(wanted.map(\.id) == [items[2].id, items[0].id, items[3].id])
        #expect(wanted.map(\.role) == [.next, .previous, .ahead])
        #expect(FeedPlayerPoolPlan.wanted(in: [], currentIndex: 0).isEmpty)
        #expect(FeedPlayerPoolPlan.wanted(in: items, currentIndex: 9, capacity: 3).first?.id == items[3].id, "an index past the end clamps")
    }

    @Test func aClipWithoutAWindowWaitsForOne() {
        let clip = FeedItem(id: "yt:clipvideo00", kind: .clip, topic: .music, level: nil, title: "t-clip",
                            source: FeedSource(creator: "c-clip", platform: .youtube, url: nil),
                            video: FeedVideo(videoId: "clipvideo00", durationSeconds: 600, isShort: false, thumbnailUrl: "",
                                             isTargetLanguageAudio: true, requiresTargetTranscript: false))
        let items = [short("a"), clip, short("b")]
        #expect(FeedPlayerPoolPlan.wanted(in: items, currentIndex: 0, capacity: 3).map(\.id) == [items[0].id, items[2].id],
                "no window yet: the clip would start at 0:00")
    }

    @Test func aSwipeKeepsEveryStillWantedPlayerAndReusesTheFreedOne() {
        // On b: [b, c, a]. Swipe to c: c stays in its slot (already primed), b stays (now previous),
        // a's slot is reused for d (next).
        let slots: [String?] = ["b", "c", "a"]
        #expect(FeedPlayerPoolPlan.assign(wanted: ["c", "d", "b"], slots: slots, capacity: 3) == ["b", "c", "d"])
        #expect(FeedPlayerPoolPlan.assign(wanted: ["x"], slots: [], capacity: 3) == ["x"], "slots grow with demand")
        #expect(FeedPlayerPoolPlan.assign(wanted: ["x", "y", "z", "w"], slots: [], capacity: 3) == ["x", "y", "z"],
                "never past capacity, most important first")
        #expect(FeedPlayerPoolPlan.assign(wanted: [], slots: ["a", "b"], capacity: 3) == [nil, nil],
                "players nobody wants stay warm, empty")
        #expect(FeedPlayerPoolPlan.assign(wanted: ["b"], slots: ["a", "b", nil], capacity: 3) == [nil, "b", nil])
    }

    // MARK: - Poster

    @Test func theVideoShowsOnlyFromItsFirstFrameAndNeverOnceRefused() {
        #expect(!FeedPlayerPolicy.showsVideo(hasFrame: false, failed: false), "the poster until a real frame")
        #expect(FeedPlayerPolicy.showsVideo(hasFrame: true, failed: false))
        #expect(!FeedPlayerPolicy.showsVideo(hasFrame: true, failed: true), "YouTube's error page is never shown")
        #expect(FeedPlayerPolicy.showsSpinner(shouldPlay: true, hasFrame: false, failed: false))
        #expect(!FeedPlayerPolicy.showsSpinner(shouldPlay: false, hasFrame: false, failed: false), "a neighbour shows its poster")
        #expect(!FeedPlayerPolicy.showsSpinner(shouldPlay: true, hasFrame: true, failed: false), "a primed card: no spinner")
        #expect(!FeedPlayerPolicy.showsSpinner(shouldPlay: true, hasFrame: false, failed: true))
    }

    // MARK: - Swipe to first frame

    @Test func theFirstFrameClockTimesOneSwipeOnce() {
        var clock = FeedFirstFrameClock()
        clock.cardShown("yt:a", at: t0, preloaded: true)
        #expect(clock.playing("yt:b", at: t0.addingTimeInterval(0.1)) == nil, "another card's player")
        let measured = clock.playing("yt:a", at: t0.addingTimeInterval(0.18))
        #expect(measured?.milliseconds == 180 && measured?.preloaded == true)
        #expect(clock.playing("yt:a", at: t0.addingTimeInterval(1)) == nil, "once per appearance")
        clock.cardShown("yt:c", at: t0, preloaded: false)
        clock.cancel()
        #expect(clock.playing("yt:c", at: t0.addingTimeInterval(0.2)) == nil, "a card that left reports nothing")
        clock.cardShown("yt:d", at: t0, preloaded: false)
        #expect(clock.playing("yt:d", at: t0.addingTimeInterval(Double(Tuning.feedFirstFrameMaxMilliseconds) / 1000 + 1)) == nil,
                "a paused or backgrounded wait is not a load time")
    }

    // MARK: - The device's unplayable list

    @Test func anUnplayableVideoIsNeverAllowedAgainAndSurvivesAResetAndARelaunch() throws {
        var taste = FeedTaste()
        let item = short("gone")
        #expect(taste.allows(item))
        taste.markUnplayable(videoId: item.video!.videoId)
        taste.markUnplayable(videoId: item.video!.videoId)
        #expect(!taste.allows(item))
        #expect(taste.unplayableVideoIds == [item.video!.videoId], "no duplicates")
        taste.reset()
        #expect(!taste.allows(item), "a taste reset does not bring an unavailable video back")
        let decoded = try JSONDecoder().decode(FeedTaste.self, from: JSONEncoder().encode(taste))
        #expect(decoded.isUnplayable(videoId: item.video!.videoId))
        #expect(try JSONDecoder().decode(FeedTaste.self, from: Data("{}".utf8)).unplayableVideoIds.isEmpty, "older saves load")
    }

    @Test func theUnplayableListIsCappedNewestKept() {
        var taste = FeedTaste()
        for i in 0..<(Tuning.feedUnplayableCap + 5) { taste.markUnplayable(videoId: "v\(i)") }
        #expect(taste.unplayableVideoIds.count == Tuning.feedUnplayableCap)
        #expect(taste.unplayableVideoIds.last == "v\(Tuning.feedUnplayableCap + 4)")
        #expect(!taste.isUnplayable(videoId: "v0"))
    }

    @Test func unplayableVideosAreSentAsExclusionsRightAfterTheHeldCards() {
        var taste = FeedTaste()
        taste.markUnplayable(videoId: "aaaaaaaaaaa")
        taste.markUnplayable(videoId: "bbbbbbbbbbb")
        taste.markSeen("yt:ccccccccccc")
        #expect(PoolFeedRequests.unplayableExclusions(taste) == ["yt:bbbbbbbbbbb", "yt:aaaaaaaaaaa"])
        let store = EngineFixtures.store()
        store.feedTaste = taste
        let inputs = store.poolFeedInputs(language: FeedLanguage.french, requestId: "r", held: ["yt:held0000000"], now: t0)
        #expect(Array(inputs.exclude.prefix(4)) == ["yt:held0000000", "yt:bbbbbbbbbbb", "yt:aaaaaaaaaaa", "yt:ccccccccccc"])
    }

    // MARK: - The feed drops a refused card

    private func sources(_ items: [FeedItem]) -> FeedSources {
        FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                if request.page == 0 { batch.items = items }
                return batch
            },
            transcript: { _ in .noCaptions }
        )
    }

    @Test func aRefusedCardLeavesTheFeedIsRememberedAndReportedOnce() async throws {
        let store = EngineFixtures.store()
        let transport = StubTelemetryTransport()
        let ids = TelemetryIds()
        store.telemetry.transport = { await transport.send($0) }
        store.telemetry.makeId = { ids.next() }
        store.telemetry.flushScheduler = { _, _ in }
        let cards = (0..<8).map { short("s\($0)") }
        let model = FeedModel(store: store, language: FeedLanguage.french, sources: sources(cards), seed: 4)
        await model.load(now: t0)
        let videos = model.items.filter { $0.video != nil }
        try #require(videos.count >= 3)
        let onScreen = videos[0], ahead = videos[2]
        model.cardDidAppear(onScreen, now: t0)
        let tasteBefore = store.feedTaste.learnedTopics

        // The card on screen fails (the view has already moved on), then a preloaded one ahead.
        model.playbackUnavailable(onScreen, code: 150, preloaded: false, now: t0.addingTimeInterval(1))
        model.playbackUnavailable(ahead, code: 100, preloaded: true, now: t0.addingTimeInterval(2))
        model.playbackUnavailable(ahead, code: 100, preloaded: true, now: t0.addingTimeInterval(3))   // reported again: once
        #expect(model.item(id: onScreen.id) == nil && model.item(id: ahead.id) == nil)
        #expect(store.feedTaste.isUnplayable(videoId: onScreen.video!.videoId))
        #expect(store.feedTaste.isUnplayable(videoId: ahead.video!.videoId))
        #expect(store.feedTaste.learnedTopics == tasteBefore, "no taste signal: the learner did nothing")

        // Leaving the failed card records no exit for it.
        model.cardDidDisappear(onScreen, watchedSeconds: 0, now: t0.addingTimeInterval(4))
        _ = await store.telemetry.flush(now: t0.addingTimeInterval(60))
        let events = transport.events
        let reports = events.filter { $0.name == "playback_unavailable" }
        #expect(reports.count == 2)
        #expect(reports.first?.properties["code"] == .int(150))
        #expect(reports.first?.properties["surface"] == .string("feed"))
        #expect(reports.last?.properties["preloaded"] == .bool(true))
        #expect(!events.contains { $0.name == "feed_card_exit" && $0.properties["itemId"] == .string(onScreen.id) })
        let contract = try FeedContractFixtures.eventsContract()
        try TelemetryContractCheck.expectConforming(transport.batches, contract: contract, language: "fr")
    }

    @Test func theFirstFrameReachesTelemetry() async throws {
        let store = EngineFixtures.store()
        let transport = StubTelemetryTransport()
        store.telemetry.transport = { await transport.send($0) }
        store.telemetry.flushScheduler = { _, _ in }
        let model = FeedModel(store: store, language: FeedLanguage.french, sources: sources([short("f")]), seed: 1)
        model.playbackFirstFrame(short("f"), milliseconds: 240, preloaded: true, now: t0)
        _ = await store.telemetry.flush(now: t0.addingTimeInterval(60))
        let frame = try #require(transport.events.first { $0.name == "playback_first_frame" })
        #expect(frame.properties["ms"] == .int(240) && frame.properties["preloaded"] == .bool(true))
    }
}
