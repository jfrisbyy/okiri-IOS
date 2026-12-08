//
//  LanguageSwitcherViews.swift
//  Okiri
//
//  Several target languages per learner (task #36). Two thin views over the pure
//  model in `LearnerLanguages.swift`:
//  - `LanguageSwitcherButton`: the top-right avatar of the feed-first home. It opens a
//    compact drop-down: the learner's languages (flag-free label and level, the active
//    one checked), "Learn a new language", and "Open profile".
//  - `AddLanguageView`: "Learn a new language". It lists the ready languages not learned
//    yet (and the rest as "Coming soon", like the first-launch picker). Choosing one
//    switches the whole app to a fresh record in that language; the root then runs the
//    existing onboarding for it (the placement choice for a signed-in learner).
//
//  Every decision lives in `AppStore` and the pure model; these only render and report taps.
//

import SwiftUI

// MARK: - The avatar's drop-down

struct LanguageSwitcherButton: View {
    let store: AppStore
    var size: CGFloat = 44
    /// "Learn a new language": the home presents `AddLanguageView`.
    let onLearnNewLanguage: () -> Void
    /// "Open profile": the home presents Profile.
    let onOpenProfile: () -> Void

    var body: some View {
        let menu = store.languageSwitcherMenu
        Menu {
            Section {
                ForEach(menu.rows) { row in
                    Button {
                        perform(LanguageSwitcherMenu.action(for: row))
                    } label: {
                        if row.isActive {
                            Label(rowTitle(row), systemImage: "checkmark")
                        } else {
                            Text(rowTitle(row))
                        }
                    }
                    .accessibilityLabel(row.accessibilityLabel)
                }
            }
            Section {
                Button {
                    perform(.learnNewLanguage)
                } label: {
                    Label(LanguageSwitcherMenu.newLanguageTitle, systemImage: "plus")
                }
                Button {
                    perform(.openProfile)
                } label: {
                    Label(LanguageSwitcherMenu.openProfileTitle, systemImage: "person.crop.circle")
                }
            }
        } label: {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: size * 0.42, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: size, height: size)
                .glassSurface(in: Circle(), interactive: true)
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(LanguageSwitcherMenu.accessibilityLabel)
        .accessibilityHint(LanguageSwitcherMenu.accessibilityHint)
    }

    /// "French · A2".
    private func rowTitle(_ row: LanguageSwitcherRow) -> String {
        guard let level = row.levelBadge else { return row.label }
        return "\(row.label) · \(level)"
    }

    private func perform(_ action: LanguageSwitcherAction?) {
        guard let action else { return }
        Haptics.tap()
        switch action {
        case .switchTo(let code):
            if store.switchTargetLanguage(to: code) { Haptics.success() }
        case .learnNewLanguage:
            onLearnNewLanguage()
        case .openProfile:
            onOpenProfile()
        }
    }
}

// MARK: - Learn a new language

struct AddLanguageView: View {
    @Environment(AppStore.self) private var store
    /// The learner chose a language (its code). The home switches once this sheet is down.
    let onChoose: (String) -> Void
    let onClose: () -> Void

    private enum Layout {
        static let gutter: CGFloat = 20
        static let rowRadius: CGFloat = 24
        static let rowMinHeight: CGFloat = 64
        static let unavailableOpacity: Double = 0.55
    }

    /// Languages the picker shows as "Coming soon": in the picker's list, not learnable yet,
    /// not already learned and not the learner's own.
    private var comingSoon: [AppLanguage] {
        let offered = Set(store.addableTargetLanguages.map(\.code))
        return AppLanguage.allCases.filter {
            !offered.contains($0.code) && !store.isLearning($0.code)
                && $0 != store.currentLanguagePair.native && store.languageConfig(code: $0.code) == nil
        }
    }

    var body: some View {
        ZStack {
            AuraBackground()
            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Spacer()
                    GlassCircleButton(systemImage: "xmark", accessibilityLabel: AddLanguageCopy.close) {
                        Haptics.tap()
                        onClose()
                    }
                }
                .padding(.top, Space.sm)
                VStack(alignment: .leading, spacing: 8) {
                    Text(AddLanguageCopy.title)
                        .scaledFont(32, weight: .heavy)
                        .foregroundStyle(Theme.text)
                        .fixedSize(horizontal: false, vertical: true)
                        .accessibilityAddTraits(.isHeader)
                    Text(AddLanguageCopy.subtitle)
                        .scaledFont(16)
                        .foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.top, Space.lg)
                ScrollView {
                    VStack(spacing: Space.md) {
                        ForEach(store.addableTargetLanguages, id: \.code) { config in
                            row(name: config.displayName, available: true) {
                                Haptics.success()
                                onChoose(config.code)
                            }
                            .accessibilityHint(AddLanguageCopy.rowHint(config.displayName))
                        }
                        ForEach(comingSoon) { language in
                            row(name: language.label, available: false) {}
                                .accessibilityHint("Not available yet")
                        }
                        if store.addableTargetLanguages.isEmpty {
                            Text(AddLanguageCopy.comingSoon)
                                .scaledFont(15)
                                .foregroundStyle(Theme.textSecondary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .padding(.vertical, Space.xl)
                }
                .scrollIndicators(.hidden)
            }
            .padding(.horizontal, Layout.gutter)
        }
    }

    private func row(name: String, available: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Text(name)
                    .scaledFont(18, weight: .semibold)
                    .foregroundStyle(Theme.text)
                Spacer(minLength: 8)
                if available {
                    Image(systemName: "chevron.right")
                        .scaledFont(15, weight: .semibold)
                        .foregroundStyle(Theme.primaryText)
                        .accessibilityHidden(true)
                } else {
                    Text(LanguageAvailability.comingSoon.badge ?? "")
                        .scaledFont(12, weight: .bold)
                        .foregroundStyle(Theme.textSecondary)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Capsule().fill(Color.white.opacity(0.08)))
                }
            }
            .padding(.horizontal, 18)
            .frame(maxWidth: .infinity, minHeight: Layout.rowMinHeight)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.rowRadius, style: .continuous),
                          interactive: available)
            .contentShape(RoundedRectangle(cornerRadius: Layout.rowRadius, style: .continuous))
            .opacity(available ? 1 : Layout.unavailableOpacity)
        }
        .buttonStyle(.plain)
        .disabled(!available)
        .accessibilityLabel(name)
    }
}
