// Requires Session 08 WorkspaceContext from 9da8c1013c56924472624c730baf1d53ef3f6421.
// On the combined candidate set OKIRI_SCHOOL_WORKSPACES in the app and test
// targets' Swift Active Compilation Conditions. App entry supplies authority
// and dismissal callbacks. For Linux use -Xswiftc -DOKIRI_SCHOOL_WORKSPACES.
#if OKIRI_SCHOOL_WORKSPACES
import Foundation
import Observation

/// A route remembered by the owning account. A saved route describes a request,
/// so relaunch still has to resolve a live grant and any protected resource.
nonisolated struct WorkspaceRoute: Codable, Equatable, Sendable {
    let origin: WorkspaceOrigin
    var resourceID: String? = nil
}

nonisolated enum WorkspaceNavigationState: Equatable, Sendable {
    case picker
    case checking
    case unavailable
    case available(WorkspaceRoute, WorkspaceGrant)
}

@MainActor
@Observable
final class WorkspaceNavigation {
    private(set) var state: WorkspaceNavigationState = .picker
    private(set) var request: WorkspaceRequest?
    private var context = WorkspaceContext()
    private var route: WorkspaceRoute?
    private var backRoutes: [WorkspaceRoute] = []
    @ObservationIgnored private var expiry: Task<Void, Never>?

    private let accountID: UUID
    private let resolveGrant: (WorkspaceOrigin) async -> WorkspaceGrant?
    private let authorizeResource: (String, WorkspaceGrant) async -> Bool
    private let dismissOutgoing: () -> Void
    private let clock: () -> Date

    init(
        accountID: UUID,
        resolveGrant: @escaping (WorkspaceOrigin) async -> WorkspaceGrant?,
        authorizeResource: @escaping (String, WorkspaceGrant) async -> Bool,
        dismissOutgoing: @escaping () -> Void,
        clock: @escaping () -> Date = Date.init
    ) {
        self.accountID = accountID
        self.resolveGrant = resolveGrant
        self.authorizeResource = authorizeResource
        self.dismissOutgoing = dismissOutgoing
        self.clock = clock
    }

    /// Filter the current selector grants from the authority for this account.
    func availableOrigins(grants: [WorkspaceGrant]) -> [WorkspaceOrigin] {
        let now = clock()
        var seen: Set<WorkspaceOrigin> = []
        return grants.compactMap { grant in
            guard grant.origin.accountID == accountID else { return nil }
            var validation = WorkspaceContext()
            let checking = validation.begin(grant.origin)
            guard validation.resolve(grant, for: checking, now: now), seen.insert(grant.origin).inserted
            else { return nil }
            return grant.origin
        }
    }

    /// Picker selections, in-app opens and deep links use the same exact-origin check.
    func open(_ destination: WorkspaceRoute) async {
        if case .available(let current, _) = state, current != destination {
            backRoutes.append(current)
        }
        await load(destination)
    }

    func restore(_ destination: WorkspaceRoute?) async {
        backRoutes.removeAll()
        guard let destination else {
            showPicker()
            return
        }
        await load(destination)
    }

    func back() async {
        guard let previous = backRoutes.popLast() else {
            showPicker()
            return
        }
        await load(previous)
    }

    func resume() async {
        guard let route else { return }
        await load(route)
    }

    /// Policy or revocation notifications clear the surface immediately. The same
    /// route is rechecked on resume.
    func invalidate(_ origin: WorkspaceOrigin) {
        guard route?.origin == origin else { return }
        clearSurface(.unavailable)
    }

    /// Async consumers capture the request before loading and use this check
    /// before applying their result, including class cache reads and prefetch.
    func permitsResult(for completed: WorkspaceRequest) -> Bool {
        guard case .available = state else { return false }
        return context.permitsResult(for: completed, now: clock())
    }

    func operationOrigin(for completed: WorkspaceRequest, operationID: UUID) -> WorkspaceActionOrigin? {
        guard case .available = state else { return nil }
        return context.actionOrigin(for: completed, operationID: operationID, now: clock())
    }

    private func load(_ destination: WorkspaceRoute) async {
        guard destination.origin.accountID == accountID else {
            showPicker()
            return
        }
        clearSurface(.checking)
        route = destination
        let loading = context.begin(destination.origin)
        request = loading
        let grant = await resolveGrant(destination.origin)
        guard request == loading else { return }
        guard let grant, context.resolve(grant, for: loading, now: clock()) else {
            state = .unavailable
            return
        }
        if let resourceID = destination.resourceID {
            let allowed = await authorizeResource(resourceID, grant)
            guard request == loading else { return }
            guard allowed, context.permitsResult(for: loading, now: clock()) else {
                context.reset()
                state = .unavailable
                return
            }
        }
        state = .available(destination, grant)
        let delay = grant.expiresAt.timeIntervalSince(clock())
        expiry = Task { [weak self] in
            do {
                try await Task.sleep(for: .seconds(max(0, delay)))
            } catch {
                return
            }
            guard let self, self.request == loading else { return }
            self.invalidate(destination.origin)
        }
    }

    private func showPicker() {
        route = nil
        backRoutes.removeAll()
        clearSurface(.picker)
    }

    private func clearSurface(_ next: WorkspaceNavigationState) {
        expiry?.cancel()
        expiry = nil
        context.reset()
        request = nil
        state = next
        dismissOutgoing()
    }
}
#endif
