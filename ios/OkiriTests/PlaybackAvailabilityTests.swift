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

    private func short(_ id: String, title: String? = nil) -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        return FeedItem(id: "yt:\(videoId)", kind: .short, topic: .music, level: nil, title: title ?? "t-\(id)",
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

    @Test func preparationLooksPastInterveningNonVideoPosts() {
        let items = [short("a"), news("n"), news("m"), short("b"), news("p"), short("c"), short("d")]
        let targets = FeedPlayerPoolPlan.preparationTargets(in: items, currentIndex: 0)
        #expect(targets.map(\.id) == [items[0].id, items[3].id, items[5].id])
        #expect(FeedPlayerPoolPlan.preparationTargets(in: items, currentIndex: 1).map(\.id)
                == [items[3].id, items[5].id])
        #expect(FeedPlayerPoolPlan.preparationTargets(in: [], currentIndex: 0).isEmpty)
        #expect(FeedPlayerPoolPlan.wanted(in: items, currentIndex: 3).map(\.role) == [.current, .next, .previous])
    }

    @Test func aConfirmedMissYieldsToACaptionedUpcomingPostOnly() async throws {
        let cards = (0..<8).map { short("s\($0)") }
        let replies = FeedCaptionFixture()
        let store = EngineFixtures.store()
        let model = FeedModel(store: store, sources: FeedSources(fetch: { _ in
            FeedSourceBatch(items: cards)
        }, transcript: { _ in .noCaptions }, captions: { videoID, _ in
            await replies.result(videoID)
        }), seed: 4)
        var config = RemoteConfig.defaults
        config.storeMode = false
        model.remoteConfig = { [config] in config }
        model.connectivity = .unmetered
        await model.load(now: t0)
        let videos = model.items.filter { $0.kind.isVideo }
        try #require(videos.count >= 3)
        let current = videos[0], missing = videos[1], captioned = videos[2]
        model.pageSettled(on: current.id)
        await replies.setCaptioned(try #require(captioned.video?.videoId))
        await model.prepareClip(for: current)
        await model.prepareClip(for: missing)
        model.preferCaptionedVideos(after: current.id)
        #expect(model.item(id: missing.id) != nil, "wait for a confirmed alternative")
        await model.prepareClip(for: captioned)
        model.preferCaptionedVideos(after: current.id)
        #expect(model.item(id: current.id) != nil)
        #expect(model.item(id: missing.id) == nil)
        #expect(model.subtitle(for: captioned, at: 1)?.text == "Bonjour")
        #expect(store.feedTaste.unplayableVideoIds.isEmpty)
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

    @Test func aPreloadedReturnRefusalPreservesShownCardsAndEarnsNoCredit() async throws {
        let store = EngineFixtures.store()
        let model = FeedModel(store: store, sources: sources((0..<6).map { short("return-\($0)") }), seed: 4)
        model.firstCardBudgetMs = 0
        await model.load(now: t0)
        let videos = model.items.filter { $0.kind.isVideo }
        try #require(videos.count >= 3)
        let visible = videos[0]
        let preloaded = videos[2]
        model.cardDidAppear(visible, awaitingFrame: true, now: t0)
        model.cardPlaybackBecameUseful(visible, now: t0)
        let afterDwell = t0.addingTimeInterval(1)
        model.cardVisibilityChanged(visible, visibleShare: 1, now: afterDwell)
        let firstShown = try #require(model.items.firstIndex { $0.id == visible.id })
        let shownPrefix = Array(model.items.prefix(firstShown + 1))
        let learnedTopics = store.feedTaste.learnedTopics
        let concepts = store.concepts
        let gaps = store.gaps

        let playback = try #require(FeedReturnPlaybackTarget(item: preloaded))
        let request = FeedScopedReturn(id: UUID(), scope: model.followScope, itemID: preloaded.id, expectedPlayback: playback)
        #expect(model.stageReturn(request) == preloaded.id)
        var offers: [FeedQualifiedReturn] = []
        model.onQualifiedReturn = {
            offers.append($0)
            return true
        }
        model.playbackUnavailable(preloaded, code: 150, preloaded: true, now: afterDwell)
        model.cardPlaybackBecameUseful(preloaded, now: afterDwell.addingTimeInterval(1))
        model.cardDidDisappear(preloaded, watchedSeconds: 0, now: afterDwell.addingTimeInterval(2))

        #expect(model.item(id: preloaded.id) == nil && model.stageReturn(request) == nil)
        #expect(Array(model.items.prefix(shownPrefix.count)) == shownPrefix)
        #expect(model.hasQualifiedImpression(visible) && !model.hasQualifiedImpression(preloaded))
        #expect(!store.feedTaste.hasSeen(preloaded.id) && store.feedTaste.learnedTopics == learnedTopics)
        #expect(store.concepts == concepts && store.gaps == gaps)
        #expect(offers.isEmpty && model.flushWatchCredit(now: t0.addingTimeInterval(60)) == 0)
    }

    @Test func aVisibleVideoWithoutAFrameLeavesWithoutTasteOrCredit() async throws {
        let store = EngineFixtures.store()
        let cards = [short("timeout"), short("working"), short("preload")]
        let model = FeedModel(store: store, sources: sources(cards), seed: 4)
        model.firstCardBudgetMs = 0
        await model.load(now: t0)
        let failed = try #require(model.item(id: cards[0].id))
        let working = try #require(model.item(id: cards[1].id))
        let preload = try #require(model.item(id: cards[2].id))
        var qualified: [FeedQualifiedImpression] = []
        model.onQualifiedImpression = { qualified.append($0) }
        model.playbackUnavailable(preload, code: 150, preloaded: true, now: t0)
        model.cardDidAppear(failed, awaitingFrame: true, now: t0)
        model.cardVisibilityChanged(failed, visibleShare: 1, now: t0.addingTimeInterval(31))
        model.playbackUnavailable(failed, code: nil, preloaded: false, now: t0.addingTimeInterval(31))
        model.cardDidDisappear(failed, watchedSeconds: 0, now: t0.addingTimeInterval(31))
        #expect(model.item(id: failed.id) == nil && model.item(id: preload.id) == nil)
        #expect(store.feedTaste.isUnplayable(videoId: try #require(preload.video?.videoId)))
        #expect(!store.feedTaste.isUnplayable(videoId: try #require(failed.video?.videoId)))
        #expect(!store.feedTaste.hasSeen(failed.id) && !store.feedTaste.hasSeen(preload.id))
        #expect(qualified.isEmpty && model.flushWatchCredit(now: t0.addingTimeInterval(60)) == 0)

        model.cardDidAppear(working, awaitingFrame: true, now: t0.addingTimeInterval(32))
        model.cardPlaybackBecameUseful(working, now: t0.addingTimeInterval(32.2))
        model.cardVisibilityChanged(working, visibleShare: 1, now: t0.addingTimeInterval(32.5))
        #expect(qualified.map(\.itemID) == [working.id])
        #expect(store.feedTaste.hasSeen(working.id))
    }

    @Test func pauseAndReconnectPreserveOnlyTheQualifiedForegroundExposure() async throws {
        let store = EngineFixtures.store()
        let card = short("reconnect")
        let model = FeedModel(store: store, sources: sources([card]), seed: 4)
        model.firstCardBudgetMs = 0
        await model.load(now: t0)
        let item = try #require(model.item(id: card.id))
        var qualified: [FeedQualifiedImpression] = []
        model.onQualifiedImpression = { qualified.append($0) }
        model.cardDidAppear(item, awaitingFrame: true, now: t0)
        model.cardPlaybackBecameUseful(item, now: t0)
        model.playbackDidStart(now: t0)
        model.cardPlaybackNeedsAnotherFrame(item, now: t0.addingTimeInterval(0.1))
        model.playbackDidStop(now: t0.addingTimeInterval(0.1))
        let reconnect = t0.addingTimeInterval(180)
        model.cardVisibilityChanged(item, visibleShare: 1, now: reconnect)
        #expect(qualified.isEmpty)
        model.cardPlaybackBecameUseful(item, now: reconnect)
        model.playbackDidStart(now: reconnect)
        model.cardVisibilityChanged(item, visibleShare: 1, now: reconnect.addingTimeInterval(0.3))
        model.playbackDidStop(now: reconnect.addingTimeInterval(60))
        #expect(qualified.map(\.itemID) == [item.id])
        #expect(model.flushWatchCredit(now: reconnect.addingTimeInterval(120)) == 1)
    }

    @Test func offlinePreparationAndPlayerErrorsLeaveTheCachedCardRetryable() async throws {
        let store = EngineFixtures.store()
        let item = short("offline")
        let model = FeedModel(store: store, sources: sources([item]), seed: 4)
        model.firstCardBudgetMs = 0
        await model.load(now: t0)
        let card = try #require(model.item(id: item.id))
        model.connectivity = .offline
        await model.prepareClip(for: card)
        #expect(model.preparationState(for: card) == nil)
        model.playbackUnavailable(card, code: 100, preloaded: false, now: t0)
        #expect(model.item(id: item.id) != nil)
        #expect(!store.feedTaste.hasSeen(card.id))
        model.connectivity = .metered
        await model.prepareClip(for: card)
        #expect(model.preparationState(for: card) == .ready)
        model.playbackUnavailable(card, code: 100, preloaded: false, now: t0)
        #expect(model.item(id: item.id) == nil)
    }

    @Test func aFailedPreloadRetriesWhenTheCardArrivesAndKeepsTimestampOnlyLines() async throws {
        let cards = (0..<8).map { short("r\($0)") }
        let replies = FeedCaptionFixture()
        let model = FeedModel(store: EngineFixtures.store(), sources: FeedSources(fetch: { _ in
            FeedSourceBatch(items: cards)
        }, transcript: { id in await replies.result(id) }), seed: 4)
        var config = RemoteConfig.defaults
        config.storeMode = false
        model.remoteConfig = { [config] in config }
        model.connectivity = .unmetered
        await model.load(now: t0)
        let videos = model.items.filter { $0.kind.isVideo }
        try #require(videos.count >= 2)
        let target = videos[1]
        let videoID = try #require(target.video?.videoId)
        await replies.setUnavailable(videoID)
        model.pageSettled(on: videos[0].id)
        await model.prepareAhead(currentIndex: model.currentIndex)
        #expect(model.subtitleSegments(for: target) == nil)
        await replies.setCaptioned(videoID)
        model.pageSettled(on: target.id)
        await model.prepareAhead(currentIndex: model.currentIndex)
        #expect(model.subtitle(for: target, at: 0.5)?.text == "Bonjour")
        #expect(model.subtitle(for: target, at: 6) == nil)
        await model.prepareAhead(currentIndex: model.currentIndex)
        #expect(await replies.attempts(videoID) == 2)
    }

    @Test func captionTracksMustCoverTheActualClip() async throws {
        var video = FeedVideo(videoId: "outside0000", durationSeconds: 40, isShort: false, thumbnailUrl: "",
                              isTargetLanguageAudio: true, requiresTargetTranscript: false)
        video.clipStart = 20
        video.clipEnd = 35
        let item = FeedItem(id: "yt:outside0000", kind: .clip, topic: .music, level: nil, title: "Window",
                            source: FeedSource(creator: "studio", platform: .youtube, url: nil), video: video)
        let lines = [TranscriptSegment(id: "early", text: "Avant", start: 1, duration: 3),
                     TranscriptSegment(id: "blank", text: "  ", start: 22, duration: 2)]
        let model = FeedModel(store: EngineFixtures.store(), sources: FeedSources(fetch: { _ in
            FeedSourceBatch()
        }, transcript: { _ in .segments(lines, language: .french, origin: .nativeFrench) }), seed: 5)
        model.remoteConfig = { .defaults }
        model.connectivity = .unmetered
        await model.prepareClip(for: item)
        #expect(model.captionState(for: item) == .unavailable)
        #expect(model.subtitleSegments(for: item) == [lines[0]], "retain the full video's transcript")
    }

    @Test func cancelledCaptionRequestsNeverBecomePermanentMisses() async {
        let item = short("cancelled")
        let captions = PlaybackFixtureReply<TranscriptResult>()
        let model = FeedModel(store: EngineFixtures.store(), sources: FeedSources(fetch: { _ in
            FeedSourceBatch(items: [item])
        }, transcript: { _ in .noCaptions }, captions: { _, _ in await captions.hold() }), seed: 4)
        var config = RemoteConfig.defaults
        config.storeMode = false
        model.remoteConfig = { [config] in config }
        model.connectivity = .unmetered
        let task = Task { await model.prepareClip(for: item) }
        #expect(await captions.waitUntilHeld())
        task.cancel()
        await captions.release(.noCaptions)
        await task.value
        #expect(model.preparationState(for: item) == nil)
        await model.prepareClip(for: item)
        #expect(model.preparationState(for: item) == .ready)
    }

    @Test func connectionLossDuringCaptionFetchDoesNotCacheAnEmptyResponse() async throws {
        let item = short("interrupted")
        let captions = PlaybackFixtureReply<TranscriptResult>()
        let model = FeedModel(store: EngineFixtures.store(), sources: FeedSources(fetch: { _ in
            FeedSourceBatch(items: [item])
        }, transcript: { _ in .noCaptions }, captions: { _, _ in await captions.hold() }), seed: 4)
        var config = RemoteConfig.defaults
        config.storeMode = false
        model.remoteConfig = { [config] in config }
        model.connectivity = .unmetered
        let task = Task { await model.prepareClip(for: item) }
        let held = await captions.waitUntilHeld()
        model.connectivity = .offline
        await captions.release(.unavailable(.offline))
        await task.value
        #expect(held)
        #expect(model.preparationState(for: item) == nil)
    }

    @Test func delayedFrenchFetchAndCaptionsCannotReachTheNewFrenchReturnOrEitherCache() async throws {
        let scratch = ScratchDefaults()
        let spanish = TargetLanguageConfig.synthetic("es")
        let store = AppStore(persistence: scratch.defaults, languageRegistry: [.french, spanish], allowsSyntheticLanguages: true)
        let sharedFrench = short("shared", title: "old-fr")
        let sharedSpanish = short("shared", title: "fresh-es")
        let sharedFrenchReturn = short("shared", title: "new-fr")
        let fetch = PlaybackFixtureReply<FeedSourceBatch>()
        let captions = PlaybackFixtureReply<TranscriptResult>()
        let old = FeedModel(store: store, sources: FeedSources(fetch: { request in
            if request.page == 0 { return FeedSourceBatch(items: [sharedFrench]) }
            return await fetch.hold()
        }, transcript: { _ in .noCaptions }, captions: { _, _ in await captions.hold() }), seed: 4)
        old.firstCardBudgetMs = 0
        var playbackConfig = RemoteConfig.defaults
        playbackConfig.storeMode = false
        old.remoteConfig = { [playbackConfig] in playbackConfig }
        await old.load(now: t0)
        let oldItem = try #require(old.item(id: sharedFrench.id))
        try #require(StoreModeClipPlan.plan(for: oldItem, config: playbackConfig) == .fetchCaptions)
        try #require(old.preparationState(for: oldItem) == nil)
        old.cardDidAppear(oldItem, awaitingFrame: true, now: t0)
        let oldCaptionTask = Task { await old.prepareClip(for: oldItem, generation: old.playbackGeneration) }
        let oldFetchTask = Task { await old.loadMoreIfNeeded(currentIndex: old.items.count - 1, now: t0) }
        let captionsHeld = await captions.waitUntilHeld()
        let fetchHeld = await fetch.waitUntilHeld()
        if !captionsHeld || !fetchHeld {
            await captions.release(.noCaptions)
            await fetch.release(FeedSourceBatch())
        }
        try #require(captionsHeld, "The first French activation requested captions")
        try #require(fetchHeld, "The first French activation requested its next page")

        #expect(store.switchTargetLanguage(to: "es", now: t0))
        let es = FeedModel(store: store, sources: sources([sharedSpanish]), seed: 4)
        es.firstCardBudgetMs = 0
        await es.load(now: t0)
        #expect(es.item(id: sharedSpanish.id)?.title == "fresh-es")
        #expect(es.stageReturn(FeedScopedReturn(id: UUID(), scope: old.followScope, itemID: sharedSpanish.id)) == nil)

        #expect(store.switchTargetLanguage(to: "fr", now: t0))
        let fresh = FeedModel(store: store, sources: sources([sharedFrenchReturn]), seed: 4)
        await fresh.refresh(now: t0)
        let newItem = try #require(fresh.item(id: sharedFrenchReturn.id))
        #expect(newItem.title == "new-fr")
        let request = FeedScopedReturn(id: UUID(), scope: fresh.followScope, itemID: newItem.id)
        var returns: [FeedScopedReturn] = []
        fresh.onQualifiedReturn = {
            returns.append($0.request)
            return true
        }
        #expect(fresh.stageReturn(request) == newItem.id)
        #expect(fresh.stageReturn(FeedScopedReturn(id: request.id, scope: old.followScope, itemID: newItem.id)) == nil)
        fresh.cardDidAppear(newItem, awaitingFrame: true, now: t0)

        await captions.release(.segments([TranscriptSegment(id: "old", text: "fixture", start: 0, duration: 1)],
                                         language: .french, origin: .nativeFrench))
        await fetch.release(FeedSourceBatch(items: [short("late")]))
        await oldCaptionTask.value
        await oldFetchTask.value
        old.cardPlaybackBecameUseful(oldItem, now: t0)
        old.cardVisibilityChanged(oldItem, visibleShare: 1, now: t0.addingTimeInterval(1))
        old.playbackUnavailable(oldItem, code: 150, preloaded: true, now: t0.addingTimeInterval(1))
        old.persistCache(now: t0.addingTimeInterval(1))
        #expect(!old.isCurrentActivation && fresh.isCurrentActivation)
        #expect(old.subtitleSegments(for: oldItem) == nil && old.item(id: short("late").id) == nil)
        #expect(returns.isEmpty && !store.feedTaste.hasSeen(newItem.id))
        #expect(!store.feedTaste.isUnplayable(videoId: try #require(newItem.video?.videoId)))
        let owner = "guest:\(store.guestRecordId)"
        #expect(store.feedCache.load(language: .french, ownerID: owner, now: t0).first?.title == "new-fr")
        #expect(store.feedCache.load(language: spanish, ownerID: owner, now: t0).first?.title == "fresh-es")
        #expect(store.feedCache.load(language: .french, ownerID: "guest:other", now: t0).isEmpty)

        fresh.cardPlaybackBecameUseful(newItem, now: t0.addingTimeInterval(1.05))
        fresh.cardVisibilityChanged(newItem, visibleShare: 1, now: t0.addingTimeInterval(1.35))
        #expect(returns == [request])
        #expect(fresh.stageReturn(request) == nil)
        #expect(store.feedTaste.hasSeen(newItem.id))
    }

    @Test func exactReturnWaitsForThePreparedWindowAndAnAcceptedPresentation() async throws {
        let store = EngineFixtures.store()
        let item = FeedItem(id: "fixture-exact-clip", kind: .clip, topic: .music, level: .A1, title: "Fixture clip",
                            source: FeedSource(creator: "Fixture", platform: .youtube, url: nil),
                            video: FeedVideo(videoId: "fixturevid1", durationSeconds: 120, isShort: false,
                                             thumbnailUrl: "", isTargetLanguageAudio: true,
                                             requiresTargetTranscript: false))
        let model = FeedModel(store: store, sources: sources([item]), seed: 4)
        model.firstCardBudgetMs = 0
        model.recomposesPerSwipe = false
        await model.load(now: t0)
        let expected = FeedReturnPlaybackTarget(assetID: "fixturevid1",
                                                clipWindow: ClipFinder.fallbackWindow(durationSeconds: 120))
        let exact = FeedScopedReturn(id: UUID(), scope: model.followScope, itemID: item.id, expectedPlayback: expected)
        #expect(model.stageReturn(exact) == nil)
        await model.prepareClip(for: item)
        let prepared = try #require(model.item(id: item.id))
        let wrongWindow = FeedReturnPlaybackTarget(assetID: expected.assetID, clipWindow: ClipWindow(start: 1, end: 2))
        #expect(model.stageReturn(FeedScopedReturn(id: UUID(), scope: exact.scope, itemID: exact.itemID,
                                                 expectedPlayback: wrongWindow)) == nil)
        var rightsAreCurrent = true
        #expect(model.stageReturn(exact) == item.id)
        var offered: [FeedQualifiedReturn] = []
        var acknowledged: [FeedQualifiedReturn] = []
        model.onQualifiedReturn = { proof in
            offered.append(proof)
            guard rightsAreCurrent else { return false }
            acknowledged.append(proof)
            return true
        }
        rightsAreCurrent = false
        model.cardDidAppear(prepared, awaitingFrame: true, now: t0)
        model.cardVisibilityChanged(prepared, visibleShare: 1, now: t0.addingTimeInterval(1))
        #expect(offered.isEmpty)
        let firstFrame = t0.addingTimeInterval(2)
        model.cardPlaybackBecameUseful(prepared, now: firstFrame)
        model.cardVisibilityChanged(prepared, visibleShare: 1, now: firstFrame.addingTimeInterval(1))
        model.cardVisibilityChanged(prepared, visibleShare: 1, now: firstFrame.addingTimeInterval(2))
        #expect(offered == [FeedQualifiedReturn(request: exact, itemID: item.id, playback: expected, presentedAt: firstFrame)])
        #expect(acknowledged.isEmpty && model.stageReturn(exact) == item.id)
        rightsAreCurrent = true
        model.cardVisibilityChanged(prepared, visibleShare: 1, now: firstFrame.addingTimeInterval(2.5))
        #expect(offered.count == 1 && acknowledged.isEmpty)
        model.cardDidDisappear(prepared, now: firstFrame.addingTimeInterval(3))
        let secondFrame = firstFrame.addingTimeInterval(4)
        model.cardDidAppear(prepared, awaitingFrame: true, now: secondFrame)
        model.cardPlaybackBecameUseful(prepared, now: secondFrame)
        model.cardVisibilityChanged(prepared, visibleShare: 1, now: secondFrame.addingTimeInterval(1))
        let receipt = FeedQualifiedReturn(request: exact, itemID: item.id, playback: expected, presentedAt: secondFrame)
        #expect(offered.count == 2 && acknowledged == [receipt])
        #expect(model.stageReturn(exact) == nil)
        model.cardPlaybackBecameUseful(prepared, now: secondFrame.addingTimeInterval(2))
        model.cardVisibilityChanged(prepared, visibleShare: 1, now: secondFrame.addingTimeInterval(3))
        model.cardDidDisappear(prepared, now: secondFrame.addingTimeInterval(4))
        #expect(offered.count == 2 && acknowledged == [receipt])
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

