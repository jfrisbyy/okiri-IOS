//
//  RootView.swift
//  Okiri
//
//  The app once onboarding is behind the learner (redesign pass 2): the
//  feed-first home (`AppHomeView`) — For you, with Learn and Profile behind its
//  two top buttons. There is no tab bar.
//
//  What comes BEFORE it (the languages, the account session, the placement
//  choice) is decided by `AppEntry` and rendered by `ContentView`; RootView is
//  the same for a guest and a signed-in learner. On top of it:
//  - the account ask, after about a minute of a guest's active scrolling (wave 5,
//    `SignUpPrompt`; `AppStore.needsAccount`). It is drawn over the app rather than presented
//    as a sheet, because the save that raises it usually happens inside a sheet
//    or a lesson cover of its own: it waits underneath that presentation and is
//    there when the learner comes back, instead of colliding with it;
//  - the activity preferences, asked once when Reading opens
//    (`AppStore.shouldAskPreferences`, UX-06) — never during the Foundation and
//    never on top of a lesson or a presentation of Home's own.
//

import Foundation
import SwiftUI

struct RootView: View {
    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var showPreferences = false

    var body: some View {
        AppHomeView()
            .overlay { accountAsk }
            .animation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.9), reduceMotion: reduceMotion),
                       value: store.needsAccount)
            .fullScreenCover(isPresented: $showPreferences) {
                PreferencesView(isOnboarding: true)
                    .environment(store)
                    .interactiveDismissDisabled()
            }
            // The store holds the ask while a lesson or any of Home's own sheets and
            // covers is up (`AppStore.shouldAskPreferences`); once it turns true the
            // cover still waits out the closing presentation's animation, and checks
            // again, so it never collides with one (UX-06).
            .task(id: store.shouldAskPreferences) {
                guard store.shouldAskPreferences, !showPreferences else { return }
                try? await Task.sleep(for: .seconds(Tuning.preferencesPresentDelay))
                guard !Task.isCancelled, store.shouldAskPreferences else { return }
                showPreferences = true
            }
    }

    @ViewBuilder
    private var accountAsk: some View {
        if store.needsAccount {
            AccountAskOverlay { store.acknowledgeAccountPrompt() }
                .transition(.opacity)
        }
    }
}

/// The account ask ("Create an account to save your progress"), drawn over the app: a dimmed ground and the
/// account card at the bottom. Tapping the ground is "Not now". Signing in
/// replaces the whole app with the account session (`ContentView`), and
/// `AppStore.beginSession` clears the ask.
private struct AccountAskOverlay: View {
    let onClose: () -> Void

    private enum Layout {
        static let panelRadius: CGFloat = 32
        static let scrim: Double = 0.6
        static let maxWidth: CGFloat = 520
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.black.opacity(Layout.scrim)
                .ignoresSafeArea()
                .contentShape(Rectangle())
                .onTapGesture { onClose() }
                .accessibilityHidden(true)
            AccountPromptSheet(ask: .progress, onClose: onClose)
                .frame(maxWidth: Layout.maxWidth)
                .background(
                    RoundedRectangle(cornerRadius: Layout.panelRadius, style: .continuous)
                        .fill(Theme.backgroundSecondary.opacity(0.7))
                )
                .glassSurface(in: RoundedRectangle(cornerRadius: Layout.panelRadius, style: .continuous))
                .padding(.horizontal, Space.md)
                .padding(.bottom, Space.md)
                .accessibilityAddTraits(.isModal)
        }
    }
}
