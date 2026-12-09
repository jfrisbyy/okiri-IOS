#if os(Linux)
import Foundation
import FoundationNetworking
import Testing
@testable import Okiri

@MainActor
struct VoiceProviderQualificationTests {
    nonisolated private static let enabled = ProcessInfo.processInfo.environment["OKIRI_VOICE_QUALIFICATION_URL"] != nil
    private let accountID = "00000000-0000-4000-8000-000000000001"
    private let replySampleCount = 12
    private let hintSampleCount = 12

    @Test(.enabled(if: Self.enabled))
    func loopbackFrenchRecognitionReplyAndHint() async throws {
        let endpoint = try endpoint()
        let pcm = try await audio(endpoint)
        let (playable, _) = try await URLSession.shared.data(from: endpoint.appendingPathComponent("reply-audio"))
        try #require(playable.starts(with: [0x49, 0x44, 0x33]))
        let http = proxy(endpoint)
        var replyAudio: [Double?] = []
        var sinkStart: [Double?] = []
        var hintResponse: [Double?] = []
        var hintDisplay: [Double?] = []
        for _ in 0..<replySampleCount {
            do {
                let sample = try await reply(endpoint: endpoint, input: pcm, validMP3: playable, http: http)
                replyAudio.append(sample.firstAudio)
                sinkStart.append(sample.sinkStart)
            } catch {
                Issue.record("Loopback Talk did not complete")
                replyAudio.append(nil)
                sinkStart.append(nil)
            }
        }
        for _ in 0..<hintSampleCount {
            do {
                let sample = try await hint(endpoint: endpoint, input: pcm, http: http)
                hintResponse.append(sample.response)
                hintDisplay.append(sample.display)
            } catch {
                Issue.record("Loopback Speak did not complete")
                hintResponse.append(nil)
                hintDisplay.append(nil)
            }
        }
        let measurements = [
            "learner_end_to_reply_audio": Stats(replyAudio),
            "learner_end_to_test_sink_start": Stats(sinkStart),
            "settled_span_to_hint_response": Stats(hintResponse),
            "settled_span_to_display_ack": Stats(hintDisplay),
        ]
        #expect(measurements.values.allSatisfy { $0.misses == 0 })
        let json = JSONEncoder()
        json.outputFormatting = [.sortedKeys]
        let data = try json.encode(measurements)
        print("VOICE_QUALIFICATION client " + String(decoding: data, as: UTF8.self))
    }

    @Test(.enabled(if: Self.enabled))
    func interruptedRecognitionReconnectsAndRejectsLateConsent() async throws {
        let endpoint = try endpoint()
        let pcm = try await audio(endpoint)
        let identity = identity(origin: .speak("fixture"))
        let consent = Approval()
        var finals = 0
        var failures: [DeepgramStreamFailure] = []
        var scenario = "disconnect"
        let client = DeepgramStreamingClient(openSocket: { request in
            try VoiceQualificationSocket.open(request, loopback: endpoint, scenario: scenario)
        }, finalTimeout: .milliseconds(320))
        func start(_ generation: Int) throws -> SpeakRecognitionStream {
            let connection = stream(for: identity, generation: generation)
            try client.start(identity: identity, stream: connection, offset: 0.4 * Double(generation - 1),
                             recogniser: .liveTagged, grant: grant(for: identity), isAuthorized: { consent.granted },
                             receive: { event in if case .result = event { finals += 1 } },
                             disconnected: { failures.append($0) })
            return connection
        }

        let disconnected = try start(1)
        try? await client.send(pcm, on: disconnected)
        try await wait { failures == [.connectionLost] }
        #expect(finals == 0)

        scenario = "talk-recovery"
        let reconnected = try start(2)
        try await client.send(pcm, on: reconnected)
        try await client.finish(on: reconnected)
        #expect(finals == 1)

        scenario = "timeout"
        let timedOut = try start(3)
        try await client.send(pcm, on: timedOut)
        await #expect(throws: DeepgramStreamFailure.finalizationTimedOut) { try await client.finish(on: timedOut) }
        #expect(finals == 1)

        scenario = "late"
        let revoked = try start(4)
        try await client.send(pcm, on: revoked)
        let finishing = Task { try await client.finish(on: revoked) }
        try await Task.sleep(for: .milliseconds(20))
        consent.granted = false
        await #expect(throws: DeepgramStreamFailure.notAuthorized) { try await finishing.value }
        #expect(finals == 1)
        #expect(failures == [.connectionLost, .finalizationTimedOut, .notAuthorized])
        print("VOICE_QUALIFICATION failure disconnect=closed reconnect=final timeout=closed late_consent=discarded")
    }

