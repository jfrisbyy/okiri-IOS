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

    @Test func frenchReplaySurvivesReconnectAndRejectsScopeChange() throws {
        let data = try #require(FeedContractFixtures.data("speak/recognition_replay_v1.json"))
        let replay = try JSONDecoder().decode(Replay.self, from: data)
        #expect(replay.v == SpeakRecognitionEvent.contractVersion)
        let root = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        let packets = try #require(root["packets"] as? [String: Any])
        let table = SpeakRoutingTable(version: 1, agentLanguages: [], recognisers: ["fr": .liveTagged, "en": .liveTagged])
        let plan = SpeakTranscriptPlan.journal(language: replay.targetLanguage, nativeLanguage: replay.nativeLanguage,
                                               table: table, liveStreaming: true)
        var adapter = try #require(SpeakFrenchRecognitionAdapter(sessionId: replay.sessionId,
                                                                 targetLanguage: plan.language,
                                                                 nativeLanguage: replay.nativeLanguage,
                                                                 recogniser: plan.decision.recogniser))
        var received: [SpeakRecognitionEvent] = []
        for action in replay.actions {
            switch action.kind {
            case .open:
                let stream = replay.stream(try #require(action.connection))
                let opened = adapter.open(stream, offset: replay.streamOffset)
                #expect(opened)
            case .packet:
                let stream = replay.stream(try #require(action.connection))
                let packetName = try #require(action.packet)
                let packet = try #require(packets[packetName])
                let bytes = try JSONSerialization.data(withJSONObject: packet)
                let packetSequence = try #require(action.packetSequence)
                let result = adapter.receive(bytes, stream: stream, segmentId: action.segmentId ?? replay.segmentId,
                                             packetSequence: packetSequence)
                let expected = action.event.flatMap { replay.events[$0] }
                #expect(result == expected)
                if let result { received.append(result) }
            case .interruptPlayback:
                // Playback stopped. The learner's recognizer continues in its pinned scope.
                break
            case .scopeChanged:
                let newTarget = try #require(action.targetLanguage)
                #expect(newTarget != replay.targetLanguage)
                adapter.terminate()
                let reopened = adapter.open(replay.reconnectedStream, offset: replay.streamOffset)
                #expect(!reopened)
            }
        }
        let finals = received.filter { $0.status == .final }
        #expect(finals.count == 1)
        let final = try #require(finals.first)
        #expect(final.text == "Je réserve une table.")
        #expect(final.words.last?.sourceLanguage == "en")
        #expect(final.words.last?.language == SpokenLanguageTag.unsure)
    }
}
