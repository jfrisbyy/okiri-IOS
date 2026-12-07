//
//  DailyPlanEngineTests.swift
//  FluentFrenchIOSTests
//
//  Redesign pass 2: the owner removed daily goals. The plan of record sets no
//  lesson count, no minute targets and no "done for today"; the engine answers
//  "what's next" for the Today card and Learn instead. (The tilt, minute
//  allocation, unlock row and lesson-spine tests of earlier builds encoded the
//  removed goals and were replaced by these.)
//

import Foundation
import Testing
@testable import FluentFrenchIOS

@MainActor
struct DailyPlanEngineTests {
    private let now = EngineFixtures.now

    private func readingOpenStore(chosen: Set<LearningModality>) -> AppStore {
        let s = EngineFixtures.store()
        s.unlockedModalities.insert(LearningModality.reading.rawValue)
        s.preferences = UserPreferences(modalities: chosen, timeBudget: .standard, daysPerWeekGoal: nil)
        return s
    }

    private func output(ranked: [ScoredConcept]) -> SelectionOutput {
        SelectionOutput(request: SelectionRequest(mode: .smart, now: now), targetConceptId: nil,
                        items: [], headline: "h", rankedConcepts: ranked, learnerLevel: .A2)
    }

    // MARK: No daily goals

    @Test func thePlanSetsNoLessonCountMinuteTargetsOrUnlockRow() throws {
        let foundation = EngineFixtures.store()
        #expect(foundation.isInFoundation)
        for s in [foundation, readingOpenStore(chosen: [.reading, .listening]), readingOpenStore(chosen: [])] {
            let plan = DailyPlanEngine(store: s).makePlan(now: now)
            #expect(plan.items.isEmpty, "no goals of any kind")
            #expect(plan.lessonItem == nil && plan.unlockItem == nil && plan.minuteItems.isEmpty)
            #expect(plan.totalMinutes == 0 && !plan.isLessonPaced)
            #expect(plan.rationale == HomeCopy.planRationale)
        }
        // The selector's ranking no longer shapes a day either.
        let s = readingOpenStore(chosen: [.reading, .speaking])
        let c = try #require(s.concepts.first)
        let ranked = DailyPlanEngine(store: s).makePlan(from: output(ranked: [ScoredConcept(concept: c, score: 1, isFrontier: true)]))
        #expect(ranked.items.isEmpty)
    }

    /// A plan cached by an older build ("3 lessons today", minute rows, an unlock
    /// row) is replaced the first time it is read, so no goal survives the update.
    @Test func aStoredPlanWithGoalsIsReplacedOnFirstRead() {
        let s = readingOpenStore(chosen: [.reading])
        let old = DailyPlan(items: [.lessons(3), DailyPlanItem(modality: .reading, targetMinutes: 10),
                                    .unlock(via: .reading, minutes: 15)],
                            rationale: "3 short lessons today", isColdStart: false)
        _ = s.planForToday(now: now) { old }
        #expect(s.dailyPlanOfRecord == old)
        let plan = s.todaysPlan(now: now)
        #expect(plan.items.isEmpty && s.dailyPlanOfRecord == plan)
        #expect(s.todaysPlan(now: now.addingTimeInterval(3600)) == plan, "cached for the rest of the day")
    }

    /// The completion screen's "Next lesson" is never held back by a daily target.
    @Test func nextLessonIsNeverHeldBackByADailyTarget() {
        let s = readingOpenStore(chosen: [.reading])
        for _ in 0..<(Tuning.foundationLessonsPerDay + 2) {
            s.completeLesson(targetConceptId: nil, isCapstone: false, now: now)
        }
        #expect(s.todaysLessonTarget(now: now) == 0)
        let offer = s.nextLessonOffer(counted: true, practisedBeforeLesson: false, now: now)
        #expect(offer.target == 0)
        #expect(offer.lessonsToday == Tuning.foundationLessonsPerDay + 2)
        #expect(offer.nextAvailable == !LessonPipeline(store: s).preview(.smart(now: now)).isEmpty,
                "only the selector decides whether there is a next lesson")
    }

    // MARK: Codable (D14) — plans stored by older builds still decode

    @Test func planRoundTripsThroughCodable() throws {
        let plan = DailyPlan(items: [.unlock(via: .reading, minutes: 15), .lessons(2),
                                     DailyPlanItem(modality: .reading, targetMinutes: 10),
                                     DailyPlanItem(modality: .listening, targetMinutes: 5)],
                             rationale: "r", isColdStart: false)
        let data = try JSONEncoder().encode(plan)
        let decoded = try JSONDecoder().decode(DailyPlan.self, from: data)
        #expect(decoded == plan)
        #expect(decoded.unlockItem?.modality == .reading && decoded.lessonItem?.target == 2)
        #expect(decoded.minuteItems.map { $0.target } == [10, 5])

        // Tolerant: an item stored before `kind` existed is a minutes item.
        let legacy = Data(#"{"items":[{"modality":"reading","target":10}],"rationale":"r","isColdStart":true}"#.utf8)
        let old = try JSONDecoder().decode(DailyPlan.self, from: legacy)
        #expect(old.items == [DailyPlanItem(modality: .reading, targetMinutes: 10)])
    }

    @Test func storePersistsThePlanOfRecordAcrossRelaunch() {
        let plan = DailyPlan(items: [], rationale: HomeCopy.planRationale, isColdStart: false)
        let scratch = ScratchDefaults()
        let s = AppStore(persistence: scratch.defaults)
        _ = s.planForToday(now: now) { plan }
        s.flush()
        #expect(AppStore(persistence: scratch.defaults).dailyPlanOfRecord == plan)
    }

    // MARK: What's next (the Today card and Learn)

    @Test func whatsNextNamesTheSelectorsLessonAndTheReviewsDue() {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: ["negation", "questions"])
        s.gaps = EngineFixtures.foundationGaps(for: s.concepts.filter { ["negation", "questions"].contains($0.id) },
                                               perConcept: 3, at: now)
        let next = s.whatsNext(now: now)
        let target = s.nextSmartTargetConcept(now: now)
        #expect(next.nextConceptId == target?.id && next.nextConceptName == target?.name)
        #expect(next.hasLesson == (target != nil))
        #expect(next.reviewsDue == s.dueNowCount(at: now) && next.hasReviews == (next.reviewsDue > 0))
        #expect(next.showsDueCount == s.showsDueCount)
        #expect(next.firstLessonPending && !next.continuesConcept, "nothing has been taught yet")
        #expect(next.level == s.certifiedLevel && next.levelProgress == s.levelProgress)
        #expect(next.highlightConceptName == nil)
    }

    @Test func todayHighlightsARecentlyMasteredConceptThenMovesOn() throws {
        let s = EngineFixtures.store()
        let concept = try #require(s.concept("negation"))
        s.noteFullLessonPass(conceptId: concept.id, now: now)
        let engine = DailyPlanEngine(store: s)
        #expect(engine.whatsNext(now: now.addingTimeInterval(3600)).highlightConceptName == nil,
                "one lesson passed is not mastery (D6)")
        EngineFixtures.prove(s, concept.id, from: now)
        let proven = now.addingTimeInterval(EngineFixtures.day)
        #expect(engine.whatsNext(now: proven.addingTimeInterval(3600)).highlightConceptName == concept.name)
        let later = proven.addingTimeInterval(Double(Tuning.todayHighlightDays + 1) * EngineFixtures.day)
        #expect(engine.whatsNext(now: later).highlightConceptName == nil, "the highlight changes from day to day")
    }
}
