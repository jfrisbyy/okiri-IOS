import Foundation

nonisolated struct ClassroomSocialOrigin: Hashable, Sendable {
    let workspace: WorkspaceOrigin
    let grantID: UUID?
    let revision: String
    let role: String

    init(grant: WorkspaceGrant) {
        workspace = grant.origin
        grantID = grant.grantID
        revision = grant.policyRevision
        role = grant.role.rawValue
    }
}

nonisolated enum ClassroomSocialError: LocalizedError, Equatable {
    case request(Int, String?)
    case invalidResponse
    case invalidAttachment

    var lostAccess: Bool {
        if case .request(let code, let reason) = self {
            return code == 401 || reason == "grant_replaced" || reason == "class_not_found"
        }
        return false
    }

    var errorDescription: String? {
        switch self {
        case .request(401, _), .request(_, "grant_replaced"), .request(_, "class_not_found"):
            "Classroom access changed. Reopen the class to check your enrollment."
        case .request(_, "class_closed"):
            "Class discussion is closed."
        case .request(_, "outside_posting_window"):
            "The class posting window is closed."
        case .request(_, "slow_mode"):
            "Slow mode is on. Wait before submitting another contribution."
        case .request(_, "student_muted"):
            "Your posting access is paused."
        case .request(_, "student_posting_off"), .request(_, "media_disabled"), .request(_, "comments_off"):
            "Class controls no longer allow this contribution."
        case .request(_, "thread_locked"), .request(_, "thread_not_found"):
            "This discussion is no longer open to replies."
        case .request(_, "moderation_blocked"), .request(422, _):
            "Your contribution was declined."
        case .request(403, _), .request(404, _):
            "This action is unavailable under your current class access."
        case .request(409, _):
            "This action conflicts with the current class state. Refresh and try again."
        case .invalidAttachment, .request(413, _), .request(415, _):
            "Choose a photo up to 4 MB or an MP4 video up to 12 MB and 30 seconds."
        default:
            "Classroom service is unavailable. Try again."
        }
    }
}

nonisolated struct ClassroomDiscussionPolicy: Codable, Sendable {
    struct Media: Codable, Sendable {
        var text: Bool
        var photo: Bool
        var video: Bool
    }

    struct Window: Codable, Sendable {
        var opensAt: String
        var closesAt: String
    }

    var studentPosting: String
    var allowedMedia: Media
    var comments: Bool
    var studentsMayStart: Bool
    var closed: Bool
    var closedRead: String
    var postingWindow: Window?
    var slowModeSeconds: Int?
    var hideRepliesUntilResponse: Bool?
    var showStudentReactionCounts: Bool?
    var reactionsEnabled: Bool?

    func canContribute(asStaff: Bool, now: Date = Date()) -> Bool {
        guard !closed, asStaff || studentPosting != "off" else { return false }
        guard let postingWindow else { return true }
        guard let opens = ClassroomSocialClient.date(postingWindow.opensAt),
              let closes = ClassroomSocialClient.date(postingWindow.closesAt) else { return false }
        return now >= opens && now < closes
    }
}

nonisolated enum ClassroomMediaKind: String, Decodable, Sendable {
    case photo, video

    var contentType: String { self == .photo ? "image/png" : "video/mp4" }
    var maxBytes: Int { (self == .photo ? 4 : 12) * 1024 * 1024 }
}

nonisolated struct ClassroomDiscussionPost: Decodable, Identifiable, Sendable {
    struct Media: Decodable, Sendable {
        let kind: ClassroomMediaKind
        let id: UUID
    }

    let id: UUID
    let classId: UUID
    let authorId: UUID
    let authorRole: String
    let authorDisplayName: String?
    let language: String
    let threadId: UUID
    let parentId: UUID?
    let state: String
    let kind: String
    let text: String?
    let description: String?
    let locked: Bool
    let pinned: Bool?
    let media: Media?
    let itemId: String?
    let itemTitle: String?
    let publishedAt: String?
    let myReaction: String?
    let reactionCounts: [String: Int]?

    var authorName: String {
        authorDisplayName ?? (authorRole == "teacher" ? "Class staff" : "Class member")
    }

    func belongs(to membership: FeedClassMembership) -> Bool {
        classId == membership.classID && language == membership.target && threadId == (parentId ?? id)
    }
}

