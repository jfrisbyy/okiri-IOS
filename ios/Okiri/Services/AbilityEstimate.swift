//
//  AbilityEstimate.swift
//  Okiri
//
//  How one graded answer moves the learner's working level (ability θ), as a pure
//  function. Engine accuracy audit C4–C5 (9 December 2026).
//
//  The rule it replaces added `0.06·(1 − p)` on a correct answer, up to one whole band
//  above the item, and took `0.05·p` on a miss. Its fixed point sat at "item difficulty
//  + 1.0" for anyone answering 69 % or better, which is everyone (the feed's flow
//  controller targets 85 %, reviews run near 90 % by design), so the level read one band
//  above the material served and never came down: a learner over-placed at B1 had to
//  answer under 34 % right, near the guess floor, before it dropped.
//
//  The rule here:
//   • What the engine EXPECTS of a learner on an item depends on where θ sits against
//     the item's band: `expectedSuccess` is `Tuning.abilityTargetSuccess` (65 %) for a
//     learner at the centre of the item's band, about 87 % a band above, about 38 % a
//     band below, never under the guess floor.
//   • An answer moves θ by `step · information · (outcome − expected)`: gain and loss
//     are symmetric around the expected rate, so a learner who answers a band's items
//     at the rate that band means stays put, one who does worse comes down, and it
//     takes no near-guessing run to do it.
//   • `information` falls off with distance: a slip on an item two bands below, or a
//     lucky hit two bands above, says little.
//   • A correct answer never carries θ past the CENTRE of the item's own band: easy
//     material answered well for ever is not evidence of a higher level. Only items
//     of the next band can promote.
//   • An answer counts by how independent it was of teaching (`Independence`): a
//     check-in or a probe, asked cold, counts double; the first answer on an item the
//     lesson has just taught counts half; a repeat in the same sitting a quarter.
//

import Foundation

nonisolated enum AbilityEstimate {
    /// The centre of a band on the θ scale (what a placement at that level sets).
    static func centre(of level: CEFRLevel) -> Double { Tuning.placementTheta(for: level) }

    /// The band an item counts as: its stated level, else the band its difficulty sits in.
    static func band(level: CEFRLevel?, difficulty: Double) -> CEFRLevel {
        if let level { return level }
        return CEFRLevel.allCases.min { abs(centre(of: $0) - difficulty) < abs(centre(of: $1) - difficulty) } ?? .A1
    }

    private static func logistic(_ x: Double) -> Double { 1 / (1 + exp(-x)) }

    /// Where θ sits against the item's band, on the logistic's own axis.
    private static func position(theta: Double, band: CEFRLevel) -> Double {
        let target = min(0.99, max(0.01, (Tuning.abilityTargetSuccess - Tuning.abilityGuessFloor)
                                   / max(1e-9, Tuning.abilitySuccessSpan)))
        let offset = log(target / (1 - target))   // so that θ at the band centre expects the target rate
        return Tuning.abilityDiscrimination * (theta - centre(of: band)) + offset
    }

    /// The success rate expected of a learner at `theta` on an item of `band`.
    static func expectedSuccess(theta: Double, band: CEFRLevel) -> Double {
        Tuning.abilityGuessFloor + Tuning.abilitySuccessSpan * logistic(position(theta: theta, band: band))
    }

    /// How much one answer on an item of `band` says about a learner at `theta`, 0…1
    /// (1 where the expected rate changes fastest, falling off on either side).
    static func information(theta: Double, band: CEFRLevel) -> Double {
        let p = logistic(position(theta: theta, band: band))
        return 4 * p * (1 - p)
    }

    /// How much an answer says about the LEVEL, by how independent it was of teaching.
    nonisolated enum Independence: Sendable {
        /// Asked cold: a check-in on something believed known, or a probe of something never taught.
        case cold
        /// A spaced review of an item answered before.
        case spaced
        /// The first answer on an item the lesson has just taught.
        case justTaught
        /// A repeat in the same sitting.
        case sameSitting

        var weight: Double {
            switch self {
            case .cold: return Tuning.abilityColdWeight
            case .spaced: return 1
            case .justTaught: return Tuning.abilityJustTaughtWeight
            case .sameSitting: return Tuning.abilitySameSittingWeight
            }
        }
    }

    /// θ after one graded answer on an item of `level` (or, unstated, of `difficulty`).
    static func updated(theta: Double, correct: Bool, level: CEFRLevel?, difficulty: Double,
                        independence: Independence = .spaced) -> Double {
        guard theta.isFinite else { return Tuning.placementTheta(for: .A1) }
        let band = band(level: level, difficulty: difficulty.isFinite ? difficulty : theta)
        let expected = expectedSuccess(theta: theta, band: band)
        let move = Tuning.abilityStep * independence.weight * information(theta: theta, band: band)
            * ((correct ? 1 : 0) - expected)
        var next = theta + move
        if correct {
            // Never past the centre of the item's own band (and never down on a hit).
            next = max(theta, min(next, max(theta, centre(of: band))))
        }
        return min(Tuning.abilityThetaCeiling, max(Tuning.abilityThetaFloor, next))
    }
}
