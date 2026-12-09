import Foundation
import Testing
@testable import Okiri

@MainActor
struct AdaptiveMaterialFeedTests {
    private static let videoId = "ADPTCLIP001"
    private static let contentId = "yt:\(videoId)"
    private static let conceptId = "everyday-vocab"
    private static let window = ClipWindow(start: 12, end: 42)
    private static let captions = [
        TranscriptSegment(id: "fixture-caption-one", text: "fixture target line one", start: 18, duration: 4),
        TranscriptSegment(id: "fixture-caption-two", text: "fixture target line two", start: 29, duration: 4)
    ]

    @MainActor private final class Approval {
        var active = true
    }

    private struct Zones: FeedZoneEstimating {
        func zone(for item: FeedItem) -> FeedSlotZone? {
            guard item.kind.isContent else { return nil }
            return item.kind == .clip ? .stretch : .comfort
        }
    }

    private struct Session {
        let model: FeedModel
        let store: AppStore
        let approval: Approval
        let clip: FeedItem
        let time: Date
    }

    enum NonqualifyingExit: CaseIterable, Equatable, Sendable {
        case preparedOnly, noImpression, fastSkip, insufficientWatch
    }

    @Test func aWatchedPreparedClipOffersItsOwnCheckAndBooksRecognitionOnTheFirstTap() async throws {
        let session = try await prepareSession()
        let before = try #require(session.store.concept(Self.conceptId))
        #expect(!session.model.canSaveCurrentMaterial(session.clip))
        session.model.toggleSave(session.clip, now: session.time)
        #expect(!session.model.isSaved(session.clip))
        let answeredAt = leaveWatchedClip(session)
        let check = try adjacentCheck(in: session)

        let lesson = try #require(check.microLesson)
        #expect(lesson.items.count == 3)
        #expect(lesson.items[2].options == ["fixture distractor", "fixture chosen meaning"])
        #expect(session.store.concept(Self.conceptId)?.observationCount == before.observationCount)
        #expect(session.model.answerMicroLesson(check, itemIndex: 2, optionIndex: 1, now: answeredAt) == nil,
                "A card in the feed's upcoming tail cannot book an answer")

