//
//  PaywallPolicy.swift
//  Okiri
//
//  What the paywall says and when the open-week messages show (monetization MZ-7, docs/monetization-spec.md §4, §5).
//  Pure: per-moment headlines (English source; the six native languages come with the wave-5 String Catalog, D12),
//  the open-week day-5 and day-7 messages (each exactly once), the plan line Profile shows (the all-open
//  launch build says "Okiri"), the remote-config `paywall` section with its clamps, and arm reading. No StoreKit, no prices: the
//  paywall shows StoreKit's `displayPrice` (MZ-8) and never a hard-coded price.
//

import Foundation

nonisolated enum PaywallPolicy {
    // MARK: Headlines (§5.2 principle 7: a paywall opened from Kiri leads with Kiri)

    static func headline(for moment: PaywallMoment) -> String {
        switch moment {
        case .videoTap: return "Tap any word in any video"
        case .learningCard: return "Lessons made from the words you keep tapping"
        case .kiri: return "Talk with Kiri every day"
        case .scenes: return "Practise real conversations out loud"
        case .reviews: return "Keep the words you've learned"
        case .levelCheck: return "Check your level again whenever you like"
        case .articleReader: return "Make every story yours"
        case .profile, .plusCard: return "Everything Okiri can teach you"
        }
    }

    /// The inline hint on a video surface (P1). Quiet, one line; never covers the player.
    static let videoHint = "Tap-to-learn is part of Okiri Plus"
    /// The free promise every paywall keeps visible (§5.2 principle 6).
    static let freePromise = "The feed, videos and captions stay free forever."
    /// The guest's account prompt for a paid tap (§4.1): an account prompt, not a paywall.
    static let accountPromptLine = "Create your free account to open everything for 7 days."

    // MARK: The plan line (Profile)

    /// The learner's plan in one line, for Profile. The all-open launch build reads "Okiri" (no beta or testing copy: Guideline 2.2).
    static func planLine(_ state: EntitlementState, now: Date, calendar: Calendar = .current) -> (title: String, detail: String) {
        switch state.plan {
        case .beta:
            return ("Okiri", "Everything is open.")
        case .owner:
            return ("Okiri Team", "Everything is open.")
        case .free:
            if state.isGuest { return ("Free", "Create an account to save your progress.") }
            if state.status == .billingRetry { return ("Free", "There's a problem with your payment. Update it to keep Plus.") }
            return ("Free", "The feed, videos and captions stay free forever.")
        case .openWeek:
            if let days = daysLeft(until: state.expiresAt, now: now, calendar: calendar) {
                return ("Open week", days == 1 ? "Everything is open for 1 more day." : "Everything is open for \(days) more days.")
            }
            return ("Open week", "Everything is open this week.")
        case .plus, .max, .family, .lite:
            if state.status == .grace { return (state.plan.displayName, "There's a problem with your payment. Update it to keep Plus.") }
            if state.inIntroOffer, let days = daysLeft(until: state.expiresAt, now: now, calendar: calendar) {
                return (state.plan.displayName, days == 1 ? "Free trial: 1 day left." : "Free trial: \(days) days left.")
            }
            return (state.plan.displayName, "Thank you for learning with Okiri.")
        }
    }

    /// Whole local days from `now` to `end` (rounded up), nil without an end or once it has passed.
    static func daysLeft(until end: Date?, now: Date, calendar: Calendar = .current) -> Int? {
        guard let end, end > now else { return nil }
        let start = calendar.startOfDay(for: now)
        let last = calendar.startOfDay(for: end)
        let days = calendar.dateComponents([.day], from: start, to: last).day ?? 0
        return max(1, days)
    }

    // MARK: Open-week messages (§4.1: day 5 and day 7, each exactly once)

    enum OpenWeekMessage: String, Hashable, Sendable {
        case daysLeft = "day5"
        case recap = "day7"
    }

    /// The message due now, if any, given the ones already shown. Truthful: no countdowns, no "last chance".
    static func openWeekMessage(state: EntitlementState, openWeekStartedAt: Date?, shown: Set<String>, now: Date,
                                calendar: Calendar = .current) -> OpenWeekMessage? {
        guard let started = openWeekStartedAt else { return nil }
        let day = (calendar.dateComponents([.day], from: calendar.startOfDay(for: started),
                                           to: calendar.startOfDay(for: now)).day ?? 0) + 1
        if state.plan == .openWeek, day >= Tuning.paywallOpenWeekReminderDay, !shown.contains(OpenWeekMessage.daysLeft.rawValue),
           !shown.contains(OpenWeekMessage.recap.rawValue) {
            return .daysLeft
        }
        if state.plan == .free, day > config().openWeekDays, !shown.contains(OpenWeekMessage.recap.rawValue) {
            return .recap
        }
        return nil
    }

    static func copy(_ message: OpenWeekMessage, daysLeft: Int?) -> String {
        switch message {
        case .daysLeft:
            let n = max(1, daysLeft ?? 1)
            return n == 1 ? "1 day left of your open week" : "\(n) days left of your open week"
        case .recap:
            return "Your open week is over. The feed, videos and captions stay free."
        }
    }

    // MARK: Remote config (§5.4; FE-19 serves it, MZ-10 wires it)

    struct Config: Equatable, Sendable {
        var version: Int = 0
        var enabled: Bool = Tuning.paywallEnabled
        var allOpen: Bool = Tuning.paywallAllOpen
        var openWeekDays: Int = Tuning.paywallOpenWeekDays
        var storeKitTrialOnAnnual: Bool = Tuning.paywallStoreKitTrialOnAnnual
        var showMax: Bool = Tuning.paywallShowMax
        var showFamily: Bool = Tuning.paywallShowFamily
        var freeLearningCardsPerDay: Int = Tuning.paywallFreeLearningCardsPerDay
        var freeGlossesPerDay: Int = Tuning.paywallFreeGlossesPerDay
        var recapCardOnDay7: Bool = Tuning.paywallRecapCardOnDay7
        var headlineVariant: String = "feature"
    }

    static let headlineVariants: Set<String> = ["feature", "outcome"]

    /// The defaults (no remote config yet).
    static func config() -> Config { Config() }

    /// Reads a `paywall` section: unknown fields ignored, wrong types fall back to the default, numbers clamped.
    static func config(from json: [String: Any]?) -> Config {
        var c = Config()
        guard let json else { return c }
        func int(_ key: String) -> Int? {
            if let n = json[key] as? Int { return n }
            if let d = json[key] as? Double, d.isFinite { return Int(d) }
            return nil
        }
        if let v = int("version") { c.version = v }
        if let b = json["enabled"] as? Bool { c.enabled = b }
        if let b = json["allOpen"] as? Bool { c.allOpen = b }
        if let n = int("openWeekDays") { c.openWeekDays = clamp(n, Tuning.paywallOpenWeekDaysRange) }
        if let b = json["storeKitTrialOnAnnual"] as? Bool { c.storeKitTrialOnAnnual = b }
        if let b = json["showMax"] as? Bool { c.showMax = b }
        if let b = json["showFamily"] as? Bool { c.showFamily = b }
        if let n = int("freeLearningCardsPerDay") { c.freeLearningCardsPerDay = clamp(n, Tuning.paywallFreeLearningCardsRange) }
        if let n = int("freeGlossesPerDay") { c.freeGlossesPerDay = clamp(n, Tuning.paywallFreeGlossesRange) }
        if let b = json["recapCardOnDay7"] as? Bool { c.recapCardOnDay7 = b }
        if let s = json["headlineVariant"] as? String, headlineVariants.contains(s) { c.headlineVariant = s }
        return c
    }

    static func clamp(_ n: Int, _ range: ClosedRange<Int>) -> Int { min(range.upperBound, max(range.lowerBound, n)) }

    // MARK: Arms (§5.4: paywall experiments ride the existing `arms` property)

    /// The arm of a paywall experiment from the event `arms` map ("experiment" → "arm"), nil when not enrolled or
    /// the arm is not one the experiment defines.
    static func arm(_ experiment: String, in arms: [String: String], allowed: Set<String>) -> String? {
        guard let arm = arms[experiment], allowed.contains(arm) else { return nil }
        return arm
    }
}
