//
//  SyntheticViewer.swift
//  OkiriTests
//
//  FE-1: the simulated learner who scrolls the feed. It extends the lesson
//  simulation's `SyntheticLearner` (HeadlessDriver.swift) — the same true concept
//  mastery mechanics: a guess floor on tap answers, learning on teaching and
//  practice, overnight forgetting — with what a feed needs:
//   • a hidden TRUE TASTE over the level-2 nodes (1–3 strong interests plus one
//     hidden interest exploration should find), a true creator taste and a
//     format preference;
//   • a hidden TRUE VOCABULARY: P(known) by lemma rank (logistic in log-rank,
//     so per band by archetype), plus a learned set that grows with tapped words;
//   • a behaviour model: completion from taste, comprehension and quality;
//     fast skips shaped by coverage (incomprehensible clips get skipped whatever
//     the taste); likes, saves and shares as fractions of completions;
//     "not interested" on strongly negative taste; word taps ∝ unknown words;
//     learning cards answered with a per-archetype patience and graded from the
//     true mastery; follow and ask behaviour recorded for when the engine asks.
//
//  The engine never reads any of this: it only sees the events the runner
//  sends through the real `FeedModel` API.
//

import Foundation
@testable import Okiri

// MARK: - Ground-truth comprehension

/// The comprehension the viewer actually gets from known-word coverage c (build
/// plan §2.4 table). Test ground truth, not the engine's model (FE-6 owns that).
enum SimComprehension {
    /// Day one or A1 (dual subtitles), A2 (target with native on tap), B1+ (target only).
    static let dual = CoverageWindow(plateauLow: 0.80, plateauHigh: 0.95, zeroAt: 0.65, valueAtFullCoverage: 0.7)
    static let a2 = CoverageWindow(plateauLow: 0.88, plateauHigh: 0.97, zeroAt: 0.75, valueAtFullCoverage: 0.6)
    static let b1Plus = CoverageWindow(plateauLow: 0.92, plateauHigh: 0.98, zeroAt: 0.82, valueAtFullCoverage: 0.5)

    static func window(for level: CEFRLevel?) -> CoverageWindow {
        switch level {
        case nil, .A1?: return dual
        case .A2?: return a2
        default: return b1Plus
        }
    }

    /// f(c): 0 at or below `zeroAt`, rising linearly to 1 on the plateau, then
    /// falling linearly to `valueAtFullCoverage` at c = 1.
    static func fit(coverage c: Double, window w: CoverageWindow) -> Double {
        if c <= w.zeroAt { return 0 }
        if c < w.plateauLow { return (c - w.zeroAt) / max(1e-9, w.plateauLow - w.zeroAt) }
        if c <= w.plateauHigh { return 1 }
        let over = (c - w.plateauHigh) / max(1e-9, 1 - w.plateauHigh)
        return 1 - over * (1 - w.valueAtFullCoverage)
    }

    /// The coverage class of §2.4: comfort (on the plateau), easy (above), stretch
    /// (below, f ≥ 0.3), ineligible (f < 0.3).
    enum CoverageClass: String, Sendable { case comfort, easy, stretch, ineligible }

    static func coverageClass(coverage c: Double, window w: CoverageWindow) -> CoverageClass {
        if c > w.plateauHigh { return .easy }
        if c >= w.plateauLow { return .comfort }
        return fit(coverage: c, window: w) >= 0.3 ? .stretch : .ineligible
    }
}

// MARK: - Archetypes

/// The ten learners of build plan FE-1.
enum SimArchetype: String, CaseIterable, Sendable {
    case beginnerSport, a2MusicFood, b1NewsJunkie, b2Eclectic, pickySingle
    case impatientSkipper, forgetfulFeedOnly, lessonsAndFeed, heavyFollower, neverAnswersAsks

