import Foundation
import Testing
@testable import Okiri

@MainActor
@Suite struct TalkProviderAudioTests {
    @Test func authorizedFramesPauseReviseAndCommitOneStreamedReply() async throws {
        let host = Host()
        let fixture = try await host.start()
        let capture = try fixture.openCapture(1)
        let frame = SpeechPCMFrame(samples: Data(repeating: 0, count: 640), sampleRate: 16_000)
        capture.input.send(capture.identity, frame)
        #expect(host.frameSizes == [640])
        host.voice(true, at: 0)
        host.result("Je voudrais", final: false, sequence: 1, at: 300)
        host.voice(false, at: 420)
        host.tick(at: 1_500)
        #expect(fixture.yielded.isEmpty)
        host.voice(true, at: 1_700)
        host.result("Je voudrais", final: false, sequence: 2, at: 1_800)
        host.result("Je voudrais un café.", final: true, sequence: 3, at: 2_000)
        host.result("Stale", final: true, sequence: 2, at: 2_050)
        host.voice(false, at: 2_100)
        host.tick(at: 3_701)
        host.tick(at: 3_702)
        #expect(fixture.yielded == [capture.identity])
        let outcome = await capture.input.finish(capture.identity)
        #expect(outcome == .text("Je voudrais un café."))
        fixture.audio.acknowledgeCapture?(capture.identity)
        #expect(host.finalizations == 1)
        let history = [ChatTurn(role: .user, french: try #require(outcome.text), english: "", correction: nil)]
        let reply = try await fixture.audio.reply(fixture.ticket, history).get()
        let retried = try await fixture.audio.reply(fixture.ticket, history).get()
        #expect(reply.french == "Bien sûr. Voici votre café.")
        #expect(retried.french == reply.french)
        #expect(host.dialogueCalls == 1)
        #expect(host.synthesized == ["Bien sûr.", "Voici votre café."])
        #expect(host.played == [0, 1])
        host.drop()
        await fixture.lifecycle.connect(using: fixture.audio.join)
        let replayed = try await fixture.audio.reply(fixture.ticket, history).get()
        #expect(replayed.french == reply.french)
        #expect(host.dialogueCalls == 1)
        #expect(host.played == [0, 1])
        fixture.lifecycle.finish()
        #expect(host.closed == 2)
    }

    @Test func disconnectBeforeAndAfterAcknowledgementFencesReplays() async throws {
        let host = Host()
        let fixture = try await host.start()
        let first = try fixture.openCapture(1)
        host.result("Avant.", final: true, sequence: 1, at: 350)
        let retired = try #require(host.deliver)
        let oldStream = host.stream
        host.drop()
        let notAcknowledged = await first.input.finish(first.identity)
        #expect(notAcknowledged.text == nil)
        #expect(host.cancelled == 1)
        await fixture.lifecycle.connect(using: fixture.audio.join)
        let second = try fixture.openCapture(2)
        retired(.result(Host.packet("Périmé.", final: true), stream: oldStream, segmentID: "turn", sequence: 2, at: 400))
        host.result("Même réponse.", final: true, sequence: 1, at: 500)
        let accepted = await second.input.finish(second.identity)
        #expect(accepted == .text("Même réponse."))
        host.drop()
        await fixture.lifecycle.connect(using: fixture.audio.join)
        let third = try fixture.openCapture(3)
        host.result("Même réponse.", final: true, sequence: 1, at: 600)
        let consumed = await third.input.finish(third.identity)
        #expect(consumed == .text("Même réponse."))
        fixture.audio.acknowledgeCapture?(third.identity)
        host.drop()
        await fixture.lifecycle.connect(using: fixture.audio.join)
        let duplicate = try fixture.openCapture(4)
        host.result("Même réponse.", final: true, sequence: 1, at: 700)
        let repeated = await duplicate.input.finish(duplicate.identity)
        #expect(repeated == .nothingHeard)
        #expect(host.finalizations == 3)
        fixture.lifecycle.finish()
    }

    @Test func revokedConsentReleasesResourcesAndDiscardsLateFinal() async throws {
        let host = Host()
        let fixture = try await host.start()
        let capture = try fixture.openCapture(1)
        let deliver = try #require(host.deliver)
        let oldStream = host.stream
        host.approved = false
        deliver(.result(Host.packet("Périmé.", final: true), stream: oldStream, segmentID: "turn", sequence: 1, at: 900))
        let outcome = await capture.input.finish(capture.identity)
        #expect(outcome.text == nil)
        #expect(fixture.yielded.isEmpty)
        #expect(host.cancelled == 1)
        #expect(host.inputStops == 1)
        #expect(host.closed == 1)
        #expect(fixture.lifecycle.phase == .ended(.scopeChanged))
        #expect(host.dialogueCalls == 0)
    }

    @Test func speechWhileReplyPlaysStopsCurrentAudio() async throws {
        let host = Host()
        let fixture = try await host.start()
        let capture = try fixture.openCapture(1)
        host.voice(true, at: 0)
        host.result("Bonjour.", final: true, sequence: 1, at: 200)
        host.voice(false, at: 500)
        host.tick(at: 2_101)
        let outcome = await capture.input.finish(capture.identity)
        #expect(outcome == .text("Bonjour."))
        let started = AsyncStream<Void>.makeStream()
        host.onPlaybackStart = {
            started.continuation.yield(())
            started.continuation.finish()
        }
        let history = [ChatTurn(role: .user, french: "Bonjour.", english: "", correction: nil)]
        let reply = Task { await fixture.audio.reply(fixture.ticket, history) }
        var starts = started.stream.makeAsyncIterator()
        _ = await starts.next()

        let second = try fixture.openCapture(2)
        host.voice(true, at: 2_200)
        host.result("Attendez", final: false, segment: "interrupt", sequence: 1, at: 2_300)
        host.tick(at: 2_510)
        _ = await reply.value
        #expect(host.stopped == [1])
        #expect(host.played == [0])
        #expect(host.synthesized == ["Bien sûr."])
        second.input.cancel(second.identity)
        fixture.lifecycle.finish()
    }

    @MainActor private final class Fixture {
        let audio: TalkCallAudio
        let lifecycle: TalkLiveSession
        let scope: SpeechCaptureScope
        var yielded: [SpeechCaptureIdentity] = []

        init(audio: TalkCallAudio, lifecycle: TalkLiveSession, scope: SpeechCaptureScope) {
            self.audio = audio
            self.lifecycle = lifecycle
            self.scope = scope
        }

        var ticket: TalkLiveTicket? { lifecycle.phase.ticket }

        func openCapture(_ generation: Int) throws -> (identity: SpeechCaptureIdentity, input: SpeechLiveTransport) {
            let ticket = try #require(ticket)
            let identity = SpeechCaptureIdentity(scope: scope, generation: generation)
            let input = audio.voice(ticket, scope, .A1)
            let opened = input.open(identity) { [weak self] in self?.yielded.append($0) }
            #expect(opened)
            return (identity, input)
        }
    }

    @MainActor private final class Host {
        let consent = ConsentRecord(version: Tuning.aiConsentVersion, grantedAt: .distantPast)
        var approved = true
        var stream = SpeakRecognitionStream(sessionId: "", streamId: "", generation: 0)
        var deliver: (@MainActor (TalkProviderInput) -> Void)?
        var disconnect: TalkLiveJoinAdapter.OnDisconnect?
        var frameSizes: [Int] = []
        var synthesized: [String] = []
        var played: [Int] = []
        var stopped: [Int] = []
        var onPlaybackStart: (() -> Void)?
        var playbackWait: CheckedContinuation<TalkReplyPlaybackResult, Never>?
        var finalizations = 0
        var cancelled = 0
        var inputStops = 0
        var closed = 0
        var dialogueCalls = 0

        func start() async throws -> Fixture {
            let capture = SpeechCaptureScope(learner: .account("synthetic-adult"), origin: .conversation("cafe"),
                                             targetLanguage: "fr", nativeLanguage: "en", sessionID: UUID().uuidString)
            let live = try #require(TalkLiveScope(capture: capture))
            let adapter = TalkProviderAdapter(consent: { [self] _ in approved ? consent : nil },
                issue: { ticket in .success(.init(ticket: ticket, token: "local-fixture", expiresAt: .distantFuture)) },
                connect: { [self] _, disconnect in
                    self.disconnect = disconnect
                    return .success(connection)
                })
            let input = SpeechLiveInput(start: { AsyncStream { $0.finish() } }, stop: { [self] in inputStops += 1 })
            let playback = TalkReplyPlayback<Int>(play: { [self] frame, acknowledge in
                played.append(frame.sequence)
                acknowledge()
                guard let onPlaybackStart else { return .played }
                return await withCheckedContinuation {
                    playbackWait = $0
                    onPlaybackStart()
                }
            }, stop: { [self] id in
                stopped.append(id)
                playbackWait?.resume(returning: .interrupted)
                playbackWait = nil
            })
            let audio = TalkCallAudio.provider(adapter, input: input, permission: { true }, playback: playback)
            audio.prepare?(capture, .A1)
            let lifecycle = TalkLiveSession(scope: live, currentScope: { audio.allowsLive(capture) ? live : nil })
            await lifecycle.connect(using: audio.join)
            #expect(lifecycle.phase.ticket != nil)
            return Fixture(audio: audio, lifecycle: lifecycle, scope: capture)
        }

        var connection: TalkProviderConnection {
            TalkProviderConnection(startCapture: { [self] identity, deliver in
                stream = SpeakRecognitionStream(sessionId: identity.scope.sessionID,
                                                streamId: "stream-\(identity.generation)", generation: identity.generation)
                self.deliver = deliver
                deliver(.opened(stream, offset: 0))
                return TalkProviderCapture(send: { [self] frame in frameSizes.append(frame.samples.count) },
                                           finalize: { [self] in finalizations += 1; return true },
                                           cancel: { [self] in cancelled += 1 })
            }, providers: ConverseReplyProviders(dialogue: { [self] _ in
                dialogueCalls += 1
                return AsyncThrowingStream {
                    $0.yield(.text("Bien sûr.", endsSegment: true))
                    $0.yield(.text(" Voici votre café.", endsSegment: true))
                    $0.finish()
                }
            }, synthesize: { [self] text, _ in
                synthesized.append(text)
                return AsyncThrowingStream {
                    $0.yield(Data([0]))
                    $0.finish()
                }
            }), close: { [self] in closed += 1 })
        }

        func drop() { disconnect?(.connectionLost) }
        func voice(_ active: Bool, at: Int) { deliver?(.voice(active: active, at: at)) }
        func tick(at: Int) { deliver?(.tick(at: at)) }

        func result(_ text: String, final: Bool, segment: String = "turn", sequence: Int, at: Int) {
            deliver?(.result(Self.packet(text, final: final), stream: stream, segmentID: segment, sequence: sequence, at: at))
        }

        static func packet(_ text: String, final: Bool) -> Data {
            let words = text.split(separator: " ").enumerated().map { index, word in
                ["word": String(word), "start": Double(index) * 0.1, "end": Double(index + 1) * 0.1] as [String: Any]
            }
            let result: [String: Any] = ["type": "Results", "is_final": final,
                                         "channel": ["alternatives": [["words": words]]]]
            return (try? JSONSerialization.data(withJSONObject: result)) ?? Data()
        }
    }
}
