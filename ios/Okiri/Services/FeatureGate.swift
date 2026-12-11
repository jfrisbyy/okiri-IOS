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

// MARK: - Guests and the sign-in call to action (store phase B)

/// What a surface shows for a feature that needs a signed-in session (every AI and translation call goes through a
/// key proxy that checks the session token, so a guest's request is never sent).
nonisolated enum GuestAccess: Equatable, Hashable, Sendable {
    /// Signed in, or the build has no backend at all (the surface keeps its own "unavailable" copy).
    case open
    /// A guest on a card or a screen: say what signing in opens, with a "Sign in" button.
    case signInPrompt
    /// A guest on a video surface: one quiet line, no button and nothing presented (the YouTube rule above).
    case signInHint

    var asksToSignIn: Bool { self != .open }
}

nonisolated extension FeatureGate {
    /// The guest answer for a feature that needs a session. Independent of the paywall switch: this is not a
    /// paywall, it is the reason the request cannot be sent.
    static func guestAccess(isGuest: Bool, surface: GateSurface,
                            backendAvailable: Bool = ProxyClient.isAvailable) -> GuestAccess {
        guard isGuest, backendAvailable else { return .open }
        return surface == .video ? .signInHint : .signInPrompt
    }
}

// MARK: - A guest on a feed card whose action needs a session (11 December 2026)

/// A guest is shown every card kind in For you (owner, 11 December 2026). A card whose own action needs a session
/// (a Talk call, a Text scene's reply, a recording to be heard) keeps its place and its look; tapping the action
/// shows the sign-in call to action (`GuestSignInCard`) instead of running it. Nothing that needs a session is
/// started for a guest: no call, no recording, no reply to the tutor.
nonisolated enum GuestCardGate {
    /// What a feed card's own action needs a session for; nil when the card works without one.
    static func feature(for item: FeedItem) -> PaidFeature? {
        switch item.kind {
        case .talkScene, .textScene: return .kiri
        case .speakPrompt: return .speaking
        case .short, .clip, .news, .quickCheck, .today, .microLesson, .progress: return nil
        }
    }

    /// The feature whose sign-in call to action a tap on the card's action shows; nil when the action runs.
    static func signInFeature(for item: FeedItem, access: GuestAccess) -> PaidFeature? {
        access.asksToSignIn ? feature(for: item) : nil
    }
}

/// The English copy of the sign-in call to action a guest sees in place of a failed AI call. It never says a
/// feature is missing from the build: the feature is there, it needs a free account.
nonisolated enum GuestAccessCopy {
    static let button = "Sign in"
    static let buttonHint = "Opens sign-in. Your progress on this device comes with you."

    static func title(_ feature: PaidFeature) -> String {
        switch feature {
        case .kiri: return "Sign in to talk with Kiri"
        case .scenes: return "Sign in to make new guides"
        case .speaking: return "Sign in for speaking feedback"
        case .tapToLearn: return "Sign in to look up words"
        case .translation: return "Sign in to translate"
        case .personalRewrite: return "Sign in to make it yours"
        case .lessons: return "Sign in for new lessons"
        case .reviews: return "Sign in to review"
        case .repeatLevelCheck: return "Sign in to check your level"
        }
    }

    /// What signing in opens, for a card or a screen (shown above the button).
    static func message(_ feature: PaidFeature) -> String {
        "\(what(feature)) A free account turns this on, and what you've done on this device comes with you."
    }

    /// One line for a video surface or a notice row: no button follows it.
    static func hint(_ feature: PaidFeature) -> String {
        "\(what(feature)) Sign in under Settings in the account menu to turn this on."
    }

    private static func what(_ feature: PaidFeature) -> String {
        switch feature {
        case .kiri: return "Live conversation and hints come from Okiri's AI tutor, which needs an account."
        case .scenes: return "New guides are written for you by Okiri's AI tutor, which needs an account."
        case .speaking: return "Speech recognition and feedback on what you say need an account."
        case .tapToLearn: return "Word meanings are looked up for your account."
        case .translation: return "Translations are made for your account."
        case .personalRewrite: return "Rewrites are made for your account."
        case .lessons: return "New lessons are written for your account."
        case .reviews: return "Your review queue is kept with your account."
        case .repeatLevelCheck: return "Level checks are kept with your account."
        }
    }
}
