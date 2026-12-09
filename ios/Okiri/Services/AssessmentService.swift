//
//  AssessmentService.swift
//  Okiri
//
//  The adaptive placement check — the front door that ROUTES each new learner.
//  It draws lightweight recognition items from frequency-banded vocabulary plus a
//  few core-grammar discriminators, adapts up/down by answer, and stops early once
//  it has a confident read (or bottoms out for a true beginner). Frequency rank IS
//  the difficulty — we do not calibrate item difficulty from user data.
//
//  It estimates TWO things separately — vocab coverage and grammar control — and
//  outputs a PlacementResult that seeds concept mastery and a per-modality route.
//

import Foundation

// MARK: - Item

nonisolated struct AssessmentQuestion: Identifiable, Hashable {
    let id = UUID()
    /// Frequency / difficulty band: 1 (top ~100) → 4 (top ~2000 / B2). KNOWN difficulty.
    let band: Int
    let category: GapCategory
    let prompt: String
    let french: String
    let english: String
    /// Answer choices. Re-shuffled every time the item is presented (D6), so the
    /// correct answer never sits in a fixed slot; `id` is unchanged by a shuffle.
    var options: [String]
    let correctAnswer: String
    let explanation: String
    let exampleSentence: String
    let exampleTranslation: String
    /// Base concept this item is evidence of (for seeding mastery), if any.
    let conceptId: String?
    /// True for items built from a concept's content probes. A probe is a diagnostic
    /// cloze ("___ gare" → "la"), so `french`/`english` are a stem and its missing
    /// token — NOT a headword and its meaning. Missing one must therefore never be
    /// turned into a deck card; the concept is seeded from real content instead
    /// (`AssessmentService.gaps(forMissed:)`).
    var isProbe: Bool = false

    var level: CEFRLevel { AssessmentService.level(forBand: band) }

    /// The same item (same `id`) with its options in a fresh random order.
    func presented<G: RandomNumberGenerator>(using generator: inout G) -> AssessmentQuestion {
        var copy = self
        copy.options.shuffle(using: &generator)
        return copy
    }
}

/// The placement's source of randomness: the system generator in the app, a
/// SplitMix64 stream when a seed is given (tests and the headless driver replay
/// the exact same staircase).
nonisolated struct PlacementRandom: RandomNumberGenerator {
    private var state: UInt64?
    private var system = SystemRandomNumberGenerator()

    init(seed: UInt64? = nil) { state = seed }

    mutating func next() -> UInt64 {
        guard var s = state else { return system.next() }
        s &+= 0x9E37_79B9_7F4A_7C15
        state = s
        var z = s
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }
}

// MARK: - Result

/// The identity of an immutable, currently eligible placement pack.
nonisolated struct PlacementPackIdentity: Codable, Hashable, Sendable {
    let languageCode: String
    let variety: String
    let revision: String
}

/// One inventory decision supplies both the question bank and the grading taxonomy.
nonisolated struct PlacementInput {
    let identity: PlacementPackIdentity
    let concepts: [Concept]
    let baseConceptIds: Set<String>
    let probes: [String: [FoundationProbeContent]]
    let items: [String: [FoundationItemContent]]
    var usesBundledFallback = false

    func reviewGaps(now: Date) -> [GapItem] {
        concepts.flatMap { concept in
            (items[concept.id] ?? []).enumerated().compactMap { index, item in
                guard item.isTestable, !item.fr.isEmpty, !item.en.isEmpty else { return nil }
                var gap = FoundationContentLoader.gap(from: item, conceptId: concept.id, index: index,
                                                       category: concept.category, level: concept.cefrLevel, now: now)
                gap.language = identity.languageCode
                return gap
            }
        }
    }
}

nonisolated struct PlacementResult {
    /// Highest vocab band the learner cleared (0 = none cleared → true beginner on vocab).
    var vocabBand: Int
    /// Highest grammar band the learner cleared.
    var grammarBand: Int
    var estimatedLevel: CEFRLevel
    var isTrueBeginner: Bool
    /// Concepts the learner DEMONSTRABLY knows — asked
    /// `Tuning.placementProbesPerConcept` items and answered every one — at or below
    /// the band their category cleared, seeded as (provisional) mastery. Never
    /// contains a concept the learner missed an item on (Pass 3 F5), never one that
    /// was only inferred from its band (B9), and never one above the band the
    /// placement read for its category. Not limited to the A1 base set: an A2
    /// learner spends the whole budget on A2 probes and has nothing else to seed
    /// (`PlacementEngine.seededConceptIds`).
    var masteredConceptIds: [String]
    /// Gaps built from the items the learner missed → seed as things to teach.
    var missedGaps: [GapItem]
    /// How many items were actually asked (for the results summary).
    var askedCount: Int
    /// How many were answered correctly.
    var correctCount: Int
    /// Placement seeds are PROVISIONAL: they read as mastered but are verified by a
    /// first check-in after `Tuning.seedVerificationDays` (Pass 3 F5 / B7).
    var seedsAreProvisional: Bool = true
    /// Concepts the learner missed at least one item on (excluded from the seeds).
    var missedConceptIds: [String] = []
    /// Base concepts at or below a cleared band that were NOT fully probed (asked
    /// fewer than `Tuning.placementProbesPerConcept` items, or never) and not missed.
    /// Seeded as a `.learning` head start (`Tuning.placementInferredAlpha`), never
    /// as mastery — they rank first as targets and never count toward coverage.
    var inferredConceptIds: [String] = []
    /// Items asked per concept, so the store can tell the tiers apart.
    var askedCounts: [String: Int] = [:]
    /// The lowest band each category was MISSED at; a category never missed is absent.
    var lowestMissedBand: [GapCategory: Int] = [:]
    /// The personal target whose bank produced these answers.
    var targetLanguageCode: String = LanguageOffer.authoredContentLanguageCode
    /// An explicit beginner choice can place a learner without assessment answers.
    var isDeclaredBeginner: Bool = false
    var activation: LearnerActivation? = nil
    var packIdentity: PlacementPackIdentity? = nil

    /// The category the evidence shows AHEAD of the other, or nil. A cleared band is
    /// a floor, not a ceiling: above A1 the bank holds little vocabulary, so a
    /// learner who answers every vocabulary item correctly can still clear only band
    /// 1 while grammar clears band 4. Saying "your grammar is ahead of your
    /// vocabulary" to that learner is false (firstrun-10-1), so a lead needs the gap
    /// in bands AND a real miss in the trailing category at or below the leader's band.
    var leadingCategory: GapCategory? {
        func leads(_ band: Int, over other: Int, trailing: GapCategory) -> Bool {
            guard band > other + 1, let miss = lowestMissedBand[trailing] else { return false }
            return miss <= band
        }
        if leads(vocabBand, over: grammarBand, trailing: .grammar) { return .vocabulary }
        if leads(grammarBand, over: vocabBand, trailing: .vocabulary) { return .grammar }
        return nil
    }

    /// Items the staircase asked on a concept (0 when it never came up).
    func askedCount(for conceptId: String) -> Int {
        askedCounts[conceptId] ?? 0
    }

    /// Concepts asked the full probe budget with no miss — the only ones that can be
    /// seeded as mastered.
    var fullyProbedConceptIds: Set<String> {
        let missed = Set(missedConceptIds)
        return Set(askedCounts.filter { $0.value >= Tuning.placementProbesPerConcept && !missed.contains($0.key) }.keys)
    }
}

