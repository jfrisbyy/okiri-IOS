import Foundation
import Testing
@testable import Okiri

struct ClassroomSocialTests {
    @Test func discussionProjectionMatchesGrantAndKeepsPeersHeldOut() throws {
        let membership = makeMembership()
        let post = UUID()
        let page = try decodePage(membership: membership, post: post, author: membership.accountID,
                                  classID: membership.classID, threadID: post)
        #expect(page.belongs(to: membership))
        #expect(page.posts.first?.itemId == "school-approved-reading")
        #expect(page.posts.first?.authorName == "School display name")
        #expect(page.ownPosts?.first?.state == "held")
        #expect(page.policy.canContribute(asStaff: false))

        let foreignClass = try decodePage(membership: membership, post: post, author: membership.accountID,
                                          classID: UUID(), threadID: post)
        #expect(!foreignClass.belongs(to: membership))
        let foreignThread = try decodePage(membership: membership, post: post, author: membership.accountID,
                                           classID: membership.classID, threadID: UUID())
        #expect(!foreignThread.belongs(to: membership))
        let peerHeld = try decodePage(membership: membership, post: post, author: UUID(),
                                       classID: membership.classID, threadID: post)
        #expect(!peerHeld.belongs(to: membership))
        #expect(!page.belongs(to: makeMembership(account: membership.accountID, classID: membership.classID)))
    }

    @Test func staffDirectoryCannotMasqueradeAsLearnerOrChangeRole() throws {
        let now = Date(timeIntervalSince1970: 2_000)
        let staff = makeMembership(role: .coTeacher, now: now)
        let formatter = ISO8601DateFormatter()
        let data = try JSONSerialization.data(withJSONObject: [[
            "class_id": staff.classID.lowercase, "grant_id": staff.grantID.lowercase,
            "class_name": staff.title, "target_language": staff.target, "role": "co_teacher",
            "valid_from": formatter.string(from: now.addingTimeInterval(-60)),
            "valid_until": formatter.string(from: staff.expiresAt), "policy_revision": staff.rosterRevision
        ]])
        #expect(FeedClassroomClient.decodeDirectory(data, actor: staff.accountID, now: now) == .available([]))
        #expect(FeedClassroomClient.decodeDirectory(data, actor: staff.accountID, now: now, staff: true) == .available([staff]))
        let verified = WorkspaceGrant(origin: staff.origin, ageTier: .unknown, role: .coTeacher, grantID: staff.grantID,
                                      policyRevision: "1", expiresAt: staff.expiresAt)
        #expect(staff.permits(verified, now: now))
        let replaced = WorkspaceGrant(origin: staff.origin, ageTier: .unknown, role: .teacher, grantID: staff.grantID,
                                      policyRevision: "1", expiresAt: staff.expiresAt)
        #expect(!staff.permits(replaced, now: now))
        #expect(ClassroomSocialOrigin(grant: verified) != ClassroomSocialOrigin(grant: replaced))
    }

    private func makeMembership(account: UUID = UUID(), classID: UUID = UUID(),
                                role: WorkspaceGrant.Role = .student, now: Date = Date()) -> FeedClassMembership {
        FeedClassMembership(accountID: account, classID: classID, grantID: UUID(), target: "fr",
                            title: "French studio", expiresAt: now.addingTimeInterval(60),
                            rosterRevision: "1", role: role)
    }

    private func decodePage(membership: FeedClassMembership, post: UUID, author: UUID, classID: UUID,
                            threadID: UUID) throws -> ClassroomDiscussionPage {
        var published: [String: Any] = [
            "id": post.lowercase, "classId": classID.lowercase, "authorId": author.lowercase, "authorRole": "student",
            "language": "fr", "threadId": threadID.lowercase, "state": "published", "kind": "share",
            "locked": false, "itemId": "school-approved-reading", "authorDisplayName": "School display name"
        ]
        let policy: [String: Any] = [
            "studentPosting": "approval", "allowedMedia": ["text": true, "photo": false, "video": false],
            "comments": true, "studentsMayStart": true, "closed": false, "closedRead": "members"
        ]
        var held = published
        let heldID = UUID().lowercase
        held["id"] = heldID
        held["threadId"] = heldID
        held["state"] = "held"
        held["itemId"] = nil
        published["itemTitle"] = "Class reading"
        let data = try JSONSerialization.data(withJSONObject: [
            "language": "fr", "role": "student", "grantId": membership.grantID.lowercase, "policy": policy,
            "posts": [published], "ownPosts": [held], "nextCursor": NSNull()
        ])
        return try JSONDecoder().decode(ClassroomDiscussionPage.self, from: data)
    }
}
