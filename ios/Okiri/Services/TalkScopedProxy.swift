import Foundation

@MainActor
enum TalkScopedProxy {
    /// One moderated dialogue response and one complete private MP3 clip use
    /// the existing proxy contracts. The consumption seam accepts streams as well.
    static func providers(transport: VoiceProxyTransport? = nil, accountID: String, voiceID: String,
                          isAuthorized: @escaping @MainActor () -> Bool) -> ConverseReplyProviders {
        let transport = transport ?? .device
        return ConverseReplyProviders(dialogue: { input in
            let payload = ProxyClient.chatPayload(messages: input.messages, temperature: Tuning.converseReplyTemperature,
                                                  guard: TalkSafety.guardValue(for: input.mode))
            let data: Data
            do {
                (data, _) = try await transport.post(Tuning.proxyLLMFunction, body: JSONSerialization.data(withJSONObject: payload),
                                                     accountID: accountID, timeout: Tuning.converseReplyTimeout,
                                                     accept: "application/json", authorized: isAuthorized)
            } catch VoiceProxyTransport.Failure.unauthorized { throw TalkServiceFailure.noKey }
              catch VoiceProxyTransport.Failure.status(let code) { throw TalkServiceFailure.classify(statusCode: code) ?? .serviceUnavailable }
            let content = try TalkModelClient.interpret(data, requireModeration: true).get()
            guard let reply = ConverseReplyParser.parse(content, concepts: input.concepts) else { throw TalkServiceFailure.badResponse }
            return AsyncThrowingStream { stream in
                stream.yield(.text(reply.french, endsSegment: true))
                stream.yield(.details(reply))
                stream.finish()
            }
        }, synthesize: { text, _ in
            let body = try JSONSerialization.data(withJSONObject: synthesisPayload(text, voiceID: voiceID))
            let (data, response) = try await transport.post(Tuning.proxyTTSFunction, body: body, accountID: accountID,
                                                           timeout: Tuning.ttsFetchTimeout, accept: "audio/mpeg", authorized: isAuthorized)
            guard response.mimeType == "audio/mpeg", !data.isEmpty else { throw MediaServiceFailure.serviceError }
            return AsyncThrowingStream { stream in
                stream.yield(data)
                stream.finish()
            }
        })
    }

    nonisolated static func synthesisPayload(_ text: String, voiceID: String) -> [String: Any] {
        ["text": text, "voice_id": voiceID, "model_id": Tuning.proxyTTSModel,
         "voice_settings": ["stability": Tuning.naturalVoiceStability,
                            "similarity_boost": Tuning.naturalVoiceSimilarityBoost,
                            "style": Tuning.naturalVoiceStyle, "use_speaker_boost": true]]
    }
}
