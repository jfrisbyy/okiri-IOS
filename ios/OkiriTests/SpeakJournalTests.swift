import Foundation
import Testing
@testable import Okiri

@MainActor
struct SpeakJournalTests {
    private func context(target: String = "fr", owner: String = "guest:fixture",
                         consent: ConsentRecord? = nil, assignment: String? = nil) -> SpeakJournalContext {
        SpeakJournalContext(ownerID: owner, targetLanguage: target, nativeLanguage: "en", level: .A2,
                            processingConsent: consent, trainingConsent: nil, assignmentContextID: assignment)
    }

    @Test func guidedScopeSettlesOnceAndFreeEntryGetsNewIdentity() throws {
        let journal = SpeakJournal()
        let prompt = SpeakingPrompt(id: "fixture-prompt", text: "Décris le trajet.",
                                    challenge: "Donne deux détails.", vocabularyFocus: [])
        let guided = try #require(journal.begin(context: context(), prompt: prompt))
        #expect(guided.prompt == prompt)
        #expect(journal.begin(context: context(), prompt: nil) == nil)
        #expect(journal.beginFinish(guided))
        #expect(!journal.beginFinish(guided))
        #expect(journal.settle(guided, context: context()))
        #expect(!journal.settle(guided, context: context()))

        let free = try #require(journal.begin(context: context(), prompt: nil))
        #expect(free.prompt == nil)
        #expect(free.sessionID != guided.sessionID)
        #expect(free.generation > guided.generation)
        #expect(!journal.beginFinish(guided))
    }

    @Test func cancellationAndContextChangesRejectPriorResult() throws {
        let journal = SpeakJournal()
        let granted = ConsentRecord(version: 1, grantedAt: Date(timeIntervalSince1970: 0))
        let original = context(consent: granted, assignment: "fixture-assignment")
        let french = try #require(journal.begin(context: original, prompt: nil))
        #expect(journal.beginFinish(french))
        #expect(!journal.settle(french, context: context(consent: granted)))
        #expect(!journal.settle(french, context: context(assignment: "fixture-assignment")))
        #expect(!journal.settle(french, context: context(owner: "guest:next", consent: granted, assignment: "fixture-assignment")))
        journal.cancel()
        let spanish = try #require(journal.begin(context: context(target: "es"), prompt: nil))
        #expect(!journal.settle(french, context: spanish.context))
        #expect(journal.isCurrent(spanish, context: spanish.context))
    }

