import Foundation
import Testing
@testable import Okiri

@MainActor
struct LibraryMediaReturnTests {
    private let target = MediaReturnTarget(itemID: "synthetic-catalogue-clip", assetID: "fixtureA012",
                                           clipWindow: ClipWindow(start: 12, end: 24))
    private let requestedAt = Date(timeIntervalSince1970: 1_000)

    @Test func eligibleBookmarkRequestsAndUndoRemainIndependentAfterRelaunch() throws {
        let scratch = ScratchDefaults()
        let store = AppStore(persistence: scratch.defaults, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        let access = store.personalLibraryAccess
        let bookmark = makeBookmark()
        store.savedFeedItems = [bookmark]
        let source = LibraryMediaReturnSource.bookmark(id: bookmark.id, access: access)
        #expect(!store.canRequestLibraryMediaReturn(source))
        #expect(try store.requestLibraryMediaReturn(source) == nil)

        let changedWindow = MediaReturnTarget(itemID: target.itemID, assetID: target.assetID,
                                               clipWindow: ClipWindow(start: 13, end: 24))
        store.libraryMediaReturnPolicy = { _, _, _ in changedWindow }
        #expect(!store.canRequestLibraryMediaReturn(source))
        store.libraryMediaReturnPolicy = { itemID, cue, caller in
            itemID == target.itemID && cue == nil && caller == access ? target : nil
        }
        #expect(store.canRequestLibraryMediaReturn(source))
        #expect(try store.pendingLibraryMediaReturns(access: access).isEmpty, "A bookmark alone makes no return request")
        let action = UUID()
        let request = try #require(try store.requestLibraryMediaReturn(source, actionID: action, now: requestedAt))
        #expect(try store.requestLibraryMediaReturn(source, actionID: action) == request)
        #expect(!store.canRequestLibraryMediaReturn(source))
        #expect(try store.eligibleLibraryMediaReturns() == [request])
        #expect(try store.pendingLibraryMediaReturns(access: access).map(\.title) == [bookmark.title])

        store.removeSavedClip(id: bookmark.id)
        store.flush()
        let reopened = AppStore(persistence: scratch.defaults, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        #expect(reopened.savedFeedItems.isEmpty)
        #expect(try reopened.pendingLibraryMediaReturns(access: access).isEmpty)
        #expect(try reopened.pendingLibraryMediaReturns(access: reopened.personalLibraryAccess).map(\.id) == [request.id])
        #expect(try reopened.pendingLibraryMediaReturns(access: reopened.personalLibraryAccess).map(\.title) == [bookmark.title])
        #expect(try reopened.eligibleLibraryMediaReturns().isEmpty, "Rights must be confirmed anew after relaunch")

        #expect(reopened.switchTargetLanguage(to: "xx", now: requestedAt))
        #expect(try reopened.pendingLibraryMediaReturns(access: reopened.personalLibraryAccess).isEmpty)
        #expect(try !reopened.undoLibraryMediaReturn(requestID: request.id, access: access))
        #expect(reopened.switchTargetLanguage(to: "fr", now: requestedAt))
        let classroom = reopened.libraryAccess(in: .classroom(id: "synthetic-class"))
        #expect(try reopened.pendingLibraryMediaReturns(access: classroom).isEmpty)
        #expect(try !reopened.undoLibraryMediaReturn(requestID: request.id, access: classroom))
        #expect(try !reopened.undoLibraryMediaReturn(requestID: request.id, access: access))
        #expect(try reopened.undoLibraryMediaReturn(requestID: request.id, access: reopened.personalLibraryAccess))
        #expect(try reopened.pendingLibraryMediaReturns(access: reopened.personalLibraryAccess).isEmpty)
        #expect(reopened.savedFeedItems.isEmpty)
    }

    @Test func contextualCardPassesItsExactCueThroughTheCurrentPolicy() throws {
        let scratch = ScratchDefaults()
        let store = AppStore(persistence: scratch.defaults)
        store.beginSession(userId: "synthetic-learner")
        let access = store.personalLibraryAccess
        let span = ContextualCaptureSpan(cueID: "synthetic-cue", revision: "synthetic-r1",
                                         sourceText: "Le banc est vert.", range: 3..<7, timestamp: 14)
        let selection = ContextualCaptureSelection(scope: .personal, targetLanguageCode: "fr", itemID: target.itemID,
                                                   attributionID: "synthetic-source", spans: [span])
        store.maySaveContextualSelection = { $0 == selection && $1 == access }
        let gloss = WordGloss(term: "banc", translation: "bench", explanation: "", example: "", exampleTranslation: "")
        let sense = ReviewedSense(inventoryID: "synthetic-inventory", senseID: "synthetic-seat", examples: [])
        let draft = try #require(CaptureBuilder.contextualDraft(selection: selection, access: access,
            sourceType: .listening, sourceTab: "watch", lookup: .gloss(gloss),
            reviewed: ReviewedCaptureGloss(selection: selection, gloss: gloss, sense: sense)))
        guard case .saved(let card) = store.capture(draft, now: requestedAt) else {
            Issue.record("The authorized contextual card should save")
            return
        }
        let source = LibraryMediaReturnSource.card(LibraryCardReference(cardID: card.id, access: access))
        let cue = MediaReturnCue(cueID: span.cueID, sourceRevision: span.revision, timestamp: span.timestamp)
        var currentRevision = span.revision
        store.libraryMediaReturnPolicy = { itemID, locator, caller in
            itemID == target.itemID && locator == cue && locator?.sourceRevision == currentRevision && caller == access
                ? target : nil
        }
        #expect(store.savedFeedItems.isEmpty)
        #expect(store.canRequestLibraryMediaReturn(source))
        let request = try #require(try store.requestLibraryMediaReturn(source, now: requestedAt))
        #expect(request.cue == cue)
        #expect(try store.eligibleLibraryMediaReturns() == [request])
        currentRevision = "synthetic-r2"
        #expect(try store.eligibleLibraryMediaReturns().isEmpty)
        #expect(try store.pendingLibraryMediaReturns(access: access).map(\.id) == [request.id])
        #expect(try store.undoLibraryMediaReturn(requestID: request.id, access: access))

        let classroom = store.libraryAccess(in: .classroom(id: "synthetic-class"))
        let classSource = LibraryMediaReturnSource.card(LibraryCardReference(cardID: card.id, access: classroom))
        #expect(!store.canRequestLibraryMediaReturn(classSource))
        #expect(try store.requestLibraryMediaReturn(classSource) == nil)
    }

