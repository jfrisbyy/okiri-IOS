import Foundation
import Testing
@testable import Okiri

@MainActor
struct SpeakJournalEvidenceTests {
    private let owner = "synthetic-journal-owner"
    private let phrase = "à la quincaillerie"

    @Test func echoedAndUnaidedUsesStayInTheOriginLanguageOnRetry() throws {
        // The second target uses a synthetic registry entry under the Spanish code.
        let store = AppStore(persistence: nil, languageRegistry: [.french, .synthetic("es")], allowsSyntheticLanguages: true)
        store.concepts = [EngineFixtures.concept("c-a"), EngineFixtures.concept("c-b")]
        var first = SpeakFixtures.spoken("je vais hardware store je vais à la quincaillerie", id: "assisted")
        first.words[2].lang = .native
        first.words[3].lang = .native
        first.endedAt = first.startedAt + 120
        first.bridges = [ShownBridge(range: SpeakWordRange(2, 3), span: "hardware store", fragment: phrase,
                                    replaceBefore: 0, lemmaIds: [7], shownAt: 1.7)]
        let echo = match(SpeakWordRange(6, 8))
        let origin = origin(for: first)
        let assisted = SpeakJournalEvidenceAdapter.recordClosed(
            session: first, origin: origin, currentOwnerID: owner, store: store, sentMatches: [echo]
        )
        guard case .applied(let firstPlan, let initial) = assisted else {
            Issue.record("Expected a finalized French journal to book")
            return
        }
        #expect(firstPlan.decisions.isEmpty)
        #expect(initial.map(\.id.kind) == [.assistedUse, .practiceNeed])
        #expect(initial.first?.assistance?.displayedAt == first.startedAt + 1.7)
        #expect(initial.first?.observedAt == first.startedAt + first.words[6].start)
        #expect(store.concept("c-a")?.proof.productiveDays.isEmpty == true)
        #expect(store.speakEvidenceLedger(language: "fr").phraseTargets.map(\.text) == [phrase])

        var second = SpeakFixtures.spoken("je vais à la quincaillerie puis nous rentrons", id: "independent")
        second.startedAt += EngineFixtures.day
        second.endedAt = second.startedAt + 120
        let unaided = match(SpeakWordRange(2, 4))
        let misheard = SpeakWordRange(6, 6)
        second.words[6].confidence = 0.31
        let badMatch = SpeakMatch(m: "bad-recognition", sentence: 0, conceptId: "c-b", form: "nous", range: misheard)
        let badIssue = SpeakFixtures.issue(at: misheard, said: "nous", better: "elles", conceptId: "c-b")
        let analysis = SpeakAnalysis(sessionId: second.id, issues: [badIssue],
                                     uses: [SpeakUse(m: unaided.m, verdict: .correct), SpeakUse(m: badMatch.m, verdict: .correct)])
        let secondOrigin = self.origin(for: second)

        func bookSecond() -> SpeakJournalEvidenceAdapter.Outcome {
            SpeakJournalEvidenceAdapter.recordClosed(
                session: second, origin: secondOrigin, currentOwnerID: owner, store: store,
                analysis: analysis, sentMatches: [unaided, badMatch]
            )
        }

        guard case .applied(let secondPlan, let independent) = bookSecond() else {
            Issue.record("Expected to book later independent use")
            return
        }
        #expect(secondPlan.decisions.map(\.reason) == [.creditConfirmed])
        #expect(independent.map(\.id.kind) == [.independentUse])
        #expect(independent.first?.id != initial.first?.id)
        #expect(independent.first?.assistance == nil)
        #expect(independent.first?.confidence == 0.95)
        #expect(secondPlan.guarded.first?.counts == false)
        #expect(store.concept("c-b")?.observationCount == 0)
        #expect(store.concept("c-a")?.proof.productiveDays == [store.dayKey(second.startedAt)])

        let firstKey = try #require(store.speakEvidenceOrigin(for: first)).plannerSessionId
        let secondKey = try #require(store.speakEvidenceOrigin(for: second)).plannerSessionId
        let frenchLedger = store.speakEvidenceLedger(language: "fr")
        guard case .applied(let retriedPlan, let replayed) = bookSecond() else {
            Issue.record("Expected a safe same-profile retry")
            return
        }
        #expect(retriedPlan.decisions.isEmpty)
        #expect(replayed == independent)
        #expect(store.switchTargetLanguage(to: "es", now: second.startedAt))
        guard case .deferred = bookSecond() else {
            Issue.record("A journal retry must defer with another active target")
            return
        }
        #expect(store.activeLanguageCode == "es")
        #expect(store.speakEvidenceLedger(language: "es") == SpeakEvidenceLedger())
        #expect(store.concepts.allSatisfy { $0.observationCount == 0 })
        #expect(store.speakEvidenceLedger(language: "fr") == frenchLedger)
        #expect(frenchLedger.phraseTargets.first?.timesNeeded == 1)
        #expect(frenchLedger.phraseTargets.first?.lemmaIds == [7])
        #expect(frenchLedger.booked[firstKey] == ["p:a la quincaillerie"])
        #expect(frenchLedger.booked[secondKey] == ["c:c-a"])
    }

