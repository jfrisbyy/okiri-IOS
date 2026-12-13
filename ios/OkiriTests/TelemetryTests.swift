//
//  TelemetryTests.swift
//  OkiriTests
//
//  FE-2: device telemetry. The queue persists across launches and holds its caps;
//  the flush policy fires on count, time, background and session end; a failed
//  send retries with the SAME ids and a delivered id is never sent again; the
//  session turns over after the idle gap; impressions need 300 ms at half
//  visibility; an exit's completion is the share of the play window watched; the
//  privacy allowlist admits no search text, no known words and nothing gated by
//  owner decision 6; every name and property is in the FE-0 event contract; and a
//  scripted FeedModel session, in French and in the synthetic "xx", reaches a stub
//  transport as batches that validate against events_v2.json.
//

import Foundation
import Testing
@testable import Okiri

/// Sequential UUID-shaped ids, so tests can name events.
nonisolated final class TelemetryIds: @unchecked Sendable {
    private let lock = NSLock()
    private var n = 0
    func next() -> String {
        lock.lock(); defer { lock.unlock() }
        n += 1
        return String(format: "00000000-0000-4000-8000-%012d", n)
    }
}

/// Batches a stub transport received, and what it answers.
@MainActor
final class StubTelemetryTransport {
    var batches: [TelemetryBatch] = []
    var outcomes: [TelemetrySendOutcome] = []

    func send(_ batch: TelemetryBatch) async -> TelemetrySendOutcome {
        batches.append(batch)
        return outcomes.isEmpty ? .delivered(rejected: []) : outcomes.removeFirst()
    }

    var events: [TelemetryEvent] { batches.flatMap(\.events) }
}

@MainActor
struct TelemetryTests {
    private let t0 = EngineFixtures.now

    private func recorder(storage: TelemetryStorage? = nil, transport: StubTelemetryTransport? = nil,
                          language: String = "fr", ids: TelemetryIds = TelemetryIds()) -> Telemetry {
        let storage = storage ?? TelemetryStorage(defaults: nil)
        let transport = transport ?? StubTelemetryTransport()
        let telemetry = Telemetry(storage: storage, transport: { await transport.send($0) },
                                  context: { Telemetry.Context(targetLanguage: language, learnerBand: .A2) },
                                  appVersion: "1.0 (1)", makeInstallId: { ids.next() })
        telemetry.makeId = { ids.next() }
        telemetry.flushScheduler = { _, _ in }
        return telemetry
    }

