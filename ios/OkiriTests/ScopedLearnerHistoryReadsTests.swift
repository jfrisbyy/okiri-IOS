import Foundation
import Testing
@testable import Okiri

@MainActor
struct ScopedLearnerHistoryReadsTests {
    @Test func scopedHistoryKeepsSameConceptSeparateAcrossSwitchesAndRelaunch() throws {
        let scratch = ScratchDefaults()
        let registry: [TargetLanguageConfig] = [.french, .synthetic("es")]
        let store = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        let concept = Concept(id: "history-fixture", name: "Fixture", category: .grammar,
                              cefrLevel: .A1, prerequisites: [], description: "Synthetic concept")
        let start = EngineFixtures.now
        let day = EngineFixtures.day
        let independentAt = start.addingTimeInterval(day)
        let frenchDue = start.addingTimeInterval(3 * day)
        let spanishDue = start.addingTimeInterval(5 * day)
        let inspectionAt = start.addingTimeInterval(2 * day)

        store.concepts.append(concept)
        store.hasCompletedAssessment = true
        store.gaps.append(EngineFixtures.gap("fr-fixture", concept: concept.id, due: frenchDue))
        store.recordConceptAnswer(conceptId: concept.id, correct: true, weight: 10, evidence: [.recognition], now: start)
        store.recordConceptAnswer(conceptId: concept.id, correct: true, weight: 10,
                                  evidence: [.recall, .productive], now: independentAt)
        store.recordConceptAnswer(conceptId: concept.id, correct: true, untested: true,
                                  evidence: [.recall], now: inspectionAt)
        let french = try #require(store.personalConceptHistory(conceptId: concept.id, language: "fr", now: inspectionAt))
        #expect(french.readiness == .mastered && french.owedProof.isEmpty)
        #expect(french.lastQualifyingSignalAt == independentAt && french.dueOpportunityAt == frenchDue)
        #expect(store.personalConceptHistory(conceptId: concept.id, language: " FR ", now: inspectionAt) == french)
        #expect(store.profilingFeedState(language: " FR ", now: inspectionAt).levelKnown)
        #expect(store.personalConceptHistory(conceptId: concept.id, language: "es", now: inspectionAt) == nil)
        #expect(!store.profilingFeedState(language: "es", now: inspectionAt).levelKnown)

        #expect(store.switchTargetLanguage(to: "es", now: inspectionAt))
        store.concepts.append(concept)
        #expect(store.personalConceptHistory(conceptId: concept.id, language: "es", now: inspectionAt) == nil)
        #expect(store.personalConceptHistory(conceptId: concept.id, language: "fr", now: inspectionAt) == french)
        #expect(store.profilingFeedState(language: " FR ", now: inspectionAt).levelKnown)
        var gap = EngineFixtures.gap("es-fixture", concept: concept.id, due: spanishDue)
        gap.language = " ES "
        var foreignGap = EngineFixtures.gap("foreign-fixture", concept: concept.id, due: inspectionAt)
        foreignGap.language = "fr"
        store.gaps.append(contentsOf: [gap, foreignGap])
        store.recordConceptAnswer(conceptId: concept.id, correct: true, evidence: [.recognition], now: inspectionAt)
        let spanish = try #require(store.personalConceptHistory(conceptId: concept.id, language: "es", now: inspectionAt))
        #expect(spanish.readiness == .learning && spanish.owedProof.contains(.recall))
        #expect(spanish.lastQualifyingSignalAt == inspectionAt && spanish.dueOpportunityAt == spanishDue)

        #expect(store.switchTargetLanguage(to: "fr", now: inspectionAt))
        let relaunched = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        #expect(relaunched.activeLanguageCode == "fr")
        #expect(relaunched.personalConceptHistory(conceptId: concept.id, language: "fr", now: inspectionAt) == french)
        #expect(relaunched.personalConceptHistory(conceptId: concept.id, language: " ES ", now: inspectionAt) == spanish)
        #expect(relaunched.personalConceptHistory(conceptId: "missing", language: "fr", now: inspectionAt) == nil)
    }