    var spec: SimArchetypeSpec {
        // Interests are (domain, slot, true taste). Domains: 0 sports, 1 music, 2 comedy,
        // 3 film, 4 gaming, 5 travel, 6 lifestyle, 7 science, 8 technology, 9 politics,
        // 10 economy, 11 society (`SimTopicTree.domainTopics`).
        switch self {
        case .beginnerSport:
            return SimArchetypeSpec(number: 1, label: "true beginner, sport", level: nil, vocabularyR50: 60,
                                    interests: [(0, 0, 0.9), (0, 1, 0.7), (0, 2, 0.6)], hidden: (5, 1, 0.8),
                                    disliked: [9, 10], patience: 0.7)
        case .a2MusicFood:
            return SimArchetypeSpec(number: 2, label: "A2, music + food", level: .A2, vocabularyR50: 700,
                                    interests: [(1, 0, 0.9), (6, 2, 0.8), (1, 3, 0.6)], hidden: (2, 4, 0.8),
                                    disliked: [9], patience: 0.6)
        case .b1NewsJunkie:
            return SimArchetypeSpec(number: 3, label: "B1, news junkie", level: .B1, vocabularyR50: 2_500,
                                    interests: [(9, 0, 0.8), (10, 1, 0.7), (11, 2, 0.7)], hidden: (7, 3, 0.8),
                                    disliked: [4], formats: [.news: 0.6], patience: 0.6)
        case .b2Eclectic:
            return SimArchetypeSpec(number: 4, label: "B2, eclectic + hidden interest", level: .B2, vocabularyR50: 5_000,
                                    interests: [(3, 1, 0.5), (5, 2, 0.5), (8, 0, 0.5), (4, 3, 0.45)], hidden: (1, 5, 0.9),
                                    disliked: [], patience: 0.5)
        case .pickySingle:
            return SimArchetypeSpec(number: 5, label: "picky, single interest", level: .A2, vocabularyR50: 900,
                                    interests: [(2, 0, 1.0)], hidden: (4, 2, 0.6), disliked: [],
                                    baseline: -0.4, patience: 0.5)
        case .impatientSkipper:
            return SimArchetypeSpec(number: 6, label: "impatient skipper", level: .B1, vocabularyR50: 2_500,
                                    interests: [(4, 0, 0.7), (3, 2, 0.6)], hidden: (0, 4, 0.7), disliked: [],
                                    patience: 0.15, skipBias: -1.0)
        case .forgetfulFeedOnly:
            return SimArchetypeSpec(number: 7, label: "forgetful, feed only", level: .A2, vocabularyR50: 800,
                                    interests: [(5, 0, 0.8), (6, 1, 0.6)], hidden: (7, 1, 0.7), disliked: [],
                                    patience: 0.6, forgetRate: 0.05)
        case .lessonsAndFeed:
            return SimArchetypeSpec(number: 8, label: "lessons + feed", level: .A1, vocabularyR50: 250,
                                    interests: [(1, 2, 0.8), (3, 0, 0.6)], hidden: (8, 4, 0.7), disliked: [],
                                    patience: 0.8, lessonsPerDay: 1)
        case .heavyFollower:
            return SimArchetypeSpec(number: 9, label: "heavy follower", level: .A2, vocabularyR50: 900,
                                    interests: [(4, 1, 0.9), (2, 3, 0.7)], hidden: (5, 5, 0.7), disliked: [],
                                    patience: 0.5, followIntents: 5)
        case .neverAnswersAsks:
            return SimArchetypeSpec(number: 10, label: "never answers asks", level: .B1, vocabularyR50: 2_500,
                                    interests: [(7, 0, 0.8), (8, 2, 0.7)], hidden: (10, 4, 0.7), disliked: [],
                                    patience: 0.5, askResponseRate: 0)
        }
    }

    /// The archetypes the A1–B1 comprehensibility gate covers.
    var isA1ToB1: Bool {
        guard let level = spec.level else { return true }
        return level.order <= CEFRLevel.B1.order
    }
}

struct SimArchetypeSpec: Sendable {
    let number: Int
    let label: String
    /// nil = a true beginner (declared beginner, day-one support).
    let level: CEFRLevel?
    /// The lemma rank at which P(known) = 0.5, on a 12,000-lemma vocabulary (scaled
    /// to the language's vocabulary size).
    let vocabularyR50: Double
    /// Explicit interests: (domain, slot, true taste).
    let interests: [(Int, Int, Double)]
    /// The hidden interest exploration should find: (domain, slot, true taste).
    let hidden: (Int, Int, Double)
    /// Domains the learner dislikes.
    let disliked: [Int]
    /// True taste of every other node.
    var baseline: Double = 0
    /// Format preference added to taste, by kind.
    var formats: [FeedKind: Double] = [:]
    /// P(answering a learning card) rather than scrolling past it.
    var patience: Double = 0.6
    /// Added to the completion logit (negative = skips more).
    var skipBias: Double = 0
    /// Overnight forgetting of unpractised concepts.
    var forgetRate: Double = 0.01
    /// Full lessons per day before the feed (0 = feed only).
    var lessonsPerDay: Int = 0
    /// Follows the learner would make by day 2 when the engine offers them.
    var followIntents: Int = 0
    /// Share of profiling asks the learner answers.
    var askResponseRate: Double = 0.8
    var sessionsPerDay: Int = 1

