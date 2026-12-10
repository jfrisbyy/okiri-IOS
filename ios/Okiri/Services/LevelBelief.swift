//
//  LevelBelief.swift
//  Okiri
//
//  The learner's working level as a belief over CEFR levels, kept running after
//  placement and fed only by COLD answers: a check-in on something believed known
//  and a blind-spot probe of something never taught. Engine accuracy audit C4–C5,
//  second pass (10 December 2026).
//
//  Why it exists. `AbilityEstimate` made one answer move ability θ symmetrically, but
//  the level READ still did not correct a wrong placement in either direction:
//   • a learner placed a band too high missed the cold checks on what the placement
//     had seeded, θ fell a little, the missed skill was then taught, and the lesson's
//     own successes on that one skill carried θ back to the centre of the band (30
//     days, 24 traced learners: no level change);
//   • nudging θ needs some dozens of answers to cross a band, and a learner sees two
//     or three cold answers a day.
//
//  The rule here is the placement test's own answer model, kept running:
//   • One FACT per skill: the latest cold answer on it, at the skill's band, with the
//     item's own guess rate. Three answers on one skill are one fact, as in the test
//     (`PlacementEngine.levelBelief` counts a missed concept once).
//   • P(level | facts) starts centred on the level the store reads (the placement, or
//     a level restored from the account) and takes each fact with the test's rates:
//     an item at or below the level is known 85 % of the time, one band above 20 %,
//     further up 5 %, otherwise guessed.
//   • A skill missed cold stays a miss for `Tuning.levelBeliefMissHoldDays`, whatever
//     follows: a missed skill is taught next, and the right answer that follows the
//     teaching says the lesson worked, not that the level was right after all.
//   • A fact fades (`Tuning.levelBeliefForgetPerDay`), so a learner who really moves
//     is found again and last season's misses do not hold them down.
//   • The READ level moves only when the belief is clear: up to band b once
//     P(level ≥ b) reaches `Tuning.levelBeliefSwitch`, down to band b once
//     P(level ≤ b) does, and only on the word of at least
//     `Tuning.levelBeliefMinFacts` skills (right answers above the level read to go
//     up, misses at or below it to come down). Between the two nothing moves, so the
//     level does not flap.
//
//  The store owns the hook (`AppStore.recordReview`): a cold answer becomes a fact,
//  and when the read level changes, ability is set to the centre of the new band.
//  Graded answers that are not cold still move θ, but only inside the band the
//  belief reads (`LevelBelief.held`): teaching is not evidence of level.
//
//  What this does NOT do: ask anything new. It reads the cold answers the lessons
//  already ask. Inside Foundation those are few above A1 (the checks on placement's
//  own seeds), so a level check (a few cold items a day at the read band and one
//  above) would make it much faster; that is an owner decision (engine-10-1).
//

import Foundation