nonisolated struct ClassroomDiscussionPage: Decodable, Sendable {
    let language: String
    let role: String
    let grantId: UUID
    let policy: ClassroomDiscussionPolicy
    let posts: [ClassroomDiscussionPost]
    let ownPosts: [ClassroomDiscussionPost]?
    let nextCursor: String?
    let muted: Bool?
    let blockedMemberIds: [UUID]?

    func belongs(to membership: FeedClassMembership) -> Bool {
        language == membership.target && grantId == membership.grantID
            && role == (membership.isStaff ? "teacher" : "student")
            && posts.allSatisfy { $0.belongs(to: membership) && $0.state == "published" }
            && (ownPosts ?? []).allSatisfy {
                $0.belongs(to: membership) && $0.authorId == membership.accountID
                    && ($0.state == "held" || $0.state == "rejected")
            }
    }
}

nonisolated struct ClassroomLibraryItem: Decodable, Identifiable, Sendable {
    let itemId: String
    let revision: String
    let title: String
    var id: String { itemId }
}

nonisolated struct ClassroomMediaAttachment: Decodable, Sendable {
    let classId: UUID
    let threadId: UUID
    let mediaId: UUID
    let kind: ClassroomMediaKind
    let description: String
    let variants: [String]
}

nonisolated struct ClassroomMediaResult: Decodable, Sendable {
    let status: String
    let mediaId: UUID?
    let attachment: ClassroomMediaAttachment?
}

nonisolated struct ClassroomPendingMedia: Identifiable, Decodable, Sendable {
    let mediaId: UUID
    let draftId: UUID?
    let threadId: UUID
    let kind: ClassroomMediaKind
    let description: String
    let state: String
    var id: UUID { mediaId }
}

nonisolated struct ClassroomMediaQueue: Decodable, Sendable {
    let items: [ClassroomPendingMedia]
    let nextCursor: String?
}

nonisolated struct ClassroomModerationQueue: Decodable, Sendable {
    struct Item: Decodable, Identifiable, Sendable {
        struct Report: Decodable, Sendable { let reason: String }
        let id: UUID
        let classId: UUID
        let text: String?
        let state: String
        let reason: String
        let reports: [Report]
    }

    let items: [Item]
}

nonisolated struct ClassroomSocialResult<T: Decodable & Sendable>: Decodable, Sendable {
    let result: T
}

