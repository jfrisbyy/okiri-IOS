//
//  LearnHomeTests.swift
//  FluentFrenchIOSTests
//
//  The feed-first home's view-free rules (redesign pass 2): the level ring reads
//  the full-lessons rule, the Learn path orders a level's authored concepts after
//  their prerequisites and marks each one's state, the practice modules are the
//  owner's six, and every home action reuses an existing lesson start.
//

import Foundation
import Testing
@testable import FluentFrenchIOS

@MainActor
struct LearnHomeTests {
    private let now = EngineFixtures.now

    // MARK: Level ring

    @Test func levelRingCountsMasteredSkillsTowardTheNextLevel() {
        let badge = LevelRingBadge.make(level: .A1, progress: BandProgress(level: .A1, mastered: 3, total: 12))
        #expect(badge.badge == "A1")
        #expect(badge.next == .A2)
        #expect(abs(badge.fraction - 0.25) < 1e-9)
        #expect(badge.line == "3 of 12 skills mastered")
        #expect(badge.goalLine == "9 more skills to master to reach A2")
        #expect(badge.spoken == "Level A1, 3 of 12 skills mastered")

        let one = LevelRingBadge.make(level: .A2, progress: BandProgress(level: .A2, mastered: 4, total: 5))
        #expect(one.goalLine == "1 more skill to master to reach B1")
        #expect(one.learningLine(language: "French") == "Learning French · A2")
    }

    @Test func levelRingNeverPromisesWhatIsNotAuthored() {
        let empty = LevelRingBadge.make(level: .B1, progress: BandProgress(level: .B1, mastered: 0, total: 0))
        #expect(empty.fraction == 0)
        #expect(empty.line == "B1 lessons are on their way")
        #expect(empty.goalLine == "New lessons will open the way to B2")

        let top = LevelRingBadge.make(level: .C2, progress: BandProgress(level: .C2, mastered: 2, total: 2))
        #expect(top.next == nil)
        #expect(top.line == "Every C2 skill mastered")
        #expect(top.goalLine == "The top level — keep it sharp")
    }

    @Test func storeRingFollowsCertifiedLevelNotTheta() {
        let a = EngineFixtures.concept("a", level: .A1)
        let b = EngineFixtures.concept("b", level: .A1)
        let s = EngineFixtures.store(concepts: [a, b], gaps: [], theta: 3.0)
        let ring = s.levelRingBadge
        #expect(ring.level == s.certifiedLevel)
        #expect(ring.progress == s.levelProgress)
    }

