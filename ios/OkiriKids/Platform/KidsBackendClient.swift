//
//  KidsBackendClient.swift
//  OkiriKids
//
//  The only network code in Okiri Kids: plain URLSession calls to OUR backend (the Okiri Supabase
//  project), used by the parent sync alone (docs/okiri-kids-spec.md §5.9; backend `kids` function).
//  Two doors, nothing else:
//  - Supabase Auth, to sign a parent in with a one-time code sent to their email and to keep that
//    session fresh. The email is the parent's; no child detail is ever part of a sign-in.
//  - The `kids` Edge Function, with the parent's session token or this device's family token.
//  No third-party host is ever contacted (ios/tools/kids_safety_lint.py K3 checks the hosts here).
//  Every request times out after `KidsTuning.syncRequestTimeout`.
//

import Foundation

/// Our project. The key is the public client key every Okiri app ships; protected routes still need a
/// signed-in parent's token or a device token.
nonisolated enum KidsBackend {
    static let url = URL(string: "https://ubclvjqvddglcsvgxlaz.supabase.co")!
    static let publicKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InViY2x2anF2ZGRnbGNzdmd4bGF6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzMwODIwMjUsImV4cCI6MjA4ODY1ODAyNX0.cTrafAYEUjXNPo_xwRXZr1Kj0IudkIaLQE4et6VVVc4"
}

/// A parent's signed-in session (kept in the keychain only).
nonisolated struct KidsParentSession: Codable, Hashable, Sendable {
    var accessToken: String
    var refreshToken: String
    var expiresAt: Date
    var userId: String
    var email: String?

    func needsRefresh(at now: Date) -> Bool { expiresAt.timeIntervalSince(now) < KidsTuning.sessionRefreshLead }
}

/// What the backend answered when it said no.
nonisolated struct KidsBackendError: Error, Hashable, Sendable {
    var status: Int
    var code: String

    static let offline = KidsBackendError(status: 0, code: "offline")
    static let badResponse = KidsBackendError(status: 0, code: "bad_response")

    /// The parent's session is gone (sign in again).
    var isSignInRequired: Bool { status == 401 && code != "device_required" }
    /// This device's family token no longer works (a parent removed it).
    var isDeviceRequired: Bool { code == "device_required" }

    /// Plain words for the parent area.
    var parentMessage: String {
        switch code {
        case "offline": return "No connection. Okiri Kids will try again later."
        case "sign_in_required": return "Please sign in again."
        case "device_required": return "This device is no longer linked to your family."
        case "invalid_code": return "That code didn't work. Codes last 10 minutes and work once."
        case "seat_limit": return "Your family already has the most children allowed."
        case "notice_required": return "Please read and accept the Okiri Kids notice first."
        case "version_conflict": return "Settings changed elsewhere; they were refreshed."
        case "otp_expired", "otp_disabled": return "That sign-in code has expired. Ask for a new one."
        case "over_email_send_rate_limit", "over_request_rate_limit": return "Too many tries. Please wait a few minutes."
        case "unavailable", "retry": return "Okiri is busy right now. Please try again in a moment."
        default: return "Something didn't work (\(code)). Please try again."
        }
    }
}