    init(number: Int, label: String, level: CEFRLevel?, vocabularyR50: Double,
         interests: [(Int, Int, Double)], hidden: (Int, Int, Double), disliked: [Int],
         baseline: Double = 0, formats: [FeedKind: Double] = [:], patience: Double = 0.6,
         skipBias: Double = 0, forgetRate: Double = 0.01, lessonsPerDay: Int = 0,
         followIntents: Int = 0, askResponseRate: Double = 0.8) {
        self.number = number
        self.label = label
        self.level = level
        self.vocabularyR50 = vocabularyR50
        self.interests = interests
        self.hidden = hidden
        self.disliked = disliked
        self.baseline = baseline
        self.formats = formats
        self.patience = patience
        self.skipBias = skipBias
        self.forgetRate = forgetRate
        self.lessonsPerDay = lessonsPerDay
        self.followIntents = followIntents
        self.askResponseRate = askResponseRate
    }
}

// MARK: - Behaviour model constants (test model, not engine tuning)

enum SimBehaviour {
    /// Completion logit: base + taste·a + (2f − 1)·b + quality·q − clip penalty + skip bias.
    static let completionBase = -0.4
    static let tasteWeight = 2.2
    static let fitWeight = 1.5
    static let qualityWeight = 0.5
    static let clipPenalty = 0.4
    /// Creator taste counts this much next to node taste.
    static let creatorTasteWeight = 0.5
    /// Below the comprehension floor (f = 0) a card is skipped fast this often, whatever the taste.
    static let incomprehensibleFastSkip = 0.75
    /// A card counts as too hard for the learner at f below this.
    static let tooHardFit = 0.3
    /// Likes, saves and shares as fractions of completions.
    static let likeRate = 0.25
    static let saveRate = 0.08
    static let shareRate = 0.04
    /// "Not interested" on a node the learner dislikes at least this much, this often.
    static let notInterestedTaste = -0.5
    static let notInterestedRate = 0.15
    /// Word taps: this many per unknown word type in the window, at most `maxTaps`.
    static let tapsPerUnknownType = 0.12
    static let maxTaps = 3
    /// A tapped word becomes known this often.
    static let learnFromTap = 0.25
    /// Logistic slope of P(known) in log-rank.
    static let knownSlope = 2.5
    /// The vocabulary size the archetypes' R50 values are stated on.
    static let referenceVocabulary = 12_000.0
    /// Guess floor on tap formats (as `SyntheticLearner`).
    static let guessRate = 0.20
    /// Learning rate on teaching and (half) on practice (as `SyntheticLearner`).
    static let learningRate = 0.35
    /// True concept mastery by the concept's band relative to the archetype's level.
    static let truthBelowLevel = 0.88
    static let truthAtLevel = 0.6
    static let truthOneAbove = 0.15
    static let truthFarAbove = 0.03
    /// Taste at or above which a completed creator becomes a follow intent.
    static let followTaste = 0.6
    /// Follow intents an ordinary learner accrues at most (the heavy follower: its own).
    static let defaultFollowIntentCap = 3
}

// MARK: - What the viewer did with a content card

struct SimReaction: Sendable {
    var coverage: Double
    var fit: Double
    var coverageClass: SimComprehension.CoverageClass
    var completed = false
    var fastSkip = false
    /// Fraction of the window watched (videos) or read (news).
    var fraction = 0.0
    var dwellSeconds = 0.0
    var liked = false
    var saved = false
    var shared = false
    var notInterested = false
    var wordTaps = 0
    var tooHard: Bool { fit < SimBehaviour.tooHardFit }
}

// MARK: - The viewer