nonisolated struct ClassroomSocialClient: Sendable {
    let membership: FeedClassMembership
    let grant: WorkspaceGrant
    var session: URLSession = privateSession

    private static let privateSession = URLSession(configuration: .ephemeral)

    struct Ack: Decodable, Sendable {}
    struct PostResult: Decodable, Sendable { let post: ClassroomDiscussionPost }
    struct Library: Decodable, Sendable { let items: [ClassroomLibraryItem] }
    private struct Failure: Decodable, Sendable { let error: String? }

    func list(cursor: String? = nil) async throws -> ClassroomDiscussionPage {
        var fields: [String: Any] = ["limit": 20]
        if let cursor { fields["cursor"] = cursor }
        let page: ClassroomDiscussionPage = try await discussion("list", fields)
        guard page.belongs(to: membership) else { throw ClassroomSocialError.invalidResponse }
        return page
    }

    func write(_ action: String, _ fields: [String: Any]) async throws -> ClassroomDiscussionPost {
        let envelope: PostResult = try await discussion(action, fields)
        guard envelope.post.belongs(to: membership) else { throw ClassroomSocialError.invalidResponse }
        return envelope.post
    }

    func discussion<T: Decodable & Sendable>(_ action: String, _ fields: [String: Any] = [:]) async throws -> T {
        var payload = fields
        payload["expectedGrantId"] = membership.grantID.lowercase
        return try await call("class-discussion", action, payload)
    }

    func call<T: Decodable & Sendable>(_ function: String, _ action: String, _ fields: [String: Any] = [:]) async throws -> T {
        let (data, _) = try await bytes(function, action, fields)
        do { return try JSONDecoder().decode(T.self, from: data) }
        catch { throw ClassroomSocialError.invalidResponse }
    }

    func bytes(_ function: String, _ action: String, _ fields: [String: Any] = [:]) async throws -> (Data, HTTPURLResponse) {
        var payload = fields
        payload["v"] = 1
        payload["classId"] = membership.classID.lowercase
        payload["action"] = action
        if function == "class-social" { payload["grantId"] = membership.grantID.lowercase }
        let data = try JSONSerialization.data(withJSONObject: payload)
        return try await request(function, method: "POST", body: data, type: "application/json")
    }

    func media(_ action: String, threadID: UUID, mediaID: UUID? = nil,
               fields: [String: Any] = [:]) async throws -> ClassroomMediaResult {
        var payload = fields
        payload["threadId"] = threadID.lowercase
        if let mediaID { payload["mediaId"] = mediaID.lowercase }
        return try await call("class-media", action, payload)
    }

    func upload(_ bytes: Data, kind: ClassroomMediaKind, threadID: UUID, mediaID: UUID) async throws {
        let (data, _) = try await request("class-media", method: "PUT", query: mediaQuery(threadID, mediaID),
                                          body: bytes, type: kind.contentType)
        guard try JSONDecoder().decode(ClassroomMediaResult.self, from: data).status == "uploaded"
        else { throw ClassroomSocialError.invalidResponse }
    }

    func mediaBytes(threadID: UUID, mediaID: UUID, variant: String, range: String? = nil) async throws -> (Data, HTTPURLResponse) {
        let query = mediaQuery(threadID, mediaID) + [.init(name: "variant", value: variant)]
        return try await request("class-media", method: "GET", query: query, range: range)
    }

    private func request(_ function: String, method: String, query: [URLQueryItem] = [],
                         body: Data? = nil, type: String? = nil, range: String? = nil) async throws -> (Data, HTTPURLResponse) {
        try Task.checkCancellation()
        guard membership.permits(grant), let url = ProxyClient.functionURL(function, query: query) else {
            throw ClassroomSocialError.request(401, nil)
        }
        var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 60)
        request.httpMethod = method
        request.httpBody = body
        if let type { request.setValue(type, forHTTPHeaderField: "Content-Type") }
        if let range { request.setValue(range, forHTTPHeaderField: "Range") }
        guard let signed = await ProxyClient.authorized(request, expectedUserID: membership.accountID.lowercase) else {
            throw ClassroomSocialError.request(401, nil)
        }
        try Task.checkCancellation()
        let (data, response) = try await session.data(for: signed)
        try Task.checkCancellation()
        guard membership.permits(grant), let http = response as? HTTPURLResponse else {
            throw ClassroomSocialError.request(401, nil)
        }
        guard (200..<300).contains(http.statusCode) else {
            throw ClassroomSocialError.request(http.statusCode, try? JSONDecoder().decode(Failure.self, from: data).error)
        }
        return (data, http)
    }

    private func mediaQuery(_ threadID: UUID, _ mediaID: UUID) -> [URLQueryItem] {
        [.init(name: "classId", value: membership.classID.lowercase),
         .init(name: "threadId", value: threadID.lowercase),
         .init(name: "mediaId", value: mediaID.lowercase)]
    }

    static func date(_ value: String) -> Date? {
        let formatter = ISO8601DateFormatter()
        if let result = formatter.date(from: value) { return result }
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return formatter.date(from: value)
    }
}

extension UUID {
    nonisolated var lowercase: String { uuidString.lowercased() }
}
