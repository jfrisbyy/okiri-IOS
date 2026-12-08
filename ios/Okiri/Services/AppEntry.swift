//
//  AppEntry.swift
//  Okiri
//
//  What the app's root shows (redesign pass 2: guest-first onboarding). Decided
//  here, view-free, so the Linux harness tests it; `ContentView` only gathers the
//  inputs and renders the route.
//
//  The order of the rules is the product:
//  - A first launch asks for the two languages, then opens the app as a GUEST on
//    this device. Nothing waits on an account.
//  - A guest is asked for an account after about a minute of active scrolling
//    (wave 5, `SignUpPrompt`; `AppStore.needsAccount`, shown over the app), never
//    on a save, or signs in from Profile. Everything done before is migrated into
//    the account (`GuestMigration`).
//  - Once signed in, the account is reconciled with the device exactly as before
//    (account switch, unreadable local data, the launch gate). A learner who has
//    not placed is then offered "Take a placement test" or "Let Okiri figure it
//    out" — never while the reconcile is still reading, so a learner who placed
//    on another device is not asked again, and, once on screen, not pulled away by
//    a reconcile that starts underneath it.
//  - A learner with an account on this device whose session ended on its own is
//    NOT a guest: their record is kept and they are asked to sign back in.
//

import Foundation

/// The screen the app's root shows.
nonisolated enum AppEntryRoute: Equatable, Sendable {
    /// The saved session is still restoring at launch.
    case launching
    /// The session ended on its own (expired or revoked): "Sign back in".
    case sessionEnded
    /// Signed out while the device holds an account's record (not a guest): the
    /// sign-in screen, as before pass 2.
    case signIn
    /// First launch: the learner's language, then the language to learn.
    case chooseLanguages
    /// A guest's on-device record could not be read.
    case guestRecovery
    /// A different account signed in over progress that never reached the
    /// previous one (store-10-2).
    case accountSwitch
    /// A signed-in learner's on-device record could not be read (store-1-6).
    case localDataRecovery
    /// The signed-in launch gate is still waiting, or could not read the account
    /// (UX-09, store-11-5). Never `.ready`.
    case launchGate(LaunchGate)
    /// Signed in and not placed yet: the two placement choices.
    case placementChoice
    /// The app: the feed and everything behind it, as a guest or signed in.
    case app
}

/// Everything the root decision reads, gathered by `ContentView`.
nonisolated struct AppEntryState: Equatable, Sendable {
    /// The saved session is still being restored (`AuthManager.isLoading`).
    var isRestoringSession: Bool = false
    /// The signed-in account, nil when signed out.
    var signedInUserId: String? = nil
    /// The session ended on its own and the learner has not dismissed the notice.
    var sessionEnded: Bool = false
    /// The account whose sign-in is held behind the account-switch question.
    var pendingAccountSwitchUserId: String? = nil
    /// The on-device record could not be read (`AppStore.loadError`).
    var hasLoadError: Bool = false
    /// `CloudSync.launchGate(for:)` for the signed-in account; ignored when signed out.
    var launchGate: LaunchGate = .ready
    /// No account on this device (`AppStore.isGuest`).
    var isGuest: Bool = true
    /// Onboarding has the two languages (`AppStore.hasChosenLanguages`).
    var hasChosenLanguages: Bool = false
    /// Signed in and not placed (`AppStore.needsPlacementChoice`).
    var needsPlacementChoice: Bool = false
    /// An account reconcile is in flight (`CloudSync.isReconciling`).
    var isReconciling: Bool = false
    /// The account the placement choice was already put on screen for, if any.
    var placementChoiceShownForUserId: String? = nil
}

nonisolated enum AppEntry {
    /// The root screen for `state`.
    static func route(for state: AppEntryState) -> AppEntryRoute {
        if state.isRestoringSession { return .launching }
        if let uid = state.signedInUserId {
            return signedInRoute(userId: uid, state: state)
        }
        if state.sessionEnded { return .sessionEnded }
        // Signed out with an account's record on the device: that learner signs
        // back in; they are never silently turned into a guest.
        if !state.isGuest { return .signIn }
        if state.hasLoadError { return .guestRecovery }
        if !state.hasChosenLanguages { return .chooseLanguages }
        return .app
    }

    private static func signedInRoute(userId uid: String, state: AppEntryState) -> AppEntryRoute {
        // Asked before anything else: whose record this device holds decides what
        // every later screen reads (store-10-2).
        if state.pendingAccountSwitchUserId == uid { return .accountSwitch }
        if state.hasLoadError { return .localDataRecovery }
        if state.launchGate != .ready { return .launchGate(state.launchGate) }
        if !state.hasChosenLanguages { return .chooseLanguages }
        if showsPlacementChoice(userId: uid, state: state) { return .placementChoice }
        return .app
    }

    /// The placement choice waits for the reconcile (a placement on another device
    /// ends it), but once on screen for this account it stays put until the
    /// learner chooses or a reconciled record that already placed ends it.
    private static func showsPlacementChoice(userId uid: String, state: AppEntryState) -> Bool {
        guard state.needsPlacementChoice else { return false }
        return state.placementChoiceShownForUserId == uid || !state.isReconciling
    }

    /// Whether the language screen offers "I already have an account": only to a
    /// learner who is not signed in.
    static func languagePickOffersSignIn(_ state: AppEntryState) -> Bool {
        state.signedInUserId == nil
    }
}

// MARK: - Copy

/// The English UI copy of the guest-first onboarding screens. No French here:
/// language names come from `AppLanguage`.
nonisolated enum OnboardingCopy {
    /// Why the account sheet is up.
    nonisolated enum AccountAsk: Equatable, Sendable {
        /// Wave 5: a guest scrolled for about a minute (`SignUpPrompt`) and `AppStore.needsAccount` went up.
        case progress
        /// The learner asked to sign in (Profile, the language screen).
        case signIn
    }

    static func accountTitle(_ ask: AccountAsk) -> String {
        switch ask {
        case .progress: return "Create an account to save your progress"
        case .signIn: return "Sign in to Okiri"
        }
    }

    static func accountMessage(_ ask: AccountAsk) -> String {
        switch ask {
        case .progress:
            return "It's free. Your words, saved clips and progress are backed up and follow you to any device. Everything you've done so far comes with you."
        case .signIn:
            return "Back up your progress and pick up on any device. What you've done on this device comes with you."
        }
    }

    /// The sheet's way out without an account.
    static let accountNotNow = "Not now"
    /// The guest keeps going without an account; said under the buttons.
    static let accountGuestNote = "You can keep learning without an account. Your progress stays on this device until you sign in."

    static let nativeTitle = "What's your language?"
    static let nativeSubtitle = "Okiri explains everything in it."
    static let targetTitle = "What do you want to learn?"
    static let targetSubtitle = "More languages are on the way."
    static let haveAccount = "I already have an account"

    static let placementTitle = "How should we find your level?"
    static let placementSubtitle = "Pick one. You can retake the level check any time from your profile."
    static let placementTestTitle = "Take a placement test"
    static let placementTestDetail = "A few quick questions that adapt to you, so you start at the right level."
    static let figureItOutTitle = "Let Okiri figure it out"
    static let figureItOutDetail = "Start from the first words. Your level adapts as you watch, answer and practise."

    static let guestRecoveryTitle = "We couldn't read the progress saved on this device"
    static let guestRecoveryMessage = "Carry on with the part that could be read, or sign in if this device's progress was backed up to an account. The unreadable copy is kept on this device."
}
