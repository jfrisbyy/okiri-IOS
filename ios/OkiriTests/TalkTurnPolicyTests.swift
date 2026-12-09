import Testing
@testable import Okiri

@MainActor
struct TalkTurnPolicyTests {
    private func scope(learner: SpeechCaptureScope.Learner = .account("adult-fixture"),
                       origin: SpeechCaptureScope.Origin = .conversation("cafe"),
                       target: String = "fr", sessionID: String = "call-1",
                       level: CEFRLevel = .A1) -> TalkTurnPolicy.Scope {
        .init(capture: .init(learner: learner, origin: origin, targetLanguage: target,
                             nativeLanguage: "en", sessionID: sessionID), level: level)
    }

    private func record(_ decision: TalkTurnPolicy.Decision?, in trace: inout [TalkTurnPolicy.Decision]) throws {
        trace.append(try #require(decision))
    }

    @Test func timedFrenchLearnerPauseBackchannelAndBargeIn() throws {
        var policy = TalkTurnPolicy(scope: scope(), offersBackchannels: true)
        var trace: [TalkTurnPolicy.Decision] = []
        let first = policy.inputID(segmentID: "user-1")
        _ = policy.receive(.voice(active: true), for: first, at: 0)
        _ = policy.receive(.transcript(.init(text: "je voudrais…", isFinal: false, revision: 1)), for: first, at: 400)
        try record(policy.receive(.voice(active: false), for: first, at: 420), in: &trace)
        _ = policy.receive(.transcript(.init(text: "Je voudrais…", isFinal: true, revision: 2)), for: first, at: 460)

        let backchannelWake = try #require(policy.wake)
        #expect(backchannelWake.deadlineMs == 1_620)
        try record(policy.timer(backchannelWake, at: 1_620), in: &trace)
        let hesitationWake = try #require(policy.wake)
        #expect(hesitationWake.deadlineMs == 2_820)
        #expect(policy.inputID(segmentID: "continuation") == first)
        try record(policy.receive(.voice(active: true), for: first, at: 2_250), in: &trace)
        _ = policy.receive(.transcript(.init(text: "Je voudrais un café.", isFinal: true, revision: 3)), for: first, at: 2_600)
        try record(policy.receive(.voice(active: false), for: first, at: 2_700), in: &trace)
        try record(policy.timer(hesitationWake, at: 2_820), in: &trace)
        let yieldWake = try #require(policy.wake)
        #expect(yieldWake.deadlineMs == 4_300)
        try record(policy.timer(yieldWake, at: 4_300), in: &trace)
        let yielded = try #require(trace.last)
        guard case .commit(let committed) = yielded.action else {
            Issue.record("Expected a learner commit")
            return
        }
        #expect(committed.text == "Je voudrais un café.")
        #expect(committed.turn == first)
        let reply = try #require(committed.reply)
        _ = policy.playback(.started, for: reply, at: 4_650)
        _ = policy.playback(.progressed(playedPrefix: "Bien sûr. "), for: reply, at: 4_950)

        let acknowledgement = policy.inputID(segmentID: "user-ack")
        _ = policy.receive(.voice(active: true), for: acknowledgement, at: 5_100)
        _ = policy.receive(.transcript(.init(text: "mm-hm", isFinal: false, revision: 1)), for: acknowledgement, at: 5_220)
        #expect(policy.wake?.deadlineMs == 5_600)
        _ = policy.receive(.voice(active: false), for: acknowledgement, at: 5_320)
        try record(policy.receive(.transcript(.init(text: "mm-hm", isFinal: true, revision: 2)),
                                  for: acknowledgement, at: 5_360), in: &trace)

        let newTurn = policy.inputID(segmentID: "user-2")
        _ = policy.receive(.voice(active: true), for: newTurn, at: 5_700)
        _ = policy.receive(.level(0.92), for: newTurn, at: 5_740)
        #expect(policy.wake == nil)
        _ = policy.receive(.transcript(.init(text: "Attendez", isFinal: false, revision: 1)), for: newTurn, at: 5_820)
        let bargeWake = try #require(policy.wake)
        #expect(bargeWake.deadlineMs == 6_000)
        try record(policy.timer(bargeWake, at: 6_000), in: &trace)
        let interruption = try #require(trace.last)
        #expect(interruption.action == .interrupt(.init(reply: reply, playedPrefix: "Bien sûr. ")))
        #expect(interruption.peakLevel == 0.92)
        #expect(policy.currentTurn == newTurn)
        try record(policy.playback(.progressed(playedPrefix: "Bien sûr. Voici votre café."), for: reply, at: 6_020), in: &trace)
        try record(policy.receive(.transcript(.init(text: "mm-hm", isFinal: true, revision: 2)),
                                  for: acknowledgement, at: 6_040), in: &trace)

        #expect(trace.map(\.reason) == [.hesitation, .tutorBackchannel, .speechResumed, .learnerPause,
                                        .staleTimer, .learnerYielded, .learnerBackchannel, .sustainedBargeIn,
                                        .staleReply, .staleTurn])
        #expect(trace.map(\.atMs) == [420, 1_620, 2_250, 2_700, 2_820, 4_300, 5_360, 6_000, 6_020, 6_040])
        for decision in trace { print("turn replay \(decision.atMs)ms \(decision.reason.rawValue)") }
    }

    @Test func finishSettlesOneFinalAndCancelInvalidatesEveryScopeDimension() throws {
        let active = scope()
        var policy = TalkTurnPolicy(scope: active)
        let id = policy.inputID(segmentID: "s-1")
        _ = policy.receive(.voice(active: true), for: id, at: 0)
        _ = policy.receive(.voice(active: false), for: id, at: 500)
        _ = policy.receive(.transcript(.init(text: "Bonjour.", isFinal: true, revision: 1)), for: id, at: 530)
        let oldWake = try #require(policy.wake)
        let finish = policy.close(.finish, at: 600)
        #expect(finish.count == 1)
        #expect(finish.first?.action == .commit(.init(turn: id, text: "Bonjour.", reply: nil)))
        #expect(policy.close(.finish, at: 620).isEmpty)
        #expect(policy.wake == nil)
        #expect(policy.timer(oldWake, at: 2_100)?.reason == .closedCall)

        var cancelled = TalkTurnPolicy(scope: active)
        _ = cancelled.receive(.voice(active: true), for: id, at: 0)
        _ = cancelled.receive(.transcript(.init(text: "Bonjour.", isFinal: true)), for: id, at: 400)
        #expect(cancelled.close(.cancel, at: 500).isEmpty)
        #expect(cancelled.receive(.voice(active: false), for: id, at: 510)?.reason == .closedCall)
        for newScope in [scope(learner: .account("different")), scope(origin: .classroom(id: "class", activityID: "cafe")),
                         scope(target: "es"), scope(sessionID: "call-2"), scope(level: .B2)] {
            var newPolicy = TalkTurnPolicy(scope: newScope)
            #expect(newPolicy.receive(.voice(active: true), for: id, at: 520)?.reason == .staleTurn)
            #expect(newPolicy.currentTurn == nil)
        }
    }

    @Test func retryKeepsDecisionInputsAndStableSegmentsStayConsumed() throws {
        let active = scope(level: .B2)
        var policy = TalkTurnPolicy(scope: active)
        let id = policy.inputID(segmentID: "durable-segment")
        _ = policy.receive(.voice(active: true), for: id, at: 0)
        _ = policy.receive(.transcript(.init(text: "Bonjour.", isFinal: true, revision: 2)), for: id, at: 400)
        _ = policy.receive(.transcript(.init(text: "Bon", isFinal: false, revision: 1)), for: id, at: 500)
        _ = policy.receive(.voice(active: false), for: id, at: 600)
        let wake = try #require(policy.wake)
        let result = policy.timer(wake, at: 1_250)
        guard case .commit(let original)? = result?.action else {
            Issue.record("Expected a commit")
            return
        }
        let firstReply = try #require(original.reply)
        _ = policy.playback(.failed, for: firstReply, at: 1_400)
        let retried = policy.retry(id, at: 1_500)
        guard case .retry(let retry)? = retried?.action else {
            Issue.record("Expected a retry")
            return
        }
        #expect(retry.turn == original.turn)
        #expect(retry.text == "Bonjour.")
        #expect(retry.reply?.generation == firstReply.generation + 1)
        #expect(policy.playback(.started, for: firstReply, at: 1_600)?.reason == .staleReply)
        let duplicate = policy.inputID(segmentID: id.segmentID)
        #expect(duplicate.generation != id.generation)
        #expect(policy.receive(.voice(active: true), for: duplicate, at: 1_700)?.reason == .staleTurn)

        var restored = TalkTurnPolicy(scope: active, acceptedSegmentIDs: [id.segmentID])
        let restoredDuplicate = restored.inputID(segmentID: id.segmentID)
        #expect(restored.receive(.voice(active: true), for: restoredDuplicate, at: 2_000)?.reason == .staleTurn)
    }
}
