//
//  LanguageKeyed.swift
//  FluentFrenchIOS
//
//  Language-keyed persistence (FE-21, build plan §2.15): every engine store a
//  learner builds per target language — the feed taste with its seen list, and
//  later follows (FE-22), `VocabularyModel` (FE-6) and the profile (FE-17) — is
//  kept per language code, so learning a second language starts its own taste
//  and never mixes evidence. A save from before languages were keyed migrates
//  under `TargetLanguageConfig.legacySaveLanguageCode`.
//
//  Pure value types; `AppStore` owns persistence.
//

import Foundation

/// One value per target-language code.
nonisolated struct LanguageKeyed<Value: Codable & Sendable>: Codable, Sendable {
    /// Values by ISO code.
    private(set) var values: [String: Value] = [:]

    init(values: [String: Value] = [:]) {
        self.values = values
    }

    /// The value for `code`, nil when that language has none yet.
    subscript(code: String) -> Value? {
        get { values[code] }
        set { values[code] = newValue }
    }

    /// The codes with a value, sorted.
    var languageCodes: [String] { values.keys.sorted() }

    /// A keyed store from a single-language save: the old value filed under `code`
    /// (nil stays empty).
    static func migrating(legacy: Value?, to code: String) -> LanguageKeyed {
        var keyed = LanguageKeyed()
        if let legacy { keyed[code] = legacy }
        return keyed
    }
}

nonisolated extension LanguageKeyed: Equatable where Value: Equatable {}
nonisolated extension LanguageKeyed: Hashable where Value: Hashable {}

/// Storage keys of language-scoped blobs that live in their own defaults key
/// (instead of inside a `LanguageKeyed` blob): "<base>.<code>".
nonisolated enum LanguageScopedKey {
    static func key(_ base: String, language code: String) -> String { "\(base).\(code)" }
}
