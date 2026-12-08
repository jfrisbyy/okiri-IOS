//
//  WelcomeView.swift
//  Okiri
//
//  The sign-in screen, and the sign-in buttons every account ask shares.
//
//  Since redesign pass 2 the app is guest-first: a first launch picks the two
//  languages and opens the feed without an account (`AppEntry`). This full
//  screen is now only for a learner whose ACCOUNT's record is on this device
//  while they are signed out — their session ended on its own and they chose to
//  sign back in — so their progress keeps syncing to the account it belongs to.
//  Guests are asked through `AccountPromptSheet`, which reuses `SignInButtons`.
//

// `Foundation` is named explicitly because `SignInButtons.handleApple` uses
// Foundation members (`String(data:encoding:)`, `PersonNameComponents.formatted()`)
// on types that come from other modules; MEMBER_IMPORT_VISIBILITY does not honour
// re-exports.
import Foundation
import SwiftUI
import AuthenticationServices

struct WelcomeView: View {
    /// The hero mark grows with the learner's text size so the glyph stays
    /// proportionate to the circle behind it.
    @ScaledMetric(relativeTo: .largeTitle) private var markScale: CGFloat = 1
    /// Clamped at `Theme.maxChromeScale` so the mark cannot swallow the screen.
    private var mark: CGFloat { Theme.chromeScale(markScale) }

    private enum Layout {
        static let markSize: CGFloat = 96
        static let textWidth: CGFloat = 320
        static let gutter: CGFloat = 28
        static let bottomInset: CGFloat = 44
    }

    var body: some View {
        ZStack {
            AuraBackground()
            VStack(spacing: 0) {
                Spacer()
                hero
                Spacer()
                SignInButtons()
                footnote
                LegalAgreementFooter()   // AS-3: the same agreement line as the first screen
                    .padding(.top, Space.md)
            }
            .padding(.horizontal, Layout.gutter)
            .padding(.bottom, Layout.bottomInset)
        }
        .signInFailureAlert()
    }

    // MARK: - Pieces

    private var hero: some View {
        VStack(spacing: 18) {
            ZStack {
                Circle().fill(Theme.primaryGradient)
                    .frame(width: Layout.markSize * mark, height: Layout.markSize * mark)
                    .shadow(color: Theme.primary.opacity(0.45), radius: 24, y: 8)
                Image(systemName: "sparkles")
                    .scaledFont(42, weight: .semibold)
                    .foregroundStyle(.white)
            }
            .accessibilityHidden(true)
            VStack(spacing: 10) {
                Text("Okiri")
                    .scaledFont(34, weight: .heavy)
                    .tracking(-0.5)
                    .foregroundStyle(Theme.text)
                Text("Welcome back")
                    .scaledFont(20, weight: .semibold)
                    .foregroundStyle(Theme.text)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: Layout.textWidth)
                Text("Sign back in to keep your progress backed up and in sync. Everything on this device is still here.")
                    .scaledFont(17)
                    .foregroundStyle(Theme.textSecondary)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: Layout.textWidth)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .accessibilityElement(children: .combine)
            .accessibilityAddTraits(.isHeader)
        }
    }

    private var footnote: some View {
        Text("Your progress is saved to your account and synced across your devices.")
            .scaledFont(12)
            .foregroundStyle(Theme.textSecondary)
            .multilineTextAlignment(.center)
            .padding(.top, 18)
            .frame(maxWidth: Layout.textWidth)
    }
}

// MARK: - Sign-in buttons

/// Apple and Google sign-in, shared by the sign-in screen and the account ask.
/// Shows the build's configuration problem instead of buttons that can only fail,
/// and a spinner while a sign-in is in flight. The screen that holds it attaches
/// `.signInFailureAlert()` once.
struct SignInButtons: View {
    @Environment(AuthManager.self) private var auth
    /// Sign-in buttons keep the same height as each other as text grows.
    @ScaledMetric(relativeTo: .body) private var buttonScale: CGFloat = 1
    /// Clamped at `Theme.maxChromeScale`: unclamped, the two sign-in buttons would
    /// take a third of the screen at the largest accessibility text sizes.
    private var buttonHeight: CGFloat { Layout.buttonHeight * Theme.chromeScale(buttonScale) }

