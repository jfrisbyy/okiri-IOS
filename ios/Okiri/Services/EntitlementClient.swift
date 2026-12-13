//
//  EntitlementClient.swift
//  Okiri
//
//  The device side of the `entitlements` function (monetization MZ-7, docs/monetization-spec.md §6.1, §7.4).
//  Wave 4 is `get` only: the request, the transport, the observable store that keeps the last row (persisted, so the
//  app knows the plan offline) and the AppStore adapter (`AppStore.entitlement`, which replaces the old
//  "account = free" `feedEntitlement`). `sync` and `startOpenWeek` come with StoreKit in wave 5 (MZ-8).
//

import Foundation
import Observation
import Supabase

// MARK: - Request (pure)

nonisolated struct EntitlementsRequest: Codable, Equatable, Sendable {
    var v: Int = Tuning.entitlementsContractVersion
    var op: String = "get"
}

nonisolated enum EntitlementRequests {
    static func get() -> EntitlementsRequest { EntitlementsRequest() }

    /// The server's answer, stamped with the account it was fetched for. Nil for a version this build does not read.
    static func accept(_ reply: EntitlementServerRow, userId: String, now: Date) -> EntitlementServerRow? {
        guard reply.v == Tuning.entitlementsContractVersion else { return nil }
        var row = reply
        row.userId = userId
        row.fetchedAt = now
        return row
    }

    /// Whether a refresh is due: no row for this account yet, or the last one is older than the minimum interval.
    static func isDue(_ row: EntitlementServerRow?, userId: String, now: Date,
                      minInterval: TimeInterval = Tuning.entitlementsRefreshMinSeconds) -> Bool {
        guard let row, row.userId == userId, let fetched = row.fetchedAt else { return true }
        if let end = row.expiresAt, end <= now { return true }
        return now.timeIntervalSince(fetched) >= minInterval || fetched > now
    }
}

// MARK: - Transport

nonisolated protocol EntitlementsTransport: Sendable {
    /// The server's row, or nil on any failure (signed out, offline, a timeout, an error).
    func get(_ request: EntitlementsRequest) async -> EntitlementServerRow?
}

nonisolated struct SupabaseEntitlementsTransport: EntitlementsTransport {
    var timeoutSeconds: Double = Tuning.entitlementsTimeoutSeconds

    func get(_ request: EntitlementsRequest) async -> EntitlementServerRow? {
        guard let client = await MainActor.run(body: { SupabaseManager.client }) else { return nil }
        return await PoolTimeout.race(seconds: timeoutSeconds, timedOut: nil) {
            do {
                let reply: EntitlementServerRow = try await client.functions.invoke(
                    Tuning.entitlementsFunction, options: FunctionInvokeOptions(body: request))
                return reply
            } catch {
                return nil
            }
        }
    }
}

/// No server (tests, previews).
nonisolated struct OfflineEntitlementsTransport: EntitlementsTransport {
    func get(_ request: EntitlementsRequest) async -> EntitlementServerRow? { nil }
}

// MARK: - Store

/// The last entitlement row the server sent, persisted on the device. Observable: Profile's plan line and every
/// gate update when it changes. One row per device, bound to the account it was fetched for.
@MainActor
@Observable
final class EntitlementStore {
    static let defaultsKey = "ff.entitlement.v1"

    private(set) var row: EntitlementServerRow?

    @ObservationIgnored private let defaults: UserDefaults?
    @ObservationIgnored private let transport: any EntitlementsTransport
    @ObservationIgnored private var activeRefresh: UUID?

    init(defaults: UserDefaults?, transport: any EntitlementsTransport = SupabaseEntitlementsTransport()) {
        self.defaults = defaults
        self.transport = transport
        if let data = defaults?.data(forKey: Self.defaultsKey),
           let decoded = try? JSONDecoder().decode(EntitlementServerRow.self, from: data) {
            row = decoded
        }
    }

    /// Asks the server when a refresh is due (or always with `force`). A failure keeps the last row (offline rule).
    @discardableResult
    func refresh(userId: String?, now: Date = Date(), force: Bool = false) async -> Bool {
        guard let userId, !userId.isEmpty, activeRefresh == nil else { return false }
        guard force || EntitlementRequests.isDue(row, userId: userId, now: now) else { return false }
        // A sign-out can invalidate this request and start the next learner's
        // refresh while the transport is suspended. Only our own reply may land.
        let requestID = UUID()
        activeRefresh = requestID
        defer { if activeRefresh == requestID { activeRefresh = nil } }
        guard let reply = await transport.get(EntitlementRequests.get()),
              activeRefresh == requestID,
              let accepted = EntitlementRequests.accept(reply, userId: userId, now: now) else { return false }
        store(accepted)
        return true
    }

    /// Sign-out, a reset or another learner: the row goes (it is bound to its account anyway).
    func reset() {
        activeRefresh = nil
        row = nil
        defaults?.removeObject(forKey: Self.defaultsKey)
    }

    /// Tests and previews set a row directly.
    func store(_ row: EntitlementServerRow?) {
        self.row = row
        if let row, let data = try? JSONEncoder().encode(row) {
            defaults?.set(data, forKey: Self.defaultsKey)
        } else {
            defaults?.removeObject(forKey: Self.defaultsKey)
        }
    }
}

// MARK: - Store adapter

extension AppStore {
    /// The entitlement store, built on first use in the store's defaults domain.
    var entitlements: EntitlementStore {
        if let handle = entitlementStoreHandle { return handle }
        let made = EntitlementStore(defaults: entitlementDefaults)
        entitlementStoreHandle = made
        return made
    }

    /// MZ-7: the one entitlement the app reads (it replaces the old "account = free" tier). The beta build shows
    /// every signed-in learner as `beta`.
    var entitlement: EntitlementState { entitlement(now: Date()) }

    func entitlement(now: Date) -> EntitlementState {
        EntitlementResolver.resolve(.init(signedInUserId: lastSignedInUserId, server: entitlements.row, now: now))
    }

    /// The gate for a paid tap, with today's free-taste count for the feature.
    func gate(_ feature: PaidFeature, surface: GateSurface, freeTasteUsedToday: Int = 0, now: Date = Date()) -> GateDecision {
        FeatureGate.decide(feature, state: entitlement(now: now),
                           context: GateContext(surface: surface, freeTasteUsedToday: freeTasteUsedToday))
    }

    /// Asks the server for this account's row when due (launch, sign-in, foreground).
    func refreshEntitlement(force: Bool = false, now: Date = Date()) async {
        await entitlements.refresh(userId: lastSignedInUserId, now: now, force: force)
    }
}
