#if DEBUG
import Foundation
import SwiftUI

/// Opens ordinary Learn with an in-memory learner and local-only Talk providers.
struct TalkReplayLaunchView: View {
    @State private var store = AppStore(persistence: nil)
    @State private var replay = TalkCallReplay()

    var body: some View {
        LearnView(onClose: {})
            .environment(store)
            .environment(\.talkCallAudio, replay.audio)
    }
}

/// Drives the normal capture and reply consumers with fictional French speech and
/// simulated playback acknowledgements. It opens no microphone or network socket.
@MainActor
private final class TalkCallReplay {
    private var recognition: TalkFrenchRecognition?
    private var recognitionScope: TalkFrenchRecognition.Scope?
    private var policy: TalkTurnPolicy?
    private var capture: SpeechCaptureIdentity?
    private var turn: TalkTurnPolicy.Commit?
    private var replyWorker: ConverseReplyWorker<TalkTurnPolicy.ReplyID>?

    var audio: TalkCallAudio {
        TalkCallAudio(
            isReplay: true,
            allowsLive: { SpeakRouting.normalised($0.targetLanguage) == "fr" },
            join: TalkLiveJoinAdapter(
                authorize: { $0.scope.capture.targetLanguage == "fr" },
                issue: { ticket in
                    .success(TalkLiveCredential(ticket: ticket, token: "synthetic-replay",
                                                expiresAt: Date().addingTimeInterval(60)))
                },
                open: { [weak self] _, _ in .success(TalkLiveConnection { self?.close() }) }
            ),
            voice: { [self] _, scope, level in transport(scope: scope, level: level) },
            reply: { [self] _, history in await reply(history: history) }
        )
    }

    private func transport(scope: SpeechCaptureScope, level: CEFRLevel) -> SpeechLiveTransport {
        var yieldTurn: (@MainActor (SpeechCaptureIdentity) -> Void)?
        return SpeechLiveTransport(
            permission: { true },
            input: SpeechLiveInput(start: {
                AsyncStream { continuation in
                    continuation.yield(SpeechPCMFrame(samples: Data([0, 0]), sampleRate: 16_000))
                }
            }, stop: {}),
            open: { [self] identity, onYield in
                guard identity.scope == scope else { return false }
                capture = identity
                let context = TalkFrenchRecognition.Scope(
                    identity: identity, activity: .scenario,
                    consent: ConsentRecord(version: Tuning.aiConsentVersion, grantedAt: .distantPast)
                )
                if var recognition {
                    guard recognition.resume(scope: context) else { return false }
                    self.recognition = recognition
                } else {
                    recognition = TalkFrenchRecognition(scope: context, recogniser: .liveTarget)
                }
                recognitionScope = context
                if policy == nil {
                    policy = TalkTurnPolicy(scope: .init(capture: scope, level: level))
                }
                turn = nil
                yieldTurn = onYield
                return recognition != nil
            },
            send: { [self] identity, _ in
                guard capture == identity, let committed = replayTurn(for: identity) else { return }
                turn = committed
                yieldTurn?(identity)
            },
            finish: { [self] identity in
                guard capture == identity else { return .nothingHeard }
                capture = nil
                yieldTurn = nil
                let outcome = recognition?.finish(currentScope: recognitionScope)
                recognitionScope = nil
                return outcome ?? .nothingHeard
            },
            cancel: { [self] identity in
                guard capture == identity else { return }
                yieldTurn = nil
                close()
            }
        )
    }

    private func replayTurn(for identity: SpeechCaptureIdentity) -> TalkTurnPolicy.Commit? {
        guard var recognition, var policy, let recognitionScope else { return nil }
        let offset = (identity.generation - 1) * 10_000
        let stream = SpeakRecognitionStream(sessionId: identity.scope.sessionID, streamId: "replay-\(identity.generation)",
                                            generation: identity.generation)
        let id = policy.inputID(segmentID: "cafe-order-\(identity.generation)")
        guard recognition.open(stream, offset: Double(offset) / 1_000, currentScope: recognitionScope) else { return nil }
        _ = policy.receive(.voice(active: true), for: id, at: offset)
        guard let partial = recognition.receive(Self.partial, stream: stream, segmentId: id.segmentID,
                                                packetSequence: 1, currentScope: recognitionScope) else { return nil }
        _ = policy.receive(.transcript(.init(text: partial.text, isFinal: false, revision: partial.revision)),
                           for: id, at: offset + 550)
        _ = policy.receive(.voice(active: false), for: id, at: offset + 600)
        _ = policy.receive(.voice(active: true), for: id, at: offset + 1_400)
        guard let final = recognition.receive(Self.final, stream: stream, segmentId: id.segmentID,
                                              packetSequence: 2, currentScope: recognitionScope) else { return nil }
        _ = policy.receive(.transcript(.init(text: final.text, isFinal: true, revision: final.revision)),
                           for: id, at: offset + 1_950)
        _ = policy.receive(.voice(active: false), for: id, at: offset + 2_000)
        guard let wake = policy.wake,
              case .commit(let commit)? = policy.timer(wake, at: wake.deadlineMs)?.action else { return nil }
        self.policy = policy
        self.recognition = recognition
        return commit
    }