    @Test func liveMixedLanguageReplayClosesAndReopensUnderOriginalScope() async throws {
        let date = ReplayClock()
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let archive = SpeakArchive(root: root)
        let assist = SpeakJournalAssist(segment: { request, _, authorized in
            guard authorized(), let word = request.words.first(where: { $0.w == "ferretería" }) else {
                return SpanDetectionResponse(spans: [], sessionId: request.sessionId, generation: request.generation,
                                             revision: request.revision, range: request.range)
            }
            let spanish = DetectedSpan(range: SpeakWordRange(word.i, word.i), lang: .unsure, said: word.w, sourceLanguage: "es")
            return SpanDetectionResponse(spans: [spanish], sessionId: request.sessionId, generation: request.generation,
                                         revision: request.revision, range: request.range)
        }, bridge: { request, _, _ in
            date.requests.append(request)
            return BridgeResponse(aside: false, isTargetWord: false, candidates: [
                BridgeCandidate(replaceBefore: 1, fragment: "à la quincaillerie", lex: SpeakLex(lemmaIds: [42], bands: [7]))
            ])
        })
        let journal = SpeakJournal(assist: assist, archive: archive, now: { date.now })
        let consent = ConsentRecord(version: 1, grantedAt: date.now)
        let french = context(consent: consent)
        let prompt = SpeakingPrompt(id: "fixture-feed", text: "Raconte ton trajet.", challenge: "", vocabularyFocus: [])
        let scope = try #require(journal.begin(context: french, prompt: prompt, now: date.now))
        let table = SpeakRoutingTable(version: 2, agentLanguages: [], recognisers: ["fr": .liveTagged, "en": .liveTagged, "es": .liveTagged])
        let plan = SpeakTranscriptPlan.journal(language: "fr", nativeLanguage: "en", table: table, liveStreaming: true)
        journal.configure(scope, plan: plan, table: table, isAuthorized: { true })
        let first = event(0, ["Hier", "je", "suis", "allé", "au", "hardware", "store", "pour."], native: 5...6)
        date.now += 2.6
        journal.receive(first, from: scope)
        journal.receive(first, from: scope)
        try await waitUntil { journal.liveHint != nil }
        let live = try #require(journal.liveHint)
        #expect(live.text == "à la quincaillerie")
        journal.markHintDisplayed(live)
        journal.markHintDisplayed(live)
        #expect(journal.displayLatencies.count == 1)
        #expect(abs((journal.displayLatencies.first ?? 0) - 1.2) < 0.001)

        date.now += 3
        journal.receive(event(1, ["Ensuite", "la", "ferretería", "a", "fermé."]), from: scope)
        try await waitUntil { journal.liveHint?.id != live.id && journal.liveHint != nil }
        journal.markHintDisplayed(try #require(journal.liveHint))
        #expect(date.requests.count == 2)
        #expect(date.requests.last?.sourceLanguage == "es")
        #expect(journal.beginFinish(scope))
        #expect(journal.liveHint == nil)
        #expect(await journal.finish(scope, outcome: .nothingHeard, reason: .swipe, currentContext: { french }))
        #expect(!(await journal.finish(scope, outcome: .nothingHeard, reason: .swipe, currentContext: { french })))
        let reopened = SpeakArchive(root: root)
        let saved = try #require(await reopened.entry(for: scope.archiveKey))
        #expect(saved.session.promptId == prompt.id)
        #expect(saved.session.bridges.map(\.fragment) == ["à la quincaillerie", "à la quincaillerie"])
        #expect(saved.session.words.first(where: { $0.text == "ferretería" })?.sourceLanguage == "es")
        #expect(try await reopened.entries(ownerID: french.ownerID, language: "es").isEmpty)
    }

    @Test func cancelledCaptureIgnoresOldRecognitionAndNeverArchivesIt() async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let archive = SpeakArchive(root: root)
        let journal = SpeakJournal(archive: archive)
        let consent = ConsentRecord(version: 1, grantedAt: Date())
        let french = try #require(journal.begin(context: context(consent: consent), prompt: nil))
        journal.configure(french, plan: .journal(language: "fr", nativeLanguage: "en", table: .empty), isAuthorized: { true })
        journal.cancel()
        let spanish = try #require(journal.begin(context: context(target: "es", consent: consent), prompt: nil))
        journal.configure(spanish, plan: .journal(language: "es", nativeLanguage: "en", table: .empty), isAuthorized: { true })
        journal.receive(event(0, ["Cancelled", "fixture."]), from: french)
        #expect(journal.liveHint == nil)
        #expect(!(await journal.finish(french, outcome: .text("Cancelled fixture."), reason: .swipe, currentContext: { spanish.context })))
        #expect(try await archive.entry(for: french.archiveKey) == nil)
    }

    private func event(_ sequence: Int, _ tokens: [String], native: ClosedRange<Int>? = nil) -> SpeakTimelineEvent {
        let words = tokens.enumerated().map { offset, token in
            let start = Double(sequence * 3) + Double(offset) * 0.2
            return SpokenWord(index: offset, text: token, start: start, end: start + 0.2, confidence: 0.95,
                              lang: native?.contains(offset) == true ? .native : .target)
        }
        return SpeakTimelineEvent(sequence: sequence, revision: 1, words: words, sentences: [SpeakWordRange(0, words.count - 1)], isFinal: true)
    }

    private func waitUntil(_ condition: () -> Bool) async throws {
        let clock = ContinuousClock()
        let deadline = clock.now.advanced(by: .seconds(2))
        while !condition() && clock.now < deadline { try await Task.sleep(for: .milliseconds(1)) }
        try #require(condition())
    }

    private final class ReplayClock {
        var now = Date(timeIntervalSince1970: 100)
        var requests: [BridgeRequest] = []
    }
}
