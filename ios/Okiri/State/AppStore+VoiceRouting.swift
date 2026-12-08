//
//  AppStore+VoiceRouting.swift
//  Okiri
//
//  Wave 5, task #41: the learner context the voice router reads at speak time (the active target language's speech
//  locale, signed in or not, the plan's paid layer and premium voice). The app's store binds itself once at launch;
//  the player (`NaturalVoice`, not view code) asks `VoiceRoutingState.current` when a line is spoken, so a language
//  switch or a plan change applies to the very next tap with no syncing. View-free.
//

import Foundation

extension AppStore {
    /// The router's view of this learner now.
    var voiceRoutingContext: VoiceRoutingContext {
        let language = currentTargetLanguage
        let state = entitlement
        return VoiceRoutingContext(
            ttsLocale: language.ttsLocale,
            languageCode: language.code,
            access: VoiceAccess(signedIn: !state.isGuest,
                                paidLayer: state.opensPaidLayer,
                                premiumVoice: state.opensPaidLayer && state.allowances.premiumVoiceMinutes > 0,
                                kidSafe: false))   // Okiri Kids / teen mode set this when they ship
    }
}

/// Where the player reads the learner context from. `bind` is called by the app's store; with nothing bound (tests,
/// previews, extensions) the context is the default language for a guest: device voices and stored lines only.
@MainActor
enum VoiceRoutingState {
    private static weak var store: AppStore?

    static func bind(_ store: AppStore) { self.store = store }

    static var current: VoiceRoutingContext { store?.voiceRoutingContext ?? .fallback }
}
