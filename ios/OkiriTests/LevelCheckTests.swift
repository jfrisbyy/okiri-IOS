//
//  LevelCheckTests.swift
//  OkiriTests
//
//  The level check (owner decision D1, 10 December 2026): a few cold items a day at
//  the band the level belief reads and one band above, inside Foundation too.
//  `LevelCheck` (Services/LevelBelief.swift) decides how many, at which band and on
//  which skills; the lesson selector carries them as quick checks; the store books
//  each answer as a fact about the level and nothing else.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
@Suite("Level check (owner decision D1)")
struct LevelCheckTests {
    static let t0 = EngineFixtures.now
    static let day = EngineFixtures.day

    static func skills(_ bands: [CEFRLevel: Int], rested: Bool = true) -> [LevelCheck.Skill] {
        bands.sorted { $0.key.order < $1.key.order }.flatMap { band, count in
            (0..<count).map { LevelCheck.Skill(id: "\(band.rawValue)-\(String(format: "%02d", $0))", band: band, rested: rested) }
        }
    }

    // MARK: Cadence

    @Test("Five a day in the first week, two a day after, one every four days once settled")
    func cadence() {
        var belief = LevelBelief(around: .A2)
        // Nothing asked yet: the first week's count.
        #expect(LevelCheck.allowance(belief, ceiling: .B1, dayKey: "d0", now: Self.t0) == Tuning.levelCheckFirstWeekPerDay)
        #expect(Tuning.levelCheckFirstWeekPerDay == 5)
        for i in 0..<5 {
            #expect(LevelCheck.allowance(belief, ceiling: .B1, dayKey: "d0", now: Self.t0) == 5 - i)
            belief.noteLevelCheck(dayKey: "d0", now: Self.t0)
        }
        #expect(LevelCheck.allowance(belief, ceiling: .B1, dayKey: "d0", now: Self.t0) == 0)
        // The next day starts a new count, still inside the first week.
        let d3 = Self.t0.addingTimeInterval(3 * Self.day)
        #expect(LevelCheck.allowance(belief, ceiling: .B1, dayKey: "d3", now: d3) == 5)
        // After the first week (seven days from the first check): two a day.
        let d8 = Self.t0.addingTimeInterval(8 * Self.day)
        #expect(LevelCheck.allowance(belief, ceiling: .B1, dayKey: "d8", now: d8) == Tuning.levelCheckLaterPerDay)
        #expect(Tuning.levelCheckLaterPerDay == 2)
        belief.noteLevelCheck(dayKey: "d8", now: d8)
        #expect(LevelCheck.allowance(belief, ceiling: .B1, dayKey: "d8", now: d8) == 1)
    }

    /// A belief the answers have settled on A2: A2 skills answered right, B1 skills missed.
    static func settledBelief(at when: Date) -> LevelBelief {
        var belief = LevelBelief(around: .A2)
        for i in 0..<8 {
            belief.observe(key: "a2-\(i)", band: .A2, correct: true, guess: 0.25, now: when)
            belief.observe(key: "b1-\(i)", band: .B1, correct: false, guess: 0.25, now: when)
        }
        return belief
    }

    @Test("A settled belief is visited once every four days")
    func settledCadence() {
        var belief = Self.settledBelief(at: Self.t0)
        #expect(belief.read == .A2)
        #expect(LevelCheck.isSettled(belief, ceiling: .B1, now: Self.t0))
        // Never visited: one item now.
        #expect(LevelCheck.allowance(belief, ceiling: .B1, dayKey: "d0", now: Self.t0) == Tuning.levelCheckSettledPerVisit)
        belief.noteLevelCheck(dayKey: "d0", now: Self.t0)
        #expect(LevelCheck.allowance(belief, ceiling: .B1, dayKey: "d0", now: Self.t0) == 0)
        let d3 = Self.t0.addingTimeInterval(3 * Self.day)
        #expect(LevelCheck.allowance(belief, ceiling: .B1, dayKey: "d3", now: d3) == 0)
        let d4 = Self.t0.addingTimeInterval(4 * Self.day)
        #expect(LevelCheck.allowance(belief, ceiling: .B1, dayKey: "d4", now: d4) == 1)
        #expect(Tuning.levelCheckSettledEveryDays == 4)
    }

