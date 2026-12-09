import Foundation
import Testing
@testable import Okiri

/// Synthetic source and learner data for exercising the capture/Library handoff.
@MainActor
struct ContextualLibraryFlowTests {
    private let now = EngineFixtures.now

    private func source() throws -> ContextualCaptureSource {
        try #require(ContextualCaptureSource(
            scope: .synthetic, targetLanguageCode: "fr", itemID: "synthetic-grue-video",
            attributionID: "synthetic-grue-source", cues: [
                .init(id: "cue-1", revision: "r1", text: "La grue", timestamp: 1,
                      tokenRanges: [0..<2, 3..<7]),
                .init(id: "cue-2", revision: "r1", text: "observe la grue.", timestamp: 2,
                      tokenRanges: [0..<7, 8..<10, 11..<15]),
            ], allowsCrossCueSelection: true
        ))
    }

    private func draft(_ selection: ContextualCaptureSelection, access: LibraryAccess,
                       senseID: String, meaning: String) throws -> CaptureDraft {
        let gloss = WordGloss(term: selection.surfaceForm, translation: meaning,
                              explanation: "", example: "", exampleTranslation: "")
        let sense = ReviewedSense(inventoryID: "synthetic-grue", senseID: senseID, examples: [])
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
        let access = store.libraryAccess(in: .synthetic)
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
        #expect(store.capture(birdDraft, now: now) == .duplicate(birdCard))

        let media = MediaReturnTarget(itemID: source.itemID, assetID: "synthetic-asset")
        let span = try #require(phrase.spans.first)
        let cue = MediaReturnCue(cueID: span.cueID, sourceRevision: span.revision, timestamp: span.timestamp)
        let context = MediaReturnContext(learnerID: "synthetic-learner", targetLanguageCode: "fr", scope: .personal)
        let permit: (MediaReturnRequest) -> Bool = { $0.context == context && $0.target == media && $0.cue == cue }
        let requested = try #require(try MediaReturnStore(defaults: defaults).save(
            actionID: UUID(), target: media, cue: cue, from: context, to: .personal, now: now, authorize: permit
        ))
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
        #expect(reloaded.openLibraryCard(phraseRef, access: library)?.contextualSelection == phrase)
        #expect(reloaded.libraryMatches(query: "grue", access: library).map(\.reference.cardID)
            .contains(machineCard.id))
        let queue = reloaded.swipeReviewQueue(setID: firstSet.id, now: now)
        #expect(reloaded.recordSwipeReview(gapId: birdCard.id, in: queue, verdict: .knewIt, now: now))
        let reviewedBird = try #require(reloaded.openLibraryCard(birdRef, access: library))
        #expect(reviewedBird.nextReviewAt > birdCard.nextReviewAt)
        let otherQueue = reloaded.swipeReviewQueue(setID: secondSet.id, now: reviewedBird.nextReviewAt)
        #expect(reloaded.swipeReviewCard(birdCard.id, in: otherQueue)?.nextReviewAt == reviewedBird.nextReviewAt)

        let returns = MediaReturnStore(defaults: defaults)
        #expect(try returns.eligibleRequests(in: context, authorize: permit) == [requested])
        let shown = MediaReturnShowing(context: context, target: media, presentedAt: now.addingTimeInterval(60),
                                       qualifiedImpression: true, playback: .confirmedOnScreen)
        #expect(try returns.acknowledge(requestID: requested.id, shown: shown, in: context, authorize: permit))
        #expect(try !returns.acknowledge(requestID: requested.id, shown: shown, in: context, authorize: permit))
        #expect(try returns.status(requestID: requested.id, in: context) == .acknowledged)
    }
}
