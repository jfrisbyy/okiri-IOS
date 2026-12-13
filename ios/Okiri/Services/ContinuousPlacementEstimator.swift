import Foundation

nonisolated enum ContinuousPlacementSkill: String, Codable, CaseIterable, Hashable, Sendable {
    case reading, listening, vocabulary, grammar, speaking, writing
}

nonisolated struct ContinuousPlacementBelief: Equatable, Sendable {
    let mean: Double
    let standardError: Double
    /// Direct observations of this skill. A count of zero denotes a prior or borrowed estimate.
    let observationCount: Int
}

nonisolated struct ContinuousPlacementSignal: Equatable, Sendable {
    let skill: ContinuousPlacementSkill
    let difficulty: Double
    let discrimination: Double
    let guess: Double
    let correct: Bool
    let weight: Double
    let occurredAt: Date
    var eligibleForStartingPoint = true
}

/// An approximate working estimate. Its bands use the existing engine scale until
/// language- and skill-specific anchor cuts are calibrated.
nonisolated struct ContinuousPlacementEstimate: Sendable {
    private static let secondsPerDay = 86_400.0

    static func calibrationDeadline(from start: Date) -> Date {
        start.addingTimeInterval(Tuning.continuousPlacementCalibrationDays * secondsPerDay)
    }

    private let working: Gaussian
    // Correlation informs the working profile, but only grammar and vocabulary
    // responses are eligible to move the displayed starting floor.
    private let floor: Gaussian

    init(signals: [ContinuousPlacementSignal], now: Date) {
        var working = Gaussian(skills: ContinuousPlacementSkill.allCases)
        var floor = Gaussian(skills: [.grammar, .vocabulary])
        let pastSignals = signals.filter { $0.occurredAt.timeIntervalSince1970.isFinite && $0.occurredAt <= now }
        for signal in pastSignals.sorted(by: { $0.occurredAt < $1.occurredAt }) {
            guard let item = Item(difficulty: signal.difficulty, discrimination: signal.discrimination, guess: signal.guess),
                  Self.validWeight(signal.weight) else { continue }
            working.observe(signal, item: item)
            if signal.eligibleForStartingPoint { floor.observe(signal, item: item) }
        }
        working.advance(to: now)
        floor.advance(to: now)
        self.working = working
        self.floor = floor
    }

    func belief(for skill: ContinuousPlacementSkill) -> ContinuousPlacementBelief {
        working.belief(for: skill)
    }

    /// A provisional engine band for a skill with direct observations.
    func workingBand(for skill: ContinuousPlacementSkill) -> CEFRLevel? {
        let belief = belief(for: skill)
        guard belief.observationCount > 0 else { return nil }
        return CEFRLevel.allCases.last { belief.mean >= Tuning.levelThetaFloor(for: $0) } ?? .A1
    }

    /// Predicts success by integrating over the working skill belief.
    func predictedSuccess(skill: ContinuousPlacementSkill, difficulty: Double, discrimination: Double, guess: Double) -> Double {
        guard let item = Item(difficulty: difficulty, discrimination: discrimination, guess: guess) else { return 0 }
        return Self.successProbability(item, under: belief(for: skill))
    }

    /// Expected reduction in the requested skill's posterior variance for one answer.
    func informationGain(
        skill: ContinuousPlacementSkill, difficulty: Double, discrimination: Double, guess: Double, weight: Double
    ) -> Double {
        guard let item = Item(difficulty: difficulty, discrimination: discrimination, guess: guess),
              Self.validWeight(weight) else { return 0 }
        let belief = belief(for: skill)
        let variance = belief.standardError * belief.standardError
        let probability = Self.successProbability(item, under: belief)
        let successVariance = Self.posterior(item, under: belief, correct: true, weight: weight)?.variance ?? variance
        let failureVariance = Self.posterior(item, under: belief, correct: false, weight: weight)?.variance ?? variance
        return max(0, variance - (probability * successVariance + (1 - probability) * failureVariance))
    }

    /// Returns the proposed starting band once the model has enough evidence or
    /// the calibration days have elapsed. A caller may retain a band it already committed.
    func startingBand(now: Date, beganAt: Date) -> CEFRLevel? {
        let elapsed = now.timeIntervalSince(beganAt)
        guard elapsed.isFinite, elapsed >= 0 else { return nil }
        let atDeadline = now >= Self.calibrationDeadline(from: beganAt)
        var floor = floor
        floor.advance(to: now)
        let grammar = floor.belief(for: .grammar)
        let vocabulary = floor.belief(for: .vocabulary)
        guard grammar.observationCount > 0, vocabulary.observationCount > 0 else {
            return atDeadline ? .A1 : nil
        }

        let bands = CEFRLevel.allCases
        let boundaries = bands.map { Tuning.levelThetaFloor(for: $0) }
        let grammarSurvival = boundaries.map { Self.survival($0, under: grammar) }
        let vocabularySurvival = boundaries.map { Self.survival($0, under: vocabulary) }
        let conservativeBand = bands.indices.last {
            grammarSurvival[$0] >= Tuning.continuousPlacementFloorProbability
                && vocabularySurvival[$0] >= Tuning.continuousPlacementFloorProbability
        } ?? bands.startIndex
        if atDeadline { return bands[conservativeBand] }

        let correlation = floor.covariance[0][1] / (grammar.standardError * vocabulary.standardError)
        let jointSurvival = boundaries.map { cut in
            Self.jointSurvival(cut, grammar: grammar, vocabulary: vocabulary, correlation: correlation)
        } + [0]
        let modalProbability = bands.indices.map { jointSurvival[$0] - jointSurvival[$0 + 1] }.max() ?? 0
        return modalProbability >= Tuning.continuousPlacementCommitProbability ? bands[conservativeBand] : nil
    }

    private static func validWeight(_ weight: Double) -> Bool {
        weight > 0 && weight <= 1
    }

    private struct Item {
        let difficulty: Double
        let discrimination: Double
        let guess: Double

        init?(difficulty: Double, discrimination: Double, guess: Double) {
            guard difficulty.isFinite, discrimination.isFinite, discrimination > 0,
                  guess >= 0, guess < 1 else { return nil }
            self.difficulty = difficulty
            self.discrimination = discrimination
            self.guess = guess
        }

        func logLikelihood(at theta: Double, correct: Bool) -> Double {
            let contrast = discrimination * (theta - difficulty)
            if correct {
                let logSuccess = Self.logSigmoid(contrast)
                return guess == 0 ? logSuccess : log(guess + (1 - guess) * exp(logSuccess))
            }
            return log1p(-guess) + Self.logSigmoid(-contrast)
        }

        private static func logSigmoid(_ value: Double) -> Double {
            min(0, value) - log1p(exp(-abs(value)))
        }
    }

    private struct Gaussian: Sendable {
        let skills: [ContinuousPlacementSkill]
        var means: [Double]
        var covariance: [[Double]]
        var counts: [Int]
        var lastDay: Double?

        init(skills: [ContinuousPlacementSkill]) {
            self.skills = skills
            means = Array(repeating: Self.priorMean, count: skills.count)
            let variance = Self.priorVariance
            covariance = skills.indices.map { row in
                skills.indices.map { column in
                    row == column ? variance : variance * Tuning.continuousPlacementPriorCorrelation
                }
            }
            counts = Array(repeating: 0, count: skills.count)
        }

        private static var priorMean: Double { Tuning.placementTheta(for: Tuning.continuousPlacementPriorLevel) }
        private static var priorVariance: Double {
            Tuning.continuousPlacementPriorSD * Tuning.continuousPlacementPriorSD
        }

        func belief(for skill: ContinuousPlacementSkill) -> ContinuousPlacementBelief {
            // Each caller uses a skill in this Gaussian's configured dimensions; any
            // other skill reads as the untouched prior rather than trapping.
            guard let index = skills.firstIndex(of: skill) else {
                return ContinuousPlacementBelief(
                    mean: Self.priorMean, standardError: sqrt(Self.priorVariance), observationCount: 0
                )
            }
            return ContinuousPlacementBelief(
                mean: means[index], standardError: sqrt(covariance[index][index]), observationCount: counts[index]
            )
        }

        mutating func advance(to date: Date) {
            // UTC calendar days keep the estimate independent of the device time zone.
            let day = Foundation.floor(date.timeIntervalSince1970 / secondsPerDay)
            guard day.isFinite else { return }
            if let lastDay {
                guard day > lastDay else { return }
                let drift = Tuning.continuousPlacementVariancePerDay * (day - lastDay)
                for index in skills.indices { covariance[index][index] += drift }
            }
            lastDay = day
        }

        mutating func observe(_ signal: ContinuousPlacementSignal, item: Item) {
            guard let index = skills.firstIndex(of: signal.skill) else { return }
            advance(to: signal.occurredAt)
            let prior = belief(for: signal.skill)
            guard let result = posterior(item, under: prior, correct: signal.correct, weight: signal.weight) else { return }

            // The conditionals of the other skills given the observed skill are
            // unchanged. The new marginal therefore induces a rank-one update.
            let variance = covariance[index][index]
            let varianceChange = result.variance - variance
            let slopes = covariance[index].map { $0 / variance }
            for row in skills.indices {
                means[row] += slopes[row] * result.meanChange
                for column in skills.indices {
                    covariance[row][column] += slopes[row] * slopes[column] * varianceChange
                }
            }
            covariance[index][index] = result.variance
            counts[index] += 1
        }
    }

    /// Gauss–Hermite nodes and weights normalized to a standard normal, using
    /// symmetry to keep the table small.
    private static let normalQuadrature: [(value: Double, weight: Double)] = [
        (0.3173700966294523, 0.2408701155466404),
        (0.9534219229321093, 0.1614595128670001),
        (1.593480429816420, 0.07206936401717834),
        (2.240467851691752, 0.02112634440896754),
        (2.897728643223314, 0.00397660892918131),
        (3.569306764073561, 0.0004647187187793954),
        (4.260383605019905, 0.00003209500565274598),
        (4.978041374639121, 0.000001217659745442586),
        (5.732747175251201, 2.267461673480647e-8),
        (6.541675005098636, 1.718664927964853e-10),
        (7.437890666021663, 3.714974152762397e-13),
        (8.507803519195258, 9.390193689041912e-17),
    ].flatMap { [(-$0.0, $0.1), ($0.0, $0.1)] }

    private static func successProbability(_ item: Item, under belief: ContinuousPlacementBelief) -> Double {
        let sum = normalQuadrature.reduce(0.0) { sum, node in
            let theta = belief.mean + belief.standardError * node.value
            return sum + node.weight * exp(item.logLikelihood(at: theta, correct: true))
        }
        return min(1, max(0, sum))
    }

    private static func posterior(
        _ item: Item, under belief: ContinuousPlacementBelief, correct: Bool, weight: Double
    ) -> (meanChange: Double, variance: Double)? {
        let weightedNodes = normalQuadrature.map { node in
            let delta = belief.standardError * node.value
            let logMass = log(node.weight) + weight * item.logLikelihood(at: belief.mean + delta, correct: correct)
            return (delta: delta, logMass: logMass)
        }
        guard let largest = weightedNodes.map(\.logMass).max(), largest.isFinite else { return nil }

        var mass = 0.0
        var firstMoment = 0.0
        var secondMoment = 0.0
        for node in weightedNodes {
            let relativeMass = exp(node.logMass - largest)
            mass += relativeMass
            firstMoment += relativeMass * node.delta
            secondMoment += relativeMass * node.delta * node.delta
        }
        let shift = firstMoment / mass
        let variance = secondMoment / mass - shift * shift
        guard shift.isFinite, variance.isFinite else { return nil }
        return (shift, max(Tuning.continuousPlacementVarianceMinimum, variance))
    }

    private static func normalCDF(_ z: Double) -> Double {
        erfc(-z / sqrt(2)) / 2
    }

    private static func survival(_ cut: Double, under belief: ContinuousPlacementBelief) -> Double {
        normalCDF((belief.mean - cut) / belief.standardError)
    }

    /// Survival of the weaker floor skill, accounting for correlated uncertainty.
    private static func jointSurvival(
        _ cut: Double, grammar: ContinuousPlacementBelief, vocabulary: ContinuousPlacementBelief, correlation: Double
    ) -> Double {
        if cut == -.infinity { return 1 }
        let grammarZ = (grammar.mean - cut) / grammar.standardError
        let vocabularyZ = (vocabulary.mean - cut) / vocabulary.standardError
        let grammarProbability = normalCDF(grammarZ)
        let vocabularyProbability = normalCDF(vocabularyZ)

        // Plackett's identity integrates the bivariate normal density over
        // correlation, starting from the independent marginals at zero.
        let slices = Tuning.continuousPlacementJointSurvivalSlices
        let clamp = Tuning.continuousPlacementCorrelationClamp
        let step = min(clamp, max(-clamp, correlation)) / Double(slices)
        func density(_ rho: Double) -> Double {
            let scale = sqrt(1 - rho * rho)
            let conditionalZ = (vocabularyZ - rho * grammarZ) / scale
            return exp(-0.5 * (grammarZ * grammarZ + conditionalZ * conditionalZ)) / (2 * .pi * scale)
        }
        var integral = density(0) + density(step * Double(slices))
        for index in 1..<slices {
            integral += (index.isMultiple(of: 2) ? 2 : 4) * density(step * Double(index))
        }
        let probability = grammarProbability * vocabularyProbability + step * integral / 3
        return min(grammarProbability, vocabularyProbability, max(0, probability))
    }
}
