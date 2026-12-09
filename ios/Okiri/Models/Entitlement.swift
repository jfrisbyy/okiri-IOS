//
//  Entitlement.swift
//  Okiri
//
//  What the learner may use, on the device (monetization MZ-7, docs/monetization-spec.md §6.1, §9.1). The server
//  is authoritative (`user_entitlements`, derived by `recompute_user_entitlement`, migration 0022); the device reads
//  it through the `entitlements` function and uses it for display and gating only. One subscription covers every
//  target language: nothing here is keyed by language. View-free and Foundation-only.
//

import Foundation

/// The plans (§3.1, §7.2). Raw values are the server's.
nonisolated enum EntitlementPlan: String, Codable, CaseIterable, Hashable, Sendable {
    case free
    case openWeek = "open_week"
    case plus, max, family, lite, beta, owner

    /// The derivation's ranking (owner > beta > max > family > plus > lite > open_week > free), mirrored from
    /// MONETIZATION_CONFIG.planRank.
    var rank: Int {
        switch self {
        case .owner: return 7
        case .beta: return 6
        case .max: return 5
        case .family: return 4
        case .plus: return 3
        case .lite: return 2
        case .openWeek: return 1
        case .free: return 0
        }
    }

    /// Every plan but free opens the paid layer (within its allowances).
    var opensPaidLayer: Bool { self != .free }

    /// The plan's name as the learner sees it.
    var displayName: String {
        switch self {
        case .free: return "Free"
        case .openWeek: return "Open week"
        case .plus: return "Okiri Plus"
        case .max: return "Okiri Max"
        case .family: return "Okiri Family"
        case .lite: return "Okiri Plus Lite"
        case .beta: return "Okiri"   // the all-open launch plan; no "beta" copy in the store build (Guideline 2.2)
        case .owner: return "Okiri Team"
        }
    }

    /// A plan name the server sends that this build does not know reads as free (never grant on a surprise).
    init(serverValue: String?) {
        self = serverValue.flatMap(EntitlementPlan.init(rawValue:)) ?? .free
    }
}

/// The derived row's status (§7.2). Raw values are the server's.
nonisolated enum EntitlementStatus: String, Codable, CaseIterable, Hashable, Sendable {
    case none, active, trial, grace
    case billingRetry = "billing_retry"
    case expired, revoked

    init(serverValue: String?) {
        self = serverValue.flatMap(EntitlementStatus.init(rawValue:)) ?? .none
    }
}

/// Where the resolved state came from.
nonisolated enum EntitlementOrigin: String, Codable, Hashable, Sendable {
    /// Nobody is signed in (a guest).
    case guest
    /// The server's derived row.
    case server
    /// StoreKit's verified local transaction (MZ-8, wave 5).
    case storeKit
    /// The beta build's all-open switch (`Tuning.paywallAllOpen`).
    case betaBuild
    /// Nothing grants access.
    case none
}

/// The paid features (§1's table). Free features (the feed, YouTube captions, typed search, placement, the first
/// level check per band, saved clips, follows, profile) are not listed: nothing gates them.
nonisolated enum PaidFeature: String, CaseIterable, Hashable, Sendable {
    /// Tap-to-learn glosses beyond the free taste.
    case tapToLearn
    /// Translations of lines and articles.
    case translation
    /// Per-learner rewrites ("Make it yours").
    case personalRewrite
    /// Lessons, micro lessons and packs beyond the free taste of learning cards.
    case lessons
    /// Kiri (chat, notifications, memory).
    case kiri
    /// Talk and Text scenes.
    case scenes
    /// The review queue.
    case reviews
    /// The speaking engine (journal, Talk, pronunciation).
    case speaking
    /// A repeat level check in the same band.
    case repeatLevelCheck

    /// Whether the free taste covers some uses a day (D4): learning cards and on-device glosses.
    var hasFreeTaste: Bool { self == .tapToLearn || self == .lessons }
}

/// Daily allowances shown to the learner (§3.3). Display only until MZ-6 enforces them on the server. Never
/// "unlimited": a nil value means "cached, no cap" for glosses and learning cards only.
nonisolated struct EntitlementAllowances: Codable, Equatable, Hashable, Sendable {
    var rewrites: Double = 0
    var voiceMinutes: Double = 0
    var premiumVoiceMinutes: Double = 0
    var journals: Double = 0
    var pronunciation: Double = 0
    var webSearches: Double = 0
    var sceneTurns: Double = 0

    static let none = EntitlementAllowances()

    private enum CodingKeys: String, CodingKey {
        case rewrites, voiceMinutes, premiumVoiceMinutes, journals, pronunciation, webSearches, sceneTurns
    }

    init(rewrites: Double = 0, voiceMinutes: Double = 0, premiumVoiceMinutes: Double = 0, journals: Double = 0,
         pronunciation: Double = 0, webSearches: Double = 0, sceneTurns: Double = 0) {
        self.rewrites = rewrites
        self.voiceMinutes = voiceMinutes
        self.premiumVoiceMinutes = premiumVoiceMinutes
        self.journals = journals
        self.pronunciation = pronunciation
        self.webSearches = webSearches
        self.sceneTurns = sceneTurns
    }

    /// Tolerant: a missing or non-numeric field is 0, an unknown one is ignored.
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        func n(_ key: CodingKeys) -> Double { max(0, (try? c.decodeIfPresent(Double.self, forKey: key)) ?? 0) }
        rewrites = n(.rewrites)
        voiceMinutes = n(.voiceMinutes)
        premiumVoiceMinutes = n(.premiumVoiceMinutes)
        journals = n(.journals)
        pronunciation = n(.pronunciation)
        webSearches = n(.webSearches)
        sceneTurns = n(.sceneTurns)
    }

    /// The Plus allowances (§3.3), which the beta build shows when the server has not answered yet.
    static let plus = EntitlementAllowances(rewrites: 10, voiceMinutes: 4, journals: 0.6, pronunciation: 20,
                                            webSearches: 3, sceneTurns: 20)
}

