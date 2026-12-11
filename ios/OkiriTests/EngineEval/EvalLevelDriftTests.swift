//
//  EvalLevelDriftTests.swift
//  OkiriTests
//
//  Engine accuracy harness: LEVEL DRIFT. After placement the engine keeps reading
//  the learner's level from practice (θ → `learnerLevel`, latched; `certifiedLevel`
//  for display). A placement is one noisy read, so the level must CORRECT itself:
//  rise for a learner placed too low, fall for one placed too high, and hold
//  steady for one placed right. Learners of known level run the real lesson loop
//  (`EngineDriver`, two lessons a day) from a deliberately wrong start.
//
//  Since 10 December 2026 the lesson loop carries the LEVEL CHECK (owner decision D1:
//  a few cold items a day at the band read and one band above, inside Foundation
//  too), so all three lesson-loop goldens below are asserted.
//
//  Goldens:
//   • under-placed: a true B1 learner who declared "complete beginner" reads ≥ A2
//     by day 7 and B1 by day 21 (≥ 80 % of seeds);
//   • over-placed: a true A1 learner placed B1 (a lucky test) reads ≤ A2 by day 14
//     (≥ 80 % of seeds);
//   • steady: a correctly placed A2 learner changes reported band at most twice
//     in 30 days and ends within one band of A2.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
@Suite("EngineEval · level drift")
struct EvalLevelDriftTests {
    static let area = "level"

    /// Place with `placementTruth` answering (nil = declare beginner), then practise as `practiceTruth`.
    /// Returns the reported level at the end of each day.
    static func trace(placementTruth: CEFRLevel?, declareBeginner: Bool, practiceTruth: CEFRLevel?,
                      days: Int, seed: UInt64) -> (levels: [CEFRLevel], certified: [CEFRLevel]) {
        let store = EngineFixtures.store()
        store.foundationContent = EngineFixtures.shippedShapeContent()
        let placer = EvalLearner(level: placementTruth, concepts: store.concepts, seed: seed &* 11)
        var engine = PlacementEngine(bank: SimulatedRun.placementBank(for: store), seed: seed)
        if declareBeginner {
            engine.declareBeginner()
        } else {
            while let q = engine.next() { engine.record(q, correct: placer.probe(q.conceptId, options: q.options.count)) }
        }
        let driver = EngineDriver(store: store, now: EngineFixtures.now)
        store.applyPlacement(engine.result(), isFirstRun: true, now: driver.now)
        let learner = EvalLearner(level: practiceTruth, concepts: store.concepts, seed: seed &* 13 &+ 5)
        var levels: [CEFRLevel] = []
        var certified: [CEFRLevel] = []
        for _ in 0..<days {
            var practised = Set<String>()
            for _ in 0..<2 {
                if let target = driver.select(.smart).targetConceptId { learner.teach(target) }
                driver.runLesson(.smart(now: driver.now)) { gap in
                    if let c = gap.conceptId { practised.insert(c) }
                    return learner.practise(gap.conceptId, recall: false)
                }
                driver.advance(days: 0.1)
            }
            learner.dayPasses(practised: practised)
            driver.advance(days: 0.8)
            levels.append(store.learnerLevel)
            certified.append(store.certifiedLevel)
        }
        return (levels, certified)
    }

    static func describe(_ t: [CEFRLevel]) -> String { t.map(\.rawValue).joined(separator: " ") }

