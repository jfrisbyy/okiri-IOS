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
}