// MARK: - Adaptive engine

/// Drives the adaptive staircase. The view calls `next()` for an item, shows it,
/// then `record(_:correct:)`, and repeats until `next()` returns nil.
nonisolated struct PlacementEngine {
    private let bank: [AssessmentQuestion]
    let targetLanguageCode: String
    let activation: LearnerActivation?
    private let input: PlacementInput?
    var packIdentity: PlacementPackIdentity? { input?.identity }
    private(set) var asked: [AssessmentQuestion] = []
    private(set) var missed: [AssessmentQuestion] = []
    private(set) var correctCount: Int = 0

    /// Current target band (staircase position); starts at `Tuning.placementStartBand` (firstrun-11-8).
    private var band: Int = Tuning.placementStartBand
    /// Consecutive misses at the lowest band, PER CATEGORY. The test estimates
    /// vocabulary and grammar separately (a false beginner typically has one and
    /// not the other), so bottoming out is per category too: a category that has
    /// missed `Tuning.placementBottomOutMisses` lowest-band items in a row is not
    /// asked again, and the learner is a true beginner only once EVERY category
    /// in the bank has bottomed out. Any correct answer in a category resets its
    /// counter (D7).
    private var lowestBandMisses: [GapCategory: Int] = [:]
    /// Whether the learner self-declared a complete beginner (skip → full Foundation).
    private(set) var declaredBeginner: Bool = false
    /// Random choice among equally good items and option order (D6).
    private var random: PlacementRandom

    /// Fewest / most items the staircase asks (`Tuning.placementMinItems` / `placementMaxItems`);
    /// the progress bar reads these.
    let minItems = Tuning.placementMinItems
    let maxItems = Tuning.placementMaxItems
    /// Items asked per concept before a "knows it" read is trusted (Pass 3 F5).
    let probesPerConcept = Tuning.placementProbesPerConcept
    /// Lowest-band misses in a row that bottom a category out.
    let bottomOutMisses = Tuning.placementBottomOutMisses
    /// The staircase's band range (firstrun-11-8).
    private let minBand = Tuning.placementMinBand
    private let maxBand = Tuning.placementMaxBand

    /// `seed` makes the staircase fully reproducible (tests, the headless driver);
    /// the app leaves it nil.
    init(bank: [AssessmentQuestion]? = nil, seed: UInt64? = nil,
         targetLanguageCode: String = LanguageOffer.authoredContentLanguageCode,
         activation: LearnerActivation? = nil, input: PlacementInput? = nil) {
        self.bank = bank ?? (targetLanguageCode == LanguageOffer.authoredContentLanguageCode ? AssessmentService.bank : [])
        self.targetLanguageCode = targetLanguageCode
        self.activation = activation
        self.input = input
        self.random = PlacementRandom(seed: seed)
    }

    /// Categories that have bottomed out at the lowest band.
    var bottomedOutCategories: Set<GapCategory> {
        Set(lowestBandMisses.filter { $0.value >= bottomOutMisses }.keys)
    }

    /// True once every category the bank holds has bottomed out — nothing is left
    /// to learn from asking; the learner starts from the beginning.
    private var hasBottomedOut: Bool {
        let categories = Set(bank.map { $0.category })
        guard !categories.isEmpty else { return false }
        return categories.isSubset(of: bottomedOutCategories)
    }

    /// Items already asked on a concept.
    func askedCount(for conceptId: String) -> Int {
        asked.filter { $0.conceptId == conceptId }.count
    }

    /// Items the bank still holds for a concept that have not been asked.
    private func unaskedCount(for conceptId: String) -> Int {
        let askedIds = Set(asked.map { $0.id })
        return bank.filter { $0.conceptId == conceptId && !askedIds.contains($0.id) }.count
    }

    /// Concepts with at least one missed item — never seeded as mastered.
    var missedConceptIds: Set<String> {
        Set(missed.compactMap { $0.conceptId })
    }

    /// Concepts asked the full probe budget (`probesPerConcept`) with no miss — a
    /// trusted "knows it" read (Pass 3 F5).
    var fullyProbedConceptIds: Set<String> {
        var counts: [String: Int] = [:]
        for q in asked { if let cid = q.conceptId { counts[cid, default: 0] += 1 } }
        let missedConcepts = missedConceptIds
        return Set(counts.filter { $0.value >= probesPerConcept && !missedConcepts.contains($0.key) }.keys)
    }

    /// The staircase band as it stands (tests read this to check the concept-level step).
    var currentBand: Int { band }

    /// True while the last item was a correct answer on a concept that still has
    /// unasked items inside its probe budget — the read on it is not finished.
    private var isMidProbe: Bool {
        guard let last = asked.last, let cid = last.conceptId, !missed.contains(last) else { return false }
        return askedCount(for: cid) < probesPerConcept && unaskedCount(for: cid) > 0
    }

    /// True while some category the bank can still ask about has neither cleared a
    /// band nor bottomed out: the placement has no read on it yet, and stopping now
    /// would report "nothing cleared" for a category it simply never measured.
    private var hasUnreadCategory: Bool {
        let askedIds = Set(asked.map { $0.id })
        let bottomed = bottomedOutCategories
        let askable = Set(bank.filter { !askedIds.contains($0.id) && !bottomed.contains($0.category) }.map { $0.category })
        return askable.contains { clearedBand(for: $0) == 0 }
    }

    /// A random item among the highest-band ones in `items` (nil when empty).
    private mutating func highestBandItem(in items: [AssessmentQuestion]) -> AssessmentQuestion? {
        guard let top = items.map({ $0.band }).max() else { return nil }
        return items.filter { $0.band == top }.randomElement(using: &random)
    }

    /// The next item to present, or nil when the test should stop.
    mutating func next() -> AssessmentQuestion? {
        if declaredBeginner { return nil }
        if asked.count >= maxItems { return nil }
        if hasBottomedOut { return nil }                 // every category bottomed out → true beginner
        // A concept mid-probe is finished before the test stops (firstrun-10-1): the
        // stability check used to cut off the third item of a concept the learner was
        // answering cleanly, so the read it was gathering never counted. With band-2
        // vocabulary in the bank that cut an A1 learner's only vocabulary read in half
        // the runs. `maxItems` still bounds the test.
        // Nor does it stop on stability while a category it is still asking has no
        // read at all (firstrun-10-1, re-opened by the A2 content merge): with A2
        // vocabulary and grammar probes in the bank, a false beginner's first items
        // go to band-2 concepts, and the staircase could settle after
        // `placementMinItems` with one or two band-1 vocabulary answers — too few to
        // clear the band — so a learner who knows A1 vocabulary read as a true
        // beginner in 3 of 24 runs. A true beginner still stops early: a category
        // that bottoms out is no longer unread, and `maxItems` bounds the rest.
        // Engine audit C2: the stop is a CONFIDENCE margin, not staircase stability.
        // "The last four concepts sat within one band" stopped a B1 learner who had
        // slipped twice on A2 items before a single B1 item was shown (half of the
        // under-placed runs); now the test goes on until one level holds
        // `Tuning.placementStopConfidence` of the belief, or the item budget ends.
        if asked.count >= minItems && isConfident && !isMidProbe && !hasUnreadCategory { return nil }

        // Pick an unused item closest to the current band, alternating category
        // so we gather evidence on both vocab and grammar. Among equally good
        // items the choice is random, and every item is presented with freshly
        // shuffled options (D6) — two learners, or two retakes, never see the
        // same sequence. A category that has bottomed out is never asked again.
        let askedIds = Set(asked.map { $0.id })
        let bottomed = bottomedOutCategories
        let pool = bank.filter { !askedIds.contains($0.id) && !bottomed.contains($0.category) }
        guard !pool.isEmpty else { return nil }

        // Pass 3 F5: one correct answer is not a read on a concept. Keep probing the
        // concept just answered correctly — up to `probesPerConcept` items — before
        // moving on. A missed concept is already excluded from the seeds, so there is
        // nothing more to learn by asking it again.
        // The follow-up is the concept's HIGHEST-band unasked item (firstrun-10-1): a
        // concept that also holds a hand item a band up (a B1 grammar concept with a
        // band-4 item) used to spend its whole budget on its own band, so the band
        // above could never gather the `placementThinBandMinItems` answers that clear
        // it and a perfect run stopped at B1. Probing upward after a correct answer is
        // the staircase's own direction; the vouched band still takes the LOWEST.
        if let last = asked.last, let cid = last.conceptId, !missed.contains(last),
           askedCount(for: cid) < probesPerConcept,
           let more = highestBandItem(in: pool.filter({ $0.conceptId == cid })) {
            return more.presented(using: &random)
        }
        // Never ask a concept beyond its probe budget or one already missed.
        let missedConcepts = missedConceptIds
        let open = pool.filter { q in
            guard let cid = q.conceptId else { return true }
            return !missedConcepts.contains(cid) && askedCount(for: cid) < probesPerConcept
        }
        // Nothing left but concepts already missed or fully probed: asking them again
        // says nothing new about the level (`levelBelief` counts a missed concept once),
        // so the test ends here.
        guard !open.isEmpty else { return nil }
        let candidates = open

        let preferredCategory: GapCategory? = {
            let vocabAsked = asked.filter { $0.category == .vocabulary }.count
            let grammarAsked = asked.filter { $0.category == .grammar }.count
            if vocabAsked <= grammarAsked { return .vocabulary }
            return .grammar
        }()

        func pick(in band: Int) -> AssessmentQuestion? {
            let atBand = candidates.filter { $0.band == band }
            if let c = preferredCategory, let m = atBand.filter({ $0.category == c }).randomElement(using: &random) { return m }
            return atBand.randomElement(using: &random)
        }
        // Search outward from the most informative band: the level boundary the
        // answers so far leave most open (engine audit C2). Before any answer that is
        // the start band. The staircase position (`currentBand`) is still kept by
        // `record`, but it steps down on one miss and up only after three clean items,
        // so asking AT it settled a band low and noise dragged it lower.
        // A category that has missed something and cleared nothing is asked at the
        // bottom band: aimed at the overall boundary, an A1 learner's vocabulary was
        // only ever asked a band up, and read as zero in a third of the runs.
        let target: Int
        if asked.isEmpty {
            target = band
        } else if let c = preferredCategory, missed.contains(where: { $0.category == c }), clearedBand(for: c) == 0 {
            target = minBand
        } else {
            target = mostOpenBand
        }
        for delta in 0...maxBand {
            if let m = pick(in: target + delta) { return m.presented(using: &random) }
            if delta > 0, let m = pick(in: target - delta) { return m.presented(using: &random) }
        }
        return candidates.randomElement(using: &random)?.presented(using: &random)
    }

    /// Record an answer. The staircase steps at the CONCEPT level (B9): DOWN once on
    /// a concept's first miss, UP once when a concept completes its probes clean —
    /// `probesPerConcept` items, or every item the bank holds for it when that is
    /// fewer. Three correct answers on one concept are one step, not three. An item
    /// with no concept is its own one-item concept and steps immediately.
    mutating func record(_ q: AssessmentQuestion, correct: Bool) {
        guard !declaredBeginner, asked.count < maxItems,
              bank.contains(where: { $0.id == q.id }),
              !asked.contains(where: { $0.id == q.id }) else { return }
        let firstMissOnConcept = q.conceptId.map { !missedConceptIds.contains($0) } ?? true
        asked.append(q)
        if correct {
            correctCount += 1
            lowestBandMisses[q.category] = 0                       // any correct answer resets its category's bottom-out counter (D7)
        } else {
            missed.append(q)
            if q.band <= minBand { lowestBandMisses[q.category, default: 0] += 1 } else { lowestBandMisses[q.category] = 0 }
        }
        guard let cid = q.conceptId else {
            band = correct ? min(maxBand, band + 1) : max(minBand, band - 1)
            return
        }
        if !correct {
            if firstMissOnConcept { band = max(minBand, band - 1) }          // staircase down, once per concept
        } else if askedCount(for: cid) >= probesPerConcept || unaskedCount(for: cid) == 0 {
            band = min(maxBand, band + 1)                                    // staircase up: concept complete, clean
        }
    }

    /// Route straight to full Foundation.
    mutating func declareBeginner() { declaredBeginner = true }

    // MARK: The level the answers support (engine audit C1–C3)

    /// The highest band the bank can tell apart: levels above its top item are one level
    /// to this test (a bank that stops at band 3 can never separate B1 from B2, and
    /// waiting for it to meant no strong learner ever reached the stop confidence).
    private var topBand: Int { min(maxBand, max(minBand, bank.map { $0.band }.max() ?? maxBand)) }

    /// P(level = L | answers) for L in 0…`maxBand` (0: below A1), over every answer or
    /// one category's. The model of one answer: a learner knows an item at or below
    /// their level with `Tuning.placementKnownRate`, one band above with
    /// `placementNextBandRate`, further up with `placementFarBandRate`, and otherwise
    /// guesses among the item's options. Every answer counts, a miss as much as a hit
    /// and with the item's own guess rate, where the old rule read each band alone
    /// against a 50 % line and skipped a band it had asked and seen fail: a guessing
    /// beginner cleared A2 in 9 % of runs, in most of them having MISSED the one A1
    /// item asked.
    private func levelBelief(category: GapCategory? = nil) -> [Double] {
        var weight = [Double](repeating: 1, count: maxBand + 1)
        let missedIds = Set(missed.map { $0.id })
        var missedConcepts = Set<String>()
        for q in asked where category == nil || q.category == category {
            let guess = 1 / Double(max(2, q.options.count))
            let wasRight = !missedIds.contains(q.id)
            // A concept already missed tells nothing new when a bank with nothing else
            // left asks it again: its items are one fact, not three.
            if let cid = q.conceptId {
                if missedConcepts.contains(cid) { continue }
                if !wasRight { missedConcepts.insert(cid) }
            }
            for level in 0...maxBand {
                let known = q.band <= level ? Tuning.placementKnownRate
                    : q.band == level + 1 ? Tuning.placementNextBandRate : Tuning.placementFarBandRate
                let p = known + (1 - known) * guess
                weight[level] *= wasRight ? p : 1 - p
            }
        }
        let total = weight.reduce(0, +)
        guard total > 0, total.isFinite else { return weight.map { _ in 1 / Double(weight.count) } }
        return weight.map { $0 / total }
    }

    /// The highest band b whose every band up to it is supported: P(level ≥ b) is at
    /// least `confidence`, AND at least `Tuning.placementThinBandMinItems` correct
    /// answers were given at b or above (one lucky answer, or none, clears nothing).
    private func supportedBand(category: GapCategory?, confidence: Double) -> Int {
        let belief = levelBelief(category: category)
        let missedIds = Set(missed.map { $0.id })
        var best = 0
        for b in stride(from: topBand, through: minBand, by: -1) {
            let hits = asked.filter { (category == nil || $0.category == category) && $0.band >= b && !missedIds.contains($0.id) }.count
            guard hits >= Tuning.placementThinBandMinItems else { continue }
            if (minBand...b).allSatisfy({ belief[$0...].reduce(0, +) >= confidence }) { best = b; break }
        }
        return best
    }

    /// The level every answer together supports: what the learner is placed at.
    private var overallBand: Int { supportedBand(category: nil, confidence: Tuning.placementLevelConfidence) }

    /// One level holds enough of the belief to stop asking.
    private var isConfident: Bool {
        let belief = levelBelief()
        let top = topBand
        // Every level the bank cannot tell apart from its top band counts as that band.
        let merged = Array(belief[..<top]) + [belief[top...].reduce(0, +)]
        return (merged.max() ?? 0) >= Tuning.placementStopConfidence
    }

    /// The band whose "at or above it?" question is most open: P(level ≥ b) nearest
    /// one half (the lower band on a tie).
    private var mostOpenBand: Int {
        let belief = levelBelief()
        var best = minBand, bestGap = Double.infinity
        for b in minBand...topBand {
            let gap = abs(belief[b...].reduce(0, +) - 0.5)
            if gap < bestGap - 1e-12 { best = b; bestGap = gap }
        }
        return best
    }

    /// `items` is the Foundation content lookup used to seed a real headword for a
    /// concept whose probe was missed (see `AssessmentService.gaps(forMissed:)`);
    /// the bundled lookup is available for its authored target only.
    func result(items: ((String) -> [FoundationItemContent])? = nil) -> PlacementResult {
        if declaredBeginner {
            return PlacementResult(
                vocabBand: 0, grammarBand: 0, estimatedLevel: .A1, isTrueBeginner: true,
                masteredConceptIds: [], missedGaps: [], askedCount: 0, correctCount: 0,
                targetLanguageCode: targetLanguageCode, isDeclaredBeginner: true, activation: activation, packIdentity: packIdentity
            )
        }
        let lookup: (String) -> [FoundationItemContent] = { id in
            if let input { return input.items[id] ?? [] }
            if let items { return items(id) }
            return targetLanguageCode == LanguageOffer.authoredContentLanguageCode
                ? FoundationContentLoader.items(for: id) : []
        }
        let vocab = clearedBand(for: .vocabulary)
        let grammar = clearedBand(for: .grammar)
        // A true beginner cleared nothing in either category. The LEVEL is read from
        // every answer together (engine audit C2): the higher of two category bands,
        // each cleared on three items, gave an A1 learner two chances to guess into A2.
        let beginner = max(vocab, grammar) == 0
        let levelBand = overallBand
        let level = beginner || levelBand == 0 ? .A1 : AssessmentService.level(forBand: levelBand)

        let missedConcepts = missedConceptIds
        let fullyProbed = fullyProbedConceptIds
        var askedCounts: [String: Int] = [:]
        for q in asked { if let cid = q.conceptId { askedCounts[cid, default: 0] += 1 } }
        var lowestMissed: [GapCategory: Int] = [:]
        for q in missed { lowestMissed[q.category] = min(lowestMissed[q.category] ?? q.band, q.band) }
        // Two tiers (B9): a concept asked the full probe budget clean, at or below
        // its category's cleared band, is seeded as (provisional) mastery; a BASE
        // concept at or below the cleared bands that was not fully probed is only an
        // inferred head start.
        let taxonomy = input?.concepts ?? ConceptTaxonomy.seed()
        let inBand = AssessmentService.masteredConcepts(
            vocabBand: vocab, grammarBand: grammar, excluding: missedConcepts,
            taxonomy: taxonomy, baseConceptIds: input?.baseConceptIds ?? ConceptTaxonomy.baseConceptIds
        )
        let mastered = seededConceptIds(fullyProbed: fullyProbed, vocabBand: vocab, grammarBand: grammar)
        let inferred = inBand.filter { !fullyProbed.contains($0) }
        return PlacementResult(
            vocabBand: vocab,
            grammarBand: grammar,
            estimatedLevel: level,
            isTrueBeginner: beginner,
            masteredConceptIds: mastered,
            missedGaps: AssessmentService.gaps(forMissed: missed, items: lookup, taxonomy: taxonomy,
                                                 language: input?.usesBundledFallback == false ? targetLanguageCode : nil),
            askedCount: asked.count,
            correctCount: correctCount,
            seedsAreProvisional: true,
            missedConceptIds: missedConcepts.sorted(),
            inferredConceptIds: inferred,
            askedCounts: askedCounts,
            lowestMissedBand: lowestMissed,
            targetLanguageCode: targetLanguageCode, activation: activation, packIdentity: packIdentity
        )
    }

    /// The concepts a placement seeds as provisional mastery: every taxonomy concept
    /// the learner was asked the full probe budget on with no miss (Pass 3 F5),
    /// whose CEFR band is at or below the band its category cleared.
    ///
    /// This used to be the fully probed concepts inside `ConceptTaxonomy.baseConceptIds`
    /// only, and every base concept is A1. The staircase starts at band 2 and steps
    /// down only on a miss, so once the bank held A2 vocabulary as well as A2 grammar
    /// probes, a learner who knows A2 spent the whole budget on A2 concepts, never
    /// touched band 1, and was seeded with nothing — 0 of 16 deterministic A2 runs,
    /// and an all-correct learner the same (firstrun-10-1, re-opened by the A2
    /// content merge; spec §7.1 names this fix: extend the seeding tier beyond the
    /// base set). Seeding what was VERIFIED at the learner's own band is the honest
    /// read of that evidence. The seed is still only a guess until a check-in
    /// confirms it (`AppStore.seedMastered` marks it `isProvisional`), and it never
    /// counts toward coverage before then.
    ///
    /// The band cap reads the concept's TAXONOMY level, not its items' bands: a
    /// concept whose items sat below its level (a hand item filed a band low) proves
    /// only the band it was asked at, and a concept above the placed band earns no
    /// mastery credit there (D6 §3: mastery credit only inside the learner's band).
    /// The category is the one its items were scored in, the same category the
    /// cleared band was read from; anything outside grammar and vocabulary is never
    /// seeded, as a text test cannot judge it.
    private func seededConceptIds(fullyProbed: Set<String>, vocabBand: Int, grammarBand: Int) -> [String] {
        let levels = Dictionary((input?.concepts ?? ConceptTaxonomy.seed()).map { ($0.id, $0.cefrLevel) }, uniquingKeysWith: { a, _ in a })
        return fullyProbed.filter { cid in
            guard let level = levels[cid],
                  let category = asked.first(where: { $0.conceptId == cid })?.category else { return false }
            let cleared: Int
            switch category {
            case .vocabulary: cleared = vocabBand
            case .grammar: cleared = grammarBand
            default: return false
            }
            return AssessmentService.bandForLevel(level) <= cleared
        }.sorted()
    }

    /// The band a category has cleared: the highest band its own answers support with
    /// `Tuning.placementCategoryConfidence` (`supportedBand`). It decides what is seeded
    /// and whether the learner is a true beginner.
    private func clearedBand(for category: GapCategory) -> Int {
        supportedBand(category: category, confidence: Tuning.placementCategoryConfidence)
    }
}