    @Test func levelGuideLineNamesPlacementAndTheLevelBeingWorkedOn() {
        #expect(LearnPath.levelSheetLine(placed: true, assessedLevel: .A2, level: .B1)
                == "Placed at A2 · working on B1: master its skills, in lessons or the feed, to move up")
        #expect(LearnPath.levelSheetLine(placed: false, assessedLevel: .A1, level: .A1)
                == "You're working on A1: master its skills, in lessons or the feed, to move up")
        #expect(LearnPath.bandName(.A1) == "Beginner" && LearnPath.bandName(.C2) == "Mastery")
    }

    // MARK: Path

    @Test func orderPutsPrerequisitesFirstAndKeepsTaxonomyOrderOtherwise() {
        let c = EngineFixtures.concept("c", prerequisites: ["a"])
        let a = EngineFixtures.concept("a")
        let b = EngineFixtures.concept("b", prerequisites: ["outside-the-band"])
        let ordered = LearnPath.ordered([c, a, b]).map { $0.id }
        #expect(ordered == ["a", "c", "b"])
    }

    @Test func orderSurvivesACycle() {
        let x = EngineFixtures.concept("x", prerequisites: ["y"])
        let y = EngineFixtures.concept("y", prerequisites: ["x"])
        let ordered = LearnPath.ordered([x, y]).map { $0.id }
        #expect(Set(ordered) == ["x", "y"])
        #expect(ordered.count == 2)
    }

    @Test func stepStatePrefersPassedThenNextThenStarted() {
        #expect(LearnPath.state(of: "a", passed: ["a"], started: ["a"], nextConceptId: "a") == .passed)
        #expect(LearnPath.state(of: "a", passed: [], started: ["a"], nextConceptId: "a") == .next)
        #expect(LearnPath.state(of: "a", passed: [], started: ["a"], nextConceptId: "b") == .started)
        #expect(LearnPath.state(of: "a", passed: [], started: [], nextConceptId: nil) == .upcoming)
        #expect(LearnStepState.upcoming.label == nil)
        #expect(LearnStepState.passed.label == "Passed")
    }

    @Test func unitsAreAuthoredBandsInOrderWithTheirStates() {
        let concepts = [
            EngineFixtures.concept("a2-one", level: .A2),
            EngineFixtures.concept("a1-two", level: .A1, prerequisites: ["a1-one"]),
            EngineFixtures.concept("a1-one", level: .A1),
            EngineFixtures.concept("b1-unauthored", level: .B1),
            EngineFixtures.concept("a1-one", level: .A2),   // a duplicate id counts once, at its first band
        ]
        let units = LearnPath.units(concepts: concepts, teachable: ["a1-one", "a1-two", "a2-one"],
                                    passed: ["a1-one"], started: ["a1-two"], nextConceptId: "a2-one",
                                    current: .A1)
        #expect(units.map { $0.level } == [.A1, .A2], "B1 has nothing authored, so no unit")
        #expect(units.map { $0.number } == [1, 2])
        #expect(units[0].steps.map { $0.id } == ["a1-one", "a1-two"])
        #expect(units[0].steps.map { $0.state } == [.passed, .started])
        #expect(units[0].isCurrent && !units[1].isCurrent)
        #expect(units[0].passed == 1 && units[0].total == 2)
        #expect(units[0].title == "Unit 1 · A1 Beginner")
        #expect(units[0].progressLine == "1 of 2 passed")
        #expect(units[1].steps.map { $0.state } == [.next])
    }

    @Test func storePathMarksPassesFromFullLessons() {
        let a = EngineFixtures.concept("definite-articles", level: .A1)
        let s = EngineFixtures.store(concepts: [a], gaps: [])
        s.noteFullLessonPass(conceptId: "definite-articles", now: now)
        let units = s.learnPath(now: now)
        let step = units.flatMap { $0.steps }.first { $0.id == "definite-articles" }
        if s.teachableConceptIds(now: now).contains("definite-articles") {
            #expect(step?.state == .passed)
        } else {
            #expect(step == nil, "an unauthored concept never shows on the path")
        }
    }

    // MARK: Modules and starts

    @Test func practiceModulesAreTheOwnersSixAllWithAShortLine() {
        #expect(LearnModule.allCases.map { $0.title } == ["Speak", "Talk", "Read", "Review", "Listen", "Watch"])
        for module in LearnModule.allCases {
            #expect(!module.subtitle.isEmpty)
            #expect(!module.systemImage.isEmpty)
        }
        #expect(LearnModule.review.modality == nil)
        #expect(LearnModule.talk.modality == .speaking)
    }

    @Test func reviewUsesDueNowThenTheQueue() {
        #expect(LearnStart.reviewScope(dueNow: 3) == .dueNow)
        #expect(LearnStart.reviewScope(dueNow: 0) == .reviewQueue)
    }

    @Test func everyStartAnswersWithALessonOrAHeadline() {
        let s = EngineFixtures.store()
        for start in LearnStart.allCases {
            switch s.lessonOutcome(for: start, now: now) {
            case .lesson(let lesson):
                #expect(!lesson.gaps.isEmpty)
                if start == .capstone { #expect(lesson.isCapstone) }
            case .empty(let headline):
                #expect(!headline.isEmpty)
            }
        }
    }

    @Test func capstoneReadinessFollowsTheCadence() {
        let s = EngineFixtures.store()
        s.lessonsSinceCapstone = 0
        #expect(!s.isCapstoneReady)
        s.lessonsSinceCapstone = Tuning.capstoneEveryNLessons
        #expect(s.isCapstoneReady)
    }
}