    @Test("Levels above the authored bands are folded together, so a B1 belief can settle")
    func foldedCeiling() {
        var belief = LevelBelief(around: .B1)
        for i in 0..<10 { belief.observe(key: "b1-\(i)", band: .B1, correct: true, guess: 0.25, now: Self.t0) }
        // No B2 item exists: B1, B2, C1 and C2 cannot be told apart and count as one.
        let folded = LevelCheck.folded(belief, ceiling: .B1, now: Self.t0)
        #expect(folded.map { $0.level } == [.A1, .A2, .B1])
        #expect(abs(folded.map { $0.p }.reduce(0, +) - 1) < 1e-9)
        #expect(LevelCheck.isSettled(belief, ceiling: .B1, now: Self.t0))
        #expect(!LevelCheck.isSettled(belief, ceiling: .C2, now: Self.t0))
    }

    @Test("A level that has just moved is watched daily for a week, however sure the belief")
    func watchedAfterAChange() {
        var belief = LevelBelief(around: .A1)
        var moved: CEFRLevel? = nil
        for i in 0..<10 {
            if let level = belief.observe(key: "a2-\(i)", band: .A2, correct: true, guess: 0.25, now: Self.t0) { moved = level }
        }
        for i in 0..<10 { belief.observe(key: "b1-\(i)", band: .B1, correct: false, guess: 0.25, now: Self.t0) }
        #expect(moved == .A2)
        #expect(belief.read == .A2)
        #expect(belief.lastChangeAt == Self.t0)
        #expect(!LevelCheck.isSettled(belief, ceiling: .B1, now: Self.t0.addingTimeInterval(Self.day)))
        #expect(LevelCheck.isSettled(belief, ceiling: .B1, now: Self.t0.addingTimeInterval((Tuning.levelCheckWatchDays + 0.5) * Self.day)))
    }

    // MARK: Band and skills

    @Test("The check asks at the band the belief reads and one band above, never further")
    func bandChoice() {
        // A fresh belief around A1: A1 and A2 are the likeliest, so the A2 band separates them.
        let a1 = LevelBelief(around: .A1)
        #expect(LevelCheck.band(a1, ceiling: .B1, supply: [.A1, .A2, .B1], now: Self.t0) == .A2)
        // No A2 skill to ask: the read band instead. No skill at either: nothing.
        #expect(LevelCheck.band(a1, ceiling: .B1, supply: [.A1, .B1], now: Self.t0) == .A1)
        #expect(LevelCheck.band(a1, ceiling: .B1, supply: [.B1], now: Self.t0) == nil)
        // A belief around B1 with content up to B1: the read band (no B2 item exists).
        let b1 = LevelBelief(around: .B1)
        #expect(LevelCheck.band(b1, ceiling: .B1, supply: [.A1, .A2, .B1], now: Self.t0) == .B1)
        // A settled A2 belief still asks inside A2…B1 only.
        let settled = Self.settledBelief(at: Self.t0)
        let band = LevelCheck.band(settled, ceiling: .B1, supply: [.A1, .A2, .B1], now: Self.t0)
        #expect(band == .A2 || band == .B1)
    }

