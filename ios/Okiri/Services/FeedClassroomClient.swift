import Foundation

nonisolated struct FeedClassMembership: Identifiable, Hashable, Sendable {
    let accountID: UUID
    let classID: UUID
    let grantID: UUID
    let target: String
    let title: String
    let expiresAt: Date
    let rosterRevision: String
    let role: WorkspaceGrant.Role

    init(accountID: UUID, classID: UUID, grantID: UUID, target: String, title: String,
         expiresAt: Date, rosterRevision: String, role: WorkspaceGrant.Role = .student) {
        self.accountID = accountID
        self.classID = classID
        self.grantID = grantID
        self.target = target
        self.title = title
        self.expiresAt = expiresAt
        self.rosterRevision = rosterRevision
        self.role = role
    }

    var isStaff: Bool { role == .teacher || role == .coTeacher }

    var id: UUID { grantID }
    var targetName: String { TargetLanguageConfig.config(code: target)?.displayName ?? target.uppercased() }
    var origin: WorkspaceOrigin {
        WorkspaceOrigin(accountID: accountID, workspace: .classroom(classID), language: target)
    }

    func permits(_ grant: WorkspaceGrant, now: Date = Date()) -> Bool {
        grant.origin == origin && grant.grantID == grantID && grant.role == role
            && (isStaff || role == .student && (grant.ageTier == .teen || grant.ageTier == .adult))
            && grant.expiresAt > now && expiresAt > now
    }
}

nonisolated enum FeedClassDirectoryState: Equatable, Sendable {
    case disabled, loading, unavailable
    case available([FeedClassMembership])

    var memberships: [FeedClassMembership] {
        if case .available(let memberships) = self { return memberships }
        return []
    }
}

nonisolated struct FeedClassProgress: Equatable, Sendable {
    let assignments: Int
    let completedAssignments: Int
    let attempts: Int
}

