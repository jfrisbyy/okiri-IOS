//
//  EvalSchedulerTests.swift
//  OkiriTests
//
//  Engine accuracy harness: SPACED REVIEW. The app's scheduler (`FSRS.review`,
//  "FSRS-style", custom growth and lapse terms) is driven by a simulated memory
//  whose forgetting follows the published FSRS-4.5 model with its default
//  parameters — the best-validated public model of real learners' recall — with
//  per-item variation. At every review the engine schedules, the learner recalls
//  with the TRUE probability; the engine's own retrievability at that moment is its
//  prediction. A scheduler that targets `Tuning.fsrsRequestRetention` (0.9) is
//  accurate when the learner actually recalls about that often at the reviews it
//  schedules, at the first review and still at the tenth.
//
//  Goldens:
//   • observed recall at scheduled reviews within ±0.07 of the requested retention,
//     overall and at reviews 5+ (no runaway intervals);
//   • calibration error of the engine's predicted recall ≤ 0.08;
//   • a second correct answer moments after the first (same session) barely
//     moves stability (≤ 1.25×): a fact cannot be "spaced" in one sitting;
//   • a correct answer always schedules later than a miss would, and stability
//     never shrinks on a success.
//

import Foundation
import Testing
@testable import Okiri

/// FSRS-4.5 with its published default weights: the TRUE memory of a simulated item.
struct EvalTrueMemory {
    static let w: [Double] = [0.4872, 1.4003, 3.7145, 13.8206, 5.1618, 1.2298, 0.8975, 0.031, 1.6474,
                              0.1367, 1.0461, 2.1072, 0.0793, 0.3246, 1.587, 0.2272, 2.8755]
    static let decay = -0.5
    static let factor = 19.0 / 81.0

    var stability: Double
    var difficulty: Double
    var last: Date
    /// Per-item multiplier on stability growth (item heterogeneity).
    let ease: Double

    init(firstGrade g: Int, at t: Date, ease: Double) {
        stability = Self.w[g - 1] * ease
        difficulty = Self.initialDifficulty(g)
        last = t
        self.ease = ease
    }

    static func initialDifficulty(_ g: Int) -> Double { min(10, max(1, w[4] - Double(g - 3) * w[5])) }

    func recall(at t: Date) -> Double {
        let days = max(0, t.timeIntervalSince(last) / 86_400)
        return pow(1 + Self.factor * days / stability, Self.decay)
    }

    mutating func review(grade g: Int, at t: Date) {
        let r = recall(at: t)
        let w = Self.w
        let d0 = Self.initialDifficulty(3)
        difficulty = min(10, max(1, w[7] * d0 + (1 - w[7]) * (difficulty - w[6] * Double(g - 3))))
        if g == 1 {
            stability = w[11] * pow(difficulty, -w[12]) * (pow(stability + 1, w[13]) - 1) * exp(w[14] * (1 - r))
        } else {
            let hard = g == 2 ? w[15] : 1, easy = g == 4 ? w[16] : 1
            let inc = exp(w[8]) * (11 - difficulty) * pow(stability, -w[9]) * (exp(w[10] * (1 - r)) - 1) * hard * easy
            stability *= 1 + inc * ease
        }
        last = t
    }
}

@MainActor
@Suite("EngineEval · spaced review")
struct EvalSchedulerTests {
    static let area = "review"

    struct ReviewEvent { let rep: Int; let predicted: Double; let recalled: Bool; let intervalDays: Double }

    /// Simulate `items` items for `horizonDays`, reviewed exactly when the engine schedules them.
    static func simulate(items: Int = 400, horizonDays: Double = 365, seed: UInt64 = 42) -> [ReviewEvent] {
        var rng = SeededGenerator(seed: seed)
        var events: [ReviewEvent] = []
        let start = EngineFixtures.now
        for _ in 0..<items {
            // Item ease: log-normal around 1 (σ ≈ 0.4).
            let u1 = max(1e-9, rng.uniform()), u2 = rng.uniform()
            let z = sqrt(-2 * log(u1)) * cos(2 * .pi * u2)
            let ease = exp(0.4 * z)
            // First encounter: the item is taught, then answered right away (the app's lesson).
            var engine = FSRS.review(state: FSRS.makeUnseenState(now: start), grade: .good, now: start)
            var truth = EvalTrueMemory(firstGrade: 3, at: start, ease: ease)
            var rep = 1
            var t = start
            while true {
                let due = engine.dueAt
                guard due.timeIntervalSince(start) < horizonDays * 86_400 else { break }
                let interval = due.timeIntervalSince(t) / 86_400
                t = due
                let predicted = FSRS.retrievability(state: engine, now: t)
                let recalled = rng.uniform() < truth.recall(at: t)
                rep += 1
                events.append(ReviewEvent(rep: rep, predicted: predicted, recalled: recalled, intervalDays: interval))
                engine = FSRS.review(state: engine, grade: recalled ? .good : .again, now: t)
                truth.review(grade: recalled ? 3 : 1, at: t)
            }
        }
        return events
    }

