//
//  LanguagePair.swift
//  FluentFrenchIOS
//
//  The two languages onboarding asks for (redesign pass 2): the learner's own
//  language and the one they learn. Only English → French is offered today; the
//  pickers list the rest as "Coming soon" and never let them be chosen. The pair
//  is a value the store persists, so a later language plugs in by adding a case
//  and shipping its `TargetLanguageConfig` (FE-21) — no screen decides which
//  languages exist.
//

import Foundation

/// One language a picker can show.
nonisolated enum AppLanguage: String, Codable, CaseIterable, Identifiable, Sendable {
    case english, french, spanish, german, italian, portuguese
    var id: String { rawValue }

    /// The English name the picker shows.
    var label: String {
        switch self {
        case .english: return "English"
        case .french: return "French"
        case .spanish: return "Spanish"
        case .german: return "German"
        case .italian: return "Italian"
        case .portuguese: return "Portuguese"
        }
    }

    /// The flag the picker shows next to the name.
    var flag: String {
        switch self {
        case .english: return "🇬🇧"
        case .french: return "🇫🇷"
        case .spanish: return "🇪🇸"
        case .german: return "🇩🇪"
        case .italian: return "🇮🇹"
        case .portuguese: return "🇵🇹"
        }
    }

    /// ISO 639-1 code: the key of `TargetLanguageConfig` and every language-keyed store (FE-21).
    var code: String {
        switch self {
        case .english: return "en"
        case .french: return "fr"
        case .spanish: return "es"
        case .german: return "de"
        case .italian: return "it"
        case .portuguese: return "pt"
        }
    }

    /// Whether the learner can pick this as their own language today.
    var isAvailableAsNative: Bool { LanguagePair.availableNative.contains(self) }
    /// Whether the learner can pick this as the language they learn today.
    var isAvailableAsTarget: Bool { LanguagePair.availableTarget.contains(self) }
}

/// What a picker row says about a language: selectable, or listed as coming soon.
nonisolated enum LanguageAvailability: String, Hashable, Sendable {
    case available
    case comingSoon

    /// The row's badge; nil for a language the learner can pick.
    var badge: String? {
        switch self {
        case .available: return nil
        case .comingSoon: return "Coming soon"
        }
    }
}

/// One row of a language picker.
nonisolated struct LanguageOption: Identifiable, Hashable, Sendable {
    let language: AppLanguage
    let availability: LanguageAvailability
    var id: String { language.rawValue }
    var isSelectable: Bool { availability == .available }
}

/// The learner's own language and the language they learn.
nonisolated struct LanguagePair: Codable, Hashable, Sendable {
    var native: AppLanguage
    var target: AppLanguage

    /// The only pair the app teaches today.
    static let englishToFrench = LanguagePair(native: .english, target: .french)
    /// The pair a learner gets before choosing (and the only one on offer).
    static let `default` = englishToFrench

    /// Languages the learner may pick as their own today.
    static let availableNative: Set<AppLanguage> = [.english]
    /// Languages the learner may pick to learn today: exactly those the app ships a
    /// `TargetLanguageConfig` for (FE-21), so adding a config is what makes a language learnable.
    static let availableTarget: Set<AppLanguage> = Set(AppLanguage.allCases.filter {
        TargetLanguageConfig.config(for: $0) != nil
    })

    /// True when both sides of the pair are on offer.
    var isSupported: Bool {
        Self.availableNative.contains(native) && Self.availableTarget.contains(target) && native != target
    }

    /// The "your language" picker: the available languages first, then the rest as coming soon.
    static var nativeOptions: [LanguageOption] { options(available: availableNative) }
    /// The "language to learn" picker, ordered the same way.
    static var targetOptions: [LanguageOption] { options(available: availableTarget) }

    private static func options(available: Set<AppLanguage>) -> [LanguageOption] {
        let rows = AppLanguage.allCases.map {
            LanguageOption(language: $0, availability: available.contains($0) ? .available : .comingSoon)
        }
        return rows.filter { $0.isSelectable } + rows.filter { !$0.isSelectable }
    }

    /// The pair a picker selection resolves to: nil unless both languages are on
    /// offer and differ, so a "Coming soon" row can never be stored.
    static func resolve(native: AppLanguage, target: AppLanguage) -> LanguagePair? {
        let pair = LanguagePair(native: native, target: target)
        return pair.isSupported ? pair : nil
    }
}
