//
//  FeedSignalWiringTests.swift
//  OkiriTests
//
//  Engine v3 backlog item 7: three signals the engine handled and no view produced
//  ("Too hard" / "Too easy", the subtitle switch, going back to a caption line). The
//  native-kit views now call `FeedModel.difficultyAnswered`, `subtitlesToggled` and
//  `replayedLine`. This is the telemetry contract test that the three events fire,
//  validate against events_v2.json, join their card's decision, and reach the engine.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
@Suite("Feed signals wired from the views (engine v3)")
struct FeedSignalWiringTests {
    private let t0 = EngineFixtures.now

    private func sources() -> FeedSources {
        FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                guard request.page < 2 else { return batch }
                batch.items = (0..<Tuning.feedPageSize).map { i in
                    let id = "sg\(request.page)x\(i)"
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

    private func string(_ value: TelemetryValue?) -> String? {
        if case .string(let s)? = value { return s }
        return nil
    }

    @Test("Too hard, the subtitle switch and a line replay each fire their event, in the contract, joined to the card's decision")
    func theThreeSignalsFire() async throws {
        let contract = try FeedContractFixtures.eventsContract()
        let store = EngineFixtures.store(selecting: .french, now: t0)
        let transport = StubTelemetryTransport()
        let ids = TelemetryIds()
        store.telemetry.transport = { await transport.send($0) }
        store.telemetry.makeId = { ids.next() }
        store.telemetry.flushScheduler = { _, _ in }
        let model = FeedModel(store: store, language: .french, sources: sources(), seed: 6)
        await model.load(now: t0)
        let videos = model.items.filter { $0.kind == .short }
        #expect(videos.count >= 4)
        let hard = videos[0], switched = videos[1], replayed = videos[2], lookedUp = videos[3]
        let toleranceBefore = store.feedTaste.difficultyTolerance
        let failuresBefore = model.flowState.failures

        var t = t0
        func show(_ item: FeedItem, _ during: () -> Void) {
            t = t.addingTimeInterval(1)
            model.cardDidAppear(item, now: t)
            t = t.addingTimeInterval(2)
            during()
            t = t.addingTimeInterval(20)
            model.cardDidDisappear(item, watchedSeconds: 20, now: t)
        }
        // What the views call: the details sheet's "Too hard", the caption's English switch,
        // a tap on a caption line, and a tap on a caption WORD (which replays its line, then looks it up).
        show(hard) { model.difficultyAnswered(hard, .tooHard, now: t) }
        show(switched) { model.subtitlesToggled(switched, on: true, now: t) }
        show(replayed) { model.replayedLine(on: replayed) }
        show(lookedUp) {
            model.replayedLine(on: lookedUp)
            model.lookedUpWord(on: lookedUp)
        }
        while case .sent = await store.telemetry.flush(now: t.addingTimeInterval(3)) {}

        let events = transport.events
        try TelemetryContractCheck.expectConforming(transport.batches, contract: contract, language: "fr")
        func id(_ item: FeedItem) -> TelemetryValue { .string(TelemetryCatalog.wireId(item.id)) }
        func decision(of item: FeedItem) -> String? {
            string(events.first { $0.name == "feed_decision" && $0.properties["itemId"] == id(item) }?.properties["decisionId"])
        }

        // 1. Too hard.
        let difficulty = try #require(events.first { $0.name == "feed_difficulty" })
        #expect(difficulty.properties["answer"] == .string("too_hard"))
        #expect(difficulty.properties["itemId"] == id(hard))
        #expect(string(difficulty.properties["decisionId"]) == decision(of: hard) && decision(of: hard) != nil)
        // It reaches the engine: the tolerance moves down, and the card is a hard moment for the flow controller.
        #expect(store.feedTaste.difficultyTolerance < toleranceBefore)
        #expect(model.flowState.failures > failuresBefore)

        // 2. The subtitle switch.
        let toggle = try #require(events.first { $0.name == "subtitle_toggle" })
        #expect(toggle.properties["on"] == .bool(true))
        #expect(toggle.properties["itemId"] == id(switched))
        #expect(string(toggle.properties["decisionId"]) == decision(of: switched))

        // 3. A line replay: the exit says so, for the card whose line was gone back to and for no other.
        let exits = events.filter { $0.name == "feed_card_exit" }
        func exit(_ item: FeedItem) -> TelemetryEvent? { exits.first { $0.properties["itemId"] == id(item) } }
        #expect(exit(replayed)?.properties["deliberateReplay"] == .bool(true))
        #expect(exit(hard)?.properties["deliberateReplay"] == nil)
        #expect(exit(switched)?.properties["deliberateReplay"] == nil)
        // A word tap's own seek is part of the lookup, not a replay the learner asked for.
        #expect(exit(lookedUp)?.properties["deliberateReplay"] == nil)
        #expect(exits.allSatisfy { string($0.properties["decisionId"]) != nil })
    }

    @Test("Too easy clears a too-hard answer on the same card, and neither changes taste")
    func difficultyIsNotTaste() async {
        let store = EngineFixtures.store(selecting: .french, now: t0)
        let model = FeedModel(store: store, language: .french, sources: sources(), seed: 6)
        await model.load(now: t0)
        guard let video = model.items.first(where: { $0.kind == .short }) else { Issue.record("a video"); return }
        let tasteBefore = store.feedTaste.learnedTopics
        model.cardDidAppear(video, now: t0.addingTimeInterval(1))
        model.difficultyAnswered(video, .tooHard, now: t0.addingTimeInterval(2))
        let down = store.feedTaste.difficultyTolerance
        model.difficultyAnswered(video, .tooEasy, now: t0.addingTimeInterval(3))
        #expect(store.feedTaste.difficultyTolerance > down)
        #expect(store.feedTaste.learnedTopics == tasteBefore)
        let failures = model.flowState.failures
        model.cardDidDisappear(video, watchedSeconds: 30, now: t0.addingTimeInterval(40))
        #expect(model.flowState.failures == failures, "the later answer stands: not a hard moment")
    }
}
