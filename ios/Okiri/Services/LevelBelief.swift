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
//     an item below the level is known 85 % of the time, one at the level 80 %
//     (`Tuning.levelBeliefAtLevelRate`), one band above 20 %, further up 5 %,
//     otherwise guessed.
//   • A skill missed cold stays a miss for `Tuning.levelBeliefMissHoldDays`, whatever
//     follows: a missed skill is taught next, and the right answer that follows the
//     teaching says the lesson worked, not that the level was right after all.
//   • A fact fades (`Tuning.levelBeliefForgetPerDay`), so a learner who really moves
//     is found again and last season's misses do not hold them down.
//   • A level that has just moved may go further the same way but not back for
//     `Tuning.levelBeliefReversalDays`: a learner on the edge of two bands is read at
//     one of them, not at each in turn.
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
//  The belief itself asks nothing. It reads the cold answers the lessons already ask,
//  and inside Foundation those are few above A1 (the checks on placement's own
//  seeds), so on their evidence alone a learner placed too low was never found.
//
//  THE LEVEL CHECK (owner decision D1, 10 December 2026; `LevelCheck` below) asks:
//  a few cold items a day at the band the belief reads and one band above, inside
//  Foundation too. This reverses engine-10-1 for these items only, and only because
//  a level-check answer is a fact about the LEVEL and nothing else: it seeds no
//  curriculum, books no mastery evidence and opens no skill, so nothing above A1 is
//  taught before reading opens. The cadence is five a day in the learner's first
//  week of checks, two a day after, and one every four days once the belief is
//  settled. The learner reads each one as a "Quick check".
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

    // The level check's own record (`LevelCheck`). Optional, so a belief stored by an
    // earlier build still decodes.
    /// When this belief answered its first level check (its first week starts here).
    private(set) var checkStartedAt: Date?
    /// The day of the latest level-check answer (the store's day key).
    private(set) var checkDayKey: String?
    /// Level checks answered on `checkDayKey`.
    private(set) var checksThatDay: Int?
    /// When the latest level check was answered.
    private(set) var lastCheckAt: Date?
    /// When the read level last moved, and whether it moved up.
    private(set) var lastChangeAt: Date?
    private(set) var lastChangeUp: Bool?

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
        // A band the learner is still working through is known less surely than one
        // behind them. Read at the placement's single rate, one cold miss at the
        // learner's own band said "a band lower" five to one, and a steady learner's
        // level flapped on a couple of slips.
        let known = band < level.order ? Tuning.placementKnownRate
            : band == level.order ? Tuning.levelBeliefAtLevelRate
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
        // A level that has just moved does not move straight back: for
        // `levelBeliefReversalDays` it may go further the same way, never the other.
        let recent = lastChangeAt.map { now.timeIntervalSince($0) < Tuning.levelBeliefReversalDays * 86_400 } ?? false
        let mayRise = !(recent && lastChangeUp == false)
        let mayFall = !(recent && lastChangeUp == true)
        if mayRise, hitsAbove >= Tuning.levelBeliefMinFacts,
           let up = levels.last(where: { $0.order > read.order && atLeast($0) >= Tuning.levelBeliefSwitch }) { return up }
        if mayFall, missesAtOrBelow >= Tuning.levelBeliefMinFacts, let down = levels.last(where: { level in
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
        lastChangeUp = supported.order > read.order
        lastChangeAt = now
        read = supported
        return supported
    }

    // MARK: The level check's record

    /// Level checks answered on the day `dayKey`.
    func checksAnswered(on dayKey: String) -> Int {
        checkDayKey == dayKey ? max(0, checksThatDay ?? 0) : 0
    }

    /// One level check was answered on the day `dayKey` (its answer is observed apart).
    mutating func noteLevelCheck(dayKey: String, now: Date) {
        if checkStartedAt == nil { checkStartedAt = now }
        checksThatDay = checksAnswered(on: dayKey) + 1
        checkDayKey = dayKey
        lastCheckAt = now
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

// MARK: - The level check (owner decision D1)

/// How many cold items the level check asks today, at which band and on which
/// skills. Pure: the store supplies the belief and the skills that have probe
/// content (`AppStore.levelCheckSkills`), the lesson selector carries the result as
/// quick checks, and the store records each answer as a fact about the level only
/// (`AppStore.recordReview`).
nonisolated enum LevelCheck {
    /// The id prefix of a level-check item's own probe record.
    static let gapIdPrefix = "levelcheck-"

    static func gapId(conceptId: String, session: Int) -> String { "\(gapIdPrefix)\(conceptId)-\(session)" }

    static func isCheckGapId(_ id: String) -> Bool { id.hasPrefix(gapIdPrefix) }

    /// One skill the check could ask about.
    nonisolated struct Skill: Equatable, Sendable {
        var id: String
        var band: CEFRLevel
        /// Cold right now: not in this lesson, not taught or practised in the last days.
        var rested: Bool
    }

    /// P(level), A1 first, with every level above `ceiling` folded into `ceiling`: no
    /// item above the authored bands exists, so the check cannot tell those apart.
    static func folded(_ belief: LevelBelief, ceiling: CEFRLevel, now: Date) -> [(level: CEFRLevel, p: Double)] {
        var out: [(level: CEFRLevel, p: Double)] = []
        for (level, p) in zip(CEFRLevel.allCases, belief.distribution(now: now)) {
            if level.order <= ceiling.order || out.isEmpty {
                out.append((level, p))
            } else {
                out[out.count - 1].p += p
            }
        }
        return out
    }

    /// The belief is settled once one level (of those the check can tell apart) holds
    /// `Tuning.levelCheckSettledBelief` of it and the read level has not moved for
    /// `Tuning.levelCheckWatchDays`. Facts fade, so a settled belief opens again by
    /// itself and the check returns to its daily rhythm.
    static func isSettled(_ belief: LevelBelief, ceiling: CEFRLevel, now: Date) -> Bool {
        // A level that has just moved is watched daily for a while, however sure the belief.
        if let changed = belief.lastChangeAt, now.timeIntervalSince(changed) < Tuning.levelCheckWatchDays * 86_400 {
            return false
        }
        return (folded(belief, ceiling: ceiling, now: now).map { $0.p }.max() ?? 0) >= Tuning.levelCheckSettledBelief
    }

    /// Level-check items the learner may still be asked on the day `dayKey`.
    static func allowance(_ belief: LevelBelief, ceiling: CEFRLevel, dayKey: String, now: Date) -> Int {
        if isSettled(belief, ceiling: ceiling, now: now) {
            guard let last = belief.lastCheckAt else { return Tuning.levelCheckSettledPerVisit }
            let days = now.timeIntervalSince(last) / 86_400
            return days >= Tuning.levelCheckSettledEveryDays ? Tuning.levelCheckSettledPerVisit : 0
        }
        let firstWeek = belief.checkStartedAt.map {
            now.timeIntervalSince($0) < Tuning.levelCheckFirstWeekDays * 86_400
        } ?? true
        let quota = firstWeek ? Tuning.levelCheckFirstWeekPerDay : Tuning.levelCheckLaterPerDay
        return max(0, quota - belief.checksAnswered(on: dayKey))
    }

    /// The band the next items are asked at: the higher of the two likeliest levels
    /// (the band only the higher one holds, so the answer separates them), kept to the
    /// band the belief reads and one band above, and to bands in `supply`.
    static func band(_ belief: LevelBelief, ceiling: CEFRLevel, supply: Set<CEFRLevel>, now: Date) -> CEFRLevel? {
        let ranked = folded(belief, ceiling: ceiling, now: now).sorted {
            $0.p != $1.p ? $0.p > $1.p : $0.level.order < $1.level.order
        }
        let informative = ranked.prefix(2).map { $0.level.order }.max() ?? belief.read.order
        let above = belief.read.order + 1
        let wanted = min(above, max(belief.read.order, informative))
        let other = wanted == above ? belief.read.order : above
        for order in [wanted, other] {
            if let level = supply.first(where: { $0.order == order }) { return level }
        }
        return nil
    }

    /// The skills today's level check asks next, at most `limit`: rested skills of the
    /// chosen band, those the belief holds no fact on first, then those whose fact is
    /// oldest. A skill answered within `Tuning.levelCheckSkillRestDays` waits (a fresh
    /// answer on it would replace its own fact and add none). `rotation` varies which
    /// of several equal skills goes first from one session to the next.
    static func plan(_ belief: LevelBelief, skills: [Skill], dayKey: String, limit: Int, rotation: Int,
                     now: Date) -> [String] {
        guard limit > 0, let ceiling = skills.map(\.band).max(by: { $0.order < $1.order }) else { return [] }
        let allowed = min(limit, allowance(belief, ceiling: ceiling, dayKey: dayKey, now: now))
        guard allowed > 0 else { return [] }
        let factAt = Dictionary(belief.facts.map { ($0.key, $0.at) }, uniquingKeysWith: { a, b in max(a, b) })
        let restedSince = now.addingTimeInterval(-Tuning.levelCheckSkillRestDays * 86_400)
        let open = skills.filter { skill in skill.rested && (factAt[skill.id].map { $0 < restedSince } ?? true) }
        guard let band = band(belief, ceiling: ceiling, supply: Set(open.map { $0.band }), now: now) else { return [] }
        let pool = open.filter { $0.band == band }.sorted { $0.id < $1.id }
        guard !pool.isEmpty else { return [] }
        let shift = ((rotation % pool.count) + pool.count) % pool.count
        let rotated = Array(pool[shift...] + pool[..<shift])
        let ordered = rotated.enumerated().sorted { a, b in
            let fa = factAt[a.element.id] ?? .distantPast, fb = factAt[b.element.id] ?? .distantPast
            return fa != fb ? fa < fb : a.offset < b.offset
        }
        return ordered.prefix(allowed).map { $0.element.id }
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

    /// One level check was answered for `language` on the day `dayKey` (`LevelCheck`).
    /// Its answer is observed apart, through `observe`.
    mutating func noteLevelCheck(language: String, level: CEFRLevel, dayKey: String, now: Date, defaults: UserDefaults?) {
        loadIfNeeded(defaults)
        var belief = beliefs[language] ?? LevelBelief(around: level)
        if belief.read != level { belief = LevelBelief(around: level) }
        belief.noteLevelCheck(dayKey: dayKey, now: now)
        beliefs[language] = belief
        save(defaults)
    }

    /// Forget `language`'s belief (its record was erased), or every belief.
    mutating func reset(language: String? = nil, defaults: UserDefaults?) {
        loadIfNeeded(defaults)
        if let language { beliefs[language] = nil } else { beliefs = [:] }
        save(defaults)
    }
}
