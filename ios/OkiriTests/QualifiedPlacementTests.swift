import Foundation
import Testing
@testable import Okiri

@MainActor
struct QualifiedPlacementFlowTests {
    private let now = EngineFixtures.now
    private let known = "negation"
    private let missed = "pack-vocabulary"
    private let inferred = "pack-warmup"

    private func pack(language: String, revision: String, level: CEFRLevel, variety: String? = nil) -> PlacementInput {
        let prefix = "\(language)-\(revision)"
        let concepts = [
            Concept(id: known, name: "\(prefix)-grammar", category: .grammar,
                    cefrLevel: level, prerequisites: [], description: "Fixture grammar"),
            Concept(id: missed, name: "\(prefix)-vocabulary", category: .vocabulary,
                    cefrLevel: level, prerequisites: [], description: "Fixture vocabulary"),
            Concept(id: inferred, name: "\(prefix)-warmup", category: .grammar,
                    cefrLevel: .A1, prerequisites: [], description: "Fixture warmup"),
        ]
        func probes(for conceptId: String) -> [FoundationProbeContent] {
            (0..<Tuning.placementProbesPerConcept).map { index in
                FoundationProbeContent(id: "\(conceptId).p\(index)",
                                       fr: "\(prefix)-\(conceptId)-probe-\(index)", en: "answer-\(index)",
                                       options: ["wrong-a", "wrong-b", "wrong-c"])
            }
        }
        func items(for conceptId: String) -> [FoundationItemContent] {
            let word = "\(prefix)-\(conceptId)-item"
            return [FoundationItemContent(id: "\(conceptId).1", fr: word, en: "fixture meaning",
                                          note: "", ex: "example \(word)", exEn: "fixture example", blank: word)]
        }
        return PlacementInput(
            identity: PlacementPackIdentity(languageCode: language,
                                            variety: variety ?? (language == "fr" ? "standard-european" : "standard"),
                                            revision: revision),
            concepts: concepts, baseConceptIds: [inferred],
            probes: [known: probes(for: known), missed: probes(for: missed)],
            items: [known: items(for: known), missed: items(for: missed), inferred: items(for: inferred)]
        )
    }

    private func replay(_ store: AppStore, prefix: String, level: CEFRLevel) throws -> PlacementResult {
        #expect(store.canTakePlacementTest)
        var engine = store.makePlacementTest(seed: 1)
        while let question = engine.next() {
            #expect(question.isProbe && question.french.hasPrefix(prefix + "-"))
            #expect(question.level == level)
            let recorded = store.recordPlacementAnswer(question, correct: question.conceptId == known, in: &engine)
            try #require(recorded)
        }
        let result = engine.result()
        #expect(result.estimatedLevel == level)
        #expect(result.masteredConceptIds == [known])
        #expect(result.inferredConceptIds == [inferred])
        #expect(result.missedConceptIds == [missed])
        #expect(result.missedGaps.map(\.frenchWord) == ["\(prefix)-\(missed)-item"])
        return result
    }