    @Test(.enabled(if: Self.enabled))
    func interruptedOrUncheckedDialogueDoesNotReachSynthesis() async throws {
        let endpoint = try endpoint()
        let providers = TalkScopedProxy.providers(transport: proxy(endpoint), accountID: accountID,
                                                  voiceID: "fixture-voice", isAuthorized: { true })
        for content in ["fixture-disconnect", "fixture-unchecked"] {
            var firstAudio = false
            var failed = false
            let worker = ConverseReplyWorker(providers: providers, playback: TalkReplyPlayback<Int> { _, _ in
                Issue.record("Interrupted or unchecked dialogue reached audio")
                return .failed
            } stop: { _ in }) { signal in
                if case .firstAudio = signal.event { firstAudio = true }
                if case .failed = signal.event { failed = true }
            }
            let task = try #require(worker.start(id: 1, request: dialogue(content), canContinue: { true }))
            await task.value
            #expect(failed)
            #expect(!firstAudio)
        }
        print("VOICE_QUALIFICATION failure interrupted_dialogue=no_audio unchecked_dialogue=no_audio")
    }

    @Test(.enabled(if: Self.enabled))
    func lateAssistResponseCannotCrossRevocation() async throws {
        let endpoint = try endpoint()
        let http = proxy(endpoint)
        let approval = Approval()
        let request = BridgeRequest(sessionId: "fixture-late", language: "fr", nativeLanguage: "en", level: .A2,
                                    span: "hardware store", before: "Hier je vais au", after: "pour réparer.",
                                    learningLemmaIds: [], register: nil, checkTarget: false)
        let bridge = Task {
            try await SpeakAssistClient.bridge(request, accountID: accountID, authorized: { approval.granted }, transport: http)
        }
        defer { bridge.cancel() }
        let clock = ContinuousClock()
        let deadline = clock.now.advanced(by: .seconds(3))
        var arrived = false
        while clock.now < deadline {
            let (_, response) = try await URLSession.shared.data(from: endpoint.appendingPathComponent("late-status"))
            if (response as? HTTPURLResponse)?.statusCode == 200 {
                arrived = true
                break
            }
            try await Task.sleep(for: .milliseconds(5))
        }
        try #require(arrived)
        approval.granted = false
        _ = try await URLSession.shared.data(from: endpoint.appendingPathComponent("late-release"))
        do {
            _ = try await bridge.value
            Issue.record("Revoked assistance accepted late response")
        } catch SpeakAssistClient.Failure.unauthorized {
            print("VOICE_QUALIFICATION failure late_assist_consent=discarded")
        }
    }

    private func reply(endpoint: URL, input: SpeechPCMFrame, validMP3: Data, http: VoiceProxyTransport) async throws
        -> (firstAudio: Double?, sinkStart: Double?) {
        let scenario = try #require(ConverseScenario.all.first)
        let identity = identity(origin: .conversation(scenario.id))
        let scope = TalkFrenchRecognition.Scope(identity: identity, activity: .scenario,
                                                consent: ConsentRecord(version: Tuning.aiConsentVersion, grantedAt: Date()))
        var recognition = try #require(TalkFrenchRecognition(scope: scope, recogniser: .liveTagged))
        let audio = try FrenchVoiceCaptureBindings.talk(client: socket(endpoint, scenario: "talk"), identity: identity,
                                                         stream: stream(for: identity), offset: 0, grant: grant(for: identity),
                                                         isAuthorized: { true }, receive: { event in
            switch event {
            case .opened(let stream, let offset):
                let opened = recognition.open(stream, offset: offset, currentScope: scope)
                #expect(opened)
            case .result(let data, let stream, let segment, let sequence, _):
                let event = recognition.receive(data, stream: stream, segmentId: segment, packetSequence: sequence, currentScope: scope)
                #expect(event != nil)
            case .voice, .tick: break
            }
        }, disconnected: { _ in Issue.record("Healthy recognition disconnected before acknowledgement") })
        defer { audio.cancel() }
        audio.send(input)
        let ended = now()
        try #require(await audio.finalize())
        guard case .text(let text) = recognition.finish(currentScope: scope) else {
            throw QualificationError.missingSignal
        }
        #expect(text == "Je voudrais un café.")

        let providers = TalkScopedProxy.providers(transport: http, accountID: accountID,
                                                  voiceID: "fixture-voice", isAuthorized: { true })
        let playback = TalkReplyPlayback<Int> { frame, started in
            guard frame.sequence == 0, frame.data == validMP3 else { return .failed }
            // The shell independently decoded this exact clip with ffmpeg.
            // Acknowledging the test sink here is not an audio hardware event.
            started()
            return .played
        } stop: { _ in }
        var firstAudio: Double?
        var sinkStart: Double?
        var completed = false
        let worker = ConverseReplyWorker(providers: providers, playback: playback) { signal in
            switch signal.event {
            case .firstAudio: firstAudio = elapsed(from: ended, to: signal.uptimeNanoseconds)
            case .playbackStarted: sinkStart = elapsed(from: ended, to: signal.uptimeNanoseconds)
            case .completed(let details): completed = details?.french == "Voici votre café."
            default: break
            }
        }
        let task = try #require(worker.start(id: 1, request: dialogue(text), canContinue: { true }))
        await task.value
        #expect(completed)
        return (firstAudio, sinkStart)
    }

