import Foundation
import Testing
@testable import Okiri

@MainActor
struct MediaReturnStoreTests {
    private let requestedAt = Date(timeIntervalSince1970: 1_000)
    private let clip = MediaReturnTarget(itemID: "synthetic-clip-a", assetID: "synthetic-video",
                                         clipWindow: ClipWindow(start: 12, end: 24))
    private let cue = MediaReturnCue(cueID: "synthetic-cue", sourceRevision: "synthetic-r1", timestamp: 14)
    private let personal = MediaReturnContext(learnerID: "learner-a", targetLanguageCode: "fr", scope: .personal)
    private let otherTarget = MediaReturnContext(learnerID: "learner-a", targetLanguageCode: "x-synthetic", scope: .personal)
    private let otherLearner = MediaReturnContext(learnerID: "learner-b", targetLanguageCode: "fr", scope: .personal)
    private let classA = MediaReturnContext(learnerID: "learner-a", targetLanguageCode: "fr", scope: .classroom(id: "class-a"))
    private let classB = MediaReturnContext(learnerID: "learner-a", targetLanguageCode: "fr", scope: .classroom(id: "class-b"))

    @Test func exactPlayableQualifiedShowingConsumesOnceAfterRelaunch() throws {
        let suite = "MediaReturnStoreTests.\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let store = MediaReturnStore(defaults: defaults)
        let actionID = UUID()
        let request = try #require(try store.save(actionID: actionID, target: clip, cue: cue, from: personal,
                                              to: .personal, now: requestedAt, authorize: allowFixture))
        let reopened = MediaReturnStore(defaults: try #require(UserDefaults(suiteName: suite)))
        #expect(try reopened.save(actionID: actionID, target: clip, cue: cue, from: personal,
                                  to: .personal, authorize: allowFixture) == request)
        #expect(try reopened.eligibleRequests(in: personal, authorize: allowFixture) == [request])
        #expect(request.cue == cue)

        let shownAt = requestedAt.addingTimeInterval(10)
        var impressions = FeedImpressionTracker()
        let tooSoon = impressions.visibility(clip.itemID, share: 1, now: shownAt)
        let qualifiedAt = shownAt.addingTimeInterval(Double(Tuning.feedImpressionMinMs) / 1000)
        let qualified = impressions.check(clip.itemID, now: qualifiedAt)
        #expect(!tooSoon)
        #expect(qualified)

        let nearMatch = MediaReturnTarget(itemID: "synthetic-clip-b", assetID: clip.assetID, clipWindow: clip.clipWindow)
        let otherWindow = MediaReturnTarget(itemID: clip.itemID, assetID: clip.assetID, clipWindow: ClipWindow(start: 15, end: 23))
        let otherAsset = MediaReturnTarget(itemID: clip.itemID, assetID: "synthetic-replaced-video", clipWindow: clip.clipWindow)
        let wholeAsset = MediaReturnTarget(itemID: clip.itemID, assetID: clip.assetID)
        #expect(try reopened.save(actionID: actionID, target: otherAsset, cue: cue, from: personal,
                                  to: .personal, authorize: { _ in true }) == nil)
        let revisedCue = MediaReturnCue(cueID: cue.cueID, sourceRevision: "synthetic-r2", timestamp: cue.timestamp)
        #expect(try reopened.save(actionID: UUID(), target: clip, cue: revisedCue, from: personal,
                                  to: .personal, authorize: { _ in true }) == nil)
        let disqualified = [
            showing(clip, at: shownAt, qualified: tooSoon),
            showing(clip, at: shownAt, playback: .preloaded),
            showing(clip, at: shownAt, playback: .notStarted),
            showing(clip, at: shownAt, playback: .failed),
            showing(nearMatch, at: shownAt),
            showing(otherWindow, at: shownAt),
            showing(otherAsset, at: shownAt),
            showing(wholeAsset, at: shownAt),
            showing(clip, at: requestedAt)
        ]
        for presentation in disqualified {
            #expect(try !reopened.acknowledge(requestID: request.id, shown: presentation, in: personal, authorize: allowFixture))
        }
        let exact = showing(clip, at: shownAt, qualified: qualified)
        for context in [otherTarget, otherLearner, classA, classB] {
            #expect(try reopened.eligibleRequests(in: context, authorize: allowFixture).isEmpty)
            #expect(try !reopened.acknowledge(requestID: request.id, shown: exact, in: context, authorize: allowFixture))
        }
        #expect(try reopened.eligibleRequests(in: personal, authorize: { _ in false }).isEmpty)
        #expect(try !reopened.acknowledge(requestID: request.id, shown: exact, in: personal, authorize: { _ in false }))
        #expect(try reopened.status(requestID: request.id, in: personal) == .pending)
        #expect(try reopened.acknowledge(requestID: request.id, shown: exact, in: personal, authorize: allowFixture))
        #expect(try !store.acknowledge(requestID: request.id, shown: exact, in: personal, authorize: allowFixture))
        #expect(try store.status(requestID: request.id, in: personal) == .acknowledged)
        #expect(try store.eligibleRequests(in: personal, authorize: allowFixture).isEmpty)
        #expect(try store.save(actionID: actionID, target: clip, cue: cue, from: personal,
                               to: .personal, authorize: allowFixture) == nil)
    }

    @Test func undoPersistsAndDelayedCallbacksCannotConsumeReplacement() throws {
        let suite = "MediaReturnStoreTests.\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let store = MediaReturnStore(defaults: defaults)
        let firstID = UUID()
        let retryID = UUID()
        let wholeAsset = MediaReturnTarget(itemID: clip.itemID, assetID: clip.assetID)
        let request = try #require(try store.save(actionID: firstID, target: wholeAsset, from: personal,
                                              to: .personal, now: requestedAt, authorize: { $0.target == wholeAsset }))
        #expect(try store.save(actionID: retryID, target: wholeAsset, from: personal,
                               to: .personal, authorize: { $0.target == wholeAsset }) == request)
        #expect(try !store.acknowledge(requestID: request.id, shown: showing(clip, at: requestedAt.addingTimeInterval(10)),
                                       in: personal, authorize: { $0.target == wholeAsset }))
        #expect(try !store.undo(requestID: request.id, in: classA))
        #expect(try store.undo(requestID: request.id, in: personal))
        let reopened = MediaReturnStore(defaults: try #require(UserDefaults(suiteName: suite)))
        #expect(try reopened.status(requestID: request.id, in: personal) == .cancelled)
        #expect(try !reopened.undo(requestID: request.id, in: personal))
        for id in [firstID, retryID] {
            #expect(try reopened.save(actionID: id, target: wholeAsset, from: personal,
                                      to: .personal, authorize: { $0.target == wholeAsset }) == nil)
        }
        let replacement = try #require(try reopened.save(actionID: UUID(), target: clip, from: personal, to: .personal,
                                                       now: requestedAt.addingTimeInterval(20), authorize: allowFixture))
        let exact = showing(clip, at: requestedAt.addingTimeInterval(30))
        #expect(try !reopened.acknowledge(requestID: request.id, shown: exact, in: personal, authorize: allowFixture))
        #expect(try reopened.status(requestID: replacement.id, in: personal) == .pending)
    }

    @Test func classGrantsAndCurrentCueRevisionGateReturnWithoutSharingRequests() throws {
        let suite = "MediaReturnStoreTests.\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let store = MediaReturnStore(defaults: defaults)
        let exact = showing(clip, at: requestedAt.addingTimeInterval(10))
        let actionID = UUID()
        let classRequest = try #require(try store.save(actionID: actionID, target: clip, cue: cue, from: classA,
                                                   to: classA.scope, now: requestedAt, authorize: allowFixture))
        let otherClassRequest = try #require(try store.save(actionID: actionID, target: clip, cue: cue, from: classB,
                                                        to: classB.scope, now: requestedAt, authorize: allowFixture))
        let shownInClassA = showing(clip, at: exact.presentedAt, context: classA)
        #expect(try store.eligibleRequests(in: classA, authorize: allowFixture) == [classRequest])
        #expect(try store.eligibleRequests(in: classB, authorize: allowFixture) == [otherClassRequest])
        #expect(try !store.acknowledge(requestID: classRequest.id, shown: shownInClassA, in: classB, authorize: allowFixture))
        #expect(try store.eligibleRequests(in: personal, authorize: allowFixture).isEmpty)
        #expect(try !store.acknowledge(requestID: classRequest.id, shown: exact, in: personal, authorize: allowFixture))
        #expect(try store.save(actionID: UUID(), target: clip, cue: cue, from: classA,
                               to: classB.scope, authorize: allowFixture) == nil)
        #expect(try store.save(actionID: UUID(), target: clip, cue: cue, from: classA,
                               to: .personal, authorize: { _ in false }) == nil)

        var hasCurrentGrant = true
        var currentRevision = cue.sourceRevision
        func allowsPersonalTransfer(_ request: MediaReturnRequest) -> Bool {
            hasCurrentGrant && request.originScope == classA.scope && request.context == personal
                && request.cue?.sourceRevision == currentRevision
        }
        let privateRequest = try #require(try store.save(actionID: UUID(), target: clip, cue: cue, from: classA,
                                                     to: .personal, now: requestedAt, authorize: allowsPersonalTransfer))
        #expect(try store.eligibleRequests(in: personal, authorize: allowsPersonalTransfer) == [privateRequest])
        #expect(try !store.acknowledge(requestID: privateRequest.id, shown: exact, in: classA, authorize: allowFixture))
        hasCurrentGrant = false
        #expect(try store.eligibleRequests(in: personal, authorize: allowsPersonalTransfer).isEmpty)
        #expect(try !store.acknowledge(requestID: privateRequest.id, shown: exact, in: personal, authorize: allowsPersonalTransfer))
        hasCurrentGrant = true
        currentRevision = "synthetic-r2"
        #expect(try !store.acknowledge(requestID: privateRequest.id, shown: exact, in: personal, authorize: allowsPersonalTransfer))
        #expect(try store.status(requestID: privateRequest.id, in: personal) == .pending)
        #expect(try store.undo(requestID: privateRequest.id, in: personal))
        #expect(try store.acknowledge(requestID: classRequest.id, shown: shownInClassA, in: classA, authorize: allowFixture))
        #expect(try store.status(requestID: otherClassRequest.id, in: classB) == .pending)
    }

    private func allowFixture(_ request: MediaReturnRequest) -> Bool {
        request.target == clip
    }

    private func showing(_ target: MediaReturnTarget, at date: Date, context: MediaReturnContext? = nil, qualified: Bool = true,
                         playback: MediaReturnShowing.Playback = .confirmedOnScreen) -> MediaReturnShowing {
        MediaReturnShowing(context: context ?? personal, target: target, presentedAt: date,
                           qualifiedImpression: qualified, playback: playback)
    }
}