/// Suspends the fixture at the old delivery until both replacement activations exist.
private actor PlaybackFixtureReply<Value: Sendable> {
    private var waiting: CheckedContinuation<Value, Never>?
    private var released: Value?

    func hold() async -> Value {
        if let released { return released }
        return await withCheckedContinuation { waiting = $0 }
    }

    func waitUntilHeld() async -> Bool {
        // Full feed simulations share the main actor and can hold it for tens
        // of seconds. This ceiling catches missing requests, not scheduling speed.
        let deadline = ContinuousClock.now.advanced(by: .seconds(120))
        while waiting == nil && ContinuousClock.now < deadline {
            do { try await Task.sleep(for: .milliseconds(5)) } catch { return false }
        }
        return waiting != nil
    }

    func release(_ value: Value) {
        released = value
        waiting?.resume(returning: value)
        waiting = nil
    }
}

private actor FeedCaptionFixture {
    private var captioned: String?
    private var unavailable: String?
    private var requests: [String: Int] = [:]
    func attempts(_ id: String) -> Int { requests[id, default: 0] }
    func setUnavailable(_ id: String) { unavailable = id }
    func setCaptioned(_ id: String) { captioned = id }
    func result(_ id: String) -> TranscriptResult {
        requests[id, default: 0] += 1
        guard id == captioned else { return id == unavailable ? .unavailable(.serviceError) : .noCaptions }
        let line = TranscriptSegment(id: "1", text: "Bonjour", start: 0, duration: 0)
        return .segments([line], language: .french, origin: .nativeFrench)
    }
}
