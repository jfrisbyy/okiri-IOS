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



    // MARK: - Gated languages (BEGIN generated by session 7; docs/languages/STANDARD.md §4.2)

    /// Languages wired BEHIND the readiness gate (docs/languages/STANDARD.md §4.2): each passed the
    /// curriculum gate (concept map, notes, phonology, licensed frequency plan, two AI reviews; see
    /// docs/languages/acceptance-report.md). They are configured, never learnable: `config(code:)` and
    /// `LanguagePair.availableTarget` read only `shipped`. A language moves into `shipped` only by the
    /// owner's decision, when `ios/tools/languages/acceptance.py` shows its runtime gate (R1–R7) green.
    /// Source and news copy is left empty (never authored here); speech locales stay nil and
    /// capabilities empty until the data and services exist. Region codes and YouTube relevance
    /// languages are planning values [I], checked when the language is promoted.
    static let gated: [TargetLanguageConfig] = [.spanish, .portugueseBrazil, .italian, .catalan, .galician, .romanian, .german, .dutch, .swedish, .norwegianBokmal, .danish, .finnish, .afrikaans, .english, .hungarian] + codexGated

    /// A gated language's config: shared support table and vocabulary targets (curriculum-map D5),
    /// no sources, no speech, no capabilities.
    private static func gatedConfig(code: String, displayName: String, variety: String, regionCode: String,
                                    regionName: String, relevanceLanguage: String, tokenizerId: String,
                                    bandEdges: [Int], capabilities: Set<LanguageCapability> = [],
                                    profile: TargetLanguageProfile? = nil) -> TargetLanguageConfig {
        TargetLanguageConfig(
            code: code,
            displayName: displayName,
            allowedVarieties: [variety],
            regionCode: regionCode,
            relevanceLanguage: relevanceLanguage,
            regionName: regionName,
            chartCategoryIds: [nil],
            shortsQueries: [],
            newsCategories: [],
            newsQueries: [:],
            newsApiLanguage: nil,
            asrLocale: nil,
            ttsLocale: nil,
            tokenizerId: tokenizerId,
            bandEdges: bandEdges,
            vocabularyTargets: [.A1: 1_000, .A2: 2_000, .B1: 3_000, .B2: 5_000, .C1: 8_000, .C2: 12_000],
            supportByLevel: sharedSupportDefaults,
            coverageWindows: nil,
            capabilities: capabilities,
            profile: profile
        )
    }

    // Codex integration: Spanish has an authored, AI-reviewed A1–A2 pack in the bundle
    // (`FoundationContent.es.latin-american-general.json`), so it declares the concept map and
    // carries the pack's admission profile (`spanishPackProfile`, below the generated block).
    static let spanish = gatedConfig(code: "es", displayName: "Spanish", variety: "latin-american-general", regionCode: "MX",
                                 regionName: "Mexico", relevanceLanguage: "es", tokenizerId: "es-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000],
                                 capabilities: [.conceptMap], profile: spanishPackProfile)

    static let portugueseBrazil = gatedConfig(code: "pt", displayName: "Portuguese (Brazil)", variety: "brazilian", regionCode: "BR",
                                 regionName: "Brazil", relevanceLanguage: "pt", tokenizerId: "pt-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let italian = gatedConfig(code: "it", displayName: "Italian", variety: "neo-standard", regionCode: "IT",
                                 regionName: "Italy", relevanceLanguage: "it", tokenizerId: "it-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let catalan = gatedConfig(code: "ca", displayName: "Catalan", variety: "central-catalan", regionCode: "ES",
                                 regionName: "Spain", relevanceLanguage: "ca", tokenizerId: "ca-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let galician = gatedConfig(code: "gl", displayName: "Galician", variety: "rag-ilg-standard", regionCode: "ES",
                                 regionName: "Spain", relevanceLanguage: "gl", tokenizerId: "gl-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let romanian = gatedConfig(code: "ro", displayName: "Romanian", variety: "standard-romanian", regionCode: "RO",
                                 regionName: "Romania", relevanceLanguage: "ro", tokenizerId: "ro-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let german = gatedConfig(code: "de", displayName: "German", variety: "german-standard", regionCode: "DE",
                                 regionName: "Germany", relevanceLanguage: "de", tokenizerId: "de-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let dutch = gatedConfig(code: "nl", displayName: "Dutch", variety: "netherlands-standard", regionCode: "NL",
                                 regionName: "Netherlands", relevanceLanguage: "nl", tokenizerId: "nl-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let swedish = gatedConfig(code: "sv", displayName: "Swedish", variety: "central-standard-swedish", regionCode: "SE",
                                 regionName: "Sweden", relevanceLanguage: "sv", tokenizerId: "sv-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let norwegianBokmal = gatedConfig(code: "nb", displayName: "Norwegian Bokmål", variety: "bokmal", regionCode: "NO",
                                 regionName: "Norway", relevanceLanguage: "no", tokenizerId: "nb-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let danish = gatedConfig(code: "da", displayName: "Danish", variety: "standard-danish", regionCode: "DK",
                                 regionName: "Denmark", relevanceLanguage: "da", tokenizerId: "da-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let finnish = gatedConfig(code: "fi", displayName: "Finnish", variety: "standard-finnish", regionCode: "FI",
                                 regionName: "Finland", relevanceLanguage: "fi", tokenizerId: "fi-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let afrikaans = gatedConfig(code: "af", displayName: "Afrikaans", variety: "standard-afrikaans", regionCode: "ZA",
                                 regionName: "South Africa", relevanceLanguage: "af", tokenizerId: "af-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let english = gatedConfig(code: "en", displayName: "English", variety: "general-american", regionCode: "US",
                                 regionName: "United States", relevanceLanguage: "en", tokenizerId: "en-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let hungarian = gatedConfig(code: "hu", displayName: "Hungarian", variety: "standard-hungarian", regionCode: "HU",
                                 regionName: "Hungary", relevanceLanguage: "hu", tokenizerId: "hu-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])
    // MARK: - Gated languages (END generated)

    // MARK: - Codex integration: content-pack languages behind the gate
    //
    // How a language becomes learnable (docs/languages/pack-languages.md):
    //   1. its runtime gate R1–R7 is green in `ios/tools/languages/acceptance.py`
    //      (R7 needs the bundled pack; R3 needs the lexicon loaded by the deploy steward);
    //   2. every surface `TargetSurface.activationRequirements` names is measured `ready` in its
    //      pack's admission profile (a device run; today none is);
    //   3. the owner moves it from `gated` to `shipped` here and from `gatedLanguages` to
    //      `languages` in config.ts. Nothing below does that.

    /// Polish, Turkish and Indonesian: authored A1–A2 packs exist in `content/foundation/`
    /// (not bundled until their vocabulary-level review closes). Region codes, relevance
    /// languages and varieties are planning values [I], checked at promotion.
    static let codexGated: [TargetLanguageConfig] = [.polish, .turkish, .indonesian]

    static let polish = gatedConfig(code: "pl", displayName: "Polish", variety: "standard-polish", regionCode: "PL",
                                 regionName: "Poland", relevanceLanguage: "pl", tokenizerId: "pl-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let turkish = gatedConfig(code: "tr", displayName: "Turkish", variety: "standard-turkish", regionCode: "TR",
                                 regionName: "Türkiye", relevanceLanguage: "tr", tokenizerId: "tr-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    static let indonesian = gatedConfig(code: "id", displayName: "Indonesian", variety: "standard-indonesian", regionCode: "ID",
                                 regionName: "Indonesia", relevanceLanguage: "id", tokenizerId: "id-pending-v0",
                                 bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000])

    /// The admission profile of the Spanish pack, as `backend/tools/target-pack/import_pack.py
    /// admission-profile` writes it for the pack built by `content/foundation/tools/build_target_pack.py`.
    /// Evidence as it stands: authored and AI-reviewed, nothing measured on a device, so no surface is
    /// `ready` and `TargetAdmission` keeps Spanish blocked even in a registry that names it.
    static let spanishPackProfile = TargetLanguageProfile(
        code: "es",
        displayName: "Spanish",
        configVersion: "1-80aa6d7528622eeacf857eada03d0962b9f67865298b171666908242ece927cc",
        packVersion: "2",
        provenance: .reviewed,
        textLanguageTag: "es-419",
        rightToLeft: false,
        analyzerID: nil,
        capabilities: [.conceptMap],
        surfaces: [
            "content": SurfaceEvidence(status: .limited, reason: "A1, A2 and B1 Foundation skills are authored and AI-reviewed. No starter media yet"),
            "grading": SurfaceEvidence(status: .unverified, reason: "Typed-answer grading rules for this language are not measured yet"),
            "imeTiles": SurfaceEvidence(status: .unverified, reason: "System keyboard for this language. Accented input not checked on a device yet"),
            "layout": SurfaceEvidence(status: .unverified, reason: "Latin script, left to right. Not checked on a device yet"),
            "placement": SurfaceEvidence(status: .unverified, reason: "Probes are authored and AI-reviewed. No placement run on a device yet"),
            "review": SurfaceEvidence(status: .unverified, reason: "Practice items are authored. Spaced review not run on a device yet"),
            "sourceSelection": SurfaceEvidence(status: .unverified, reason: "No reviewed source text to select from yet"),
        ]
    )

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