    @Test("The plan takes cold skills of the chosen band, those with no fact first, within the day's count")
    func plan() {
        var belief = LevelBelief(around: .A1)
        let skills = Self.skills([.A1: 6, .A2: 6, .B1: 6])
        let first = LevelCheck.plan(belief, skills: skills, dayKey: "d0", limit: 3, rotation: 0, now: Self.t0)
        #expect(first == ["A2-00", "A2-01", "A2-02"])
        // Rotation varies which equal skill goes first.
        let rotated = LevelCheck.plan(belief, skills: skills, dayKey: "d0", limit: 3, rotation: 4, now: Self.t0)
        #expect(rotated == ["A2-04", "A2-05", "A2-00"])
        // A skill answered lately waits; an unrested skill is never asked.
        belief.observe(key: "A2-00", band: .A2, correct: false, guess: 0.25, now: Self.t0)
        var tired = skills
        tired[tired.firstIndex { $0.id == "A2-01" }!].rested = false
        let next = LevelCheck.plan(belief, skills: tired, dayKey: "d0", limit: 3, rotation: 0, now: Self.t0)
        #expect(!next.contains("A2-00"))
        #expect(!next.contains("A2-01"))
        #expect(next.count == 3)
        #expect(next.allSatisfy { $0.hasPrefix("A2-") })
        // After its rest the answered skill may be asked again, after those never asked.
        let later = Self.t0.addingTimeInterval((Tuning.levelCheckSkillRestDays + 1) * Self.day)
        let again = LevelCheck.plan(belief, skills: skills, dayKey: "later", limit: 6, rotation: 0, now: later)
        #expect(again.last == "A2-00" || !again.contains("A2-00"))
        // The day's count caps the plan.
        for _ in 0..<4 { belief.noteLevelCheck(dayKey: "d0", now: Self.t0) }
        #expect(LevelCheck.plan(belief, skills: skills, dayKey: "d0", limit: 3, rotation: 0, now: Self.t0).count == 1)
        belief.noteLevelCheck(dayKey: "d0", now: Self.t0)
        #expect(LevelCheck.plan(belief, skills: skills, dayKey: "d0", limit: 3, rotation: 0, now: Self.t0).isEmpty)
        // No skill with probe content: nothing to ask.
        #expect(LevelCheck.plan(LevelBelief(around: .A1), skills: [], dayKey: "d0", limit: 3, rotation: 0, now: Self.t0).isEmpty)
    }

    // MARK: The belief's own rules

    @Test("The level changes only at 80 % belief and on the word of two skills")
    func switchThreshold() {
        #expect(Tuning.levelBeliefSwitch == 0.8)
        var belief = LevelBelief(around: .A1)
        // One right answer a band above moves nothing, whatever the arithmetic.
        #expect(belief.observe(key: "s1", band: .A2, correct: true, guess: 0.25, now: Self.t0) == nil)
        #expect(belief.probability(atLeast: .A2, now: Self.t0) < Tuning.levelBeliefSwitch)
        #expect(belief.read == .A1)
        // The second takes P(level ≥ A2) past the line: the level moves.
        #expect(belief.observe(key: "s2", band: .A2, correct: true, guess: 0.25, now: Self.t0) == .A2)
        #expect(belief.probability(atLeast: .A2, now: Self.t0) >= Tuning.levelBeliefSwitch)
    }

    @Test("A level that has just moved does not move straight back")
    func noReversalInsideTheWindow() {
        var belief = LevelBelief(around: .A1)
        belief.observe(key: "up-1", band: .A2, correct: true, guess: 0.25, now: Self.t0)
        belief.observe(key: "up-2", band: .A2, correct: true, guess: 0.25, now: Self.t0)
        #expect(belief.read == .A2)
        #expect(belief.lastChangeUp == true)
        // A run of misses at A2 the next day would bring it down again: it is held.
        let next = Self.t0.addingTimeInterval(Self.day)
        for i in 0..<6 { belief.observe(key: "down-\(i)", band: .A2, correct: false, guess: 0.25, now: next) }
        #expect(belief.read == .A2)
        // It may still go further the same way.
        var rising = LevelBelief(around: .A1)
        rising.observe(key: "up-1", band: .A2, correct: true, guess: 0.25, now: Self.t0)
        rising.observe(key: "up-2", band: .A2, correct: true, guess: 0.25, now: Self.t0)
        for i in 0..<6 { rising.observe(key: "b1-\(i)", band: .B1, correct: true, guess: 0.25, now: next) }
        #expect(rising.read == .B1)
        // Once the window has passed, the same evidence moves it.
        let after = Self.t0.addingTimeInterval((Tuning.levelBeliefReversalDays + 1) * Self.day)
        belief.observe(key: "down-late", band: .A2, correct: false, guess: 0.25, now: after)
        #expect(belief.read == .A1)
    }

    @Test("A belief stored before the level check still decodes")
    func decodesOlderBelief() throws {
        let old = #"{"anchor":"A2","read":"A2","facts":[{"key":"k","band":1,"correct":true,"guess":0.25,"at":0}]}"#
        let belief = try JSONDecoder().decode(LevelBelief.self, from: Data(old.utf8))
        #expect(belief.read == .A2)
        #expect(belief.facts.count == 1)
        #expect(belief.checksAnswered(on: "any") == 0)
        #expect(belief.lastChangeAt == nil)
        let round = try JSONDecoder().decode(LevelBelief.self, from: JSONEncoder().encode(Self.settledBelief(at: Self.t0)))
        #expect(round == Self.settledBelief(at: Self.t0))
    }