    @Test("A true B1 learner who declared beginner is promoted")
    func underPlacedRises() {
        let seeds: [UInt64] = Array(1...8)
        var byDay7 = 0, byDay21 = 0
        for seed in seeds {
            let t = Self.trace(placementTruth: nil, declareBeginner: true, practiceTruth: .B1, days: 21, seed: seed)
            if t.levels[6].order >= CEFRLevel.A2.order { byDay7 += 1 }
            if t.levels[20].order >= CEFRLevel.B1.order { byDay21 += 1 }
            EvalScorecard.detail(area: Self.area, id: "L-under-\(seed)", "level: \(Self.describe(t.levels)) | certified: \(Self.describe(t.certified))")
        }
        var ok = EvalScorecard.atLeast(Self.area, "L-under-A2-by7", Double(byDay7) / Double(seeds.count), 0.8,
                                       "true B1 who declared beginner reads ≥ A2 by day 7")
        ok = EvalScorecard.atLeast(Self.area, "L-under-B1-by21", Double(byDay21) / Double(seeds.count), 0.8,
                                   "true B1 who declared beginner reads B1 by day 21") && ok
        evalExpect(ok, "under-placed learner promotion: by7 \(byDay7), by21 \(byDay21) of \(seeds.count)")
    }

    @Test("A true A1 learner placed B1 is brought down")
    func overPlacedFalls() {
        let seeds: [UInt64] = Array(1...16)
        var down = 0
        for seed in seeds {
            let t = Self.trace(placementTruth: .B1, declareBeginner: false, practiceTruth: .A1, days: 14, seed: seed)
            if t.levels[13].order <= CEFRLevel.A2.order { down += 1 }
            EvalScorecard.detail(area: Self.area, id: "L-over-\(seed)", "level: \(Self.describe(t.levels)) | certified: \(Self.describe(t.certified))")
        }
        let ok = EvalScorecard.atLeast(Self.area, "L-over-down-by14", Double(down) / Double(seeds.count), 0.8,
                                       "true A1 placed B1 reads ≤ A2 by day 14")
        evalExpect(ok, "over-placed learner corrected in \(down) of \(seeds.count)")
    }

    @Test("A correctly placed A2 learner reads steadily")
    func steady() {
        let seeds: [UInt64] = Array(1...8)
        var changes: [Double] = []
        var endWithin1 = 0
        for seed in seeds {
            let t = Self.trace(placementTruth: .A2, declareBeginner: false, practiceTruth: .A2, days: 30, seed: seed)
            changes.append(Double(zip(t.levels, t.levels.dropFirst()).filter { $0 != $1 }.count))
            if abs(t.levels.last!.order - CEFRLevel.A2.order) <= 1 { endWithin1 += 1 }
            EvalScorecard.detail(area: Self.area, id: "L-steady-\(seed)", "level: \(Self.describe(t.levels))")
        }
        var ok = EvalScorecard.atMost(Self.area, "L-steady-changes", changes.max() ?? 0, 2, "most band changes in 30 days for a correctly placed A2 learner")
        ok = EvalScorecard.atLeast(Self.area, "L-steady-end", Double(endWithin1) / Double(seeds.count), 1.0, "ends within one band of A2") && ok
        evalExpect(ok, "steady A2: changes \(changes), end within one band \(endWithin1)")
    }

    // MARK: The ability rule on its own evidence

    /// The level `AbilityEstimate` reads after `answers` COLD answers (a check-in, a
    /// probe, a graded feed card: nothing just taught) from a learner of fixed true
    /// level, starting at `start`. Each item sits at the band the engine currently
    /// reads, or one above it every `stretchEvery`-th item (the feed's stretch zone).
    /// The lesson loop above cannot show this: inside Foundation it serves A1 items
    /// to everyone, so it holds no evidence about any other band.
    static func ruleTrace(truth: CEFRLevel, start: CEFRLevel, answers: Int, stretchEvery: Int, seed: UInt64) -> CEFRLevel {
        var rng = SeededGenerator(seed: seed)
        var theta = Tuning.placementTheta(for: start)
        var level = start
        for i in 0..<answers {
            let stretch = stretchEvery > 0 && i % stretchEvery == stretchEvery - 1
            let band = stretch ? (CEFRLevel.allCases.first { $0.order == level.order + 1 } ?? level) : level
            let d = band.order - truth.order
            let knows = d < 0 ? 0.95 : d == 0 ? 0.80 : d == 1 ? 0.20 : 0.03
            let correct = rng.uniform() < 0.25 + 0.75 * knows
            theta = AbilityEstimate.updated(theta: theta, correct: correct, level: band,
                                            difficulty: Tuning.irtDifficulty(for: band), independence: .cold)
            level = ConceptSelector.level(forTheta: theta, previous: level)
        }
        return level
    }