    private enum Layout {
        static let buttonHeight: CGFloat = 54
        static let spacing: CGFloat = 14
        static let noticeRadius: CGFloat = 22
    }

    var body: some View {
        content
            .overlay {
                if auth.isSigningIn {
                    ProgressView().controlSize(.large).tint(.white)
                        .accessibilityLabel("Signing in")
                }
            }
    }

    @ViewBuilder
    private var content: some View {
        if let configurationError = auth.configurationError {
            misconfigured(configurationError)
        } else {
            buttons
                .opacity(auth.isSigningIn ? 0.4 : 1)
        }
    }

    /// The build has no Supabase URL / key: say so plainly instead of offering
    /// sign-in buttons that can only fail.
    private func misconfigured(_ message: String) -> some View {
        VStack(spacing: 10) {
            Image(systemName: "exclamationmark.triangle.fill")
                .scaledFont(22, weight: .semibold)
                .foregroundStyle(Theme.warning)
                .accessibilityHidden(true)
            Text(message)
                .scaledFont(16, weight: .semibold)
                .foregroundStyle(Theme.text)
                .multilineTextAlignment(.center)
            // Developer note: the missing values are the Supabase project URL
            // and anon key; the learner-facing copy stays vendor-neutral.
            Text("Sign-in isn't set up in this build. If you're testing, install a release build; if you're developing, add the account service URL and key.")
                .scaledFont(13)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(18)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.noticeRadius, style: .continuous))
        .accessibilityElement(children: .combine)
    }

    private var buttons: some View {
        VStack(spacing: Layout.spacing) {
            SignInWithAppleButton(.continue) { request in
                request.requestedScopes = [.email, .fullName]
            } onCompletion: { result in
                handleApple(result)
            }
            // White on the dark redesign: the black style disappears into the ground.
            .signInWithAppleButtonStyle(.white)
            .frame(height: buttonHeight)
            .clipShape(Capsule())
            .disabled(auth.isSigningIn)

            Button {
                Task { await auth.signInWithGoogle() }
            } label: {
                HStack(spacing: 10) {
                    Image(systemName: "globe")
                        .scaledFont(18, weight: .semibold)
                        .accessibilityHidden(true)
                    Text("Continue with Google")
                        .scaledFont(17, weight: .semibold)
                }
                .frame(maxWidth: .infinity)
                .frame(minHeight: buttonHeight)
                .foregroundStyle(Theme.text)
                .glassSurface(in: Capsule(), interactive: true)
                .contentShape(Capsule())
            }
            .buttonStyle(.plain)
            .disabled(auth.isSigningIn)
        }
    }

    // MARK: - Apple completion

    private func handleApple(_ result: Result<ASAuthorization, Error>) {
        switch result {
        case .failure(let error):
            // Only the learner's own cancel is silent (firstrun-10-7). Any other
            // failure used to do nothing visible either, so the tap looked dead;
            // it now reaches the same alert AuthManager uses.
            if (error as? ASAuthorizationError)?.code == .canceled { return }
            showAppleFailure()
        case .success(let authorization):
            guard
                let credential = authorization.credential as? ASAuthorizationAppleIDCredential,
                let tokenData = credential.identityToken,
                let idToken = String(data: tokenData, encoding: .utf8)
            else { showAppleFailure(); return }
            let fullName = credential.fullName?.formatted()
            Task { await auth.signInWithApple(idToken: idToken, fullName: fullName) }
        }
    }

    /// The "Sign-in failed" alert for an Apple failure that never reached AuthManager.
    private func showAppleFailure() {
        auth.errorMessage = "Sign in with Apple didn't complete. Try again, or continue with Google."
        auth.showError = true
    }
}

// MARK: - Sign-in failure alert

/// The "Sign-in failed" alert, driven by `AuthManager.showError`. Attached once
/// per screen that shows `SignInButtons`.
private struct SignInFailureAlert: ViewModifier {
    @Environment(AuthManager.self) private var auth

    func body(content: Content) -> some View {
        @Bindable var auth = auth
        content
            .alert("Sign-in failed", isPresented: $auth.showError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(auth.errorMessage)
            }
    }
}

extension View {
    /// The sign-in failure alert for a screen holding `SignInButtons`.
    func signInFailureAlert() -> some View {
        modifier(SignInFailureAlert())
    }
}