nonisolated struct LevelBelief: Codable, Equatable, Sendable {
    /// The latest cold answer on one skill.
    nonisolated struct Fact: Codable, Equatable, Sendable {
        /// The skill (a concept id, or the item's own id when it has no concept).
        var key: String
        /// The band of the item answered, as `CEFRLevel.order`.
        var band: Int
        var correct: Bool
        /// The chance of a right answer by guessing (0 for a typed answer).
        var guess: Double
        var at: Date
    }

    /// The level the prior is centred on: what the store read when this belief began.
    private(set) var anchor: CEFRLevel
    /// The level this belief reads now.
    private(set) var read: CEFRLevel
    /// One fact per skill, oldest first.
    private(set) var facts: [Fact] = []

    init(around level: CEFRLevel) {
        anchor = level
        read = level
    }

    // MARK: The belief

    /// The prior over levels (A1 first): most on the anchor, less with every band away.
    static func prior(around level: CEFRLevel) -> [Double] {
        let raw = CEFRLevel.allCases.map { candidate -> Double in
            switch abs(candidate.order - level.order) {
            case 0: return Tuning.levelBeliefPriorAtLevel
            case 1: return Tuning.levelBeliefPriorNextBand
            case 2: return Tuning.levelBeliefPriorTwoBands
            default: return Tuning.levelBeliefPriorFar
            }
        }
        let total = raw.reduce(0, +)
        return raw.map { $0 / total }
    }

    /// P(a right answer) on an item of `band` for a learner at `level`: the placement
    /// test's answer model (`Tuning.placementKnownRate` and its neighbours).
    static func pCorrect(level: CEFRLevel, band: Int, guess: Double) -> Double {
        let known = band <= level.order ? Tuning.placementKnownRate
            : band == level.order + 1 ? Tuning.placementNextBandRate : Tuning.placementFarBandRate
        let g = min(Tuning.levelBeliefMaxGuess, max(0, guess.isFinite ? guess : 0))
        return known + (1 - known) * g
    }

    /// P(level) for every level (A1 first) as of `now`: the prior times every fact,
    /// each fact counting less the older it is.
    func distribution(now: Date) -> [Double] {
        var weight = Self.prior(around: anchor)
        let levels = CEFRLevel.allCases
        for fact in facts {
            let days = max(0, now.timeIntervalSince(fact.at) / 86_400)
            let strength = pow(Tuning.levelBeliefForgetPerDay, days)
            for (i, level) in levels.enumerated() {
                let p = Self.pCorrect(level: level, band: fact.band, guess: fact.guess)
                weight[i] *= pow(fact.correct ? p : 1 - p, strength)
            }
        }
        let total = weight.reduce(0, +)
        guard total > 0, total.isFinite else { return Self.prior(around: anchor) }
        return weight.map { $0 / total }
    }

    /// P(level ≥ `level`) as of `now`.
    func probability(atLeast level: CEFRLevel, now: Date) -> Double {
        zip(CEFRLevel.allCases, distribution(now: now)).filter { $0.0.order >= level.order }.map(\.1).reduce(0, +)
    }

    /// The level the belief supports as of `now`, given the level it reads: the highest
    /// band above it that is clearly reached, else the nearest band below it that the
    /// learner is clearly not above, else the level it reads.
    func supportedLevel(now: Date) -> CEFRLevel {
        let p = distribution(now: now)
        let levels = CEFRLevel.allCases
        func atLeast(_ level: CEFRLevel) -> Double { zip(levels, p).filter { $0.0.order >= level.order }.map(\.1).reduce(0, +) }
        // One answer moves nothing, however sure the arithmetic: a move needs the word of
        // `levelBeliefMinFacts` skills (as a placement needs two right answers at a band).
        let hitsAbove = facts.filter { $0.correct && $0.band > read.order }.count
        let missesAtOrBelow = facts.filter { !$0.correct && $0.band <= read.order }.count
        if hitsAbove >= Tuning.levelBeliefMinFacts,
           let up = levels.last(where: { $0.order > read.order && atLeast($0) >= Tuning.levelBeliefSwitch }) { return up }
        if missesAtOrBelow >= Tuning.levelBeliefMinFacts, let down = levels.last(where: { level in
            level.order < read.order
                && zip(levels, p).filter { $0.0.order <= level.order }.map(\.1).reduce(0, +) >= Tuning.levelBeliefSwitch
        }) { return down }
        return read
    }

    // MARK: Evidence

    /// One cold answer on the skill `key`, on an item of `band`. Returns the new read
    /// level when this answer moved it, nil otherwise.
    @discardableResult
    mutating func observe(key: String, band: CEFRLevel, correct: Bool, guess: Double, now: Date) -> CEFRLevel? {
        // A skill missed cold is taught next: a right answer within the hold is the
        // lesson's doing and leaves the miss standing.
        let heldMiss = correct && facts.contains {
            $0.key == key && !$0.correct && now.timeIntervalSince($0.at) < Tuning.levelBeliefMissHoldDays * 86_400
        }
        if !heldMiss {
            facts.removeAll { $0.key == key }
            facts.append(Fact(key: key, band: band.order, correct: correct, guess: guess, at: now))
        }
        // Facts too faded to count, and the oldest beyond the cap, are dropped.
        let horizon = now.addingTimeInterval(-Tuning.levelBeliefFactDays * 86_400)
        facts.removeAll { $0.at < horizon }
        if facts.count > Tuning.levelBeliefMaxFacts { facts.removeFirst(facts.count - Tuning.levelBeliefMaxFacts) }
        let supported = supportedLevel(now: now)
        guard supported != read else { return nil }
        read = supported
        return supported
    }

    // MARK: Ability inside the read band

    /// `theta` held inside the band `level` reads as: where the latched level
    /// (`ConceptSelector.level(forTheta:previous:)`) still reports `level`. Answers
    /// that are not cold move ability inside the band and never across its edge.
    static func held(_ theta: Double, in level: CEFRLevel) -> Double {
        guard theta.isFinite else { return AbilityEstimate.centre(of: level) }
        let lower = Tuning.levelThetaFloor(for: level) - Tuning.levelHysteresis + Tuning.levelBeliefEdgeMargin
        let next = CEFRLevel.allCases.first { $0.order == level.order + 1 }
        let upper = next.map { Tuning.levelThetaFloor(for: $0) + Tuning.levelHysteresis - Tuning.levelBeliefEdgeMargin } ?? .infinity
        return min(upper, max(lower, theta))
    }
}

