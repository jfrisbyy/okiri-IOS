import Foundation
import Testing
@testable import Okiri

@MainActor
struct WorkspaceContextTests {
    @Test func delayedResponseCannotReplaceNewVisitToSameClass() {
        let now = Date(timeIntervalSince1970: 1_000)
        let account = UUID()
        let a = WorkspaceOrigin(accountID: account, workspace: .classroom(UUID()), language: "fr")
        let b = WorkspaceOrigin(accountID: account, workspace: .classroom(UUID()), language: "fr")
        let personal = WorkspaceOrigin(accountID: account, workspace: .personal, language: "fr")
        let grantA = UUID()
        let grantB = UUID()
        func grant(_ origin: WorkspaceOrigin, id: UUID? = nil) -> WorkspaceGrant {
            WorkspaceGrant(
                origin: origin,
                ageTier: .adult,
                role: origin.workspace == .personal ? .learner : .student,
                grantID: id,
                policyRevision: "1",
                expiresAt: now.addingTimeInterval(60)
            )
        }
        var context = WorkspaceContext()
        let home = context.begin(personal)
        let resolvedHome = context.resolve(grant(personal), for: home, now: now)
        #expect(resolvedHome)
        let firstA = context.begin(a)
        let resolvedFirstA = context.resolve(grant(a, id: grantA), for: firstA, now: now)
        #expect(resolvedFirstA)
        let operationID = UUID()
        let queuedA = context.actionOrigin(for: firstA, operationID: operationID, now: now)
        let visitB = context.begin(b)
        let resolvedB = context.resolve(grant(b, id: grantB), for: visitB, now: now)
        #expect(resolvedB)
        context.invalidate(a)
        #expect(context.permitsResult(for: visitB, now: now))
        let secondA = context.begin(a)
        let resolvedOldA = context.resolve(grant(a, id: grantA), for: firstA, now: now)
        #expect(!resolvedOldA)
        let resolvedWrongClass = context.resolve(grant(b, id: grantB), for: secondA, now: now)
        #expect(!resolvedWrongClass)
        let replacementGrantA = UUID()
        let resolvedSecondA = context.resolve(grant(a, id: replacementGrantA), for: secondA, now: now)
        #expect(resolvedSecondA)
        #expect(!context.permitsResult(for: firstA, now: now))
        #expect(context.permitsResult(for: secondA, now: now))
        #expect(context.actionOrigin(for: secondA, operationID: UUID(), now: now)?.grantID == replacementGrantA)
        context.invalidate(a)
        #expect(!context.permitsResult(for: secondA, now: now))
        #expect(queuedA == WorkspaceActionOrigin(origin: a, operationID: operationID, role: .student, grantID: grantA))
        #expect(Set([personal, a, b]).count == 3)
    }

    @Test func savedSelectionNeedsNewResolutionAndTeenCannotActivatePersonal() {
        let now = Date(timeIntervalSince1970: 1_000)
        let personal = WorkspaceOrigin(accountID: UUID(), workspace: .personal, language: "fr")
        var context = WorkspaceContext()
        let restored = context.begin(personal)
        #expect(!context.permitsResult(for: restored, now: now))
        let teen = WorkspaceGrant(origin: personal, ageTier: .teen, role: .learner, grantID: nil, policyRevision: "1", expiresAt: now.addingTimeInterval(60))
        let resolvedTeenPersonal = context.resolve(teen, for: restored, now: now)
        #expect(!resolvedTeenPersonal)

        let classroom = WorkspaceOrigin(accountID: personal.accountID, workspace: .classroom(UUID()), language: "fr")
        let visit = context.begin(classroom)
        let expiry = now.addingTimeInterval(10)
        let grant = WorkspaceGrant(origin: classroom, ageTier: .teen, role: .student, grantID: UUID(), policyRevision: "1", expiresAt: expiry)
        let resolvedTeenClass = context.resolve(grant, for: visit, now: now)
        #expect(resolvedTeenClass)
        #expect(!context.permitsResult(for: visit, now: expiry))
        context.reset()
        #expect(!context.permitsResult(for: visit, now: now))
    }

