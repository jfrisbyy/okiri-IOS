#if DEBUG
import Foundation

/// Exercises the release-facing provider adapter with a synthetic microphone frame,
/// provider-native recognition messages and simulated playback completion.
@MainActor
final class TalkCallReplay {
    private let denyMicrophone: Bool
    private let recognitionUnavailable: Bool
    private let providerUnreachable: Bool
    private let waitForManualStop: Bool
    private let switchLanguageDuringCapture: Bool
    private let replaysRecovery: Bool
    private let switchesLearner: Bool
    private var delayedPackets: (() -> Void)?

    init(arguments: [String] = ProcessInfo.processInfo.arguments) {
        denyMicrophone = arguments.contains("-test-talk-deny-mic")
        recognitionUnavailable = arguments.contains("-test-talk-recognition-unavailable")
        providerUnreachable = arguments.contains("-test-talk-provider-unreachable")
        waitForManualStop = arguments.contains("-test-talk-manual-capture")
        switchLanguageDuringCapture = arguments.contains("-test-talk-switch-language")
        replaysRecovery = arguments.contains("-test-talk-reconnect")
        switchesLearner = arguments.contains("-test-talk-reconnect-scope-loss")
    }

    func audio(scopeIsCurrent: @escaping (SpeechCaptureScope) -> Bool,
               onLanguageChange: @escaping () -> Void,
               onLearnerChange: @escaping () -> Void) -> TalkCallAudio {
        let adapter = TalkProviderAdapter(
            consent: { [recognitionUnavailable] scope in
                guard !recognitionUnavailable, scopeIsCurrent(scope) else { return nil }
                return ConsentRecord(version: Tuning.aiConsentVersion, grantedAt: .distantPast)
            },
            issue: { [self] ticket in
                if switchesLearner, ticket.generation > 1 { onLearnerChange() }
                if ticket.generation == 1 { delayedPackets = nil }
                return .success(TalkLiveCredential(ticket: ticket, token: "synthetic-replay",
                                                    expiresAt: Date().addingTimeInterval(60)))
            },
            connect: { [self] credential, onDisconnect in
                guard !providerUnreachable else { return .failure(.offline) }
                return .success(connection(credential.ticket, onLanguageChange: onLanguageChange,
                                            onDisconnect: onDisconnect))
            }
        )
        var frames: AsyncStream<SpeechPCMFrame>.Continuation?
        let input = SpeechLiveInput(start: {
            let (stream, continuation) = AsyncStream.makeStream(of: SpeechPCMFrame.self)
            frames = continuation
            let samples = Data(repeating: 0, count: 160 * MemoryLayout<Float>.size)
            continuation.yield(SpeechPCMFrame(samples: samples, sampleRate: 16_000))
            return stream
        }, stop: {
            frames?.finish()
            frames = nil
        })
        return .provider(adapter, input: input, permission: { [denyMicrophone] in !denyMicrophone },
                         playback: TalkReplyPlayback(play: { _, started in
                             started()
                             return .played
                         }, stop: { _ in }),
                         isReplay: true, fallbackReply: { _ in .success(Self.coffeeReply) })
    }

    private func connection(_ ticket: TalkLiveTicket, onLanguageChange: @escaping () -> Void,
                            onDisconnect: @escaping TalkLiveJoinAdapter.OnDisconnect) -> TalkProviderConnection {
        TalkProviderConnection(
            startCapture: { [self] identity, receive in
                let offset = (identity.generation - 1) * 10_000
                let stream = SpeakRecognitionStream(sessionId: identity.scope.sessionID,
                                                    streamId: "replay-\(identity.generation)",
                                                    generation: identity.generation)
                let replayedGeneration = replaysRecovery && ticket.generation > 1 && identity.generation == 3
                    ? 2 : identity.generation
                let segment = "cafe-order-\(replayedGeneration)"
                var sent = false
                var finishManualCapture: (() -> Void)?
                return TalkProviderCapture(
                    send: { [self] _ in
                        guard !sent else { return }
                        sent = true
                        let retiredPackets = delayedPackets
                        delayedPackets = nil
                        retiredPackets?()
                        receive(.opened(stream, offset: Double(offset) / 1_000))
                        receive(.voice(active: true, at: offset))
                        var sequence = 1
                        if replaysRecovery, ticket.generation > 1 {
                            // A replacement connection can repeat the final the view already admitted.
                            receive(.result(Self.final, stream: stream, segmentID: "cafe-order-1",
                                            sequence: sequence, at: offset + 100))
                            sequence += 1
                        }
                        receive(.result(Self.partial, stream: stream, segmentID: segment,
                                        sequence: sequence, at: offset + 550))
                        sequence += 1
                        if replaysRecovery, ticket.generation == 1, identity.generation == 2 {
                            let oldFinalSequence = sequence
                            delayedPackets = {
                                receive(.result(Self.final, stream: stream, segmentID: segment,
                                                sequence: oldFinalSequence, at: offset + 2_950))
                                receive(.tick(at: offset + 6_000))
                                onDisconnect(.connectionLost)
                            }
                            onDisconnect(.credentialExpired)
                            return
                        }
                        let finalSequence = sequence
                        let finish = {
                            if self.switchLanguageDuringCapture { onLanguageChange() }
                            receive(.result(Self.final, stream: stream, segmentID: segment,
                                            sequence: finalSequence, at: offset + 2_950))
                            receive(.voice(active: false, at: offset + 3_000))
                            receive(.tick(at: offset + 6_000))
                        }
                        if waitForManualStop {
                            // Leave VAD active until Stop. VAD-off schedules a real wake
                            // even when the replay itself does not send a clock tick.
                            finishManualCapture = finish
                            return
                        }
                        receive(.voice(active: false, at: offset + 600))
                        receive(.voice(active: true, at: offset + 2_400))
                        finish()
                        receive(.tick(at: offset + 6_001))
                    },
                    finalize: {
                        finishManualCapture?()
                        finishManualCapture = nil
                        return true
                    },
                    cancel: { finishManualCapture = nil }
                )
            },
            providers: ConverseReplyProviders(
                dialogue: { _ in
                    AsyncThrowingStream { stream in
                        stream.yield(.text("Bien sûr,", endsSegment: false))
                        stream.yield(.text(" un café.", endsSegment: true))
                        stream.yield(.details(Self.coffeeReply))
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
            close: {}
        )
    }

    private static let coffeeReply = ConverseReply(french: "Bien sûr, un café.",
                                                   english: "Of course, a coffee.", correction: nil)
    private static let partial = Data(#"""
    {"type":"Results","is_final":false,"channel":{"alternatives":[{"words":[{"word":"je","punctuated_word":"Je","start":0.1,"end":0.2},{"word":"voudrais","start":0.25,"end":0.55}]}]}}
    """#.utf8)

    private static let final = Data(#"""
    {"type":"Results","is_final":true,"channel":{"alternatives":[{"words":[{"word":"je","punctuated_word":"Je","start":0.1,"end":0.2},{"word":"voudrais","start":0.25,"end":0.55},{"word":"un","start":2.45,"end":2.55},{"word":"café","punctuated_word":"café.","start":2.6,"end":2.95}]}]}}
    """#.utf8)
}
#endif
