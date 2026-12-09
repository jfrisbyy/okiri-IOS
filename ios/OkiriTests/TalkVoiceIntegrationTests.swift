import Foundation
import Testing
@testable import Okiri

@MainActor
@Suite struct TalkVoiceIntegrationTests {
    @Test func scopeChangeCancelsReplyAfterRecognitionYield() async throws {
        let data = try #require(FeedContractFixtures.data("speak/recognition_replay_v1.json"))
        let replay = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        let packets = try #require(replay["packets"] as? [String: Any])
        let finalPacket = try JSONSerialization.data(withJSONObject: #require(packets["final"]))
        let capture = SpeechCaptureScope(learner: .account("synthetic-learner"), origin: .conversation("restaurant"),
                                         targetLanguage: "fr", nativeLanguage: "en", sessionID: UUID().uuidString)
        let identity = SpeechCaptureIdentity(scope: capture, generation: 1)
        let consent = ConsentRecord(version: Tuning.aiConsentVersion, grantedAt: .distantPast)
        let scope = TalkFrenchRecognition.Scope(identity: identity, activity: .scenario, consent: consent)
        var recognition = try #require(TalkFrenchRecognition(scope: scope, recogniser: .liveTagged))
        let stream = SpeakRecognitionStream(sessionId: capture.sessionID, streamId: "fr-replay", generation: 1)
        let opened = recognition.open(stream, offset: 0, currentScope: scope)
        #expect(opened)
        var policy = TalkTurnPolicy(scope: .init(capture: capture, level: .A1))
        let segment = policy.inputID(segmentID: "turn-1")
        _ = policy.receive(.voice(active: true), for: segment, at: 0)
        let received = recognition.receive(finalPacket, stream: stream, segmentId: segment.segmentID,
                                           packetSequence: 1, currentScope: scope)
        let event = try #require(received)
        #expect(event.words.last?.language == .unsure)
        let duringSpeech = policy.receive(.transcript(.init(text: event.text, isFinal: true, revision: event.revision)),
                                          for: segment, at: 1_500)
        #expect(duringSpeech == nil)
        _ = policy.receive(.voice(active: false), for: segment, at: 1_520)
        let wake = try #require(policy.wake)
        let decision = policy.timer(wake, at: wake.deadlineMs)
        guard case .commit(let turn)? = decision?.action else {
            Issue.record("The authorized French turn did not yield")
            return
        }
        let replyID = try #require(turn.reply)
        #expect(turn.text == "Je réserve une table.")

        let synthesisStarted = AsyncStream<Void>.makeStream()
        var deliverLateAudio: CheckedContinuation<Void, Never>?
        var stoppedReplies: [TalkTurnPolicy.ReplyID] = []
        var playedReplies: [TalkTurnPolicy.ReplyID] = []
        let worker = ConverseReplyWorker(
            providers: ConverseReplyProviders(dialogue: { _ in
                AsyncThrowingStream { output in
                    output.yield(.text("Pour combien de personnes ?", endsSegment: true))
                    output.finish()
                }
            }, synthesize: { _, _ in
                await withCheckedContinuation { continuation in
                    deliverLateAudio = continuation
                    synthesisStarted.continuation.yield(())
                    synthesisStarted.continuation.finish()
                }
                return AsyncThrowingStream { output in
                    output.yield(Data([0]))
                    output.finish()
                }
            }),
            playback: TalkReplyPlayback(play: { (frame: TalkReplyAudioFrame<TalkTurnPolicy.ReplyID>, _) in
                playedReplies.append(frame.id)
                return .played
            }, stop: { stoppedReplies.append($0) }),
            observe: { signal in
                if case .completed = signal.event { Issue.record("Closed reply completed after scope loss") }
            }
        )
        let scenario = try #require(ConverseScenario.all.first { $0.id == "restaurant" })
        let request = ConverseService.dialogueRequest(
            scenario: scenario, level: .A1, history: [.init(role: .user, french: turn.text, english: "", correction: nil)],
            concepts: []
        )
        let task = try #require(worker.start(id: replyID, request: request, canContinue: { true }))
        var synthesis = synthesisStarted.stream.makeAsyncIterator()
        _ = await synthesis.next()
        let spanish = SpeechCaptureScope(learner: capture.learner, origin: capture.origin, targetLanguage: "es",
                                         nativeLanguage: "en", sessionID: UUID().uuidString)
        let newScope = TalkFrenchRecognition.Scope(identity: .init(scope: spanish, generation: 1),
                                                   activity: .scenario, consent: consent)
        let closed = policy.close(.cancel, at: wake.deadlineMs + 10)
        #expect(closed.first?.action == .stopReply(.init(reply: replyID, playedPrefix: "")))
        worker.finish()
        deliverLateAudio?.resume()
        await task.value
        let stale = recognition.receive(finalPacket, stream: stream, segmentId: "late", packetSequence: 2,
                                        currentScope: newScope)
        #expect(stale == nil)
        #expect(stoppedReplies == [replyID])
        #expect(playedReplies.isEmpty)
        #expect(TalkFrenchRecognition(scope: newScope, recogniser: .liveTagged) == nil)
    }
}
