//
//  SpeakRoutingTests.swift
//  OkiriTests
//
//  Routing (one recogniser choice per language), the two speaking modes as a config contract, and Kiri's
//  own-language → target-language ramp (pass 3, 8 December 2026). The routing
//  table comes from the shared fixture (the server's copy of the same table is
//  pinned to CONFIG.speak.routing by the backend suite). The ramp is a pure
//  function of level and evidence, never a schedule.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct SpeakRoutingTests {
    private func table() throws -> SpeakRoutingTable {
        struct File: Decodable { let table: SpeakRoutingTable }
        return try JSONDecoder().decode(File.self, from: try #require(FeedContractFixtures.data("speak/routing_v1.json"))).table
    }

    // MARK: Routing

    @Test func withoutATableNothingIsRouted() {
        for config in TargetLanguageConfig.testRuns {
            for activity in SpeakActivity.allCases {
                #expect(SpeakRouting.resolve(language: config.code, nativeLanguage: "en", activity: activity, table: .empty) == .unavailable)
            }
        }
    }

    @Test func theJournalNeverUsesTheAgentsPlatform() throws {
        let t = try table()
        for code in t.agentLanguages {
            let journal = SpeakRouting.resolve(language: code, nativeLanguage: "en", activity: .journal, table: t)
            #expect(journal.route != .elevenLabsAgent, "\(code): the journal needs code-switch detection")
            #expect(SpeakRouting.resolve(language: code, nativeLanguage: "en", activity: .kiriCall, table: t).route == .elevenLabsAgent)
        }
    }

    @Test func languageTagsWithRegionsResolveLikeTheirBase() throws {
        let t = try table()
        let base = SpeakRouting.resolve(language: "fr", nativeLanguage: "en", activity: .journal, table: t)
        #expect(SpeakRouting.resolve(language: "fr-FR", nativeLanguage: "en_US", activity: .journal, table: t) == base)
    }

    @Test func liveBridgesOnlyWhereTheRecogniserTagsBothLanguagesOfThePair() throws {
        let t = try table()
        #expect(SpeakRouting.resolve(language: "fr", nativeLanguage: "en", activity: .journal, table: t)
                == SpeakRouteDecision(route: .ownPipeline, recogniser: .liveTagged, liveBridges: true))
        // A pair the code-switching recogniser cannot tag runs target-only: no live bridges,
        // the native spans come from the transcript as the session goes.
        #expect(SpeakRouting.resolve(language: "fr", nativeLanguage: "zh", activity: .journal, table: t)
                == SpeakRouteDecision(route: .ownPipeline, recogniser: .liveTarget, liveBridges: false))
        #expect(SpeakRouting.resolve(language: "sw", nativeLanguage: "en", activity: .journal, table: t)
                == SpeakRouteDecision(route: .ownPipeline, recogniser: .liveTarget, liveBridges: false))
        #expect(SpeakRouting.resolve(language: "ln", nativeLanguage: "fr", activity: .journal, table: t)
                == SpeakRouteDecision(route: .ownPipeline, recogniser: .chunked, liveBridges: false))
        // Every journal route is the same own pipeline: only the recogniser differs.
        for code in t.recognisers.keys {
            #expect(SpeakRouting.resolve(language: code, nativeLanguage: "en", activity: .journal, table: t).route == .ownPipeline, "\(code)")
        }
    }

    @Test func aLanguageChangesTierByConfigAlone() throws {
        let t = try table()
        var recognisers = t.recognisers
        recognisers["ln"] = .liveTarget   // live hosting for Lingala, the day it exists
        let hosted = SpeakRoutingTable(version: t.version + 1, agentLanguages: t.agentLanguages, recognisers: recognisers)
        #expect(SpeakRouting.resolve(language: "ln", nativeLanguage: "fr", activity: .journal, table: hosted)
                == SpeakRouteDecision(route: .ownPipeline, recogniser: .liveTarget, liveBridges: false))
        #expect(SpeakRouting.resolve(language: "ln", nativeLanguage: "fr", activity: .kiriCall, table: hosted) == .unavailable,
                "a call off the agent platform needs the speech worker's languages")
        #expect(SpeakRouting.resolve(language: "ln", nativeLanguage: "fr", activity: .kiriCall, table: t).recogniser == .chunked)
    }

    // MARK: The two modes

    @Test func coachAndInCharacterAreDifferentContracts() {
        let coach = SpeakCallModeRules.coach
        let character = SpeakCallModeRules.inCharacter
        #expect(coach.usesLanguageRamp && !coach.targetLanguageOnly && coach.helpsWhenAsked && coach.liveNudges == .wayOffOnly)
        #expect(!character.usesLanguageRamp && character.targetLanguageOnly && !character.helpsWhenAsked && character.liveNudges == .never)
        #expect(character.judgedOnGoal && character.unlocksByLevel && !coach.judgedOnGoal)
        for rules in [coach, character] {
            #expect(!rules.correctionsDuringCall && rules.analysisAfter)
            #expect(Set(rules.guardrails) == Set(SpeakGuardrail.allCases))
        }
    }

    @Test func aCallConfigCarriesTheRampForKiriAndTheMissionForAScenario() throws {
        let t = try table()
        let mission = SpeakMission(scenarioId: "s-0", goalId: "g-0", unlockLevel: .A2)
        let coach = try #require(SpeakCallConfig.make(mode: .coach, language: "fr", nativeLanguage: "en", level: .A1, table: t,
                                                      ramp: nil, previousStage: nil, mission: mission))
        #expect(coach.route == .elevenLabsAgent && coach.languageMix != nil && coach.mission == nil)
        #expect(SpeakCallConfig.make(mode: .inCharacter, language: "fr", nativeLanguage: "en", level: .A1, table: t,
                                     ramp: nil, previousStage: nil, mission: mission) == nil, "the scenario unlocks at A2")
        let scenario = try #require(SpeakCallConfig.make(mode: .inCharacter, language: "fr", nativeLanguage: "en", level: .B1, table: t,
                                                         ramp: nil, previousStage: nil, mission: mission))
        #expect(scenario.languageMix == nil && scenario.mission == mission && scenario.rules.targetLanguageOnly)
        let lingala = try #require(SpeakCallConfig.make(mode: .coach, language: "ln", nativeLanguage: "fr", level: nil, table: t,
                                                        ramp: nil, previousStage: nil, mission: nil))
        #expect(lingala.route == .ownPipeline)
        for config in TargetLanguageConfig.testRuns where config.code == "xx" {
            #expect(SpeakCallConfig.make(mode: .coach, language: config.code, nativeLanguage: "en", level: .A1, table: t,
                                         ramp: nil, previousStage: nil, mission: nil) == nil, "no route: the feature is off")
        }
        #expect(!mission.isUnlocked(for: nil))
    }

    // MARK: Kiri's language ramp

    @Test func fromZeroKiriLeadsInTheLearnersLanguage() {
        let mix = KiriLanguageRamp.mix(KiriRampInput(level: nil), previous: nil)
        #expect(mix.stage == .nativeLed)
        #expect(mix.targetShare == Tuning.kiriRampNoLevelFloor)
        #expect(!mix.announceTargetOnly)
    }

    @Test func theMixRisesWithEvidenceInsideTheLevelsBand() {
        for level in CEFRLevel.allCases {
            var previous = -1.0
            for phrases in stride(from: 0, through: 60, by: 10) {
                let share = KiriLanguageRamp.targetShare(KiriRampInput(level: level, provenPhrases: phrases, productiveConcepts: phrases / 4,
                                                                       recentTargetShare: Double(phrases) / 60))
                #expect(share >= previous, "\(level): more evidence never means less target language")
                #expect(share >= Tuning.kiriRampFloor(level) - 1e-9 && share <= Tuning.kiriRampCeiling(level) + 1e-9)
                previous = share
            }
        }
        // A higher level never starts lower.
        let shares = CEFRLevel.allCases.map { KiriLanguageRamp.targetShare(KiriRampInput(level: $0)) }
        #expect(shares == shares.sorted())
    }

    @Test func pastTheThresholdKiriSwitchesToTheTargetOnlyAndSaysSoOnce() {
        let strong = KiriRampInput(level: .B1, provenPhrases: 80, productiveConcepts: 30, recentTargetShare: 0.95)
        let first = KiriLanguageRamp.mix(strong, previous: .targetLed)
        #expect(first.stage == .targetOnly && first.targetShare == 1 && first.announceTargetOnly)
        let next = KiriLanguageRamp.mix(strong, previous: .targetOnly)
        #expect(next.stage == .targetOnly && !next.announceTargetOnly)
    }

    @Test func targetOnlyDoesNotFlapOnASlightlyWeakerCall() {
        let share = Tuning.kiriRampTargetOnlyAt - Tuning.kiriRampTargetOnlyHysteresis / 2
        #expect(KiriLanguageRamp.stage(forShare: share, previous: .targetOnly) == .targetOnly)
        #expect(KiriLanguageRamp.stage(forShare: share, previous: .targetLed) == .targetLed)
        let far = Tuning.kiriRampTargetOnlyAt - Tuning.kiriRampTargetOnlyHysteresis - 0.05
        #expect(KiriLanguageRamp.stage(forShare: far, previous: .targetOnly) != .targetOnly)
    }

    @Test func theRampIsAFunctionOfLevelAndEvidenceNotOfTime() {
        let input = KiriRampInput(level: .A2, provenPhrases: 12, productiveConcepts: 4, recentTargetShare: 0.5)
        let mixes = (0..<10).map { _ in KiriLanguageRamp.mix(input, previous: .mixed) }
        #expect(Set(mixes).count == 1, "the same evidence gives the same mix on every call")
        #expect(KiriLanguageRamp.stage(forShare: 0.1, previous: nil) == .nativeLed)
        #expect(KiriLanguageRamp.stage(forShare: 0.5, previous: nil) == .mixed)
        #expect(KiriLanguageRamp.stage(forShare: 0.8, previous: nil) == .targetLed)
    }
}
