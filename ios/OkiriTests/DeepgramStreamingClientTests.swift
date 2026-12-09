import Foundation
import Testing
@testable import Okiri

@MainActor
struct DeepgramStreamingClientTests {
    @Test func wrongScopeExpiredGrantAndRevocationDoNotOpenMedia() {
        let identity = capture()
        let client = DeepgramStreamingClient(openSocket: { _ in
            Issue.record("An unauthorized capture must stop before constructing a socket")
            throw DeepgramStreamFailure.connectionLost
        })
        let wrong = DeepgramStreamGrant(identity: capture(learner: .account("other-fixture")), bearer: "local-fixture",
                                        expiresAt: Date().addingTimeInterval(10))
        let expired = DeepgramStreamGrant(identity: identity, bearer: "local-fixture", expiresAt: .distantPast)
        let approved = DeepgramStreamGrant(identity: identity, bearer: "local-fixture", expiresAt: Date().addingTimeInterval(10))
        for (grant, allowed) in [(wrong, true), (expired, true), (approved, false)] {
            #expect(throws: DeepgramStreamFailure.notAuthorized) {
                try client.start(identity: identity, stream: stream(for: identity), offset: 0, recogniser: .liveTagged,
                                 grant: grant, isAuthorized: { allowed }, receive: { _ in }, disconnected: { _ in })
            }
        }
    }

    @Test func socketUsesFixedHostBearerAndOptOutAndSendsClippedLinear16() async throws {
        let identity = capture()
        var sent: [Data] = []
        let messages = AsyncStream.makeStream(of: DeepgramWebSocketMessage.self)
        var iterator = messages.stream.makeAsyncIterator()
        let client = DeepgramStreamingClient(openSocket: { request in
            let url = try #require(request.url)
            let components = try #require(URLComponents(url: url, resolvingAgainstBaseURL: false))
            let query = Dictionary(uniqueKeysWithValues: (components.queryItems ?? []).map { ($0.name, $0.value) })
            #expect(url.scheme == "wss")
            #expect(url.host == "api.deepgram.com")
            #expect(url.path == "/v1/listen")
            #expect(request.value(forHTTPHeaderField: "Authorization") == "Bearer local-fixture")
            #expect(query["model"] == "nova-3")
            #expect(query["language"] == "multi")
            #expect(query["mip_opt_out"] == "true")
            #expect(query["sample_rate"] == "16000")
            #expect(query["encoding"] == "linear16")
            #expect(!url.absoluteString.contains("local-fixture"))
            return DeepgramSocket(send: { message in
                if case .binary(let bytes) = message { sent.append(bytes) }
            }, receive: {
                guard let message = await iterator.next() else { throw DeepgramStreamFailure.connectionLost }
                return message
            }, close: { messages.continuation.finish() })
        })
        let grant = DeepgramStreamGrant(identity: identity, bearer: "local-fixture", expiresAt: Date().addingTimeInterval(10))
        let current = stream(for: identity)
        try client.start(identity: identity, stream: current, offset: 0, recogniser: .liveTagged,
                         grant: grant, isAuthorized: { true }, receive: { _ in }, disconnected: { _ in })
        defer { client.cancel(on: current) }
        let samples: [Float] = [-2, -0.5, 0, 0.5, 2]
        try await client.send(SpeechPCMFrame(samples: samples.withUnsafeBytes { Data($0) }, sampleRate: 16_000), on: current)
        #expect(sent == [Data([0x00, 0x80, 0x00, 0xc0, 0x00, 0x00, 0x00, 0x40, 0xff, 0x7f])])
        let nonFinite: [Float] = [.nan]
        await #expect(throws: DeepgramStreamFailure.invalidAudio) {
            try await client.send(SpeechPCMFrame(samples: nonFinite.withUnsafeBytes { Data($0) }, sampleRate: 16_000), on: current)
        }
        #expect(sent.count == 1)
    }

    @Test func retiredHandleCannotSendFinishOrCancelAReplacement() async throws {
        let identity = capture()
        var sendCount = 0
        let client = DeepgramStreamingClient(openSocket: { _ in
            let messages = AsyncStream.makeStream(of: DeepgramWebSocketMessage.self)
            var iterator = messages.stream.makeAsyncIterator()
            return DeepgramSocket(send: { _ in sendCount += 1 }, receive: {
                guard let message = await iterator.next() else { throw DeepgramStreamFailure.connectionLost }
                return message
            }, close: { messages.continuation.finish() })
        })
        let first = stream(for: identity)
        let second = SpeakRecognitionStream(sessionId: first.sessionId, streamId: "replacement", generation: first.generation + 1)
        let grant = DeepgramStreamGrant(identity: identity, bearer: "local-fixture", expiresAt: Date().addingTimeInterval(10))
        try client.start(identity: identity, stream: first, offset: 0, recogniser: .liveTagged,
                         grant: grant, isAuthorized: { true }, receive: { _ in }, disconnected: { _ in })
        client.cancel(on: first)
        #expect(throws: DeepgramStreamFailure.invalidConfiguration) {
            try client.start(identity: identity, stream: first, offset: 0, recogniser: .liveTagged,
                             grant: grant, isAuthorized: { true }, receive: { _ in }, disconnected: { _ in })
        }
        let replacementGrant = DeepgramStreamGrant(identity: identity, bearer: "replacement-fixture",
                                                    expiresAt: Date().addingTimeInterval(10))
        try client.start(identity: identity, stream: second, offset: 0.1, recogniser: .liveTagged,
                         grant: replacementGrant, isAuthorized: { true }, receive: { _ in }, disconnected: { _ in })
        defer { client.cancel(on: second) }
        let audio = SpeechPCMFrame(samples: Data(repeating: 0, count: 16), sampleRate: 16_000)
        await #expect(throws: DeepgramStreamFailure.notConnected) { try await client.send(audio, on: first) }
        await #expect(throws: DeepgramStreamFailure.notConnected) { try await client.finish(on: first) }
        client.cancel(on: first)
        #expect(client.owns(second))
        #expect(!client.owns(first))
        #expect(sendCount == 0)
        try await client.send(audio, on: second)
        #expect(sendCount == 1)
    }

    private func capture(learner: SpeechCaptureScope.Learner = .account("synthetic-local")) -> SpeechCaptureIdentity {
        SpeechCaptureIdentity(scope: SpeechCaptureScope(learner: learner, origin: .speak("free"), targetLanguage: "fr",
                                                        nativeLanguage: "en", sessionID: "local-session"), generation: 1)
    }

    private func stream(for identity: SpeechCaptureIdentity) -> SpeakRecognitionStream {
        SpeakRecognitionStream(sessionId: identity.scope.sessionID, streamId: "local-stream", generation: 1)
    }
}