    @Test("Recall at scheduled reviews matches the requested retention")
    func calibration() {
        let events = Self.simulate()
        let target = Tuning.fsrsRequestRetention
        let overall = EvalStats.mean(events.map { $0.recalled ? 1 : 0 })
        let late = events.filter { $0.rep >= 5 }
        let lateRecall = EvalStats.mean(late.map { $0.recalled ? 1 : 0 })
        let early = events.filter { $0.rep <= 3 }
        let earlyRecall = EvalStats.mean(early.map { $0.recalled ? 1 : 0 })
        let ece = EvalStats.calibrationError(predicted: events.map { $0.predicted }, observed: events.map { $0.recalled })
        var byRep: [String] = []
        for rep in 2...10 {
            let e = events.filter { $0.rep == rep }
            guard !e.isEmpty else { continue }
            byRep.append("rep\(rep): n=\(e.count) recall=\(String(format: "%.2f", EvalStats.mean(e.map { $0.recalled ? 1 : 0 }))) medInterval=\(String(format: "%.1f", EvalStats.quantile(e.map { $0.intervalDays }, 0.5)))d")
        }
        EvalScorecard.detail(area: Self.area, id: "R-calibration", byRep.joined(separator: "; "))
        EvalScorecard.detail(area: Self.area, id: "R-load", "reviews per item over a year: \(String(format: "%.1f", Double(events.count) / 400))")
        var ok = EvalScorecard.within(Self.area, "R-recall-overall", overall, (target - 0.07)...(target + 0.07),
                                      "observed recall at the reviews the scheduler sets (target \(target))")
        ok = EvalScorecard.within(Self.area, "R-recall-early", earlyRecall, (target - 0.07)...(target + 0.07),
                                  "observed recall at reviews 2-3") && ok
        ok = EvalScorecard.within(Self.area, "R-recall-late", lateRecall, (target - 0.07)...(target + 0.07),
                                  "observed recall at reviews 5+ (runaway intervals show here)") && ok
        ok = EvalScorecard.atMost(Self.area, "R-ece", ece, 0.08, "calibration error of the engine's predicted recall") && ok
        evalExpect(ok, known: "ENG-FSRS", "scheduler recall: overall \(overall), early \(earlyRecall), late \(lateRecall), ECE \(ece)")
    }

    @Test("Answering the same item twice in one sitting does not space it")
    func sameSessionRepeat() {
        let t0 = EngineFixtures.now
        // An item already in review: learned, reviewed once a few days later.
        var s = FSRS.review(state: FSRS.makeUnseenState(now: t0), grade: .good, now: t0)
        let t1 = s.dueAt
        s = FSRS.review(state: s, grade: .good, now: t1)
        let before = s.stability
        let again = FSRS.review(state: s, grade: .good, now: t1.addingTimeInterval(60))
        let ratio = again.stability / before
        let ok = EvalScorecard.atMost(Self.area, "R-same-session", ratio, 1.25,
                                      "stability growth from a second correct answer 60 s after the first")
        evalExpect(ok, known: "ENG-FSRS-CRAM", "same-session repeat grew stability ×\(ratio)")
    }

    @Test("Successes never shrink stability; a miss always comes back sooner than a hit")
    func monotone() {
        var violations = 0
        var checked = 0
        var rng = SeededGenerator(seed: 9)
        for _ in 0..<300 {
            var s = FSRS.review(state: FSRS.makeUnseenState(now: EngineFixtures.now), grade: .good, now: EngineFixtures.now)
            for _ in 0..<8 {
                let gap = s.dueAt.timeIntervalSince(s.lastReviewAt ?? EngineFixtures.now) * rng.uniform(in: 0.2...2.0)
                let t = (s.lastReviewAt ?? EngineFixtures.now).addingTimeInterval(gap)
                let hit = FSRS.review(state: s, grade: .good, now: t)
                let hard = FSRS.review(state: s, grade: .hard, now: t)
                let miss = FSRS.review(state: s, grade: .again, now: t)
                checked += 1
                if hit.stability < s.stability || hard.stability < s.stability * 0.999 || miss.dueAt >= hit.dueAt || hard.dueAt > hit.dueAt { violations += 1 }
                s = rng.uniform() < 0.85 ? hit : miss
            }
        }
        let rate = Double(violations) / Double(checked)
        let ok = EvalScorecard.atMost(Self.area, "R-monotone", rate, 0, "share of reviews where a success shrinks stability or a miss is not sooner")
        evalExpect(ok, known: "ENG-FSRS-MONO", "monotonicity violations \(violations)/\(checked)")
    }
}
