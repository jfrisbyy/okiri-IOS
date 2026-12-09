//
//  EntitlementResolverTests.swift
//  OkiriTests
//
//  MZ-7: the device's entitlement (docs/monetization-spec.md §6.2, §8, §13.2). The resolver's merge rules, the
//  shared derivation fixture (the same `entitlements/cases_v1.json` the backend derives from: every plan the server
//  can derive reads back on the device with the same access), the wire's tolerant decoding, the `entitlements` get
//  client and the AppStore adapter (`AppStore.entitlement`, the feed's claimed tier), from French and "xx".
//

import Foundation
import Testing
@testable import Okiri

private struct FixedEntitlementsTransport: EntitlementsTransport {
    let reply: EntitlementServerRow?
    func get(_ request: EntitlementsRequest) async -> EntitlementServerRow? { reply }
}

@MainActor
struct EntitlementResolverTests {
    private let now = Date(timeIntervalSince1970: 1_800_000_000)

    private func row(_ plan: String, tier: String = "paid", status: String = "active", expires: Date? = nil,
                     user: String = "u1") -> EntitlementServerRow {
        EntitlementServerRow(tier: tier, plan: plan, status: status, expiresAt: expires, allowances: .plus, userId: user,
                             fetchedAt: now)
    }

    private func resolve(_ server: EntitlementServerRow?, user: String? = "u1", kit: StoreKitEntitlement? = nil,
                         allOpen: Bool = false, at: Date? = nil) -> EntitlementState {
        EntitlementResolver.resolve(.init(signedInUserId: user, server: server, storeKit: kit, allOpen: allOpen, now: at ?? now))
    }

    // MARK: The shared fixture

    private struct Fixture: Decodable {
        struct Expect: Decodable { let tier: String; let plan: String; let status: String; let expires_at: String? }
        struct Case: Decodable { let name: String; let expect: Expect }
        let v: Int
        let now: String
        let cases: [Case]
    }

    @Test func everyPlanTheServerDerivesReadsBackWithTheSameAccess() throws {
        let fixture = try FeedContractFixtures.decode(Fixture.self, "entitlements/cases_v1.json")
        #expect(fixture.v == 1 && fixture.cases.count >= 15)
        let at = try #require(EntitlementServerRow.parseDate(fixture.now))
        for c in fixture.cases {
            let plan = EntitlementPlan(rawValue: c.expect.plan)
            #expect(plan != nil, "the device knows every server plan: \(c.name)")
            #expect(EntitlementStatus(rawValue: c.expect.status) != nil, "and every status: \(c.name)")
            let server = EntitlementServerRow(tier: c.expect.tier, plan: c.expect.plan, status: c.expect.status,
                                              expiresAt: c.expect.expires_at.flatMap(EntitlementServerRow.parseDate),
                                              userId: "u1")
            let state = resolve(server, at: at)
            #expect((state.tier == .paid) == (c.expect.tier == "paid"), "\(c.name)")
            #expect(state.plan.rawValue == (c.expect.tier == "paid" ? c.expect.plan : "free"), "\(c.name)")
            #expect(state.opensPaidLayer == (c.expect.tier == "paid"), "\(c.name)")
        }
    }

