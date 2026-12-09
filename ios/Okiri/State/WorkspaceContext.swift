import Foundation

/// The account and workspace are part of every cache key, even when the same
/// language and resource ID appear in more than one workspace.
nonisolated struct WorkspaceOrigin: Codable, Hashable, Sendable {
    enum Workspace: Codable, Hashable, Sendable {
        case personal
        case classroom(UUID)
    }

    let accountID: UUID
    let workspace: Workspace
    let language: String
}

/// A request identifier belongs to one switch, including repeated switches to
/// the same origin. The server's policy revision belongs to the resolved grant.
nonisolated struct WorkspaceRequest: Equatable, Sendable {
    fileprivate let generation = UUID()
    let origin: WorkspaceOrigin
    fileprivate let requiredRole: WorkspaceGrant.Role?
    fileprivate let requiredGrantID: UUID?
}

nonisolated struct WorkspaceGrant: Equatable, Sendable {
    enum AgeTier: String, Decodable, Sendable {
        case adult = "18_plus"
        case teen = "13_17"
        case child = "under_13"
        case unknown
    }

    enum Role: String, Codable, Sendable {
        case learner
        case student
        case teacher
        case coTeacher = "co_teacher"
        case substitute
    }

    let origin: WorkspaceOrigin
    let ageTier: AgeTier
    let role: Role
    let grantID: UUID?
    let policyRevision: String
    let expiresAt: Date
}

nonisolated struct WorkspaceActionOrigin: Codable, Equatable, Sendable {
    let origin: WorkspaceOrigin
    let operationID: UUID
    let role: WorkspaceGrant.Role
    let grantID: UUID?
}

/// The selector owns this state. A restored route follows the same request
/// flow as a manual selection. Clear outgoing UI when beginning a request.
nonisolated struct WorkspaceContext {
    private var request: WorkspaceRequest?
    private var grant: WorkspaceGrant?

    @discardableResult
    mutating func begin(
        _ origin: WorkspaceOrigin,
        requiring role: WorkspaceGrant.Role? = nil,
        grantID: UUID? = nil
    ) -> WorkspaceRequest {
        let next = WorkspaceRequest(origin: origin, requiredRole: role, requiredGrantID: grantID)
        request = next
        grant = nil
        return next
    }

    @discardableResult
    mutating func resolve(_ response: WorkspaceGrant, for completed: WorkspaceRequest, now: Date) -> Bool {
        guard completed == request, grant == nil, response.origin == completed.origin,
              response.expiresAt > now else { return false }
        if let role = completed.requiredRole, response.role != role { return false }
        if let grantID = completed.requiredGrantID, response.grantID != grantID { return false }
        switch response.origin.workspace {
        case .personal:
            guard response.ageTier == .adult, response.role == .learner, response.grantID == nil else { return false }
        case .classroom:
            guard response.role != .learner, response.grantID != nil,
                  response.ageTier != .child,
                  response.ageTier != .unknown || response.role != .student else { return false }
        }
        grant = response
        return true
    }

    /// A consumer captures a request before loading and checks it again when
    /// applying the result. Policy changes invalidate this request as well.
    func permitsResult(for completed: WorkspaceRequest, now: Date) -> Bool {
        currentGrant(for: completed, now: now) != nil
    }

    func currentGrant(for completed: WorkspaceRequest, now: Date) -> WorkspaceGrant? {
        guard completed == request, let grant, grant.expiresAt > now else { return nil }
        return grant
    }

    func actionOrigin(for completed: WorkspaceRequest, operationID: UUID, now: Date) -> WorkspaceActionOrigin? {
        guard let grant = currentGrant(for: completed, now: now) else { return nil }
        return WorkspaceActionOrigin(origin: grant.origin, operationID: operationID, role: grant.role, grantID: grant.grantID)
    }

    mutating func invalidate(_ origin: WorkspaceOrigin) {
        guard request?.origin == origin else { return }
        reset()
    }

    mutating func reset() {
        request = nil
        grant = nil
    }
}
