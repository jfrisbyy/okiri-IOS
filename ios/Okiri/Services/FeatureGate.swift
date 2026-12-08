//
//  FeatureGate.swift
//  Okiri
//
//  The one gate every paid entry point asks (monetization MZ-7, docs/monetization-spec.md §5.1, §9.1). Pure.
//
//  `decide(feature, state, context)` answers:
//    .allow                     the plan opens it (or nothing gates it);
//    .allowWithin(remaining:)   the free taste still covers it today (D4: 2 learning cards, 5 on-device glosses);
//    .hintOnVideo               a quiet inline hint on a video surface (P1); never a modal;
//    .accountPrompt             a guest: "Create your free account…" (an account prompt, not a paywall);
//    .paywall(moment, variant)  the paywall for that moment (the "Update payment" variant on a payment problem).
//
//  THE YOUTUBE RULE (AC1): on a video surface the answer is never `.paywall` and never `.accountPrompt` — nothing is
//  presented over or before a video and playback is never blocked (YouTube III.F.3 / III.G; owner direction,
//  7 December 2026). FeatureGateTests proves it over every combination.
//
//  The free-taste counters are cosmetic: nothing they unlock costs money on the server (§9.1). The server enforces.
//

import Foundation

/// Where the paid tap happened.
nonisolated enum GateSurface: String, CaseIterable, Hashable, Sendable {
    /// A video card in the feed or the watch view (P1). Never a modal.
    case video
    /// A learning card in the feed (P2, P9).
    case card
    /// A full screen: Kiri, a scene, reviews, a level check, the reader, Profile.
    case screen
}

/// The paywall moments (§5.1). P1 is never a paywall (it is the inline hint plus a queued Plus card).
nonisolated enum PaywallMoment: String, CaseIterable, Hashable, Sendable {
    case videoTap = "P1"
    case learningCard = "P2"
    case kiri = "P3"
    case scenes = "P4"
    case reviews = "P5"
    case levelCheck = "P6"
    case articleReader = "P7"
    case profile = "P8"
    case plusCard = "P9"
}

nonisolated enum PaywallVariant: String, Hashable, Sendable {
    case subscribe
    /// Billing retry or grace (§8): the main button is "Update payment", not "Subscribe".
    case updatePayment
}

nonisolated enum GateDecision: Equatable, Hashable, Sendable {
    case allow
    case allowWithin(remaining: Int)
    case hintOnVideo
    case accountPrompt
    case paywall(PaywallMoment, PaywallVariant)

    /// Whether the learner may go ahead now.
    var allows: Bool {
        switch self {
        case .allow, .allowWithin: return true
        default: return false
        }
    }

    /// Whether this decision would present anything modal (a sheet or a screen).
    var isModal: Bool {
        switch self {
        case .accountPrompt, .paywall: return true
        default: return false
        }
    }
}

nonisolated struct GateContext: Equatable, Sendable {
    var surface: GateSurface
    /// Free-taste uses already spent today for this feature (learning cards or glosses), on the learner's local day.
    var freeTasteUsedToday: Int = 0
    /// The paywall master switch (`paywall.enabled`); off = every paid tap is allowed (a kill switch for the paywall UI,
    /// the server still enforces).
    var paywallEnabled: Bool = Tuning.paywallEnabled
    var freeLearningCardsPerDay: Int = Tuning.paywallFreeLearningCardsPerDay
    var freeGlossesPerDay: Int = Tuning.paywallFreeGlossesPerDay
}

nonisolated enum FeatureGate {
    static func decide(_ feature: PaidFeature, state: EntitlementState, context: GateContext) -> GateDecision {
        if state.opensPaidLayer { return .allow }
        if !context.paywallEnabled { return .allow }

        // The free taste (D4), for guests and free learners alike.
        if let cap = freeTaste(feature, context: context) {
            let remaining = max(0, cap - max(0, context.freeTasteUsedToday))
            if remaining > 0 { return .allowWithin(remaining: remaining) }
        }

        // The YouTube rule: a video surface only ever gets the quiet inline hint.
        if context.surface == .video { return .hintOnVideo }

        if state.isGuest { return .accountPrompt }
        let variant: PaywallVariant = state.hasPaymentProblem ? .updatePayment : .subscribe
        return .paywall(moment(for: feature, surface: context.surface), variant)
    }

    /// The day's free-taste cap for a feature, nil when it has none.
    static func freeTaste(_ feature: PaidFeature, context: GateContext) -> Int? {
        switch feature {
        case .tapToLearn: return max(0, context.freeGlossesPerDay)
        case .lessons: return max(0, context.freeLearningCardsPerDay)
        default: return nil
        }
    }

    /// The paywall moment a feature's tap opens (§5.1).
    static func moment(for feature: PaidFeature, surface: GateSurface) -> PaywallMoment {
        switch feature {
        case .tapToLearn, .translation:
            switch surface {
            case .video: return .videoTap          // never presented: the video surface gets the inline hint
            case .card: return .learningCard
            case .screen: return .articleReader
            }
        case .lessons: return .learningCard
        case .kiri: return .kiri
        case .scenes, .speaking: return .scenes
        case .reviews: return .reviews
        case .repeatLevelCheck: return .levelCheck
        case .personalRewrite: return .articleReader
        }
    }
}
