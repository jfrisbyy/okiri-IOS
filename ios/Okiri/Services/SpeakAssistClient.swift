import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

nonisolated enum SpeakAssistClient {
    enum Failure: Error {
        case unauthorized, transport, status(Int), invalidResponse

        var retryable: Bool {
            switch self {
            case .transport: true
            case .status(let code): code == 502 || code == 503 || code == 504
            default: false
            }
        }
    }

    static func bridge(_ request: BridgeRequest, accountID: String? = nil,
                       authorized: @MainActor () -> Bool) async throws -> BridgeResponse {
        let response: BridgeResponse = try await send(request, accountID: accountID, authorized: authorized)
        guard response.v == SpeakSession.contractVersion else { throw Failure.invalidResponse }
        return response
    }

    static func segment(_ request: SpanDetectionRequest, accountID: String? = nil,
                        authorized: @MainActor () -> Bool) async throws -> SpanDetectionResponse {
        let response: SpanDetectionResponse = try await send(request, accountID: accountID, authorized: authorized)
        guard response.v == SpeakSession.contractVersion else { throw Failure.invalidResponse }
        return response
    }

    private static func send<Input: Encodable, Output: Decodable>(
        _ body: Input, accountID: String?, authorized: @MainActor () -> Bool
    ) async throws -> Output {
        guard await authorized(), ProxyClient.isAvailable, let url = ProxyClient.functionURL(Tuning.speakAssistFunction) else {
            throw Failure.unauthorized
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = 12
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        for (field, value) in ProxyClient.learnerContentHeaders(guard: nil, learnerContent: true) {
            request.setValue(value, forHTTPHeaderField: field)
        }
        request.httpBody = try JSONEncoder().encode(body)
        guard let signed = await ProxyClient.authorized(request, expectedUserID: accountID), await authorized(),
              accountID.map({ bearerSubject(in: signed)?.caseInsensitiveCompare($0) == .orderedSame }) ?? true else {
            throw Failure.unauthorized
        }
        try Task.checkCancellation()
        let (data, reply): (Data, URLResponse)
        do {
            (data, reply) = try await URLSession.shared.data(for: signed)
        } catch {
            try Task.checkCancellation()
            throw Failure.transport
        }
        guard let status = (reply as? HTTPURLResponse)?.statusCode else { throw Failure.transport }
        guard (200..<300).contains(status) else { throw Failure.status(status) }
        guard await authorized(), let response = try? JSONDecoder().decode(Output.self, from: data) else {
            throw Failure.invalidResponse
        }
        return response
    }

    /// The gateway authenticates this JWT. The subject check binds the credential prepared by
    /// ProxyClient to the account that owned the journal when recording started.
    private static func bearerSubject(in request: URLRequest) -> String? {
        guard let bearer = request.value(forHTTPHeaderField: "Authorization"), bearer.hasPrefix("Bearer ") else { return nil }
        return AIConsentPolicy.userId(fromAccessToken: String(bearer.dropFirst("Bearer ".count)))
    }
}