    @Test("The ability rule follows cold evidence: down when over-placed, up on stretch items, never up on its own band")
    func abilityRuleOnColdEvidence() {
        let seeds: [UInt64] = Array(1...40)
        // True A1 read as B1, served cold items at the level the engine reads: 60 answers.
        let down = EvalStats.share(seeds) { Self.ruleTrace(truth: .A1, start: .B1, answers: 60, stretchEvery: 0, seed: $0).order <= CEFRLevel.A2.order }
        // True B1 read as A1, one item in four a band above the reading: 160 answers.
        let up = EvalStats.share(seeds) { Self.ruleTrace(truth: .B1, start: .A1, answers: 160, stretchEvery: 4, seed: $0) == .B1 }
        // True A2 read as A2, the same mix for 600 answers: must still read A2 (no inflation).
        let steady = EvalStats.share(seeds) { Self.ruleTrace(truth: .A2, start: .A2, answers: 600, stretchEvery: 4, seed: $0) == .A2 }
        // True A2 answering ONLY A2 items at their own rate for 600 answers never reads B1.
        let ownBand = EvalStats.share(seeds) { Self.ruleTrace(truth: .A2, start: .A2, answers: 600, stretchEvery: 0, seed: $0).order <= CEFRLevel.A2.order }
        var ok = EvalScorecard.atLeast(Self.area, "L-rule-over-down-60", down, 0.8, "true A1 read as B1 reads ≤ A2 within 60 cold answers at the level read")
        ok = EvalScorecard.atLeast(Self.area, "L-rule-under-up-160", up, 0.8, "true B1 read as A1 reads B1 within 160 cold answers, one in four a band above") && ok
        ok = EvalScorecard.atLeast(Self.area, "L-rule-steady-600", steady, 0.9, "true A2 still reads A2 after 600 cold answers, one in four a band above") && ok
        ok = EvalScorecard.atLeast(Self.area, "L-rule-no-inflation", ownBand, 1.0, "true A2 on A2 items only never reads above A2 in 600 answers") && ok
        evalExpect(ok, "ability rule on cold evidence: down \(down), up \(up), steady \(steady), own band \(ownBand)")
    }
    // MARK: The level belief on cold evidence

    /// The level `LevelBelief` reads after `facts` cold answers, each on a DIFFERENT
    /// skill, one a day, from a learner of fixed true level whom the engine first
    /// reads as `start`. The skills alternate between the band the engine reads (a
    /// check on what it believes known) and one band above (a blind-spot probe at the
    /// frontier): the cold answers lessons already ask once reading is open. Returns
    /// the level read at the end and how many times it changed.
    static func beliefTrace(truth: CEFRLevel, start: CEFRLevel, facts: Int, seed: UInt64) -> (level: CEFRLevel, changes: Int) {
        var rng = SeededGenerator(seed: seed)
        var belief = LevelBelief(around: start)
        var changes = 0
        for i in 0..<facts {
            let read = belief.read
            let above = CEFRLevel.allCases.first { $0.order == read.order + 1 } ?? read
            let band = i % 2 == 0 ? read : above
            let d = band.order - truth.order
            let knows = d < 0 ? 0.95 : d == 0 ? 0.80 : d == 1 ? 0.20 : 0.03
            let correct = rng.uniform() < 0.25 + 0.75 * knows
            let at = EngineFixtures.now.addingTimeInterval(Double(i) * EngineFixtures.day)
            if belief.observe(key: "skill-\(i)", band: band, correct: correct, guess: 0.25, now: at) != nil { changes += 1 }
        }
        return (belief.read, changes)
    }