    private func hint(endpoint: URL, input: SpeechPCMFrame, http: VoiceProxyTransport) async throws
        -> (response: Double?, display: Double?) {
        let identity = identity(origin: .speak("fixture"))
        let base = now()
        let referenceDate = Date(timeIntervalSince1970: 0)
        func timelineDate() -> Date { referenceDate.addingTimeInterval(elapsed(from: base) / 1_000) }
        var recognition = SpeakJournalRecognitionAdapter(sessionID: identity.scope.sessionID, generation: identity.generation,
                                                         targetLanguage: "fr", nativeLanguage: "en",
                                                         sourceLanguages: ["fr", "en"], tagsAreEvidence: true)
        var timeline = SpeakTranscriptTimeline()
        var detection = IncrementalSpanDetection(sessionId: identity.scope.sessionID, language: "fr", nativeLanguage: "en",
                                                 generation: identity.generation, sourceLanguages: ["fr", "en"])
        var detectionCount = 0
        var settledAt: UInt64?
        var bridgeStarted = false
        var responseMs: Double?
        var shownMs: Double?
        let scheduler = SpeakHintScheduler(scope: SpeakHintScope(sessionId: identity.scope.sessionID, generation: identity.generation,
                                                                language: "fr", nativeLanguage: "en", level: .A2),
                                           sessionStartedAt: referenceDate, request: { request in
            bridgeStarted = true
            let response = try await SpeakAssistClient.bridge(request, accountID: accountID, authorized: { true }, transport: http)
            responseMs = settledAt.map { elapsed(from: $0) }
            return response
        }, now: timelineDate)
        let journal = FrenchVoiceCaptureBindings.journal(identity: identity, journalGeneration: identity.generation,
                                                         isAuthorized: { true }, receive: { packet in
            guard let event = recognition.receive(packet), let snapshot = timeline.apply(event) else { return }
            let requests = detection.requests(words: snapshot.words, sentences: snapshot.sentences, revision: packet.revision,
                                              sessionEnded: false)
            for request in requests {
                detectionCount += 1
                Task {
                    do {
                        let response = try await SpeakAssistClient.segment(request, accountID: accountID, authorized: { true }, transport: http)
                        let accepted = detection.accept(response, for: request, words: timeline.snapshot.words)
                        #expect(accepted)
                    } catch {
                        Issue.record("Settled sentence failed local segment transport")
                    }
                    detectionCount -= 1
                }
            }
            guard settledAt == nil, !snapshot.sentences.isEmpty else { return }
            let options = CodeSwitchSegmenter.Options(tagsAreEvidence: true, sessionEnded: false,
                                                       clock: timelineDate().timeIntervalSince(referenceDate), sourceLanguages: ["fr", "en"])
            guard let span = CodeSwitchSegmenter.hintCandidates(words: snapshot.words, options: options, languageID: nil).first,
                  span.range == SpeakWordRange(4, 5) else { return }
            settledAt = now()
            scheduler.submit(span: span, revision: packet.revision, words: snapshot.words, sentences: snapshot.sentences,
                             spanEndedAt: referenceDate.addingTimeInterval(span.end), sourceLanguage: "en",
                             authorized: { true }) { result, destination in
                guard case .live = destination else { return }
                #expect(result.display.fragment == "à la quincaillerie")
                // Deterministic view acknowledgement through the real scheduler.
                if scheduler.didDisplay(result, at: timelineDate()) != nil {
                    shownMs = settledAt.map { elapsed(from: $0) }
                }
            }
        })
        let client = socket(endpoint, scenario: "speak")
        let connection = stream(for: identity)
        try client.start(identity: identity, stream: connection, offset: 0, recogniser: .liveTagged,
                         grant: grant(for: identity), isAuthorized: { true }, receive: journal,
                         disconnected: { _ in Issue.record("Healthy Speak stream disconnected before acknowledgement") })
        defer { client.cancel(on: connection) }
        try await Task.sleep(for: .milliseconds(400))
        try await client.send(input, on: connection)
        try await wait { bridgeStarted }
        #expect(responseMs == nil)
        try await client.send(input, on: connection)
        try await wait { timeline.snapshot.sentences.count == 2 && shownMs != nil && detectionCount == 0 }
        try await client.finish(on: connection)
        return (responseMs, shownMs)
    }

