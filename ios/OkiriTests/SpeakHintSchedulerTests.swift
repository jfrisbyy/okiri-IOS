import Foundation
import Testing
@testable import Okiri

@MainActor
struct SpeakHintSchedulerTests {
    private let start = Date(timeIntervalSince1970: 100)
    private let scope = SpeakHintScope(sessionId: "synthetic-french-journal", generation: 1, language: "fr",
                                      nativeLanguage: "en", level: .A2)
    private let span = CodeSwitchSpan(lang: .native, range: SpeakWordRange(5, 6), start: 1, end: 2,
                                      ended: true, checkTarget: false)

    private var words: [SpokenWord] {
        ["Hier", "je", "suis", "allé", "au", "hardware", "store", "pour"].enumerated().map { index, text in
            SpokenWord(index: index, text: text, start: 0, end: 2, confidence: 0.99,
                       lang: span.range.contains(index) ? .native : .target)
        }
    }

    @Test func recordsDisplayTimeAndKeepsLateAndStaleHintsOutOfShownEvidence() async throws {
        let harness = Harness(date: start.addingTimeInterval(2))
        let scheduler = makeScheduler(harness)
        defer { harness.releasePending() }

        submit(scheduler, harness, revision: 1)
        submit(scheduler, harness, revision: 1)
        try await until { harness.calls.count == 1 }
        let request = try #require(harness.calls.first)
        #expect(request.before == "Hier je suis allé au")
        #expect(request.after == "pour")
        #expect(request.learningLemmaIds.isEmpty)

        harness.date = start.addingTimeInterval(2.8)
        harness.completeNext()
        try await until { harness.deliveries.count == 1 }
        let live = try #require(harness.deliveries.first)
        #expect(live.1 == .live)
        #expect(live.0.range == span.range)
        #expect(live.0.display.fragment == "à la quincaillerie")
        #expect(scheduler.displayLatencies.isEmpty)
        let shown = try #require(scheduler.didDisplay(live.0, at: start.addingTimeInterval(3.2)))
        #expect(shown.span == "hardware store")
        #expect(abs(shown.shownAt - 3.2) < 0.001)
        #expect(scheduler.didDisplay(live.0, at: start.addingTimeInterval(3.3)) == nil)
        #expect(scheduler.displayLatencies.count == 1)
        #expect(abs((scheduler.displayLatencies.first ?? 0) - 1.2) < 0.001)

        submit(scheduler, harness, revision: 2)
        try await until { harness.calls.count == 2 }
        scheduler.supersede(overlapping: span.range, withRevision: 3)
        submit(scheduler, harness, revision: 2)
        submit(scheduler, harness, revision: 3)
        harness.completeNext()
        try await until { harness.calls.count == 3 }
        #expect(harness.deliveries.count == 1)

        harness.date = start.addingTimeInterval(8.1)
        harness.completeNext()
        try await until { harness.deliveries.count == 2 }
        let late = try #require(harness.deliveries.last)
        #expect(late.1 == .recap)
        #expect(late.0.scope == scope)
        #expect(late.0.revision == 3)
        #expect(scheduler.didDisplay(late.0, at: harness.date) == nil)
        #expect(scheduler.displayLatencies.count == 1)
    }

    @Test func routesAStillAuthorizedResultToRecapAfterFinish() async throws {
        let harness = Harness(date: start.addingTimeInterval(2))
        let scheduler = makeScheduler(harness)
        defer { harness.releasePending() }

        submit(scheduler, harness, revision: 1)
        try await until { harness.calls.count == 1 }
        scheduler.finish()
        harness.completeNext()
        try await until { harness.deliveries.count == 1 }
        let late = try #require(harness.deliveries.first)
        #expect(late.0.scope == scope)
        #expect(late.1 == .recap)
        #expect(scheduler.displayLatencies.isEmpty)
    }

