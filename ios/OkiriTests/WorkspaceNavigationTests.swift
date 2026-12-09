#if OKIRI_SCHOOL_WORKSPACES
import Foundation
import Testing
@testable import Okiri

@MainActor
struct WorkspaceNavigationTests {
    @Test func delayedFirstClassOpenCannotReplaceLaterVisit() async throws {
        let now = Date(timeIntervalSince1970: 1_000)
        let actor = UUID()
        let personal = WorkspaceOrigin(accountID: actor, workspace: .personal, language: "fr")
        let a = WorkspaceOrigin(accountID: actor, workspace: .classroom(UUID()), language: "fr")
        let b = WorkspaceOrigin(accountID: actor, workspace: .classroom(UUID()), language: "fr")
        let authority = NavigationAuthority(now: now)
        authority.grants = [personal: authority.grant(personal), a: authority.grant(a), b: authority.grant(b)]
        var dismissals = 0
        let navigation = WorkspaceNavigation(
            accountID: actor,
            resolveGrant: { authority.grants[$0] },
            authorizeResource: authority.check,
            dismissOutgoing: { dismissals += 1 },
            clock: { now }
        )

        let home = WorkspaceRoute(origin: personal)
        let classA = WorkspaceRoute(origin: a)
        let classB = WorkspaceRoute(origin: b)
        await navigation.open(home)
        let pending = Task { await navigation.open(WorkspaceRoute(origin: a, resourceID: "delayed")) }
        for await _ in authority.delayedCheck { break }
        let delayed = try #require(authority.waiting)
        let firstA = try #require(navigation.request)
        #expect(navigation.state == .checking)
        await navigation.open(classB)
        let visitB = try #require(navigation.request)
        #expect(navigation.state == .available(authority.route(for: authority.grant(b)), authority.grant(b)))

        authority.grants[a] = authority.grant(a, revision: "2")
        await navigation.open(classA)
        let secondA = try #require(navigation.request)
        delayed.resume(returning: true)
        await pending.value
        #expect(navigation.state == .available(authority.route(for: authority.grant(a, revision: "2")), authority.grant(a, revision: "2")))
        #expect(!navigation.permitsResult(for: firstA))
        #expect(!navigation.permitsResult(for: visitB))
        #expect(navigation.permitsResult(for: secondA))
        #expect(dismissals == 4)

        await navigation.back()
        #expect(navigation.state == .available(authority.route(for: authority.grant(b)), authority.grant(b)))
    }

    @Test func blockedResourceAndRevokedRouteStayUnavailableAfterRelaunch() async throws {
        let now = Date(timeIntervalSince1970: 1_000)
        let actor = UUID()
        let a = WorkspaceOrigin(accountID: actor, workspace: .classroom(UUID()), language: "fr")
        let b = WorkspaceOrigin(accountID: actor, workspace: .classroom(UUID()), language: "fr")
        let authority = NavigationAuthority(now: now)
        authority.grants = [a: authority.grant(a), b: authority.grant(b)]
        let navigation = makeNavigation(actor, authority)

        await navigation.open(WorkspaceRoute(origin: a, resourceID: "denied"))
        #expect(navigation.state == .unavailable)
        let denied = try #require(navigation.request)
        #expect(!navigation.permitsResult(for: denied))

        await navigation.open(WorkspaceRoute(origin: a, resourceID: "assignment"))
        guard case .available(let saved, _) = navigation.state else {
            Issue.record("Expected an admitted classroom route")
            return
        }
        let originalRequest = try #require(navigation.request)
        let operationID = UUID()
        let action = try #require(navigation.operationOrigin(for: originalRequest, operationID: operationID))
        let originalGrant = try #require(authority.grants[a]?.grantID)

        await navigation.open(WorkspaceRoute(origin: b))
        authority.grants.removeValue(forKey: a)
        await navigation.resume()
        #expect(navigation.state == .available(authority.route(for: authority.grant(b)), authority.grant(b)))

        let relaunched = makeNavigation(actor, authority)
        let restored = try JSONDecoder().decode(WorkspaceRoute.self, from: JSONEncoder().encode(saved))
        await relaunched.restore(restored)
        #expect(relaunched.state == .unavailable)
        #expect(action == WorkspaceActionOrigin(origin: a, operationID: operationID, role: .student, grantID: originalGrant))
        #expect(!navigation.permitsResult(for: originalRequest))

        let reissued = authority.grant(a, grantID: UUID(), revision: "2")
        authority.grants[a] = reissued
        await relaunched.resume()
        #expect(relaunched.state == .unavailable)
        await navigation.back()
        #expect(navigation.state == .unavailable)

        let alternate = authority.grant(a, role: .coTeacher, grantID: originalGrant, revision: "3")
        authority.grants[a] = alternate
        await relaunched.resume()
        #expect(relaunched.state == .unavailable)
        await relaunched.open(restored)
        #expect(relaunched.state == .unavailable)

        authority.grants[a] = reissued
        await relaunched.open(WorkspaceRoute(origin: a))
        #expect(relaunched.state == .available(authority.route(for: reissued), reissued))
        #expect(action.grantID != reissued.grantID)
    }

