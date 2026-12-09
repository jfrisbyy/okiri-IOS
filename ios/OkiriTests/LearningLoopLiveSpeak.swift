import Foundation
import Testing
@testable import Okiri

@MainActor
enum LearningLoopLiveSpeak {
    private final class Host {
        var time: Date
        var current: SpeakJournalContext
        init(at start: Date, context: SpeakJournalContext) {
            time = start
            current = context
        }

        // Private close is authorized inside finish. The asynchronous consumer
        // next checks after the host has entered a class.
        func closeThenEnterClass() -> SpeakJournalContext {
            let snapshot = current
            current.assignmentContextID = "fixture-class"
            return snapshot
        }
    }

    static func closeHint(in store: AppStore, context: SpeakJournalContext,
                          archive: SpeakArchive, at start: Date) async throws -> SpeakArchiveKey {
        let host = Host(at: start, context: context)
        let assist = SpeakJournalAssist(segment: { _, _, _ in nil }, bridge: { _, _, _ in
            BridgeResponse(aside: false, isTargetWord: false,
                           candidates: [BridgeCandidate(replaceBefore: 0, fragment: "bonjour", lex: nil)])
        })
        let journal = SpeakJournal(assist: assist, archive: archive, now: { host.time }, localLanguageID: { nil })
        let scope = try #require(journal.begin(context: context, prompt: nil, now: start))
        let table = SpeakRoutingTable(version: 2, agentLanguages: [], recognisers: ["fr": .liveTagged, "en": .liveTagged])
        let plan = SpeakTranscriptPlan.journal(language: "fr", nativeLanguage: "en", table: table, liveStreaming: true)
        journal.configure(scope, plan: plan, table: table, isAuthorized: { context.hasSameAuthorization(as: host.current) })
        host.time = start + 2.2
        journal.receive(event(0, ["Je", "voudrais", "dire", "les", "mots", "good", "morning", "ici."],
                              native: 5...6), from: scope)
        let clock = ContinuousClock()
        let until = clock.now.advanced(by: .seconds(3))
        while journal.liveHint == nil && clock.now < until { try await Task.sleep(for: .milliseconds(1)) }
        let hint = try #require(journal.liveHint)
        let display = try #require(journal.markHintDisplayed(hint))
        #expect(abs(display.shownAt - 2.2) < 0.001)
        #expect(journal.markHintDisplayed(hint) == nil)

        let laterWords = ["bonjour"] + Array(repeating: "ensuite", count: 34) + ["voilà."]
        host.time = start + 12
        journal.receive(event(1, laterWords), from: scope)
        host.time = start + 120
        try #require(journal.beginFinish(scope))
        try #require(await journal.finish(scope, outcome: .nothingHeard, reason: .swipe,
                                          currentContext: host.closeThenEnterClass, store: store))
        let retained = try #require(await archive.entry(for: scope.archiveKey))
        let booking = try #require(retained.evidenceOrigin)
        #expect(retained.session.bridges.count == 1)
        #expect(retained.session.bridges.first?.shownAt == display.shownAt)
        #expect(retained.analysisEvidence?.matches.contains { $0.conceptId == "greetings" } == true)
        #expect(store.speakEvidenceReceipt(for: booking) == nil)
        // Offline settlement permits pattern-first replay once Personal returns.
        _ = try #require(await archive.markAnalysisIncomplete(key: scope.archiveKey, generation: scope.generation))
        return scope.archiveKey
    }

    private static func event(_ sequence: Int, _ tokens: [String], native: ClosedRange<Int>? = nil) -> SpeakTimelineEvent {
        let words = tokens.enumerated().map { index, text in
            let time = Double(sequence * 3) + Double(index) * 0.2
            return SpokenWord(index: index, text: text, start: time, end: time + 0.2, confidence: 0.95,
                              lang: native?.contains(index) == true ? .native : .target)
        }
        return SpeakTimelineEvent(sequence: sequence, revision: 1, words: words,
                                  sentences: [.init(0, words.count - 1)], isFinal: true)
    }
}