    // MARK: In the lesson and the store

    /// A declared beginner inside Foundation, with the shipped shape of content.
    static func beginnerStore() -> (AppStore, EngineDriver) {
        let store = EngineFixtures.store()
        store.foundationContent = EngineFixtures.shippedShapeContent()
        var engine = PlacementEngine(bank: SimulatedRun.placementBank(for: store), seed: 3)
        engine.declareBeginner()
        let driver = EngineDriver(store: store, now: Self.t0)
        store.applyPlacement(engine.result(), isFirstRun: true, now: driver.now)
        return (store, driver)
    }

    static func levelChecks(in selection: SelectionOutput) -> [SelectedItem] {
        selection.items.filter { LevelCheck.isCheckGapId($0.gapId) }
    }

    @Test("The very first lesson carries no level check; the next carries A2 items inside Foundation")
    func foundationLessonCarriesChecks() throws {
        let (store, driver) = Self.beginnerStore()
        #expect(store.isInFoundation)
        #expect(store.learnerLevel == .A1)
        #expect(Self.levelChecks(in: driver.select(.smart)).isEmpty)
        _ = driver.runSmartLesson { _ in true }
        driver.advance(days: 0.1)
        let selection = driver.select(.smart)
        let checks = Self.levelChecks(in: selection)
        #expect(checks.count == Tuning.levelCheckPerLesson)
        // One band above the level read, which engine-10-1 used to forbid inside Foundation.
        #expect(checks.allSatisfy { store.concept($0.conceptId)?.cefrLevel == .A2 })
        #expect(checks.allSatisfy { $0.role == .probe })
        // They read as quick checks, and the lesson's own headline does not count them.
        #expect(checks.allSatisfy { $0.reason.hasPrefix(LessonCopy.quickCheckReasonLead) })
        #expect(selection.targetConceptId != nil)
        // None is on a skill the lesson itself carries.
        let own = Set(selection.items.filter { !LevelCheck.isCheckGapId($0.gapId) }.compactMap { $0.conceptId })
        #expect(checks.allSatisfy { !own.contains($0.conceptId ?? "") })
    }

    @Test("A level-check answer is a fact about the level and nothing else")
    func answerTeachesNothing() throws {
        let (store, driver) = Self.beginnerStore()
        _ = driver.runSmartLesson { _ in true }
        driver.advance(days: 0.1)
        let lesson = try #require(driver.lesson(mode: .smart))
        let checks = lesson.gaps.filter { LevelCheck.isCheckGapId($0.id) }
        #expect(checks.count == Tuning.levelCheckPerLesson)
        #expect(checks.allSatisfy { $0.isProbe })
        // The blind-spot probe keeps its own slot; a level check is never the lesson's probe.
        #expect(lesson.probeGapId.map { !LevelCheck.isCheckGapId($0) } ?? true)
        let conceptIds = checks.compactMap { $0.conceptId }
        let cardsBefore = store.gaps.filter { !$0.isProbe }.count
        let statesBefore = conceptIds.map { store.concept($0)?.state }
        let observedBefore = conceptIds.map { store.concept($0)?.observationCount }
        #expect(statesBefore.allSatisfy { $0 == .neverObserved })

        for gap in checks { driver.answer(gapId: gap.id, correct: true) }

        // No curriculum seeded, no mastery evidence, no skill opened: nothing above A1 is taught.
        #expect(store.gaps.filter { !$0.isProbe }.count == cardsBefore)
        #expect(conceptIds.map { store.concept($0)?.state } == statesBefore)
        #expect(conceptIds.map { store.concept($0)?.observationCount } == observedBefore)
        #expect(store.gaps.filter { !$0.isProbe && $0.cefrLevel != .A1 }.isEmpty)
        #expect(store.isInFoundation)
        // The belief holds one fact per skill, and the day's count moved.
        let belief = try #require(store.levelBelief())
        #expect(Set(belief.facts.map { $0.key }).isSuperset(of: Set(conceptIds)))
        #expect(belief.checksAnswered(on: store.dayKey(driver.now)) == checks.count)
        // Three right answers a band above: the level read moved to A2.
        #expect(store.learnerLevel == .A2)
        // The practice day counts.
        #expect(store.masteryDays.contains(store.dayKey(driver.now)))
        // Answering the same item again adds nothing.
        driver.answer(gapId: checks[0].id, correct: false)
        #expect(store.levelBelief()?.checksAnswered(on: store.dayKey(driver.now)) == checks.count)
    }