    @Test func scopeResponseBindsAccountClassLanguageAndGrant() throws {
        let account = UUID()
        let classID = UUID()
        let grantID = UUID()
        let origin = WorkspaceOrigin(accountID: account, workspace: .classroom(classID), language: "fr")
        var context = WorkspaceContext()
        let request = context.begin(origin)
        let now = Date(timeIntervalSince1970: 1_800_000_000)
        var body: [String: Any] = [
            "v": 1, "actorId": account.uuidString, "workspaceId": classID.uuidString,
            "classId": classID.uuidString, "grantId": grantID.uuidString, "targetLanguage": "fr",
            "effectiveRole": "student", "ageTier": "13_17", "revision": "class-a-revision",
            "validFrom": "2027-01-01T10:00:00.123456+00:00", "validUntil": "2027-03-01T10:00:00+00:00"
        ]
        let result = WorkspaceScopeClient.result(status: 200, data: try JSONSerialization.data(withJSONObject: body),
                                                 for: origin, now: now)
        guard case .granted(let grant) = result else {
            Issue.record("Expected a current teen class grant")
            return
        }
        #expect(grant.origin == origin)
        #expect(grant.grantID == grantID)
        #expect(grant.ageTier == .teen)
        let resolved = context.resolve(grant, for: request, now: now)
        #expect(resolved)
        body["actorId"] = UUID().uuidString
        let promisedDifferentAccount = WorkspaceScopeClient.result(
            status: 200, data: try JSONSerialization.data(withJSONObject: body), for: origin, now: now
        )
        #expect(promisedDifferentAccount == .unavailable)

        body["actorId"] = account.uuidString
        body["classId"] = UUID().uuidString
        let promisedDifferentClass = WorkspaceScopeClient.result(
            status: 200, data: try JSONSerialization.data(withJSONObject: body), for: origin, now: now
        )
        #expect(promisedDifferentClass == .unavailable)
        body["classId"] = classID.uuidString
        body["targetLanguage"] = "de"
        let promisedDifferentTarget = WorkspaceScopeClient.result(
            status: 200, data: try JSONSerialization.data(withJSONObject: body), for: origin, now: now
        )
        #expect(promisedDifferentTarget == .unavailable)
    }

    @Test func personalAfterSignOutRequiresNewAdultResolution() throws {
        let origin = WorkspaceOrigin(accountID: UUID(), workspace: .personal, language: "fr")
        let now = Date(timeIntervalSince1970: 1_800_000_000)
        var context = WorkspaceContext()
        let request = context.begin(origin)
        #expect(WorkspaceScopeClient.payload(for: origin)["requireAdult"] as? Bool == true)
        #expect(WorkspaceScopeClient.payload(for: origin)["actorId"] == nil)
        let body: [String: Any] = [
            "v": 1, "actorId": origin.accountID.uuidString, "workspaceId": "personal", "targetLanguage": "fr",
            "effectiveRole": "learner", "ageTier": "18_plus", "revision": "personal-revision"
        ]
        let data = try JSONSerialization.data(withJSONObject: body)
        let result = WorkspaceScopeClient.result(status: 200, data: data, for: origin, now: now)
        guard case .granted(let grant) = result else {
            Issue.record("Expected an adult Personal grant")
            return
        }
        let resolved = context.resolve(grant, for: request, now: now)
        #expect(resolved)
        context.reset()
        let restored = context.begin(origin)
        #expect(!context.permitsResult(for: restored, now: now))
        let stale = context.resolve(grant, for: request, now: now)
        #expect(!stale)
        let denial = Data(#"{"v":1,"error":"adult_required"}"#.utf8)
        #expect(WorkspaceScopeClient.result(status: 403, data: denial, for: origin, now: now) == .adultRequired)
        #expect(WorkspaceScopeClient.result(status: 401, data: Data(), for: origin, now: now) == .authenticationRequired)
    }


    @Test func restoredStudentRouteCannotUseTeacherOrReplacementGrant() {
        let origin = WorkspaceOrigin(accountID: UUID(), workspace: .classroom(UUID()), language: "fr")
        let oldID = UUID()
        let now = Date(timeIntervalSince1970: 1_800_000_000)
        var context = WorkspaceContext()
        let restored = context.begin(origin, requiring: .student, grantID: oldID)
        let teacher = WorkspaceGrant(origin: origin, ageTier: .unknown, role: .teacher, grantID: UUID(),
                                     policyRevision: "2", expiresAt: now.addingTimeInterval(60))
        let switchedRole = context.resolve(teacher, for: restored, now: now)
        #expect(!switchedRole)
        let student = WorkspaceGrant(origin: origin, ageTier: .adult, role: .student, grantID: UUID(),
                                     policyRevision: "3", expiresAt: now.addingTimeInterval(60))
        let switchedEnrollment = context.resolve(student, for: restored, now: now)
        #expect(!switchedEnrollment)
        #expect(!context.permitsResult(for: restored, now: now))
        let newVisit = context.begin(origin, requiring: .student)
        let freshEnrollment = context.resolve(student, for: newVisit, now: now)
        #expect(freshEnrollment)
    }

}
