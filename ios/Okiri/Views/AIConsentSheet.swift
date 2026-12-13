//
//  AIConsentSheet.swift
//  Okiri
//
//  The one-time third-party AI disclosure and consent (App Store 5.1.2(i); docs/app-store-submission-kit.md
//  §4.6, package AS-2). `AIConsentPresenter` shows it over whatever is on screen while `AIConsentCenter.isAsking`
//  is true (`ContentView` watches the flag):
//  the first time a Kiri, scene, translator or speaking action would send the learner's words, before
//  anything is sent. "Allow AI processing" records the consent (`PrivacyStore`) and the action can be
//  tried again; "Not now" sends nothing. The copy is `AIConsentCopy` (view-free).
//

import Foundation
import SwiftUI
import UIKit

struct AIConsentSheet: View {
    @Environment(\.openURL) private var openURL
    var center: AIConsentCenter = .shared
    @State private var pendingApproval: UUID?
    @State private var accountUnavailable = false

    @ScaledMetric(relativeTo: .largeTitle) private var markScale: CGFloat = 1
    private var mark: CGFloat { Theme.chromeScale(markScale) }

    private enum Layout {
        static let markSize: CGFloat = 64
        static let spacing: CGFloat = 18
        static let padding: CGFloat = 24
    }

    var body: some View {
        ViewThatFits(in: .vertical) {
            content
            ScrollView { content }
        }
        .background(AuraBackground())
        .interactiveDismissDisabled()
    }

    private var content: some View {
        VStack(spacing: Layout.spacing) {
            ZStack {
                Circle().fill(Theme.primaryGradient)
                    .frame(width: Layout.markSize * mark, height: Layout.markSize * mark)
                Image(systemName: "sparkles")
                    .scaledFont(26, weight: .semibold)
                    .foregroundStyle(.white)
            }
            .accessibilityHidden(true)
            Text(AIConsentCopy.title)
                .scaledFont(24, weight: .bold)
                .tracking(-0.3)
                .foregroundStyle(Theme.text)
                .multilineTextAlignment(.center)
                .accessibilityAddTraits(.isHeader)
            Text(AIConsentCopy.body)
                .scaledFont(15)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
            Text(AIConsentCopy.journalProcessing)
                .scaledFont(15)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
            Text(AIConsentCopy.journalStorage + " " + AIConsentCopy.choice)
                .scaledFont(15)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
            if let privacy = LegalLinks.link(.privacy) {
                Button(AIConsentCopy.learnMore) {
                    Haptics.select()
                    openURL(privacy.url)
                }
                .scaledFont(14, weight: .semibold)
                .foregroundStyle(Theme.primaryText)
                .minimumHitTarget()
                .accessibilityHint("Opens the Privacy Policy in Safari")
            }
            if accountUnavailable {
                Text("We couldn’t verify the same account. Check your connection and sign-in, then try again.")
                    .scaledFont(15)
                    .foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Button(AIConsentCopy.allow) {
                let approval = UUID()
                pendingApproval = approval
                Task {
                    let token = await SupabaseManager.accessToken()
                    guard pendingApproval == approval else { return }
                    pendingApproval = nil
                    let current = token.flatMap { AIConsentPolicy.userId(fromAccessToken: $0, requireAccount: true) }
                    if center.allow(currentAccountID: current) {
                        Haptics.success()
                    } else {
                        accountUnavailable = true
                    }
                }
            }
            .buttonStyle(.okiriPrimary)
            .disabled(pendingApproval != nil)
            .accessibilityHint("Allows processing for this account. Retry your action to continue.")
            Button(AIConsentCopy.notNow) {
                pendingApproval = nil
                Haptics.select()
                center.notNow()
            }
            .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
            .accessibilityHint("Nothing is sent. You'll be asked again next time.")
        }
        .padding(Layout.padding)
    }
}

/// Presents the consent sheet over the top-most screen. The Kiri, scene, translator and speaking surfaces are
/// often full-screen covers several levels deep; a `.sheet` on the app's root cannot present above them, so the
/// sheet is presented from the top-most view controller instead.
@MainActor
enum AIConsentPresenter {
    private final class Host: UIHostingController<AIConsentSheet> {}

    static func present() {
        guard let top = topViewController(), !(top is Host) else { return }
        let host = Host(rootView: AIConsentSheet())
        host.modalPresentationStyle = .pageSheet
        host.isModalInPresentation = true   // an answer is needed: Allow or Not now
        top.present(host, animated: true)
    }

    static func dismiss() {
        guard let host = topViewController() as? Host else { return }
        host.dismiss(animated: true)
    }

    private static func topViewController() -> UIViewController? {
        let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
        let window = scenes.flatMap(\.windows).first(where: \.isKeyWindow) ?? scenes.first?.windows.first
        var top = window?.rootViewController
        while let next = top?.presentedViewController, !next.isBeingDismissed { top = next }
        return top
    }
}
