//
//  LanguagePair.swift
//  Okiri
//
//  The two languages onboarding asks for (redesign pass 2): the learner's own
//  language and the one they learn. Only English → French is offered today; the
//  pickers list the rest as "Coming soon" and never let them be chosen. The pair
//  is a value the store persists. Targets use a config code so a reviewed
//  target can appear without expanding the bundled native language list.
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
    let targetCode: String

    init(native: AppLanguage, targetCode: String) {
        self.native = native
        self.targetCode = targetCode
    }

    init(native: AppLanguage, target: AppLanguage) {
        self.init(native: native, targetCode: target.code)
    }

    private enum CodingKeys: String, CodingKey { case native, target }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        native = try values.decode(AppLanguage.self, forKey: .native)
        let stored = try values.decode(String.self, forKey: .target)
        guard let code = AppLanguage(rawValue: stored)?.code ?? TargetLanguageProfile.normalizedCode(stored) else {
            throw DecodingError.dataCorruptedError(forKey: .target, in: values, debugDescription: "Invalid target code")
        }
        targetCode = code
    }

    func encode(to encoder: Encoder) throws {
        var values = encoder.container(keyedBy: CodingKeys.self)
        try values.encode(native, forKey: .native)
        let legacy = AppLanguage.allCases.first { $0.code == targetCode }
        try values.encode(legacy?.rawValue ?? targetCode, forKey: .target)
    }

    /// The only pair the app teaches today.
    static let englishToFrench = LanguagePair(native: .english, targetCode: "fr")
    /// The pair a learner gets before choosing (and the only one on offer).
    static let `default` = englishToFrench

    /// Languages the learner may pick as their own today.
    static let availableNative: Set<AppLanguage> = [.english]
    /// Available targets from the bundled picker catalogue. Additional configured
    /// targets are represented by `LanguageOffer.options`.
    static var availableTarget: Set<AppLanguage> {
        Set(AppLanguage.allCases.filter {
            LanguageOffer.isOffered($0.code, registry: TargetLanguageConfig.shipped)
        })
    }

    /// True when both sides of the pair are on offer in the shipped registry.
    var isSupported: Bool {
        Self.availableNative.contains(native) && native.code != targetCode
            && LanguageOffer.isOffered(targetCode, registry: TargetLanguageConfig.shipped)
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
        let pair = LanguagePair(native: native, targetCode: target.code)
        return pair.isSupported ? pair : nil
    }
}
