//
//  AppEntryTests.swift
//  OkiriTests
//
//  Redesign pass 2, guest-first onboarding: what the app's root shows. A first
//  launch asks for the two languages and opens the app as a guest; the account
//  gate never blocks a guest; once signed in, the existing account handling
//  (switch, recovery, launch gate) runs first, then the placement choice.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct AppEntryTests {
    private func signedIn(_ uid: String = "user-1", gate: LaunchGate = .ready) -> AppEntryState {
        AppEntryState(signedInUserId: uid, launchGate: gate, isGuest: false, hasChosenLanguages: true)
    }

    // MARK: Guests

    @Test func aFirstLaunchAsksForTheLanguagesThenOpensTheAppAsAGuest() {
        var state = AppEntryState()
        #expect(AppEntry.route(for: state) == .chooseLanguages)
        #expect(AppEntry.languagePickOffersSignIn(state))
        state.hasChosenLanguages = true
        #expect(AppEntry.route(for: state) == .app, "no account gate in front of a guest")
    }

    @Test func nothingIsDecidedWhileTheSavedSessionRestores() {
        let state = AppEntryState(isRestoringSession: true, signedInUserId: "user-1", isGuest: false)
        #expect(AppEntry.route(for: state) == .launching)
        #expect(AppEntry.route(for: AppEntryState(isRestoringSession: true)) == .launching)
    }

    @Test func aGuestIsNeverOfferedThePlacementChoice() {
        // The store never raises it for a guest; even if it did, a guest sees the app.
        let state = AppEntryState(hasChosenLanguages: true, needsPlacementChoice: true)
        #expect(AppEntry.route(for: state) == .app)
    }

    @Test func aGuestWithAnUnreadableRecordIsAskedBeforeAnythingElse() {
        let state = AppEntryState(hasLoadError: true, hasChosenLanguages: false)
        #expect(AppEntry.route(for: state) == .guestRecovery)
    }

    // MARK: Signed out with an account on the device

    @Test func aSessionThatEndedOnItsOwnAsksToSignBackIn() {
        var state = AppEntryState(sessionEnded: true, isGuest: false, hasChosenLanguages: true)
        #expect(AppEntry.route(for: state) == .sessionEnded)
        state.sessionEnded = false
        #expect(AppEntry.route(for: state) == .signIn, "that learner is not turned into a guest")
    }

    // MARK: Signed in

    @Test func theAccountSwitchQuestionComesFirst() {
        var state = signedIn(gate: .loading)
        state.pendingAccountSwitchUserId = "user-1"
        state.hasLoadError = true
        #expect(AppEntry.route(for: state) == .accountSwitch)
        state.pendingAccountSwitchUserId = "someone-else"
        #expect(AppEntry.route(for: state) == .localDataRecovery)
    }

    @Test func theLaunchGateHoldsTheAppUntilTheAccountIsRead() {
        for gate in [LaunchGate.loading, .stillSyncing, .accountUnreachable] {
            var state = signedIn(gate: gate)
            state.needsPlacementChoice = true
            #expect(AppEntry.route(for: state) == .launchGate(gate))
        }
        #expect(AppEntry.route(for: signedIn()) == .app)
    }

    @Test func aSignedInLearnerWithoutLanguagesChoosesThemFirst() {
        var state = signedIn()
        state.hasChosenLanguages = false
        state.needsPlacementChoice = true
        #expect(AppEntry.route(for: state) == .chooseLanguages)
        #expect(!AppEntry.languagePickOffersSignIn(state), "already signed in")
    }

    @Test func thePlacementChoiceFollowsTheAccount() {
        var state = signedIn()
        state.needsPlacementChoice = true
        #expect(AppEntry.route(for: state) == .placementChoice)
        state.needsPlacementChoice = false
        #expect(AppEntry.route(for: state) == .app, "placed: straight to the app")
    }

    @Test func thePlacementChoiceWaitsForTheReconcileButStaysOnceShown() {
        var state = signedIn()
        state.needsPlacementChoice = true
        state.isReconciling = true
        #expect(AppEntry.route(for: state) == .app, "a placement on another device may still arrive")
        state.placementChoiceShownForUserId = "user-1"
        #expect(AppEntry.route(for: state) == .placementChoice, "not pulled away mid-choice")
        state.placementChoiceShownForUserId = "someone-else"
        #expect(AppEntry.route(for: state) == .app, "the latch belongs to one account")
        state.placementChoiceShownForUserId = "user-1"
        state.needsPlacementChoice = false
        #expect(AppEntry.route(for: state) == .app, "a reconciled record that placed ends it")
    }

    // MARK: With the store

    @Test func theStoresGuestFlowReachesTheAppAndThePlacementChoice() {
        let store = EngineFixtures.store()
        func state(user: String?) -> AppEntryState {
            AppEntryState(signedInUserId: user, hasLoadError: store.loadError != nil, isGuest: store.isGuest,
                          hasChosenLanguages: store.hasChosenLanguages,
                          needsPlacementChoice: store.needsPlacementChoice)
        }
        #expect(AppEntry.route(for: state(user: nil)) == .chooseLanguages)
        #expect(!store.chooseLanguages(native: .english, target: .spanish), "coming soon is never stored")
        #expect(AppEntry.route(for: state(user: nil)) == .chooseLanguages)
        #expect(store.chooseLanguages(native: .english, target: .french))
        #expect(AppEntry.route(for: state(user: nil)) == .app)

        store.beginSession(userId: "user-1")
        #expect(AppEntry.route(for: state(user: "user-1")) == .placementChoice)
        store.placeAsDeclaredBeginner(now: EngineFixtures.now)
        #expect(AppEntry.route(for: state(user: "user-1")) == .app)

        store.clearForSignOut()
        #expect(AppEntry.route(for: state(user: nil)) == .app, "a sign-out keeps the languages: a guest again")
    }

    // MARK: Copy

    @Test func theAccountAskExplainsWhyItIsUp() {
        #expect(OnboardingCopy.accountTitle(.progress) != OnboardingCopy.accountTitle(.signIn))
        #expect(OnboardingCopy.accountTitle(.progress) == "Create an account to save your progress")
        #expect(!OnboardingCopy.accountNotNow.isEmpty)
    }
}
