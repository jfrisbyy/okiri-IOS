//
//  EvalMasteryTests.swift
//  OkiriTests
//
//  Engine accuracy harness: MASTERY. A learner of FIXED true ability on one
//  concept (no learning, so the engine's estimator is what is measured) answers
//  that concept's items through the real evidence entry point
//  (`AppStore.recordAnswer`: grade mapping, format weights, FSRS, the Beta
//  estimate, the proof ledger and `MasteryRule`) at a realistic daily mix of
//  formats. The engine's verdict (`provenConceptIds`, `state == .mastered`) is
//  compared with the truth.
//
//  Then the full lesson loop (`EngineDriver`, the app's Select → Assemble →
//  Update) runs a learner of known level for 30 days and the engine's mastered
//  set is scored for precision against the learner's truth.
//
//  Goldens:
//   • false certification: true ability ≤ 0.5 is proven in ≤ 2 % of runs over
//     21 days; 0.65 in ≤ 20 %;
//   • true ability 0.95 is proven within 7 days in ≥ 90 % of runs;
//   • a proven concept the learner has since forgotten (truth 0.3) leaves the
//     mastered state within 10 days of answering in ≥ 90 % of runs;
//   • lesson loop: ≥ 90 % of concepts the engine holds as mastered are truly
//     held (truth ≥ 0.7) at day 30.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
@Suite("EngineEval · mastery")
struct EvalMasteryTests {
    static let area = "mastery"
    static let conceptId = "negation"
    static let day: TimeInterval = 86_400

    /// One store holding the taxonomy and twelve synthetic items for the concept.
    static func store() -> AppStore {
        let s = EngineFixtures.store()
        let content = EngineFixtures.syntheticContent(for: [conceptId], itemsEach: 12)
        s.foundationContent = content
        s.gaps = content(EngineFixtures.now)
        return s
    }

    /// The day's mix of answers: three recognition (4 options), one cloze, one translation.
    static let dailyFormats: [AnswerFormat] = [.multipleChoice, .multipleChoice, .fillBlank, .multipleChoice, .translation]

    struct Run { let provenDay: Int?; let masteredAtEnd: Bool }

    /// `ability` is the true probability of KNOWING the item; recognition adds a guess among the options shown.
    static func run(ability: Double, days: Int, seed: UInt64) -> Run {
        let s = store()
        var rng = SeededGenerator(seed: seed)
        let gapIds = s.gaps.filter { $0.conceptId == conceptId }.map(\.id)
        // The learner guesses among the options the engine presents.
        let guess = 1 / Double(s.optionCount)
        var provenDay: Int? = nil
        var k = 0
        for d in 0..<days {
            let dayStart = EngineFixtures.now.addingTimeInterval(Double(d) * day + 9 * 3_600)
            for (i, format) in dailyFormats.enumerated() {
                let recognition = Tuning.masteryEvidence(for: format) == [.recognition]
                let p = recognition ? guess + (1 - guess) * ability : 0.95 * ability
                let correct = rng.uniform() < p
                s.recordAnswer(gapId: gapIds[k % gapIds.count], correct: correct, format: format, firstTry: true,
                               now: dayStart.addingTimeInterval(Double(i) * 120))
                k += 1
            }
            if provenDay == nil && s.provenConceptIds.contains(conceptId) { provenDay = d }
        }
        return Run(provenDay: provenDay, masteredAtEnd: s.concept(conceptId)?.state == .mastered)
    }

    @Test("False certification and time to proof by true ability")
    func certificationByAbility() {
        // 300 runs per ability: at 100 the two goldens that pull against each other (≤ 2 %
        // false certification at 0.5, ≥ 90 % proven in a week at 0.95) moved by a run or
        // two with the seeds, more than the margin either has.
        let runs = 300
        var failures: [String] = []
        for ability in [0.0, 0.3, 0.5, 0.65, 0.8, 0.95] {
            let results = (0..<runs).map { Self.run(ability: ability, days: 21, seed: UInt64(1_000 + $0) &* 31 &+ UInt64(ability * 100)) }
            let proven = EvalStats.share(results) { $0.provenDay != nil }
            let by7 = EvalStats.share(results) { ($0.provenDay ?? 99) < 7 }
            let medianDay = EvalStats.quantile(results.compactMap { $0.provenDay.map(Double.init) }, 0.5)
            EvalScorecard.detail(area: Self.area, id: "M-ability-\(ability)",
                                 "proven by day 21: \(proven); by day 7: \(by7); median proof day \(medianDay); mastered at end \(EvalStats.share(results) { $0.masteredAtEnd })")
            switch ability {
            case ...0.5:
                if !EvalScorecard.atMost(Self.area, "M-false-cert-\(ability)", proven, 0.02, "concept proven within 21 days at true ability \(ability)") { failures.append("\(ability)") }
            case 0.65:
                if !EvalScorecard.atMost(Self.area, "M-false-cert-0.65", proven, 0.20, "concept proven within 21 days at true ability 0.65") { failures.append("0.65") }
            case 0.95:
                if !EvalScorecard.atLeast(Self.area, "M-time-to-proof-0.95", by7, 0.90, "concept proven within 7 days at true ability 0.95") { failures.append("0.95") }
            default:
                EvalScorecard.record(area: Self.area, id: "M-proven-\(ability)", value: proven, golden: "report", pass: true, "concept proven within 21 days at true ability \(ability)")
            }
        }
        evalExpect(failures.isEmpty, "mastery goldens missed at abilities \(failures)")
    }

