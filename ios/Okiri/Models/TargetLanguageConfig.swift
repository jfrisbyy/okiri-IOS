//
//  TargetLanguageConfig.swift
//  Okiri
//
//  Everything the engine knows about ONE target language (FE-21, build plan
//  §2.15). Okiri is multi-language and French is only the first configuration:
//  no engine file may name a language (`ios/tools/language_lint.py` enforces it
//  in the feed files); they read every per-language fact from the config they
//  are handed. This file and the server's `CONFIG.languages` are the only places
//  a language's facts are written down.
//
//  It absorbs the old `FeedLanguage` (source parameters for the direct-YouTube
//  and NewsAPI fallback path) and adds the rest of §2.15: varieties, speech
//  locales, the tokeniser id, band edges and vocabulary targets, support
//  defaults per level, coverage windows, and which data the language has yet
//  (`capabilities`), so the engine degrades gracefully where data is missing.
//  `FeedLanguage` stays as a type alias so existing call sites keep compiling.
//
//  Tests add a synthetic second language "xx" (`TargetLanguageConfig.synthetic`
//  in the test target) and run the engine under it, to prove nothing assumes
//  French. It is never shipped.
//

import Foundation

/// The pre-FE-21 name of the config, kept so existing feed code compiles unchanged.
typealias FeedLanguage = TargetLanguageConfig

// MARK: - Capabilities and readiness

/// A piece of per-language data or service the engine can use when it exists.
nonisolated enum LanguageCapability: String, Codable, CaseIterable, Hashable, Sendable {
    /// A server lexicon (lemma ids, bands, per-item lexical profiles: FE-5). Without it,
    /// comprehensibility falls back to the band's level fit.
    case lexicon
    /// A concept map with proving content (the store's taxonomy and FoundationContent).
    /// Without it, the planner offers only packs and media: no micro lessons, recall
    /// checks, Say-it lines or gap quick checks.
    case conceptMap
    /// Word, phrase and scenario packs (FE-13).
    case packs
    /// A starter set per starter band (FE-15).
    case starterSet
    /// A scoped outlet catalogue for news summaries (FE-14).
    case outletCatalogue
    /// Bundled speaking prompts for the feed's speak cards.
    case speakingPrompts
    /// Speech recognition in the language (Say it, scenes). Without it, production cards are skipped.
    case speechRecognition
    /// Speech synthesis in the language (read-aloud, pronunciation).
    case speechSynthesis
}

/// What a language can do in the feed today, from its capabilities (§2.15 "not
/// available in a new language until its data exists"). Pure.
nonisolated struct LanguageReadiness: Hashable, Sendable {
    /// The capabilities the language lacks, in declaration order.
    let missing: [LanguageCapability]

    /// The capabilities a language needs before it is "feed-ready" on the device side.
    /// The server adds its own half (≥ N approved channels) in the `languages` table.
    static let feedReadyRequirements: [LanguageCapability] = [.lexicon, .starterSet, .outletCatalogue]

    static func check(_ config: TargetLanguageConfig) -> LanguageReadiness {
        LanguageReadiness(missing: LanguageCapability.allCases.filter { !config.has($0) })
    }

    /// True when every device-side requirement of a feed-ready language is met.
    var isFeedReady: Bool { Self.feedReadyRequirements.allSatisfy { !missing.contains($0) } }
    /// Coverage comes from lexical profiles; otherwise from the band's level fit.
    var usesLexicalCoverage: Bool { !missing.contains(.lexicon) }
    /// The planner may offer concept cards (micro lessons, proving cards, gap checks).
    var offersConceptCards: Bool { !missing.contains(.conceptMap) }
    /// Production cards (Say it, scenes) may be shown.
    var offersProduction: Bool { !missing.contains(.speechRecognition) }
}

// MARK: - Support defaults and coverage windows

/// How subtitles support a card by default (build plan §2.4 table).
nonisolated enum SubtitleSupport: String, Codable, CaseIterable, Hashable, Sendable {
    /// Target-language and native-language lines together (day one, A1).
    case dual
    /// Target-language lines, the native language on tap (A2).
    case targetNativeOnTap
    /// Target-language lines only (B1 and above).
    case target
}

