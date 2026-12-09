import Foundation

nonisolated enum WorkspaceScopeResult: Equatable, Sendable {
    case granted(WorkspaceGrant)
    case authenticationRequired
    case denied
    case adultRequired
    case unavailable
}

/// Signed-in transport for the class selector and protected route restore.
nonisolated struct WorkspaceScopeClient {
    var session: URLSession = .shared

    func resolve(_ origin: WorkspaceOrigin) async -> WorkspaceScopeResult {
        guard ProxyClient.isAvailable else { return .unavailable }
        guard let httpRequest = await ProxyClient.post(
            "school-scope", json: Self.payload(for: origin), timeout: 15
        ) else { return .authenticationRequired }
        guard let (data, response) = try? await session.data(for: httpRequest),
              let http = response as? HTTPURLResponse else { return .unavailable }
        return Self.result(status: http.statusCode, data: data, for: origin, now: Date())
    }

    static func payload(for origin: WorkspaceOrigin) -> [String: Any] {
        let workspaceID: String
        let requireAdult: Bool
        switch origin.workspace {
        case .personal:
            workspaceID = "personal"
            requireAdult = true
        case .classroom(let classID):
            workspaceID = classID.uuidString.lowercased()
            requireAdult = false
        }
        return [
            "v": 1, "action": "resolve", "workspaceId": workspaceID,
            "targetLanguage": origin.language, "requireAdult": requireAdult
        ]
    }

    static func result(status: Int, data: Data, for origin: WorkspaceOrigin, now: Date) -> WorkspaceScopeResult {
        let decoder = JSONDecoder()
        switch status {
        case 401: return .authenticationRequired
        case 403:
            let failure = try? decoder.decode(Failure.self, from: data)
            return failure?.error == "adult_required" ? .adultRequired : .denied
        case 200:
            guard let wire = try? decoder.decode(GrantWire.self, from: data),
                  let grant = wire.grant(for: origin, now: now) else { return .unavailable }
            return .granted(grant)
        default: return .unavailable
        }
    }

    private struct Failure: Decodable {
        let error: String
    }

    private struct GrantWire: Decodable {
        let v: Int
        let actorId: UUID
        let workspaceId: String
        let classId: UUID?
        let grantId: UUID?
        let targetLanguage: String
        let effectiveRole: WorkspaceGrant.Role
        let ageTier: WorkspaceGrant.AgeTier
        let validFrom: String?
        let validUntil: String?
        let revision: String

        func grant(for origin: WorkspaceOrigin, now: Date) -> WorkspaceGrant? {
            guard v == 1, actorId == origin.accountID, targetLanguage == origin.language,
                  !revision.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return nil }
            let expiry: Date
            switch origin.workspace {
            case .personal:
                guard workspaceId == "personal", classId == nil, grantId == nil,
                      effectiveRole == .learner, ageTier == .adult,
                      validFrom == nil, validUntil == nil else { return nil }
                // Personal has no server grant deadline. Refresh this in-memory
                // scope after a short interval and always recheck a restored route.
                expiry = now.addingTimeInterval(5 * 60)
            case .classroom(let expectedClass):
                guard UUID(uuidString: workspaceId) == expectedClass, classId == expectedClass, grantId != nil,
                      effectiveRole != .learner, ageTier != .child,
                      ageTier != .unknown || effectiveRole != .student,
                      let validFrom, let starts = Self.timestamp(validFrom), starts <= now,
                      let validUntil, let ends = Self.timestamp(validUntil), now < ends else { return nil }
                expiry = ends
            }
            return WorkspaceGrant(origin: origin, ageTier: ageTier, role: effectiveRole, grantID: grantId,
                                  policyRevision: revision, expiresAt: expiry)
        }

        private static func timestamp(_ value: String) -> Date? {
            let formatter = ISO8601DateFormatter()
            if let timestamp = formatter.date(from: value) { return timestamp }
            formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
            return formatter.date(from: value)
        }
    }
}