    private func endpoint() throws -> URL {
        let value = try #require(ProcessInfo.processInfo.environment["OKIRI_VOICE_QUALIFICATION_URL"])
        let url = try #require(URL(string: value))
        try #require(url.scheme == "http" && url.host == "127.0.0.1" && url.port != nil)
        return url
    }

    private func audio(_ endpoint: URL) async throws -> SpeechPCMFrame {
        let (data, response) = try await URLSession.shared.data(from: endpoint.appendingPathComponent("audio"))
        try #require((response as? HTTPURLResponse)?.statusCode == 200 && data.count == 12_800)
        let floats: [Float] = data.withUnsafeBytes { bytes in
            (0..<6_400).map { Float(Int16(littleEndian: bytes.loadUnaligned(fromByteOffset: $0 * 2, as: Int16.self))) / 32768 }
        }
        return SpeechPCMFrame(samples: floats.withUnsafeBytes { Data($0) }, sampleRate: 16_000)
    }

    private func proxy(_ endpoint: URL) -> VoiceProxyTransport {
        VoiceProxyTransport(functionURL: { endpoint.appendingPathComponent($0) }, authorize: { request, account in
            guard account == accountID, request.url?.host == "127.0.0.1" else { return nil }
            let subject = Data("{\"sub\":\"\(accountID)\"}".utf8).base64EncodedString()
                .replacingOccurrences(of: "+", with: "-").replacingOccurrences(of: "/", with: "_")
                .replacingOccurrences(of: "=", with: "")
            var synthetic = request
            synthetic.setValue("Bearer eyJhbGciOiJub25lIn0.\(subject).fixture", forHTTPHeaderField: "Authorization")
            return synthetic
        })
    }

    private func socket(_ endpoint: URL, scenario: String) -> DeepgramStreamingClient {
        DeepgramStreamingClient(openSocket: { request in
            try VoiceQualificationSocket.open(request, loopback: endpoint, scenario: scenario)
        })
    }

    private func identity(origin: SpeechCaptureScope.Origin) -> SpeechCaptureIdentity {
        SpeechCaptureIdentity(scope: SpeechCaptureScope(learner: .account(accountID), origin: origin, targetLanguage: "fr",
                                                       nativeLanguage: "en", sessionID: UUID().uuidString), generation: 1)
    }

    private func stream(for identity: SpeechCaptureIdentity, generation: Int = 1) -> SpeakRecognitionStream {
        SpeakRecognitionStream(sessionId: identity.scope.sessionID, streamId: UUID().uuidString, generation: generation)
    }

    private func grant(for identity: SpeechCaptureIdentity) -> DeepgramStreamGrant {
        DeepgramStreamGrant(identity: identity, bearer: "qualification-fixture", expiresAt: Date().addingTimeInterval(30))
    }

    private func dialogue(_ text: String) throws -> ConverseDialogueRequest {
        ConverseService.dialogueRequest(scenario: try #require(ConverseScenario.all.first), level: .A2,
                                        history: [ChatTurn(role: .user, french: text, english: "", correction: nil)], concepts: [])
    }

    private func wait(_ condition: () -> Bool) async throws {
        let clock = ContinuousClock()
        let deadline = clock.now.advanced(by: .seconds(3))
        while !condition() && clock.now < deadline { try await Task.sleep(for: .milliseconds(2)) }
        if !condition() { throw QualificationError.missingSignal }
    }

    private func now() -> UInt64 { DispatchTime.now().uptimeNanoseconds }

    private func elapsed(from start: UInt64, to end: UInt64? = nil) -> Double {
        Double((end ?? now()) - start) / 1_000_000
    }

    private enum QualificationError: Error { case missingSignal }

    private final class Approval {
        var granted = true
    }

    private struct Stats: Encodable {
        let n: Int
        let misses: Int
        let p50_ms: Double?
        let p95_ms: Double?

        init(_ samples: [Double?]) {
            let sorted = samples.compactMap { $0 }.sorted()
            n = sorted.count
            misses = samples.count - sorted.count
            p50_ms = sorted.isEmpty ? nil : sorted[Int(ceil(0.50 * Double(n))) - 1]
            p95_ms = sorted.isEmpty ? nil : sorted[Int(ceil(0.95 * Double(n))) - 1]
        }
    }
}
#endif
