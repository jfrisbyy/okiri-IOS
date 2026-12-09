//
//  GatedLanguagesTests.swift
//  OkiriTests
//
//  Languages wired behind the readiness gate (docs/languages/STANDARD.md §4.2) are
//  configured but never learnable: nothing that offers or resolves a target language
//  may return one, and they carry no capability until their data exists. The server
//  half is `CONFIG.gatedLanguages` (cross_platform_constants_test.ts checks parity).
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct GatedLanguagesTests {
    @Test func gatedLanguagesAreNeverLearnable() {
        let shipped = Set(TargetLanguageConfig.shipped.map(\.code))
        for config in TargetLanguageConfig.gated {
            #expect(!shipped.contains(config.code))
            #expect(TargetLanguageConfig.config(code: config.code) == nil)
        }
    }

    @Test func gatedLanguagesHaveUniqueCodesAndNoCapabilities() {
        let codes = TargetLanguageConfig.gated.map(\.code)
        #expect(Set(codes).count == codes.count)
        for config in TargetLanguageConfig.gated {
            #expect(config.capabilities.isEmpty)
            #expect(config.asrLocale == nil)
            #expect(config.ttsLocale == nil)
        }
    }

    @Test func gatedBandEdgesHaveTheShippedShape() {
        for config in TargetLanguageConfig.gated {
            #expect(config.bandEdges.count == TargetLanguageConfig.french.bandEdges.count)
            #expect(config.bandEdges == config.bandEdges.sorted())
            #expect(Set(config.bandEdges).count == config.bandEdges.count)
        }
    }
}