/// The default support for one level: subtitles and playback speed.
nonisolated struct SupportDefault: Hashable, Sendable {
    let subtitles: SubtitleSupport
    /// Playback rate (1 = normal).
    let playbackSpeed: Double
}

/// A comprehensibility window over known-word coverage c (build plan §2.4 table):
/// f = 1 on the plateau, 0 at or below `zeroAt`, and falling to `valueAtFullCoverage`
/// at c = 1 above the plateau. FE-6 owns the shared table and the function.
nonisolated struct CoverageWindow: Hashable, Sendable {
    let plateauLow: Double
    let plateauHigh: Double
    let zeroAt: Double
    let valueAtFullCoverage: Double
}

// MARK: - The config

nonisolated struct TargetLanguageConfig: Hashable, Sendable {
    // Identity
    /// ISO 639 code ("fr"); the key of every language-keyed store, table and event.
    let code: String
    /// English name for the language pill and copy ("French").
    let displayName: String
    /// Variety tags the feed may serve (French: standard European only, D12).
    let allowedVarieties: [String]

    // Sources: the direct-YouTube and NewsAPI fallback path (pool requests carry only `code`)
    /// YouTube `regionCode` for the trending charts.
    let regionCode: String
    /// YouTube `relevanceLanguage` for searches.
    let relevanceLanguage: String
    /// English name of the chart region.
    let regionName: String
    /// Trending chart categories asked for, nil = the general chart.
    let chartCategoryIds: [String?]
    /// Search queries for Shorts. Existing copy, never authored here.
    let shortsQueries: [String]
    /// News categories rotated through, one per page.
    let newsCategories: [NewsCategory]
    /// NewsAPI query terms per category (moved here from `NewsCategory.query`). Existing copy.
    let newsQueries: [NewsCategory: String]
    /// NewsAPI `language` parameter; nil when the service has none for this language.
    let newsApiLanguage: String?

    // Speech
    /// Speech-recognition locale (Say it, scenes); nil when there is none.
    let asrLocale: String?
    /// Speech-synthesis locale (read-aloud); nil when there is none.
    let ttsLocale: String?

    // Lexicon
    /// The server tokeniser/lemmatiser plug-in this language's lexical profiles come from.
    let tokenizerId: String
    /// Upper lemma-rank edge of frequency bands 1…7 (band 8 is beyond the last edge). The
    /// edges are thresholds, not the rank list: ranks never reach the device (pass 3).
    let bandEdges: [Int]
    /// Cumulative receptive lemma target per CEFR level (vocabulary plan D5).
    let vocabularyTargets: [CEFRLevel: Int]

    // Support
    /// Default support per level; levels not listed use the nearest lower one.
    let supportByLevel: [CEFRLevel: SupportDefault]
    /// Coverage windows per support tier; nil = the shared table (FE-6).
    let coverageWindows: [SubtitleSupport: CoverageWindow]?

    // Data
    /// Which per-language data exists yet.
    let capabilities: Set<LanguageCapability>
    /// Versioned script and pack evidence for data-driven targets.
    var profile: TargetLanguageProfile? = nil

    /// True when the language has `capability`.
    func has(_ capability: LanguageCapability) -> Bool { capabilities.contains(capability) }

    /// What the engine may offer in this language today.
    var readiness: LanguageReadiness { LanguageReadiness.check(self) }

    /// The default support at `level`: the entry for the level, else the nearest
    /// lower level's, else the lowest level's (day one, no level yet: pass nil).
    func support(for level: CEFRLevel?) -> SupportDefault? {
        let ordered = CEFRLevel.allCases
        guard let level, let index = ordered.firstIndex(of: level) else {
            return ordered.lazy.compactMap { supportByLevel[$0] }.first
        }
        for candidate in ordered[...index].reversed() {
            if let support = supportByLevel[candidate] { return support }
        }
        return ordered.lazy.compactMap { supportByLevel[$0] }.first
    }

    /// The frequency band (1…`bandEdges.count + 1`) a lemma rank falls in. Server-side
    /// data only ever arrives as bands; this is for synthetic catalogues and tests.
    func band(forRank rank: Int) -> Int {
        (bandEdges.firstIndex { rank <= $0 } ?? bandEdges.count) + 1
    }

    // MARK: Tags

    /// True when a language tag ("fr", "fr-FR", "fr_CA") is this language.
    func matches(_ tag: String?) -> Bool {
        guard let tag = tag?.trimmingCharacters(in: .whitespaces).lowercased(), !tag.isEmpty else { return false }
        return tag == code || tag.hasPrefix(code + "-") || tag.hasPrefix(code + "_")
    }

    /// True when transcript lines in `transcriptLanguage` are in this language.
    func accepts(_ transcriptLanguage: TranscriptLanguage) -> Bool {
        transcriptLanguage.code == code
    }

    /// The video's audio is in this language, by its metadata: the audio tag when
    /// present, otherwise the default language. Unknown is not a match.
    func isAudio(of video: YTVideo) -> Bool {
        if let audio = video.defaultAudioLanguage, !audio.trimmingCharacters(in: .whitespaces).isEmpty {
            return matches(audio)
        }
        return matches(video.defaultLanguage)
    }
}

