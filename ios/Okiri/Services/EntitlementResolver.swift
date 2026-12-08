//
//  EntitlementResolver.swift
//  Okiri
//
//  Merges what the device knows into the one `EntitlementState` the app reads (monetization MZ-7,
//  docs/monetization-spec.md §6.2 "Device entitlement", §8). Pure.
//
//  Rules:
//  - Nobody signed in → guest (the free experience; paid taps ask for an account, never a paywall).
//  - A server row is used only for the account it was fetched for, and only while its access end (plus the
//    clock-skew tolerance, §8) is ahead.
//  - A server status of `revoked` wins over StoreKit (a refund ends access at once, §11).
//  - Otherwise the higher plan of the server row and StoreKit's verified transaction wins for display.
//  - The beta build (`Tuning.paywallAllOpen`, D6) shows every signed-in learner at least `beta`; an owner row stays
//    owner. The server grants the matching `beta` row on its own `get`, so the device's claim and the server's
//    verified tier agree.
//  - Offline, the last stored row is used (it was persisted with its expiry).
//

import Foundation

nonisolated enum EntitlementResolver {
    struct Inputs: Sendable {
        var signedInUserId: String?
        var server: EntitlementServerRow?
        var storeKit: StoreKitEntitlement? = nil
        var allOpen: Bool = Tuning.paywallAllOpen
        var now: Date
        var clockSkew: TimeInterval = Tuning.entitlementClockSkewSeconds
    }

    static func resolve(_ inputs: Inputs) -> EntitlementState {
        guard let userId = inputs.signedInUserId, !userId.isEmpty else { return .guest }

        // The server row, only for this account.
        let row = inputs.server.flatMap { $0.userId == userId ? $0 : nil }
        if let row, EntitlementStatus(serverValue: row.status) == .revoked {
            // A refund or revocation wins over StoreKit's local state; the beta build still opens (the beta grant is
            // separate from the store), but never above what the server says for a revoked owner.
            return inputs.allOpen ? betaState(allowances: row.allowances) : .free(status: .revoked)
        }

        var best: EntitlementState? = row.flatMap { serverState($0, now: inputs.now, skew: inputs.clockSkew) }
        if let kit = inputs.storeKit, let kitState = storeKitState(kit, now: inputs.now, skew: inputs.clockSkew) {
            if best == nil || kitState.plan.rank > best!.plan.rank { best = kitState }
        }
        if inputs.allOpen, (best?.plan.rank ?? 0) < EntitlementPlan.beta.rank {
            best = betaState(allowances: best?.allowances ?? row?.allowances ?? .plus)
        }
        if let best { return best }
        return .free(status: row.map { EntitlementStatus(serverValue: $0.status) } ?? .none)
    }

    /// The server row as a state, nil when it grants nothing now.
    static func serverState(_ row: EntitlementServerRow, now: Date, skew: TimeInterval) -> EntitlementState? {
        let plan = EntitlementPlan(serverValue: row.plan)
        guard row.tier == "paid", plan.opensPaidLayer else { return nil }
        if let end = row.expiresAt, end.addingTimeInterval(skew) <= now { return nil }
        return EntitlementState(plan: plan, tier: .paid, status: EntitlementStatus(serverValue: row.status),
                                expiresAt: row.expiresAt, willRenew: row.willRenew, inIntroOffer: row.inIntroOffer,
                                origin: .server, allowances: row.allowances)
    }

    static func storeKitState(_ kit: StoreKitEntitlement, now: Date, skew: TimeInterval) -> EntitlementState? {
        guard !kit.isRevoked, kit.plan.opensPaidLayer else { return nil }
        if let end = kit.expiresAt, end.addingTimeInterval(skew) <= now { return nil }
        return EntitlementState(plan: kit.plan, tier: .paid, status: kit.inIntroOffer ? .trial : .active,
                                expiresAt: kit.expiresAt, willRenew: nil, inIntroOffer: kit.inIntroOffer,
                                origin: .storeKit, allowances: .plus)
    }

    static func betaState(allowances: EntitlementAllowances) -> EntitlementState {
        EntitlementState(plan: .beta, tier: .paid, status: .active, expiresAt: nil, willRenew: nil, inIntroOffer: false,
                         origin: .betaBuild, allowances: allowances == .none ? .plus : allowances)
    }
}
