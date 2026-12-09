import Foundation
import Testing
@testable import Okiri

@MainActor
struct FeedClassroomTests {
    @Test func grantsBindAccountClassTargetRoleAndEnrollment() {
        let now = Date(timeIntervalSince1970: 2_000)
        let allowed = membership(now: now)
        let end = now.addingTimeInterval(60)
        let grant = WorkspaceGrant(origin: allowed.origin, ageTier: .teen, role: .student, grantID: allowed.grantID,
                                   policyRevision: "1", expiresAt: end)
        #expect(allowed.permits(grant, now: now))
        #expect(!allowed.permits(grant, now: end))
        let replacement = WorkspaceGrant(origin: allowed.origin, ageTier: .teen, role: .student, grantID: UUID(),
                                         policyRevision: "2", expiresAt: end)
        #expect(!allowed.permits(replacement, now: now))
        let wrongTarget = WorkspaceOrigin(accountID: allowed.accountID, workspace: .classroom(allowed.classID), language: "es")
        let other = WorkspaceGrant(origin: wrongTarget, ageTier: .teen, role: .student, grantID: allowed.grantID,
                                   policyRevision: "1", expiresAt: end)
        #expect(!allowed.permits(other, now: now))
        let youth = WorkspaceGrant(origin: allowed.origin, ageTier: .child, role: .student, grantID: allowed.grantID,
                                   policyRevision: "1", expiresAt: end)
        #expect(!allowed.permits(youth, now: now))
    }

    @Test func namedDirectoryAndProgressAreScopedAndHaveHonestEmptyStates() throws {
        let now = Date(timeIntervalSince1970: 2_000)
        let expected = membership(now: now)
        let date = ISO8601DateFormatter()
        let data = try JSONSerialization.data(withJSONObject: [[
            "class_id": expected.classID.uuidString, "grant_id": expected.grantID.uuidString,
            "class_name": expected.title, "target_language": expected.target, "role": "student",
            "age_band": "13_17", "valid_from": date.string(from: now.addingTimeInterval(-1)),
            "valid_until": date.string(from: expected.expiresAt), "policy_revision": expected.rosterRevision
        ]])
        #expect(FeedClassroomClient.decodeDirectory(data, actor: expected.accountID, now: now) == .available([expected]))
        #expect(FeedClassroomClient.decodeDirectory(data, actor: expected.accountID, now: expected.expiresAt) == .available([]))
        let empty = Data(#"{"result":{"visibility":"detail","rows":[],"activity":[]}}"#.utf8)
        #expect(FeedClassroomClient.decodeProgress(empty, membership: expected) ==
                    FeedClassProgress(assignments: 0, completedAssignments: 0, attempts: 0))
        let aggregate = Data(#"{"result":{"visibility":"aggregate","totals":{}}}"#.utf8)
        #expect(FeedClassroomClient.decodeProgress(aggregate, membership: expected) == nil)
        let foreignActivity: [String: Any] = [
            "class_id": UUID().uuidString, "student_id": expected.accountID.uuidString,
            "target_language": expected.target, "attempts": 5
        ]
        let result: [String: Any] = ["visibility": "detail", "rows": [String](), "activity": [foreignActivity]]
        let mixed = try JSONSerialization.data(withJSONObject: ["result": result])
        #expect(FeedClassroomClient.decodeProgress(mixed, membership: expected) == nil)
    }

    private func membership(now: Date) -> FeedClassMembership {
        FeedClassMembership(accountID: UUID(), classID: UUID(), grantID: UUID(), target: "fr", title: "Studio",
                            expiresAt: now.addingTimeInterval(60), rosterRevision: "1")
    }
}