// MARK: - Shipped languages

nonisolated extension TargetLanguageConfig {
    /// The default support table (build plan §2.4): day one and A1 dual subtitles at
    /// 0.75×, A2 target-language subtitles with the native language on tap, B1 and
    /// above target-language only. A language may override it.
    static let sharedSupportDefaults: [CEFRLevel: SupportDefault] = [
        .A1: SupportDefault(subtitles: .dual, playbackSpeed: 0.75),
        .A2: SupportDefault(subtitles: .targetNativeOnTap, playbackSpeed: 1.0),
        .B1: SupportDefault(subtitles: .target, playbackSpeed: 1.0),
    ]

    /// French, the first configuration. Every value is existing data: the source
    /// parameters the feed always used, the NewsAPI terms that lived on
    /// `NewsCategory.query`, the speech locale the speech services use, and the
    /// band edges and vocabulary targets of the build and vocabulary plans.
    static let french = TargetLanguageConfig(
        code: "fr",
        displayName: "French",
        allowedVarieties: ["standard-european"],
        regionCode: "FR",
        relevanceLanguage: "fr",
        regionName: "France",
        chartCategoryIds: [nil, "27", "10", "24", "17", "22", "23", "26", "28"],
        shortsQueries: WatchCatalog.suggestedSearches.map { $0.query },
        newsCategories: NewsCategory.allCases,
        newsQueries: [
            .all: "france",
            .politics: "politique France",
            .culture: "culture française",
            .sports: "sport France",
            .science: "science",
            .economy: "économie France",
            .society: "société France",
            .environment: "environnement",
            .technology: "technologie",
        ],
        newsApiLanguage: "fr",
        asrLocale: "fr-FR",
        ttsLocale: "fr-FR",
        tokenizerId: "fr-elision-v1",
        bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000],
        vocabularyTargets: [.A1: 1_000, .A2: 2_000, .B1: 3_000, .B2: 5_000, .C1: 8_000, .C2: 12_000],
        supportByLevel: sharedSupportDefaults,
        coverageWindows: nil,
        capabilities: [.conceptMap, .speakingPrompts, .speechRecognition, .speechSynthesis]
    )

    /// Every language the app ships a configuration for. TargetAdmission decides
    /// which configured languages the pickers can activate.
    static let shipped: [TargetLanguageConfig] = [.french]

    /// The shipped config for an ISO code, nil when there is none.
    static func config(code: String) -> TargetLanguageConfig? {
        let wanted = code.trimmingCharacters(in: .whitespaces).lowercased()
        return shipped.first { $0.code == wanted }
    }

    /// The shipped config for a picker language, nil when it is not taught yet.
    static func config(for language: AppLanguage) -> TargetLanguageConfig? {
        config(code: language.code)
    }

    /// The config of the pair a learner gets before choosing (`LanguagePair.default`).
    static let `default`: TargetLanguageConfig = config(code: LanguagePair.default.targetCode) ?? .french

    /// The language every pre-FE-21 save was made in: single-language stores migrate
    /// under this code (the app only ever taught French before languages were keyed).
    static let legacySaveLanguageCode: String = french.code
}