/// The `entitlements` function's answer (§7.4), kept on the device for offline use. `userId` binds it to the
/// account it was fetched for: a row never carries over to another account on the same phone.
nonisolated struct EntitlementServerRow: Codable, Equatable, Sendable {
    var v: Int
    var tier: String
    var plan: String
    var status: String
    var expiresAt: Date?
    var willRenew: Bool?
    var inIntroOffer: Bool
    var storefront: String?
    var allowances: EntitlementAllowances
    /// Set by the device: the account this row belongs to, and when it was fetched.
    var userId: String?
    var fetchedAt: Date?

    init(v: Int = Tuning.entitlementsContractVersion, tier: String, plan: String, status: String, expiresAt: Date? = nil,
         willRenew: Bool? = nil, inIntroOffer: Bool = false, storefront: String? = nil,
         allowances: EntitlementAllowances = .none, userId: String? = nil, fetchedAt: Date? = nil) {
        self.v = v
        self.tier = tier
        self.plan = plan
        self.status = status
        self.expiresAt = expiresAt
        self.willRenew = willRenew
        self.inIntroOffer = inIntroOffer
        self.storefront = storefront
        self.allowances = allowances
        self.userId = userId
        self.fetchedAt = fetchedAt
    }

    private enum CodingKeys: String, CodingKey {
        case v, tier, plan, status, expiresAt, willRenew, inIntroOffer, storefront, allowances, userId, fetchedAt
    }

    /// Tolerant decoding: dates as ISO 8601 strings (with or without fractional seconds) or as the device's own
    /// encoding; a missing field takes the safe default (free, no access).
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        v = (try? c.decodeIfPresent(Int.self, forKey: .v)) ?? 0
        tier = (try? c.decodeIfPresent(String.self, forKey: .tier)) ?? "free"
        plan = (try? c.decodeIfPresent(String.self, forKey: .plan)) ?? "free"
        status = (try? c.decodeIfPresent(String.self, forKey: .status)) ?? "none"
        expiresAt = Self.date(c, .expiresAt)
        willRenew = try? c.decodeIfPresent(Bool.self, forKey: .willRenew)
        inIntroOffer = (try? c.decodeIfPresent(Bool.self, forKey: .inIntroOffer)) ?? false
        storefront = try? c.decodeIfPresent(String.self, forKey: .storefront)
        allowances = (try? c.decodeIfPresent(EntitlementAllowances.self, forKey: .allowances)) ?? .none
        userId = try? c.decodeIfPresent(String.self, forKey: .userId)
        fetchedAt = Self.date(c, .fetchedAt)
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(v, forKey: .v)
        try c.encode(tier, forKey: .tier)
        try c.encode(plan, forKey: .plan)
        try c.encode(status, forKey: .status)
        try c.encodeIfPresent(expiresAt.map(Self.iso), forKey: .expiresAt)
        try c.encodeIfPresent(willRenew, forKey: .willRenew)
        try c.encode(inIntroOffer, forKey: .inIntroOffer)
        try c.encodeIfPresent(storefront, forKey: .storefront)
        try c.encode(allowances, forKey: .allowances)
        try c.encodeIfPresent(userId, forKey: .userId)
        try c.encodeIfPresent(fetchedAt.map(Self.iso), forKey: .fetchedAt)
    }

    static func iso(_ date: Date) -> String {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return f.string(from: date)
    }

    static func parseDate(_ text: String) -> Date? {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        if let d = f.date(from: text) { return d }
        f.formatOptions = [.withInternetDateTime]
        return f.date(from: text)
    }

    private static func date(_ c: KeyedDecodingContainer<CodingKeys>, _ key: CodingKeys) -> Date? {
        if let text = try? c.decodeIfPresent(String.self, forKey: key) { return parseDate(text) }
        return nil
    }
}

/// A StoreKit-verified entitlement (MZ-8, wave 5, fills it from `Transaction.currentEntitlements`). Only verified
/// transactions are ever turned into one.
nonisolated struct StoreKitEntitlement: Equatable, Sendable {
    var plan: EntitlementPlan
    var expiresAt: Date?
    var isRevoked: Bool
    var inIntroOffer: Bool
}

/// The one entitlement the app reads (`AppStore.entitlement`).
nonisolated struct EntitlementState: Equatable, Sendable {
    var plan: EntitlementPlan
    /// The tier a feed or rewrite request claims (the server only ever lowers it).
    var tier: PoolFeedEntitlement
    var status: EntitlementStatus
    var expiresAt: Date?
    var willRenew: Bool?
    var inIntroOffer: Bool
    var origin: EntitlementOrigin
    var allowances: EntitlementAllowances

    /// The paid layer is open (within the plan's allowances).
    var opensPaidLayer: Bool { tier == .paid && plan.opensPaidLayer }
    var isGuest: Bool { tier == .guest }
    /// A payment problem the learner can fix (§8): the paywall's "Update payment" variant.
    var hasPaymentProblem: Bool { status == .billingRetry || status == .grace }

    static let guest = EntitlementState(plan: .free, tier: .guest, status: .none, expiresAt: nil, willRenew: nil,
                                        inIntroOffer: false, origin: .guest, allowances: .none)
    static func free(status: EntitlementStatus = .none) -> EntitlementState {
        EntitlementState(plan: .free, tier: .free, status: status, expiresAt: nil, willRenew: nil, inIntroOffer: false,
                         origin: .none, allowances: .none)
    }
}