    @Test func scopedHistoryUsesAuthoredProofRulesWhileTheTargetIsParked() throws {
        let scratch = ScratchDefaults()
        let registry: [TargetLanguageConfig] = [.french, .synthetic("es")]
        let store = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        let conceptId = "passe-simple"
        let start = EngineFixtures.now
        let secondDay = start.addingTimeInterval(EngineFixtures.day)
        store.recordConceptAnswer(conceptId: conceptId, correct: true, weight: 10, evidence: [.recognition], now: start)
        store.recordConceptAnswer(conceptId: conceptId, correct: true, weight: 10, evidence: [.recognition], now: secondDay)
        let original = try #require(store.personalConceptHistory(conceptId: conceptId, language: "fr", now: secondDay))
        #expect(original.readiness == .mastered && original.owedProof.isEmpty)
        #expect(store.switchTargetLanguage(to: "es", now: secondDay))

        let relaunched = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        #expect(relaunched.activeLanguageCode == "es")
        #expect(relaunched.personalConceptHistory(conceptId: conceptId, language: "fr", now: secondDay) == original)
        #expect(relaunched.personalConceptHistory(conceptId: conceptId, language: "es", now: secondDay) == nil)
    }

    @Test func scopedHistoryDoesNotPromoteInferencesOrInventLegacySignalDates() throws {
        let store = AppStore(persistence: nil, languageRegistry: [.french])
        let now = EngineFixtures.now
        let index = try #require(store.concepts.firstIndex { $0.id == "negation" })
        store.concepts[index].observationCount = 1
        store.concepts[index].inferredObservations = 1
        store.concepts[index].lastTestedAt = now
        #expect(store.personalConceptHistory(conceptId: "negation", language: "fr", now: now) == nil)

        store.concepts[index].observationCount = 2
        store.concepts[index].proof.record([.recognition], dayKey: store.dayKey(now))
        let legacy = try #require(store.personalConceptHistory(conceptId: "negation", language: "fr", now: now))
        #expect(legacy.readiness == .learning && legacy.lastQualifyingSignalAt == nil)
        #expect(legacy.owedProof == MasteryRule.needs(store.concepts[index]))
    }

    @Test func scopedKiriReadsRespectConsentRevocationForgettingAndActivation() throws {
        let scratch = ScratchDefaults()
        let registry: [TargetLanguageConfig] = [.french, .synthetic("es")]
        let store = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        let now = EngineFixtures.now
        let allowsAI = FixedKiriConsent(allowsAI: true)
        let deniesAI = FixedKiriConsent(allowsAI: false)
        let frenchActivation = store.learnerActivation
        let personal = try store.rememberKiriFact(KiriFactProposal(label: "synthetic fact", scenarioPackIds: ["travel"]),
                                                  now: now).get()
        store.setKiriMemory(remembersJournals: true, now: now)
        let journal = KiriFactProposal(label: "synthetic journal fact", scenarioPackIds: ["travel"], source: .journal)
        _ = try store.rememberKiriFact(journal, now: now).get()
        #expect(store.kiriPromptContext(activation: frenchActivation, consent: allowsAI, now: now)?.facts.count == 2)
        #expect(store.kiriPromptContext(language: "fr", consent: deniesAI, now: now) == nil)

        store.setKiriMemory(remembersJournals: false, now: now)
        #expect(store.kiriPromptContext(language: " FR ", consent: allowsAI, now: now)?.facts == [personal.label])
        store.setKiriMemory(usesMemory: false, now: now)
        #expect(store.kiriPromptContext(language: "fr", consent: allowsAI, now: now) == nil)
        #expect(store.learnerProfiles.kiriMemoryFacts(language: " FR ", now: now).count == 2)
        store.setKiriMemory(usesMemory: true, now: now)

        #expect(store.switchTargetLanguage(to: "es", now: now))
        #expect(store.kiriPromptContext(consent: allowsAI, now: now) == nil)
        #expect(store.learnerProfiles.kiriMemoryFacts(language: "es", now: now).isEmpty)
        #expect(store.switchTargetLanguage(to: "fr", now: now))
        #expect(store.kiriPromptContext(activation: frenchActivation, consent: allowsAI, now: now) == nil)
        store.forgetKiriFact(personal.id, now: now)
        store.flush()

        let relaunched = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        #expect(relaunched.kiriPromptContext(language: "fr", consent: allowsAI, now: now) == nil)
        #expect(relaunched.learnerProfiles.kiriMemoryFacts(language: "fr", now: now).map(\.label) == [journal.label])
    }
}
