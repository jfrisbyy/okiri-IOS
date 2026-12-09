#if DEBUG
import Foundation

/// Synthetic Nova-3 Results captured across two recognition fragments. The
/// second fragment starts on a fresh clock and overlaps the first one.
nonisolated enum SpeakJournalReplay {
    static let table = SpeakRoutingTable(version: 2, agentLanguages: [],
                                         recognisers: ["fr": .liveTagged, "en": .liveTagged, "es": .liveTagged])
    static let hint = "à la quincaillerie"
    static let continued = "Ensuite je rentre."

    static func packets(for scope: SpeakJournalScope) -> [SpeakJournalRecognitionPacket] {
        let opening = [Word("Hier", 0, 0.15), Word("je", 0.15, 0.25), Word("suis", 0.25, 0.4),
                       Word("allé", 0.4, 0.55), Word("au", 0.55, 0.7)]
        let hardware = Word("hardware", 0.7, 0.95, "en")
        let closed = packet(scope, segment: "second", revision: 1, stream: 1, offset: 0.72, final: true, words: [
            Word("hardware", 0, 0.22, "en"), Word("store", 0.21, 0.48, "en"), Word("pour", 0.49, 0.62),
            Word("réparer.", 0.63, 0.79)
        ])
        return [
            packet(scope, segment: "first", revision: 1, final: false, words: opening + [Word("hard", 0.7, 0.9, "und")]),
            packet(scope, segment: "first", revision: 2, final: true, words: opening + [hardware]),
            closed,
            closed,
            packet(scope, segment: "continued", revision: 1, stream: 1, offset: 0.72, final: true, words: [
                Word("Ensuite", 1.38, 1.58), Word("je", 1.58, 1.68), Word("rentre.", 1.68, 1.98, "und")
            ]),
        ]
    }

    static let bridgeResponse = BridgeResponse(aside: false, isTargetWord: false, candidates: [
        BridgeCandidate(replaceBefore: 1, fragment: hint, lex: nil)
    ])

    private struct Word {
        let text: String
        let start: Double
        let end: Double
        let language: String

        init(_ text: String, _ start: Double, _ end: Double, _ language: String = "fr") {
            self.text = text
            self.start = start
            self.end = end
            self.language = language
        }
    }

    private static func packet(_ scope: SpeakJournalScope, segment: String, revision: Int, stream: Int = 0, offset: Double = 0,
                               final: Bool, words: [Word]) -> SpeakJournalRecognitionPacket {
        let wordsJSON = words.map { word in
            #"{"word":"\#(word.text)","start":\#(word.start),"end":\#(word.end),"confidence":0.95,"language":"\#(word.language)"}"#
        }.joined(separator: ",")
        let json = #"{"type":"Results","is_final":\#(final),"channel":{"alternatives":[{"words":[\#(wordsJSON)]}]}}"#
        return SpeakJournalRecognitionPacket(sessionID: scope.sessionID, generation: scope.generation, streamGeneration: stream,
                                             segmentID: segment, revision: revision, offset: offset, data: Data(json.utf8))
    }
}
#endif
