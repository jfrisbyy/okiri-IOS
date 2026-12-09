//
//  LanguagePickView.swift
//  Okiri
//
//  The first screen of a first launch (redesign pass 2): the learner's own
//  language, then the language to learn. Only English → French is on offer; the
//  other languages are listed as "Coming soon" and cannot be picked
//  (`LanguagePair`). Choosing the second language stores the pair
//  (`AppStore.chooseLanguages`), and the root then opens the app as a guest.
//

import SwiftUI

struct LanguagePickView: View {
    @Environment(AppStore.self) private var store
    @Environment(AuthManager.self) private var auth
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// Offer "I already have an account" (not when already signed in).
    var offersSignIn: Bool = true

    private enum Step { case native, target }

    @State private var step: Step = .native
    @State private var native: AppLanguage = LanguagePair.default.native
    @State private var showSignIn = false

    @ScaledMetric(relativeTo: .largeTitle) private var markScale: CGFloat = 1
    private var mark: CGFloat { Theme.chromeScale(markScale) }

    private enum Layout {
        static let markSize: CGFloat = 56
        static let rowRadius: CGFloat = 24
        static let rowMinHeight: CGFloat = 64
        static let flagSize: CGFloat = 30
        static let unavailableOpacity: Double = 0.55
        static let gutter: CGFloat = 20
        static let stepDot: CGFloat = 8
        static let stepDotActive: CGFloat = 22
    }

    var body: some View {
        ZStack {
            AuraBackground()
            VStack(alignment: .leading, spacing: 0) {
                topBar
                header
                    .padding(.top, Space.lg)
                optionList
                footer
                // AS-3 (YouTube III.A.1/2): choosing a language is the "continue" this line names.
                LegalAgreementFooter()
                    .padding(.bottom, Space.md)
            }
            .padding(.horizontal, Layout.gutter)
        }
        .animation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.88), reduceMotion: reduceMotion),
                   value: step)
        .sheet(isPresented: $showSignIn) {
            AccountPromptSheet(ask: .signIn)
                .environment(auth)
                .presentationDragIndicator(.visible)
        }
    }

    // MARK: - Pieces

    private var topBar: some View {
        HStack {
            if step == .target {
                GlassCircleButton(systemImage: "chevron.left", accessibilityLabel: "Back") {
                    Haptics.tap()
                    step = .native
                }
            } else {
                brandMark
            }
            Spacer()
            stepDots
        }
        .frame(minHeight: Theme.minimumHitTarget)
        .padding(.top, Space.sm)
    }

    private var brandMark: some View {
        ZStack {
            Circle().fill(Theme.primaryGradient)
                .frame(width: Layout.markSize * mark * 0.78, height: Layout.markSize * mark * 0.78)
            Image(systemName: "sparkles")
                .scaledFont(18, weight: .semibold)
                .foregroundStyle(.white)
        }
        .accessibilityHidden(true)
    }

    private var stepDots: some View {
        HStack(spacing: 6) {
            Capsule()
                .fill(step == .native ? Theme.primary : Color.white.opacity(0.3))
                .frame(width: step == .native ? Layout.stepDotActive : Layout.stepDot, height: Layout.stepDot)
            Capsule()
                .fill(step == .target ? Theme.primary : Color.white.opacity(0.3))
                .frame(width: step == .target ? Layout.stepDotActive : Layout.stepDot, height: Layout.stepDot)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(step == .native ? "Step 1 of 2" : "Step 2 of 2")
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            if step == .target {
                GlassPill {
                    Text(native.flag)
                    Text("You speak \(native.label)")
                }
                .accessibilityElement(children: .combine)
            }
            Text(step == .native ? OnboardingCopy.nativeTitle : OnboardingCopy.targetTitle)
                .scaledFont(32, weight: .heavy)
                .tracking(-0.5)
                .foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            Text(step == .native ? OnboardingCopy.nativeSubtitle : OnboardingCopy.targetSubtitle)
                .scaledFont(16)
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .id(step == .native ? "native-header" : "target-header")
        .transition(.opacity)
    }

    private var optionList: some View {
        ScrollView {
            VStack(spacing: Space.md) {
                if step == .native {
                    ForEach(LanguagePair.nativeOptions) { option in
                        optionRow(label: option.language.label, flag: option.language.flag,
                                  isSelectable: option.isSelectable, badge: option.availability.badge) {
                            Haptics.tap()
                            native = option.language
                            step = .target
                        }
                    }
                } else {
                    ForEach(store.firstLaunchTargetOptions(native: native)) { option in
                        optionRow(label: option.label, flag: option.flag, isSelectable: option.isSelectable,
                                  badge: option.statusLabel, detail: option.statusDetail) {
                            if store.chooseLanguages(native: native, targetCode: option.code) {
                                PrivacyStore.shared.acceptLegal()
                                Haptics.success()
                            }
                        }
                    }
                }
            }
            .padding(.vertical, Space.xl)
        }
        .scrollIndicators(.hidden)
        .id(step == .native ? "native-list" : "target-list")
        .transition(Theme.transition(.move(edge: .trailing).combined(with: .opacity), reduceMotion: reduceMotion))
    }

    private func optionRow(label: String, flag: String?, isSelectable: Bool, badge: String?,
                           detail: String? = nil, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 14) {
                if let flag {
                    Text(flag)
                        .scaledFont(Layout.flagSize)
                        .accessibilityHidden(true)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(label)
                        .scaledFont(18, weight: .semibold)
                        .foregroundStyle(Theme.text)
                    if let detail {
                        Text(detail)
                            .scaledFont(13)
                            .foregroundStyle(Theme.textSecondary)
                    }
                }
                Spacer(minLength: 8)
                rowTrailing(badge)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 8)
            .frame(maxWidth: .infinity, minHeight: Layout.rowMinHeight)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.rowRadius, style: .continuous),
                          interactive: isSelectable)
            .contentShape(RoundedRectangle(cornerRadius: Layout.rowRadius, style: .continuous))
            .opacity(isSelectable ? 1 : Layout.unavailableOpacity)
        }
        .buttonStyle(.plain)
        .disabled(!isSelectable)
        .accessibilityLabel(label)
        .accessibilityValue([badge, detail].compactMap { $0 }.joined(separator: ". "))
        .accessibilityHint(isSelectable ? rowHint : "Not available yet")
    }

    @ViewBuilder
    private func rowTrailing(_ badge: String?) -> some View {
        if let badge {
            Text(badge)
                .scaledFont(12, weight: .bold)
                .foregroundStyle(Theme.textSecondary)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(Capsule().fill(Color.white.opacity(0.08)))
        } else {
            Image(systemName: "chevron.right")
                .scaledFont(15, weight: .semibold)
                .foregroundStyle(Theme.primaryText)
                .accessibilityHidden(true)
        }
    }

    private var rowHint: String {
        step == .native ? "Sets your language and moves on" : "Starts learning it"
    }

    @ViewBuilder
    private var footer: some View {
        if step == .native && offersSignIn {
            Button(OnboardingCopy.haveAccount) {
                Haptics.tap()
                showSignIn = true
            }
            .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
            .accessibilityHint("Sign in to pick up your progress on this device")
            .padding(.bottom, Space.lg)
        }
    }
}