    @Test("The level belief follows cold evidence both ways and holds a steady learner")
    func levelBeliefOnColdEvidence() {
        let seeds: [UInt64] = Array(1...200)
        func reads(_ truth: CEFRLevel, from start: CEFRLevel, within facts: Int, _ ok: (CEFRLevel) -> Bool) -> Double {
            EvalStats.share(seeds) { ok(Self.beliefTrace(truth: truth, start: start, facts: facts, seed: $0).level) }
        }
        // Two bands off: the first band within 8 cold answers, the right level within 40.
        let down8 = reads(.A1, from: .B1, within: 8) { $0.order <= CEFRLevel.A2.order }
        let down40 = reads(.A1, from: .B1, within: 40) { $0 == .A1 }
        let up8 = reads(.B1, from: .A1, within: 8) { $0.order >= CEFRLevel.A2.order }
        let up40 = reads(.B1, from: .A1, within: 40) { $0 == .B1 }
        // One band off, either way: right within 30.
        let over1 = reads(.A2, from: .B1, within: 30) { $0 == .A2 }
        let under1 = reads(.A2, from: .A1, within: 30) { $0 == .A2 }
        // True A2 read as A2, 120 cold answers over 120 days: reads A2 at the end, and the level changed at most twice.
        let steady = seeds.map { Self.beliefTrace(truth: .A2, start: .A2, facts: 120, seed: $0) }
        let steadyEnd = Double(steady.filter { $0.level == .A2 }.count) / Double(seeds.count)
        let steadyCalm = Double(steady.filter { $0.changes <= 2 }.count) / Double(seeds.count)
        let steadyMean = steady.map { Double($0.changes) }.reduce(0, +) / Double(seeds.count)
        var ok = EvalScorecard.atLeast(Self.area, "L-belief-over-down-8", down8, 0.8, "true A1 read as B1 reads ≤ A2 within 8 cold answers on different skills")
        ok = EvalScorecard.atLeast(Self.area, "L-belief-over-A1-40", down40, 0.8, "true A1 read as B1 reads A1 within 40") && ok
        ok = EvalScorecard.atLeast(Self.area, "L-belief-under-up-8", up8, 0.8, "true B1 read as A1 reads ≥ A2 within 8 cold answers on different skills") && ok
        ok = EvalScorecard.atLeast(Self.area, "L-belief-under-B1-40", up40, 0.8, "true B1 read as A1 reads B1 within 40") && ok
        ok = EvalScorecard.atLeast(Self.area, "L-belief-over1-30", over1, 0.8, "true A2 read as B1 reads A2 within 30") && ok
        ok = EvalScorecard.atLeast(Self.area, "L-belief-under1-30", under1, 0.8, "true A2 read as A1 reads A2 within 30") && ok
        ok = EvalScorecard.atLeast(Self.area, "L-belief-steady-end", steadyEnd, 0.9, "true A2 read as A2 still reads A2 after 120 cold answers in 120 days") && ok
        ok = EvalScorecard.atLeast(Self.area, "L-belief-steady-calm", steadyCalm, 0.9, "the same learner's level changed at most twice") && ok
        // How the share at the right level grows with the number of cold answers (report).
        for facts in [10, 20, 30, 40, 60] {
            let row = [reads(.A1, from: .B1, within: facts) { $0 == .A1 }, reads(.B1, from: .A1, within: facts) { $0 == .B1 },
                       reads(.A2, from: .B1, within: facts) { $0 == .A2 }, reads(.A2, from: .A1, within: facts) { $0 == .A2 }]
            EvalScorecard.detail(area: Self.area, id: "L-belief-right-after-\(facts)",
                                 "A1 read B1 \(row[0]) | B1 read A1 \(row[1]) | A2 read B1 \(row[2]) | A2 read A1 \(row[3])")
        }
        EvalScorecard.detail(area: Self.area, id: "L-belief-steady-mean-changes", "\(steadyMean)")
        evalExpect(ok, "level belief on cold evidence: down \(down8)/\(down40), up \(up8)/\(up40), one band \(over1)/\(under1), steady \(steadyEnd)/\(steadyCalm)")
    }
}
