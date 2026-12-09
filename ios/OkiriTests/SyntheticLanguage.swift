//
//  SyntheticLanguage.swift
//  OkiriTests
//
//  The synthetic second language "xx" (FE-21). Every language-keyed suite runs
//  once with `.french` and once with `.synthetic()`, to prove nothing assumes
//  French (build plan §3, language rule). "xx" is deliberately unlike French:
//  another code, region and band edges, no chart categories, no Shorts queries,
//  no news service, no speech, a neutral tokeniser and NO data — no lexicon, no
//  concept map, no packs, no starter set — so the engine must degrade without
//  crashing or emptying the feed. FE-1 runs its archetypes under it.
//
//  Test-only: never shipped (`TargetLanguageConfig.shipped` is French only).
//

import Foundation
@testable import Okiri

extension TargetLanguageConfig {
    /// The synthetic language, with any capabilities a test wants to grant it.
    static func synthetic(_ code: String = "xx", capabilities: Set<LanguageCapability> = []) -> TargetLanguageConfig {
        TargetLanguageConfig(
            code: code,
            displayName: "Synthetic",
            allowedVarieties: [],
            regionCode: "ZZ",
            relevanceLanguage: code,
            regionName: "Nowhere",
            chartCategoryIds: [],
            shortsQueries: [],
            newsCategories: [],
            newsQueries: [:],
            newsApiLanguage: nil,
            asrLocale: nil,
            ttsLocale: nil,
            tokenizerId: "neutral-whitespace-v1",
            bandEdges: [300, 900, 1_800, 3_600, 6_000, 9_000, 15_000],
            vocabularyTargets: [.A1: 600, .A2: 1_500, .B1: 3_000],
            supportByLevel: [.A1: SupportDefault(subtitles: .dual, playbackSpeed: 0.8),
                             .B2: SupportDefault(subtitles: .target, playbackSpeed: 1.0)],
            coverageWindows: nil,
            capabilities: capabilities,
            profile: TargetLanguageProfile(
                code: code, displayName: "Synthetic", configVersion: "fixture-config-v1",
                packVersion: "fixture-pack-v1", provenance: .synthetic, textLanguageTag: code,
                rightToLeft: false, analyzerID: nil, capabilities: capabilities,
                surfaces: Dictionary(uniqueKeysWithValues: TargetSurface.activationRequirements.map {
                    ($0.rawValue, SurfaceEvidence(status: .ready, reason: "Synthetic test stub"))
                })
            )
        )
    }

    /// The two configurations every language-keyed test runs under.
    static var testRuns: [TargetLanguageConfig] { [.french, .synthetic()] }
}
