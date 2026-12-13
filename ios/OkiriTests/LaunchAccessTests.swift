import Foundation
import Testing
@testable import Okiri

/// Simulate an account switch during the transport's suspension without a
/// timeout, network call or timing assumptions about the task scheduler.
private nonisolated struct SwitchingEntitlements: EntitlementsTransport {
    let reply: @MainActor @Sendable () async -> EntitlementServerRow?

    func get(_ request: EntitlementsRequest) async -> EntitlementServerRow? {
        await reply()
    }
}

@MainActor
struct LaunchAccessTests {
    private let start = EngineFixtures.now

    @Test func dayEightOfflineDoesNotIntroduceAPurchaseOrBlockVideo() {
        let guest = AppStore(persistence: nil)
        let dayEight = start + 7 * EngineFixtures.day
        #expect(guest.entitlement(now: dayEight).isGuest)
        for feature in PaidFeature.allCases {
            for surface in GateSurface.allCases {
                let gate = guest.gate(feature, surface: surface, freeTasteUsedToday: 100, now: dayEight)
                if case .paywall = gate { Issue.record("Guest purchase gate for \(feature) on \(surface)") }
                if surface == .video { #expect(!gate.isModal) }
            }
        }
        #expect(FeatureGate.guestAccess(isGuest: true, surface: .video, backendAvailable: true) == .signInHint)
        #expect(FeatureGate.guestAccess(isGuest: true, surface: .card, backendAvailable: true) == .signInPrompt)
    }

    @Test func newAndReturningLearnersStayOpenAfterAnOfflineRefresh() async {
        let disk = ScratchDefaults()
        let first = AppStore(persistence: disk.defaults)
        first.beginSession(userId: "learner")
        checkOpen(first, at: start)
        // An old account may have a cached open week that has already expired.
        first.entitlements.store(EntitlementServerRow(tier: "paid", plan: "open_week", status: "trial",
            expiresAt: start + 7 * EngineFixtures.day, userId: "learner", fetchedAt: start))
        first.flush()

        let returning = AppStore(persistence: disk.defaults)
        returning.entitlementStoreHandle = EntitlementStore(defaults: disk.defaults, transport: OfflineEntitlementsTransport())
        let dayEight = start + 7 * EngineFixtures.day + 3_600
        checkOpen(returning, at: dayEight)
        await returning.refreshEntitlement(force: true, now: dayEight)
        #expect(returning.entitlements.row?.plan == "open_week")
        checkOpen(returning, at: dayEight)
        returning.clearForSignOut()
        #expect(returning.entitlement(now: dayEight).isGuest)
        #expect(returning.entitlements.row == nil)
        #expect(disk.defaults.data(forKey: EntitlementStore.defaultsKey) == nil)
    }

    private func checkOpen(_ store: AppStore, at now: Date) {
        let state = store.entitlement(now: now)
        #expect(state.plan == .beta && state.opensPaidLayer)
        #expect(PaywallPolicy.planLine(state, now: now).title == "Okiri")
        #expect(PaywallPolicy.openWeekMessage(state: state, openWeekStartedAt: start, shown: [], now: now) == nil)
        for feature in PaidFeature.allCases {
            for surface in GateSurface.allCases {
                #expect(store.gate(feature, surface: surface, freeTasteUsedToday: 100, now: now) == .allow)
            }
        }
    }

    @Test func aLateReplyCannotOverwriteTheNextLearnersRefresh() async {
        let disk = ScratchDefaults()
        let store = AppStore(persistence: disk.defaults)
        store.beginSession(userId: "first")
        let transport = SwitchingEntitlements { [weak store] in
            guard let store else { return nil }
            if store.lastSignedInUserId == "first" {
                store.beginSession(userId: "second")
                await store.refreshEntitlement(force: true)
                return EntitlementServerRow(tier: "paid", plan: "owner", status: "active")
            }
            return EntitlementServerRow(tier: "paid", plan: "beta", status: "active")
        }
        store.entitlementStoreHandle = EntitlementStore(defaults: disk.defaults, transport: transport)
        await store.refreshEntitlement(force: true)
        #expect(store.entitlements.row?.userId == "second")
        let persisted = EntitlementStore(defaults: disk.defaults, transport: OfflineEntitlementsTransport())
        #expect(persisted.row?.userId == "second" && persisted.row?.plan == "beta")
    }
}
