import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

/// The private voice clients use the normal Supabase signer. A qualification
/// runner can supply a local endpoint and signer without changing either codec.
@MainActor
struct VoiceProxyTransport {
    enum Failure: Error { case unauthorized, invalidResponse, status(Int) }

    let functionURL: (String) -> URL?
    let authorize: (URLRequest, String) async -> URLRequest?
    private let session: URLSession

    init(functionURL: @escaping (String) -> URL?, authorize: @escaping (URLRequest, String) async -> URLRequest?) {
        self.functionURL = functionURL
        self.authorize = authorize
        let config = URLSessionConfiguration.ephemeral
        config.urlCache = nil
        config.urlCredentialStorage = nil
        config.httpShouldSetCookies = false
        session = URLSession(configuration: config, delegate: VoiceProxyRedirectPolicy(), delegateQueue: nil)
    }

    static let device = Self(functionURL: { ProxyClient.isAvailable ? ProxyClient.functionURL($0) : nil },
                             authorize: { await ProxyClient.authorized($0, expectedUserID: $1) })

    func post(_ function: String, body: Data, accountID: String, timeout: TimeInterval, accept: String,
              authorized: @MainActor () -> Bool) async throws -> (Data, HTTPURLResponse) {
        try Task.checkCancellation()
        guard authorized(), UUID(uuidString: accountID) != nil, let url = functionURL(function) else { throw Failure.unauthorized }
        var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: timeout)
        request.httpMethod = "POST"
        request.httpBody = body
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(accept, forHTTPHeaderField: "Accept")
        for (field, value) in ProxyClient.learnerContentHeaders(guard: nil, learnerContent: true) {
            request.setValue(value, forHTTPHeaderField: field)
        }
        guard let signed = await authorize(request, accountID), authorized() else { throw Failure.unauthorized }
        try Task.checkCancellation()
        let (data, response) = try await session.data(for: signed)
        try Task.checkCancellation()
        guard authorized() else { throw Failure.unauthorized }
        guard let reply = response as? HTTPURLResponse else { throw Failure.invalidResponse }
        guard (200..<300).contains(reply.statusCode) else { throw Failure.status(reply.statusCode) }
        return (data, reply)
    }
}

private nonisolated final class VoiceProxyRedirectPolicy: NSObject, URLSessionTaskDelegate, Sendable {
    func urlSession(_ session: URLSession, task: URLSessionTask, willPerformHTTPRedirection response: HTTPURLResponse,
                    newRequest request: URLRequest, completionHandler: @escaping @Sendable (URLRequest?) -> Void) {
        completionHandler(nil)
    }
}
