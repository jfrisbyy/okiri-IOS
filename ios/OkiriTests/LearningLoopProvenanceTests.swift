import Foundation
import Testing
@testable import Okiri

@MainActor
struct LearningLoopProvenanceTests {
    @Test func retainedReviewedLinkRequiresItsCurrentCueAndUnambiguousSense() throws {
        let fixture = LearningLoopJourneyTests()
        let storage = ScratchDefaults()
        let store = try fixture.open(storage, content: [])
        store.concepts = [EngineFixtures.concept(fixture.conceptID)]
        let card = try fixture.saveEncounter(in: store, at: fixture.start)
        let caller = fixture.context(for: store)
        let session = SpeakFixtures.spoken("w0 Bonjour w2")
        let match = SpeakMatch(m: "m1", sentence: 0, conceptId: fixture.conceptID, form: "bonjour", range: .init(1, 1))
        let origin = try #require(store.journalBookingOrigin(for: session, context: caller, matches: [match]))
        let link = try #require(origin.libraryMatches?.first)
        #expect(store.eligibleJournalCard(for: link)?.id == card.id)

        store.maySaveContextualSelection = { _, _ in false }
        #expect(store.eligibleJournalCard(for: link) == nil)
        #expect(store.journalBookingOrigin(for: session, context: caller, matches: [match])?.libraryMatches == nil)

        let selection = try #require(card.contextualSelection)
        store.maySaveContextualSelection = { selection.exactlyMatches($0) && $1.scope == .personal }
        let gloss = WordGloss(term: "Bonjour", translation: "Good morning", explanation: "", example: "", exampleTranslation: "")
        let sense = ReviewedSense(inventoryID: "fr-v1", senseID: "alternate-fixture-sense", examples: [])
        let second = try #require(CaptureBuilder.contextualDraft(selection: selection, access: store.personalLibraryAccess,
            sourceType: .listening, sourceTab: "watch", lookup: .gloss(gloss),
            reviewed: .init(selection: selection, gloss: gloss, sense: sense, conceptID: fixture.conceptID)))
        guard case .saved(let alternate) = store.capture(second, now: fixture.start) else {
            Issue.record("Expected a distinct reviewed sense")
            return
        }
        #expect(alternate.id != card.id)
        #expect(store.journalBookingOrigin(for: session, context: caller, matches: [match])?.libraryMatches == nil)
        #expect(store.eligibleJournalCard(for: link)?.id == card.id)
    }

    @Test func pendingAnalysisCannotBookAnEarlyIndependentMatch() async throws {
        let fixture = LearningLoopJourneyTests()
        let storage = ScratchDefaults()
        let store = try fixture.open(storage, content: [])
        let caller = fixture.context(for: store)
        var session = SpeakFixtures.spoken("w0 bonjour w2")
        session.endedAt = session.startedAt + 120
        let match = SpeakMatch(m: "m1", sentence: 0, conceptId: "negation", form: "bonjour", range: .init(1, 1))
        let origin = try #require(store.journalBookingOrigin(for: session, context: caller, matches: [match]))
        let key = SpeakArchiveKey(ownerID: caller.ownerID, language: "fr", sessionID: session.id)
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let archive = SpeakArchive(root: root)
        let entry = try await archive.finish(key: key, generation: 1, session: session, recordingURL: nil,
            analysisPending: true, analysisEvidence: .init(concepts: [], matches: [match]),
            evidenceOrigin: origin, evidenceAuthorization: caller)
        #expect(entry.recap.state == .shell)
        guard case .deferred = try await store.replayJournalEvidence(key, in: archive, currentContext: { caller }) else {
            Issue.record("Expected pending analysis to hold its credit")
            return
        }
        #expect(store.speakEvidenceReceipt(for: origin) == nil)
        _ = try await archive.markAnalysisIncomplete(key: key, generation: 1)
        _ = try await store.replayJournalEvidence(key, in: archive, currentContext: { caller })
        #expect(store.speakEvidenceReceipt(for: origin)?.decisions.map(\.reason) == [.creditPattern])
    }
}