        session.model.cardDidAppear(check, now: answeredAt)
        let scheduled = session.store.gaps
        #expect(session.model.answerMicroLesson(check, itemIndex: 0, optionIndex: 0, now: answeredAt) == true)
        #expect(session.store.concept(Self.conceptId)?.observationCount == before.observationCount,
                "Answering the gist does not book vocabulary evidence")
        #expect(session.model.answerMicroLesson(check, itemIndex: 2, optionIndex: 1, now: answeredAt) == true)
        let recorded = try #require(session.store.concept(Self.conceptId))
        let expectedWeight = Tuning.formatEvidenceWeight(.multipleChoice)
        #expect(abs(recorded.observationCount - before.observationCount - expectedWeight) < 1e-9)
        #expect(recorded.proof.has(.recognition))
        #expect(!recorded.proof.has(.recall) && !recorded.proof.has(.productive))
        #expect(session.store.gaps == scheduled, "Recognition uses the check path, leaving FSRS untouched")

        #expect(session.model.answerMicroLesson(check, itemIndex: 2, optionIndex: 0, now: answeredAt) == nil)
        #expect(session.model.microLessonChoice(for: check, itemIndex: 2) == 1)
        #expect(session.store.concept(Self.conceptId)?.observationCount == recorded.observationCount)
    }

    @Test(arguments: NonqualifyingExit.allCases)
    func aPreparedClipWithoutEnoughPlaybackOffersNoCheck(_ exit: NonqualifyingExit) async throws {
        let session = try await prepareSession()
        let before = try #require(session.store.concept(Self.conceptId))
        let frameAt = session.time.addingTimeInterval(0.1)

        if exit != .preparedOnly {
            session.model.cardDidAppear(session.clip, awaitingFrame: true, now: session.time)
            session.model.cardPlaybackBecameUseful(session.clip, now: frameAt)
            if exit == .noImpression {
                session.model.cardVisibilityChanged(session.clip, visibleShare: 0, now: frameAt)
            } else {
                qualifyImpression(in: session, from: frameAt)
            }
        }

        let dwell = exit == .fastSkip ? Tuning.feedFastSkipSeconds / 2 : Self.window.duration
        let playback = exit == .insufficientWatch ? Self.window.duration * 0.25 : Self.window.duration
        session.model.cardDidDisappear(session.clip, watchedSeconds: playback, now: frameAt.addingTimeInterval(dwell))
        if exit == .noImpression || exit == .preparedOnly {
            #expect(!session.model.hasQualifiedImpression(session.clip))
        }

        #expect(!session.model.items.contains(where: FeedFlow.isComprehensionCheck))
        #expect(session.store.concept(Self.conceptId)?.observationCount == before.observationCount)
    }

    @Test func revocationBetweenOfferAndTapRejectsTheRetainedCheck() async throws {
        let session = try await prepareSession()
        let before = try #require(session.store.concept(Self.conceptId))
        let answerTime = leaveWatchedClip(session)
        let check = try adjacentCheck(in: session)
        session.model.cardDidAppear(check, now: answerTime)

        session.approval.active = false

        #expect(!session.model.canShowComprehensionCheck(check, now: answerTime))
        #expect(session.model.answerMicroLesson(check, itemIndex: 2, optionIndex: 1, now: answerTime) == nil)
        #expect(session.model.microLessonChoice(for: check, itemIndex: 2) == nil)
        #expect(session.store.concept(Self.conceptId) == before)

        await session.model.refresh(now: answerTime)
        #expect(!session.model.canShowComprehensionCheck(check, now: answerTime))
        #expect(session.model.answerMicroLesson(check, itemIndex: 2, optionIndex: 1, now: answerTime) == nil)
        #expect(!session.model.canSaveCurrentMaterial(session.clip))
    }

    @Test(arguments: [false, true])
    func anExistingServerWindowSurvivesPreparation(storeMode: Bool) async throws {
        let existing = ClipWindow(start: 65, end: 100)
        let session = try await prepareSession(serverWindow: existing, storeMode: storeMode)
        #expect(session.clip.playWindow == existing)
        #expect(session.model.canSaveCurrentMaterial(session.clip))
        if storeMode { #expect(session.model.subtitleSegments(for: session.clip) == nil) }
        _ = leaveWatchedClip(session)
        #expect(!session.model.items.contains(where: FeedFlow.isComprehensionCheck))
    }

    enum ArticleRead: CaseIterable, Equatable, Sendable {
        case approved, altered, revoked
    }

    @Test(arguments: ArticleRead.allCases)
    func onlyTheExactCurrentPreparedArticleCanQualifyARead(_ read: ArticleRead) async throws {
        let store = fixtureStore()
        let language = store.currentTargetLanguage
        let level = store.learnerLevel
        let now = EngineFixtures.now
        let story = "b4524239-ec34-473e-aadd-2fd3d8623815"
        let itemId = "news:\(story):\(language.code):\(level.rawValue)"
        let url = "https://fixture.example/story"
        let anchor = "Fixture opening time is noon."
        let original = NewsArticle(id: itemId, title: "Fixture headline", summary: "Fixture summary",
                                   source: "Fixture publisher", category: nil, region: nil, imageUrl: nil,
                                   publishedAt: now, body: "Fixture opening time is noon. Fixture original wording.",
                                   url: url, level: level, okiriSummaryOutlet: "Fixture publisher")
        var candidate = FeedItem(id: itemId, kind: .news, topic: .news, level: level, title: original.title,
                                 source: FeedSource(creator: original.source, platform: .news, url: url),
                                 article: original)
        candidate.newsCredit = FeedNewsCredit(storyId: story, outletId: "fixture.example", outletName: original.source,
                                              originalUrl: url, summaryLevel: level, sourceLanguage: language.code,
                                              bucket: "intl")
        let card = candidate
        let body = "Fixture shorter wording. \(anchor)"
        let check = try makeCheck(language: language.code, level: level, sourceKind: "article",
                                  sourceRef: "article:\(story)")
        let rendition = AdaptiveMaterialRendition(id: "fixture-reader", levels: [level], concepts: [],
                                                  quality: 90, content: .article(body: body, factAnchors: [anchor]),
                                                  check: check)
        let edition = AdaptiveMaterialEdition(source: .article(story), revision: "fixture-article-edition",
                                              sourceDigest: AdaptiveMaterialProvider.articleDigest(original),
                                              approvalRevision: "fixture-article-approval", target: language.code,
                                              expiresAt: now.addingTimeInterval(EngineFixtures.day), regions: nil,
                                              renditions: [rendition])
        let approval = Approval()
        let provider = AdaptiveMaterialProvider { source, _ in
            approval.active && source == edition.source ? edition : nil
        }
        let warmup = (0..<Tuning.feedCheckMinGapCards).map { newsCard(number: $0, level: level) }
        let sources = FeedSources(fetch: { request in
            FeedSourceBatch(items: request.page == 0 ? warmup : (request.page == 1 ? [card] : []))
        }, transcript: { _ in .noCaptions })
        let seed = try seed(after: warmup.count, chance: Tuning.feedCheckChance * Tuning.feedCheckComfortFactor)
        let model = FeedModel(store: store, sources: sources, seed: seed, adaptiveMaterial: provider)
        model.zoneEstimator = Zones()
        model.recomposesPerSwipe = false
        let shownAt = try await warmFeed(model, count: warmup.count, now: now)
        let retained = try #require(model.item(id: card.id))
        model.cardDidAppear(retained, now: shownAt)
        let prepared = try #require(model.prepareArticle(for: retained, now: shownAt))
        #expect(prepared.id == original.id && prepared.title == original.title && prepared.source == original.source)
        #expect(prepared.url == original.url && prepared.okiriSummaryOutlet == original.okiriSummaryOutlet)
        #expect(model.item(id: card.id)?.newsCredit == card.newsCredit)
        #expect(prepared.body == body && prepared.body.contains(anchor) && prepared.level == level)
        #expect(model.preparedArticleIsCurrent(prepared, now: shownAt))

        var displayed = prepared
        if read == .altered { displayed.body += " Fixture unapproved edit." }
        if read == .revoked { approval.active = false }

        let finishedAt = shownAt.addingTimeInterval(30)
        #expect(model.preparedArticleIsCurrent(displayed, now: finishedAt) == (read == .approved))
        model.notePreparedArticleRead(displayed, since: shownAt, now: finishedAt)
        model.cardDidDisappear(retained, now: finishedAt)
        #expect(model.items.contains(where: FeedFlow.isComprehensionCheck) == (read == .approved))
    }

    private func fixtureStore() -> AppStore {
        let store = EngineFixtures.store()
        store.foundationContent = { _ in [] }
        var taste = store.feedTaste
        taste.markSeen("previous-fixture-feed-card")
        for kind in FeedKind.allCases where kind.isHideable && kind != .news && kind != .clip && kind != .microLesson {
            taste.hiddenKinds.insert(kind)
        }
        store.feedTaste = taste
        return store
    }

    private func prepareSession(serverWindow: ClipWindow? = nil, storeMode: Bool = false) async throws -> Session {
        let store = fixtureStore()
        let language = store.currentTargetLanguage
        let level = store.learnerLevel
        let now = EngineFixtures.now
        let check = try makeCheck(language: language.code, level: level)
        let approval = Approval()
        let rendition = AdaptiveMaterialRendition(id: "fixture-rendition", levels: [level], concepts: [Self.conceptId],
                                                  quality: 90, content: .clip(Self.window), check: check)
        let edition = AdaptiveMaterialEdition(source: .video(Self.videoId), revision: "fixture-edition",
                                              sourceDigest: AdaptiveMaterialProvider.captionDigest(Self.captions),
                                              approvalRevision: "fixture-approval", target: language.code,
                                              expiresAt: now.addingTimeInterval(EngineFixtures.day), regions: nil,
                                              renditions: [rendition])
        let adaptive = AdaptiveMaterialProvider { source, scope in
            guard approval.active, source == edition.source, scope.target == language.code else { return nil }
            return edition
        }

        let warmupCount = Tuning.feedCheckMinGapCards
        let warmup = (0..<warmupCount).map { newsCard(number: $0, level: level) }
        let clip = FeedItem(id: Self.contentId, kind: .clip, topic: .travel, level: level, title: "Fixture clip",
                            source: FeedSource(creator: "Fixture creator", platform: .youtube, url: nil),
                            video: FeedVideo(videoId: Self.videoId, durationSeconds: 120, clipStart: serverWindow?.start,
                                             clipEnd: serverWindow?.end, isShort: false, thumbnailUrl: "",
                                             isTargetLanguageAudio: true, requiresTargetTranscript: false))
        let trailing = newsCard(number: warmupCount, level: level)
        let captions = Self.captions
        let sources = FeedSources(
            fetch: { request in
                switch request.page {
                case 0: FeedSourceBatch(items: warmup)
                case 1: FeedSourceBatch(items: [clip])
                case 2: FeedSourceBatch(items: [trailing])
                default: FeedSourceBatch()
                }
            },
            transcript: { videoId in
                guard videoId == clip.video?.videoId else { return .noCaptions }
                return .segments(captions, language: .target(code: language.code), origin: .nativeFrench)
            }
        )
        let model = FeedModel(store: store, sources: sources, seed: try seed(after: warmupCount),
                              adaptiveMaterial: adaptive)
        var config = RemoteConfig.defaults
        config.storeMode = storeMode
        model.remoteConfig = { config }
        model.zoneEstimator = Zones()
        model.recomposesPerSwipe = false
        let time = try await warmFeed(model, count: warmupCount, now: now)
        let retained = try #require(model.item(id: clip.id))
        #expect(retained.playWindow == serverWindow)
        await model.loadMoreIfNeeded(currentIndex: model.items.count - 1, now: time)
        try #require(model.item(id: trailing.id) != nil)
        await model.prepareClip(for: retained, generation: model.playbackGeneration, now: time)
        let prepared = try #require(model.item(id: retained.id))
        #expect(model.preparationState(for: prepared) == .ready)
        #expect(prepared.playWindow == (serverWindow ?? Self.window))
        #expect(!model.items.contains(where: FeedFlow.isComprehensionCheck), "Preparation only chooses a window")
        return Session(model: model, store: store, approval: approval, clip: prepared, time: time)
    }

    private func warmFeed(_ model: FeedModel, count: Int, now: Date) async throws -> Date {
        await model.load(now: now)
        let initialContent = model.items.filter(\.kind.isContent)
        try #require(initialContent.count == count)
        var time = now
        for item in initialContent {
            model.cardDidAppear(item, now: time)
            time = time.addingTimeInterval(30)
            model.cardDidDisappear(item, now: time)
        }
        await model.loadMoreIfNeeded(currentIndex: model.items.count - 1, now: time)
        return time
    }

    private func leaveWatchedClip(_ session: Session) -> Date {
        let frameAt = session.time.addingTimeInterval(0.1)
        session.model.cardDidAppear(session.clip, awaitingFrame: true, now: session.time)
        session.model.cardPlaybackBecameUseful(session.clip, now: frameAt)
        qualifyImpression(in: session, from: frameAt)
        let end = frameAt.addingTimeInterval(Self.window.duration)
        session.model.cardDidDisappear(session.clip, watchedSeconds: Self.window.duration, now: end)
        return end
    }

    private func qualifyImpression(in session: Session, from frameAt: Date) {
        let qualifiedAt = frameAt.addingTimeInterval(Tuning.feedImpressionMinMs / 1_000 + 0.1)
        session.model.cardVisibilityChanged(session.clip, visibleShare: 1, now: qualifiedAt)
        #expect(session.model.hasQualifiedImpression(session.clip))
    }

    private func adjacentCheck(in session: Session) throws -> FeedItem {
        let checks = session.model.items.filter(FeedFlow.isComprehensionCheck)
        try #require(checks.count == 1)
        let index = try #require(session.model.items.firstIndex { $0.id == session.clip.id })
        let check = try #require(checks.first)
        try #require(session.model.items.indices.contains(index + 2))
        #expect(check.id.hasPrefix("ccheck:prepared:fixture-reviewed-check:"))
        #expect(session.model.items[index + 1].id == check.id)
        #expect(session.model.items[index + 2].kind.isContent)
        return check
    }

    /// The regular flow consumes one draw at each content exit, including these warmup cards.
    private func seed(after warmup: Int, chance: Double = Tuning.feedCheckChance) throws -> UInt64 {
        try #require((1...1_000).lazy.map(UInt64.init).first { seed in
            var rng = LessonRandom(seed: seed &+ 3)
            for _ in 0..<warmup { _ = Double.random(in: 0..<1, using: &rng) }
            return Double.random(in: 0..<1, using: &rng) < chance
        })
    }

    private func newsCard(number: Int, level: CEFRLevel) -> FeedItem {
        FeedItem(id: "news:fixture-\(number)", kind: .news, topic: .news, level: level, title: "Fixture story \(number)",
                 source: FeedSource(creator: "Fixture outlet \(number)", platform: .news, url: nil))
    }

    private func makeCheck(language: String, level: CEFRLevel, sourceKind: String = "clip",
                           sourceRef: String? = nil) throws -> LibraryItem {
        let ref = sourceRef ?? "clip:\(Self.videoId):12-42"
        return try JSONDecoder().decode(LibraryItem.self, from: Data("""
        {
          "v": 1, "id": "fixture-reviewed-check", "type": "comprehension_check",
          "language": "\(language)", "level": "\(level.rawValue)",
          "source": {"kind": "\(sourceKind)", "ref": "\(ref)"},
          "title": "Fixture reviewed check", "personal": false, "status": "promoted",
          "questions": [
            {"id": "gist", "kind": "mc", "role": "gist", "promptLanguage": "target",
             "prompt": "Fixture gist", "options": ["first", "second"], "correctIndex": 0},
            {"id": "detail", "kind": "mc", "role": "detail", "promptLanguage": "target",
             "prompt": "Fixture detail", "options": ["first", "second"], "correctIndex": 1},
            {"id": "word", "kind": "mc", "role": "word", "promptLanguage": "target",
             "prompt": "Fixture word", "options": ["fixture distractor", "fixture chosen meaning"],
             "correctIndex": 1, "form": "fixture-word", "meaning": "fixture chosen meaning",
             "conceptId": "\(Self.conceptId)"}
          ]
        }
        """.utf8))
    }
}
