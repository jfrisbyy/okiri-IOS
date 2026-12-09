import Foundation
import Testing
@testable import Okiri

/// Simulates a process stopping after committing the concept booking and before its planner marker.
private nonisolated final class InterruptSpeakLedgerDefaults: UserDefaults {
    var interruptNextMarker = false

    override func set(_ value: Any?, forKey defaultName: String) {
        if defaultName == AppStore.speakEvidenceLedgersKey, interruptNextMarker {
            interruptNextMarker = false
            return
        }
        super.set(value, forKey: defaultName)
    }
}

@MainActor
struct DurableSpeakEvidenceTests {
    private let now = EngineFixtures.now
    private let registry: [TargetLanguageConfig] = [.french, .synthetic("es")]
    private let conceptId = "negation"
    private let match = SpeakMatch(m: "m1", sentence: 0, conceptId: "negation", form: "synthetic sample",
                                   range: SpeakWordRange(1, 2))

    private func session(_ id: String, language: String = "fr", at date: Date,
                         assisted: Bool = false, uncertain: Bool = false) -> SpeakSession {
        let bridges = assisted
            ? [ShownBridge(range: nil, span: "private-source", fragment: "synthetic sample", replaceBefore: 0,
                           lemmaIds: [], shownAt: 0)]
            : []
        var session = SpeakFixtures.spoken("w0 synthetic sample w3", language: language, bridges: bridges, id: id)
        session.startedAt = date
        if uncertain { session.words[1].lang = .unsure }
        return session
    }

    private func origin(_ session: SpeakSession, in store: AppStore,
                        scope: SpeakEvidenceScope = .personal) throws -> SpeakEvidenceOrigin {
        try #require(store.speakEvidenceOrigin(for: session, scope: scope))
    }

