#if DEBUG
import Foundation
import Testing
@testable import Okiri

@MainActor
struct TalkReplayHostTests {
    @MainActor private final class Authority {
        var current = true
    }

    @MainActor private struct Host {
        let scope: SpeechCaptureScope
        let audio: TalkCallAudio
        let live: TalkLiveSession

        init(arguments: [String] = []) throws {
            let scope = SpeechCaptureScope(learner: .guest("synthetic-learner"), origin: .conversation("cafe"),
                                           targetLanguage: "fr", nativeLanguage: "en", sessionID: UUID().uuidString)
            let liveScope = try #require(TalkLiveScope(capture: scope, isReplay: true))
            let authority = Authority()
            let audio = TalkCallReplay(arguments: arguments).audio(
                scopeIsCurrent: { $0 == scope && authority.current },
                onLanguageChange: { authority.current = false },
                onLearnerChange: { authority.current = false }
            )
            self.scope = scope
            self.audio = audio
            live = TalkLiveSession(scope: liveScope, currentScope: { audio.allowsLive(scope) ? liveScope : nil })
            audio.prepare?(scope, .A1)
        }

        func capture(using transport: SpeechLiveTransport, generation: Int,
                     expectedYields: Int, beforeStop: Duration? = nil) async throws -> TranscriptionOutcome {
            let identity = SpeechCaptureIdentity(scope: scope, generation: generation)
            let ticket = live.phase.ticket
            var yieldCount = 0
            let opened = transport.open(identity) { admitted in
                #expect(admitted == identity)
                yieldCount += 1
            }
            try #require(opened)
            let frames = try transport.input.start()
            defer { transport.input.stop() }
            var reader = frames.makeAsyncIterator()
            let next = await reader.next()
            let frame = try #require(next)
            transport.send(identity, frame)
            if let beforeStop { try await Task.sleep(for: beforeStop) }
            transport.input.stop()
            let eof = await reader.next()
            #expect(eof == nil)
            #expect(yieldCount == expectedYields)
            let outcome = await transport.finish(identity)
            if case .text = outcome, let ticket,
               live.accept(eventID: "capture.\(generation)", for: ticket) {
                audio.acknowledgeCapture?(identity)
            }
            return outcome
        }
    }

    @Test func normalLaunchHostPlaysSyntheticFrenchReply() async throws {
        let host = try Host()
        await host.live.connect(using: host.audio.join)
        let ticket = try #require(host.live.phase.ticket)
        let microphone = host.audio.voice(ticket, host.scope, .A1)
        #expect(await microphone.permission())
        let heard = try await host.capture(using: microphone, generation: 1, expectedYields: 1)
        #expect(heard == .text("Je voudrais un café."))
        try await expectFrenchReply(from: host, ticket: ticket, text: "Je voudrais un café.")
    }

    @Test func manualCaptureDeliversFinalOnStop() async throws {
        let host = try Host(arguments: ["-test-talk-manual-capture"])
        await host.live.connect(using: host.audio.join)
        let ticket = try #require(host.live.phase.ticket)
        let heard = try await host.capture(using: host.audio.voice(ticket, host.scope, .A1),
                                           generation: 1, expectedYields: 0, beforeStop: .seconds(3))
        #expect(heard == .text("Je voudrais un café."))
    }

    @Test func deniedMicrophoneRetainsTypedFallback() async throws {
        let host = try Host(arguments: ["-test-talk-deny-mic"])
        await host.live.connect(using: host.audio.join)
        let ticket = try #require(host.live.phase.ticket)
        let microphone = host.audio.voice(ticket, host.scope, .A1)
        #expect(!(await microphone.permission()))
        try await expectFrenchReply(from: host, ticket: ticket, text: "Bonjour")
    }

    @Test(arguments: ["-test-talk-provider-unreachable", "-test-talk-recognition-unavailable"])
    func unavailableVoiceRetainsTypedFallback(_ argument: String) async throws {
        let host = try Host(arguments: [argument])
        if argument == "-test-talk-provider-unreachable" {
            await host.live.connect(using: host.audio.join)
            #expect(host.live.phase == .fallback(.service(.offline)))
            #expect(host.live.permitsFallback)
        } else {
            #expect(!host.audio.allowsLive(host.scope))
        }
        try await expectFrenchReply(from: host, ticket: nil, text: "Bonjour")
    }

    @Test func reconnectRejectsTheRetiredFinalAndDeduplicatesTheAcknowledgedFinal() async throws {
        let host = try Host(arguments: ["-test-talk-reconnect"])
        await host.live.connect(using: host.audio.join)
        let firstTicket = try #require(host.live.phase.ticket)
        let first = try await host.capture(using: host.audio.voice(firstTicket, host.scope, .A1),
                                           generation: 1, expectedYields: 1)
        #expect(first == .text("Je voudrais un café."))
        try await expectFrenchReply(from: host, ticket: firstTicket, text: "Je voudrais un café.")

        let retired = try await host.capture(using: host.audio.voice(firstTicket, host.scope, .A1),
                                             generation: 2, expectedYields: 0)
        #expect(retired == .failed(.serviceUnavailable))
        #expect(host.live.phase == .fallback(.credentialExpired))
        await host.live.connect(using: host.audio.join)
        let replacement = try #require(host.live.phase.ticket)
        #expect(replacement != firstTicket)
        let recovered = try await host.capture(using: host.audio.voice(replacement, host.scope, .A1),
                                               generation: 3, expectedYields: 1)
        #expect(recovered == first)
        #expect(host.live.phase == .connected(replacement))
        try await expectFrenchReply(from: host, ticket: replacement, text: "Je voudrais un café.")
    }

    @Test func targetSwitchFencesTheLateFinal() async throws {
        let host = try Host(arguments: ["-test-talk-switch-language"])
        await host.live.connect(using: host.audio.join)
        let ticket = try #require(host.live.phase.ticket)
        let stale = try await host.capture(using: host.audio.voice(ticket, host.scope, .A1),
                                           generation: 1, expectedYields: 0)
        #expect(stale == .failed(.serviceUnavailable))
        #expect(!host.live.checkScope())
        #expect(host.live.phase == .ended(.scopeChanged))
    }

    private func expectFrenchReply(from host: Host, ticket: TalkLiveTicket?, text: String) async throws {
        let turns = [ChatTurn(role: .user, french: text, english: "", correction: nil)]
        let response = try await host.audio.reply(ticket, turns).get()
        #expect(response.french == "Bien sûr, un café.")
    }
}
#endif
