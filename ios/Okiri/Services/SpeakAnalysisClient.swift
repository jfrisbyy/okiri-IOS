import Foundation

nonisolated enum SpeakAnalysisClient {
    static let function = "speak-analyze"
    static let timeout: TimeInterval = 20

    /// Builds the transient request using only the final prefix of the saved transcript.
    /// Its word indices stay aligned with the original for local validation.
    static func request(for session: SpeakSession) -> SpeakAnalysisRequest {
        let final = session.words.prefix(while: { $0.state == .final }).prefix(2_000)
        return SpeakAnalysisRequest(
            sessionId: session.id, mode: session.mode, language: session.language, nativeLanguage: session.nativeLanguage,
            level: session.level, prompt: session.promptId.map { .init(id: $0, register: nil, elicits: []) },
            words: final.map { .init(i: $0.index, w: $0.text, l: $0.lang, c: $0.confidence, sourceLanguage: $0.sourceLanguage) },
            sentences: session.sentences.filter { $0.first >= 0 && $0.last < final.count },
            concepts: [], matches: [], turns: []
        )
    }

    static func analyze(session: SpeakSession, accountID: String,
                        isAuthorized: @Sendable () async -> Bool) async -> SpeakAnalysis? {
        guard let account = UUID(uuidString: accountID), ProxyClient.isAvailable,
              await isAuthorized(), !Task.isCancelled,
              let url = ProxyClient.functionURL(function) else { return nil }
        let analysisRequest = request(for: session)
        guard !analysisRequest.words.isEmpty,
              let data = try? JSONEncoder().encode(analysisRequest) else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = timeout
        request.httpBody = data
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("1", forHTTPHeaderField: Tuning.aiConsentLearnerContentHeader)
        request.setValue(account.uuidString.lowercased(), forHTTPHeaderField: "X-Okiri-Account")

        guard let signed = await ProxyClient.authorized(request, expectedUserID: account.uuidString),
              await isAuthorized(), !Task.isCancelled,
              let (reply, response) = try? await URLSession.shared.data(for: signed),
              (response as? HTTPURLResponse)?.statusCode == 200,
              reply.count <= 65_536 else { return nil }
        return SpeakAnalysisParser.parse(reply, session: session, knownConceptIds: [], sentMatchIds: [])
    }

}