    @Test func parkedReplaySurvivesFailedMarkerRelaunchAndLanguageRoundTrip() throws {
        let name = "speak-durable-\(UUID().uuidString)"
        let defaults = try #require(InterruptSpeakLedgerDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }
        let before = AppStore(persistence: defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        #expect(!before.beginSession(userId: "fixture-learner"))
        before.recordLearningActivity(now: now - EngineFixtures.day)

        let echo = session("echo-id", language: " FR ", at: now, assisted: true)
        let echoOrigin = try origin(echo, in: before)
        #expect(echoOrigin.languageCode == "fr")
        let uncertain = session("uncertain-id", at: now, uncertain: true)
        let uncertainOrigin = try origin(uncertain, in: before)
        let independent = session("later-id", at: now + EngineFixtures.day)
        let personalOrigin = try origin(independent, in: before)
        let classOrigin = try origin(independent, in: before, scope: .classroom("fixture-class"))

        for _ in 0..<2 {
            let plan = before.recordSpeakSession(echo, origin: echoOrigin, analysis: nil, matches: [match])
            #expect(plan.decisions.isEmpty)
            #expect(plan.matches.first?.assisted == true)
        }
        #expect(before.recordSpeakSession(uncertain, origin: uncertainOrigin, analysis: nil, matches: [match])
            .matches.first?.failed == [.g2Language])
        #expect(before.concept(conceptId)?.proof.isEmpty == true)
        try #require(before.switchTargetLanguage(to: "es", now: now))
        let reloaded = AppStore(persistence: defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        try #require(reloaded.activeLanguageCode == "es")
        let spanishEcho = session("echo-id", language: "es", at: now, assisted: true)
        let spanishOrigin = try origin(spanishEcho, in: reloaded)
        #expect(reloaded.recordSpeakSession(spanishEcho, origin: spanishOrigin, analysis: nil, matches: [match]).decisions.isEmpty)
        #expect(reloaded.speakEvidenceReceipt(for: echoOrigin)?.blockedMatches?.first?.assisted == true)
        let replayedEcho = session(echo.id, at: now)
        let replayedUncertainty = session(uncertain.id, at: now)
        #expect(reloaded.recordSpeakSession(replayedEcho, origin: echoOrigin, analysis: nil, matches: [match]).decisions.isEmpty)
        #expect(reloaded.recordSpeakSession(replayedUncertainty, origin: uncertainOrigin, analysis: nil, matches: [match]).decisions.isEmpty)
        #expect(reloaded.recordSpeakSession(spanishEcho, origin: echoOrigin, analysis: nil, matches: [match]).bookingStatus == .rejected)
        #expect(reloaded.recordSpeakSession(independent, origin: classOrigin, analysis: nil, matches: [match]).bookingStatus == .held)
        #expect(reloaded.parkedLanguageRecord("fr")?.concepts?.first { $0.id == conceptId }?.proof.isEmpty == true)
        #expect(reloaded.concept(conceptId)?.observationCount == 0)

        let queuedOrigin = try JSONDecoder().decode(SpeakEvidenceOrigin.self, from: JSONEncoder().encode(personalOrigin))
        defaults.interruptNextMarker = true
        let interrupted = reloaded.recordSpeakSession(independent, origin: queuedOrigin, analysis: nil, matches: [match])
        #expect(interrupted.bookingStatus == .held)
        #expect(reloaded.speakEvidenceLedger(language: "fr").booked[queuedOrigin.plannerSessionId] == nil)
        #expect(reloaded.speakEvidenceReceipt(for: queuedOrigin)?.decisions.map(\.correct) == [true])

        let retry = AppStore(persistence: defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        for _ in 0..<2 {
            let replay = retry.recordSpeakSession(independent, origin: queuedOrigin, analysis: nil, matches: [match])
            #expect(replay.bookingStatus == .duplicate)
            #expect(replay.decisions.isEmpty)
        }
        #expect(retry.activeLanguageCode == "es")
        #expect(retry.speakEvidenceLedger(language: "fr").booked[queuedOrigin.plannerSessionId] == ["c:\(conceptId)"])
        #expect(retry.concept(conceptId)?.proof.isEmpty == true)
        #expect(retry.concept(conceptId)?.observationCount == 0)
        try #require(retry.switchTargetLanguage(to: "fr", now: now + 4 * EngineFixtures.day))
        let reopened = AppStore(persistence: defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        let proved = try #require(reopened.concept(conceptId))
        #expect(proved.observationCount == Tuning.speakEvidenceWeight)
        #expect(proved.proof.productiveDays == [queuedOrigin.dayKey])
        #expect(proved.lastQualifyingEvidenceAt == independent.startedAt)
        #expect(reopened.speakEvidenceReceipt(for: queuedOrigin)?.origin.occurredAt == independent.startedAt)
        #expect(reopened.recordSpeakSession(independent, origin: queuedOrigin, analysis: nil, matches: [match]).bookingStatus == .duplicate)
        let snapshot = String(decoding: try JSONEncoder().encode(reopened.makeSnapshot()), as: UTF8.self)
        #expect(!snapshot.contains(independent.id) && !snapshot.contains("private-source") && !snapshot.contains(match.form))
    }

    @Test func firstSignInDoesNotReuseAGuestPlannerMarkerForTheSameEventId() throws {
        let store = AppStore(persistence: nil)
        let guest = session("guest-and-account-event", at: now)
        let guestOrigin = try origin(guest, in: store)
        #expect(store.recordSpeakSession(guest, origin: guestOrigin, analysis: nil, matches: [match]).bookingStatus == .booked)
        #expect(!store.beginSession(userId: "new-account"))

        let account = session(guest.id, at: now + EngineFixtures.day)
        let accountOrigin = try origin(account, in: store)
        #expect(store.recordSpeakSession(account, origin: accountOrigin, analysis: nil, matches: [match]).bookingStatus == .booked)
        #expect(store.recordSpeakSession(guest, origin: guestOrigin, analysis: nil, matches: [match]).bookingStatus == .rejected)
        #expect(store.concept(conceptId)?.proof.productiveDays == [guestOrigin.dayKey, accountOrigin.dayKey])
    }

    @Test func targetAndLearnerIdentityArePartOfBooking() throws {
        let store = AppStore(persistence: nil, languageRegistry: registry, allowsSyntheticLanguages: true)
        _ = store.beginSession(userId: "fixture-one")
        let french = session("same-event", at: now)
        let frenchOrigin = try origin(french, in: store)
        #expect(store.recordSpeakSession(french, origin: frenchOrigin, analysis: nil, matches: [match]).bookingStatus == .booked)
        try #require(store.switchTargetLanguage(to: "es", now: now))
        let spanish = session("same-event", language: "es", at: now + EngineFixtures.day)
        let spanishOrigin = try origin(spanish, in: store)
        #expect(store.recordSpeakSession(spanish, origin: spanishOrigin, analysis: nil, matches: [match]).bookingStatus == .booked)
        #expect(store.concept(conceptId)?.proof.productiveDays == [spanishOrigin.dayKey])
        #expect(store.parkedLanguageRecord("fr")?.concepts?.first { $0.id == conceptId }?.proof.productiveDays == [frenchOrigin.dayKey])
        #expect(store.beginSession(userId: "fixture-two"))
        #expect(store.recordSpeakSession(spanish, origin: spanishOrigin, analysis: nil, matches: [match]).bookingStatus == .rejected)
        #expect(store.concept(conceptId)?.proof.isEmpty == true)
    }

    @Test func contradictoryGradesForTheSameSpanCannotProduceProof() throws {
        let store = AppStore(persistence: nil)
        let sameMatch = session("opposite-verdicts", at: now)
        let sameOrigin = try origin(sameMatch, in: store)
        let raw = SpeakAnalysis(sessionId: sameMatch.id, uses: [SpeakUse(m: match.m, verdict: .correct),
                                                               SpeakUse(m: match.m, verdict: .incorrect),
                                                               SpeakUse(m: match.m, verdict: .correct)])
        let wire = try JSONEncoder().encode(raw)
        let analysis = try #require(SpeakAnalysisParser.parse(wire, session: sameMatch, knownConceptIds: [conceptId],
                                                              sentMatchIds: [match.m]))
        #expect(analysis.uses.count == 2)
        let plan = store.recordSpeakSession(sameMatch, origin: sameOrigin, analysis: analysis, matches: [match])
        #expect(plan.decisions.isEmpty)
        #expect(plan.matches.first?.failed == [.conflictingGrade])

        let sameSpan = session("overlapping-grade", at: now + EngineFixtures.day)
        let sameSpanOrigin = try origin(sameSpan, in: store)
        let countedIssue = SpeakFixtures.issue(at: match.range, said: "synthetic sample", better: "another sample", conceptId: conceptId)
        let disagreement = SpeakAnalysis(sessionId: sameSpan.id, issues: [countedIssue], uses: [SpeakUse(m: match.m, verdict: .correct)])
        let guarded = store.recordSpeakSession(sameSpan, origin: sameSpanOrigin, analysis: disagreement, matches: [match])
        #expect(guarded.decisions.map(\.correct) == [false])
        #expect(guarded.matches.first?.failed == [.conflictingGrade])
        #expect(store.concept(conceptId)?.proof.isEmpty == true)
    }
}