    @Test("The day's count holds across lessons, and a settled belief asks nothing until its visit is due")
    func dailyCountAcrossLessons() throws {
        let (store, driver) = Self.beginnerStore()
        _ = driver.runSmartLesson { _ in true }
        var asked = 0
        // A true beginner misses what is above them: the belief settles on A1.
        for _ in 0..<4 {
            driver.advance(days: 0.02)
            guard let lesson = driver.runLesson(.smart(now: driver.now), answering: { gap in !LevelCheck.isCheckGapId(gap.id) }) else { break }
            asked += lesson.gaps.filter { LevelCheck.isCheckGapId($0.id) }.count
        }
        #expect(asked <= Tuning.levelCheckFirstWeekPerDay)
        #expect(asked >= Tuning.levelCheckPerLesson)
        #expect(store.learnerLevel == .A1)
        let belief = try #require(store.levelBelief())
        #expect(LevelCheck.isSettled(belief, ceiling: .B1, now: driver.now))
        // Settled: nothing more the next day, one item once four days have passed.
        driver.advance(days: 1)
        #expect(Self.levelChecks(in: driver.select(.smart)).isEmpty)
        driver.advance(days: Tuning.levelCheckSettledEveryDays)
        #expect(Self.levelChecks(in: driver.select(.smart)).count == Tuning.levelCheckSettledPerVisit)
    }

    @Test("A level-check record is dropped once it is old; the fact stays in the belief")
    func oldRecordsAreDropped() throws {
        let (store, driver) = Self.beginnerStore()
        _ = driver.runSmartLesson { _ in true }
        driver.advance(days: 0.1)
        _ = driver.runLesson(.smart(now: driver.now), answering: { gap in !LevelCheck.isCheckGapId(gap.id) })
        let first = store.gaps.filter { LevelCheck.isCheckGapId($0.id) }.map { $0.id }
        #expect(first.count == Tuning.levelCheckPerLesson)
        let facts = store.levelBelief()?.facts.count ?? 0
        // The next check answered some days later clears the old records.
        driver.advance(days: Tuning.levelCheckSettledEveryDays + Tuning.levelCheckRecordDays)
        _ = driver.runLesson(.smart(now: driver.now), answering: { gap in !LevelCheck.isCheckGapId(gap.id) })
        let now = store.gaps.filter { LevelCheck.isCheckGapId($0.id) }.map { $0.id }
        #expect(!now.isEmpty)
        #expect(Set(now).isDisjoint(with: first))
        #expect((store.levelBelief()?.facts.count ?? 0) > facts, "the belief keeps every fact")
    }

    @Test("A level check is asked as a quick check: one multiple-choice probe, no heart, no retry")
    func askedAsAQuickCheck() throws {
        let (_, driver) = Self.beginnerStore()
        _ = driver.runSmartLesson { _ in true }
        driver.advance(days: 0.1)
        let lesson = try #require(driver.lesson(mode: .smart))
        let schedule = LessonScheduler().schedule(for: lesson, abilityOptionCount: 4, ai: [])
        let questions = schedule.filter { LevelCheck.isCheckGapId($0.gap.id) }
        #expect(questions.count == Tuning.levelCheckPerLesson)
        #expect(questions.allSatisfy { $0.isProbe })
        #expect(questions.allSatisfy { LessonCopy.statusPill(for: $0) == .quickCheck })
        #expect(questions.allSatisfy { $0.answerFormat == .probe })
        // The reason opens as the pill does, so the header does not say it twice.
        #expect(questions.allSatisfy { LessonCopy.questionReasonLine(lesson.reasons[$0.gap.id], pill: .quickCheck) == nil })
    }
}
