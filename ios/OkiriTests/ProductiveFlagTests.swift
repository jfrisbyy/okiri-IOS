//
//  ProductiveFlagTests.swift
//  OkiriTests
//
//  The per-concept `productive` flag (wave 4; owner, 8 December 2026: "real usage
//  defines the target"). A recognition-only concept — correct but rarely produced in
//  real native speech, such as French passé simple — is mastered on recognition on
//  two days, never needs recall or a productive use, is never asked for in production
//  by the learning-slot planner, and the mastery display says so. Every other concept
//  keeps the full rule, and the display says whether it has been produced or only
//  recognised. French and the synthetic `xx`.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct ProductiveFlagTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day
    private let today = "2027-01-15"

    // MARK: The concept map

    @Test func theFrenchMapMarksItsRecognitionOnlyConceptsAndRefreshesThem() throws {
        let seed = ConceptTaxonomy.seed()
        let flagged = Set(seed.filter { !$0.productive }.map(\.id))
        #expect(flagged == ConceptTaxonomy.recognitionOnlyIds)
        #expect(flagged.contains("passe-simple"))
        #expect(seed.first { $0.id == "written-narrative-tenses" }?.productive == true, "writing in those tenses is produced")
        #expect(seed.first { $0.id == "present-er-verbs" }?.productive == true)
        #expect(ConceptTaxonomy.recognitionOnlyIds.allSatisfy { id in seed.contains { $0.id == id } }, "every flagged id is in the map")

        // The flag is the map's: never encoded, and an older save picks it up on load.
        var stored = try #require(seed.first { $0.id == "passe-simple" })
        let json = String(decoding: try JSONEncoder().encode(stored), as: UTF8.self)
        #expect(!json.contains("\"productive\""))
        stored = try JSONDecoder().decode(Concept.self, from: Data(json.utf8))
        #expect(stored.productive, "a decoded concept defaults to productive…")
        let refreshed = ConceptTaxonomy.refreshed([stored])
        #expect(refreshed.first { $0.id == "passe-simple" }?.productive == false, "…until the map refreshes it")
    }

    // MARK: The rule

    @Test func aRecognitionOnlyConceptIsProvenOnRecognitionAlone() {
        var proof = MasteryProof()
        #expect(MasteryRule.missingProof(proof, category: .grammar, productive: false) == [.recognition, .anotherDay])
        proof.record([.recognition], dayKey: "2027-01-15")
        #expect(MasteryRule.missingProof(proof, category: .grammar, productive: false) == [.anotherDay])
        proof.record([.recognition], dayKey: "2027-01-16")
        #expect(MasteryRule.isProven(proof, category: .grammar, productive: false))
        #expect(!MasteryRule.isProven(proof, category: .grammar), "a produced concept still needs recall and a use")
        #expect(MasteryRule.missingProof(proof, category: .grammar) == [.recall, .productive])
        #expect(MasteryRule.missingProof(proof, category: .vocabulary) == [.recall])

        // Through the concept: needs, mastery and the hysteresis hold all read the flag (xx concept).
        var concept = EngineFixtures.earned("xx-recognised-form", category: .grammar)
        concept.proof = proof
        #expect(!concept.isProvenMastered)
        concept.productive = false
        #expect(MasteryRule.needs(concept).isEmpty && concept.isProvenMastered)
        concept.settleMasteryHold(wasMastered: false, graded: true, now: now)
        #expect(concept.holdsMastery)
    }

    @Test func theStorePathMastersPasseSimpleOnRecognitionOnly() throws {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: ["passe-simple", "present-er-verbs"], itemsEach: 4)
        s.gaps = s.foundationContent(now)
        #expect(s.concept("passe-simple")?.productive == false)
        for d in 0..<3 {
            let when = now.addingTimeInterval(Double(d) * day)
            for cid in ["passe-simple", "present-er-verbs"] {
                let gaps = s.gaps(forConcept: cid).sorted { $0.id < $1.id }
                // Six answers a sitting: three sittings carry the answered weight the earn line
                // asks for (`Tuning.masteryEarnMinObservations`) at the multiple-choice weight.
                for n in 0..<6 {
                    let n = n % gaps.count
                    s.recordAnswer(gapId: try #require(gaps.indices.contains(n) ? gaps[n].id : nil), correct: true,
                                   format: .multipleChoice, firstTry: true, isCheckIn: false, now: when)
                }
            }
        }
        let passe = try #require(s.concept("passe-simple"))
        #expect(passe.isProvenMastered, "recognised on two days: mastered")
        #expect(s.provenConceptIds.contains("passe-simple"))
        let present = try #require(s.concept("present-er-verbs"))
        #expect(!present.isProvenMastered && MasteryRule.needs(present).contains(.recall)
                && MasteryRule.needs(present).contains(.productive), "a concept natives produce still has to be produced")
        #expect(MasteryRule.needs(passe).isEmpty)
    }

    // MARK: The learning-card choice

    private func input(_ id: String, productive: Bool, proof: MasteryProof = MasteryProof()) -> ConceptTargetInput {
        ConceptTargetInput(conceptId: id, level: .A1, category: .grammar, state: .learning, mastery: 0.5, observations: 6,
                           needs: [.estimate] + MasteryRule.missingProof(proof, category: .grammar, productive: productive),
                           proof: proof, lapsed: false, prerequisitesMet: true, hasMaterial: true, productive: productive)
    }

    @Test func thePlannerNeverAsksForARecognitionOnlyConceptInProduction() throws {
        var yesterday = MasteryProof()
        yesterday.record([.recognition], dayKey: "2027-01-14")
        let targets = ConceptTargets.build([input("passe-simple", productive: false, proof: yesterday),
                                            input("xx-produced", productive: true, proof: yesterday)],
                                           learnerLevel: .A1, today: today)
        let recog = try #require(targets["passe-simple"])
        #expect(recog.recognitionOnly && recog.missingEvidence.isEmpty, "nothing but another day is missing")
        let produced = try #require(targets["xx-produced"])
        #expect(!produced.recognitionOnly && produced.missingEvidence == [.recall, .productive])

        for kind in [LearningCardKind.recallCheck, .scene, .speakPrompt, .sayIt] {
            let card = LearningCardCandidate(id: "\(kind)", kind: kind, conceptId: "passe-simple", evidenceKinds: [.recall, .productive])
            #expect(!LearningSlotPlanner.isEligible(card, targets: targets), "\(kind)")
            let other = LearningCardCandidate(id: "\(kind)-xx", kind: kind, conceptId: "xx-produced", evidenceKinds: [.recall, .productive])
            #expect(LearningSlotPlanner.isEligible(other, targets: targets), "\(kind) on a produced concept")
        }
        for kind in [LearningCardKind.microLesson, .meaningCheck] {
            let card = LearningCardCandidate(id: "\(kind)", kind: kind, conceptId: "passe-simple", evidenceKinds: [.recognition])
            #expect(LearningSlotPlanner.isEligible(card, targets: targets), "recognition cards still serve it")
        }
        // Offered a typed recall and a meaning check on the recognition-only concept, the planner picks recognition.
        let pick = LearningSlotPlanner.pick(
            [LearningCardCandidate(id: "a-recall", kind: .recallCheck, conceptId: "passe-simple", evidenceKinds: [.recall, .productive]),
             LearningCardCandidate(id: "b-meaning", kind: .meaningCheck, conceptId: "passe-simple", evidenceKinds: [.recognition])],
            targets: targets, session: LearningPlannerSession(), profile: LearningPlannerProfile(level: .A1))
        #expect(pick == 1)
    }

    // MARK: The mastery display

    @Test func theDisplaySaysProducedOrOnlyRecognised() {
        var concept = EngineFixtures.learning("xx-learning", mastery: 0.5)
        #expect(concept.production == .notYet && concept.production.label == nil)
        concept.proof.record([.recognition], dayKey: "2027-01-15")
        #expect(concept.production == .recognisedOnly)
        concept.proof.record([.productive], dayKey: "2027-01-16")
        #expect(concept.production == .produced)
        concept.productive = false
        #expect(concept.production == .recognitionOnly)

        func tile(_ status: LibraryConceptStatus, _ production: ConceptProduction) -> LibraryConcept {
            LibraryConcept(id: "c", name: "Name", summary: "", category: .grammar, level: .B2, status: status, mastery: 0.5,
                           passedFullLesson: false, metCards: 1, production: production)
        }
        #expect(tile(.learning, .produced).statusLine == "Learning · Used it yourself")
        #expect(tile(.learning, .recognisedOnly).statusLine == "Learning · Recognised, not yet used")
        #expect(tile(.mastered, .produced).statusLine == "Mastered", "mastery already means it was used")
        #expect(tile(.mastered, .recognitionOnly).statusLine == "Mastered · Recognition only")
        #expect(tile(.notStarted, .recognitionOnly).statusLine == "Not started · Recognition only")
        #expect(tile(.notStarted, .notYet).statusLine == "Not started")
        #expect(tile(.learning, .recognisedOnly).spoken.hasSuffix("Recognised, not yet used"))
    }

    @Test func theLibraryTileCarriesTheConceptsProduction() {
        var recog = EngineFixtures.learning("passe-simple", mastery: 0.5)
        recog.productive = false
        var produced = EngineFixtures.learning("xx-used", mastery: 0.5)
        produced.proof.record([.recall], dayKey: "2027-01-15")
        let tiles = LibraryCatalog.concepts([recog, produced], teachable: ["passe-simple", "xx-used"], passed: [], metCards: [:])
        #expect(tiles.first { $0.id == "passe-simple" }?.production == .recognitionOnly)
        #expect(tiles.first { $0.id == "xx-used" }?.production == .produced)
    }
}
