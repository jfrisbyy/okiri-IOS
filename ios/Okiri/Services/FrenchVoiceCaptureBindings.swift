import Foundation

@MainActor
enum FrenchVoiceCaptureBindings {
    /// The host supplies a fresh capture grant. A call ticket alone neither
    /// authorizes capture nor proves that the provider accepted a stream.
    static func talk(
        client: DeepgramStreamingClient, identity: SpeechCaptureIdentity, stream: SpeakRecognitionStream,
        offset: Double, grant: DeepgramStreamGrant, isAuthorized: @escaping () -> Bool,
        nowMilliseconds: (() -> Int)? = nil, receive: @escaping (TalkProviderInput) -> Void,
        disconnected: @escaping (DeepgramStreamFailure) -> Void
    ) throws -> TalkProviderCapture {
        try client.start(identity: identity, stream: stream, offset: offset, recogniser: .liveTagged,
                         grant: grant, isAuthorized: isAuthorized, nowMilliseconds: nowMilliseconds,
                         receive: receive, disconnected: disconnected)
        let (frames, input) = AsyncStream.makeStream(of: SpeechPCMFrame.self, bufferingPolicy: .bufferingOldest(24))
        let writer = Task { () -> Bool in
            do {
                for await frame in frames { try await client.send(frame, on: stream) }
                return !Task.isCancelled
            } catch {
                client.cancel(on: stream)
                return false
            }
        }
        return TalkProviderCapture(send: { frame in
            guard client.owns(stream) else { return }
            if case .dropped = input.yield(frame) {
                input.finish()
                writer.cancel()
                client.cancel(on: stream)
                disconnected(.connectionLost)
            }
        }, finalize: {
            input.finish()
            return await withTaskCancellationHandler {
                guard await writer.value, isAuthorized(), !Task.isCancelled else {
                    client.cancel(on: stream)
                    return false
                }
                do {
                    try await client.finish(on: stream)
                    return isAuthorized() && !Task.isCancelled
                } catch {
                    client.cancel(on: stream)
                    return false
                }
            } onCancel: {
                writer.cancel()
                Task { @MainActor in client.cancel(on: stream) }
            }
        }, cancel: {
            input.finish()
            writer.cancel()
            client.cancel(on: stream)
        })
    }

    /// Maps the live stream envelope to the existing S04 journal input. The
    /// transport never receives learner, consent or journal metadata in audio.
    static func journal(
        identity: SpeechCaptureIdentity, journalGeneration: Int, isAuthorized: @escaping () -> Bool,
        receive: @escaping (SpeakJournalRecognitionPacket) -> Void
    ) -> (TalkProviderInput) -> Void {
        var stream: SpeakRecognitionStream?
        var offset = 0.0
        return { event in
            guard isAuthorized(), case .speak = identity.scope.origin else { return }
            switch event {
            case .opened(let opened, let start):
                guard opened.sessionId == identity.scope.sessionID, opened.generation > (stream?.generation ?? 0) else { return }
                stream = opened
                offset = start
            case .result(let data, let source, let segment, let sequence, _):
                guard source == stream else { return }
                receive(SpeakJournalRecognitionPacket(sessionID: identity.scope.sessionID, generation: journalGeneration,
                                                      streamGeneration: source.generation, segmentID: segment,
                                                      revision: sequence, offset: offset, data: data))
            case .voice, .tick:
                break
            }
        }
    }
}
