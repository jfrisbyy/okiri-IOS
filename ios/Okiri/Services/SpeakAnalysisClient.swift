import Foundation

/// The exact bounded material sent alongside a journal's final transcript.
/// The archive keeps it with the original entry so retry verdicts use the
/// same allowlists after the active target or profile changes.
nonisolated struct SpeakAnalysisEvidence: Codable, Hashable, Sendable {
    let concepts: [SpeakAnalysisRequest.ConceptRef]
    let matches: [SpeakMatch]

    static let empty = Self(concepts: [], matches: [])
    var conceptIDs: Set<String> { Set(concepts.map(\.id)) }
    var matchIDs: Set<String> { Set(matches.map(\.m)) }
}

nonisolated enum SpeakAnalysisClient {
    static let function = "speak-analyze"
    static let timeout: TimeInterval = 20

    /// Builds the transient request using only the final prefix of the saved transcript.
    /// Its word indices stay aligned with the original for local validation.
    static func request(for session: SpeakSession, evidence: SpeakAnalysisEvidence = .empty) -> SpeakAnalysisRequest {
        let final = session.words.prefix(while: { $0.state == .final }).prefix(2_000)
        let sentences = session.sentences.filter { $0.first >= 0 && $0.last < final.count }
        let refs = evidence.concepts.filter { bounded($0.id) && bounded($0.name) && bounded($0.cat, limit: 40) }.prefix(150)
        let allowed = Set(refs.map(\.id))
        var seen: Set<String> = []
        let matches = evidence.matches.filter { match in
            bounded(match.m) && bounded(match.form)
                && allowed.contains(match.conceptId) && sentences.indices.contains(match.sentence)
                && sentences[match.sentence].contains(match.range.first) && sentences[match.sentence].contains(match.range.last)
                && seen.insert(match.m).inserted
        }.prefix(250)
        return SpeakAnalysisRequest(
            sessionId: session.id, mode: session.mode, language: session.language, nativeLanguage: session.nativeLanguage,
            level: session.level, prompt: session.promptId.map { .init(id: $0, register: nil, elicits: []) },
            words: final.map { .init(i: $0.index, w: $0.text, l: $0.lang, c: $0.confidence, sourceLanguage: $0.sourceLanguage) },
            sentences: sentences, concepts: Array(refs), matches: Array(matches), turns: []
        )
    }

    private static func bounded(_ value: String, limit: Int = 120) -> Bool {
        !value.isEmpty && value.utf16.count <= limit
    }

    static func analyze(session: SpeakSession, accountID: String, evidence: SpeakAnalysisEvidence = .empty,
                        isAuthorized: @Sendable () async -> Bool) async -> SpeakAnalysis? {
        guard let account = UUID(uuidString: accountID), ProxyClient.isAvailable,
              await isAuthorized(), !Task.isCancelled,
              let url = ProxyClient.functionURL(function) else { return nil }
        let analysisRequest = request(for: session, evidence: evidence)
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
        return SpeakAnalysisParser.parse(reply, session: session, knownConceptIds: Set(analysisRequest.concepts.map(\.id)),
                                         sentMatchIds: Set(analysisRequest.matches.map(\.m)))
    }

}