    @Test func unclosedOrWrongOwnerEmitsNothingAndUnshownRecapHelpDoesNotAssist() {
        let store = EngineFixtures.store(concepts: [EngineFixtures.concept("c-a")], gaps: [])
        var session = SpeakFixtures.spoken("je vais hardware store puis à la quincaillerie")
        let scope = origin(for: session)
        let matches = [match(SpeakWordRange(5, 7))]
        guard case .discarded = SpeakJournalEvidenceAdapter.recordClosed(
            session: session, origin: scope, currentOwnerID: owner, store: store, sentMatches: matches
        ) else {
            Issue.record("An unfinished session must emit nothing")
            return
        }
        session.endedAt = session.startedAt + 120
        guard case .discarded = SpeakJournalEvidenceAdapter.recordClosed(
            session: session, origin: scope, currentOwnerID: "replacement-owner", store: store, sentMatches: matches
        ) else {
            Issue.record("A replacement owner cannot book prior journal evidence")
            return
        }
        #expect(store.speakEvidenceLedger(language: "fr") == SpeakEvidenceLedger())

        // A response available after close belongs to recap only, even if supplied here.
        session.bridges = [ShownBridge(range: SpeakWordRange(2, 3), span: "hardware store", fragment: phrase,
                                       replaceBefore: 0, lemmaIds: [], shownAt: 121)]
        guard case .applied(let plan, let observations) = SpeakJournalEvidenceAdapter.recordClosed(
            session: session, origin: scope, currentOwnerID: owner, store: store, sentMatches: matches
        ) else {
            Issue.record("Expected to book qualified evidence without late assistance")
            return
        }
        #expect(plan.decisions.map(\.reason) == [.creditPattern])
        #expect(observations.map(\.id.kind) == [.independentUse])
        #expect(plan.ledger.phraseTargets.isEmpty)
    }

    @Test func reopenedPersonalEvidenceRejectsRevocationAndAssignmentChangesBeforeBooking() async throws {
        let store = EngineFixtures.store(concepts: [EngineFixtures.concept("c-a")], gaps: [])
        let consent = ConsentRecord(version: 1, grantedAt: Date(timeIntervalSince1970: 0))
        let personal = SpeakJournalContext(ownerID: store.speakJournalContext.ownerID, targetLanguage: "fr",
                                           nativeLanguage: "en", level: .A2, processingConsent: consent, trainingConsent: nil)
        let sessionID = "closed-fixture"
        var session = SpeakFixtures.spoken("je vais hardware store puis à la quincaillerie", id: sessionID)
        session.endedAt = session.startedAt + 120
        session.bridges = [ShownBridge(range: SpeakWordRange(2, 3), span: "hardware store", fragment: phrase,
                                       replaceBefore: 0, lemmaIds: [7], shownAt: 1.7)]
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let key = SpeakArchiveKey(ownerID: personal.ownerID, language: "fr", sessionID: sessionID)
        let evidence = SpeakAnalysisEvidence(concepts: [], matches: [match(SpeakWordRange(5, 7))])
        try await SpeakArchive(root: root).finish(key: key, generation: 1, session: session, recordingURL: nil,
                                                 analysisPending: false, analysisEvidence: evidence)
        let archive = SpeakArchive(root: root)
        let retained = try #require(await archive.entry(for: key))
        var school = personal
        school.assignmentContextID = "assignment-fixture"
        let revoked = SpeakJournalContext(ownerID: personal.ownerID, targetLanguage: "fr", nativeLanguage: "en",
                                          level: .A2, processingConsent: nil, trainingConsent: nil)
        let other = SpeakJournalContext(ownerID: "guest:other", targetLanguage: "fr", nativeLanguage: "en",
                                        level: .A2, processingConsent: consent, trainingConsent: nil)
        for current in [revoked, school, other] {
            store.recordJournalEvidence(retained, authorizedBy: personal, current: current)
        }
        #expect(store.speakEvidenceLedger(language: "fr") == SpeakEvidenceLedger())
        #expect(try await archive.entries(ownerID: other.ownerID, language: "fr").isEmpty)

        store.recordJournalEvidence(retained, authorizedBy: personal, current: personal)
        store.recordJournalEvidence(retained, authorizedBy: personal, current: personal)
        #expect(store.speakEvidenceLedger(language: "fr").phraseTargets.map(\.timesNeeded) == [1])
        #expect(store.concept("c-a")?.proof.productiveDays.isEmpty == true)
    }

    private func origin(for session: SpeakSession) -> SpeakJournalEvidenceOrigin {
        SpeakJournalEvidenceOrigin(ownerID: owner, sessionID: session.id, generation: 1,
                                   targetLanguage: session.language, nativeLanguage: session.nativeLanguage,
                                   startedAt: session.startedAt)
    }

    private func match(_ range: SpeakWordRange) -> SpeakMatch {
        SpeakMatch(m: "m1", sentence: 0, conceptId: "c-a", form: phrase, range: range)
    }
}