    @Test("A forgotten concept leaves the mastered state")
    func forgottenConceptDemotes() {
        let runs = 100
        var demotedWithin10 = 0
        var proven = 0
        for r in 0..<runs {
            let s = Self.store()
            var rng = SeededGenerator(seed: UInt64(7_000 + r))
            let gapIds = s.gaps.filter { $0.conceptId == Self.conceptId }.map(\.id)
            let guess = 1 / Double(s.optionCount)
            var k = 0
            func answer(ability: Double, d: Int) {
                let dayStart = EngineFixtures.now.addingTimeInterval(Double(d) * Self.day + 9 * 3_600)
                for (i, format) in Self.dailyFormats.enumerated() {
                    let recognition = Tuning.masteryEvidence(for: format) == [.recognition]
                    let p = recognition ? guess + (1 - guess) * ability : 0.95 * ability
                    s.recordAnswer(gapId: gapIds[k % gapIds.count], correct: rng.uniform() < p, format: format, firstTry: true,
                                   now: dayStart.addingTimeInterval(Double(i) * 120))
                    k += 1
                }
            }
            for d in 0..<10 { answer(ability: 0.97, d: d) }
            guard s.concept(Self.conceptId)?.state == .mastered else { continue }
            proven += 1
            // 30 days away, then the learner has truly forgotten (0.3) and answers 5 a day.
            for d in 40..<50 {
                answer(ability: 0.3, d: d)
                if s.concept(Self.conceptId)?.state != .mastered { demotedWithin10 += 1; break }
            }
        }
        let rate = proven == 0 ? .nan : Double(demotedWithin10) / Double(proven)
        EvalScorecard.detail(area: Self.area, id: "M-forgotten", "mastered after 10 strong days: \(proven)/\(runs)")
        let ok = EvalScorecard.atLeast(Self.area, "M-forgotten-demotes", rate, 0.90,
                                       "a mastered concept answered at truth 0.3 leaves .mastered within 10 days")
        evalExpect(ok, "forgotten concept demoted in \(rate) of runs")
    }

    @Test("Lesson loop: the engine's mastered set is truly held")
    func lessonLoopPrecision() {
        var precisions: [Double] = []
        var recalls: [Double] = []
        var levels: [String] = []
        for seed in 1...6 {
            let store = EngineFixtures.store()
            store.foundationContent = EngineFixtures.shippedShapeContent()
            let learner = EvalLearner(level: .A2, concepts: store.concepts, seed: UInt64(seed) &* 97)
            var engine = PlacementEngine(bank: SimulatedRun.placementBank(for: store), seed: UInt64(seed))
            while let q = engine.next() { engine.record(q, correct: learner.probe(q.conceptId, options: q.options.count)) }
            let driver = EngineDriver(store: store, now: EngineFixtures.now)
            store.applyPlacement(engine.result(), isFirstRun: true, now: driver.now)
            for _ in 0..<30 {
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
            }
            let mastered = store.concepts.filter { $0.state == .mastered && !$0.isProvisional }.map(\.id)
            let held = mastered.filter { learner.truth($0) >= 0.7 }
            let trulyHeldTaught = store.concepts.filter { $0.observationCount > 0 && learner.truth($0.id) >= 0.85 }.map(\.id)
            precisions.append(mastered.isEmpty ? 1 : Double(held.count) / Double(mastered.count))
            recalls.append(trulyHeldTaught.isEmpty ? 1 : Double(trulyHeldTaught.filter { mastered.contains($0) }.count) / Double(trulyHeldTaught.count))
            levels.append(store.learnerLevel.rawValue + "/" + store.certifiedLevel.rawValue)
        }
        EvalScorecard.detail(area: Self.area, id: "M-loop", "precision per seed \(precisions.map { String(format: "%.2f", $0) }); recall \(recalls.map { String(format: "%.2f", $0) }); level/certified at day 30 \(levels)")
        var ok = EvalScorecard.atLeast(Self.area, "M-loop-precision", EvalStats.mean(precisions), 0.90,
                                       "share of engine-mastered (non-provisional) concepts truly held at day 30 (A2 learner, 2 lessons/day)")
        ok = EvalScorecard.atLeast(Self.area, "M-loop-recall", EvalStats.mean(recalls), 0.50,
                                   "share of practised concepts truly held (truth ≥ 0.85) that the engine credits") && ok
        evalExpect(ok, "lesson-loop precision \(precisions) recall \(recalls)")
    }
}
