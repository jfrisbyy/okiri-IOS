//
//  LevelBeliefTests.swift
//  OkiriTests
//
//  The level belief (`LevelBelief`): the read level follows cold answers in both
//  directions, on the word of at least two skills, and never on teaching. The
//  store's hook (`AppStore.recordReview`) is tested at the end.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct LevelBeliefTests {
    private let now = EngineFixtures.now
    private let day: TimeInterval = 86_400

    // MARK: The belief

    @Test func itStartsOnTheLevelReadWithItsNeighboursOpen() {
        for level in CEFRLevel.allCases {
            let belief = LevelBelief(around: level)
            let p = belief.distribution(now: now)
            #expect(abs(p.reduce(0, +) - 1) < 1e-9)
            let top = p.indices.max { p[$0] < p[$1] }
            #expect(top == CEFRLevel.allCases.firstIndex(of: level))
            #expect(belief.read == level && belief.supportedLevel(now: now) == level)
        }
        // A placement is one noisy read: the levels beside it keep real weight.
        #expect(LevelBelief(around: .B1).probability(atLeast: .B1, now: now) < Tuning.levelBeliefSwitch)
    }

    @Test func oneAnswerNeverMovesTheLevel() {
        for guess in [0.0, 0.25, 0.5] {
            var up = LevelBelief(around: .A1)
            #expect(up.observe(key: "a", band: .A2, correct: true, guess: guess, now: now) == nil)
            #expect(up.observe(key: "a", band: .A2, correct: true, guess: guess, now: now.addingTimeInterval(day)) == nil,
                    "the same skill again is the same fact")
            #expect(up.read == .A1 && up.facts.count == 1)
            var down = LevelBelief(around: .B1)
            #expect(down.observe(key: "b", band: .B1, correct: false, guess: guess, now: now) == nil)
            #expect(down.read == .B1)
        }
    }

    @Test func coldMissesOnTwoSkillsBringTheLevelDown() {
        // Placed B1; the checks on what placement seeded fail at B1 and at A2.
        var belief = LevelBelief(around: .B1)
        #expect(belief.observe(key: "b1-skill", band: .B1, correct: false, guess: 0.25, now: now) == nil)
        let moved = belief.observe(key: "a2-skill", band: .A2, correct: false, guess: 0.25, now: now.addingTimeInterval(day))
        #expect(moved == .A2, "one band at a time: not above A2 is clear, A1 is not yet")
        #expect(belief.read == .A2)
        // Two B1 skills missed, A2 held: A2, and it stays there.
        var other = LevelBelief(around: .B1)
        other.observe(key: "b1-x", band: .B1, correct: false, guess: 0.25, now: now)
        other.observe(key: "a2-x", band: .A2, correct: true, guess: 0.25, now: now)
        #expect(other.read == .B1, "one miss and one hit decide nothing")
        #expect(other.observe(key: "b1-y", band: .B1, correct: false, guess: 0.25, now: now) == .A2)
        for i in 0..<6 { other.observe(key: "a2-\(i)", band: .A2, correct: true, guess: 0.25, now: now.addingTimeInterval(Double(i) * day)) }
        #expect(other.read == .A2)
    }

    @Test func coldHitsOnTwoSkillsOfTheNextBandBringItUp() {
        var belief = LevelBelief(around: .A1)
        #expect(belief.observe(key: "a2-1", band: .A2, correct: true, guess: 0.25, now: now) == nil)
        #expect(belief.observe(key: "a2-2", band: .A2, correct: true, guess: 0.25, now: now) == .A2)
        // Easy material answered well for ever is no evidence of a higher level.
        var easy = LevelBelief(around: .A2)
        for i in 0..<40 { easy.observe(key: "a1-\(i)", band: .A1, correct: true, guess: 0.25, now: now) }
        for i in 0..<40 { easy.observe(key: "a2-\(i)", band: .A2, correct: true, guess: 0.25, now: now) }
        #expect(easy.read == .A2)
        // Nor does it skip a band it has no evidence about.
        var far = LevelBelief(around: .A1)
        for i in 0..<3 { far.observe(key: "a2-\(i)", band: .A2, correct: true, guess: 0.25, now: now) }
        #expect(far.read == .A2)
    }

    @Test func aMissIsNotTakenBackByTheLessonThatFollowsIt() {
        var belief = LevelBelief(around: .B1)
        belief.observe(key: "b1-skill", band: .B1, correct: false, guess: 0.25, now: now)
        belief.observe(key: "a2-skill", band: .A2, correct: false, guess: 0.25, now: now)
        #expect(belief.read == .A2)
        // Both skills are taught and answered right the next day: the level stays.
        let next = now.addingTimeInterval(day)
        #expect(belief.observe(key: "b1-skill", band: .B1, correct: true, guess: 0.25, now: next) == nil)
        #expect(belief.observe(key: "a2-skill", band: .A2, correct: true, guess: 0.25, now: next) == nil)
        let allMissed = belief.facts.allSatisfy { !$0.correct }
        #expect(belief.read == .A2 && allMissed)
        // Held a week later, they count: the learner has them now.
        let later = now.addingTimeInterval((Tuning.levelBeliefMissHoldDays + 1) * day)
        belief.observe(key: "b1-skill", band: .B1, correct: true, guess: 0.25, now: later)
        belief.observe(key: "a2-skill", band: .A2, correct: true, guess: 0.25, now: later)
        let allRight = belief.facts.allSatisfy { $0.correct }
        #expect(allRight)
        // A right answer then a miss: the miss is the fact at once.
        belief.observe(key: "a2-skill", band: .A2, correct: false, guess: 0.25, now: later.addingTimeInterval(60))
        #expect(belief.facts.first { $0.key == "a2-skill" }?.correct == false)
    }

    @Test func factsFadeAndTheListIsBounded() {
        var belief = LevelBelief(around: .B1)
        belief.observe(key: "b1-1", band: .B1, correct: false, guess: 0.25, now: now)
        let fresh = belief.probability(atLeast: .B1, now: now)
        let faded = belief.probability(atLeast: .B1, now: now.addingTimeInterval(120 * day))
        let prior = LevelBelief(around: .B1).probability(atLeast: .B1, now: now)
        #expect(fresh < faded && faded < prior, "an old miss weighs less: \(fresh) \(faded) \(prior)")
        // A fact past the horizon is dropped when the next one arrives.
        belief.observe(key: "b1-2", band: .B1, correct: true, guess: 0.25, now: now.addingTimeInterval((Tuning.levelBeliefFactDays + 1) * day))
        #expect(belief.facts.map(\.key) == ["b1-2"])
        for i in 0..<(Tuning.levelBeliefMaxFacts + 20) {
            belief.observe(key: "k\(i)", band: .A1, correct: true, guess: 0.25, now: now.addingTimeInterval(200 * day))
        }
        #expect(belief.facts.count == Tuning.levelBeliefMaxFacts)
    }

    @Test func heldAbilityNeverCrossesTheEdgeOfTheBandRead() {
        for level in CEFRLevel.allCases {
            for theta in stride(from: -3.0, through: 3.0, by: 0.05) {
                let held = LevelBelief.held(theta, in: level)
                #expect(ConceptSelector.level(forTheta: held, previous: level) == level, "\(level) \(theta) → \(held)")
            }
            let centre = AbilityEstimate.centre(of: level)
            #expect(LevelBelief.held(centre, in: level) == centre, "the centre of a band is inside it")
            // Setting ability to a band's centre re-latches the level read from any other band.
            for previous in CEFRLevel.allCases {
                #expect(ConceptSelector.level(forTheta: centre, previous: previous) == level, "\(previous) → \(level)")
            }
        }
        #expect(LevelBelief.held(.nan, in: .A2) == AbilityEstimate.centre(of: .A2))
    }

    @Test func theLedgerKeepsOneBeliefPerLanguageAndStartsAgainWhenTheLevelWasSetElsewhere() throws {
        let defaults = try #require(UserDefaults(suiteName: "level-belief-\(UUID().uuidString)"))
        var ledger = LevelBeliefLedger()
        #expect(ledger.observe(language: "fr", level: .B1, key: "b1", band: .B1, correct: false, guess: 0.25, now: now, defaults: defaults) == nil)
        #expect(ledger.observe(language: "xx", level: .A1, key: "a2", band: .A2, correct: true, guess: 0.25, now: now, defaults: defaults) == nil)
        // Reopened: both are there.
        var reopened = LevelBeliefLedger()
        #expect(reopened.belief(for: "fr", defaults: defaults)?.facts.map(\.key) == ["b1"])
        #expect(reopened.belief(for: "xx", defaults: defaults)?.read == .A1)
        // A retake placed the learner at A2: French starts again around A2, with this answer only.
        #expect(reopened.observe(language: "fr", level: .A2, key: "a2", band: .A2, correct: true, guess: 0.25, now: now, defaults: defaults) == nil)
        #expect(reopened.belief(for: "fr", defaults: defaults)?.facts.map(\.key) == ["a2"])
        #expect(reopened.belief(for: "xx", defaults: defaults)?.facts.count == 1, "another language is untouched")
        reopened.reset(language: "fr", defaults: defaults)
        var afterOne = LevelBeliefLedger()
        #expect(afterOne.belief(for: "fr", defaults: defaults) == nil)
        #expect(afterOne.belief(for: "xx", defaults: defaults) != nil)
        reopened.reset(defaults: defaults)
        var afterAll = LevelBeliefLedger()
        #expect(afterAll.belief(for: "xx", defaults: defaults) == nil)
    }

    // MARK: The store

    /// A store placed at `level` with one item on each of `skills` (concept id → band).
    private func store(at level: CEFRLevel, skills: [(String, CEFRLevel)]) -> AppStore {
        let store = EngineFixtures.store()
        store.abilityTheta = Tuning.placementTheta(for: level)
        for (id, band) in skills {
            store.concepts.append(Concept(id: id, name: id, category: .grammar, cefrLevel: band, prerequisites: [], description: ""))
            store.gaps.append(EngineFixtures.gap("gap-\(id)", concept: id, level: band))
        }
        return store
    }

    @Test func failedColdChecksBringTheStoresLevelDownAndTeachingCannotBringItBack() {
        let s = store(at: .B1, skills: [("b1-skill", .B1), ("a2-skill", .A2)])
        #expect(s.learnerLevel == .B1)
        // A lesson's ordinary answers, right or wrong, never move the level read.
        for i in 0..<40 {
            s.recordAnswer(gapId: "gap-b1-skill", correct: false, format: .multipleChoice, firstTry: true, isCheckIn: false,
                           now: now.addingTimeInterval(Double(i) * 3_600))
        }
        #expect(s.learnerLevel == .B1, "taught answers stay inside the band: \(s.abilityTheta)")
        #expect(s.levelBelief() == nil, "and they are no fact about the level")
        // The cold checks on what placement seeded fail at B1 and at A2.
        let t = now.addingTimeInterval(3 * day)
        s.recordAnswer(gapId: "gap-b1-skill", correct: false, format: .multipleChoice, firstTry: true, isCheckIn: true, now: t)
        #expect(s.learnerLevel == .B1)
        s.recordAnswer(gapId: "gap-a2-skill", correct: false, format: .multipleChoice, firstTry: true, isCheckIn: true, now: t)
        #expect(s.learnerLevel == .A2)
        #expect(s.abilityTheta == Tuning.placementTheta(for: .A2))
        // The missed B1 skill is taught and practised for days: every answer right.
        for i in 0..<60 {
            s.recordAnswer(gapId: "gap-b1-skill", correct: true, format: .multipleChoice, firstTry: true, isCheckIn: false,
                           now: t.addingTimeInterval(Double(i + 1) * 6 * 3_600))
        }
        #expect(s.learnerLevel == .A2, "the lesson's own successes are not evidence of level: \(s.abilityTheta)")
        // A correct retry is not a cold answer either.
        s.recordAnswer(gapId: "gap-b1-skill", correct: true, format: .multipleChoice, firstTry: false, isCheckIn: true,
                       now: t.addingTimeInterval(30 * day))
        #expect(s.levelBelief()?.facts.first { $0.key == "b1-skill" }?.correct == false)
    }

    @Test func coldHitsAboveTheLevelBringTheStoresLevelUp() {
        let s = store(at: .A1, skills: [("a2-one", .A2), ("a2-two", .A2), ("b1-one", .B1)])
        s.recordAnswer(gapId: "gap-a2-one", correct: true, format: .probe, firstTry: true, isCheckIn: false, now: now)
        #expect(s.learnerLevel == .A1)
        s.recordAnswer(gapId: "gap-a2-two", correct: true, format: .probe, firstTry: true, isCheckIn: false, now: now)
        #expect(s.learnerLevel == .A2)
        // The belief survives a relaunch of the same record, and a wipe clears it.
        #expect(s.levelBelief()?.read == .A2)
        s.resetProgress()
        #expect(s.levelBelief() == nil)
    }
}
