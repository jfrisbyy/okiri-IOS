import Foundation

@MainActor
enum SpeakAssistClient {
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

    static func bridge(_ request: BridgeRequest, accountID: String, authorized: @MainActor () -> Bool,
                       transport: VoiceProxyTransport? = nil) async throws -> BridgeResponse {
        let response: BridgeResponse = try await send(request, accountID: accountID, authorized: authorized, transport: transport ?? .device)
        guard response.v == SpeakSession.contractVersion else { throw Failure.invalidResponse }
        return response
    }

    static func segment(_ request: SpanDetectionRequest, accountID: String, authorized: @MainActor () -> Bool,
                        transport: VoiceProxyTransport? = nil) async throws -> SpanDetectionResponse {
        let response: SpanDetectionResponse = try await send(request, accountID: accountID, authorized: authorized, transport: transport ?? .device)
        guard response.v == SpeakSession.contractVersion else { throw Failure.invalidResponse }
        return response
    }

    private static func send<Input: Encodable, Output: Decodable>(
        _ body: Input, accountID: String, authorized: @MainActor () -> Bool, transport: VoiceProxyTransport
    ) async throws -> Output {
        let bytes = try JSONEncoder().encode(body)
        let data: Data
        do {
            (data, _) = try await transport.post(Tuning.speakAssistFunction, body: bytes, accountID: accountID,
                                                 timeout: 12, accept: "application/json", authorized: authorized)
        } catch VoiceProxyTransport.Failure.unauthorized { throw Failure.unauthorized }
          catch VoiceProxyTransport.Failure.status(let code) { throw Failure.status(code) }
          catch VoiceProxyTransport.Failure.invalidResponse { throw Failure.invalidResponse }
          catch {
            try Task.checkCancellation()
            throw Failure.transport
        }
        guard let response = try? JSONDecoder().decode(Output.self, from: data) else { throw Failure.invalidResponse }
        return response
    }
}