/// The learner shell uses current roster grants. Content and audited records
/// require their own authority, so the roster response never opens a player.
nonisolated struct FeedClassroomClient {
    var session: URLSession = .shared

    static let enabled: Bool = {
        #if OKIRI_SCHOOL_WORKSPACES
        true
        #else
        false
        #endif
    }()

    func directory(accountID: String?) async -> FeedClassDirectoryState {
        guard Self.enabled, let accountID, let actor = UUID(uuidString: accountID) else { return .disabled }
        guard ProxyClient.isAvailable, let base = URL(string: OkiriBackend.url) else { return .unavailable }
        async let students = directoryRows(base: base, actor: actor, staff: false)
        async let staff = directoryRows(base: base, actor: actor, staff: true)
        let (studentDirectory, staffDirectory) = await (students, staff)
        let memberships = (studentDirectory.memberships + staffDirectory.memberships).sorted {
            let result = $0.title.localizedStandardCompare($1.title)
            return result == .orderedSame ? $0.id.uuidString < $1.id.uuidString : result == .orderedAscending
        }
        if memberships.isEmpty && studentDirectory == .unavailable && staffDirectory == .unavailable {
            return .unavailable
        }
        return .available(memberships)
    }

    private func directoryRows(base: URL, actor: UUID, staff: Bool) async -> FeedClassDirectoryState {
        let directory = staff ? "school_staff_workspace_directory" : "school_learner_workspace_directory"
        let url = base.appendingPathComponent("rest/v1/rpc/" + directory)
        var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 15)
        request.httpMethod = "POST"
        request.httpBody = Data("{}".utf8)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        guard let signed = await ProxyClient.authorized(request), Self.belongs(signed, to: actor),
              let (data, response) = try? await session.data(for: signed),
              (response as? HTTPURLResponse)?.statusCode == 200 else { return .unavailable }
        return Self.decodeDirectory(data, actor: actor, now: Date(), staff: staff)
    }

    /// The selected grant may have expired, changed role or been replaced by
    /// re-enrollment between listing and Apply. Validate the original grant.
    func verify(_ membership: FeedClassMembership) async -> WorkspaceGrant? {
        guard Self.enabled, membership.expiresAt > Date() else { return nil }
        guard case .granted(let grant) = await WorkspaceScopeClient(session: session).resolve(membership.origin),
              !Task.isCancelled, membership.permits(grant) else { return nil }
        return grant
    }

    func permitsAdultSocial(_ membership: FeedClassMembership, grant: WorkspaceGrant) async throws -> Bool {
        guard membership.permits(grant), membership.isStaff || grant.ageTier == .adult else { return false }
        guard Self.enabled, let base = URL(string: OkiriBackend.url) else { return false }
        let url = base.appendingPathComponent("rest/v1/rpc/school_adult_classroom_social_allowed")
        var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 15)
        request.httpMethod = "POST"
        request.httpBody = try JSONEncoder().encode(["p_class": membership.classID.lowercase, "p_grant": membership.grantID.lowercase])
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        guard let signed = await ProxyClient.authorized(request, expectedUserID: membership.accountID.lowercase) else {
            throw ClassroomSocialError.request(401, nil)
        }
        let (data, response) = try await session.data(for: signed)
        try Task.checkCancellation()
        guard let status = (response as? HTTPURLResponse)?.statusCode, status == 200 else {
            throw ClassroomSocialError.invalidResponse
        }
        let allowed = try JSONDecoder().decode(Bool.self, from: data)
        return membership.permits(grant) && allowed
    }

    /// The progress endpoint checks and audits this learner's current class read.
    func progress(for membership: FeedClassMembership, grant: WorkspaceGrant, now: Date = Date()) async -> FeedClassProgress? {
        guard Self.enabled, membership.role == .student, membership.permits(grant, now: now) else { return nil }
        let stamp = ISO8601DateFormatter()
        let input: [String: String] = [
            "classId": membership.classID.uuidString.lowercased(),
            "studentId": membership.accountID.uuidString.lowercased(),
            "from": stamp.string(from: now.addingTimeInterval(-7 * 24 * 60 * 60)),
            "until": stamp.string(from: now)
        ]
        guard let request = await ProxyClient.post("classroom-progress", json: [
            "action": "readDashboard", "input": input
        ], timeout: 15), Self.belongs(request, to: membership.accountID),
              let (data, response) = try? await session.data(for: request),
              (response as? HTTPURLResponse)?.statusCode == 200,
              let projection = Self.decodeProgress(data, membership: membership),
              await verify(membership) == grant, !Task.isCancelled else { return nil }
        return projection
    }

    static func decodeDirectory(_ data: Data, actor: UUID, now: Date, staff: Bool = false) -> FeedClassDirectoryState {
        guard let rows = try? JSONDecoder().decode([GrantRow].self, from: data) else { return .unavailable }
        var classes = Set<WorkspaceOrigin>()
        let memberships = rows.compactMap { $0.membership(actor: actor, now: now, staff: staff) }
            .sorted { $0.grantID.uuidString < $1.grantID.uuidString }
            .filter { classes.insert($0.origin).inserted }
            .sorted {
                let result = $0.title.localizedStandardCompare($1.title)
                return result == .orderedSame ? $0.id.uuidString < $1.id.uuidString : result == .orderedAscending
            }
        return .available(memberships)
    }

    static func decodeProgress(_ data: Data, membership: FeedClassMembership) -> FeedClassProgress? {
        guard let result = try? JSONDecoder().decode(DashboardEnvelope.self, from: data).result,
              result.visibility == "detail",
              (result.rows + result.activity).allSatisfy({ $0.matches(membership) }) else { return nil }
        let rows = result.rows.filter { $0.status != "removed" }
        let attempts = result.activity.reduce(0) { $0.addingClamped($1.attempts) }
        return FeedClassProgress(assignments: rows.count,
                                 completedAssignments: rows.filter { $0.status == "completed" }.count,
                                 attempts: attempts)
    }

    private static func belongs(_ request: URLRequest, to actor: UUID) -> Bool {
        guard let bearer = request.value(forHTTPHeaderField: "Authorization"), bearer.hasPrefix("Bearer "),
              let subject = AIConsentPolicy.userId(fromAccessToken: String(bearer.dropFirst("Bearer ".count)))
        else { return false }
        return UUID(uuidString: subject) == actor
    }

    private struct GrantRow: Decodable {
        let grant_id: UUID
        let class_id: UUID
        let target_language: String
        let role: WorkspaceGrant.Role
        let age_band: WorkspaceGrant.AgeTier?
        let valid_from: String
        let valid_until: String
        let policy_revision: String
        let class_name: String

        func membership(actor: UUID, now: Date, staff: Bool) -> FeedClassMembership? {
            let permittedRole = staff ? role == .teacher || role == .coTeacher
                : role == .student && (age_band == .teen || age_band == .adult)
            guard permittedRole,
                  TargetLanguageConfig.config(code: target_language) != nil,
                  let starts = Self.timestamp(valid_from), let ends = Self.timestamp(valid_until),
                  starts <= now, now < ends,
                  !policy_revision.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return nil }
            let title = class_name.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !title.isEmpty else { return nil }
            return FeedClassMembership(accountID: actor, classID: class_id, grantID: grant_id,
                                       target: target_language, title: title,
                                       expiresAt: ends, rosterRevision: policy_revision, role: role)
        }

        private static func timestamp(_ value: String) -> Date? {
            let format = ISO8601DateFormatter()
            if let date = format.date(from: value) { return date }
            format.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
            return format.date(from: value)
        }
    }

    private struct DashboardEnvelope: Decodable {
        let result: Dashboard
    }

    private struct Dashboard: Decodable {
        let visibility: String
        let rows: [Row]
        let activity: [Row]
    }

    private struct Row: Decodable {
        let class_id: UUID
        let student_id: UUID
        let target_language: String
        let status: String?
        let attempts: Int

        func matches(_ membership: FeedClassMembership) -> Bool {
            class_id == membership.classID && student_id == membership.accountID
                && target_language == membership.target && attempts >= 0
        }
    }
}

private extension Int {
    nonisolated func addingClamped(_ other: Int) -> Int {
        let (sum, overflow) = addingReportingOverflow(other)
        return overflow ? .max : sum
    }
}