// MARK: - The beliefs the store keeps (one per target language, on this device)

/// The level beliefs of every target language this device has learned, kept in one
/// small value under one defaults key. A belief is device-local: on another device
/// it starts again from the level the account restores.
nonisolated struct LevelBeliefLedger: Sendable {
    static let storageKey = "ff.levelBelief.v1"
    private var beliefs: [String: LevelBelief] = [:]
    private var loaded = false

    init() {}

    private mutating func loadIfNeeded(_ defaults: UserDefaults?) {
        guard !loaded else { return }
        loaded = true
        guard let data = defaults?.data(forKey: Self.storageKey),
              let stored = try? JSONDecoder().decode([String: LevelBelief].self, from: data) else { return }
        beliefs = stored
    }

    private func save(_ defaults: UserDefaults?) {
        guard let defaults, let data = try? JSONEncoder().encode(beliefs) else { return }
        defaults.set(data, forKey: Self.storageKey)
    }

    /// The belief for `language`, if one has begun.
    mutating func belief(for language: String, defaults: UserDefaults?) -> LevelBelief? {
        loadIfNeeded(defaults)
        return beliefs[language]
    }

    /// One cold answer for `language`, whose level the store reads as `level` now.
    /// A belief that reads another level was overtaken (a placement, a retake, a
    /// record restored from the account): it starts again around `level`. Returns the
    /// new read level when this answer moved it.
    mutating func observe(language: String, level: CEFRLevel, key: String, band: CEFRLevel, correct: Bool,
                          guess: Double, now: Date, defaults: UserDefaults?) -> CEFRLevel? {
        loadIfNeeded(defaults)
        var belief = beliefs[language] ?? LevelBelief(around: level)
        if belief.read != level { belief = LevelBelief(around: level) }
        let moved = belief.observe(key: key, band: band, correct: correct, guess: guess, now: now)
        beliefs[language] = belief
        save(defaults)
        return moved
    }

    /// Forget `language`'s belief (its record was erased), or every belief.
    mutating func reset(language: String? = nil, defaults: UserDefaults?) {
        loadIfNeeded(defaults)
        if let language { beliefs[language] = nil } else { beliefs = [:] }
        save(defaults)
    }
}

// Engine accuracy tuning; beside its reader while `Tuning.swift` is a shared hot file.
nonisolated extension Tuning {
    /// The prior over levels when a belief begins: on the level read, one band away,
    /// two bands away, and further (normalised). A placement is one noisy read: about
    /// a quarter of A2 learners are placed a band off, hence the open neighbours.
    static let levelBeliefPriorAtLevel: Double = 0.45
    static let levelBeliefPriorNextBand: Double = 0.30
    static let levelBeliefPriorTwoBands: Double = 0.10
    static let levelBeliefPriorFar: Double = 0.05
    /// The belief the read level needs before it moves: P(level ≥ b) to move up to b,
    /// P(level ≤ b) to move down to b.
    static let levelBeliefSwitch: Double = 0.8
    /// Skills whose answers must agree before the read level moves.
    static let levelBeliefMinFacts: Int = 2
    /// Days a cold miss stays a skill's fact whatever is answered on it next.
    static let levelBeliefMissHoldDays: Double = 7
    /// A fact's weight after each day (half after about 46 days).
    static let levelBeliefForgetPerDay: Double = 0.985
    /// A fact older than this is dropped (its weight is under 7 %).
    static let levelBeliefFactDays: Double = 180
    /// Skills remembered at most.
    static let levelBeliefMaxFacts: Int = 120
    /// The highest guess rate an answer is read with (a true/false item).
    static let levelBeliefMaxGuess: Double = 0.5
    /// How far inside its band's edges held ability stops (rounding at an edge must not flip the level).
    static let levelBeliefEdgeMargin: Double = 1e-6
}