final class SyntheticViewer {
    let archetype: SimArchetype
    let spec: SimArchetypeSpec
    let catalogue: SyntheticCatalogue
    private(set) var rng: SeededGenerator
    /// True taste per level-2 node.
    private(set) var nodeTaste: [Double]
    /// True taste per creator index.
    private(set) var creatorTaste: [Double]
    /// Known lemma ranks (index = rank; 0 unused).
    private(set) var known: [Bool]
    private(set) var learnedWords = 0
    /// True concept mastery (the `SyntheticLearner` model).
    private(set) var trueMastery: [String: Double] = [:]
    private(set) var practicedToday: Set<String> = []
    /// Creators the learner would follow (completed twice with taste ≥ `followTaste`).
    private(set) var followIntents: [Int] = []
    private var completionsByCreator: [Int: Int] = [:]

    init(archetype: SimArchetype, catalogue: SyntheticCatalogue, seed: UInt64) {
        self.archetype = archetype
        spec = archetype.spec
        self.catalogue = catalogue
        rng = SeededGenerator(seed: seed &* 31 &+ UInt64(archetype.spec.number))
        var taste = [Double](repeating: 0, count: SimTopicTree.nodeCount)
        for node in 0..<SimTopicTree.nodeCount {
            taste[node] = spec.baseline + 0.15 * SyntheticCatalogue.normal(&rng)
            if spec.disliked.contains(SimTopicTree.domain(ofNode: node)) { taste[node] = -0.6 }
        }
        for (domain, _, weight) in spec.interests {
            for sibling in SimTopicTree.nodes(inDomain: domain) where taste[sibling] < weight * 0.3 {
                taste[sibling] = weight * 0.3
            }
        }
        for (domain, slot, weight) in spec.interests + [spec.hidden] {
            taste[SimTopicTree.node(domain: domain, slot: slot)] = weight
        }
        nodeTaste = taste
        let strong = Set(spec.interests.map { SimTopicTree.node(domain: $0.0, slot: $0.1) })
        creatorTaste = catalogue.creators.map { _ in 0 }
        for creator in catalogue.creators {
            let base = 0.3 * SyntheticCatalogue.normal(&rng)
            creatorTaste[creator.index] = base + (creator.homeNodes.contains { strong.contains($0) } ? 0.4 : 0)
        }
        // True vocabulary: P(known | rank) = σ(k·(ln R50 − ln rank)).
        let scale = Double(catalogue.vocabularySize) / SimBehaviour.referenceVocabulary
        let r50 = spec.vocabularyR50 * scale
        var knownRanks = [Bool](repeating: false, count: catalogue.vocabularySize + 2)
        for rank in 1..<knownRanks.count {
            let p = 1 / (1 + exp(-SimBehaviour.knownSlope * (log(r50) - log(Double(rank)))))
            knownRanks[rank] = rng.uniform() < p
        }
        known = knownRanks
    }

    // MARK: Truth

    /// The level-2 nodes with the highest true taste (ties by id).
    func topNodes(_ count: Int = 3) -> [Int] {
        nodeTaste.indices.sorted { nodeTaste[$0] != nodeTaste[$1] ? nodeTaste[$0] > nodeTaste[$1] : $0 < $1 }
            .prefix(count).map { $0 }
    }

    var hiddenNode: Int { SimTopicTree.node(domain: spec.hidden.0, slot: spec.hidden.1) }

    /// True taste of an item: node + creator + format.
    func taste(_ item: SimItem) -> Double {
        nodeTaste[item.node] + SimBehaviour.creatorTasteWeight * creatorTaste[item.creator] + (spec.formats[item.kind] ?? 0)
    }

    /// True known-word coverage of an item's window.
    func coverage(_ item: SimItem) -> Double {
        let total = item.tokenCount
        guard total > 0 else { return 1 }
        var hit = 0
        for (rank, count) in zip(item.ranks, item.counts) where isKnown(rank) { hit += count }
        return Double(hit) / Double(total)
    }

    func isKnown(_ rank: Int) -> Bool { rank >= 0 && rank < known.count ? known[rank] : false }

    /// Ranks known now (for vocabulary metrics).
    var knownCount: Int { known.filter { $0 }.count }

    var window: CoverageWindow { SimComprehension.window(for: spec.level) }

    /// The comprehension the learner gets from an item now.
    func fitOf(_ item: SimItem) -> Double { SimComprehension.fit(coverage: coverage(item), window: window) }

    // MARK: Content cards

