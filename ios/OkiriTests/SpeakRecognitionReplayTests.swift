import Foundation
import Testing
@testable import Okiri

@Suite struct SpeakRecognitionReplayTests {
    private struct Replay: Decodable {
        struct Action: Decodable {
            enum Kind: String, Decodable { case open, packet, interruptPlayback, scopeChanged }
            enum Connection: String, Decodable { case first, reconnected }

            let kind: Kind
            let connection: Connection?
            let packet: String?
            let packetSequence: Int?
            let event: String?
            let segmentId: String?
            let targetLanguage: String?
        }

        let v: Int
        let sessionId: String
        let targetLanguage: String
        let nativeLanguage: String
        let syntheticLearnerId: String
        let segmentId: String
        let firstStream: SpeakRecognitionStream
        let reconnectedStream: SpeakRecognitionStream
        let streamOffset: Double
        let actions: [Action]
        let events: [String: SpeakRecognitionEvent]

        func stream(_ connection: Action.Connection) -> SpeakRecognitionStream {
            connection == .first ? firstStream : reconnectedStream
        }
    }

    private struct JournalReplay: Decodable {
        struct Step: Decodable {
            let packet: String
            let packetSequence: Int
            let segmentId: String
            let emittedRevision: Int?
            let visibleText: String
            let lastWordState: SpokenWordState
            let nextAnalysisText: String?
        }

        let v: Int
        let targetLanguage: String
        let nativeLanguage: String
        let syntheticLearnerId: String
        let stream: SpeakRecognitionStream
        let streamOffset: Double
        let unknownLanguageTag: String
        let steps: [Step]
    }

    private struct UnsupportedJournalReplay: Decodable {
        let v: Int
        let targetLanguage: String
        let nativeLanguage: String
        let sessionId: String
        let configuredTable: SpeakRoutingTable
        let expectedConfiguredSource: String
        let expectedOfflineSource: String
    }

    private func fixture() throws -> (Replay, [String: Data]) {
        let data = try #require(FeedContractFixtures.data("speak/recognition_replay_v1.json"))
        let replay = try JSONDecoder().decode(Replay.self, from: data)
        let root = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        let packets = try #require(root["packets"] as? [String: Any])
        return try (replay, packets.mapValues { try JSONSerialization.data(withJSONObject: $0) })
    }

    private func scope(_ replay: Replay, target: String? = nil, learner: String? = nil) -> TalkFrenchRecognition.Scope {
        let capture = SpeechCaptureScope(learner: .account(learner ?? replay.syntheticLearnerId),
                                         origin: .conversation("synthetic-scenario"),
                                         targetLanguage: target ?? replay.targetLanguage,
                                         nativeLanguage: replay.nativeLanguage, sessionID: replay.sessionId)
        let identity = SpeechCaptureIdentity(scope: capture, generation: 1)
        let consent = ConsentRecord(version: Tuning.aiConsentVersion, grantedAt: Date(timeIntervalSince1970: 0))
        return TalkFrenchRecognition.Scope(identity: identity, activity: .scenario, consent: consent)
    }

