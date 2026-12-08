//
//  SpeakContractTests.swift
//  OkiriTests
//
//  SE-0: the speaking-engine contracts decode the shared fixtures
//  (`Fixtures/speak/`, byte-identical with the backend's — the backend suite
//  compares the bytes), re-encode without loss, and both languages (French and the
//  synthetic "xx") are covered. Routing (one recogniser choice per language), the
//  chunked-transcription states and the two speaking modes resolve on the phone
//  exactly as the fixture (and the server) says.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct SpeakContractTests {
    private func decoder() -> JSONDecoder {
        let d = JSONDecoder()
        d.dateDecodingStrategy = .iso8601
        return d
    }

    private func encoder() -> JSONEncoder {
        let e = JSONEncoder()
        e.dateEncodingStrategy = .iso8601
        e.outputFormatting = [.sortedKeys]
        return e
    }

    private func roundTrips<T: Codable & Equatable>(_ value: T) throws -> Bool {
        let again = try decoder().decode(T.self, from: try encoder().encode(value))
        return again == value
    }

    @Test func sessionsDecodeForBothLanguagesAndRoundTrip() throws {
        struct File: Decodable { let v: Int; let sessions: [SpeakSession] }
        let data = try #require(FeedContractFixtures.data("speak/session_v1.json"))
        let file = try decoder().decode(File.self, from: data)
        #expect(file.v == SpeakSession.contractVersion)
        #expect(Set(file.sessions.map(\.language)) == Set(TargetLanguageConfig.testRuns.map(\.code)))
        for session in file.sessions {
            #expect(session.v == SpeakSession.contractVersion)
            #expect(session.words.enumerated().allSatisfy { $0.offset == $0.element.index })
            #expect(session.sentences.allSatisfy { $0.last < session.words.count })
            #expect(try roundTrips(session))
        }
        let journal = file.sessions[0]
        #expect(journal.words[9].lang == .unsure)
        #expect(journal.words[10].state == .unfinalised && journal.words[10].confidence == nil)
        #expect(journal.bridges.first?.shownAt == 3.1)
        #expect(journal.spans.contains { $0.lang == .native && $0.checkTarget })
        let call = file.sessions[1]
        #expect(call.turns.map(\.role) == [.agent, .learner])
        #expect(call.endedAt == nil && call.audioSeconds == nil)
    }

    @Test func assistAndSpanDetectionDecode() throws {
        struct Bridge: Decodable { let request: BridgeRequest; let response: BridgeResponse }
        struct Segment: Decodable { let request: SpanDetectionRequest; let response: SpanDetectionResponse }
        struct File: Decodable { let v: Int; let bridge: [Bridge]; let segment: [Segment] }
        let file = try decoder().decode(File.self, from: try #require(FeedContractFixtures.data("speak/assist_v1.json")))
        #expect(Set(file.bridge.map(\.request.language)) == ["fr", "xx"])
        for pair in file.bridge {
            #expect(pair.request.mode == "bridge")
            #expect(try roundTrips(pair.request))
            #expect(try roundTrips(pair.response))
        }
        #expect(file.bridge[1].response.isTargetWord && file.bridge[1].response.candidates.isEmpty)
        for pair in file.segment {
            #expect(pair.request.mode == "segment")
            // Every fixture span echoes its words, so the parser keeps all of them.
            let words = pair.request.words.map { SpokenWord(index: $0.i, text: $0.w, start: 0, end: 0, confidence: nil, lang: .unsure) }
            #expect(SpanDetectionParser.valid(pair.response, words: words) == pair.response.spans)
        }
    }

    @Test func analysisDecodesAndSurvivesItsOwnValidation() throws {
        struct Case: Decodable { let request: SpeakAnalysisRequest; let response: SpeakAnalysis }
        struct File: Decodable { let v: Int; let cases: [Case] }
        let file = try decoder().decode(File.self, from: try #require(FeedContractFixtures.data("speak/analysis_v1.json")))
        #expect(Set(file.cases.map(\.request.language)) == ["fr", "xx"])
        for c in file.cases {
            #expect(try roundTrips(c.request))
            #expect(try roundTrips(c.response))
            let words = c.request.words.map { SpokenWord(index: $0.i, text: $0.w, start: Double($0.i), end: Double($0.i) + 0.5,
                                                         confidence: $0.c, lang: $0.l) }
            let session = SpeakSession(id: c.request.sessionId, language: c.request.language, nativeLanguage: c.request.nativeLanguage,
                                       level: c.request.level, mode: c.request.mode, activity: .journal, route: .ownPipeline,
                                       startedAt: SpeakFixtures.start, words: words, sentences: c.request.sentences)
            let valid = SpeakAnalysisParser.validated(c.response, session: session,
                                                      knownConceptIds: Set(c.request.concepts.map(\.id)),
                                                      sentMatchIds: Set(c.request.matches.map(\.m)))
            #expect(valid == c.response, "the fixture is already valid: nothing is dropped")
        }
        let kinds = Set(file.cases.flatMap { $0.response.switches.map(\.kind) })
        #expect(kinds == [.word, .phrase, .grammar])
    }

    @Test func recapCardsAndTranscribeStatesDecode() throws {
        struct Recaps: Decodable { let v: Int; let recaps: [SpeakRecap] }
        let recaps = try decoder().decode(Recaps.self, from: try #require(FeedContractFixtures.data("speak/recap_v1.json")))
        for recap in recaps.recaps {
            #expect(recap.items.first?.kind == .wentWell, "slot 1 always went well")
            #expect(recap.items.count <= 4)
            #expect(try roundTrips(recap))
        }
        struct Chunk: Decodable { let seq: Int; let start: Double; let end: Double; let result: SpeakTranscribeChunkResult }
        struct File: Decodable {
            let v: Int; let sessionId: String; let accepted: SpeakTranscribeAccepted; let duplicate: SpeakTranscribeAccepted
            let chunks: [Chunk]; let running: SpeakTranscribeStatus; let done: SpeakTranscribeStatus
        }
        let file = try decoder().decode(File.self, from: try #require(FeedContractFixtures.data("speak/transcribe_v1.json")))
        #expect(!file.accepted.duplicate && file.duplicate.duplicate && file.accepted.seq == file.duplicate.seq)
        #expect(!file.running.done && file.running.missing.isEmpty && file.running.chunks.allSatisfy { $0.words == nil })
        #expect(file.done.done && file.done.lastSeq == 2 && file.done.missing == [2])
        #expect(file.done.chunks.map(\.status) == [.done, .done, .missing])
        for c in file.chunks {
            let words = try #require(c.result.words)
            #expect(words.allSatisfy { $0.lang == .target && $0.state == .final })
            #expect(c.result.sentences?.last?.last == words.count - 1)
            #expect(c.result.start == c.start && c.result.end == c.end)
            #expect(try roundTrips(c.result))
        }
    }

    @Test func routingResolvesEveryFixtureCaseAsTheServerDoes() throws {
        struct Case: Decodable {
            let language: String; let nativeLanguage: String; let activity: SpeakActivity
            let route: SpeakRoute; let recogniser: SpeakRecogniser; let liveBridges: Bool
        }
        struct Modes: Decodable { let coach: SpeakCallModeRules; let inCharacter: SpeakCallModeRules }
        struct File: Decodable { let v: Int; let table: SpeakRoutingTable; let cases: [Case]; let modes: Modes }
        let file = try decoder().decode(File.self, from: try #require(FeedContractFixtures.data("speak/routing_v1.json")))
        for c in file.cases {
            let decision = SpeakRouting.resolve(language: c.language, nativeLanguage: c.nativeLanguage, activity: c.activity, table: file.table)
            #expect(decision == SpeakRouteDecision(route: c.route, recogniser: c.recogniser, liveBridges: c.liveBridges),
                    "\(c.language)/\(c.nativeLanguage)/\(c.activity)")
        }
        #expect(file.modes.coach == .coach)
        #expect(file.modes.inCharacter == .inCharacter)
        // Every language the agents platform rejected is served by the own pipeline, chunk by chunk.
        for code in ["ln", "ht", "ig"] {
            #expect(!file.table.agentLanguages.contains(code))
            #expect(file.table.tier(for: code) == .chunked)
            #expect(SpeakRouting.resolve(language: code, nativeLanguage: "en", activity: .kiriCall, table: file.table)
                    == SpeakRouteDecision(route: .ownPipeline, recogniser: .chunked, liveBridges: false))
        }
    }
}