    @Test func confirmedAccountSwitchRemovesOnlyDepartingPersonalRequests() throws {
        let scratch = ScratchDefaults()
        let store = AppStore(persistence: scratch.defaults)
        store.beginSession(userId: "synthetic-learner-a")
        let first = try #require(store.libraryMediaReturnContext)
        let returns = try #require(store.libraryMediaReturns)
        let second = MediaReturnContext(learnerID: "account:synthetic-learner-b", targetLanguageCode: "fr", scope: .personal)
        let otherTarget = MediaReturnContext(learnerID: first.learnerID, targetLanguageCode: "xx", scope: .personal)
        let classroom = MediaReturnContext(learnerID: first.learnerID, targetLanguageCode: "fr", scope: .classroom(id: "synthetic-class"))
        func request(_ context: MediaReturnContext) throws -> MediaReturnRequest {
            try #require(try returns.save(actionID: UUID(), target: target, from: context,
                                          to: context.scope, now: requestedAt, authorize: { _ in true }))
        }
        let pending = try request(first)
        let cancelled = try request(otherTarget)
        #expect(try returns.undo(requestID: cancelled.id, in: otherTarget))
        let otherLearnerRequest = try request(second)
        let classRequest = try request(classroom)

        #expect(!store.beginSession(userId: "synthetic-learner-a"))
        #expect(try returns.status(requestID: pending.id, in: first) == .pending)
        #expect(store.beginSession(userId: "synthetic-learner-b"))
        #expect(try returns.status(requestID: pending.id, in: first) == nil)
        #expect(try returns.status(requestID: cancelled.id, in: otherTarget) == nil)
        #expect(try returns.status(requestID: otherLearnerRequest.id, in: second) == .pending)
        #expect(try returns.status(requestID: classRequest.id, in: classroom) == .pending)
    }

    @Test func feedAcknowledgmentChecksCurrentLibraryContextAndRights() throws {
        let scratch = ScratchDefaults()
        let store = AppStore(persistence: scratch.defaults, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        let access = store.personalLibraryAccess
        let current = try #require(store.libraryMediaReturnContext)
        store.savedFeedItems = [makeBookmark()]
        var approved = true
        let authorize: (String, MediaReturnCue?, LibraryAccess) -> MediaReturnTarget? = { itemID, cue, caller in
            approved && itemID == target.itemID && cue == nil
                && caller.targetLanguageCode == current.targetLanguageCode
                && caller.guestRecordID == access.guestRecordID && caller.scope == .personal ? target : nil
        }
        store.libraryMediaReturnPolicy = authorize
        let source = LibraryMediaReturnSource.bookmark(id: target.itemID, access: access)
        let request = try #require(try store.requestLibraryMediaReturn(source, now: requestedAt))
        let presentedAt = requestedAt.addingTimeInterval(1)
        let showing = MediaReturnShowing(context: current, target: target, presentedAt: presentedAt,
                                         qualifiedImpression: true, playback: .confirmedOnScreen)

        #expect(store.switchTargetLanguage(to: "xx", now: requestedAt))
        #expect(!store.acknowledgeLibraryMediaReturn(requestID: request.id, shown: showing))
        #expect(store.switchTargetLanguage(to: "fr", now: requestedAt))
        let laterShowing = MediaReturnShowing(context: current, target: target, presentedAt: presentedAt.addingTimeInterval(1),
                                              qualifiedImpression: true, playback: .confirmedOnScreen)
        approved = false
        #expect(!store.acknowledgeLibraryMediaReturn(requestID: request.id, shown: laterShowing))
        #expect(try store.pendingLibraryMediaReturns(access: access).isEmpty)
        #expect(try store.pendingLibraryMediaReturns(access: store.personalLibraryAccess).map(\.id) == [request.id])
        approved = true
        #expect(store.acknowledgeLibraryMediaReturn(requestID: request.id, shown: laterShowing))
        #expect(!store.acknowledgeLibraryMediaReturn(requestID: request.id, shown: laterShowing))
        #expect(try store.pendingLibraryMediaReturns(access: store.personalLibraryAccess).isEmpty)
    }

    private func makeBookmark() -> SavedFeedItem {
        let item = FeedItem(id: target.itemID, kind: .clip, topic: .entertainment, level: nil, title: "Synthetic clip",
            source: FeedSource(creator: "Synthetic creator", platform: .youtube, url: nil),
            video: FeedVideo(videoId: target.assetID, durationSeconds: 60, clipStart: 12, clipEnd: 24,
                             isShort: false, thumbnailUrl: "", isTargetLanguageAudio: true, requiresTargetTranscript: false))
        return SavedFeedItem(item: item, savedAt: requestedAt)
    }
}
