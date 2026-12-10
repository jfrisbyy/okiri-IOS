import Foundation
import Testing
@testable import Okiri

/// Synthetic source and learner data for exercising the capture/Library handoff.
@MainActor
struct ContextualLibraryFlowTests {
    private let now = EngineFixtures.now

    private func source(revision: String = "r1") throws -> ContextualCaptureSource {
        try #require(ContextualCaptureSource(
            scope: .personal, targetLanguageCode: "fr", itemID: "synthetic-grue-video",
            attributionID: "synthetic-grue-source", cues: [
                .init(id: "cue-1", revision: revision, text: "La grue", timestamp: 1,
                      tokenRanges: [0..<2, 3..<7]),
                .init(id: "cue-2", revision: revision, text: "observe la grue.", timestamp: 2,
                      tokenRanges: [0..<7, 8..<10, 11..<15]),
            ], allowsCrossCueSelection: true
        ))
    }

    private func draft(_ selection: ContextualCaptureSelection, access: LibraryAccess,
                       senseID: String, meaning: String) throws -> CaptureDraft {
        let gloss = WordGloss(term: selection.surfaceForm, translation: meaning,
                              explanation: "", example: "", exampleTranslation: "")
        let example = ReviewedSense.Example(id: "example-\(senseID)",
                                            text: selection.spans.map(\.sourceText).joined(separator: " "),
                                            translation: meaning)
        let sense = ReviewedSense(inventoryID: "synthetic-grue", senseID: senseID, examples: [example])
        return try #require(CaptureBuilder.contextualDraft(
            selection: selection, access: access, sourceType: .listening, sourceTab: "watch",
            lookup: .gloss(gloss), reviewed: .init(selection: selection, gloss: gloss, sense: sense)
        ))
    }

    @Test func selectionPersistsThroughLibraryReviewAndExactReturn() throws {
        let suite = "okiri.synthetic-capture.\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let store = AppStore(persistence: defaults)
        let source = try source()
        store.maySaveContextualSelection = { selection, _ in source.validates(selection) }
        let access = store.personalLibraryAccess
        let first = ContextualCaptureSource.Token(cueID: "cue-1", index: 1)
        let second = ContextualCaptureSource.Token(cueID: "cue-2", index: 2)
        let verb = ContextualCaptureSource.Token(cueID: "cue-2", index: 0)
        let bird = try #require(source.select(from: first, through: first))
        let machine = try #require(source.select(from: second, through: second))
        let phrase = try #require(source.select(from: verb, through: first))
        #expect(phrase == source.select(from: first, through: verb))

        let birdDraft = try draft(bird, access: access, senseID: "bird", meaning: "a crane bird")
        let machineDraft = try draft(machine, access: access, senseID: "machine", meaning: "a lifting crane")
        let phraseDraft = try draft(phrase, access: access, senseID: "phrase", meaning: "crane watches")
        guard case .saved(let birdCard) = store.capture(birdDraft, now: now),
              case .saved(let machineCard) = store.capture(machineDraft, now: now),
              case .saved(let phraseCard) = store.capture(phraseDraft, now: now) else {
            Issue.record("Expected two reviewed senses and a phrase")
            return
        }
        #expect(birdCard.id != machineCard.id)
        #expect(birdCard.englishTranslation == "a crane bird")
        #expect(machineCard.englishTranslation == "a lifting crane")
        #expect(store.capture(birdDraft, now: now) == .duplicate(birdCard))

        let media = MediaReturnTarget(itemID: source.itemID, assetID: "synthetic-asset")
        let span = try #require(phrase.spans.first)
        let cue = MediaReturnCue(cueID: span.cueID, sourceRevision: span.revision, timestamp: span.timestamp)
        store.libraryMediaReturnPolicy = { itemID, locator, caller in
            itemID == media.itemID && locator == cue && caller == access ? media : nil
        }
        let requestSource = LibraryMediaReturnSource.card(.init(cardID: phraseCard.id, access: access))
        let requested = try #require(try store.requestLibraryMediaReturn(requestSource, now: now))
        #expect(requested.cue == cue)
        let scope = store.libraryReviewScope
        let firstSet = try #require(store.createLibraryReviewSet(named: "Wildlife", scope: scope))
        let secondSet = try #require(store.createLibraryReviewSet(named: "Listening", scope: scope))
        store.setLibraryReviewMembership(cardID: birdCard.id, in: firstSet.id, included: true)
        store.setLibraryReviewMembership(cardID: birdCard.id, in: secondSet.id, included: true)
        store.flush()

        let reloaded = AppStore(persistence: defaults)
        let library = reloaded.personalLibraryAccess
        let birdRef = LibraryCardReference(cardID: birdCard.id, access: library)
        let phraseRef = LibraryCardReference(cardID: phraseCard.id, access: library)
        #expect(reloaded.openLibraryCard(phraseRef, access: library)?.contextualSelection?.exactlyMatches(phrase) == true)
        let reopenedBird = try #require(reloaded.openLibraryCard(birdRef, access: library))
        #expect(reopenedBird.reviewedSense?.examples.first?.id == "example-bird")
        #expect(reopenedBird.reviewedSense?.examples.first?.text == "La grue")
        #expect(reopenedBird.reviewedSense?.examples.first?.translation == "a crane bird")
        let classAccess = reloaded.libraryAccess(in: .classroom(id: "synthetic-class"))
        #expect(reloaded.openLibraryCard(birdRef, access: classAccess) == nil)
        #expect(reloaded.libraryMatches(query: "grue", access: library).map(\.reference.cardID)
            .contains(machineCard.id))
        let queue = reloaded.swipeReviewQueue(setID: firstSet.id, now: now)
        #expect(reloaded.recordSwipeReview(gapId: birdCard.id, in: queue, verdict: .knewIt, now: now))
        let reviewedBird = try #require(reloaded.openLibraryCard(birdRef, access: library))
        #expect(reviewedBird.nextReviewAt > birdCard.nextReviewAt)
        let otherQueue = reloaded.swipeReviewQueue(setID: secondSet.id, now: reviewedBird.nextReviewAt)
        #expect(reloaded.swipeReviewCard(birdCard.id, in: otherQueue)?.nextReviewAt == reviewedBird.nextReviewAt)

        let context = try #require(reloaded.libraryMediaReturnContext)
        let returns = try #require(reloaded.libraryMediaReturns)
        let presentedAt = now.addingTimeInterval(60)
        var approved = false
        reloaded.libraryMediaReturnPolicy = { itemID, locator, caller in
            approved && itemID == media.itemID && locator == cue && caller == library ? media : nil
        }
        func offer(_ playback: MediaReturnShowing.Playback, target: MediaReturnTarget = media,
                   scope: MediaReturnContext = context, at: Date = presentedAt) -> Bool {
            reloaded.acknowledgeLibraryMediaReturn(requestID: requested.id,
                shown: MediaReturnShowing(context: scope, target: target, presentedAt: at,
                                          qualifiedImpression: true, playback: playback))
        }
        #expect(!offer(.confirmedOnScreen))
        approved = true
        #expect(!offer(.preloaded))
        let wrongWindow = MediaReturnTarget(itemID: media.itemID, assetID: media.assetID,
                                            clipWindow: ClipWindow(start: 0, end: 2))
        #expect(!offer(.confirmedOnScreen, target: wrongWindow))
        let stale = MediaReturnContext(learnerID: context.learnerID, targetLanguageCode: "xx", scope: .personal)
        #expect(!offer(.confirmedOnScreen, scope: stale))
        #expect(try returns.status(requestID: requested.id, in: context) == .pending)
        #expect(offer(.confirmedOnScreen, at: presentedAt.addingTimeInterval(1)))
        #expect(!offer(.confirmedOnScreen, at: presentedAt.addingTimeInterval(1)))
        #expect(try returns.status(requestID: requested.id, in: context) == .acknowledged)
        let retry = try #require(try reloaded.requestLibraryMediaReturn(
            .card(phraseRef), now: presentedAt.addingTimeInterval(2)
        ))
        #expect(retry.id != requested.id)
        #expect(try reloaded.undoLibraryMediaReturn(requestID: retry.id, access: library))
        let afterUndo = MediaReturnShowing(context: context, target: media,
            presentedAt: presentedAt.addingTimeInterval(3), qualifiedImpression: true, playback: .confirmedOnScreen)
        #expect(!reloaded.acknowledgeLibraryMediaReturn(requestID: retry.id, shown: afterUndo))
        #expect(try returns.status(requestID: retry.id, in: context) == .cancelled)
    }

    @Test func returningToTheSameTargetDoesNotReviveAnOldCapture() throws {
        let store = AppStore(persistence: nil, languageRegistry: [.french, .synthetic()], allowsSyntheticLanguages: true)
        let original = try source()
        store.maySaveContextualSelection = { selection, _ in original.validates(selection) }
        let access = store.personalLibraryAccess
        let token = ContextualCaptureSource.Token(cueID: "cue-1", index: 1)
        let selection = try #require(original.select(from: token, through: token))
        let previous = try draft(selection, access: access, senseID: "bird", meaning: "a crane bird")
        #expect(store.canSaveContextualSelection(selection, access: access))

        #expect(store.switchTargetLanguage(to: "xx", now: now))
        #expect(store.switchTargetLanguage(to: "fr", now: now))
        let current = store.personalLibraryAccess
        #expect(current.targetLanguageCode == access.targetLanguageCode)
        #expect(current.guestRecordID == access.guestRecordID)
        #expect(current != access)
        #expect(store.capture(previous, now: now) == .rejected)
        #expect(store.canSaveContextualSelection(selection, access: current))
    }

    @Test func sourceRefreshAndPermissionLossPreventMeaningDisplayAndSave() throws {
        let store = AppStore(persistence: nil)
        let original = try source(revision: "r-é")
        let revised = try source(revision: "r-e\u{301}")
        var current: ContextualCaptureSource? = original
        store.maySaveContextualSelection = { selection, _ in current?.validates(selection) == true }
        let access = store.personalLibraryAccess
        let start = ContextualCaptureSource.Token(cueID: "cue-1", index: 1)
        let finish = ContextualCaptureSource.Token(cueID: "cue-2", index: 0)
        let gesture = ContextualCaptureGesture(source: original, anchor: start)
        let tap = try #require(gesture.select(through: start, current: original))
        let prepared = try draft(tap, access: access, senseID: "bird", meaning: "a crane bird")
        #expect(store.reviewedContextualGloss(for: tap, access: access, reviewed: prepared.reviewedGloss)?.gloss.translation == "a crane bird")
        #expect(gesture.select(through: finish, current: original)?.spans.map(\.range) == [3..<7, 0..<7])

        current = revised
        #expect(original.revisionIdentity != revised.revisionIdentity)
        #expect(gesture.select(through: finish, current: revised) == nil)
        #expect(store.reviewedContextualGloss(for: tap, access: access, reviewed: prepared.reviewedGloss) == nil)
        #expect(store.capture(prepared, now: now) == .rejected)

        let fresh = try #require(revised.select(from: start, through: start))
        let freshDraft = try draft(fresh, access: access, senseID: "bird", meaning: "a crane bird")
        #expect(store.reviewedContextualGloss(for: fresh, access: access, reviewed: freshDraft.reviewedGloss) != nil)
        current = nil
        #expect(store.reviewedContextualGloss(for: fresh, access: access, reviewed: freshDraft.reviewedGloss) == nil)
        #expect(store.capture(freshDraft, now: now) == .rejected)
        #expect(store.libraryMatches(query: "grue", access: access).isEmpty)

        current = revised
        guard case .saved = store.capture(freshDraft, now: now) else {
            Issue.record("Expected a fresh, authorized retry to save")
            return
        }
    }
}
