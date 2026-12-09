//
//  EvalSupport.swift
//  OkiriTests
//
//  Engine accuracy harness (p24 session 5): shared pieces. Every evaluation in
//  `EngineEval/` drives the REAL engine (AppStore, PlacementEngine, FSRS,
//  ConceptSelector, FeedModel …) against a simulated learner whose ground truth
//  is known, then compares what the engine concluded with that truth.
//
//  Each measurement is printed as one machine-readable line:
//
//      EVAL|<area>|<id>|PASS or FAIL|<value>|<golden>|<description>
//
//  `ios/tools/engine-eval/scorecard.py` turns a harness log into the scorecard
//  table in `docs/engine-accuracy-audit.md`. A golden the engine does not meet
//  yet is recorded with `withKnownIssue` naming its audit finding, so the main
//  harness stays green while the scorecard still reports FAIL; phase B removes
//  the known-issue wrapper when the fix lands.
//
//  No target-language text anywhere: concept ids, numbers and "eval-…" labels.
//

import Foundation
import Testing
@testable import Okiri

// MARK: - Scorecard

enum EvalScorecard {
    /// Print one metric line. Returns whether it met its golden.
    @discardableResult
    static func record(area: String, id: String, value: Double, golden: String, pass: Bool, _ description: String) -> Bool {
        let v = value.isFinite ? String(format: "%.4f", value) : "nan"
        print("EVAL|\(area)|\(id)|\(pass ? "PASS" : "FAIL")|\(v)|\(golden)|\(description)")
        return pass
    }

    /// Free-form detail under a metric (distributions, traces).
    static func detail(area: String, id: String, _ text: String) {
        print("EVALDETAIL|\(area)|\(id)|\(text)")
    }

    /// `value >= floor`.
    @discardableResult
    static func atLeast(_ area: String, _ id: String, _ value: Double, _ floor: Double, _ description: String) -> Bool {
        record(area: area, id: id, value: value, golden: ">= \(fmt(floor))", pass: value >= floor, description)
    }

    /// `value <= ceiling`.
    @discardableResult
    static func atMost(_ area: String, _ id: String, _ value: Double, _ ceiling: Double, _ description: String) -> Bool {
        record(area: area, id: id, value: value, golden: "<= \(fmt(ceiling))", pass: value <= ceiling, description)
    }

    /// `low <= value <= high`.
    @discardableResult
    static func within(_ area: String, _ id: String, _ value: Double, _ range: ClosedRange<Double>, _ description: String) -> Bool {
        record(area: area, id: id, value: value, golden: "in [\(fmt(range.lowerBound)), \(fmt(range.upperBound))]",
               pass: range.contains(value), description)
    }

    static func fmt(_ x: Double) -> String { String(format: "%g", x) }
}

/// Assert a golden; when the engine is known not to meet it yet, the failure is
/// recorded as a known issue tagged with its audit finding instead of failing the run.
func evalExpect(_ pass: Bool, known finding: String? = nil, _ message: String) {
    if let finding {
        withKnownIssue("\(finding): \(message)", isIntermittent: true) {
            #expect(pass, "\(message)")
        }
    } else {
        #expect(pass, "\(message)")
    }
}

// MARK: - A learner with a known CEFR level

/// The ground truth of a learner of a known level: true mastery of every concept
/// as a function of the concept's band relative to the learner's, a guess floor on
/// recognition answers, learning on teaching and practice, and overnight forgetting.
/// The engine never reads any of it.
final class EvalLearner {
    /// The learner's true level; nil = a true beginner.
    let level: CEFRLevel?
    private(set) var truth: [String: Double] = [:]
    var learningRate = 0.35
    var forgetRate = 0.01
    private(set) var rng: SeededGenerator

    /// True mastery by the concept's band minus the learner's band.
    struct Profile: Sendable {
        var belowLevel = 0.95
        var atLevel = 0.80
        var oneAbove = 0.20
        var farAbove = 0.03
        var beginner = 0.02
        /// Vocabulary and grammar can dissociate (a false beginner): added to vocabulary truth.
        var vocabularyBonus = 0.0
    }

    init(level: CEFRLevel?, concepts: [Concept], profile: Profile = Profile(), seed: UInt64) {
        self.level = level
        rng = SeededGenerator(seed: seed)
        for c in concepts {
            var base: Double
            if let level {
                let d = c.cefrLevel.order - level.order
                base = d < 0 ? profile.belowLevel : d == 0 ? profile.atLevel : d == 1 ? profile.oneAbove : profile.farAbove
            } else {
                base = profile.beginner
            }
            if c.category == .vocabulary { base += profile.vocabularyBonus }
            truth[c.id] = min(1, max(0, base + rng.uniform(in: -0.03...0.03)))
        }
    }

    func truth(_ id: String?) -> Double { id.flatMap { truth[$0] } ?? 0 }

    /// Recognition (multiple choice) with `options` choices: a guess floor.
    func pRecognise(_ id: String?, options: Int) -> Double {
        let g = 1 / Double(max(2, options))
        return g + (1 - g) * truth(id)
    }

    /// Recall / production: no guess floor.
    func pRecall(_ id: String?) -> Double { 0.95 * truth(id) }

    func probe(_ id: String?, options: Int) -> Bool { rng.uniform() < pRecognise(id, options: options) }

    /// Practice with feedback: answer, then learn a little.
    func practise(_ id: String?, recall: Bool, options: Int = 4) -> Bool {
        let ok = rng.uniform() < (recall ? pRecall(id) : pRecognise(id, options: options))
        if let id { let t = truth(id); truth[id] = min(1, t + learningRate * 0.5 * (1 - t)) }
        return ok
    }

    func teach(_ id: String?) {
        guard let id else { return }
        let t = truth(id); truth[id] = min(1, t + learningRate * (1 - t))
    }

    func set(_ id: String, _ value: Double) { truth[id] = min(1, max(0, value)) }

    func dayPasses(practised: Set<String>) {
        for (id, v) in truth where !practised.contains(id) { truth[id] = max(0, v * (1 - forgetRate)) }
    }

    func uniform() -> Double { rng.uniform() }
}

// MARK: - Small statistics

enum EvalStats {
    static func mean(_ xs: [Double]) -> Double { xs.isEmpty ? .nan : xs.reduce(0, +) / Double(xs.count) }

    static func share<T>(_ xs: [T], _ where: (T) -> Bool) -> Double {
        xs.isEmpty ? .nan : Double(xs.filter(`where`).count) / Double(xs.count)
    }

    static func quantile(_ xs: [Double], _ q: Double) -> Double {
        guard !xs.isEmpty else { return .nan }
        let s = xs.sorted()
        return s[min(s.count - 1, max(0, Int((Double(s.count - 1) * q).rounded())))]
    }

    /// Expected calibration error over equal-width probability bins.
    static func calibrationError(predicted: [Double], observed: [Bool], bins: Int = 10) -> Double {
        guard !predicted.isEmpty else { return .nan }
        var sumP = [Double](repeating: 0, count: bins), sumO = sumP, n = sumP
        for (p, o) in zip(predicted, observed) {
            let b = min(bins - 1, max(0, Int(p * Double(bins))))
            sumP[b] += p; sumO[b] += o ? 1 : 0; n[b] += 1
        }
        var ece = 0.0
        for b in 0..<bins where n[b] > 0 { ece += n[b] * abs(sumP[b] / n[b] - sumO[b] / n[b]) }
        return ece / Double(predicted.count)
    }
}