    @Test func teenSelectorAndRestoreUseClassPolicy() async {
        let now = Date(timeIntervalSince1970: 1_000)
        let actor = UUID()
        let personal = WorkspaceOrigin(accountID: actor, workspace: .personal, language: "fr")
        let classroom = WorkspaceOrigin(accountID: actor, workspace: .classroom(UUID()), language: "fr")
        let foreign = WorkspaceOrigin(accountID: UUID(), workspace: .personal, language: "fr")
        let authority = NavigationAuthority(now: now)
        let teen = authority.grant(classroom, ageTier: .teen)
        let denied = authority.grant(personal, ageTier: .teen)
        authority.grants = [classroom: teen, personal: denied]
        let navigation = makeNavigation(actor, authority)

        #expect(navigation.availableOrigins(grants: [teen, denied, authority.grant(foreign), teen]) == [classroom])
        await navigation.open(WorkspaceRoute(origin: classroom))
        #expect(navigation.state == .available(authority.route(for: teen), teen))
        await navigation.open(WorkspaceRoute(origin: personal))
        #expect(navigation.state == .unavailable)
        await navigation.back()
        #expect(navigation.state == .available(authority.route(for: teen), teen))
    }

    @Test func legacyProtectedRouteDecodesButCannotAcquireClassroomAuthority() async throws {
        let actor = UUID()
        let a = WorkspaceOrigin(accountID: actor, workspace: .classroom(UUID()), language: "fr")
        let authority = NavigationAuthority(now: Date(timeIntervalSince1970: 1_000))
        authority.grants[a] = authority.grant(a)
        let navigation = makeNavigation(actor, authority)

        struct Legacy: Encodable {
            let origin: WorkspaceOrigin
            let resourceID: String
        }
        let data = try JSONEncoder().encode(Legacy(origin: a, resourceID: "assignment"))
        let legacy = try JSONDecoder().decode(WorkspaceRoute.self, from: data)
        #expect(legacy.authority == nil)
        await navigation.restore(legacy)
        #expect(navigation.state == .unavailable)
        #expect(navigation.request == nil)
        await navigation.resume()
        #expect(navigation.state == .unavailable)
    }

    private func makeNavigation(_ actor: UUID, _ authority: NavigationAuthority) -> WorkspaceNavigation {
        WorkspaceNavigation(
            accountID: actor,
            resolveGrant: { authority.grants[$0] },
            authorizeResource: authority.check,
            dismissOutgoing: {},
            clock: { authority.now }
        )
    }
}

@MainActor
private final class NavigationAuthority {
    let now: Date
    var grants: [WorkspaceOrigin: WorkspaceGrant] = [:]
    private(set) var waiting: CheckedContinuation<Bool, Never>?
    let delayedCheck: AsyncStream<Void>
    private let delayedCheckSignal: AsyncStream<Void>.Continuation

    init(now: Date) {
        self.now = now
        (delayedCheck, delayedCheckSignal) = AsyncStream<Void>.makeStream()
    }

    func grant(
        _ origin: WorkspaceOrigin,
        ageTier: WorkspaceGrant.AgeTier = .adult,
        role: WorkspaceGrant.Role = .student,
        grantID: UUID? = nil,
        revision: String = "1"
    ) -> WorkspaceGrant {
        let effectiveGrantID: UUID?
        switch origin.workspace {
        case .personal:
            effectiveGrantID = nil
        case .classroom(let fixtureClassID):
            effectiveGrantID = grantID ?? fixtureClassID
        }
        return WorkspaceGrant(
            origin: origin,
            ageTier: ageTier,
            role: origin.workspace == .personal ? .learner : role,
            grantID: effectiveGrantID,
            policyRevision: revision,
            expiresAt: now.addingTimeInterval(60)
        )
    }

    func route(for grant: WorkspaceGrant) -> WorkspaceRoute {
        WorkspaceRoute(
            origin: grant.origin,
            authority: grant.grantID.map { WorkspaceRoute.Authority(role: grant.role, grantID: $0) }
        )
    }

    func check(_ resource: String, grant: WorkspaceGrant) async -> Bool {
        if resource == "delayed" {
            return await withCheckedContinuation {
                waiting = $0
                delayedCheckSignal.yield(())
            }
        }
        return resource != "denied"
    }
}
#endif
