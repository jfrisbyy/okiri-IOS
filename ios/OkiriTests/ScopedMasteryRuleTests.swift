import Foundation
import Testing
@testable import Okiri

@MainActor
struct ScopedMasteryRuleTests {
    private let now = EngineFixtures.now

    @Test func anAuthorizedAnswerUsesItsTargetAndOriginalDay() throws {
        let store = AppStore(persistence: nil, languageRegistry: [.french, .synthetic("es")], allowsSyntheticLanguages: true)
        let id = "present-er-verbs"
        store.foundationContent = EngineFixtures.syntheticContent(for: [id])
        store.concepts = [EngineFixtures.earned(id)]
        store.recordConceptAnswer(conceptId: id, correct: true, evidence: [.recognition, .recall], now: now,
                                  originalDayKey: "2027-01-10")
        #expect(store.masteryNeeds(id) == [.productive, .anotherDay])
        #expect(store.switchTargetLanguage(to: "es", now: now))
        #expect(store.concept(id)?.proof.isEmpty == true)

        let later = now.addingTimeInterval(EngineFixtures.day)
        let remaining = store.recordAuthorizedPersonalConceptAnswer(
            conceptId: id, correct: true, weight: 1, evidence: [.recognition],
            targetLanguageCode: "fr", occurredAt: later, originalDayKey: "2027-01-11"
        )
        #expect(remaining == [.productive])
        #expect(store.concept(id)?.proof.isEmpty == true)

        let ungraded = store.recordAuthorizedPersonalConceptAnswer(
            conceptId: id, correct: nil, weight: 1, evidence: [.productive],
            targetLanguageCode: "fr", occurredAt: later, originalDayKey: "2027-01-11"
        )
        #expect(ungraded == [.productive])
        #expect(store.switchTargetLanguage(to: "fr", now: later))
        let french = try #require(store.concept(id))
        #expect(french.proof.recognitionDays == ["2027-01-10", "2027-01-11"])
        #expect(french.proof.productiveDays.isEmpty)
        #expect(french.lastQualifyingEvidenceAt == later)
    }

    @Test func recognitionOnlyNeedsTwoRecognitionDaysAndTheEarnLine() {
        let id = "recognition-only-fixture"
        var concept = EngineFixtures.earned(id)
        concept.productive = false
        concept.proof.record([.recognition], dayKey: "2027-01-10")
        #expect(MasteryRule.needs(concept) == [.anotherDay])
        // A typed answer on the second day is at least a recognition there (engine audit E3):
        // it books recognition proof through the entry point, and "another day" counts
        // every correct day.
        concept.applyMasteryAnswer(correct: true, weight: 1, isCheckIn: false, untested: false,
                                   evidence: [.recall, .productive], at: now.addingTimeInterval(EngineFixtures.day),
                                   dayKey: "2027-01-11")
        #expect(concept.proof.recognitionDays == ["2027-01-10", "2027-01-11"])
        #expect(concept.isProvenMastered)
        // Below the earn line with nothing held, the estimate is what is missing again.
        concept.alpha = 1
        concept.holdsMastery = false
        #expect(MasteryRule.needs(concept) == [.estimate])
    }

    @Test func aRetryCannotSetIndependentRecency() throws {
        let id = "present-er-verbs"
        var gap = EngineFixtures.gap("synthetic-grammar-gap", concept: id)
        gap.lemmaId = 13
        gap.frequencyBand = 1
        let store = EngineFixtures.store(concepts: [EngineFixtures.mastered(id)], gaps: [gap])
        store.foundationContent = EngineFixtures.syntheticContent(for: [])
        store.recordAnswer(gapId: gap.id, correct: true, format: .translation, firstTry: false,
                           isCheckIn: false, now: now)
        let afterRetry = try #require(store.concept(id))
        #expect(afterRetry.proof.isEmpty)
        #expect(afterRetry.lastQualifyingEvidenceAt == nil)
        #expect(afterRetry.alpha > 9)
        #expect(abs(afterRetry.testedObservations - 8) < 1e-9)
        #expect(store.vocabularyModel.trackedCount == 0)
        store.recordGradedAnswer(gapId: gap.id, grade: .hard, format: .translation,
                                 isCheckIn: false, now: now, firstTry: false)
        #expect(store.concept(id)?.proof.isEmpty == true)
        #expect(store.vocabularyModel.trackedCount == 0)
    }

    @Test func aPlacementSeedHasNoSignalUntilAnIndependentVerificationAnswer() throws {
        let id = "present-er-verbs"
        let store = EngineFixtures.store()
        store.foundationContent = EngineFixtures.syntheticContent(for: [id])
        let result = PlacementResult(vocabBand: 1, grammarBand: 1, estimatedLevel: .A1, isTrueBeginner: false,
                                     masteredConceptIds: [id], missedGaps: [], askedCount: 3, correctCount: 3)
        store.applyPlacement(result, isFirstRun: true, now: now)
        let seed = try #require(store.concept(id))
        #expect(seed.isProvisional)
        #expect(seed.lastQualifyingEvidenceAt == nil)

        let gap = try #require(store.gaps(forConcept: id).first)
        let when = now.addingTimeInterval(Tuning.seedVerificationDays * EngineFixtures.day)
        store.recordAnswer(gapId: gap.id, correct: true, format: .translation, firstTry: true,
                           isCheckIn: true, now: when)
        let stillProvisional = try #require(store.concept(id))
        #expect(stillProvisional.isProvisional)
        #expect(stillProvisional.lastQualifyingEvidenceAt == when)
        #expect(store.masteryNeeds(id).contains(.verification))
    }

    @Test func mergingTheSameConceptPreservesProofAndAnEarnedStampWithoutAddingCounts() {
        var account = EngineFixtures.earned("synthetic-concept")
        account.applyMasteryAnswer(correct: true, weight: 1, isCheckIn: false, untested: false,
                                   evidence: [.recognition], at: now, dayKey: "2027-01-10")
        var device = EngineFixtures.earned(account.id)
        let later = now.addingTimeInterval(EngineFixtures.day)
        device.applyMasteryAnswer(correct: true, weight: 1, isCheckIn: false, untested: false,
                                  evidence: [.recall, .productive], at: later, dayKey: "2027-01-11")
        let merged = account.mergingEvidence(from: device)
        #expect(merged.isProvenMastered)
        #expect(merged.provenAt == later)
        #expect(merged.lastQualifyingEvidenceAt == later)
        #expect(merged.testedObservations == device.testedObservations)
        #expect(merged.mergingEvidence(from: device) == merged)
    }
}