nonisolated struct KidsBackendClient: Sendable {
    private let session: URLSession

    init(session: URLSession = KidsBackendClient.makeSession()) {
        self.session = session
    }

    static func makeSession() -> URLSession {
        let config = URLSessionConfiguration.ephemeral
        config.timeoutIntervalForRequest = KidsTuning.syncRequestTimeout
        config.timeoutIntervalForResource = KidsTuning.syncRequestTimeout * 3
        config.httpAdditionalHeaders = ["apikey": KidsBackend.publicKey]
        config.urlCache = nil
        config.requestCachePolicy = .reloadIgnoringLocalCacheData
        return URLSession(configuration: config)
    }

    // MARK: Parent sign-in (Supabase Auth, one-time email code)

    /// Asks our backend to email the parent a one-time code (a new account is made on first sign-in).
    func requestEmailCode(email: String) async throws {
        _ = try await send(path: "auth/v1/otp", body: ["email": email, "create_user": true], headers: [:])
    }

    /// Exchanges the emailed code for a session.
    func verifyEmailCode(email: String, code: String) async throws -> KidsParentSession {
        let data = try await send(path: "auth/v1/verify", body: ["type": "email", "email": email, "token": code], headers: [:])
        return try Self.parseSession(data, email: email)
    }

    func refresh(_ current: KidsParentSession) async throws -> KidsParentSession {
        let data = try await send(path: "auth/v1/token?grant_type=refresh_token",
                                  body: ["refresh_token": current.refreshToken], headers: [:])
        return try Self.parseSession(data, email: current.email)
    }

    /// Ends the session on the server; failures are ignored (the keychain copy is removed regardless).
    func signOut(_ current: KidsParentSession) async {
        _ = try? await send(path: "auth/v1/logout", body: [:], headers: ["Authorization": "Bearer \(current.accessToken)"])
    }

    private struct AuthResponse: Decodable {
        struct User: Decodable {
            var id: String
            var email: String?
        }
        var access_token: String
        var refresh_token: String
        var expires_in: Double?
        var expires_at: Double?
        var user: User
    }

    nonisolated static func parseSession(_ data: Data, email: String?) throws -> KidsParentSession {
        guard let r = try? JSONDecoder().decode(AuthResponse.self, from: data) else { throw KidsBackendError.badResponse }
        let expires = r.expires_at.map { Date(timeIntervalSince1970: $0) }
            ?? Date().addingTimeInterval(r.expires_in ?? 3600)
        return KidsParentSession(accessToken: r.access_token, refreshToken: r.refresh_token, expiresAt: expires,
                                 userId: r.user.id, email: r.user.email ?? email)
    }

    // MARK: The `kids` function

    /// A parent action with the parent's session token.
    func parent<T: Decodable>(_ action: String, token: String, body: [String: Any] = [:], as type: T.Type) async throws -> T {
        try await kids(action, body: body, headers: ["Authorization": "Bearer \(token)"], as: type)
    }

    /// A device action with this device's family token.
    func device<T: Decodable>(_ action: String, token: String, body: [String: Any] = [:], as type: T.Type) async throws -> T {
        try await kids(action, body: body, headers: ["X-Kids-Device": token], as: type)
    }

    /// Claims a pairing code (no credentials yet).
    func claim(code: String) async throws -> ClaimResponse {
        try await kids("claim_pairing_code", body: ["code": code], headers: [:], as: ClaimResponse.self)
    }

    /// A weekly pack's bytes (device_asset), checked by the caller with the real content loader.
    func deviceAsset(token: String, profileId: UUID, itemId: String, revision: String) async throws -> Data {
        let data = try await send(path: "functions/v1/kids",
                                  body: ["v": 1, "action": "device_asset", "profileId": profileId.uuidString.lowercased(),
                                         "itemId": itemId, "revision": revision],
                                  headers: ["X-Kids-Device": token], maxBytes: KidsTuning.packMaxBytes)
        return data
    }

    private func kids<T: Decodable>(_ action: String, body: [String: Any], headers: [String: String], as type: T.Type) async throws -> T {
        var full = body
        full["v"] = 1
        full["action"] = action
        let data = try await send(path: "functions/v1/kids", body: full, headers: headers)
        if T.self == Empty.self, let empty = Empty() as? T { return empty }
        do {
            return try Self.decoder.decode(type, from: data)
        } catch {
            throw KidsBackendError.badResponse
        }
    }

    struct Empty: Decodable {}

    nonisolated static let decoder: JSONDecoder = {
        let d = JSONDecoder()
        d.dateDecodingStrategy = .custom { decoder in
            let text = try decoder.singleValueContainer().decode(String.self)
            guard let date = parseDate(text) else {
                throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath, debugDescription: "not a date: \(text)"))
            }
            return date
        }
        return d
    }()

    /// ISO 8601 as the backend writes it: JavaScript's "…T13:00:00.000Z" or Postgres's "…T13:00:00.123456+00:00".
    nonisolated static func parseDate(_ text: String) -> Date? {
        let plain = ISO8601DateFormatter()
        if let d = plain.date(from: text) { return d }
        let fractional = ISO8601DateFormatter()
        fractional.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        // Trim or pad the fraction to three digits (the formatter accepts exactly three).
        var fixed = text
        if let range = text.range(of: #"\.(\d+)"#, options: .regularExpression) {
            let digits = String(text[range].dropFirst())
            let three = String((digits + "000").prefix(3))
            fixed.replaceSubrange(range, with: "." + three)
        }
        return fractional.date(from: fixed) ?? fractional.date(from: text)
    }

    // MARK: Transport

    private func send(path: String, body: [String: Any], headers: [String: String], maxBytes: Int = 1_000_000) async throws -> Data {
        guard let url = URL(string: path, relativeTo: KidsBackend.url) else { throw KidsBackendError.badResponse }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        for (k, v) in headers { request.setValue(v, forHTTPHeaderField: k) }
        request.httpBody = try JSONSerialization.data(withJSONObject: body)
        let (data, response): (Data, URLResponse)
        do {
            (data, response) = try await session.data(for: request)
        } catch {
            throw KidsBackendError.offline
        }
        guard let http = response as? HTTPURLResponse else { throw KidsBackendError.badResponse }
        guard (200..<300).contains(http.statusCode) else {
            throw KidsBackendError(status: http.statusCode, code: Self.errorCode(data) ?? "http_\(http.statusCode)")
        }
        guard data.count <= maxBytes else { throw KidsBackendError.badResponse }
        return data
    }

    /// `{"error": "..."}` from the kids function, `{"code": "..."}` from the s09 gate, or Auth's error shapes.
    nonisolated static func errorCode(_ data: Data) -> String? {
        guard let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else { return nil }
        for key in ["error_code", "code", "error", "msg"] {
            if let s = json[key] as? String, !s.isEmpty { return s }
        }
        return nil
    }
}

// MARK: - Response shapes

nonisolated struct ClaimResponse: Decodable, Sendable {
    var deviceToken: String
    var familyId: UUID
    var profiles: [KidsServerProfile]
    var leaseDays: Int
}

nonisolated struct ProfilesResponse: Decodable, Sendable {
    var familyId: UUID
    var timeZone: String?
    var profiles: [KidsServerProfile]
}

nonisolated struct ProfileResponse: Decodable, Sendable {
    var profile: KidsServerProfile
}

nonisolated struct ControlsResponse: Decodable, Sendable {
    var snapshot: KidsServerControls
    var authorityVersion: String
}

nonisolated struct PairingCodeResponse: Decodable, Sendable {
    var code: String
    var expiresAt: Date
}

nonisolated struct DevicesResponse: Decodable, Sendable {
    var devices: [KidsServerDevice]
}

nonisolated struct ProgressResponse: Decodable, Sendable {
    var accepted: Int
}