    @Test func oneRetryReusesTheScopedRequestAndCoalescesDuplicateSubmissions() async throws {
        let harness = Harness(date: start.addingTimeInterval(2))
        let scheduler = makeScheduler(harness)
        defer { harness.releasePending() }

        submit(scheduler, harness, revision: 1)
        try await until { harness.calls.count == 1 }
        let original = try #require(harness.calls.first)
        #expect(original.sessionId == scope.sessionId)
        #expect(original.generation == scope.generation)
        #expect(original.range == span.range)
        #expect(original.revision == 1)
        submit(scheduler, harness, revision: 1)
        harness.failNextRetryably()
        try await until { harness.calls.count == 2 }
        #expect(harness.calls.last == original)
        submit(scheduler, harness, revision: 1)
        harness.completeNext()
        try await until { harness.deliveries.count == 1 }
        #expect(harness.calls.count == 2)
        #expect(harness.deliveries[0].0.range == span.range)
        #expect(harness.deliveries[0].1 == .live)
    }

    @Test func rechecksAuthorizationAfterTransportAndBeforeAcknowledgingDisplay() async throws {
        let harness = Harness(date: start.addingTimeInterval(2))
        let scheduler = makeScheduler(harness)
        defer { harness.releasePending() }

        submit(scheduler, harness, revision: 1)
        try await until { harness.calls.count == 1 }
        harness.completeNext()
        try await until { harness.deliveries.count == 1 }
        let pending = try #require(harness.deliveries.first)
        harness.authorized = false
        #expect(scheduler.didDisplay(pending.0, at: harness.date) == nil)

        harness.authorized = true
        submit(scheduler, harness, revision: 2)
        try await until { harness.calls.count == 2 }
        scheduler.cancel()
        harness.authorized = false
        harness.completeNext()
        await Task.yield()
        #expect(harness.deliveries.count == 1)
        #expect(scheduler.displayLatencies.isEmpty)
    }

    private func makeScheduler(_ harness: Harness) -> SpeakHintScheduler {
        SpeakHintScheduler(scope: scope, sessionStartedAt: start, request: harness.request, now: { harness.date })
    }

    private func submit(_ scheduler: SpeakHintScheduler, _ harness: Harness, revision: Int) {
        scheduler.submit(span: span, revision: revision, words: words, sentences: [SpeakWordRange(0, 7)],
                         spanEndedAt: start.addingTimeInterval(2), learning: [99],
                         knownProbability: { id, _ in id == 42 ? 1 : 0 }, authorized: { harness.authorized }) {
            harness.deliveries.append(($0, $1))
        }
    }

    private func until(_ predicate: () -> Bool) async throws {
        // Counted, not timed: every pass needs the main actor, so a loaded full run (long main-actor
        // simulations in other suites) slows the loop down instead of exhausting a wall-clock deadline.
        for _ in 0..<4000 where !predicate() { try await Task.sleep(for: .milliseconds(1)) }
        try #require(predicate())
    }

    private final class Harness {
        var date: Date
        var authorized = true
        var calls: [BridgeRequest] = []
        var deliveries: [(SpeakHintResult, SpeakHintDestination)] = []
        var pending: [CheckedContinuation<BridgeResponse, any Error>] = []

        init(date: Date) { self.date = date }

        func request(_ body: BridgeRequest) async throws -> BridgeResponse {
            calls.append(body)
            return try await withCheckedThrowingContinuation { pending.append($0) }
        }

        func completeNext() {
            pending.removeFirst().resume(returning: BridgeResponse(aside: false, isTargetWord: false, candidates: [
                BridgeCandidate(replaceBefore: 1, fragment: "à la boutique", lex: SpeakLex(lemmaIds: [99], bands: [6])),
                BridgeCandidate(replaceBefore: 1, fragment: "à la quincaillerie", lex: SpeakLex(lemmaIds: [42], bands: [7])),
            ]))
        }

        func failNextRetryably() {
            pending.removeFirst().resume(throwing: SpeakAssistClient.Failure.status(503))
        }

        func releasePending() {
            while !pending.isEmpty { completeNext() }
        }
    }
}