    @Test func qualifiedPacksKeepCollidingConceptsAndStaleAnswersWithTheirOriginalVisit() throws {
        let store = AppStore(persistence: nil, languageRegistry: [.french, .synthetic("es")], allowsSyntheticLanguages: true)
        let packs = ["fr": pack(language: "fr", revision: "v1", level: .A2),
                     "es": pack(language: "es", revision: "v1", level: .B1)]
        store.placementInventory = { packs[$0] }
        let oldFrenchResult = try replay(store, prefix: "fr-v1", level: .A2)
        var pendingFrench = store.makePlacementTest(seed: 2)
        let pendingQuestion = pendingFrench.next()
        let oldFrenchQuestion = try #require(pendingQuestion)

        #expect(store.switchTargetLanguage(to: "es", now: now))
        let acceptedInSpanish = store.recordPlacementAnswer(oldFrenchQuestion, correct: true, in: &pendingFrench)
        #expect(!acceptedInSpanish && pendingFrench.asked.isEmpty)
        store.applyPlacementTest(oldFrenchResult, now: now)
        #expect(!store.hasCompletedAssessment && store.gaps.isEmpty)
        let spanishResult = try replay(store, prefix: "es-v1", level: .B1)
        store.applyPlacementTest(spanishResult, now: now)
        #expect(store.hasCompletedAssessment && store.assessedLevel == .B1)
        #expect(store.concept(known)?.cefrLevel == .B1)
        #expect(store.concept(known)?.isProvisional == true)
        #expect(store.concept(known)?.isVerifiedMastered == false)
        #expect(store.concept(known)?.nextCheckInAt == now + Tuning.seedVerificationDays * EngineFixtures.day)
        #expect(store.gaps.contains { $0.frenchWord == "es-v1-\(missed)-item" && $0.language == "es" })
        #expect(store.gaps.contains { $0.frenchWord == "es-v1-\(known)-item" && $0.language == "es" })

        #expect(store.switchTargetLanguage(to: "fr", now: now))
        let acceptedOnReturn = store.recordPlacementAnswer(oldFrenchQuestion, correct: true, in: &pendingFrench)
        #expect(!acceptedOnReturn && pendingFrench.asked.isEmpty)
        store.applyPlacementTest(oldFrenchResult, now: now)
        #expect(!store.hasCompletedAssessment && store.gaps.isEmpty)
        let freshFrench = try replay(store, prefix: "fr-v1", level: .A2)
        store.applyPlacementTest(freshFrench, now: now)
        #expect(store.hasCompletedAssessment && store.assessedLevel == .A2)
        #expect(store.concept(known)?.cefrLevel == .A2)
        #expect(store.gaps.contains { $0.frenchWord == "fr-v1-\(missed)-item" })
        #expect(store.gaps.allSatisfy { $0.frenchWord.hasPrefix("fr-v1-") })
    }

    @Test func replacementAndWithdrawalRejectResultsAndAnswersEvenForTheSameTarget() throws {
        let store = AppStore(persistence: nil)
        let first = pack(language: "fr", revision: "v1", level: .A2)
        let second = pack(language: "fr", revision: "v2", level: .B1)
        store.placementInventory = { _ in first }
        let firstResult = try replay(store, prefix: "fr-v1", level: .A2)
        var pendingFirst = store.makePlacementTest(seed: 2)
        let nextFirst = pendingFirst.next()
        let firstQuestion = try #require(nextFirst)

        store.placementInventory = { _ in second }
        let acceptedAfterReplacement = store.recordPlacementAnswer(firstQuestion, correct: true, in: &pendingFirst)
        #expect(!acceptedAfterReplacement && pendingFirst.asked.isEmpty)
        store.applyPlacementTest(firstResult, now: now)
        #expect(!store.hasCompletedAssessment && store.gaps.isEmpty)
        let secondResult = try replay(store, prefix: "fr-v2", level: .B1)
        var pendingSecond = store.makePlacementTest(seed: 2)
        let nextSecond = pendingSecond.next()
        let secondQuestion = try #require(nextSecond)

        store.placementInventory = { _ in nil }
        #expect(!store.canTakePlacementTest)
        let acceptedAfterWithdrawal = store.recordPlacementAnswer(secondQuestion, correct: true, in: &pendingSecond)
        #expect(!acceptedAfterWithdrawal && pendingSecond.asked.isEmpty)
        store.applyPlacementTest(secondResult, now: now)
        var unavailable = store.makePlacementTest(seed: 3)
        #expect(unavailable.next() == nil)
        #expect(!store.hasCompletedAssessment && store.gaps.isEmpty)

        let wrongVariety = pack(language: "fr", revision: "v3", level: .B2, variety: "fixture-unoffered")
        store.placementInventory = { _ in wrongVariety }
        #expect(!store.canTakePlacementTest)
        var unoffered = store.makePlacementTest(seed: 3)
        #expect(unoffered.next() == nil)
    }
}
