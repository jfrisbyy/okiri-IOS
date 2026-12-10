//
//  AccountPromptSheet.swift
//  Okiri
//
//  The account ask (redesign pass 2, guest-first). A guest uses the app without
//  an account; after about a minute of active scrolling (wave 5, `SignUpPrompt`)
//  the store raises `AppStore.needsAccount` and `RootView` shows this over the app. Profile (and
//  the language screen's "I already have an account") present it as a sheet to
//  sign in on purpose.
//
//  Signing in here starts the account session exactly as before: `ContentView`
//  binds the device to the account, and a first sign-in keeps the guest's
//  on-device record so the reconcile can migrate it up. Nothing the guest did is
//  thrown away by this screen; "Not now" only closes it.
//

import SwiftUI

struct AccountPromptSheet: View {
    @Environment(\.dismiss) private var dismiss
    /// Why it is up: the scrolling ask (wave 5), or a sign-in the learner asked for.
    var ask: OnboardingCopy.AccountAsk = .signIn
    /// Called by "Not now". Nil: the sheet dismisses itself (presented with `.sheet`).
    var onClose: (() -> Void)? = nil

    @ScaledMetric(relativeTo: .largeTitle) private var markScale: CGFloat = 1
    private var mark: CGFloat { Theme.chromeScale(markScale) }

    private enum Layout {
        static let markSize: CGFloat = 64
        static let spacing: CGFloat = 18
        static let padding: CGFloat = 24
    }

    var body: some View {
        // Its natural height when that fits (the card over the app sizes to it),
        // scrolling at large text sizes.
        ViewThatFits(in: .vertical) {
            content
            ScrollView { content }
        }
        .signInFailureAlert()
    }

    private var content: some View {
        VStack(spacing: Layout.spacing) {
            header
            SignInButtons()
                .padding(.top, 4)
            Text(OnboardingCopy.accountGuestNote)
                .scaledFont(13)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            Button(OnboardingCopy.accountNotNow) { close() }
                .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
                .accessibilityHint("Closes this and keeps your progress on this device")
            LegalAgreementFooter()   // the 18+ statement and agreement line at every account ask
        }
        .padding(Layout.padding)
    }

    private var header: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle().fill(Theme.primaryGradient)
                    .frame(width: Layout.markSize * mark, height: Layout.markSize * mark)
                Image(systemName: ask == .progress ? "sparkles" : "person.crop.circle.fill")
                    .scaledFont(26, weight: .semibold)
                    .foregroundStyle(.white)
            }
            .accessibilityHidden(true)
            Text(OnboardingCopy.accountTitle(ask))
                .scaledFont(26, weight: .bold)
                .tracking(-0.3)
                .foregroundStyle(Theme.text)
                .multilineTextAlignment(.center)
                .accessibilityAddTraits(.isHeader)
            Text(OnboardingCopy.accountMessage(ask))
                .scaledFont(15)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func close() {
        if let onClose { onClose() } else { dismiss() }
    }
}

// MARK: - The sign-in call to action for guests (store phase B)

/// What a guest sees where an AI or translation call cannot be sent (Talk, Speak, guides, word lookups): what
/// signing in opens and a "Sign in" button that presents `AccountPromptSheet`. On a video surface it is one quiet
/// line with no button, and nothing is presented (`FeatureGate.guestAccess`, the YouTube rule).
struct GuestSignInCard: View {
    let feature: PaidFeature
    var surface: GateSurface = .screen
    /// Absent in a view tree that was given no auth manager: the card then shows the line without a button.
    @Environment(AuthManager.self) private var auth: AuthManager?
    @State private var showSignIn = false

    private var offersButton: Bool { surface != .video && auth != nil }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: "person.crop.circle.badge.plus")
                    .font(.subheadline.weight(.bold)).foregroundStyle(Theme.primary)
                    .accessibilityHidden(true)
                Text(GuestAccessCopy.title(feature)).font(.subheadline.weight(.bold)).foregroundStyle(Theme.text)
            }
            Text(offersButton ? GuestAccessCopy.message(feature) : GuestAccessCopy.hint(feature))
                .font(.footnote).foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
            if offersButton {
                Button(GuestAccessCopy.button) {
                    Haptics.tap()
                    showSignIn = true
                }
                .buttonStyle(GlassCapsuleButtonStyle())
                .accessibilityHint(GuestAccessCopy.buttonHint)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Theme.primaryLight)
        .clipShape(.rect(cornerRadius: Radius.card))
        .overlay(RoundedRectangle(cornerRadius: Radius.card).stroke(Theme.primary.opacity(0.25), lineWidth: 1))
        .sheet(isPresented: $showSignIn) {
            if let auth {
                AccountPromptSheet(ask: .signIn)
                    .environment(auth)
                    .presentationDragIndicator(.visible)
            }
        }
    }
}

extension AppStore {
    /// The guest answer for a feature that needs a session, on this surface (`FeatureGate.guestAccess`).
    func guestAccess(on surface: GateSurface = .screen) -> GuestAccess {
        FeatureGate.guestAccess(isGuest: isGuest, surface: surface)
    }
}
