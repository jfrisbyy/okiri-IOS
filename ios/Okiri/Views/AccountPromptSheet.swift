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