    @Test func theRankingMirrorsTheServer() {
        let order: [EntitlementPlan] = [.owner, .beta, .max, .family, .plus, .lite, .openWeek, .free]
        for (a, b) in zip(order, order.dropFirst()) { #expect(a.rank > b.rank) }
        #expect(EntitlementPlan.allCases.count == order.count)
    }

    // MARK: Merge rules

    @Test func aGuestIsAGuestEvenInTheBetaBuild() {
        #expect(resolve(row("plus"), user: nil, allOpen: true) == .guest)
        #expect(resolve(nil, user: "", allOpen: true).isGuest)
    }

    @Test func theBetaBuildShowsEverySignedInLearnerAsBeta() {
        let state = resolve(nil, allOpen: true)
        #expect(state.plan == .beta && state.tier == .paid && state.origin == .betaBuild && state.opensPaidLayer)
        #expect(state.allowances == .plus, "the beta runs under Plus allowances, never 'unlimited'")
        #expect(PaywallPolicy.planLine(state, now: now).title == "Okiri Beta")
        #expect(Tuning.paywallAllOpen, "the beta build is all open (D6)")
        #expect(resolve(row("free", tier: "free"), allOpen: true).plan == .beta)
        #expect(resolve(row("plus"), allOpen: true).plan == .beta, "beta ranks above plus")
        #expect(resolve(row("owner"), allOpen: true).plan == .owner, "an owner stays owner")
    }

    @Test func aRowIsOnlyEverItsOwnAccounts() {
        #expect(resolve(row("plus", user: "someone-else")).plan == .free)
        #expect(resolve(row("plus")).plan == .plus)
    }

    @Test func aRevocationWinsOverStoreKit() {
        let kit = StoreKitEntitlement(plan: .max, expiresAt: now.addingTimeInterval(86_400), isRevoked: false, inIntroOffer: false)
        let state = resolve(row("free", tier: "free", status: "revoked"), kit: kit)
        #expect(state.plan == .free && state.status == .revoked && !state.opensPaidLayer)
    }

    @Test func theHigherOfServerAndStoreKitWinsForDisplay() {
        let kit = StoreKitEntitlement(plan: .max, expiresAt: now.addingTimeInterval(86_400), isRevoked: false, inIntroOffer: false)
        #expect(resolve(row("plus"), kit: kit).plan == .max)
        #expect(resolve(row("plus"), kit: kit).origin == .storeKit)
        let revokedKit = StoreKitEntitlement(plan: .max, expiresAt: nil, isRevoked: true, inIntroOffer: false)
        #expect(resolve(row("plus"), kit: revokedKit).plan == .plus, "only verified, unrevoked transactions count")
        let trial = StoreKitEntitlement(plan: .plus, expiresAt: now.addingTimeInterval(86_400), isRevoked: false, inIntroOffer: true)
        #expect(resolve(nil, kit: trial).status == .trial)
    }

    @Test func expiryHasTenMinutesOfSkewAndNoMore() {
        #expect(resolve(row("open_week", status: "trial", expires: now.addingTimeInterval(-5 * 60))).plan == .openWeek)
        #expect(resolve(row("open_week", status: "trial", expires: now.addingTimeInterval(-11 * 60))).plan == .free)
        #expect(Tuning.entitlementClockSkewSeconds == 600)
    }

    @Test func gracePeriodAndBillingRetryReadAsThePaymentProblem() {
        let grace = resolve(row("plus", status: "grace", expires: now.addingTimeInterval(86_400)))
        #expect(grace.opensPaidLayer && grace.hasPaymentProblem)
        let retry = resolve(row("free", tier: "free", status: "billing_retry"))
        #expect(!retry.opensPaidLayer && retry.hasPaymentProblem)
    }

    // MARK: Wire

    @Test func theWireDecodesTolerantlyAndUnknownPlansGrantNothing() throws {
        let json = """
        {"v":1,"tier":"paid","plan":"platinum","status":"active","expiresAt":"2027-01-06T10:00:00.123Z",
         "willRenew":true,"inIntroOffer":false,"storefront":"FRA","allowances":{"rewrites":10,"voiceMinutes":"x","extra":3}}
        """
        let decoded = try JSONDecoder().decode(EntitlementServerRow.self, from: Data(json.utf8))
        #expect(decoded.expiresAt != nil && decoded.allowances.rewrites == 10 && decoded.allowances.voiceMinutes == 0)
        var bound = decoded
        bound.userId = "u1"
        #expect(resolve(bound).plan == .free, "a plan this build does not know never grants")
        let roundTrip = try JSONDecoder().decode(EntitlementServerRow.self, from: JSONEncoder().encode(bound))
        #expect(roundTrip == bound)
        let empty = try JSONDecoder().decode(EntitlementServerRow.self, from: Data("{}".utf8))
        #expect(empty.tier == "free" && empty.plan == "free" && empty.v == 0)
        #expect(EntitlementServerRow.parseDate("2027-01-06T10:00:00Z") != nil)
    }

    @Test func theGetRequestAndTheVersionRule() throws {
        let body = try #require(try JSONSerialization.jsonObject(with: JSONEncoder().encode(EntitlementRequests.get())) as? [String: Any])
        #expect(body["v"] as? Int == Tuning.entitlementsContractVersion && body["op"] as? String == "get")
        #expect(Tuning.entitlementsFunction == "entitlements")
        var reply = row("beta")
        reply.v = 99
        #expect(EntitlementRequests.accept(reply, userId: "u1", now: now) == nil)
        reply.v = 1
        let accepted = try #require(EntitlementRequests.accept(reply, userId: "u2", now: now))
        #expect(accepted.userId == "u2" && accepted.fetchedAt == now)
        #expect(EntitlementRequests.isDue(nil, userId: "u1", now: now))
        #expect(!EntitlementRequests.isDue(accepted, userId: "u2", now: now.addingTimeInterval(60)))
        #expect(EntitlementRequests.isDue(accepted, userId: "u2", now: now.addingTimeInterval(Tuning.entitlementsRefreshMinSeconds)))
        #expect(EntitlementRequests.isDue(accepted, userId: "u1", now: now), "another account always asks")
    }

    // MARK: Store adapter (French and "xx": one subscription covers every language)

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theStoreReadsTheServerRowAndTheFeedClaimsIt(_ language: TargetLanguageConfig) async throws {
        let scratch = ScratchDefaults()
        scratch.defaults.set(try JSONEncoder().encode(LearnerLanguages(active: language.code)), forKey: AppStore.learnerLanguagesKey)
        let store = AppStore(persistence: scratch.defaults, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        #expect(store.entitlement.isGuest && store.feedEntitlement == .guest, "a guest claims guest")

        store.beginSession(userId: "u1")
        let reply = EntitlementServerRow(tier: "paid", plan: "beta", status: "active", allowances: .plus)
        store.entitlementStoreHandle = EntitlementStore(defaults: scratch.defaults, transport: FixedEntitlementsTransport(reply: reply))
        await store.refreshEntitlement(now: now)
        #expect(store.entitlements.row?.userId == "u1")
        #expect(store.entitlement.plan == .beta && store.feedEntitlement == .paid)
        #expect(store.gate(.kiri, surface: .screen).allows)

        // Persisted: a fresh store on the same defaults reads it back (offline).
        let reloaded = EntitlementStore(defaults: scratch.defaults, transport: OfflineEntitlementsTransport())
        #expect(reloaded.row == store.entitlements.row)
        // A failed refresh keeps the last row.
        store.entitlementStoreHandle = reloaded
        await store.refreshEntitlement(force: true, now: now)
        #expect(store.entitlements.row?.plan == "beta")
        #expect(store.currentTargetLanguage.code == language.code)
    }

    @Test func anotherAccountNeverInheritsTheRow() async {
        let scratch = ScratchDefaults()
        let store = AppStore(persistence: scratch.defaults)
        store.beginSession(userId: "u1")
        let entitlements = EntitlementStore(defaults: scratch.defaults, transport: OfflineEntitlementsTransport())
        entitlements.store(row("max"))
        store.entitlementStoreHandle = entitlements
        #expect(store.entitlement(now: now).plan == (Tuning.paywallAllOpen ? .beta : .max))
        store.beginSession(userId: "u2")
        let other = EntitlementResolver.resolve(.init(signedInUserId: "u2", server: entitlements.row, allOpen: false, now: now))
        #expect(other.plan == .free, "u1's row is not u2's")
        entitlements.reset()
        #expect(entitlements.row == nil && scratch.defaults.data(forKey: EntitlementStore.defaultsKey) == nil)
    }
}
