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
        evalExpect(ok, known: "ENG-LEVEL-UP", "under-placed learner promotion: by7 \(byDay7), by21 \(byDay21) of \(seeds.count)")
    }

    @Test("A true A1 learner placed B1 is brought down")
    func overPlacedFalls() {
        let seeds: [UInt64] = Array(1...8)
        var down = 0
        for seed in seeds {
            let t = Self.trace(placementTruth: .B1, declareBeginner: false, practiceTruth: .A1, days: 14, seed: seed)
            if t.levels[13].order <= CEFRLevel.A2.order { down += 1 }
            EvalScorecard.detail(area: Self.area, id: "L-over-\(seed)", "level: \(Self.describe(t.levels)) | certified: \(Self.describe(t.certified))")
        }
        let ok = EvalScorecard.atLeast(Self.area, "L-over-down-by14", Double(down) / Double(seeds.count), 0.8,
                                       "true A1 placed B1 reads ≤ A2 by day 14")
        evalExpect(ok, known: "ENG-LEVEL-DOWN", "over-placed learner corrected in \(down) of \(seeds.count)")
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
        evalExpect(ok, known: "ENG-LEVEL-STEADY", "steady A2: changes \(changes), end within one band \(endWithin1)")
    }
}
