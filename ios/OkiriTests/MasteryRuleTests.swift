//
//  MasteryRuleTests.swift
//  OkiriTests
//
//  "Mastery must be proven" (D6): correct on two different days, both
//  recognition and recall, and a productive use for grammar — enforced in one
//  place (`MasteryRule`) and booked by one entry point
//  (`AppStore.recordConceptAnswer`) whichever path the evidence came from. The
//  level follows it. Tokens, not French.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct MasteryRuleTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day

    // MARK: - The rule (pure)

    @Test func theRuleAsksForTwoDaysRecognitionRecallAndProductiveUseForGrammar() {
        var proof = MasteryProof()
        #expect(MasteryRule.missingProof(proof, category: .grammar) == [.recognition, .recall, .productive, .anotherDay])
        #expect(MasteryRule.missingProof(proof, category: .vocabulary) == [.recognition, .recall, .anotherDay],
                "only grammar asks for a productive use")
        proof.record([.recognition], dayKey: "2027-01-15")
        proof.record([.recall], dayKey: "2027-01-15")
        #expect(MasteryRule.missingProof(proof, category: .vocabulary) == [.anotherDay], "one day is not enough")
        #expect(MasteryRule.missingProof(proof, category: .grammar) == [.productive, .anotherDay])
        proof.record([.recognition], dayKey: "2027-01-16")
        #expect(MasteryRule.isProven(proof, category: .vocabulary))
        #expect(!MasteryRule.isProven(proof, category: .grammar))
        proof.record([.productive], dayKey: "2027-01-16")
        #expect(MasteryRule.isProven(proof, category: .grammar))
    }

    @Test func theLedgerDedupesDaysAndKeepsOnlyTheNewest() {
        var proof = MasteryProof()
        proof.record([.recall], dayKey: "2027-01-15")
        proof.record([.recall], dayKey: "2027-01-15")
        #expect(proof.recallDays == ["2027-01-15"])
        for d in 10...20 { proof.record([.recognition], dayKey: "2027-01-\(d)") }
        #expect(proof.recognitionDays.count == max(Tuning.masteryProofMinDays, Tuning.masteryProofDaysKept))
        #expect(proof.recognitionDays.last == "2027-01-20")
        proof.record([.productive], dayKey: "")
        #expect(proof.productiveDays.isEmpty, "no day key, no proof")
    }

    @Test func formatsMapToTheProofTheyShow() {
        for format in [AnswerFormat.multipleChoice, .trueFalse, .match, .probe] {
            #expect(Tuning.masteryEvidence(for: format) == [.recognition])
        }
        #expect(Tuning.masteryEvidence(for: .arrange) == [.recall])
        #expect(Tuning.masteryEvidence(for: .fillBlank) == [.recall, .productive], "a typed answer is a productive use")
        #expect(Tuning.masteryEvidence(for: .translation) == [.recall, .productive])
        #expect(Tuning.masteryEvidence(for: .speaking).isEmpty && Tuning.masteryEvidence(for: .converse).isEmpty,
                "free speech proves only through the transcript match or the scene judge")
        #expect(Tuning.masteryRequiresProductiveUse(.grammar))
        #expect(!Tuning.masteryRequiresProductiveUse(.vocabulary) && !Tuning.masteryRequiresProductiveUse(.register))
        #expect(!Tuning.countsTowardLevel(.pronunciation), "D8: pronunciation stays out of the level")
        #expect(Tuning.countsTowardLevel(.grammar) && Tuning.countsTowardLevel(.phrasing))
    }

    @Test func masteredNeedsTheEstimateNoSeedAndTheProof() {
        var concept = EngineFixtures.mastered("c1", category: .vocabulary)
        // The engine's belief needs `minObservations`; the earn line asks for more.
        concept.observationCount = Tuning.masteryEarnMinObservations - 1
        #expect(concept.state == .mastered && !concept.isProvenMastered, "believed is not proven")
        #expect(MasteryRule.needs(concept) == [.estimate, .recognition, .recall, .anotherDay],
                "the engine believes it, but the earn line wants \(Tuning.masteryEarnMinObservations) answered observations, not \(concept.observationCount)")
        concept.observationCount = Tuning.masteryEarnMinObservations
        #expect(MasteryRule.needs(concept) == [.recognition, .recall, .anotherDay])
        concept.proof.record([.recognition, .recall], dayKey: "2027-01-15")
        concept.proof.record([.recognition], dayKey: "2027-01-16")
        #expect(concept.isProvenMastered)
        concept.isProvisional = true
        #expect(!concept.isProvenMastered && MasteryRule.needs(concept) == [.verification])
        var learning = EngineFixtures.learning("c2", mastery: 0.5, category: .vocabulary)
        learning.proof = concept.proof
        #expect(!learning.isProvenMastered && MasteryRule.needs(learning) == [.estimate])
    }

    @Test func theProofSurvivesARoundTripAndAnOldSaveDecodesWithoutIt() throws {
        var concept = EngineFixtures.mastered("c1")
        concept.proof.record([.recognition, .recall, .productive], dayKey: "2027-01-15")
        concept.provenAt = now
        let data = try JSONEncoder().encode(concept)
        let back = try JSONDecoder().decode(Concept.self, from: data)
        #expect(back.proof == concept.proof && back.provenAt == concept.provenAt)
        var object = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        object.removeValue(forKey: "proof")
        object.removeValue(forKey: "provenAt")
        let old = try JSONDecoder().decode(Concept.self, from: JSONSerialization.data(withJSONObject: object))
        #expect(old.proof.isEmpty && old.provenAt == nil)
    }

    // MARK: - The store books proof from graded evidence only

    /// A store teaching exactly these concepts (synthetic content).
    private func store(_ ids: [String]) -> AppStore {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: ids, itemsEach: 4)
        s.gaps = s.foundationContent(now)
        return s
    }

    private func firstGap(_ s: AppStore, _ conceptId: String, _ n: Int = 0) throws -> String {
        let gaps = s.gaps(forConcept: conceptId).sorted { $0.id < $1.id }
        return try #require(gaps.indices.contains(n) ? gaps[n].id : nil)
    }

    @Test func aSwipeOrAnyFormatlessReviewProvesNothing() throws {
        let s = store(["everyday-vocab"])
        let gap = try firstGap(s, "everyday-vocab")
        for d in 0..<4 {
            for _ in 0..<3 { s.recordReview(gapId: gap, correct: true, now: now.addingTimeInterval(Double(d) * day)) }
        }
        let concept = try #require(s.concept("everyday-vocab"))
        #expect(concept.state == .mastered, "the engine believes it")
        #expect(concept.proof.isEmpty && !concept.isProvenMastered, "but nothing was shown in a graded format")
        #expect(s.certifiedLevel == .A1 && s.provenConceptIds.isEmpty)
    }

    @Test func untestedEvidenceAndMissesNeverProve() {
        let s = store(["everyday-vocab"])
        s.recordConceptAnswer(conceptId: "everyday-vocab", correct: true, untested: true,
                              evidence: [.recognition], now: now)
        s.recordConceptAnswer(conceptId: "everyday-vocab", correct: false, evidence: [.recall], now: now)
        s.recordSpeakingEvidence(conceptId: "everyday-vocab", correct: true, now: now)
        #expect(s.concept("everyday-vocab")?.proof.isEmpty == true)
    }

    @Test func theLessonPathProvesAndLevelsUpThroughRecordAnswer() throws {
        let s = store(["present-er-verbs", "everyday-vocab"])
        // Day 1: recognition and typed answers on each; day 2: the same again. Six answers a
        // day, so the two days together carry the answered weight the earn line asks for
        // (`Tuning.masteryEarnMinObservations`).
        let formats: [AnswerFormat] = [.multipleChoice, .fillBlank, .translation, .multipleChoice, .fillBlank, .translation]
        for d in 0..<2 {
            let when = now.addingTimeInterval(Double(d) * day)
            for cid in ["present-er-verbs", "everyday-vocab"] {
                for (n, format) in formats.enumerated() {
                    s.recordAnswer(gapId: try firstGap(s, cid, n % 4), correct: true, format: format,
                                   firstTry: true, isCheckIn: false, now: when)
                }
            }
        }
        #expect(s.concept("present-er-verbs")?.isProvenMastered == true)
        #expect(s.concept("everyday-vocab")?.isProvenMastered == true)
        #expect(s.certifiedLevel == .A2)
        let event = try #require(s.pendingLevelUp)
        #expect(event.from == .A1 && event.to == .A2)
        #expect(s.concept("present-er-verbs")?.provenAt == now.addingTimeInterval(day))
    }

    @Test func grammarWithoutAProductiveUseIsNotMasteredButVocabularyIs() throws {
        let s = store(["present-er-verbs", "everyday-vocab"])
        for d in 0..<2 {
            let when = now.addingTimeInterval(Double(d) * day)
            for cid in ["present-er-verbs", "everyday-vocab"] {
                // Six answers a day (recognition and arranged recall, never a typed use) so the
                // answered weight reaches the earn line's floor.
                for n in 0..<6 {
                    s.recordAnswer(gapId: try firstGap(s, cid, n % 4), correct: true,
                                   format: n % 3 == 0 ? .multipleChoice : .arrange,
                                   firstTry: true, isCheckIn: false, now: when)
                }
            }
        }
        let grammar = try #require(s.concept("present-er-verbs"))
        #expect(grammar.state == .mastered && !grammar.isProvenMastered)
        #expect(MasteryRule.needs(grammar) == [.productive])
        #expect(s.concept("everyday-vocab")?.isProvenMastered == true)
        #expect(s.certifiedLevel == .A1, "the band waits for the grammar concept's productive use")
        // A correct use in a Talk or Text scene supplies it (Say it no longer can: pass 3).
        s.recordProductiveUse(conceptId: "present-er-verbs", correct: true, weight: Tuning.sceneUseEvidenceWeight,
                              now: now.addingTimeInterval(2 * day))
        #expect(s.concept("present-er-verbs")?.isProvenMastered == true && s.certifiedLevel == .A2)
    }

    @Test func thePathsMixFreely() throws {
        // Recognition in a lesson on day 1, a feed recall check on day 2, a scene on day 2.
        let s = store(["present-er-verbs"])
        for n in 0..<2 {
            s.recordAnswer(gapId: try firstGap(s, "present-er-verbs", n), correct: true, format: .multipleChoice,
                           firstTry: true, isCheckIn: false, now: now)
        }
        let next = now.addingTimeInterval(day)
        s.recordAnswer(gapId: try firstGap(s, "present-er-verbs", 2), correct: true, format: .arrange,
                       firstTry: true, isCheckIn: false, now: next)
        s.recordSceneJudgement(.correctUse(form: "x", confirmedByModel: false), conceptId: "present-er-verbs", now: next)
        // The earn line is 0.85 on at least `Tuning.masteryEarnMinObservations` of answered
        // weight, so the estimate needs a good run more right answers.
        for _ in 0..<12 {
            s.recordConceptCheck(conceptId: "present-er-verbs", format: .multipleChoice, correct: true, now: next)
        }
        let concept = try #require(s.concept("present-er-verbs"))
        #expect(concept.proof.has(.recognition) && concept.proof.has(.recall) && concept.proof.has(.productive))
        #expect(concept.isProvenMastered, "\(MasteryRule.needs(concept))")
    }

    @Test func aSlipAfterMasteryReopensTheSkillButKeepsTheLevel() {
        let s = store(["everyday-vocab"])
        EngineFixtures.prove(s, "everyday-vocab", from: now)
        let proven = s.concept("everyday-vocab")?.provenAt
        #expect(proven != nil && s.certifiedLevel == .A2)
        s.acknowledgeLevelUp()
        for _ in 0..<6 {
            s.recordConceptAnswer(conceptId: "everyday-vocab", correct: false, now: now.addingTimeInterval(2 * day))
        }
        #expect(s.concept("everyday-vocab")?.isProvenMastered == false, "it reads as unmastered again")
        #expect(s.feedProvingTargets(now: now.addingTimeInterval(2 * day)).map(\.conceptId) == ["everyday-vocab"],
                "and the feed works on it again")
        #expect(s.concept("everyday-vocab")?.provenAt == proven)
        #expect(s.certifiedLevel == .A2 && s.pendingLevelUp == nil, "the level it earned is kept")
    }

    // MARK: - Wave 2: earned, slips visibly, comes back (hysteresis)

    @Test func theHysteresisLinesAreOrdered() {
        #expect(Tuning.masterySlipThreshold < Tuning.masteryThreshold && Tuning.masteryThreshold < Tuning.masteryEarnThreshold,
                "slip line < the engine's belief < the earn line")
        #expect(Tuning.masteryEarnThreshold >= 0.85 - 1e-9, "earned at roughly 85%")
        #expect(Tuning.masterySlipMinAnswers >= 3, "one or two misses never cause slipping")
    }

    @Test func oneOrTwoMissesNeverTakeMasteryAwayEvenOnCheckIns() {
        let s = store(["everyday-vocab"])
        EngineFixtures.prove(s, "everyday-vocab", from: now)
        #expect(s.concept("everyday-vocab")?.masteryStatus == .mastered)
        // Two missed check-ins at double weight: the old rule dropped mastery on the first.
        for k in 1...2 {
            s.recordConceptAnswer(conceptId: "everyday-vocab", correct: false, isCheckIn: true,
                                  now: now.addingTimeInterval(Double(2 + k) * day))
            let c = s.concept("everyday-vocab")!
            #expect(c.isProvenMastered, "miss \(k): estimate \(c.mastery) is held")
            #expect(c.masteryStatus == .mastered && c.slippedAt == nil)
        }
        let c = s.concept("everyday-vocab")!
        #expect(c.mastery < Tuning.masterySlipThreshold, "held below the slip line: too few answers since the earn line to slip")
        #expect(c.state == .learning && c.lapsedAt != nil, "while the engine's own belief re-checks the skill quietly")
        #expect(s.libraryConcepts.first { $0.id == "everyday-vocab" }?.status == .mastered, "the Library still says mastered")
    }

    @Test func itSlipsOnlyBelowTheSlipLineAfterEnoughAnswersAndShowsAsNeedingARefresh() {
        let s = store(["everyday-vocab"])
        EngineFixtures.prove(s, "everyday-vocab", from: now)
        let proven = s.concept("everyday-vocab")?.provenAt
        s.acknowledgeLevelUp()
        let when = now.addingTimeInterval(3 * day)
        var slippedAfter: Int? = nil
        for k in 1...12 where slippedAfter == nil {
            s.recordConceptAnswer(conceptId: "everyday-vocab", correct: false, now: when.addingTimeInterval(Double(k)))
            if s.concept("everyday-vocab")?.isProvenMastered == false { slippedAfter = k }
        }
        #expect(slippedAfter != nil, "twelve misses in a row make it slip")
        #expect((slippedAfter ?? 0) >= Tuning.masterySlipMinAnswers)
        let c = s.concept("everyday-vocab")!
        #expect(c.mastery < Tuning.masterySlipThreshold)
        #expect(c.masteryStatus == .slipping, "the learner sees it as needing a refresh")
        #expect(c.lapsedAt != nil && c.slippedAt != nil, "the planner reads it as lapsed")
        #expect(c.provenAt == proven, "the stamp is kept")
        #expect(s.provenConceptIds.contains("everyday-vocab"), "a slipping concept still counts toward the level it earned")
        #expect(s.certifiedLevel == .A2 && s.pendingLevelUp == nil, "the level never drops")
        #expect(s.feedProvingTargets(now: when.addingTimeInterval(day)).map(\.conceptId) == ["everyday-vocab"],
                "the feed brings it back")
    }

    @Test func itComesBackAtTheEarnLineWithoutAFreshSecondDay() {
        let s = store(["everyday-vocab"])
        EngineFixtures.prove(s, "everyday-vocab", from: now)
        let when = now.addingTimeInterval(3 * day)
        for k in 0..<8 { s.recordConceptAnswer(conceptId: "everyday-vocab", correct: false, now: when.addingTimeInterval(Double(k))) }
        #expect(s.concept("everyday-vocab")?.masteryStatus == .slipping)
        let daysBefore = s.concept("everyday-vocab")!.proof.correctDays
        // Consistent again, all on ONE day.
        var k = 0
        while s.concept("everyday-vocab")?.meetsEarnLine == false && k < 40 {
            k += 1
            #expect(s.concept("everyday-vocab")?.isProvenMastered == false, "not before the earn line")
            s.recordConceptAnswer(conceptId: "everyday-vocab", correct: true, evidence: [.recognition],
                                  now: when.addingTimeInterval(3_600 + Double(k)))
        }
        let back = s.concept("everyday-vocab")!
        #expect(back.isProvenMastered && back.masteryStatus == .mastered)
        #expect(back.proof.correctDays.count <= daysBefore.count + 1, "no new second day was asked")
        #expect(back.lapsedAt == nil && back.slippedAt == nil)
    }

    @Test func aProvisionalSeedHoldsNothing() {
        let s = store(["everyday-vocab"])
        s.concepts = s.concepts.map { c in
            guard c.id == "everyday-vocab" else { return c }
            var seeded = EngineFixtures.mastered(c.id, category: c.category, level: c.cefrLevel)
            seeded.isProvisional = true
            return seeded
        }
        s.recordConceptAnswer(conceptId: "everyday-vocab", correct: false, isCheckIn: true, now: now)
        let c = s.concept("everyday-vocab")!
        #expect(!c.holdsMastery && !c.isProvenMastered, "a placement guess is never held")
        #expect(c.lapsedAt == nil && c.slippedAt == nil && c.masteryStatus == .learning)
    }

    @Test func aSaveFromBeforeTheHysteresisKeepsItsMastery() throws {
        let s = store(["everyday-vocab"])
        EngineFixtures.prove(s, "everyday-vocab", from: now)
        var c = try #require(s.concept("everyday-vocab"))
        // Mastered under the old 0.75 line, below the new earn line.
        c.alpha = 4
        c.beta = 1
        let encoder = JSONEncoder()
        var json = try #require(try JSONSerialization.jsonObject(with: encoder.encode(c)) as? [String: Any])
        json["holdsMastery"] = nil
        json["answersSinceEarnLine"] = nil
        let old = try JSONDecoder().decode(Concept.self, from: JSONSerialization.data(withJSONObject: json))
        #expect(old.holdsMastery && old.isProvenMastered, "an update never shows a learner's skills as slipping overnight")
        let round = try JSONDecoder().decode(Concept.self, from: encoder.encode(old))
        #expect(round == old)
        // A concept that had already slipped stays slipping across a save.
        var slipped = old
        slipped.holdsMastery = false
        let kept = try JSONDecoder().decode(Concept.self, from: encoder.encode(slipped))
        #expect(!kept.holdsMastery && kept.masteryStatus == .slipping)
    }

    @Test func aSlipEarnsOneNeedsARefreshCardAndTheLibraryShowsIt() {
        let s = store(["everyday-vocab"])
        EngineFixtures.prove(s, "everyday-vocab", from: now)
        let when = now.addingTimeInterval(3 * day)
        for k in 0..<8 { s.recordConceptAnswer(conceptId: "everyday-vocab", correct: false, now: when.addingTimeInterval(Double(k))) }
        let snapshot = s.feedPracticeSnapshot(now: when.addingTimeInterval(day))
        #expect(snapshot.slippingConcepts.map(\.id) == ["everyday-vocab"])
        let moments = FeedPractice.progressMoments(snapshot, levelBaseline: nil)
        let slipping = moments.filter { if case .conceptSlipping = $0 { return true } else { return false } }
        #expect(slipping.count == 1)
        let item = FeedPractice.progressItems(snapshot, levelBaseline: nil, language: .french)
            .first { $0.id.hasPrefix("progress:slipping:") }
        #expect(item?.id == "progress:slipping:everyday-vocab:\(s.dayKey(when))", "one card per slip")
        #expect(item?.progress?.headline == "Needs a refresh")
        #expect(item?.progress?.offersPath == true)
        #expect(!(item?.progress?.detail.lowercased().contains("slipp") ?? true), "never told they are getting worse")
        #expect(!(snapshot.masteredConcepts.contains { $0.id == "everyday-vocab" }))
        // After the window the card no longer comes.
        let late = s.feedPracticeSnapshot(now: when.addingTimeInterval(Double(Tuning.feedProgressSlippingDays + 1) * day))
        #expect(!FeedPractice.progressMoments(late, levelBaseline: nil).contains { if case .conceptSlipping = $0 { return true } else { return false } })

        let row = s.libraryConcepts.first { $0.id == "everyday-vocab" }
        #expect(row?.status == .slipping && row?.statusLine == "Needs a refresh")
        #expect(LibraryConceptFilter.chips(for: s.libraryConcepts).contains(.slipping))
        #expect(!LibraryConceptFilter.chips(for: []).contains(.slipping), "no empty chip while nothing slipped")
        #expect(LibraryCatalog.filter(s.libraryConcepts, by: .slipping).map(\.id) == ["everyday-vocab"])
    }

    @Test func pronunciationStaysOutOfTheLevel() {
        let s = store(["everyday-vocab", "guttural-r"])
        #expect(s.concept("guttural-r")?.category == .pronunciation)
        #expect(s.authoredConceptsByBand[.A1] == ["everyday-vocab"], "D8: pronunciation is not required")
        EngineFixtures.prove(s, "everyday-vocab", from: now)
        #expect(s.certifiedLevel == .A2)
    }

    @Test func aSeedVerifiedByItsCheckInsCountsOnlyWithTheProof() {
        let s = store(["everyday-vocab"])
        s.concepts = s.concepts.map { c in
            guard c.id == "everyday-vocab" else { return c }
            var seeded = EngineFixtures.mastered(c.id, category: c.category, level: c.cefrLevel)
            seeded.isProvisional = true
            return seeded
        }
        #expect(!s.provenConceptIds.contains("everyday-vocab"), "a placement guess is not mastery")
        for d in 0..<Tuning.seedVerificationPasses {
            let when = now.addingTimeInterval(Double(d) * Tuning.seedVerificationDays * day)
            s.recordConceptAnswer(conceptId: "everyday-vocab", correct: true, isCheckIn: true,
                                  evidence: d == 0 ? [.recall] : [.recognition], now: when)
            s.recordCheckIn(conceptId: "everyday-vocab", passed: true, now: when)
        }
        #expect(s.concept("everyday-vocab")?.isProvisional == false)
        #expect(s.concept("everyday-vocab")?.isProvenMastered == true)
        #expect(s.certifiedLevel == .A2 && s.pendingLevelUp?.to == .A2, "verification can complete the rule")
    }

    // MARK: - Weights: trust is spent on counting, never on the weight

    @Test func theNewEvidenceWeightsCanReachMastery() {
        let floor = Tuning.masteryReachableWeightFloor
        #expect(Tuning.sceneUseEvidenceWeight > floor)
        #expect(Tuning.formatEvidenceWeight(.multipleChoice) > floor, "a concept-linked quick check")
        #expect(Tuning.formatEvidenceWeight(.fillBlank) * Tuning.easyItemEvidenceWeight > floor, "a recall check on an easy item")
    }
}