    private func reply(history: [ChatTurn]) async -> Result<ConverseReply, TalkServiceFailure> {
        let response = ConverseReply(french: "Bien sûr, un café.", english: "Of course, a coffee.", correction: nil)
        // Typed fallback stays entirely local, including after an injected join fails.
        guard let turn, let id = turn.reply else { return .success(response) }
        self.turn = nil
        let playbackAt = (id.turn.generation - 1) * 10_000 + 4_000
        var completed: ConverseReply?
        let worker = ConverseReplyWorker<TalkTurnPolicy.ReplyID>(
            providers: ConverseReplyProviders(
                dialogue: { _ in
                    AsyncThrowingStream { stream in
                        stream.yield(.text(response.french, endsSegment: true))
                        stream.yield(.details(response))
                        stream.finish()
                    }
                },
                synthesize: { _, _ in
                    AsyncThrowingStream { stream in
                        stream.yield(Data([0]))
                        stream.finish()
                    }
                }
            ),
            playback: TalkReplyPlayback(play: { _, started in
                started()
                return .played
            }, stop: { _ in }),
            observe: { [weak self] signal in
                switch signal.event {
                case .playbackStarted:
                    _ = self?.policy?.playback(.started, for: signal.id, at: playbackAt)
                case .playedPrefix(let prefix):
                    _ = self?.policy?.playback(.progressed(playedPrefix: prefix), for: signal.id, at: playbackAt + 150)
                case .completed(let reply):
                    completed = reply
                    _ = self?.policy?.playback(.ended, for: signal.id, at: playbackAt + 150)
                case .failed:
                    _ = self?.policy?.playback(.failed, for: signal.id, at: playbackAt + 150)
                case .firstToken, .firstAudio, .interrupted:
                    break
                }
            }
        )
        replyWorker = worker
        guard let scenario = ConverseScenario.all.first else { return .failure(.badResponse) }
        let request = ConverseService.dialogueRequest(
            scenario: scenario, level: turn.turn.scope.level, history: history, concepts: [],
            mode: .inCharacter, language: "fr", nativeLanguage: turn.turn.scope.capture.nativeLanguage
        )
        let task = worker.start(id: id, request: request, canContinue: { [weak self, weak worker] in
            guard let worker else { return false }
            return self?.replyWorker === worker
        })
        await task?.value
        guard replyWorker === worker else { return .failure(.serviceUnavailable) }
        replyWorker = nil
        guard let completed else { return .failure(.badResponse) }
        return .success(completed)
    }

    private func close() {
        capture = nil
        recognition?.cancel()
        recognition = nil
        recognitionScope = nil
        _ = policy?.close(.cancel, at: 4_150)
        policy = nil
        turn = nil
        replyWorker?.finish()
        replyWorker = nil
    }

    private static let partial = Data(#"""
    {"type":"Results","is_final":false,"channel":{"alternatives":[{"words":[{"word":"je","punctuated_word":"Je","start":0.1,"end":0.2},{"word":"voudrais","start":0.25,"end":0.55}]}]}}
    """#.utf8)

    private static let final = Data(#"""
    {"type":"Results","is_final":true,"channel":{"alternatives":[{"words":[{"word":"je","punctuated_word":"Je","start":0.1,"end":0.2},{"word":"voudrais","start":0.25,"end":0.55},{"word":"un","start":1.45,"end":1.55},{"word":"café","punctuated_word":"café.","start":1.6,"end":1.95}]}]}}
    """#.utf8)
}
#endif
