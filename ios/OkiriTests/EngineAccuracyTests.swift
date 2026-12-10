//
//  EngineAccuracyTests.swift
//  OkiriTests
//
//  Engine accuracy audit (phase B, session 5): pins the behaviour the engine was
//  changed to on purpose — the scheduler's spacing credit (B1), the mastery rule's
//  guess correction, earn floor, sittings and hold patience (B2, B3, B9, E3), the
//  level estimate (C4-C6), placement scoring and stopping (C1-C3), review order,
//  due counts and the gap badge (B6, B8, B13), and the taste rules (A1-A6).
//  Every expected number derives from `Tuning`. Tokens, not French.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
@Suite("Engine accuracy")
struct EngineAccuracyTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day

    // MARK: - Scheduler (audit B1)

    // audit B1: growth is credited by how much was forgotten, not by the answer alone.
    @Test func aSecondCorrectAnswerAMinuteLaterLeavesStabilityAloneButOneAtTheDueDateGrows() {
        let first = FSRS.makeInitialState(grade: .good, now: now)
        let quick = FSRS.review(state: first, grade: .good, now: now.addingTimeInterval(60))
        #expect(quick.stability >= first.stability, "a success never lowers stability")
        #expect(quick.stability <= first.stability * 1.01, "a repeat a minute later is within 1 %")
        let atDue = FSRS.review(state: first, grade: .good, now: first.dueAt)
        #expect(atDue.stability > first.stability * 1.3, "a review at its due date still grows by more than 30 %")
    }

    // audit B1: below the minimum interval both outcomes used to land on the same floor.
    @Test func aSuccessHalfWayToDueIsScheduledLaterThanAMissEvenWhenStabilityIsBelowTheMinimumInterval() throws {
        var state = FSRS.makeInitialState(grade: .again, now: now)
        for _ in 0..<6 { state = FSRS.review(state: state, grade: .again, now: state.dueAt) }
        try #require(state.stability < Tuning.fsrsMinIntervalDays, "built by repeated misses")
        let last = try #require(state.lastReviewAt)
        let halfway = last.addingTimeInterval(state.dueAt.timeIntervalSince(last) / 2)
        let good = FSRS.review(state: state, grade: .good, now: halfway)
        let again = FSRS.review(state: state, grade: .again, now: halfway)
        #expect(good.dueAt > again.dueAt)
    }

    // audit B1
    @Test func spacingCreditIsZeroRightAfterAReviewOneAtTheRequestedRetentionAndMonotoneBetween() {
        let retention = Tuning.fsrsRequestRetention
        #expect(FSRS.spacingCredit(retrievability: 1.0) == 0)
        #expect(FSRS.spacingCredit(retrievability: retention) == 1)
        #expect(FSRS.spacingCredit(retrievability: retention - 0.2) == 1, "below the due line the credit stays at 1")
        let steps = 40
        var previous = FSRS.spacingCredit(retrievability: 1.0)
        for i in 1...steps {
            let r = 1 - (1 - retention) * Double(i) / Double(steps)
            let credit = FSRS.spacingCredit(retrievability: r)
            #expect(credit >= previous, "monotone as recall falls")
            #expect(credit >= 0 && credit <= 1)
            previous = credit
        }
        let middle = FSRS.spacingCredit(retrievability: (1 + retention) / 2)
        #expect(middle > 0 && middle < 1)
    }

    // MARK: - Mastery (audit B2, B3, B9, E3)

    // audit B2: a guessable correct answer counts for the share knowledge explains; a miss for its rarity.
    @Test func guessCorrectionScalesCorrectAnswersAndMissesAndDoesNotCompoundWithACheckInMiss() {
        let start = EngineFixtures.concept("c1", alpha: 3, beta: 2)
        let line = Tuning.masteryEarnThreshold
        let weight = 0.8
        let decayedAlpha = 1 + (start.alpha - 1) * Tuning.evidenceRecency
        let decayedBeta = 1 + (start.beta - 1) * Tuning.evidenceRecency
        func answered(correct: Bool, guess: Double, checkIn: Bool = false) -> Concept {
            var c = start
            c.applyMasteryAnswer(correct: correct, weight: weight, isCheckIn: checkIn, untested: false,
                                 evidence: [.recognition], at: now, dayKey: "2027-01-10", guessRate: guess)
            return c
        }
        let guessed = answered(correct: true, guess: 0.25)
        #expect(abs(guessed.alpha - (decayedAlpha + weight * line / (line + (1 - line) * 0.25))) < 1e-12)
        #expect(abs(guessed.beta - decayedBeta) < 1e-12)
        #expect(abs(guessed.observationCount - (start.observationCount + weight)) < 1e-12, "observations grow by the raw weight")
        let plain = answered(correct: true, guess: 0)
        #expect(abs(plain.alpha - (decayedAlpha + weight)) < 1e-12)
        #expect(guessed.alpha < plain.alpha)

        let missed = answered(correct: false, guess: 0.5)
        #expect(abs(missed.beta - (decayedBeta + 2 * weight)) < 1e-12)
        #expect(abs(missed.alpha - decayedAlpha) < 1e-12)

        let checkIn = answered(correct: false, guess: 0.25, checkIn: true)
        #expect(abs(checkIn.beta - (decayedBeta + Tuning.checkInMissWeight * weight)) < 1e-12)
        let compounded = decayedBeta + Tuning.checkInMissWeight * weight / (1 - 0.25)
        #expect(checkIn.beta < compounded, "the check-in weight and the guess correction do not multiply")
    }

    // audit B2: with no stated rate, recognition-only evidence is read as guessable.
    @Test func withoutAStatedGuessRateRecognitionEvidenceIsGuessableAndTypedEvidenceIsNot() {
        let start = EngineFixtures.concept("c1", alpha: 3, beta: 2)
        let line = Tuning.masteryEarnThreshold
        let weight = 1.0
        let decayedAlpha = 1 + (start.alpha - 1) * Tuning.evidenceRecency
        var recognised = start
        recognised.applyMasteryAnswer(correct: true, weight: weight, isCheckIn: false, untested: false,
                                      evidence: [.recognition], at: now, dayKey: "2027-01-10")
        let g = Tuning.masteryRecognitionGuessRate
        #expect(abs(recognised.alpha - (decayedAlpha + weight * line / (line + (1 - line) * g))) < 1e-12)
        var typed = start
        typed.applyMasteryAnswer(correct: true, weight: weight, isCheckIn: false, untested: false,
                                 evidence: [.recall, .productive], at: now, dayKey: "2027-01-10")
        #expect(abs(typed.alpha - (decayedAlpha + weight)) < 1e-12)
    }

    // audit B2: the earn line needs more answered weight than the engine's own belief.
    @Test func theEarnLineNeedsTheEarnFloorOfAnsweredWeightWhileTheEngineBeliefDoesNot() {
        #expect(Tuning.masteryEarnMinObservations - 0.5 >= Tuning.minObservations)
        var c = EngineFixtures.mastered("c1")
        #expect(c.mastery >= Tuning.masteryEarnThreshold)
        c.observationCount = Tuning.masteryEarnMinObservations - 0.5
        #expect(!c.meetsEarnLine)
        #expect(c.state == .mastered, "the engine's belief keeps its lower floor")
        c.observationCount = Tuning.masteryEarnMinObservations
        #expect(c.meetsEarnLine)
        #expect(c.state == .mastered)
    }

    // audit B9: 23:55 and 00:05 are one sitting; thirteen hours apart are two.
    @Test func answersEitherSideOfMidnightAreOneSittingAndThirteenHoursApartAreTwo() {
        var c = EngineFixtures.concept("c1", category: .vocabulary)
        let t0 = now
        c.applyMasteryAnswer(correct: true, weight: 1, isCheckIn: false, untested: false,
                             evidence: [.recognition], at: t0, dayKey: "2027-01-10")
        c.applyMasteryAnswer(correct: true, weight: 1, isCheckIn: false, untested: false,
                             evidence: [.recall, .productive], at: t0.addingTimeInterval(600), dayKey: "2027-01-11")
        #expect(c.proof.correctDays.count == 1, "ten minutes later across midnight is not another day")
        #expect(c.proof.has(.recognition) && c.proof.has(.recall), "both kinds are booked, on the earlier day")
        #expect(c.proof.recallDays == ["2027-01-10"])
        let spaced = Tuning.masteryProofMinSpacing + 3_600
        c.applyMasteryAnswer(correct: true, weight: 1, isCheckIn: false, untested: false,
                             evidence: [.recall], at: t0.addingTimeInterval(spaced), dayKey: "2027-01-11")
        #expect(c.proof.correctDays == ["2027-01-10", "2027-01-11"], "13 h after the first books the second day")
    }

    // audit B3: a held, proven concept below the engine's line slips only after the patience, not before.
    @Test func heldMasteryBelowTheEngineLineSlipsOnTheTenthGradedAnswerNotBefore() {
        var c = EngineFixtures.provenMastered("c1")
        c.settleMasteryHold(wasMastered: false, graded: false, now: now)
        #expect(c.holdsMastery && c.isProvenMastered, "set up: proven and held")
        c.alpha = 7.5
        c.beta = 3.5
        let patience = Tuning.masteryHoldPatienceAnswers
        for i in 0..<patience {
            let correct = i % 3 != 2   // about 70 % right keeps the estimate between the two lines
            c.applyMasteryAnswer(correct: correct, weight: 1, isCheckIn: false, untested: false,
                                 evidence: [.recall, .productive], at: now.addingTimeInterval(Double(i) * 60),
                                 dayKey: "2027-01-10", guessRate: 0)
            #expect(c.mastery >= Tuning.masterySlipThreshold && c.mastery < Tuning.masteryThreshold,
                    "the setup stays between the slip line and the engine's line (answer \(i + 1))")
            if i < patience - 1 {
                #expect(c.holdsMastery && c.isProvenMastered, "still held after \(i + 1) graded answers")
            }
        }
        #expect(!c.holdsMastery, "the \(patience)th answer below the engine's line lets it slip")
        #expect(!c.isProvenMastered && c.slippedAt != nil)
    }

    // audit B3: the owner's rule, one or two misses never take mastery away.
    @Test func twoMissesOnAFreshlyProvenConceptWithAmpleEvidenceNeverUnMasterIt() {
        for checkIn in [false, true] {
            var c = EngineFixtures.provenMastered("c1")
            c.settleMasteryHold(wasMastered: false, graded: false, now: now)
            #expect(c.isProvenMastered)
            for i in 0..<2 {
                c.applyMasteryAnswer(correct: false, weight: 1, isCheckIn: checkIn, untested: false,
                                     evidence: [], at: now.addingTimeInterval(Double(i) * 60), dayKey: "2027-01-10")
                #expect(c.isProvenMastered, "miss \(i + 1) (check-in \(checkIn)) does not un-master it")
            }
            #expect(c.holdsMastery && c.slippedAt == nil)
        }
    }

    // audit E3: a recognition-only concept is proven by recognising it; typing it counts.
    @Test func aTypedAnswerOnARecognitionOnlyConceptBooksARecognitionDayAndTwoDaysComplete() {
        var c = EngineFixtures.concept("c1", category: .grammar)
        c.productive = false
        c.applyMasteryAnswer(correct: true, weight: 1, isCheckIn: false, untested: false,
                             evidence: [.recall, .productive], at: now, dayKey: "2027-01-10")
        #expect(c.proof.recognitionDays == ["2027-01-10"], "a typed answer books a recognition day")
        #expect(MasteryRule.missingProof(c.proof, category: c.category, productive: false) == [.anotherDay])
        c.applyMasteryAnswer(correct: true, weight: 1, isCheckIn: false, untested: false,
                             evidence: [.recall, .productive], at: now.addingTimeInterval(2 * Tuning.masteryProofMinSpacing),
                             dayKey: "2027-01-11")
        #expect(c.proof.correctDays.count == 2)
        #expect(MasteryRule.missingProof(c.proof, category: c.category, productive: false).isEmpty)
    }

    // MARK: - Level (audit C4, C5, C6)

    // audit C4: easy material answered well for ever is not evidence of a higher level.
    @Test func manyCorrectAnswersOnItemsOfABandNeverCarryAbilityPastThatBandsCentre() {
        let centre = Tuning.placementTheta(for: .A1)
        let independences: [AbilityEstimate.Independence] = [.spaced, .cold, .justTaught, .sameSitting]
        for independence in independences {
            for start in [centre, centre - 1.5] {
                var theta = start
                var peak = -Double.infinity
                for _ in 0..<500 {
                    theta = AbilityEstimate.updated(theta: theta, correct: true, level: .A1,
                                                    difficulty: Tuning.irtDifficulty(for: .A1), independence: independence)
                    peak = max(peak, theta)
                }
                #expect(peak <= centre + 1e-12, "\(independence) from \(start)")
            }
        }
    }

    // audit C5: a learner over-placed at B1 comes down on cold misses, without a near-guessing run.
    @Test func fifteenColdMissesAtTheBandCentreBringAB1LearnerDownToA2OrLower() {
        var theta = Tuning.placementTheta(for: .B1)
        var level = ConceptSelector.level(forTheta: theta, previous: nil)
        #expect(level == .B1)
        for _ in 0..<15 {
            theta = AbilityEstimate.updated(theta: theta, correct: false, level: .B1,
                                            difficulty: Tuning.irtDifficulty(for: .B1), independence: .cold)
            level = ConceptSelector.level(forTheta: theta, previous: level)
        }
        #expect(level.order <= CEFRLevel.A2.order, "θ=\(theta) reads \(level)")
    }

    // audit C5: gain and loss are symmetric around the expected rate. (At the centre itself a hit is
    // clamped to the centre, so the cancellation is read just below it, where nothing is clamped.)
    @Test func aHitAndAMissAtTheExpectedRateCancelOnAverage() {
        let band = CEFRLevel.B1
        let centre = AbilityEstimate.centre(of: band)
        #expect(abs(AbilityEstimate.expectedSuccess(theta: centre, band: band) - Tuning.abilityTargetSuccess) < 1e-9)
        for offset in [-0.3, -0.1] {
            let theta = centre + offset
            let p = AbilityEstimate.expectedSuccess(theta: theta, band: band)
            let hit = AbilityEstimate.updated(theta: theta, correct: true, level: band, difficulty: 0)
            let miss = AbilityEstimate.updated(theta: theta, correct: false, level: band, difficulty: 0)
            let gain = hit - theta, loss = theta - miss
            #expect(gain > 0 && loss > 0)
            #expect(abs(p * gain - (1 - p) * loss) < 1e-9, "expected move is 0 at θ = centre + \(offset)")
        }
    }

    // audit C6
    @Test func aFreshStoreReadsA1() {
        let s = EngineFixtures.store()
        #expect(s.abilityTheta == Tuning.defaultAbilityTheta)
        #expect(s.learnerLevel == .A1)
        #expect(ConceptSelector.level(forTheta: Tuning.defaultAbilityTheta) == .A1)
    }

    /// A store holding one A2 concept and one practised A2 gap whose schedule is known.
    private func reviewStore(theta: Double) -> (store: AppStore, lastReview: Date, due: Date) {
        let last = now
        let state = FsrsState(stability: 5, difficulty: 5, reps: 3, lapses: 0,
                              lastReviewAt: last, dueAt: last.addingTimeInterval(5 * day))
        let g = EngineFixtures.gap("g1", concept: "c1", level: .A2, due: state.dueAt, reviewCount: 3,
                                   lastReviewed: last, fsrs: state)
        let s = EngineFixtures.store(concepts: [EngineFixtures.concept("c1", level: .A2)], gaps: [g], theta: theta)
        return (s, last, state.dueAt)
    }

    // audit C5: how independent an answer was decides how much it says about the level.
    @Test func aSameSittingRepeatMovesAbilityLessThanASpacedReviewOfTheSameItem() {
        let start = -0.8
        let spaced = reviewStore(theta: start)
        spaced.store.recordAnswer(gapId: "g1", correct: true, format: .multipleChoice, firstTry: true,
                                  isCheckIn: false, now: spaced.due)
        let repeated = reviewStore(theta: start)
        repeated.store.recordAnswer(gapId: "g1", correct: true, format: .multipleChoice, firstTry: true,
                                    isCheckIn: false, now: repeated.lastReview.addingTimeInterval(60))
        let spacedMove = abs(spaced.store.abilityTheta - start)
        let repeatMove = abs(repeated.store.abilityTheta - start)
        #expect(spacedMove > 0)
        #expect(repeatMove < spacedMove)
        #expect(abs(repeatMove - Tuning.abilitySameSittingWeight * spacedMove) < 1e-9)
    }

    // audit C5
    @Test func aCheckInMissMovesAbilityMoreThanAnOrdinaryMiss() {
        let start = -0.8
        let ordinary = reviewStore(theta: start)
        ordinary.store.recordAnswer(gapId: "g1", correct: false, format: .multipleChoice, firstTry: true,
                                    isCheckIn: false, now: ordinary.due)
        let checkIn = reviewStore(theta: start)
        checkIn.store.recordAnswer(gapId: "g1", correct: false, format: .multipleChoice, firstTry: true,
                                   isCheckIn: true, now: checkIn.due)
        let ordinaryMove = abs(ordinary.store.abilityTheta - start)
        let checkInMove = abs(checkIn.store.abilityTheta - start)
        #expect(ordinaryMove > 0)
        #expect(checkInMove > ordinaryMove)
        #expect(abs(checkInMove - Tuning.abilityColdWeight * ordinaryMove) < 1e-9)
    }

    // MARK: - Placement (audit C1-C3)

    /// A four-option item, as the shipped probes have.
    private func question(_ band: Int, _ category: GapCategory, _ concept: String, _ n: Int) -> AssessmentQuestion {
        AssessmentQuestion(band: band, category: category, prompt: "\(concept)-p\(n)", french: "\(concept)-fr\(n)",
                           english: "\(concept)-en\(n)", options: ["\(concept)-en\(n)", "x1", "x2", "x3"],
                           correctAnswer: "\(concept)-en\(n)", explanation: "", exampleSentence: "",
                           exampleTranslation: "", conceptId: concept)
    }

    /// Two band-1 and two band-2 concepts per category, three items each.
    private func twoBandBank() -> [AssessmentQuestion] {
        var bank: [AssessmentQuestion] = []
        for n in 0..<3 {
            bank.append(question(1, .vocabulary, "v1", n))
            bank.append(question(1, .vocabulary, "v2", n))
            bank.append(question(2, .vocabulary, "v3", n))
            bank.append(question(2, .vocabulary, "v4", n))
            bank.append(question(1, .grammar, "g1", n))
            bank.append(question(1, .grammar, "g2", n))
            bank.append(question(2, .grammar, "g3", n))
            bank.append(question(2, .grammar, "g4", n))
        }
        return bank
    }

    // audit C1: a guessing beginner who is lucky once per band-2 concept clears nothing.
    @Test func aBeginnerWhoMissesBandOneAndGuessesAtMostOneHitPerConceptClearsNothing() {
        for seed in UInt64(1)...UInt64(12) {
            var engine = PlacementEngine(bank: twoBandBank(), seed: seed)
            var lucky = Set<String>()
            while let q = engine.next() {
                let cid = q.conceptId ?? ""
                let hit = q.band >= 2 && !lucky.contains(cid)
                if hit { lucky.insert(cid) }
                engine.record(q, correct: hit)
            }
            let result = engine.result(items: { _ in [] })
            #expect(result.vocabBand == 0 && result.grammarBand == 0, "seed \(seed)")
            #expect(result.isTrueBeginner, "seed \(seed)")
        }
    }

    // audit C1: one answer is luck; two clean answers at a band clear it.
    @Test func oneCorrectAnswerClearsNothingAndTwoAtBandOneClearBandOne() {
        let bank = [question(1, .vocabulary, "v1", 0),
                    question(1, .grammar, "g1", 0), question(1, .grammar, "g2", 0)]
        var engine = PlacementEngine(bank: bank, seed: 1)
        while let q = engine.next() { engine.record(q, correct: true) }
        #expect(engine.asked.count == bank.count)
        let result = engine.result(items: { _ in [] })
        #expect(result.vocabBand == 0, "a single correct answer in a category clears nothing in it")
        #expect(result.grammarBand == 1, "two correct answers at band 1 and no miss clear band 1")
    }

    // audit C3: the hand bank had three band-4 items that test B1 concepts.
    @Test func theShippedHandBankHasNoBandFourItemAndAPerfectRunIsPlacedB1() {
        #expect(!AssessmentService.bank.contains { $0.band >= 4 })
        for seed in UInt64(1)...UInt64(6) {
            var engine = PlacementEngine(bank: AssessmentService.bank, seed: seed)
            while let q = engine.next() { engine.record(q, correct: true) }
            let result = engine.result(items: { _ in [] })
            #expect(result.estimatedLevel == .B1, "a text placement tops out at B1 (seed \(seed))")
            #expect(!result.isTrueBeginner)
        }
    }

    // audit C2: a missed concept is not asked again, and the test ends when only spent concepts remain.
    @Test func aMissedConceptIsNeverAskedAgainAndTheTestEndsWhenOnlyMissedOrFullyProbedRemain() {
        var bank: [AssessmentQuestion] = []
        for n in 0..<4 {
            bank.append(question(1, .vocabulary, "v1", n))
            bank.append(question(1, .grammar, "g1", n))
        }
        for seed in UInt64(1)...UInt64(6) {
            var engine = PlacementEngine(bank: bank, seed: seed)
            let first = engine.next()!
            engine.record(first, correct: false)
            let missedConcept = first.conceptId
            while let q = engine.next() {
                #expect(q.conceptId != missedConcept, "seed \(seed): a missed concept comes back")
                engine.record(q, correct: true)
            }
            #expect(engine.asked.count == 1 + Tuning.placementProbesPerConcept, "seed \(seed)")
            #expect(engine.next() == nil)
            #expect(engine.fullyProbedConceptIds.count == 1)
            #expect(engine.missedConceptIds == [first.conceptId!])
        }
    }

    // MARK: - Selection and counts (audit B6, B8, B13)

    private func practised(_ id: String, due: Date, stability: Double, lastReviewed: Date) -> GapItem {
        let state = FsrsState(stability: stability, difficulty: 5, reps: 4, lapses: 0, lastReviewAt: lastReviewed, dueAt: due)
        return EngineFixtures.gap(id, concept: "c1", due: due, reviewCount: 4, lastReviewed: lastReviewed, fsrs: state)
    }

    // audit B13: among practised items already due, the weaker recall goes first.
    @Test func reviewOrderTakesWeakerPractisedItemsFirstAndKeepsANeverAnsweredItemsPlace() {
        // A: due 10 days ago on a 30-day stability (recall about 0.87). B: due 3 days ago on 0.6 days (about 0.65).
        let a = practised("a", due: now.addingTimeInterval(-10 * day), stability: 30,
                          lastReviewed: now.addingTimeInterval(-40 * day))
        let b = practised("b", due: now.addingTimeInterval(-3 * day), stability: 0.6,
                          lastReviewed: now.addingTimeInterval(-3.6 * day))
        #expect(a.retrievability(at: now) > b.retrievability(at: now))
        #expect(ConceptSelector.reviewOrder([a, b], now: now).map(\.id) == ["b", "a"])
        // A never-answered gap due between them keeps the place its due date gives it.
        let fresh = EngineFixtures.gap("n", concept: "c1", due: now.addingTimeInterval(-5 * day))
        #expect(ConceptSelector.reviewOrder([a, b, fresh], now: now).map(\.id) == ["b", "n", "a"])
        #expect(ConceptSelector.reviewOrder([fresh, b, a], now: now).map(\.id) == ["b", "n", "a"], "input order does not matter")
    }

    // audit B6, B8
    @Test func dueCountsIgnoreNeverAnsweredGapsAndDueGapsKeepsLongOverdueOnes() {
        let overdue = EngineFixtures.gap("g1", concept: "c1", due: now.addingTimeInterval(-5 * day), reviewCount: 2,
                                         lastReviewed: now.addingTimeInterval(-9 * day))
        let neverAnswered = EngineFixtures.gap("g2", concept: "c1", due: now.addingTimeInterval(-5 * day))
        let later = EngineFixtures.gap("g3", concept: "c1", due: now.addingTimeInterval(2 * day), reviewCount: 2,
                                       lastReviewed: now)
        let s = EngineFixtures.store(concepts: [EngineFixtures.concept("c1")], gaps: [overdue, neverAnswered, later])
        #expect(s.dueNowCount(at: now) == 1, "a never-answered item is not a review")
        #expect(s.dueGaps(at: now).map(\.id) == ["g1"])
        #expect(s.dueGaps(at: now).contains { $0.id == "g1" }, "overdue by more than a day still counts")
    }

    // audit B11 (gap badge): five answers inside one sitting do not earn it.
    @Test func fiveCorrectAnswersInOneMinuteDoNotEarnTheGapBadgeButASpacedOneDoes() throws {
        let g = EngineFixtures.gap("g1", concept: "c1", due: now, fsrs: EngineFixtures.freshFsrs(at: now))
        let s = EngineFixtures.store(concepts: [EngineFixtures.concept("c1")], gaps: [g])
        for i in 0..<Tuning.gapMasteryStreak {
            s.recordAnswer(gapId: "g1", correct: true, format: .multipleChoice, firstTry: true,
                           isCheckIn: false, now: now.addingTimeInterval(Double(i) * 10))
        }
        var gap = try #require(s.gaps.first { $0.id == "g1" })
        #expect(gap.consecutiveCorrect == Tuning.gapMasteryStreak)
        #expect(gap.masteredAt == nil, "one sitting is not mastery")
        let due = gap.nextReviewAt
        s.recordAnswer(gapId: "g1", correct: true, format: .multipleChoice, firstTry: true, isCheckIn: false, now: due)
        gap = try #require(s.gaps.first { $0.id == "g1" })
        #expect(gap.masteredAt == due, "a correct answer at the due date earns it")
    }

    // MARK: - Taste (audit A1-A6)

    // Shipped tree ids: music 20 (rock 2003), sports 12 (football 1201, basketball 1203, tennis 1204).
    private let music = 20, rock = 2003, pop = 2001
    private let sports = 12, football = 1201, basketball = 1203, tennis = 1204

    private func tree() throws -> FeedTopicTree { try FeedTopicTreeTests.shippedTree() }

    private func video(_ id: String, creator: String = "c", nodes: [Int] = [],
                       topic: FeedTopic = .sports, kind: FeedKind = .short, duration: Int = 30) -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        var item = FeedItem(id: "yt:\(videoId)", kind: kind, topic: topic, level: nil, title: "t-\(id)",
                            source: FeedSource(creator: creator, platform: .youtube, url: nil),
                            video: FeedVideo(videoId: videoId, durationSeconds: duration, isShort: kind == .short,
                                             thumbnailUrl: "", isTargetLanguageAudio: true, requiresTargetTranscript: false))
        item.topics = nodes.map { FeedTopicWeight(id: $0, w: 1 / Double(max(1, nodes.count))) }
        return item
    }

    private func news(_ id: String, outlet: String = "outlet") -> FeedItem {
        FeedItem(id: "news:\(id)", kind: .news, topic: .news, level: .B1, title: "t-\(id)",
                 source: FeedSource(creator: outlet, platform: .news, url: nil))
    }

    private func learn(_ taste: inout FeedTaste, _ signal: FeedSignal, _ item: FeedItem,
                       tree: FeedTopicTree, at: Date? = nil) {
        taste.record(signal, item: item, features: TasteItemFeatures(item: item, tree: tree), fit: .comfort,
                     tree: tree, now: at ?? now)
    }

    // audit A1: what is stored does not depend on when it was stored.
    @Test func theSameSignalsInAnyOrderLeaveEveryNodeValueTheSame() throws {
        let tree = try tree()
        let x = video("x", nodes: [basketball]), y = video("y", nodes: [rock], topic: .music), z = video("z", nodes: [tennis])
        var signals: [(FeedSignal, FeedItem)] = [(.liked, x), (.watched(fraction: 1), x)]
        for _ in 0..<5 { signals.append((.watched(fraction: 0.4), y)) }
        signals.append((.skippedFast, z))
        func run(_ order: [Int]) -> FeedTaste {
            var taste = FeedTaste()
            for i in order { learn(&taste, signals[i].0, signals[i].1, tree: tree) }
            return taste
        }
        let indices = Array(signals.indices)
        let forward = run(indices)
        let orders = [Array(indices.reversed()), [3, 7, 0, 5, 1, 6, 2, 4]]
        let ids = Set(forward.nodeEvidence.keys)
        #expect(ids.isSuperset(of: [basketball, rock, tennis, sports, music]))
        for order in orders {
            let other = run(order)
            #expect(Set(other.nodeEvidence.keys) == ids)
            for id in ids {
                #expect(abs(forward.nodeValue(id, now: now) - other.nodeValue(id, now: now)) < 1e-9, "node \(id), order \(order)")
            }
        }
    }

    // audit A1: a "not interested" is not an impression, so it does not move the learner's usual dwell.
    @Test func aNotInterestedLeavesOtherNodesExactlyWhereWatchesAloneWouldPutThem() throws {
        let tree = try tree()
        let fraction = 0.6
        let rockItem = video("r", nodes: [rock], topic: .music), popItem = video("p", nodes: [pop], topic: .music)
        var with = FeedTaste(), without = FeedTaste()
        learn(&with, .notInterested, video("n", nodes: [football]), tree: tree)
        for item in [rockItem, popItem] {
            learn(&with, .watched(fraction: fraction), item, tree: tree)
            learn(&without, .watched(fraction: fraction), item, tree: tree)
        }
        for id in [rock, pop, music] {
            #expect(abs(with.nodeValue(id, now: now) - without.nodeValue(id, now: now)) < 1e-9, "node \(id)")
        }
        #expect(with.nodeValue(football, now: now) < 0)
    }

    // audit A3: two taps are a sub-topic, not a domain; the mute lapses with the marks.
    @Test func aDomainIsMutedOnlyByDifferentSubTopicsAndTheMuteLapsesWithTheirMarks() throws {
        let tree = try tree()
        var twoTaps = FeedTaste()
        learn(&twoTaps, .notInterested, video("a", nodes: [basketball]), tree: tree)
        learn(&twoTaps, .notInterested, video("b", nodes: [basketball]), tree: tree)
        #expect(!twoTaps.notInterestedTopics.contains(.sports), "two taps on one sub-topic do not mute the domain")
        #expect(twoTaps.affinity(for: .sports) < 0, "the level-1 bar still drops")

        let subTopics = [football, basketball, tennis]
        try #require(Tuning.tasteDomainMuteNodes <= subTopics.count)
        var taste = FeedTaste()
        for (i, node) in subTopics.prefix(Tuning.tasteDomainMuteNodes).enumerated() {
            #expect(!taste.notInterestedTopics.contains(.sports), "not muted before the \(Tuning.tasteDomainMuteNodes)th sub-topic")
            learn(&taste, .notInterested, video("s\(i)", nodes: [node]), tree: tree)
        }
        #expect(taste.notInterestedTopics.contains(.sports))

        let later = now.addingTimeInterval((Tuning.tasteNearBlockedDays + 1) * day)
        learn(&taste, .watched(fraction: 1), video("w", nodes: [rock], topic: .music), tree: tree, at: later)
        #expect(taste.notInterestedTopics.isEmpty, "the next signal after the marks lapse clears the mute")
    }

    // audit A4: a news card's creator is its whole outlet.
    @Test func aNotInterestedOnANewsCardKeepsTheOutletButOnAVideoItBlocksTheChannel() throws {
        let tree = try tree()
        var taste = FeedTaste()
        let story = news("a", outlet: "daily-outlet")
        learn(&taste, .notInterested, story, tree: tree)
        #expect(!taste.notInterestedCreators.contains(story.source.creatorKey))
        let clip = video("v", creator: "loud-channel")
        learn(&taste, .notInterested, clip, tree: tree)
        #expect(taste.notInterestedCreators.contains(clip.source.creatorKey))
    }

    // audit A2: attention is seconds watched against the window or the attention cap, whichever is shorter.
    @Test func attentionFractionReadsSecondsWatchedAgainstTheShorterOfWindowAndAttentionCap() {
        for window in [15, 30, 60, 120] {
            let item = video("a", duration: window)
            #expect(abs(item.attentionFraction(seconds: Tuning.tasteAttentionFullSeconds) - 1) < 1e-12, "\(window) s window")
        }
        #expect(abs(video("a", duration: 60).attentionFraction(seconds: 9) - 9 / Tuning.tasteAttentionFullSeconds) < 1e-12)
        #expect(abs(video("a", duration: 60).attentionFraction(seconds: 9) - 0.3) < 1e-12)
        #expect(abs(video("a", duration: 15).attentionFraction(seconds: 9) - 0.6) < 1e-12)
    }

    // audit A6: leaving almost at once is a bandit failure for the domain; a full watch is a success.
    @Test func aWatchBelowTheLeftEarlyFractionIsOneBanditFailureAndAFullWatchOneSuccess() throws {
        let tree = try tree()
        let item = video("a", nodes: [basketball])
        var early = FeedTaste()
        learn(&early, .watched(fraction: Tuning.tasteBanditLeftEarlyFraction / 2), item, tree: tree)
        #expect(early.domainBandit[sports] == TasteBeta(successes: 0, failures: 1))
        var full = FeedTaste()
        learn(&full, .watched(fraction: 1), item, tree: tree)
        #expect(full.domainBandit[sports] == TasteBeta(successes: 1, failures: 0))
        var middling = FeedTaste()
        learn(&middling, .watched(fraction: (Tuning.tasteBanditLeftEarlyFraction + Tuning.tasteCompleteFraction) / 2),
              item, tree: tree)
        #expect((middling.domainBandit[sports]?.evidence ?? 0) == 0, "neither early nor complete adds nothing")
    }
}
