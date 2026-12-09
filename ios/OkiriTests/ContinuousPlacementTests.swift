import Foundation
import Testing
@testable import Okiri

@MainActor
struct ContinuousPlacementTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day
    private let learner = SpeakEvidenceLearner.account("fixture-learner")
    private let french = PlacementPackIdentity(languageCode: "fr", variety: "standard-european", revision: "fixture-v1")
    private let spanish = PlacementPackIdentity(languageCode: "es", variety: "standard", revision: "fixture-v1")

    private func scope(
        _ workspace: SpeakEvidenceScope = .personal,
        pack: PlacementPackIdentity? = nil,
        learner: SpeakEvidenceLearner? = nil
    ) -> ContinuousPlacementScope {
        let pack = pack ?? french
        return ContinuousPlacementScope(learner: learner ?? self.learner, workspace: workspace,
                                        languageCode: pack.languageCode, variety: pack.variety)
    }

    private func item(
        _ id: String,
        stimulus: String? = nil,
        skill: ContinuousPlacementSkill = .reading,
        difficulty: Double = 0,
        use: ContinuousPlacementUse = .practice
    ) -> ContinuousPlacementItem {
        ContinuousPlacementItem(id: id, stimulusID: stimulus ?? id, skill: skill, difficulty: difficulty,
                                discrimination: 1.5, guess: 0, calibrated: true, use: use)
    }

    private func inventory(_ items: [ContinuousPlacementItem], pack: PlacementPackIdentity? = nil) -> ContinuousPlacementInventory {
        ContinuousPlacementInventory(pack: pack ?? french, items: items)
    }

    private func signal(
        _ skill: ContinuousPlacementSkill, difficulty: Double, correct: Bool, offset: TimeInterval, weight: Double = 1
    ) -> ContinuousPlacementSignal {
        ContinuousPlacementSignal(skill: skill, difficulty: difficulty, discrimination: 1.5, guess: 0,
                                  correct: correct, weight: weight, occurredAt: now.addingTimeInterval(offset))
    }

    private func crossedEvidence(stronger: ContinuousPlacementSkill) -> [ContinuousPlacementSignal] {
        let difficulties = [-1.4, -1.0, -0.6, -0.2, 0.2, 0.6]
        return (0..<12).flatMap { index in
            let success = !index.isMultiple(of: 4)
            let difficulty = difficulties[index % difficulties.count]
            let reading = signal(.reading, difficulty: difficulty, correct: stronger == .reading ? success : !success,
                                 offset: -60 + Double(2 * index))
            let listening = signal(.listening, difficulty: difficulty, correct: stronger == .listening ? success : !success,
                                   offset: -59 + Double(2 * index))
            return [reading, listening]
        }
    }

    @Test func crossedProfilesWithTheSameRawAccuracyKeepReadingAndListeningDistinct() {
        let listeningAnswers = crossedEvidence(stronger: .listening)
        let readingAnswers = crossedEvidence(stronger: .reading)
        #expect(listeningAnswers.filter(\.correct).count == 12)
        #expect(readingAnswers.filter(\.correct).count == 12)

        let listeningFirst = ContinuousPlacementEstimate(signals: listeningAnswers, now: now)
        let readingFirst = ContinuousPlacementEstimate(signals: readingAnswers, now: now)
        let prior = ContinuousPlacementEstimate(signals: [], now: now)
        let strongerListening = listeningFirst.belief(for: .listening)
        let weakerReading = listeningFirst.belief(for: .reading)
        let strongerReading = readingFirst.belief(for: .reading)
        let weakerListening = readingFirst.belief(for: .listening)
        #expect(strongerListening.mean - weakerReading.mean > 0.8)
        #expect(strongerReading.mean - weakerListening.mean > 0.8)
        #expect(strongerListening.mean > weakerListening.mean)
        #expect(strongerReading.mean > weakerReading.mean)
        #expect(strongerListening.standardError < prior.belief(for: .listening).standardError)
        #expect(strongerReading.standardError < prior.belief(for: .reading).standardError)
        #expect([strongerListening, weakerReading, strongerReading, weakerListening].allSatisfy { $0.observationCount == 12 })
        #expect(listeningFirst.belief(for: .grammar).observationCount == 0)
        #expect(listeningFirst.startingBand(now: now, beganAt: now.addingTimeInterval(-6 * day)) == nil)
        #expect(readingFirst.belief(for: .vocabulary).observationCount == 0)
        #expect(listeningFirst.startingBand(now: now, beganAt: now.addingTimeInterval(-7 * day)) == .A1)
        #expect(readingFirst.startingBand(now: now, beganAt: now.addingTimeInterval(-7 * day)) == .A1)
    }

    @Test func crossedProfilesChooseDifferentSupportedProbesFromTheSameInventory() throws {
        let readingAnswers = crossedEvidence(stronger: .reading)
        let listeningAnswers = crossedEvidence(stronger: .listening)
        let practice = readingAnswers.enumerated().map { index, evidence in
            item("practice-\(index)", skill: evidence.skill, difficulty: evidence.difficulty)
        }
        let readingProbe = item("reading-probe", skill: .reading, difficulty: -2, use: .probe)
        let listeningProbe = item("listening-probe", skill: .listening, difficulty: -2, use: .probe)
        let pack = inventory(practice + [readingProbe, listeningProbe])
        let pace = ContinuousPlacementPace(cardsSinceProbe: 4, mediaCards: 12, learningSlots: 2, probes: 0, easingAfterMiss: false)
        let store = ContinuousPlacementStore(defaults: nil)
        let cases = [
            ("reading-first", readingAnswers, listeningProbe, readingProbe),
            ("listening-first", listeningAnswers, readingProbe, listeningProbe),
        ]
        for (learnerID, answers, supported, tooEasy) in cases {
            store.activate(scope(learner: .account(learnerID)))
            store.start(now: now.addingTimeInterval(-61))
            for (item, answer) in zip(practice, answers) {
                let attempt = try #require(store.begin(itemID: item.id, inventory: pack, now: answer.occurredAt))
                let decision = store.record(attempt, outcome: .graded(correct: answer.correct, assisted: false),
                                            inventory: pack, now: answer.occurredAt)
                #expect(decision == .accepted)
            }
            let estimate = try #require(store.estimate(pack: french, now: now))
            func predictedSuccess(for item: ContinuousPlacementItem) -> Double {
                estimate.predictedSuccess(skill: item.skill, difficulty: item.difficulty,
                                          discrimination: item.discrimination, guess: item.guess)
            }
            #expect((0.65...0.85).contains(predictedSuccess(for: supported)))
            #expect(predictedSuccess(for: tooEasy) > 0.85)
            #expect(store.nextProbe(inventory: pack, pace: pace, now: now)?.id == supported.id)
            #expect(store.begin(itemID: supported.id, inventory: pack, now: now, pace: pace)?.itemID == supported.id)
        }
    }

    @Test func firstGradedAttemptSurvivesRetriesAndReload() throws {
        let scratch = ScratchDefaults()
        let store = ContinuousPlacementStore(defaults: scratch.defaults)
        let pack = inventory([item("item-01")])
        store.activate(scope())
        store.start(now: now)
        let attempt = try #require(store.begin(itemID: "item-01", inventory: pack, now: now))
        let first = store.record(attempt, outcome: .graded(correct: false, assisted: false), inventory: pack, now: now)
        #expect(first == .accepted)
        let beforeRetry = try #require(store.estimate(pack: french, now: now)).belief(for: .reading)
        let retry = store.record(attempt, outcome: .graded(correct: false, assisted: false), inventory: pack, now: now)
        #expect(retry == .duplicate)
        let conflictingRetry = store.record(attempt, outcome: .graded(correct: true, assisted: false), inventory: pack, now: now)
        #expect(conflictingRetry == .rejected)
        #expect(store.begin(itemID: "item-01", inventory: pack, now: now) == nil)
        #expect(store.estimate(pack: french, now: now)?.belief(for: .reading) == beforeRetry)
        #expect(beforeRetry.observationCount == 1)
        #expect(beforeRetry.mean < ContinuousPlacementEstimate(signals: [], now: now).belief(for: .reading).mean)

        let restored = ContinuousPlacementStore(defaults: scratch.defaults)
        restored.activate(scope())
        #expect(restored.record(attempt, outcome: .graded(correct: false, assisted: false), inventory: pack, now: now) == .duplicate)
        #expect(restored.estimate(pack: french, now: now)?.belief(for: .reading) == beforeRetry)
        #expect(restored.begin(itemID: "item-01", inventory: pack, now: now) == nil)
    }

    @Test func assistedAndPassiveExposureStayOutAndRepeatedStimuliHaveBoundedWeight() throws {
        let store = ContinuousPlacementStore(defaults: nil)
        let clip = "shared-clip"
        let pack = inventory([
            item("assisted", skill: .listening), item("watched", skill: .listening),
            item("first-check", stimulus: clip, skill: .listening),
            item("second-check", stimulus: clip, skill: .listening),
            item("third-check", stimulus: clip, skill: .listening),
        ])
        store.activate(scope())
        store.start(now: now)
        let assisted = try #require(store.begin(itemID: "assisted", inventory: pack, now: now))
        let watched = try #require(store.begin(itemID: "watched", inventory: pack, now: now))
        #expect(store.record(assisted, outcome: .graded(correct: true, assisted: true), inventory: pack, now: now) == .accepted)
        #expect(store.record(watched, outcome: .watch, inventory: pack, now: now) == .accepted)
        #expect(store.estimate(pack: french, now: now)?.belief(for: .listening).observationCount == 0)
        #expect(store.begin(itemID: "assisted", inventory: pack, now: now) == nil)

        let checks = ["first-check", "second-check", "third-check"]
        for (index, id) in checks.enumerated() {
            let answeredAt = now.addingTimeInterval(Double(index))
            let attempt = try #require(store.begin(itemID: id, inventory: pack, now: answeredAt))
            #expect(store.record(attempt, outcome: .graded(correct: index != 0, assisted: false), inventory: pack,
                                 now: answeredAt) == .accepted)
        }
        let end = now.addingTimeInterval(2)
        let expected = ContinuousPlacementEstimate(signals: [
            signal(.listening, difficulty: 0, correct: false, offset: 0),
            signal(.listening, difficulty: 0, correct: true, offset: 1, weight: 0.7),
        ], now: end).belief(for: .listening)
        let observed = try #require(store.estimate(pack: french, now: end)).belief(for: .listening)
        #expect(observed.observationCount == 2)
        #expect(abs(observed.mean - expected.mean) < 1e-9)
        #expect(abs(observed.standardError - expected.standardError) < 1e-9)
    }

    @Test func pendingAttemptCannotCrossPackRevisionOrAReactivatedEpoch() throws {
        let epochA = try #require(UUID(uuidString: "00000000-0000-4000-8000-000000000001"))
        let epochB = try #require(UUID(uuidString: "00000000-0000-4000-8000-000000000002"))
        let store = ContinuousPlacementStore(defaults: nil)
        let revised = PlacementPackIdentity(languageCode: french.languageCode, variety: french.variety, revision: "fixture-v2")
        let original = inventory([item("pack-replaced"), item("visit-ended")])
        let replacement = inventory([item("pack-replaced"), item("visit-ended"), item("fresh-revision")], pack: revised)
        store.activate(scope(), epoch: epochA)
        store.start(now: now)
        let inOldPack = try #require(store.begin(itemID: "pack-replaced", inventory: original, now: now))
        #expect(store.record(inOldPack, outcome: .graded(correct: true, assisted: false), inventory: replacement, now: now) == .rejected)
        #expect(store.begin(itemID: "pack-replaced", inventory: replacement, now: now) == nil)
        let inOldEpoch = try #require(store.begin(itemID: "visit-ended", inventory: replacement, now: now))
        store.activate(scope(), epoch: epochB)
        #expect(store.record(inOldEpoch, outcome: .graded(correct: false, assisted: false), inventory: replacement, now: now) == .rejected)
        #expect(store.estimate(pack: revised, now: now)?.belief(for: .reading).observationCount == 0)
        let fresh = try #require(store.begin(itemID: "fresh-revision", inventory: replacement, now: now))
        #expect(store.record(fresh, outcome: .graded(correct: true, assisted: false), inventory: replacement, now: now) == .accepted)
        #expect(store.estimate(pack: revised, now: now)?.belief(for: .reading).observationCount == 1)
        #expect(store.estimate(pack: french, now: now)?.belief(for: .reading).observationCount == 0)
    }

    @Test func placementEvidenceAndPendingAttemptsStayWithTheirLearnerWorkspaceAndTarget() throws {
        let store = ContinuousPlacementStore(defaults: nil)
        let items = [item("shared-item"), item("pending-a")]
        let frenchPack = inventory(items)
        let spanishPack = inventory(items, pack: spanish)
        let classA = scope(.classroom("fixture-class-a"))
        let classB = scope(.classroom("fixture-class-b"))

        store.activate(classA)
        store.start(now: now)
        let a = try #require(store.begin(itemID: "shared-item", inventory: frenchPack, now: now))
        let answerA = store.record(a, outcome: .graded(correct: true, assisted: false), inventory: frenchPack, now: now)
        #expect(answerA == .accepted)
        let pendingA = try #require(store.begin(itemID: "pending-a", inventory: frenchPack, now: now))

        store.activate(classB)
        store.start(now: now)
        let wrongClass = store.record(pendingA, outcome: .graded(correct: true, assisted: false), inventory: frenchPack, now: now)
        #expect(wrongClass == .rejected)
        let b = try #require(store.begin(itemID: "shared-item", inventory: frenchPack, now: now))
        let answerB = store.record(b, outcome: .graded(correct: false, assisted: false), inventory: frenchPack, now: now)
        #expect(answerB == .accepted)
        let classBBelief = try #require(store.estimate(pack: french, now: now)).belief(for: .reading)
        #expect(classBBelief.observationCount == 1)

        store.activate(scope())
        store.start(now: now)
        let personal = try #require(store.begin(itemID: "shared-item", inventory: frenchPack, now: now))
        #expect(store.record(personal, outcome: .graded(correct: true, assisted: false), inventory: frenchPack, now: now) == .accepted)
        store.activate(scope(pack: spanish))
        store.start(now: now)
        #expect(store.begin(itemID: "shared-item", inventory: frenchPack, now: now) == nil)
        let spanishAttempt = try #require(store.begin(itemID: "shared-item", inventory: spanishPack, now: now))
        #expect(store.record(spanishAttempt, outcome: .graded(correct: false, assisted: false), inventory: spanishPack, now: now) == .accepted)
        store.activate(scope(learner: .account("second-fixture-learner")))
        store.start(now: now)
        #expect(store.begin(itemID: "shared-item", inventory: frenchPack, now: now) != nil)

        store.activate(classA)
        let wrongVisit = store.record(pendingA, outcome: .graded(correct: true, assisted: false), inventory: frenchPack, now: now)
        #expect(wrongVisit == .rejected)
        let classABelief = try #require(store.estimate(pack: french, now: now)).belief(for: .reading)
        #expect(classABelief.observationCount == 1)
        #expect(classABelief.mean > classBBelief.mean)
    }

    @Test func informationProbeKeepsTheSuccessWindowSpacingDoseAndMediaShare() throws {
        let store = ContinuousPlacementStore(defaults: nil)
        let good = item("useful-probe", stimulus: "specific-stimulus", difficulty: -1.8, use: .probe)
        let pack = inventory([
            item("too-easy", difficulty: -8, use: .probe),
            item("too-hard", difficulty: 8, use: .probe),
            item("ordinary-practice", difficulty: -1.8), good,
        ])
        store.activate(scope())
        store.start(now: now)
        let openPace = ContinuousPlacementPace(cardsSinceProbe: 4, mediaCards: 12, learningSlots: 2, probes: 0, easingAfterMiss: false)
        let blockedPaces = [
            ContinuousPlacementPace(cardsSinceProbe: 3, mediaCards: 12, learningSlots: 2, probes: 0, easingAfterMiss: false),
            ContinuousPlacementPace(cardsSinceProbe: 4, mediaCards: 12, learningSlots: 2, probes: 1, easingAfterMiss: false),
            ContinuousPlacementPace(cardsSinceProbe: 4, mediaCards: 6, learningSlots: 2, probes: 0, easingAfterMiss: false),
            ContinuousPlacementPace(cardsSinceProbe: 4, mediaCards: 12, learningSlots: 2, probes: 0, easingAfterMiss: true),
        ]
        let estimate = try #require(store.estimate(pack: french, now: now))
        let success = estimate.predictedSuccess(skill: .reading, difficulty: good.difficulty,
                                                discrimination: good.discrimination, guess: good.guess)
        #expect((0.65...0.85).contains(success))
        for pace in blockedPaces {
            #expect(store.nextProbe(inventory: pack, pace: pace, now: now) == nil)
            #expect(store.begin(itemID: good.id, inventory: pack, now: now, pace: pace) == nil)
        }
        #expect(store.begin(itemID: good.id, inventory: pack, now: now) == nil)
        #expect(store.nextProbe(inventory: pack, pace: openPace, now: now)?.id == good.id)
        let attempt = try #require(store.begin(itemID: good.id, inventory: pack, now: now, pace: openPace))
        #expect(store.record(attempt, outcome: .graded(correct: true, assisted: false), inventory: pack, now: now) == .accepted)
        let sameStimulus = item("different-probe-id", stimulus: "specific-stimulus", difficulty: -1.8, use: .probe)
        #expect(store.nextProbe(inventory: inventory([sameStimulus]), pace: openPace, now: now) == nil)

        let committed = ContinuousPlacementStore(defaults: nil)
        committed.activate(scope())
        committed.start(now: now)
        let later = now.addingTimeInterval(7 * day)
        #expect(committed.startingPoint(pack: french, now: later) == .A1)
        #expect(committed.nextProbe(inventory: pack, pace: openPace, now: later) == nil)
        let rarePace = ContinuousPlacementPace(cardsSinceProbe: 12, mediaCards: 16, learningSlots: 4, probes: 0, easingAfterMiss: false)
        #expect(committed.nextProbe(inventory: pack, pace: rarePace, now: later)?.id == good.id)
    }

    @Test func independentEvidenceRepairsAnEarlyMisreadWithoutChangingTheCommittedStartingPoint() throws {
        let store = ContinuousPlacementStore(defaults: nil)
        let misleading = (0..<4).map { item("initial-\($0)", difficulty: -0.8) }
        let grounded = (0..<16).map { item("independent-\($0)", difficulty: 0.4) }
        let pack = inventory(misleading + grounded)
        store.activate(scope())
        store.start(now: now)
        let prior = try #require(store.estimate(pack: french, now: now)).belief(for: .reading)
        for (index, item) in misleading.enumerated() {
            let when = now.addingTimeInterval(Double(index))
            let answer = try #require(store.begin(itemID: item.id, inventory: pack, now: when))
            #expect(store.record(answer, outcome: .graded(correct: false, assisted: false), inventory: pack, now: when) == .accepted)
        }
        let deadline = now.addingTimeInterval(7 * day)
        let early = try #require(store.estimate(pack: french, now: deadline)).belief(for: .reading)
        #expect(early.observationCount == 4)
        #expect(early.mean < prior.mean - 0.5)
        let committed = store.startingPoint(pack: french, now: deadline)
        #expect(committed == .A1)

        store.invalidate(itemID: misleading[0].id, pack: french)
        let corrected = try #require(store.estimate(pack: french, now: deadline)).belief(for: .reading)
        #expect(corrected.observationCount == 3)
        #expect(corrected.mean > early.mean)
        #expect(store.begin(itemID: misleading[0].id, inventory: pack, now: deadline) == nil)
        for (index, item) in grounded.enumerated() {
            let when = deadline.addingTimeInterval(Double(index))
            let answer = try #require(store.begin(itemID: item.id, inventory: pack, now: when))
            #expect(store.record(answer, outcome: .graded(correct: true, assisted: false), inventory: pack, now: when) == .accepted)
        }
        let after = deadline.addingTimeInterval(Double(grounded.count))
        let recovered = try #require(store.estimate(pack: french, now: after)).belief(for: .reading)
        #expect(recovered.observationCount == grounded.count + 3)
        #expect(recovered.mean > prior.mean + 0.5)
        #expect(store.startingPoint(pack: french, now: after) == committed)
    }

    @Test func noTestAppEntryLearnsFromAnApprovedLessonWithoutCertifyingMastery() throws {
        let app = AppStore(persistence: nil)
        let conceptID = "definite-articles"
        let concept = try #require(app.concept(conceptID))
        let authored = FoundationItemContent(id: "fixture-article.1", fr: "fixture-form", en: "fixture meaning",
                                             note: "", ex: "example fixture-form", exEn: "fixture example", blank: "fixture-form")
        let input = PlacementInput(identity: french, concepts: [concept], baseConceptIds: [conceptID],
                                   probes: [:], items: [conceptID: [authored]])
        app.placementInventory = { $0 == "fr" ? input : nil }
        let gap = FoundationContentLoader.gap(from: authored, conceptId: conceptID, index: 0, category: .grammar,
                                              level: .A1, now: now)
        app.gaps = [gap]
        let question = LessonQuestion(gap: gap, kind: .multipleChoice, prompt: "fixture prompt", correctAnswer: authored.en,
                                      options: [authored.en, "alternative one", "alternative two"])
        let lesson = LessonSession.lesson(for: [gap], assembled: nil, isCapstone: false)
        var session = LessonSession(lesson: lesson, isCapstone: false)
        session.start(with: [question])
        let floor = app.levelFloor
        let certified = app.certifiedLevel
        #expect(app.beginContinuousLessonAttempt(question, previouslyExposed: false, now: now) == nil)
        app.startContinuousPlacement(now: now)
        #expect(app.hasStartedContinuousPlacement)
        // "Figure it out" places the learner as a declared beginner (never unplaced).
        #expect(app.hasCompletedAssessment)
        #expect(!app.needsPlacementChoice)
        #expect(app.continuousPlacementStartingPoint(now: now) == nil)
        #expect(app.beginContinuousLessonAttempt(question, previouslyExposed: true, now: now) == nil)
        var generated = question
        generated.source = .ai
        #expect(app.beginContinuousLessonAttempt(generated, previouslyExposed: false, now: now) == nil)

        let attempt = try #require(app.beginContinuousLessonAttempt(question, previouslyExposed: false, now: now))
        let submitted = session.submit(.option(authored.en))
        let outcome = try #require(submitted)
        #expect(outcome.correct && outcome.firstTry)
        app.recordContinuousLessonOutcome(attempt, correct: outcome.correct, assisted: !outcome.firstTry, now: now)
        #expect(app.continuousPlacementEstimate(now: now)?.belief(for: .grammar).observationCount == 1)
        #expect(app.concept(conceptID)?.observationCount == concept.observationCount)
        #expect(app.gaps.first?.reviewCount == 0)

        let evidence = try #require(outcome.evidence.first)
        app.recordAnswer(gapId: evidence.gapId, correct: evidence.correct, format: evidence.format, firstTry: evidence.firstTry,
                         conceptWeight: evidence.conceptWeight, isCheckIn: evidence.isCheckIn, now: now)
        #expect(app.gaps.first?.reviewCount == 1)
        #expect(app.continuousPlacementEstimate(now: now)?.belief(for: .grammar).observationCount == 1)
        #expect(app.beginContinuousLessonAttempt(question, previouslyExposed: false, now: now) == nil)
        #expect(app.levelFloor == floor)
        #expect(app.certifiedLevel == certified)
        #expect(app.concept(conceptID)?.isVerifiedMastered == false)
        #expect(app.hasCompletedAssessment)
    }

    @Test func figureItOutPlacesTheLearnerAndACommittedStartingPointOnlyRaisesTheLevel() throws {
        let app = AppStore(persistence: nil)
        #expect(!app.hasCompletedAssessment)
        app.startContinuousPlacement(now: now)
        #expect(app.hasCompletedAssessment)
        #expect(app.hasStartedContinuousPlacement)
        #expect(app.assessedLevel == .A1)
        #expect(app.levelFloor == .A1)
        // Nothing committed yet: the level stays at the declared-beginner floor.
        #expect(app.commitContinuousStartingPoint(now: now) == nil)
        #expect(app.assessedLevel == .A1)
        // Starting again is idempotent and never re-places the learner.
        app.startContinuousPlacement(now: now)
        #expect(app.hasCompletedAssessment)
        #expect(app.assessedLevel == .A1)
    }

    @Test func aLearnerPlacedByATestGetsNoContinuousLedger() {
        let app = AppStore(persistence: nil)
        app.placeAsDeclaredBeginner(now: now)
        #expect(app.hasCompletedAssessment)
        app.startContinuousPlacement(now: now)
        #expect(!app.hasStartedContinuousPlacement)
    }

    @Test func aDaySevenRetentionProbeUsesADifferentVariantAndItsOwnResult() throws {
        let scratch = ScratchDefaults()
        let store = ContinuousPlacementStore(defaults: scratch.defaults)
        let proof = item("proof-item", stimulus: "proof-stimulus")
        let reusedStimulus = item("different-id-same-stimulus", stimulus: "proof-stimulus", use: .retention)
        let fresh = item("unseen-retention-variant", stimulus: "fresh-retention-stimulus", use: .retention)
        let secondFresh = item("second-retention-variant", stimulus: "other-retention-stimulus", use: .retention)
        let pack = inventory([proof, reusedStimulus, fresh, secondFresh])
        let anchor = ContinuousPlacementRetention(itemID: "proof-item", stimulusID: "proof-stimulus", provenAt: now, days: 7)
        store.activate(scope())
        store.start(now: now)
        let proofAttempt = try #require(store.begin(itemID: "proof-item", inventory: pack, now: now))
        #expect(store.record(proofAttempt, outcome: .graded(correct: true, assisted: false), inventory: pack, now: now) == .accepted)
        #expect(store.retentionResults(pack: french).isEmpty)

        let daySeven = now.addingTimeInterval(7 * day)
        #expect(store.begin(itemID: "unseen-retention-variant", inventory: pack, now: now.addingTimeInterval(5 * day), retention: anchor) == nil)
        #expect(store.begin(itemID: "unseen-retention-variant", inventory: pack, now: now.addingTimeInterval(9 * day), retention: anchor) == nil)
        #expect(store.begin(itemID: "proof-item", inventory: pack, now: daySeven, retention: anchor) == nil)
        #expect(store.begin(itemID: "different-id-same-stimulus", inventory: pack, now: daySeven, retention: anchor) == nil)
        #expect(store.begin(itemID: "unseen-retention-variant", inventory: pack, now: daySeven) == nil)
        let probe = try #require(store.begin(itemID: "unseen-retention-variant", inventory: pack, now: daySeven, retention: anchor))
        #expect(store.record(probe, outcome: .graded(correct: false, assisted: false), inventory: pack, now: daySeven) == .accepted)
        #expect(store.record(probe, outcome: .graded(correct: false, assisted: false), inventory: pack, now: daySeven) == .duplicate)
        #expect(store.record(probe, outcome: .graded(correct: true, assisted: false), inventory: pack, now: daySeven) == .rejected)
        #expect(store.estimate(pack: french, now: daySeven)?.belief(for: .reading).observationCount == 1)
        #expect(store.begin(itemID: secondFresh.id, inventory: pack, now: daySeven, retention: anchor) == nil)

        let restored = ContinuousPlacementStore(defaults: scratch.defaults)
        restored.activate(scope())
        let results = restored.retentionResults(pack: french)
        #expect(results.count == 1)
        let result = try #require(results.first)
        #expect(result.itemID == "unseen-retention-variant")
        #expect(result.correct == false)
        #expect(result.occurredAt == daySeven)
        #expect(result.anchor.itemID == "proof-item")
        #expect(result.anchor.days == 7)
    }
}