// MARK: - Service (bank + seeding helpers)

nonisolated enum AssessmentService {
    /// Band → CEFR mapping. Frequency rank IS the difficulty. One band per CEFR
    /// level, the inverse of `bandForLevel`. The staircase itself only runs
    /// `Tuning.placementMinBand`…`Tuning.placementMaxBand` (A1–B2): a text placement
    /// never places above B2, and C1 and C2 are reached by passing full lessons
    /// (`LevelProgress`).
    static func level(forBand band: Int) -> CEFRLevel {
        switch band {
        case ..<2: return .A1
        case 2: return .A2
        case 3: return .B1
        case 4: return .B2
        case 5: return .C1
        default: return .C2
        }
    }

    /// Base concepts at or below the cleared bands. We only consider grammar +
    /// vocabulary (a text test can't fairly judge pronunciation, phrasing or
    /// register), leaving those never-observed for Foundation. A concept the learner
    /// missed an item on is never included, whatever its band (Pass 3 F5). The
    /// engine takes the inferred tier (`PlacementResult.inferredConceptIds`) from
    /// this list: the base concepts here that were not fully probed. The mastered
    /// tier is read from the evidence instead, and is not limited to the base set
    /// (`PlacementEngine.seededConceptIds`, firstrun-10-1).
    static func masteredConcepts(vocabBand: Int, grammarBand: Int, excluding missed: Set<String> = [],
                                 taxonomy: [Concept] = ConceptTaxonomy.seed(),
                                 baseConceptIds: Set<String> = ConceptTaxonomy.baseConceptIds) -> [String] {
        taxonomy.compactMap { concept in
            guard baseConceptIds.contains(concept.id), !missed.contains(concept.id) else { return nil }
            let conceptBand = bandForLevel(concept.cefrLevel)
            switch concept.category {
            case .vocabulary:
                return conceptBand <= vocabBand ? concept.id : nil
            case .grammar:
                return conceptBand <= grammarBand ? concept.id : nil
            default:
                return nil
            }
        }
    }

    /// CEFR → band, one band per level. C1 and C2 used to share B2's band 4, so a
    /// C1 or C2 concept's probes would have joined the top of the staircase and a
    /// cleared B2 band would have seeded C1/C2 concepts as mastered, above the level
    /// the placement can report (D6 §3: mastery credit only inside the learner's band).
    static func bandForLevel(_ level: CEFRLevel) -> Int {
        switch level {
        case .A1: return 1
        case .A2: return 2
        case .B1: return 3
        case .B2: return 4
        case .C1: return 5
        case .C2: return 6
        }
    }

    // MARK: - Content probes as placement items (B9 / D6)

    /// Placement items built from a concept's content-v2 probes (three real
    /// multiple-choice items per concept). The banked bank alone holds one or two
    /// items for most concepts, so the `Tuning.placementProbesPerConcept` read that
    /// seeds mastery is only reachable when these are added:
    /// `PlacementEngine(bank: AssessmentService.bank + AssessmentService.contentBank(...))`.
    /// Only grammar and vocabulary concepts are used (the same categories the seeds
    /// cover). Nothing is authored here: stem, answer, distractors and example are
    /// the content's own.
    static func questions(fromProbes probes: [FoundationProbeContent], for concept: Concept) -> [AssessmentQuestion] {
        guard concept.category == .grammar || concept.category == .vocabulary else { return [] }
        let band = bandForLevel(concept.cefrLevel)
        // Above the staircase's top band (a C1 or C2 concept) an answer can never
        // clear a band or seed mastery, so the item would only spend the test.
        guard band <= Tuning.placementMaxBand else { return [] }
        return probes.compactMap { probe in
            guard !probe.fr.isEmpty, !probe.en.isEmpty, !probe.options.isEmpty else { return nil }
            // A probe whose answer is a claim about the French (a pronunciation, a
            // placement rule) carries its own stem: the meaning stem would ask a
            // question its options never answer.
            let authored = (probe.ask ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
            let prompt = !authored.isEmpty
                ? authored
                : (probe.fr.contains("___") ? "Fill in the blank: “\(probe.fr)”" : "What does “\(probe.fr)” mean?")
            var item = q(band, concept.category, prompt, probe.fr, probe.en, probe.options, probe.en,
                         "", probe.ex, probe.exEn, concept.id)
            item.isProbe = true          // a cloze stem is not a headword — never seed a card from it
            return item
        }
    }

    /// The content-probe bank for a taxonomy: every grammar / vocabulary concept's
    /// probes as placement items, `probes` being the content lookup
    /// (`FoundationContentLoader.probes(for:)` in the app, synthetic in tests).
    static func contentBank(concepts: [Concept], probes: (String) -> [FoundationProbeContent]) -> [AssessmentQuestion] {
        concepts.flatMap { questions(fromProbes: probes($0.id), for: $0) }
    }

    /// The bank the placement screen runs on (D6 / B9): the content probes for every
    /// grammar / vocabulary concept (three real items each, so the staircase's
    /// `Tuning.placementProbesPerConcept` rule has material), with the hand-written
    /// items kept ONLY where content is missing — a concept with no usable probes,
    /// a band no probe reaches (band 4 has no taxonomy concept), or an item tied to
    /// no concept. With a complete content file the hand-written items never show.
    ///
    /// A band is "reached" PER CATEGORY (firstrun-10-1): the staircase reads
    /// vocabulary and grammar separately, so A2 grammar probes say nothing about A2
    /// vocabulary. Measured over all categories, the A2 grammar content counted band 2
    /// as covered and dropped the three band-2 vocabulary hand items, leaving the
    /// shipped bank with no band-2 vocabulary at all — an A2-level learner then read
    /// "Vocabulary: Just starting" and was seeded as a knower less often than an
    /// A1-only one.
    static func placementBank(concepts: [Concept],
                              targetLanguageCode: String = LanguageOffer.authoredContentLanguageCode,
                              includeBundledFallback: Bool = true,
                              probes: (String) -> [FoundationProbeContent]) -> [AssessmentQuestion] {
        let content = contentBank(concepts: concepts, probes: probes)
        guard includeBundledFallback, targetLanguageCode == LanguageOffer.authoredContentLanguageCode else { return content }
        let coveredConcepts = Set(content.compactMap { $0.conceptId })
        let coveredBands = Set(content.map { BandKey(category: $0.category, band: $0.band) })
        let fallback = bank.filter { q in
            guard let cid = q.conceptId else { return true }
            return !coveredConcepts.contains(cid)
                || !coveredBands.contains(BandKey(category: q.category, band: q.band))
        }
        return content + fallback
    }

    /// A category's band — the unit `placementBank` measures content coverage in.
    private struct BandKey: Hashable {
        let category: GapCategory
        let band: Int
    }

    /// Build gap items from the questions the learner missed. Like every gap the
    /// store creates they start with an FSRS state due now (B4), so a missed
    /// placement item is on the schedule from day one.
    ///
    /// A PROBE is never turned into a card. Its `french`/`english` are a cloze stem
    /// and the token that fills it ("___ gare" / "la"), so seeding it would put a
    /// blank on the front of a deck card and a bare French word on its "meaning"
    /// side, and the lesson would ask "What does '___ gare' mean?". Instead the
    /// concept the probe diagnosed is seeded from its REAL content items — a
    /// headword with a meaning, an example and a verified blank —
    /// `Tuning.placementMissSeedItems` of them, marked `.hard` and due now. Hand-bank
    /// items ARE headword items: one is seeded as its concept's content item with the
    /// same headword when there is one, and as itself only when there is not
    /// (firstrun-11-5).
    ///
    /// `items` is the content lookup (the bundled file by default; tests inject).
    /// A concept with no content simply seeds nothing: it is already in
    /// `missedConceptIds`, so it is excluded from the mastery seeds and — when it is
    /// a base concept — the first-run Foundation slice teaches it anyway.
    static func gaps(forMissed missed: [AssessmentQuestion], now: Date = Date(),
                     items: (String) -> [FoundationItemContent] = { FoundationContentLoader.items(for: $0) },
                     taxonomy: [Concept] = ConceptTaxonomy.seed(), language: String? = nil) -> [GapItem] {
        let taxonomyConcepts = Dictionary(taxonomy.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        var result: [GapItem] = []
        var seenHeadwords = Set<String>()
        var seededConcepts = Set<String>()
        for q in missed {
            guard q.isProbe else {
                let key = FoundationSeeder.headwordKey(q.french)
                guard !key.isEmpty, !seenHeadwords.contains(key) else { continue }
                seenHeadwords.insert(key)
                // firstrun-11-5: when the concept's own content holds the same headword,
                // seed THAT item — its taxonomy category and level, its blank, its stable
                // content id — exactly as the probe path does. The Foundation slices skip
                // a headword already in the deck, so a hand-built card seeded here would
                // stand in for the content item for good.
                let concept = q.conceptId.flatMap { taxonomyConcepts[$0] }
                if let concept,
                   let match = items(concept.id).enumerated().first(where: {
                       FoundationSeeder.headwordKey($0.element.fr) == key && !$0.element.en.isEmpty
                   }) {
                    result.append(FoundationContentLoader.gap(from: match.element, conceptId: concept.id, index: match.offset,
                                                              category: concept.category, level: concept.cefrLevel,
                                                              difficulty: .hard, now: now))
                } else {
                    result.append(gap(forMissed: q, concept: concept, now: now))
                }
                continue
            }
            guard let cid = q.conceptId, seededConcepts.insert(cid).inserted else { continue }
            let concept = language == nil ? nil : taxonomyConcepts[cid]
            let content = items(cid)
            var taken = 0
            for (idx, item) in content.enumerated() where taken < Tuning.placementMissSeedItems {
                guard item.isTestable, !item.fr.isEmpty, !item.en.isEmpty else { continue }
                let key = FoundationSeeder.headwordKey(item.fr)
                guard !seenHeadwords.contains(key) else { continue }
                seenHeadwords.insert(key)
                result.append(FoundationContentLoader.gap(from: item, conceptId: cid, index: idx,
                                                          category: concept?.category ?? q.category,
                                                          level: concept?.cefrLevel ?? q.level,
                                                          difficulty: .hard, now: now))
                taken += 1
            }
        }
        if let language {
            for index in result.indices { result[index].language = language }
        }
        return result
    }

    /// A gap built from a hand-bank placement item the learner missed (a real
    /// headword → meaning pair) whose concept has no content item for it. It files
    /// under the concept's taxonomy category and level when the item names one
    /// (firstrun-11-5), and its difficulty is the one a content card of that level
    /// marked `.hard` gets (firstrun-11-8).
    private static func gap(forMissed q: AssessmentQuestion, concept: Concept?, now: Date) -> GapItem {
        let category = concept?.category ?? q.category
        let level = concept?.cefrLevel ?? q.level
        var gap = GapItem(
            id: UUID().uuidString,
            frenchWord: q.french,
            englishTranslation: q.english,
            explanation: q.explanation,
            exampleSentence: q.exampleSentence,
            exampleTranslation: q.exampleTranslation,
            pronunciation: nil,
            sourceType: .foundation,
            category: category,
            difficulty: .hard,
            reviewCount: 0,
            consecutiveCorrect: 0,
            lastReviewedAt: nil,
            nextReviewAt: now,
            masteredAt: nil,
            createdAt: now,
            cefrLevel: level,
            easeFactor: 2.5,
            currentInterval: 0,
            irtDifficulty: FoundationContentLoader.irtDifficulty(level: level, difficulty: .hard),   // firstrun-11-8
            fsrs: nil,
            originalContext: nil,
            confusionLinks: [],
            conceptId: q.conceptId
        )
        gap.fsrs = FSRS.makeUnseenState(now: now)
        return gap
    }

    // MARK: - Banked item bank (curated, lightweight recognition)

    private static func q(_ band: Int, _ cat: GapCategory, _ prompt: String, _ french: String,
                          _ english: String, _ options: [String], _ answer: String,
                          _ explanation: String, _ example: String, _ exampleTr: String,
                          _ concept: String?) -> AssessmentQuestion {
        var opts = options
        if !opts.contains(answer) { opts.append(answer) }
        opts.shuffle()
        return AssessmentQuestion(band: band, category: cat, prompt: prompt, french: french,
                                  english: english, options: opts, correctAnswer: answer,
                                  explanation: explanation, exampleSentence: example,
                                  exampleTranslation: exampleTr, conceptId: concept)
    }

    static let bank: [AssessmentQuestion] = [
        // MARK: Band 1 — top ~100 words / A1 foundations
        q(1, .vocabulary, "What does “bonjour” mean?", "bonjour", "hello",
          ["hello", "goodbye", "thanks", "sorry"], "hello",
          "The default daytime greeting.", "Bonjour !", "Hello!", "greetings-politeness"),
        q(1, .vocabulary, "What does “eau” mean?", "eau", "water",
          ["water", "bread", "milk", "wine"], "water",
          "A top-frequency noun.", "Je bois de l'eau.", "I drink water.", "everyday-vocab"),
        q(1, .vocabulary, "What does “maison” mean?", "maison", "house",
          ["house", "car", "street", "garden"], "house",
          "Everyday noun.", "Je rentre à la maison.", "I go home.", "everyday-vocab"),
        q(1, .grammar, "Pick the correct article: “___ chat” (the cat)", "le chat", "the cat",
          ["le", "la", "les", "une"], "le",
          "“Chat” is masculine → le.", "Le chat dort.", "The cat sleeps.", "definite-articles"),
        q(1, .grammar, "“Je ___ français.” (I speak French)", "je parle", "I speak",
          ["parle", "parles", "parlez", "parlent"], "parle",
          "Regular -er verb, 1st person.", "Je parle français.", "I speak French.", "present-er-verbs"),
        q(1, .vocabulary, "What does “mère” mean?", "mère", "mother",
          ["mother", "sister", "daughter", "aunt"], "mother",
          "A core family word.", "Ma mère est gentille.", "My mother is kind.", "family-vocab"),
        q(1, .vocabulary, "What does “pomme” mean?", "pomme", "apple",
          ["apple", "potato", "pear", "plum"], "apple",
          "A common food word.", "Je mange une pomme.", "I eat an apple.", "food-drink-vocab"),
        q(1, .vocabulary, "What colour is “rouge”?", "rouge", "red",
          ["red", "blue", "green", "black"], "red",
          "A basic colour.", "une pomme rouge", "a red apple", "colors-vocab"),
        q(1, .grammar, "Make it negative: “Je ___ sais ___.” (I don't know)", "ne... pas", "not",
          ["ne... pas", "pas... ne", "non... pas", "ne... non"], "ne... pas",
          "Negation wraps the verb.", "Je ne sais pas.", "I don't know.", "negation"),
        q(1, .grammar, "Choose the possessive: “___ livre” (my book, m)", "mon livre", "my book",
          ["mon", "ma", "mes", "ton"], "mon",
          "Possessive agrees with the noun.", "mon livre", "my book", "possessive-adjectives"),

        // MARK: Band 2 — top ~500 / A2
        q(2, .vocabulary, "What does “bientôt” mean?", "bientôt", "soon",
          ["soon", "yesterday", "never", "often"], "soon",
          "Common time adverb.", "À bientôt !", "See you soon!", "numbers-time"),
        q(2, .vocabulary, "What does “travail” mean?", "travail", "work",
          ["work", "trip", "holiday", "meal"], "work",
          "Everyday noun.", "Je vais au travail.", "I go to work.", "everyday-vocab"),
        q(2, .grammar, "Past tense: “Hier, j'___ mangé.” (I ate)", "j'ai mangé", "I ate",
          ["ai", "suis", "vais", "était"], "ai",
          "Passé composé of manger uses avoir.", "J'ai mangé.", "I ate.", "passe-compose-avoir"),
        q(2, .grammar, "Choose the partitive: “Je voudrais ___ pain.” (some bread)", "du pain", "some bread",
          ["du", "le", "un", "des"], "du",
          "Partitive for uncountable nouns.", "Je voudrais du pain.", "I'd like some bread.", "partitive-articles"),
        q(2, .grammar, "Make it agree: “une voiture ___” (red)", "rouge", "red",
          ["rouge", "rouges", "rouger", "rougé"], "rouge",
          "“Rouge” doesn't change for gender here.", "une voiture rouge", "a red car", "adjective-agreement"),
        q(2, .grammar, "Plural of “un animal”?", "des animaux", "animals",
          ["animaux", "animals", "animales", "animaus"], "animaux",
          "Nouns in -al become -aux.", "des animaux", "animals", "plurals"),
        q(2, .grammar, "Ask a yes/no question: “___ tu viens ?”", "est-ce que", "(question marker)",
          ["Est-ce que", "Qu'est-ce", "Est-ce", "Que est"], "Est-ce que",
          "‘Est-ce que’ forms a yes/no question.", "Est-ce que tu viens ?", "Are you coming?", "questions"),
        q(2, .grammar, "Near future: “Je ___ manger.” (I'm going to eat)", "je vais manger", "I'm going to eat",
          ["vais", "suis", "ai", "vas"], "vais",
          "aller + infinitive = near future.", "Je vais manger.", "I'm going to eat.", "near-future"),
        q(2, .vocabulary, "What does “magasin” mean?", "magasin", "shop",
          ["shop", "street", "bank", "market"], "shop",
          "A common place in town.", "Le magasin est ouvert.", "The shop is open.", "places-town-vocab"),

        // MARK: Band 3 — top ~1000 / B1
        q(3, .vocabulary, "What does “du coup” mean (casual)?", "du coup", "so / as a result",
          ["so / as a result", "of course", "by the way", "no way"], "so / as a result",
          "Very common spoken connector.", "Du coup, on y va ?", "So, shall we go?", "spoken-fillers"),
        q(3, .vocabulary, "“Je ___ nager.” (I know how to swim)", "je sais", "I know how to",
          ["sais", "connais", "sait", "connait"], "sais",
          "Savoir = know how to / a fact.", "Je sais nager.", "I know how to swim.", "savoir-vs-connaitre"),
        q(3, .grammar, "Imparfait: “Quand j'étais petit, je ___ au foot.” (played)", "je jouais", "I played",
          ["jouais", "ai joué", "joue", "jouerai"], "jouais",
          "Habitual past = imparfait.", "Je jouais au foot.", "I used to play football.", "imparfait"),
        q(3, .grammar, "Object pronoun: “Tu vois Marie ? Oui, je ___ vois.”", "je la vois", "I see her",
          ["la", "lui", "le", "leur"], "la",
          "Direct object (her) → la.", "Je la vois.", "I see her.", "object-pronouns"),

        // MARK: Band 3 (were filed at band 4) — B1 concepts in the taxonomy
        // Engine audit C3: these three test B1 concepts (`subjunctive-intro`,
        // `idioms`, `imparfait-vs-pc`), yet as the only band-4 items they certified B2
        // on two answers: 44 % of simulated B1 learners were placed B2, for good. Until
        // B2 concepts have probes of their own, a text placement tops out at B1 and
        // B2 is reached through lessons.
        q(3, .grammar, "Subjunctive: “Il faut que tu ___.” (go)", "que tu ailles", "that you go",
          ["ailles", "vas", "allé", "iras"], "ailles",
          "“Il faut que” triggers the subjunctive.", "Il faut que tu ailles.", "You must go.", "subjunctive-intro"),
        q(3, .vocabulary, "What does “avoir le cafard” mean?", "avoir le cafard", "to feel down",
          ["to feel down", "to be hungry", "to be lucky", "to be late"], "to feel down",
          "Idiom — literally 'have the cockroach'.", "J'ai le cafard.", "I feel down.", "idioms"),
        q(3, .grammar, "Imparfait vs passé composé: “Je dormais quand il ___.” (arrived)", "il est arrivé", "he arrived",
          ["est arrivé", "arrivait", "arrive", "arrivera"], "est arrivé",
          "Completed event interrupts the background.", "Il est arrivé.", "He arrived.", "imparfait-vs-pc"),
    ]
}

// MARK: - Engine accuracy tuning (audit C1–C3)
//
// Beside their reader while `Tuning.swift` is a shared hot file (24-hour push).

nonisolated extension Tuning {
    /// P(knows) an item at or below the learner's level, one band above, and further up:
    /// the answer model `PlacementEngine.levelBelief` scores a placement with.
    static let placementKnownRate: Double = 0.85
    static let placementNextBandRate: Double = 0.20
    static let placementFarBandRate: Double = 0.05
    /// P(level ≥ b) the answers must give before the learner is PLACED at band b.
    static let placementLevelConfidence: Double = 0.6
    /// The same for one category's cleared band (seeding, true beginner).
    static let placementCategoryConfidence: Double = 0.6
    /// The share of belief one level must hold before the test stops early.
    static let placementStopConfidence: Double = 0.9
}