    @Test func frenchReplaySurvivesReconnectAndRejectsScopeChange() throws {
        let (replay, packets) = try fixture()
        #expect(replay.v == SpeakRecognitionEvent.contractVersion)
        var currentScope = scope(replay)
        var recognition = try #require(TalkFrenchRecognition(scope: currentScope, recogniser: .liveTagged))
        var received: [SpeakRecognitionEvent] = []
        for action in replay.actions {
            switch action.kind {
            case .open:
                let connection = try #require(action.connection)
                if connection == .reconnected {
                    recognition.disconnect(replay.firstStream, currentScope: currentScope)
                    let bytes = try #require(packets["final"])
                    let retired = recognition.receive(bytes, stream: replay.firstStream, segmentId: replay.segmentId,
                                                      packetSequence: 2, currentScope: currentScope)
                    #expect(retired == nil)
                }
                let opened = recognition.open(replay.stream(connection), offset: replay.streamOffset,
                                              currentScope: currentScope)
                #expect(opened)
            case .packet:
                let stream = replay.stream(try #require(action.connection))
                let packetName = try #require(action.packet)
                let bytes = try #require(packets[packetName])
                let packetSequence = try #require(action.packetSequence)
                let result = recognition.receive(bytes, stream: stream, segmentId: action.segmentId ?? replay.segmentId,
                                                 packetSequence: packetSequence, currentScope: currentScope)
                let expected = action.event.flatMap { replay.events[$0] }
                #expect(result == expected)
                if let result { received.append(result) }
            case .interruptPlayback:
                // Playback stopped. The learner's recognizer continues in its pinned scope.
                break
            case .scopeChanged:
                let newTarget = try #require(action.targetLanguage)
                #expect(newTarget != replay.targetLanguage)
                currentScope = scope(replay, target: newTarget)
            }
        }
        let finals = received.filter { $0.status == .final }
        #expect(finals.count == 1)
        let final = try #require(finals.first)
        #expect(final.text == "Je réserve une table.")
        #expect(final.words.last?.sourceLanguage == "en")
        #expect(final.words.last?.language == SpokenLanguageTag.unsure)
        let retired = recognition.finish(currentScope: scope(replay))
        #expect(retired == nil)
    }

    @Test func acknowledgedFinalStaysUniqueAcrossConnectionsAndWaitsForCaptureFinish() throws {
        let (replay, packets) = try fixture()
        let currentScope = scope(replay)
        let finalPacket = try #require(packets["final"])
        var recognition = try #require(TalkFrenchRecognition(scope: currentScope, recogniser: .liveTagged))
        let first = recognition.open(replay.firstStream, offset: replay.streamOffset, currentScope: currentScope)
        #expect(first)
        let accepted = recognition.receive(finalPacket, stream: replay.firstStream, segmentId: replay.segmentId,
                                           packetSequence: 1, currentScope: currentScope)
        #expect(accepted?.status == .final)
        recognition.disconnect(replay.firstStream, currentScope: currentScope)
        let reconnected = recognition.open(replay.reconnectedStream, offset: replay.streamOffset,
                                           currentScope: currentScope)
        #expect(reconnected)
        let duplicate = recognition.receive(finalPacket, stream: replay.reconnectedStream, segmentId: replay.segmentId,
                                            packetSequence: 1, currentScope: currentScope)
        #expect(duplicate == nil)
        let consumed = recognition.finish(currentScope: currentScope)
        #expect(consumed == .text("Je réserve une table."))
        let repeatedFinish = recognition.finish(currentScope: currentScope)
        #expect(repeatedFinish == nil)
    }

    @Test func nextTurnKeepsSessionSequenceAndFencesPreviousStream() throws {
        let (replay, packets) = try fixture()
        let currentScope = scope(replay)
        let finalPacket = try #require(packets["final"])
        var recognition = try #require(TalkFrenchRecognition(scope: currentScope, recogniser: .liveTagged))
        let opened = recognition.open(replay.firstStream, offset: replay.streamOffset, currentScope: currentScope)
        #expect(opened)
        let first = recognition.receive(finalPacket, stream: replay.firstStream, segmentId: replay.segmentId,
                                        packetSequence: 1, currentScope: currentScope)
        #expect(first?.sequence == 1)
        _ = recognition.finish(currentScope: currentScope)

        let nextIdentity = SpeechCaptureIdentity(scope: currentScope.identity.scope, generation: 2)
        let nextScope = TalkFrenchRecognition.Scope(identity: nextIdentity, activity: currentScope.activity,
                                                    consent: currentScope.consent)
        let resumed = recognition.resume(scope: nextScope)
        #expect(resumed)
        let reopened = recognition.open(replay.firstStream, offset: replay.streamOffset, currentScope: nextScope)
        #expect(!reopened)
        let newOffset = replay.streamOffset + 4
        let nextOpened = recognition.open(replay.reconnectedStream, offset: newOffset, currentScope: nextScope)
        #expect(nextOpened)
        let duplicate = recognition.receive(finalPacket, stream: replay.reconnectedStream, segmentId: replay.segmentId,
                                            packetSequence: 1, currentScope: nextScope)
        #expect(duplicate == nil)
        let next = recognition.receive(finalPacket, stream: replay.reconnectedStream, segmentId: "turn-2",
                                       packetSequence: 2, currentScope: nextScope)
        #expect(next?.sequence == 2)
        #expect(next?.revision == 1)
        #expect(next?.words.first?.start == newOffset)
        _ = recognition.finish(currentScope: nextScope)

        let wrongScope = scope(replay, learner: "different-synthetic-learner")
        let crossed = recognition.resume(scope: wrongScope)
        #expect(!crossed)
    }

    @Test func unsupportedRouteAndMismatchedLearnerUseNoLiveRecognition() throws {
        let (replay, _) = try fixture()
        let currentScope = scope(replay)
        let table = SpeakRoutingTable(version: 1, agentLanguages: [], recognisers: ["fr": .liveTagged])
        let unavailable = SpeakRouting.resolve(language: replay.targetLanguage, nativeLanguage: replay.nativeLanguage,
                                               activity: .scenario, table: table)
        #expect(unavailable == .unavailable)
        #expect(TalkFrenchRecognition(scope: currentScope, recogniser: unavailable.recogniser) == nil)
        let noConsent = TalkFrenchRecognition.Scope(identity: currentScope.identity, activity: .scenario, consent: nil)
        #expect(TalkFrenchRecognition(scope: noConsent, recogniser: .liveTagged) == nil)

        var recognition = try #require(TalkFrenchRecognition(scope: currentScope, recogniser: .liveTarget))
        let allowed = recognition.open(replay.firstStream, offset: replay.streamOffset,
                                       currentScope: scope(replay, learner: "different-synthetic-learner"))
        #expect(!allowed)
        let reopened = recognition.open(replay.firstStream, offset: replay.streamOffset, currentScope: currentScope)
        #expect(!reopened)
    }

    @Test func continuousSpeakProjectsRevisionsAndOnlyOffersSettledSentences() throws {
        let data = try #require(FeedContractFixtures.data("speak/recognition_journal_replay_v1.json"))
        let replay = try JSONDecoder().decode(JournalReplay.self, from: data)
        let root = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        let packets = try #require(root["packets"] as? [String: Any])
        #expect(replay.v == SpeakRecognitionEvent.contractVersion)

        let table = SpeakRoutingTable(version: 1, agentLanguages: [], recognisers: ["fr": .liveTagged, "en": .liveTagged])
        let plan = SpeakTranscriptPlan.journal(language: replay.targetLanguage, nativeLanguage: replay.nativeLanguage,
                                               table: table, liveStreaming: true)
        #expect(plan.source == .liveTagged)
        let capture = SpeechCaptureScope(learner: .account(replay.syntheticLearnerId), origin: .speak("synthetic-journal"),
                                         targetLanguage: plan.language, nativeLanguage: replay.nativeLanguage,
                                         sessionID: replay.stream.sessionId)
        let scope = TalkFrenchRecognition.Scope(identity: SpeechCaptureIdentity(scope: capture, generation: 1),
                                                 activity: .journal,
                                                 consent: ConsentRecord(version: Tuning.aiConsentVersion,
                                                                        grantedAt: Date(timeIntervalSince1970: 0)))
        var recognizer = try #require(TalkFrenchRecognition(scope: scope, recogniser: plan.decision.recogniser))
        let opened = recognizer.open(replay.stream, offset: replay.streamOffset, currentScope: scope)
        #expect(opened)

        // Test-owned timeline projection. A revision replaces its existing segment at the same
        // ordinal. Finalized word indices are the inputs to the ordinary incremental parser.
        var segments: [SpeakRecognitionEvent] = []
        var sentThrough = 0
        for step in replay.steps {
            let packet = try #require(packets[step.packet])
            let bytes = try JSONSerialization.data(withJSONObject: packet)
            let event = recognizer.receive(bytes, stream: replay.stream, segmentId: step.segmentId,
                                           packetSequence: step.packetSequence, currentScope: scope)
            #expect(event?.revision == step.emittedRevision)
            if let event {
                #expect(event.sessionId == capture.sessionID)
                if let ordinal = segments.firstIndex(where: { $0.segmentId == event.segmentId }) {
                    segments[ordinal] = event
                } else {
                    segments.append(event)
                }
            }
            let transcript = journalTranscript(segments)
            #expect(transcript.text == step.visibleText)
            #expect(transcript.words.last?.state == step.lastWordState)
            let downstream = SpanDetectionParser.incrementalRequests(
                sessionId: capture.sessionID, language: capture.targetLanguage, nativeLanguage: capture.nativeLanguage,
                words: transcript.words, sentences: transcript.sentences, sentThrough: sentThrough, sessionEnded: false
            )
            #expect(downstream.requests.allSatisfy { $0.sessionId == capture.sessionID })
            #expect(downstream.requests.flatMap(\.words).map(\.w).joined(separator: " ") == (step.nextAnalysisText ?? ""))
            sentThrough = downstream.sentThrough
        }

        let first = try #require(segments.first)
        let unknown = try #require(first.words.first { $0.sourceLanguage == replay.unknownLanguageTag })
        #expect(unknown.language == .unsure)
        let transcript = journalTranscript(segments)
        #expect(transcript.words.first?.start == replay.streamOffset)
        #expect(transcript.words.first { $0.text == unknown.text }?.lang == .unsure)
        #expect(transcript.words.map(\.index) == Array(transcript.words.indices))
        #expect(sentThrough == first.words.count)
        let closed = SpanDetectionParser.incrementalRequests(
            sessionId: capture.sessionID, language: capture.targetLanguage, nativeLanguage: capture.nativeLanguage,
            words: transcript.words, sentences: transcript.sentences, sentThrough: sentThrough, sessionEnded: true
        )
        #expect(closed.requests.flatMap(\.words).map(\.i) == Array(sentThrough..<transcript.words.count))
        #expect(closed.sentThrough == transcript.words.count)
        let reviewed = recognizer.finish(currentScope: scope)
        #expect(reviewed == transcript.outcome)
    }

    @Test func continuousSpeakDoesNotOpenAnUnsupportedRoute() throws {
        let replay = try FeedContractFixtures.decode(UnsupportedJournalReplay.self, "speak/recognition_unsupported_replay_v1.json")
        #expect(replay.v == SpeakRecognitionEvent.contractVersion)
        let configured = SpeakTranscriptPlan.journal(language: replay.targetLanguage, nativeLanguage: replay.nativeLanguage,
                                                     table: replay.configuredTable, liveStreaming: true)
        let offline = SpeakTranscriptPlan.journal(language: replay.targetLanguage, nativeLanguage: replay.nativeLanguage,
                                                  table: .empty, liveStreaming: true)
        #expect(configured.source.rawValue == replay.expectedConfiguredSource)
        #expect(offline.source.rawValue == replay.expectedOfflineSource)
        #expect(!configured.isAvailable)
        #expect(offline.isAvailable)
        for plan in [configured, offline] {
            #expect(SpeakFrenchRecognitionAdapter(sessionId: replay.sessionId, targetLanguage: plan.language,
                                                   nativeLanguage: replay.nativeLanguage,
                                                   recogniser: plan.decision.recogniser) == nil)
        }
    }

    private func journalTranscript(_ segments: [SpeakRecognitionEvent]) -> SpeakTranscriptResult {
        var words: [SpokenWord] = []
        var sentences: [SpeakWordRange] = []
        for segment in segments {
            let start = words.count
            words += segment.words.enumerated().map { offset, word in
                SpokenWord(index: start + offset, text: word.text, start: word.start, end: word.end,
                           confidence: word.confidence, lang: word.language,
                           state: segment.status == .final ? .final : .volatile)
            }
            if words.count > start { sentences.append(SpeakWordRange(start, words.count - 1)) }
        }
        return SpeakTranscriptResult(words: words, sentences: sentences, complete: segments.allSatisfy { $0.status == .final })
    }
}