    /// What the learner does with a content card. Draws from the viewer's own stream.
    func react(to item: SimItem, playSeconds: Double) -> SimReaction {
        let c = coverage(item)
        let f = SimComprehension.fit(coverage: c, window: window)
        var r = SimReaction(coverage: c, fit: f, coverageClass: SimComprehension.coverageClass(coverage: c, window: window))
        let t = taste(item)
        let length = max(1, playSeconds)
        if f <= 0, rng.uniform() < SimBehaviour.incomprehensibleFastSkip {
            r.fastSkip = true
            r.dwellSeconds = rng.uniform(in: 0.4...1.8)
            return r
        }
        let z = SimBehaviour.completionBase + SimBehaviour.tasteWeight * t + SimBehaviour.fitWeight * (2 * f - 1)
            + SimBehaviour.qualityWeight * item.quality - (item.kind == .clip ? SimBehaviour.clipPenalty : 0) + spec.skipBias
        let pComplete = 1 / (1 + exp(-z))
        if rng.uniform() < pComplete {
            r.completed = true
            r.fraction = 1
            r.dwellSeconds = length
            r.liked = rng.uniform() < SimBehaviour.likeRate * min(1, max(0.2, 0.5 + t))
            r.saved = rng.uniform() < SimBehaviour.saveRate
            r.shared = rng.uniform() < SimBehaviour.shareRate
            completionsByCreator[item.creator, default: 0] += 1
            if completionsByCreator[item.creator] == 2, t >= SimBehaviour.followTaste,
               followIntents.count < max(spec.followIntents, SimBehaviour.defaultFollowIntentCap),
               !followIntents.contains(item.creator) {
                followIntents.append(item.creator)
            }
        } else {
            // The complement: a fast skip, more likely on low taste and low comprehension.
            let pFast = min(0.9, max(0.1, 0.5 - 0.3 * t + (f < 0.5 ? 0.2 : 0) - 0.15 * spec.skipBias))
            if rng.uniform() < pFast {
                r.fastSkip = true
                r.dwellSeconds = rng.uniform(in: 0.4...1.8)
            } else {
                r.fraction = rng.uniform(in: 0.15...0.75)
                r.dwellSeconds = max(2.5, r.fraction * length)
            }
        }
        if !r.fastSkip && t <= SimBehaviour.notInterestedTaste && rng.uniform() < SimBehaviour.notInterestedRate {
            r.notInterested = true
        }
        if !r.fastSkip && f >= SimBehaviour.tooHardFit {
            let unknownTypes = item.ranks.filter { !isKnown($0) }
            let lambda = min(Double(SimBehaviour.maxTaps), SimBehaviour.tapsPerUnknownType * Double(unknownTypes.count) * max(0.3, r.fraction))
            r.wordTaps = poisson(lambda)
            // Tapped words: the most frequent unknown ones in the window.
            let tapped = zip(item.ranks, item.counts).filter { !isKnown($0.0) }.sorted { $0.1 > $1.1 }.prefix(r.wordTaps)
            for (rank, _) in tapped where rng.uniform() < SimBehaviour.learnFromTap {
                known[rank] = true
                learnedWords += 1
            }
        }
        return r
    }

    /// A word joins the true vocabulary (pack learning).
    func learnWord(_ rank: Int) {
        guard rank >= 0, rank < known.count, !known[rank] else { return }
        known[rank] = true
        learnedWords += 1
    }

    private func poisson(_ lambda: Double) -> Int {
        guard lambda > 0 else { return 0 }
        let limit = exp(-lambda)
        var k = 0
        var p = rng.uniform()
        while p > limit && k < SimBehaviour.maxTaps {
            k += 1
            p *= rng.uniform()
        }
        return k
    }

    // MARK: Learning cards

    /// Whether the learner answers a learning card or scrolls past it.
    func engagesWithLearningCard() -> Bool { rng.uniform() < spec.patience }

    /// A tap answer (multiple choice, true/false): the guess floor applies. The
    /// learner learns a little from the feedback, as `SyntheticLearner.answer` does.
    func answerTap(conceptId: String?) -> Bool {
        let t = conceptId.map(truth) ?? 0.5
        let ok = rng.uniform() < SimBehaviour.guessRate + (1 - SimBehaviour.guessRate) * t
        if let conceptId { practise(conceptId) }
        return ok
    }

    /// A typed or spoken answer: no guess floor.
    func answerProduced(conceptId: String?) -> Bool {
        let t = conceptId.map(truth) ?? 0.4
        let ok = rng.uniform() < t
        if let conceptId { practise(conceptId) }
        return ok
    }