    private func short(_ id: String, seconds: Int = 40) -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        return FeedItem(id: "yt:\(videoId)", kind: .short, topic: .music, level: nil, title: "t-\(id)",
                        source: FeedSource(creator: "c-\(id)", platform: .youtube, url: nil),
                        video: FeedVideo(videoId: videoId, durationSeconds: seconds, isShort: true, thumbnailUrl: "",
                                         isTargetLanguageAudio: true, requiresTargetTranscript: false))
    }

    // MARK: - Queue, persistence, caps

    @Test func theQueueAndInstallIdSurviveARelaunch() throws {
        let scratch = ScratchDefaults()
        let storage = TelemetryStorage(defaults: scratch.defaults)
        let first = recorder(storage: storage)
        first.record(TelemetryEvents.feedReset(), now: t0)
        first.persist()
        let relaunched = recorder(storage: storage)
        #expect(relaunched.installId == first.installId, "generated once, kept across launches")
        #expect(relaunched.pendingEvents == first.pendingEvents)
        #expect(relaunched.pendingEvents.map(\.name) == ["session_start", "feed_reset"])
        #expect(UUID(uuidString: relaunched.installId) != nil)
    }

    @Test func anAccountChangeDropsTheQueuedEventsButKeepsTheInstallId() throws {
        let scratch = ScratchDefaults()
        let storage = TelemetryStorage(defaults: scratch.defaults)
        let telemetry = recorder(storage: storage)
        telemetry.record(TelemetryEvents.feedReset(), now: t0)
        let install = telemetry.installId
        let oldSession = telemetry.sessionId
        telemetry.accountChanged()
        #expect(telemetry.pendingEvents.isEmpty, "the previous account's events are never sent under the next one")
        #expect(storage.load()?.pending.isEmpty == true, "and the drop is written")
        #expect(telemetry.installId == install)
        telemetry.record(TelemetryEvents.feedReset(), now: t0.addingTimeInterval(1))
        #expect(telemetry.sessionId != oldSession, "a new session starts")
        #expect(telemetry.pendingEvents.map(\.name) == ["session_start", "feed_reset"], "no session_end for the old account")
    }

    @Test func signingOutAndAnotherLearnerSigningInClearTheQueue() {
        let store = EngineFixtures.store()
        store.telemetry.flushScheduler = { _, _ in }
        _ = store.beginSession(userId: "learner-a")
        store.telemetry.record(TelemetryEvents.feedReset(), now: t0)
        #expect(!store.telemetry.pendingEvents.isEmpty)
        #expect(store.beginSession(userId: "learner-b"), "another learner takes over")
        #expect(store.telemetry.pendingEvents.isEmpty)
        store.telemetry.record(TelemetryEvents.feedReset(), now: t0.addingTimeInterval(1))
        store.clearForSignOut()
        #expect(store.telemetry.pendingEvents.isEmpty)
    }

    @Test func recordingWritesTheQueueEveryFewEvents() {
        let scratch = ScratchDefaults()
        let storage = TelemetryStorage(defaults: scratch.defaults)
        let telemetry = recorder(storage: storage)
        for i in 0..<Tuning.telemetryPersistEvery { telemetry.record(TelemetryEvents.feedReset(), now: t0.addingTimeInterval(Double(i))) }
        #expect(storage.load()?.pending.count == telemetry.pendingEvents.count, "written after telemetryPersistEvery records")
    }

    @Test func theQueueKeepsTheNewestEventsUnderItsCap() {
        var state = TelemetryState(installId: "i")
        let telemetry = recorder()
        telemetry.record(TelemetryEvents.feedReset(), now: t0)
        let sample = telemetry.pendingEvents[0]
        for i in 0..<7 {
            let e = TelemetryEvent(eventId: "e\(i)", name: sample.name, installId: "i", sessionId: sample.sessionId,
                                   clientTs: sample.clientTs, properties: [:], appVersion: nil, platform: nil)
            state.enqueue(TelemetryEntry(event: e, occurredAt: t0), cap: 5)
        }
        #expect(state.pending.map(\.event.eventId) == ["e2", "e3", "e4", "e5", "e6"])
    }

    @Test func eventsTooOldForTheServerAreDroppedUnsent() async {
        let transport = StubTelemetryTransport()
        let telemetry = recorder(transport: transport)
        telemetry.record(TelemetryEvents.feedReset(), now: t0)
        let later = t0.addingTimeInterval((Tuning.telemetryMaxEventAgeDays + 1) * 86_400)
        let result = await telemetry.flush(now: later)
        #expect(result == .nothingToSend)
        #expect(transport.batches.isEmpty && telemetry.pendingEvents.isEmpty)
    }

    // MARK: - Flushing

    @Test func theFlushPolicyFiresOnCountTimeBackgroundAndSessionEnd() {
        var state = TelemetryState(installId: "i")
        #expect(!TelemetryFlushPolicy.isDue(state: state, now: t0, trigger: .background), "nothing queued, nothing due")
        let e = TelemetryEvent(eventId: "e", name: "feed_reset", installId: "i", sessionId: "s-00000001",
                               clientTs: "x", properties: [:], appVersion: nil, platform: nil)
        state.enqueue(TelemetryEntry(event: e, occurredAt: t0))
        #expect(TelemetryFlushPolicy.isDue(state: state, now: t0, trigger: .recorded), "never flushed: due at once")
        state.lastFlushAt = t0
        #expect(!TelemetryFlushPolicy.isDue(state: state, now: t0.addingTimeInterval(1), trigger: .recorded))
        #expect(TelemetryFlushPolicy.isDue(state: state, now: t0.addingTimeInterval(Tuning.telemetryFlushSeconds), trigger: .recorded))
        #expect(TelemetryFlushPolicy.isDue(state: state, now: t0.addingTimeInterval(1), trigger: .background))
        #expect(TelemetryFlushPolicy.isDue(state: state, now: t0.addingTimeInterval(1), trigger: .sessionEnd))
        for i in 1..<Tuning.telemetryFlushEvery { state.enqueue(TelemetryEntry(event: e, occurredAt: t0.addingTimeInterval(Double(i)))) }
        #expect(TelemetryFlushPolicy.isDue(state: state, now: t0.addingTimeInterval(1), trigger: .recorded), "a flush's worth queued")
        state.nextRetryAt = t0.addingTimeInterval(60)
        #expect(!TelemetryFlushPolicy.isDue(state: state, now: t0.addingTimeInterval(1), trigger: .recorded), "backing off")
        #expect(TelemetryFlushPolicy.backoff(failures: 1) == Tuning.telemetryRetryBaseSeconds)
        #expect(TelemetryFlushPolicy.backoff(failures: 2) == Tuning.telemetryRetryBaseSeconds * 2)
        #expect(TelemetryFlushPolicy.backoff(failures: 40) == Tuning.telemetryRetryMaxSeconds)
    }

    @Test func theRecorderAsksForAFlushWhenThePolicySaysSo() async {
        let telemetry = recorder()
        var asked: [TelemetryFlushTrigger] = []
        telemetry.flushScheduler = { _, trigger in asked.append(trigger) }
        telemetry.record(TelemetryEvents.feedReset(), now: t0)
        #expect(asked == [.recorded], "the first event after launch sends what is queued")
        _ = await telemetry.flush(now: t0)
        asked = []
        for i in 1..<Tuning.telemetryFlushEvery { telemetry.record(TelemetryEvents.feedReset(), now: t0.addingTimeInterval(Double(i) / 100)) }
        #expect(asked.isEmpty, "under the count and within the time: wait")
        telemetry.record(TelemetryEvents.feedReset(), now: t0.addingTimeInterval(0.5))
        #expect(asked == [.recorded], "a flush's worth")
        asked = []
        telemetry.didEnterBackground(now: t0.addingTimeInterval(1))
        #expect(asked == [.background])
    }

    @Test func aFailedSendRetriesTheSameIdsAndADeliveredIdIsNeverSentAgain() async {
        let transport = StubTelemetryTransport()
        transport.outcomes = [.retryLater, .delivered(rejected: [])]
        let telemetry = recorder(transport: transport)
        for i in 0..<3 { telemetry.record(TelemetryEvents.feedReset(), now: t0.addingTimeInterval(Double(i))) }
        let failed = await telemetry.flush(now: t0.addingTimeInterval(5))
        #expect(failed == .sent(count: 4, outcome: .retryLater))
        #expect(telemetry.state.nextRetryAt != nil, "backing off")
        telemetry.record(TelemetryEvents.feedReset(), now: t0.addingTimeInterval(6))
        _ = await telemetry.flush(now: t0.addingTimeInterval(120))
        let firstIds = transport.batches[0].events.map(\.eventId)
        let retryIds = transport.batches[1].events.map(\.eventId)
        #expect(Array(retryIds.prefix(firstIds.count)) == firstIds, "the retry carries the same ids, in order")
        #expect(retryIds.count == firstIds.count + 1, "plus what was recorded meanwhile")
        #expect(telemetry.pendingEvents.isEmpty && telemetry.state.nextRetryAt == nil)
        #expect(await telemetry.flush(now: t0.addingTimeInterval(200)) == .nothingToSend, "nothing is sent twice")
    }

    @Test func aRefusedOrPartlyRejectedBatchLeavesTheQueue() async {
        let transport = StubTelemetryTransport()
        transport.outcomes = [.delivered(rejected: [0]), .discarded]
        let telemetry = recorder(transport: transport)
        telemetry.record(TelemetryEvents.feedReset(), now: t0)
        _ = await telemetry.flush(now: t0)
        #expect(telemetry.pendingEvents.isEmpty, "rejected events cannot succeed later: dropped")
        telemetry.record(TelemetryEvents.feedReset(), now: t0.addingTimeInterval(1))
        _ = await telemetry.flush(now: t0.addingTimeInterval(2))
        #expect(telemetry.pendingEvents.isEmpty, "a batch refused for good is not retried forever")
        #expect(TelemetrySendOutcome.forHTTPStatus(503) == .retryLater && TelemetrySendOutcome.forHTTPStatus(429) == .retryLater)
        #expect(TelemetrySendOutcome.forHTTPStatus(400) == .discarded && TelemetrySendOutcome.forHTTPStatus(413) == .discarded)
    }

    @Test func aBatchNeverExceedsTheServersLimit() async {
        let transport = StubTelemetryTransport()
        let telemetry = recorder(transport: transport)
        for i in 0..<(Tuning.telemetryMaxBatchEvents + 10) { telemetry.record(TelemetryEvents.feedReset(), now: t0.addingTimeInterval(Double(i) / 1000)) }
        _ = await telemetry.flush(now: t0.addingTimeInterval(1))
        #expect(transport.batches[0].events.count == Tuning.telemetryMaxBatchEvents)
        #expect(telemetry.pendingEvents.count == 11, "the rest waits for the next flush (the start event included)")
    }

    // MARK: - Sessions

    @Test func aNewSessionStartsAfterTheIdleGap() {
        let telemetry = recorder()
        telemetry.record(TelemetryEvents.feedReset(), now: t0)
        let first = telemetry.sessionId
        telemetry.record(TelemetryEvents.feedReset(), now: t0.addingTimeInterval(Tuning.telemetrySessionIdleMinutes * 60 - 1))
        #expect(telemetry.sessionId == first, "inside the gap: same session")
        let late = t0.addingTimeInterval(Tuning.telemetrySessionIdleMinutes * 60 * 2)
        telemetry.record(TelemetryEvents.feedReset(), now: late)
        #expect(telemetry.sessionId != first)
        let names = telemetry.pendingEvents.map(\.name)
        #expect(names == ["session_start", "feed_reset", "feed_reset", "session_end", "session_start", "feed_reset"])
        let end = telemetry.pendingEvents[3]
        #expect(end.sessionId == first, "the end belongs to the old session")
        #expect(end.clientTs == Telemetry.timestamp(t0.addingTimeInterval(Tuning.telemetrySessionIdleMinutes * 60 - 1)),
                "dated at its last event")
        #expect(Set(telemetry.pendingEvents.map(\.eventId)).count == names.count, "every event has its own id")
    }

    @Test func timestampsAreUTCWithMilliseconds() {
        #expect(Telemetry.timestamp(Date(timeIntervalSince1970: 1_796_637_600.25)) == "2026-12-07T10:00:00.250Z")
        #expect(Telemetry.timestamp(Date(timeIntervalSince1970: 0)) == "1970-01-01T00:00:00.000Z")
    }

    // MARK: - Impressions and exits

    @Test func anImpressionNeedsHalfTheCardForThreeHundredMilliseconds() {
        var tracker = FeedImpressionTracker()
        let ms = Tuning.feedImpressionMinMs / 1000
        var steps: [Bool] = []
        steps.append(tracker.visibility("a", share: 1, now: t0))
        steps.append(tracker.check("a", now: t0.addingTimeInterval(ms * 0.9)))       // not long enough
        steps.append(tracker.check("a", now: t0.addingTimeInterval(ms)))             // long enough
        steps.append(tracker.check("a", now: t0.addingTimeInterval(5)))              // once per card
        #expect(steps == [false, false, true, false])
        steps = []
        steps.append(tracker.visibility("b", share: Tuning.feedImpressionMinVisibleShare - 0.01, now: t0))
        steps.append(tracker.left("b", now: t0.addingTimeInterval(10)))              // never half visible
        #expect(steps == [false, false])
        steps = []
        steps.append(tracker.visibility("c", share: 0.6, now: t0))
        steps.append(tracker.visibility("c", share: 0.2, now: t0.addingTimeInterval(ms / 2)))  // flicked past
        steps.append(tracker.visibility("c", share: 0.6, now: t0.addingTimeInterval(1)))       // the clock restarts
        steps.append(tracker.left("c", now: t0.addingTimeInterval(1 + ms)))                    // qualifies on the way out
        #expect(steps == [false, false, false, true])
        tracker.reset()
        #expect(!tracker.wasImpressed("a"))
    }

    @Test func anExitReportsCompletionOfThePlayWindow() {
        let item = short("s1", seconds: 40)
        let exit = TelemetryEvents.exit(item, dwellSeconds: 31, watchedSeconds: 30)
        #expect(exit.properties["completion"] == .double(0.75))
        #expect(exit.properties["windowMs"] == .int(40_000) && exit.properties["watchedMs"] == .int(30_000))
        #expect(exit.properties["fastSkip"] == .bool(false))
        var clip = short("c1", seconds: 600)
        clip = FeedItem(id: clip.id, kind: .clip, topic: .music, level: nil, title: "t", source: clip.source,
                        video: FeedVideo(videoId: "c1_________", durationSeconds: 600, clipStart: 100, clipEnd: 140,
                                         isShort: false, thumbnailUrl: "", isTargetLanguageAudio: true,
                                         requiresTargetTranscript: false))
        #expect(TelemetryEvents.exit(clip, dwellSeconds: 50, watchedSeconds: 60).properties["completion"] == .double(1),
                "capped at the window")
        #expect(TelemetryEvents.exit(clip, dwellSeconds: 50, watchedSeconds: 10).properties["completion"] == .double(0.25))
        let fast = TelemetryEvents.exit(item, dwellSeconds: Tuning.feedFastSkipSeconds / 2, watchedSeconds: 0.5)
        #expect(fast.properties["fastSkip"] == .bool(true))
        let news = FeedItem(id: "news:n1", kind: .news, topic: .news, level: .A2, title: "t",
                            source: FeedSource(creator: "o", platform: .news, url: nil))
        let read = TelemetryEvents.exit(news, dwellSeconds: 20, watchedSeconds: nil)
        #expect(read.properties["completion"] == .double(0) && read.properties["windowMs"] == nil, "no window, no completion")
    }

    // MARK: - Privacy

    @Test func noAllowlistAdmitsSearchTextKnownWordsOrUnknownNames() {
        let forbidden = ["query", "q", "text", "searchText", "knownWords", "knownLemmaIds", "lemmaIds"]
        for (name, allowed) in TelemetryCatalog.properties {
            for key in forbidden { #expect(!allowed.contains(key), "\(name.rawValue).\(key)") }
        }
        for key in forbidden { #expect(!TelemetryCatalog.common.contains(key)) }
        var record = TelemetryEvents.searchSubmit(intent: "video", resultCount: 3, topicIds: [12])
        record.properties["query"] = .string("anything")
        record.properties["q"] = .string("anything")
        record.properties["surprise"] = .int(1)
        let telemetry = recorder()
        let event = telemetry.record(record, now: t0)
        #expect(event?.properties["query"] == nil && event?.properties["q"] == nil && event?.properties["surprise"] == nil)
        #expect(event?.properties["intent"] == .string("video") && event?.properties["topicIds"] == .ints([12]))
    }

    @Test func ownerGatedDataStaysOnTheDeviceUntilDecisionSix() {
        let telemetry = recorder()
        let tap = telemetry.record(TelemetryEvents.wordTap(itemId: "yt:x", band: 3, knownBefore: false, atSeconds: 1, lemmaId: 512), now: t0)
        #expect(Tuning.telemetrySendsLemmaIds || tap?.properties["lemmaId"] == nil)
        #expect(tap?.properties["band"] == .int(3))
        let estimate = telemetry.record(TelemetryEvents.vocabEstimate(bandEstimates: [0.9], reliable: false), now: t0)
        #expect(Tuning.telemetrySendsVocabEstimate || (estimate == nil && telemetry.droppedCount == 1))
    }

    @Test func idsAndTokensAreMadeWireSafe() {
        #expect(TelemetryCatalog.wireId("yt:abc_DEF-12") == "yt:abc_DEF-12")
        #expect(TelemetryCatalog.wireId("news:https://x.example/a b") == "news:https:__x.example_a_b")
        let long = String(repeating: "a", count: 300)
        let id = TelemetryCatalog.wireId(long)
        #expect(id.count <= 128 && id != TelemetryCatalog.wireId(long + "b"), "long ids keep a hash of the whole")
        #expect(TelemetryCatalog.token("sports") == "sports" && TelemetryCatalog.token("9lives") == nil)
    }

    // MARK: - The FE-0 contract

    @Test func everyNameAndPropertyTheAppEmitsIsInTheContract() throws {
        let contract = try FeedContractFixtures.eventsContract()
        let common = Set(contract.common.properties.required.keys).union(contract.common.properties.optional.keys)
        #expect(TelemetryCatalog.common.isSubset(of: common))
        for name in TelemetryEventName.allCases {
            let spec = try #require(contract.catalog[name.rawValue], "\(name.rawValue) is catalogued")
            #expect(spec.status != "deprecated", "\(name.rawValue) is not a superseded name")
            let allowed = TelemetryCatalog.properties[name] ?? []
            if spec.open != true {
                let specified = Set((spec.required ?? [:]).keys).union((spec.optional ?? [:]).keys)
                #expect(allowed.isSubset(of: specified), "\(name.rawValue): \(allowed.subtracting(specified))")
                #expect(Set((spec.required ?? [:]).keys).isSubset(of: allowed), "\(name.rawValue) can send what it must")
            }
            for key in spec.forbidden ?? [] { #expect(!allowed.contains(key)) }
        }
    }

    /// The server refuses an impression whose `source` is outside the contract's list, so every
    /// source the app can report (official, discover and reverse included) must be in it.
    @Test func everySourceAnImpressionCanReportIsInTheContract() throws {
        let contract = try FeedContractFixtures.eventsContract()
        let type = try #require(contract.catalog[TelemetryEventName.feedCardView.rawValue]?.optional?["source"])
        for source in FeedCandidateSource.allCases {
            #expect(TelemetryContractCheck.matches(type, .string(source.rawValue)), "\(source.rawValue)")
        }
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func everyBuilderMakesAContractEvent(_ language: TargetLanguageConfig) async throws {
        let contract = try FeedContractFixtures.eventsContract()
        let transport = StubTelemetryTransport()
        let telemetry = recorder(transport: transport, language: language.code)
        let item = short("b1")
        var context = FeedImpressionContext()
        context.requestId = "6f1c2a7e-0b4d-4c39-9a51-2e8f7d3b9c10"
        context.source = "follows"; context.propensity = 0.3; context.valueTerms = ["taste": 0.8]
        context.coverageClass = "comfort"; context.explore = false; context.reason = "follow"; context.topicL2 = 1203
        context.support = "target"; context.speed = 1
        let records: [TelemetryRecord] = [
            TelemetryEvents.feedRequest(requestId: context.requestId!, countsBySource: ["direct": 3, "news": 1],
                                        rankerConfigVersion: 0, latencySeconds: 0.4, fallback: "direct"),
            TelemetryEvents.impression(item, position: 1, context: context),
            TelemetryEvents.exit(item, dwellSeconds: 30, watchedSeconds: 30, maxProgress: 0.9, loops: 1),
            TelemetryEvents.action(.notInterested, itemId: item.id, reason: "too_hard"),
            TelemetryEvents.difficulty(answer: FeedDifficultyAnswer.easier.rawValue, itemId: item.id, coverage: 0.8),
            TelemetryEvents.subtitleToggle(on: true, itemId: item.id),
            TelemetryEvents.wordTap(itemId: item.id, band: 3, knownBefore: false, atSeconds: 12.4),
            TelemetryRecord(name: .lookupShown, properties: [:]),
            TelemetryEvents.sayItAttempt(itemId: "sayit:g1:2027-01-15", scoreBand: "close", conceptId: "present-er-verbs"),
            TelemetryEvents.learningCardView(kind: "microLesson", cardId: "micro:c:d", conceptId: "c", evidenceKinds: ["recall"],
                                             plannerValue: 1.2, plannerTerms: ["certNeed": 1], slotIndex: 3),
            TelemetryEvents.learningCardAnswer(kind: "microLesson", correct: true, cardId: "micro:c:d", conceptId: "c",
                                               evidenceKind: TelemetryEvents.evidenceKind(for: .fillBlank), latencySeconds: 5, firstTry: true),
            TelemetryEvents.learningCardSkip(kind: "quickCheck", cardId: "check:g", dwellSeconds: 0.9),
            TelemetryEvents.packAnswer(packId: "pack-1", itemIndex: 2, correct: false, band: .A2),
            TelemetryEvents.newsOpen(itemId: "news:s:xx:A2", outlet: "outlet-1", bucket: "country", summaryLevel: .A2,
                                     readSeconds: 31, openedOriginal: false),
            TelemetryEvents.follow(true, kind: "channel", ref: "UCfixtureChannel00000001", surface: "card"),
            TelemetryEvents.follow(false, kind: "topic", ref: "1203", surface: "settings"),
            TelemetryEvents.profileAsk(.profileAskShown, askId: "moreLikeThis", trigger: "longWatch", dayIndex: 1),
            TelemetryEvents.profileAsk(.profileAskAnswered, askId: "moreLikeThis", trigger: "longWatch", dayIndex: 1, answer: "follow"),
            TelemetryEvents.profileAsk(.profileAskSkipped, askId: "newsWanted", trigger: "firstNewsOpen", dayIndex: 1),
            TelemetryEvents.searchSubmit(intent: "video", resultCount: 14, topicIds: [1203, 12]),
            TelemetryEvents.feedReset(),
            TelemetryEvents.levelUp(level: .A2, path: "feed", vocabularyGate: false),
            TelemetryEvents.playbackUnavailable(itemId: item.id, videoId: item.video?.videoId ?? "", code: 150,
                                                surface: .feed, country: "us", preloaded: true),
            TelemetryEvents.playbackFirstFrame(itemId: item.id, milliseconds: 180, preloaded: false),
        ]
        for (i, record) in records.enumerated() { telemetry.record(record, now: t0.addingTimeInterval(Double(i))) }
        _ = await telemetry.flush(now: t0.addingTimeInterval(60))
        let events = transport.events
        #expect(events.count == records.count + 2, "every record, the session start and the first-session start")
        #expect(events.map(\.name).prefix(3) == ["session_start", "feed_request", "first_session_start"],
                "the first impression ever opens the first session, before the impression itself")
        try TelemetryContractCheck.expectConforming(transport.batches, contract: contract, language: language.code)
    }

    // MARK: - A scripted FeedModel session reaches the transport as contract batches

    private func stubSources(prefix: String) -> FeedSources {
        FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                guard request.page < 3 else { return batch }
                batch.items = (0..<Tuning.feedPageSize).map { i in
                    let id = "\(prefix)\(request.page)x\(i)"
                    if i % 4 == 3 {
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

    private func teachingStore(language: TargetLanguageConfig) throws -> AppStore {
        let s = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        try #require(s.switchTargetLanguage(to: language.code, now: t0))
        s.probeContent = EngineFixtures.syntheticProbes
        s.foundationContent = EngineFixtures.syntheticContent(for: ["present-er-verbs"], itemsEach: 6)
        s.gaps = s.foundationContent(t0)
        return s
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func aScriptedFeedSessionReachesTheTransportAsContractBatches(_ language: TargetLanguageConfig) async throws {
        let contract = try FeedContractFixtures.eventsContract()
        let store = try teachingStore(language: language)
        let transport = StubTelemetryTransport()
        let ids = TelemetryIds()
        store.telemetry.transport = { await transport.send($0) }
        store.telemetry.makeId = { ids.next() }
        var flushes = 0
        store.telemetry.flushScheduler = { _, _ in flushes += 1 }
        let model = FeedModel(store: store, language: language, sources: stubSources(prefix: language.code), seed: 4)
        await model.load(now: t0)

        // Swipe through the first cards: each stays 5 s, Shorts are watched 4 s of 40.
        var t = t0
        var learningAnswered = false
        var contentShown = 0
        let dwelled = min(14, model.items.count)
        for item in model.items.prefix(dwelled) {
            t = t.addingTimeInterval(1)
            model.cardDidAppear(item, now: t)
            if item.kind == .microLesson, let lesson = item.microLesson,
               let index = lesson.items.firstIndex(where: { !$0.isTyped }) {
                _ = model.answerMicroLesson(item, itemIndex: index, optionIndex: lesson.items[index].correctIndex,
                                            now: t.addingTimeInterval(2))
                learningAnswered = true
            }
            if item.kind.isContent { contentShown += 1 }
            if item.kind == .short {
                model.toggleLike(item, now: t.addingTimeInterval(1))
                model.shared(item, now: t.addingTimeInterval(1.5))
            }
            t = t.addingTimeInterval(5)
            model.cardDidDisappear(item, watchedSeconds: item.kind == .short ? 4 : nil, now: t)
        }
        // A card flicked past in 100 ms is no impression and reports no exit.
        if let flicked = model.items.dropFirst(dwelled).first {
            model.cardDidAppear(flicked, now: t.addingTimeInterval(1))
            model.cardDidDisappear(flicked, watchedSeconds: 0, now: t.addingTimeInterval(1.1))
        }
        model.resetTaste(now: t.addingTimeInterval(2))
        while case .sent = await store.telemetry.flush(now: t.addingTimeInterval(3)) {}

        let events = transport.events
        #expect(flushes > 0, "the recorder asked for flushes along the way")
        #expect(transport.batches.allSatisfy { $0.events.count <= Tuning.telemetryMaxBatchEvents })
        try TelemetryContractCheck.expectConforming(transport.batches, contract: contract, language: language.code)
        #expect(Set(events.map(\.eventId)).count == events.count, "each event sent once")
        #expect(Set(events.map(\.installId)) == [store.telemetry.installId])

        let names = events.map(\.name)
        #expect(names.first == "session_start")
        #expect(names.contains("feed_request"))
        let views = events.filter { $0.name == "feed_card_view" }
        #expect(dwelled >= 10 && views.count == dwelled, "one impression per card dwelled on, none for a flicked card")
        let exits = events.filter { $0.name == "feed_card_exit" }
        #expect(exits.count == contentShown, "one exit per impressed content card")
        #expect(exits.allSatisfy { $0.properties["completion"] == .double(0.1) || $0.properties["windowMs"] == nil },
                "a Short watched 4 s of 40 is 10% complete")
        let viewIds = views.compactMap { if case .string(let id)? = $0.properties["itemId"] { return id } else { return nil } }
        for exit in exits {
            guard case .string(let id)? = exit.properties["itemId"] else { continue }
            let viewIndex = events.firstIndex { $0.name == "feed_card_view" && $0.properties["itemId"] == .string(id) }
            let exitIndex = events.firstIndex { $0.eventId == exit.eventId }
            #expect(viewIds.contains(id) && viewIndex! < exitIndex!, "the impression comes before the exit")
        }
        #expect(events.contains { $0.name == "feed_card_action" && $0.properties["action"] == .string("like") })
        #expect(events.contains { $0.name == "feed_card_action" && $0.properties["action"] == .string("share") })
        #expect(names.last == "feed_reset")
        #expect(views.allSatisfy { $0.properties["requestId"] != nil || !(FeedKind(rawValue: kindOf($0)) ?? .today).isContent },
                "content impressions name the request they came from")
        #expect(names.first(where: { $0 == "first_session_start" }) != nil, "the install's first feed session starts")
        if learningAnswered && contentShown >= Tuning.firstSessionCompleteContentCards {
            #expect(names.contains("learning_card_answer") && names.contains("learning_card_view"))
            #expect(names.contains("first_session_complete"), "8 content cards and a learning answer (§2.8)")
        }
        if language.code == TargetLanguageConfig.synthetic().code {
            #expect(!names.contains("learning_card_view"), "no concept map: no learning cards to report")
        }
        #expect(store.telemetry.pendingEvents.isEmpty)
    }

    private func kindOf(_ event: TelemetryEvent) -> String {
        if case .string(let kind)? = event.properties["kind"] { return kind }
        return ""
    }
}

// MARK: - A Swift reading of events_v2.json's rules (the server's eventV2Problems)

/// A JSON value as decoded from the wire bytes (Bool before number: JSONDecoder is strict).
nonisolated enum WireJSON: Decodable {
    case null, bool(Bool), number(Double), string(String), array([WireJSON]), object([String: WireJSON])

    init(from decoder: Decoder) throws {
        let c = try decoder.singleValueContainer()
        if c.decodeNil() { self = .null }
        else if let v = try? c.decode(Bool.self) { self = .bool(v) }
        else if let v = try? c.decode(Double.self) { self = .number(v) }
        else if let v = try? c.decode(String.self) { self = .string(v) }
        else if let v = try? c.decode([WireJSON].self) { self = .array(v) }
        else { self = .object(try c.decode([String: WireJSON].self)) }
    }
}

@MainActor
enum TelemetryContractCheck {
    static func matches(_ type: String, _ value: WireJSON) -> Bool {
        func re(_ pattern: String, _ s: String) -> Bool { s.range(of: pattern, options: .regularExpression) != nil }
        if type.hasPrefix("enum:") {
            if case .string(let s) = value { return type.dropFirst(5).split(separator: "|").map(String.init).contains(s) }
            return false
        }
        switch (type, value) {
        case ("string", .string(let s)): return s.count <= 512
        case ("token", .string(let s)): return re("^[A-Za-z][A-Za-z0-9_]{0,31}$", s)
        case ("id", .string(let s)): return re("^[A-Za-z0-9:._-]{1,128}$", s)
        case ("uuid", .string(let s)): return UUID(uuidString: s) != nil
        case ("language", .string(let s)): return re("^[a-z]{2,3}$", s)
        case ("band", .string(let s)): return CEFRLevel(rawValue: s) != nil
        case ("integer", .number(let n)): return n == n.rounded()
        case ("number", .number): return true
        case ("boolean", .bool): return true
        case ("integer[]", .array(let a)):
            return a.count <= 50 && a.allSatisfy { if case .number(let n) = $0 { return n == n.rounded() } else { return false } }
        case ("number[]", .array(let a)):
            return a.count <= 50 && a.allSatisfy { if case .number = $0 { return true } else { return false } }
        case ("string[]", .array(let a)):
            return a.count <= 50 && a.allSatisfy { if case .string = $0 { return true } else { return false } }
        case ("map<number>", .object(let o)):
            return o.count <= 16 && o.allSatisfy { k, v in
                if case .number = v { return re("^[A-Za-z][A-Za-z0-9_]{0,31}$", k) } else { return false }
            }
        case ("map<scalar>", .object(let o)):
            return o.count <= 16 && o.allSatisfy { k, v in
                switch v {
                case .number, .bool, .string: return re("^[A-Za-z][A-Za-z0-9_]{0,31}$", k)
                default: return false
                }
            }
        default: return false
        }
    }

    /// Every way one wire event breaks the contract; [] when it conforms.
    static func problems(_ event: [String: WireJSON], contract: FeedContractFixtures.EventsContract) -> [String] {
        var out: [String] = []
        let fields = contract.common.fields
        for f in fields.required where event[f] == nil { out.append("\(f): missing") }
        for f in event.keys where !fields.required.contains(f) && !fields.optional.contains(f) { out.append("\(f): not a field") }
        for f in ["eventId", "installId"] {
            if case .string(let s)? = event[f], UUID(uuidString: s) != nil { continue }
            out.append("\(f): not a UUID")
        }
        if case .string(let s)? = event["sessionId"], s.range(of: "^[A-Za-z0-9_-]{8,64}$", options: .regularExpression) != nil {} else {
            out.append("sessionId: bad")
        }
        guard case .string(let name)? = event["name"], let spec = contract.catalog[name] else { return out + ["name: not catalogued"] }
        guard case .object(let props)? = event["properties"] else { return out + ["properties: not an object"] }
        let required = contract.common.properties.required.merging(spec.required ?? [:]) { a, _ in a }
        let optional = contract.common.properties.optional.merging(spec.optional ?? [:]) { a, _ in a }
        for (k, t) in required {
            guard let v = props[k] else { out.append("\(name).\(k): missing"); continue }
            if !matches(t, v) { out.append("\(name).\(k): not \(t)") }
        }
        for (k, v) in props where required[k] == nil {
            if spec.forbidden?.contains(k) == true { out.append("\(name).\(k): forbidden"); continue }
            guard let t = optional[k] else {
                if spec.open != true { out.append("\(name).\(k): not allowed") }
                continue
            }
            if !matches(t, v) { out.append("\(name).\(k): not \(t)") }
        }
        return out
    }

    /// Encode the batches as the transport would and check every event.
    static func expectConforming(_ batches: [TelemetryBatch], contract: FeedContractFixtures.EventsContract,
                                 language: String) throws {
        #expect(!batches.isEmpty)
        for batch in batches {
            let data = try JSONEncoder().encode(batch)
            let root = try JSONDecoder().decode([String: [[String: WireJSON]]].self, from: data)
            for event in root["events"] ?? [] {
                let found = problems(event, contract: contract)
                #expect(found.isEmpty, "\(found)")
                if case .object(let props)? = event["properties"] {
                    #expect(props["targetLanguage"].map { if case .string(let s) = $0 { return s == language } else { return false } } == true,
                            "every event names the feed's language")
                }
            }
        }
    }
}
