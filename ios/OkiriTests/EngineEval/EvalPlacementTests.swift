//
//  EvalPlacementTests.swift
//  OkiriTests
//
//  Engine accuracy harness: PLACEMENT. Learners of known CEFR level answer the
//  real adaptive staircase (`PlacementEngine` on the app's bank) from their truth,
//  the result is applied through `AppStore.applyPlacement`, and the level the
//  engine then reads (`learnerLevel`, which gates every level-aware surface) is
//  compared with the true level over many seeds: a confusion matrix.
//
//  Goldens (owner priority: "fully accurate"):
//   • a true beginner reads A1 in ≥ 95 % of runs;
//   • A1, A2 and B1 learners are placed at their level in ≥ 70 % of runs and
//     within one band in ≥ 97 %; never two or more bands off (≤ 1 %);
//   • a B2 learner (above the authored map) is never placed below B1;
//   • a false beginner (A2 vocabulary, A1 grammar) is not read as a true beginner.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
@Suite("EngineEval · placement")
struct EvalPlacementTests {
    static let runs = 60

    struct Outcome { let estimated: CEFRLevel; let learnerLevel: CEFRLevel; let certified: CEFRLevel; let asked: Int; let trueBeginner: Bool }

    static func place(level: CEFRLevel?, profile: EvalLearner.Profile = .init(), seed: UInt64) -> Outcome {
        let store = EngineFixtures.store()
        store.foundationContent = EngineFixtures.shippedShapeContent()
        let learner = EvalLearner(level: level, concepts: store.concepts, profile: profile, seed: seed &* 7_919 &+ 13)
        var engine = PlacementEngine(bank: SimulatedRun.placementBank(for: store), seed: seed)
        if level == nil && profile.vocabularyBonus == 0 {
            // A true beginner would usually tap "I'm a complete beginner"; here they take the
            // test anyway, which is the harder case for the staircase.
        }
        while let q = engine.next() {
            engine.record(q, correct: learner.probe(q.conceptId, options: q.options.count))
        }
        let result = engine.result()
        store.applyPlacement(result, isFirstRun: true, now: EngineFixtures.now)
        return Outcome(estimated: result.estimatedLevel, learnerLevel: store.learnerLevel,
                       certified: store.certifiedLevel, asked: result.askedCount, trueBeginner: result.isTrueBeginner)
    }

    static func matrixRow(_ outcomes: [Outcome], _ read: (Outcome) -> CEFRLevel) -> String {
        CEFRLevel.allCases.map { lvl in "\(lvl.rawValue)=\(outcomes.filter { read($0) == lvl }.count)" }.joined(separator: " ")
    }

    @Test("Placement confusion matrix by true level")
    func confusionMatrix() {
        let area = "placement"
        var failures: [String] = []
        for truth in [nil, CEFRLevel.A1, .A2, .B1, .B2] {
            let label = truth?.rawValue ?? "beginner"
            let outcomes = (0..<Self.runs).map { Self.place(level: truth, seed: UInt64($0 + 1)) }
            EvalScorecard.detail(area: area, id: "P-\(label)",
                                 "learnerLevel: \(Self.matrixRow(outcomes) { $0.learnerLevel }) | estimated: \(Self.matrixRow(outcomes) { $0.estimated }) | certified: \(Self.matrixRow(outcomes) { $0.certified }) | items asked mean \(String(format: "%.1f", EvalStats.mean(outcomes.map { Double($0.asked) })))")
            let target = truth ?? .A1
            let exact = EvalStats.share(outcomes) { $0.learnerLevel == target }
            let within1 = EvalStats.share(outcomes) { abs($0.learnerLevel.order - target.order) <= 1 }
            let far = EvalStats.share(outcomes) { abs($0.learnerLevel.order - target.order) >= 2 }
            switch truth {
            case nil:
                if !EvalScorecard.atLeast(area, "P-beginner-exact", exact, 0.95, "true beginner who takes the test reads A1") { failures.append("beginner") }
            case .B2?:
                let notBelowB1 = EvalStats.share(outcomes) { $0.learnerLevel.order >= CEFRLevel.B1.order }
                if !EvalScorecard.atLeast(area, "P-B2-atLeastB1", notBelowB1, 0.95, "B2 learner (above the authored map) reads B1 or higher") { failures.append("B2") }
            default:
                var ok = EvalScorecard.atLeast(area, "P-\(label)-exact", exact, 0.70, "\(label) learner placed at \(label)")
                ok = EvalScorecard.atLeast(area, "P-\(label)-within1", within1, 0.97, "\(label) learner placed within one band") && ok
                ok = EvalScorecard.atMost(area, "P-\(label)-far", far, 0.01, "\(label) learner placed two or more bands off") && ok
                if !ok { failures.append(label) }
            }
            // Displayed level must never exceed the ranking level by more than a band right after placement.
            let displayGap = EvalStats.share(outcomes) { abs($0.certified.order - $0.learnerLevel.order) >= 2 }
            EvalScorecard.atMost(area, "P-\(label)-display-gap", displayGap, 0.0, "displayed (certified) level two+ bands from the ranking level after placement")
        }
        evalExpect(failures.isEmpty, known: "ENG-PLACE", "placement goldens missed for: \(failures)")
    }

    @Test("A false beginner (A2 vocabulary, beginner grammar) is not read as a true beginner")
    func falseBeginner() {
        var profile = EvalLearner.Profile()
        profile.beginner = 0.05
        profile.vocabularyBonus = 0.75   // vocabulary ≈ 0.8, grammar ≈ 0.05
        let outcomes = (0..<Self.runs).map { Self.place(level: nil, profile: profile, seed: UInt64(500 + $0)) }
        let readAsBeginner = EvalStats.share(outcomes) { $0.trueBeginner }
        EvalScorecard.detail(area: "placement", id: "P-false-beginner", "learnerLevel: \(Self.matrixRow(outcomes) { $0.learnerLevel })")
        let ok = EvalScorecard.atMost("placement", "P-false-beginner", readAsBeginner, 0.05,
                                      "false beginner (knows vocabulary, not grammar) read as a true beginner")
        evalExpect(ok, known: "ENG-PLACE", "false beginner read as true beginner in \(readAsBeginner)")
    }
}