    /// A micro lesson's rule card: concept-card exposure (`SyntheticLearner.teach`).
    func teach(_ conceptId: String) {
        let t = truth(conceptId)
        trueMastery[conceptId] = min(1, t + SimBehaviour.learningRate * (1 - t))
        practicedToday.insert(conceptId)
    }

    func truth(_ conceptId: String) -> Double { trueMastery[conceptId] ?? 0.02 }

    /// Set one concept's true mastery (gate set-ups).
    func setTruth(_ conceptId: String, _ value: Double) { trueMastery[conceptId] = min(1, max(0, value)) }

    private func practise(_ conceptId: String) {
        let t = truth(conceptId)
        trueMastery[conceptId] = min(1, t + SimBehaviour.learningRate * 0.5 * (1 - t))
        practicedToday.insert(conceptId)
    }

    /// Seed the true concept mastery from the archetype's level: concepts below it
    /// known, at it mostly (a B1 learner can do most of B1), one band above a
    /// little, further above barely (a true beginner knows nothing).
    func seedConceptTruth(_ concepts: [Concept]) {
        for concept in EngineFixtures.authoredConcepts(concepts) {
            let jitter = rng.uniform(in: -0.05...0.05)
            let base: Double
            if let level = spec.level {
                let gap = concept.cefrLevel.order - level.order
                base = gap < 0 ? SimBehaviour.truthBelowLevel
                    : (gap == 0 ? SimBehaviour.truthAtLevel : (gap == 1 ? SimBehaviour.truthOneAbove : SimBehaviour.truthFarAbove))
            } else {
                base = 0.02
            }
            trueMastery[concept.id] = min(1, max(0, base + jitter))
        }
    }

    /// A placement probe: an assessment answer with the guess floor, no learning.
    func probe(_ conceptId: String) -> Bool {
        rng.uniform() < SimBehaviour.guessRate + (1 - SimBehaviour.guessRate) * truth(conceptId)
    }

    /// A day passes: unpractised concepts decay.
    func dayPasses() {
        for (id, value) in trueMastery where !practicedToday.contains(id) {
            trueMastery[id] = max(0, value * (1 - spec.forgetRate))
        }
        practicedToday = []
    }

    // MARK: Asks

    /// Whether the learner answers a profiling ask (FE-23) when one is shown.
    func answersAsk() -> Bool { rng.uniform() < spec.askResponseRate }

    /// A uniform draw from the viewer's stream (runner timing jitter).
    func uniform(in range: ClosedRange<Double>) -> Double { rng.uniform(in: range) }
}

// MARK: - Pack words (FE-15: core packs in the main run)

extension SimBehaviour {
    /// A pack's intro and drill teach an unknown word this often.
    static let packIntroLearn = 0.5
    /// A known word is answered right this often (a slip otherwise); recall a little less.
    static let knownWordRecognition = 0.95
    static let knownWordRecall = 0.9
    /// An unknown word typed right by luck.
    static let unknownWordRecall = 0.03
    /// A meaning pick has three options: a guess is right a third of the time.
    static let wordPickGuessRate = 1.0 / 3.0
    /// The feedback after an answer teaches an unknown word this often.
    static let wordFeedbackLearn = 0.3
}

extension SyntheticViewer {
    /// A pack's words, met in its intro (the true vocabulary may grow).
    func meetWords(ranks: [Int]) {
        for rank in ranks where !isKnown(rank) && rng.uniform() < SimBehaviour.packIntroLearn { learnWord(rank) }
    }

    /// A graded answer on one word, from the true vocabulary: a tap (meaning pick, with the
    /// guess floor) or a typed recall. The feedback may teach the word.
    func answerWord(rank: Int?, recall: Bool) -> Bool {
        guard let rank else { return rng.uniform() < (recall ? SimBehaviour.unknownWordRecall : SimBehaviour.wordPickGuessRate) }
        let known = isKnown(rank)
        let p = known ? (recall ? SimBehaviour.knownWordRecall : SimBehaviour.knownWordRecognition)
            : (recall ? SimBehaviour.unknownWordRecall : SimBehaviour.wordPickGuessRate)
        let ok = rng.uniform() < p
        if !known && rng.uniform() < SimBehaviour.wordFeedbackLearn { learnWord(rank) }
        return ok
    }
}
