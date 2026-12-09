import Foundation
import Testing
@testable import Okiri

struct SpeakJournalRecognitionTests {
    @Test func providerFragmentsSettleOneSentenceAndLeaveTheNextPartialOpen() throws {
        var adapter = adapter()
        var timeline = SpeakTranscriptTimeline()
        var detector = IncrementalSpanDetection(sessionId: "synthetic-journal", language: "fr",
                                                nativeLanguage: "en", generation: 4, sourceLanguages: ["es"])
        let first = try packet("first", 1, words: [
            Token("Hier", 0, 0.2), Token("au", 0.2, 0.4), Token("hard", 0.4, 0.7, "en")
        ])
        let partial = adapter.receive(first)
        let partialEvent = try #require(partial)
        let partialSnapshot = timeline.apply(partialEvent)
        #expect(partialSnapshot?.words.last?.text == "hard")
        #expect(partialSnapshot?.words.last?.state == .volatile)

        let revised = try packet("first", 2, words: [
            Token("Hier", 0, 0.2), Token("au", 0.2, 0.4), Token("hardware", 0.4, 0.7, "en")
        ])
        let revision = adapter.receive(revised)
        let revisedEvent = try #require(revision)
        let revisedSnapshot = timeline.apply(revisedEvent)
        #expect(revisedSnapshot?.words.last?.text == "hardware")
        let stale = adapter.receive(first)
        let repeatedPartial = adapter.receive(revised)
        #expect(stale == nil)
        #expect(repeatedPartial == nil)

        let finalA = try packet("first", 3, final: true, words: [
            Token("Hier", 0, 0.2), Token("au", 0.2, 0.4), Token("hardware", 0.4, 0.7, "en")
        ])
        let firstFinal = adapter.receive(finalA)
        let firstFinalEvent = try #require(firstFinal)
        let settledPrefix = timeline.apply(firstFinalEvent)
        let prefix = try #require(settledPrefix)
        #expect(prefix.words.allSatisfy { $0.state == .final })
        #expect(prefix.sentences.isEmpty)
        let premature = detector.requests(words: prefix.words, sentences: prefix.sentences,
                                          revision: firstFinalEvent.revision, sessionEnded: false)
        #expect(premature.isEmpty)
        let repeatedFinal = adapter.receive(finalA)
        #expect(repeatedFinal == nil)

        let finalB = try packet("second", 1, final: true, words: [
            Token("hardware", 0.42, 0.73, "en"),
            Token("store", 0.68, 1, "en-US"),
            Token("pour", 1, 1.2),
            Token("du", 1.2, 1.4),
            Token("pain.", 1.4, 1.6)
        ])
        let secondFinal = adapter.receive(finalB)
        let secondFinalEvent = try #require(secondFinal)
        let completed = timeline.apply(secondFinalEvent)
        let snapshot = try #require(completed)
        #expect(Array(snapshot.words.prefix(3)) == prefix.words)
        #expect(snapshot.words.map(\.text) == ["Hier", "au", "hardware", "store", "pour", "du", "pain."])
        #expect(snapshot.words.map(\.index) == Array(0...6))
        #expect(snapshot.words[3].start == 0.7)
        #expect(snapshot.words[3].lang == .native)
        #expect(snapshot.completedSpans.count == 1)
        #expect(snapshot.completedSpans.first?.end == 1.6)

        let next = try packet("third", 1, words: [Token("Après", 1.8, 2)])
        let nextPartial = adapter.receive(next)
        let nextEvent = try #require(nextPartial)
        let continued = timeline.apply(nextEvent)
        let active = try #require(continued)
        let requests = detector.requests(words: active.words, sentences: active.sentences,
                                         revision: nextEvent.revision, sessionEnded: false)
        let request = try #require(requests.first)
        #expect(requests.count == 1)
        #expect(request.range == SpeakWordRange(0, 6))
        #expect(request.words.map(\.w) == snapshot.words.map(\.text))
        #expect(active.completedSpans == snapshot.completedSpans)
        #expect(active.words.last?.state == .volatile)
        let finalTail = try packet("third", 2, final: true, words: [Token("Après", 1.8, 2)])
        let finalTailResult = adapter.receive(finalTail)
        _ = timeline.apply(try #require(finalTailResult))
        let openTail = try packet("fourth", 1, words: [Token("je", 2, 2.2)])
        let openTailResult = adapter.receive(openTail)
        _ = timeline.apply(try #require(openTailResult))
        #expect(timeline.snapshot.sentences == [SpeakWordRange(0, 6)])
        let closed = timeline.finish()
        #expect(closed.sentences == [SpeakWordRange(0, 6), SpeakWordRange(7, 7)])
        #expect(closed.words[7].state == .final)
        #expect(closed.words.last?.state == .unfinalised)
    }

    @Test func reconnectKeepsFinalsAndRejectsForeignOrRetiredPackets() throws {
        var adapter = adapter()
        let initial = try packet("first", 1, final: true, words: [Token("Je", 0, 0.2)])
        let first = adapter.receive(initial)
        #expect(first?.words.first?.state == .final)
        let wrongSession = try packet("next", 1, sessionID: "other-language-journal", stream: 12,
                                      words: [Token("Hola", 0.4, 0.6, "es")])
        let wrongGeneration = try packet("next", 1, generation: 5, stream: 12,
                                         words: [Token("Hola", 0.4, 0.6, "es")])
        let foreign = adapter.receive(wrongSession)
        let wrongCapture = adapter.receive(wrongGeneration)
        #expect(foreign == nil)
        #expect(wrongCapture == nil)

        let replay = try packet("first", 2, stream: 1, final: true, words: [Token("Je", 0, 0.2)])
        let retired = try packet("next", 1, stream: 0, final: true, words: [Token("fin.", 0.2, 0.4)])
        let repeated = adapter.receive(replay)
        let retiredUpdate = adapter.receive(retired)
        #expect(repeated == nil)
        #expect(retiredUpdate == nil)

        let connected = try packet("next", 1, stream: 1, offset: 0.5, final: true,
                                   words: [Token("marche.", 0, 0.2)])
        let result = adapter.receive(connected)
        #expect(result?.words.map(\.text) == ["Je", "marche."])
        #expect(result?.words.last?.start == 0.5)
        #expect(result?.sentences == [SpeakWordRange(0, 1)])
    }

    @Test func languageTagsRequireKnownCodesAndConfidentTaggedRecognition() throws {
        let words = [
            Token("Hier", 0, 0.2, "FR-fr"),
            Token("store", 0.2, 0.4, "en"),
            Token("ferretería", 0.4, 0.6, "es-MX"),
            Token("terra", 0.6, 0.8, "it"),
            Token("incertain", 0.8, 1, "en/es"),
            Token("faible", 1, 1.2, "en", confidence: 0.5),
            Token("ambigu", 1.2, 1.4, nil)
        ]
        let input = try packet("languages", 1, final: true, words: words)
        var tagged = adapter()
        let taggedResult = tagged.receive(input)
        #expect(taggedResult?.words.map(\.lang) == [.target, .native, .unsure, .unsure, .unsure, .unsure, .unsure])
        #expect(taggedResult?.words.compactMap(\.sourceLanguage) == ["es"])
        var targetOnly = adapter(tagsAreEvidence: false)
        let targetResult = targetOnly.receive(input)
        #expect(targetResult?.words.allSatisfy { $0.lang == .unsure && $0.sourceLanguage == nil } == true)
    }

    @Test func malformedOrOversizedProviderDataLeavesTheCurrentRevisionUsable() throws {
        var adapter = adapter()
        let initial = try packet("first", 1, words: [Token("Val", 0, 0.2)])
        let provisional = adapter.receive(initial)
        #expect(provisional?.words.last?.text == "Val")
        let oversized = SpeakJournalRecognitionPacket(sessionID: "synthetic-journal", generation: 4,
                                                      streamGeneration: 5, segmentID: "first",
                                                      revision: 2, offset: 0, data: Data(repeating: 0, count: 256 * 1024))
        let inverted = try packet("first", 2, stream: 6, final: true, words: [Token("invalide", 2, 1)])
        let stale = try packet("first", 1, stream: 7, final: true, words: [Token("ancien", 0, 0.2)])
        let tooLarge = adapter.receive(oversized)
        let invalidTimes = adapter.receive(inverted)
        let invalidRevision = adapter.receive(stale)
        #expect(tooLarge == nil)
        #expect(invalidTimes == nil)
        #expect(invalidRevision == nil)
        let valid = try packet("first", 2, final: true, words: [Token("Valide.", 0, 0.3)])
        let result = adapter.receive(valid)
        #expect(result?.words.map(\.text) == ["Valide."])
    }

    private func adapter(tagsAreEvidence: Bool = true) -> SpeakJournalRecognitionAdapter {
        SpeakJournalRecognitionAdapter(sessionID: "synthetic-journal", generation: 4, targetLanguage: "fr",
                                       nativeLanguage: "en", sourceLanguages: ["fr", "en", "es"],
                                       tagsAreEvidence: tagsAreEvidence)
    }

    private struct Token {
        let text: String
        let start: Double
        let end: Double
        let language: String?
        let confidence: Double

        init(_ text: String, _ start: Double, _ end: Double, _ language: String? = "fr", confidence: Double = 0.95) {
            self.text = text
            self.start = start
            self.end = end
            self.language = language
            self.confidence = confidence
        }

        var json: [String: Any] {
            var value: [String: Any] = ["word": text.trimmingCharacters(in: .punctuationCharacters),
                                        "punctuated_word": text, "start": start, "end": end, "confidence": confidence]
            if let language { value["language"] = language }
            return value
        }
    }

    private func packet(_ id: String, _ revision: Int, sessionID: String = "synthetic-journal",
                        generation: Int = 4, stream: Int = 0, offset: Double = 0, final: Bool = false,
                        words: [Token]) throws -> SpeakJournalRecognitionPacket {
        let data = try JSONSerialization.data(withJSONObject: ["type": "Results", "is_final": final,
                                                                "speech_final": false,
                                                                "channel": ["alternatives": [["words": words.map(\.json)]]]])
        return SpeakJournalRecognitionPacket(sessionID: sessionID, generation: generation, streamGeneration: stream,
                                             segmentID: id, revision: revision, offset: offset, data: data)
    }
}
