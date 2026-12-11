//
//  FeedComposer.swift
//  Okiri
//
//  FE-11: the composition rules of For you (build plan §2.5) and the exploration
//  slots (§2.4 item 6), as pure functions over scored candidates. `FeedRanker.compose`
//  asks the composer which candidate fills each content slot and books what it
//  placed; `FeedModel` recomposes everything after the locked cards on every swipe
//  (§2.6), so these rules hold across the whole projected tail, not one page.
//
//  For each content slot the highest-V candidate that keeps every rule wins. When
//  nothing qualifies the soft rules relax in a fixed order:
//    1. the level mix (coverage classes per 12 content cards);
//    2. the domain share and the news share (and the sensitive-theme cap);
//    3. the topic run (level-2 node);
//    4. the kind run;
//  creator spacing never relaxes. FE-12's wanted comprehension zone relaxes first
//  inside each level, as before.
//
//  Exploration is slot based: about `feedExplorationSlotShare` of content slots, at most
//  `feedExplorationPerPage` per `feedDomainWindowCards`, never in the first
//  `feedExplorationNoEarlyCards` cards and never two in a row. A bored learner
//  (`feedBoredSkipRun` fast skips in a row) gets an exploration slot next, in the
//  comfort zone. An exploration slot takes the best candidate the server nominated
//  as explore or adjacent, or whose domain the bandit knows little about; its "why"
//  line says so honestly.
//
//  Engine v3 (docs/engine-v3-design.md §2.3 C1 and C4, §6.1 rule 3):
//   • An ordinary slot is a DRAW among the `feedChoiceTopCandidates` best candidates
//     that keep the rules and sit within `feedChoiceValueWindow` of the best, with
//     p ∝ exp(V / T) and a small uniform share, so every choice has a known
//     probability that the decision log can record. The best card still wins about
//     nine times in ten, and a clearly worse card is never drawn. A best-first choice had no probability, so
//     nothing logged could be evaluated against another policy.
//   • An exploration slot goes to the explorable domain whose draw from its Beta
//     posterior is highest (one draw per domain per compose), not to the domain seen
//     least: a domain skipped twice is "little seen" too. Promising domains are tried
//     more, poor ones fade, and none is ruled out.
//
//  View-free and language-agnostic: nodes and domains are the tree's ids (or the
//  card's `FeedTopic` when no tree resolves it), never names.
//

import Foundation

// MARK: - Facts the rules read

/// What the composition rules need to know about one candidate, worked out once per
/// recompose from the scorer's value and the topic tree.
nonisolated struct FeedComposerFacts: Hashable, Sendable {
    /// The level-2 node the topic run counts ("n:<id>"); empty when no tree node resolves
    /// (the topic run is a level-2 rule: a bare `FeedTopic` never makes a run).
    var nodeKey: String
    /// The level-1 domain the domain window counts ("d:<id>", or "t:<FeedTopic>").
    var domainKey: String
    /// FE-6's coverage class (nil: no lexical profile).
    var coverageClass: CoverageClass? = nil
    /// The topic node (or an ancestor) is flagged sensitive, or the card is.
    var sensitive: Bool = false
    /// The card comes from something the learner follows (half weight in the domain window).
    var followed: Bool = false
    /// May fill an exploration slot: nominated as explore or adjacent, or its domain has
    /// little bandit evidence.
    var explorable: Bool = false
    /// How much the learner has already seen of the card's domain (decayed impressions):
    /// an exploration slot takes the explorable card whose domain is the newest to them.
    var exploreSeen: Double = 0
    var isNews: Bool = false
    /// The card's creator key, worked out once (creator spacing reads it on every check).
    var creatorKey: String = ""
    /// Engine v3: this compose's draw from the posterior of the card's domain (0…1), for
    /// exploration by posterior. Nil: none was drawn (the least-seen rule decides).
    var exploreDraw: Double? = nil
}

/// One scored candidate as the composer sees it.
nonisolated struct FeedComposerCandidate: Sendable {
    var item: FeedItem
    var score: FeedScore
    /// FE-12's comprehension zone (nil: unknown, or no plan).
    var zone: FeedSlotZone? = nil
    var facts: FeedComposerFacts
}

/// The session state the composer reads beyond the cadence.
nonisolated struct FeedComposerContext: Hashable, Sendable {
    /// "Stretch me" is on: the level mix leans to stretch.
    var stretchMode: Bool = false
    /// Level-1 domains with positive long-term affinity (the domain cap applies from 3).
    var positiveDomains: Int = Int.max
    /// `feedBoredSkipRun` fast skips in a row: the next slot explores, in comfort.
    var bored: Bool = false
    /// Too-hard signals: prefer the comfort and easy classes.
    var struggling: Bool = false
}

/// One content card the composer placed, as the window rules remember it.
nonisolated struct FeedComposerMark: Hashable, Sendable {
    var nodeKey: String
    var domainKey: String
    var coverageClass: CoverageClass?
    var sensitive: Bool
    var followed: Bool
    var exploration: Bool
    var isNews: Bool
    /// Conditional probability within the eligible, equal-scored exploration group.
    var slotPropensity: Double? = nil
}

/// A candidate the slot's draw could have taken instead (engine v3, the decision log).
nonisolated struct FeedComposerAlternative: Hashable, Sendable {
    /// Its index in the candidates the choice was made among.
    var index: Int
    /// The probability the draw gave it.
    var propensity: Double
}

nonisolated struct FeedComposerChoice {
    let index: Int
    /// Set on an exploration slot only: the conditional probability within the eligible,
    /// equal-scored exploration group.
    var slotPropensity: Double? = nil
    // Engine v3 (the decision log):
    /// The probability the slot's rule gave this candidate (1 for a choice with no draw).
    var propensity: Double = 1
    /// Candidates that could have filled the slot under the rules it was filled with.
    var eligible: Int = 1
    /// The other candidates of an ordinary slot's draw, best first.
    var alternatives: [FeedComposerAlternative] = []
    /// On an exploration slot: the domains of the eligible explorable candidates.
    var exploreDomains: [String] = []
}

// MARK: - Composer

nonisolated enum FeedComposer {
    // MARK: Facts

    /// The facts of one candidate: its level-2 node and domain from the tree (the
    /// heaviest resolved node; a niche counts as its parent topic), else the card's
    /// `FeedTopic`; its coverage class from the value; whether it is sensitive,
    /// followed, and explorable.
    static func facts(for item: FeedItem, value: FeedValue?, tree: FeedTopicTree,
                      taste: (any TasteScoring)?, followed: Bool,
                      exploreDraws: [Int: Double] = [:]) -> FeedComposerFacts {
        let resolved = tree.count > 0 ? tree.resolve(item.topics, fallback: nil) : []
        let top = resolved.max { $0.w != $1.w ? $0.w < $1.w : $0.id > $1.id }
        var nodeKey = ""
        var domainKey = "t:\(item.topic.rawValue)"
        var domainId: Int? = nil
        var sensitive = item.sensitive
        if let top {
            let level2 = (tree.depth(of: top.id) ?? 1) >= 3 ? (tree.parent(of: top.id) ?? top.id) : top.id
            nodeKey = "n:\(level2)"
            domainId = tree.level1(of: top.id)
            if let domainId { domainKey = "d:\(domainId)" }
            sensitive = sensitive || tree.isSensitive(top.id)
        } else if tree.count > 0, let root = tree.level1Node(for: item.topic) {
            domainId = root
            domainKey = "d:\(root)"
        }
        let source = item.origin?.candidateSource
        // Engine audit A5: "little bandit evidence" alone made EVERY domain explorable
        // while taste was cold, the one the learner already loved included, so each
        // exploration slot showed the best card by value under "Something new". A domain
        // is an exploration target only while it is little seen AND not already liked
        // (`TasteScoring.explorationNovelty`).
        var explorable = source == .explore || source == .adjacent
        let novelty = domainId.flatMap { taste?.explorationNovelty(domain: $0) }
        if !explorable, novelty != nil { explorable = true }
        return FeedComposerFacts(nodeKey: nodeKey, domainKey: domainKey,
                                 coverageClass: value?.comprehension.coverageClass,
                                 sensitive: sensitive, followed: followed, explorable: explorable,
                                 exploreSeen: novelty ?? 0,
                                 isNews: item.kind == .news, creatorKey: item.source.creatorKey,
                                 exploreDraw: explorable ? domainId.flatMap { exploreDraws[$0] } : nil)
    }

    // MARK: The slot's draw (engine v3)

    /// The probabilities of an ordinary slot's draw over its best candidates' values
    /// (best first): p ∝ exp(V / `feedChoiceTemperature`), mixed with a uniform share of
    /// `feedChoiceUniformShare` so that no candidate's probability is negligible (a
    /// logged probability near zero makes its record useless for evaluating any other
    /// policy). They sum to 1.
    static func drawProbabilities(values: [Double]) -> [Double] {
        guard let best = values.max(), !values.isEmpty else { return [] }
        let t = max(1e-6, Tuning.feedChoiceTemperature)
        let weights = values.map { $0.isFinite ? exp(($0 - best) / t) : 0 }
        let total = weights.reduce(0, +)
        guard total > 0 else { return values.map { _ in 1 / Double(values.count) } }
        let uniform = min(1, max(0, Tuning.feedChoiceUniformShare))
        return weights.map { (1 - uniform) * $0 / total + uniform / Double(values.count) }
    }

    /// Which of `probabilities` a uniform `roll` in 0..<1 lands on.
    static func drawIndex(_ probabilities: [Double], roll: Double) -> Int {
        var left = min(1, max(0, roll.isFinite ? roll : 0)) * probabilities.reduce(0, +)
        for (i, p) in probabilities.enumerated() {
            left -= p
            if left < 0 { return i }
        }
        return max(0, probabilities.count - 1)
    }

    /// The chance that `domain` holds the highest draw among `domains`, estimated from
    /// `feedExplorePropensitySamples` joint draws of their posteriors (`draw` gives one
    /// draw of every domain, by key). Smoothed, so it is never 0 or above 1.
    static func explorePropensity(of domain: String, among domains: [String], draw: () -> [String: Double]) -> Double {
        let rivals = Set(domains).subtracting([domain])
        guard !rivals.isEmpty else { return 1 }
        let rounds = max(1, Tuning.feedExplorePropensitySamples)
        var wins = 0
        for _ in 0..<rounds {
            let drawn = draw()
            let mine = drawn[domain] ?? 0
            if rivals.allSatisfy({ (drawn[$0] ?? 0) < mine }) { wins += 1 }
        }
        return (Double(wins) + 0.5) / (Double(rounds) + 1)
    }

    // MARK: Exploration slots

    /// Whether the next content slot is an exploration slot.
    static func isExplorationSlot(_ state: FeedCadence, context: FeedComposerContext) -> Bool {
        let content = state.contentCards
        guard content >= max(0, Tuning.feedExplorationNoEarlyCards) else { return false }
        if state.recentMarks.last?.exploration == true { return false }
        let window = state.recentMarks.suffix(max(1, Tuning.feedDomainWindowCards))
        guard window.filter(\.exploration).count < max(0, Tuning.feedExplorationPerPage) else { return false }
        if context.bored { return true }
        return Double(state.explorationCards) < Tuning.feedExplorationSlotShare * Double(content + 1) - 1e-9
    }

    // MARK: Rules

    /// The level mix's caps per window: easy and stretch coverage classes may hold at
    /// most these shares of the last `feedDomainWindowCards` content cards (comfort
    /// fills the rest). "Stretch me" moves the caps to the stretch mode.
    static func levelMixCap(_ cls: CoverageClass, stretchMode: Bool) -> Double {
        switch cls {
        case .comfort: return 1
        case .easy: return stretchMode ? Tuning.feedLevelMixStretchModeEasy : Tuning.feedLevelMixEasy
        case .stretch, .ineligible: return stretchMode ? Tuning.feedLevelMixStretchModeStretch : Tuning.feedLevelMixStretch
        }
    }

    /// The window counts every rule reads, worked out once per slot (FE-11's recompose budget:
    /// a slot may look at many candidates; each check is then a lookup).
    struct Window {
        var easy = 0
        var stretch = 0
        var sensitive = 0
        var domains: [String: Double] = [:]
        var nodes: [String: Int] = [:]
        /// The node the last `feedTopicRunMax` cards share, if they all do.
        var runNode: String? = nil
        var newsCards = 0
        var contentCards = 0

        init(_ state: FeedCadence) {
            let half = Tuning.feedFollowDomainWeight
            for m in state.recentMarks.suffix(max(1, Tuning.feedDomainWindowCards) - 1) {
                if m.coverageClass == .easy { easy += 1 }
                if m.coverageClass == .stretch || m.coverageClass == .ineligible { stretch += 1 }
                if m.sensitive { sensitive += 1 }
                domains[m.domainKey, default: 0] += m.followed ? half : 1
            }
            for m in state.recentMarks.suffix(max(1, Tuning.feedNodeWindowCards) - 1) where !m.nodeKey.isEmpty {
                nodes[m.nodeKey, default: 0] += 1
            }
            let run = max(1, Tuning.feedTopicRunMax)
            let tail = state.recentMarks.suffix(run)
            if tail.count == run, let first = tail.first?.nodeKey, !first.isEmpty, tail.allSatisfy({ $0.nodeKey == first }) {
                runNode = first
            }
            newsCards = state.newsCards
            contentCards = state.contentCards
        }
    }

    static func levelMixOK(_ f: FeedComposerFacts, state: FeedCadence, context: FeedComposerContext) -> Bool {
        levelMixOK(f, window: Window(state), context: context)
    }

    static func levelMixOK(_ f: FeedComposerFacts, window w: Window, context: FeedComposerContext) -> Bool {
        guard let cls = f.coverageClass, cls != .comfort else { return true }
        if context.struggling && cls == .stretch { return false }
        let same = cls == .easy ? w.easy : w.stretch
        let window = Double(max(1, Tuning.feedDomainWindowCards))
        return Double(same + 1) <= max(1, levelMixCap(cls, stretchMode: context.stretchMode) * window)
    }

    static func domainOK(_ f: FeedComposerFacts, state: FeedCadence, context: FeedComposerContext) -> Bool {
        domainOK(f, window: Window(state), context: context)
    }

    static func domainOK(_ f: FeedComposerFacts, window w: Window, context: FeedComposerContext) -> Bool {
        guard context.positiveDomains >= Tuning.feedDomainCapMinPositiveDomains else { return true }
        let held = w.domains[f.domainKey] ?? 0
        let window = Double(max(1, Tuning.feedDomainWindowCards))
        return held + (f.followed ? Tuning.feedFollowDomainWeight : 1) <= Tuning.feedDomainWindowShareMax * window + 1e-9
    }

    /// News at most `feedNewsShareMax` of content cards; the first one is free (a page may
    /// open on news), and the cap holds only while enough other cards are left to fill the
    /// slots (`othersCanFill`), so it never empties a page.
    static func newsOK(_ f: FeedComposerFacts, state: FeedCadence, othersCanFill: Bool = true) -> Bool {
        newsOK(f, window: Window(state), othersCanFill: othersCanFill)
    }

    static func newsOK(_ f: FeedComposerFacts, window w: Window, othersCanFill: Bool = true) -> Bool {
        guard f.isNews, !f.followed, othersCanFill else { return true }
        let allowed = max(1, Int((Tuning.feedNewsShareMax * Double(w.contentCards + 1) + 1e-9).rounded(.down)))
        return w.newsCards < allowed
    }

    static func sensitiveOK(_ f: FeedComposerFacts, state: FeedCadence) -> Bool {
        sensitiveOK(f, window: Window(state))
    }

    static func sensitiveOK(_ f: FeedComposerFacts, window w: Window) -> Bool {
        guard f.sensitive else { return true }
        return w.sensitive < max(0, Tuning.feedSensitivePerWindow)
    }

    /// At most `feedTopicRunMax` in a row from one level-2 node, and at most
    /// `feedNodeWindowMax` of the last `feedNodeWindowCards` (so a window always spans
    /// several nodes, however strong one interest is).
    static func topicRunOK(_ f: FeedComposerFacts, state: FeedCadence) -> Bool {
        topicRunOK(f, window: Window(state))
    }

    static func topicRunOK(_ f: FeedComposerFacts, window w: Window) -> Bool {
        guard !f.nodeKey.isEmpty else { return true }
        if w.runNode == f.nodeKey { return false }
        return (w.nodes[f.nodeKey] ?? 0) < max(1, Tuning.feedNodeWindowMax)
    }

    /// The best candidate for the next content slot, or nil when every one would break
    /// creator spacing (unless `lastResort`, when the best-ranked one is taken).
    /// `exploration`: only explorable candidates are looked at first; when none keeps the
    /// rules the slot is an ordinary one. `exempt` items (followed: FE-22's guaranteed
    /// share) are never held back by the news and domain rules.
    static func nextChoice(in candidates: [FeedComposerCandidate], state: FeedCadence, wanted: FeedSlotZone?,
                          context: FeedComposerContext, exploration: Bool = false, lastResort: Bool = false,
                          slotsLeft: Int = Int.max, zoneFirm: Bool = false,
                          declaredInterests: Set<FeedTopic> = [],
                          scripted: Bool = false, roll: Double? = nil,
                          exempt: (FeedItem) -> Bool = { _ in false }) -> FeedComposerChoice? {
        guard !candidates.isEmpty else { return nil }
        let othersCanFill = candidates.lazy.filter { !$0.facts.isNews }.count >= min(slotsLeft, candidates.count)
        let recentCreators = Set(state.recentCreators.suffix(max(0, Tuning.feedCreatorSpacing - 1)))
        let runKind = trailingRunKind(state.recentKinds)
        func spaced(_ c: FeedComposerCandidate) -> Bool {
            !recentCreators.contains(c.facts.creatorKey.isEmpty ? c.item.source.creatorKey : c.facts.creatorKey)
        }
        func varied(_ c: FeedComposerCandidate) -> Bool { runKind == nil || c.item.kind != runKind }
        let zoneSteps: [Int] = wanted == nil ? [2] : [0, 1, 2]
        func zoned(_ c: FeedComposerCandidate, _ step: Int) -> Bool {
            guard let wanted else { return true }
            return FeedFlow.zoneRank(c.zone, wanted: wanted) <= step
        }
        let window = Window(state)
        func rules(_ c: FeedComposerCandidate, _ level: Int) -> Bool {
            let f = c.facts
            let free = exempt(c.item)
            let mix = level >= 1 || levelMixOK(f, window: window, context: context)
            let share = level >= 2 || free || (domainOK(f, window: window, context: context)
                                                && newsOK(f, window: window, othersCanFill: othersCanFill)
                                                && sensitiveOK(f, window: window))
            let topic = level >= 3 || topicRunOK(f, window: window)
            let kind = level >= 4 || varied(c)
            return mix && share && topic && kind
        }
        let passes: [Bool] = exploration ? [true, false] : [false]
        func find(_ explorePass: Bool, _ level: Int, _ step: Int) -> FeedComposerChoice? {
            func eligible(_ c: FeedComposerCandidate) -> Bool {
                (!explorePass || c.facts.explorable) && zoned(c, step) && spaced(c) && rules(c, level)
            }
            guard var first = candidates.firstIndex(where: eligible) else { return nil }
            var open: [Int] = []
            var drawn: [Int] = []
            var probabilities: [Double] = []
            if explorePass {
                open = candidates.indices.filter { eligible(candidates[$0]) }
                let byPosterior = Tuning.feedExploreByPosterior && open.contains { candidates[$0].facts.exploreDraw != nil }
                // Engine v3: an exploration slot goes to the domain whose draw from its
                // posterior is highest. Without draws, to the domain the learner has seen
                // LEAST (engine audit A5). Among equals, the best card by value (the earliest).
                first = open.min { a, b in
                    if byPosterior {
                        let da = candidates[a].facts.exploreDraw ?? -1, db = candidates[b].facts.exploreDraw ?? -1
                        return da != db ? da > db : a < b
                    }
                    let sa = candidates[a].facts.exploreSeen, sb = candidates[b].facts.exploreSeen
                    return sa != sb ? sa < sb : a < b
                } ?? first
            } else if let roll, !scripted, Tuning.feedChoiceSampled {
                // Engine v3: an ordinary slot is a draw among its best candidates (they come
                // best first), so the choice has a probability the decision log can record.
                // Only candidates close to the best in value enter it: the uniform share must
                // never put a clearly worse card on screen.
                var best: Double? = nil
                for index in candidates.indices where eligible(candidates[index]) {
                    let value = candidates[index].score.total
                    if let best, value < best - Tuning.feedChoiceValueWindow { break }
                    if best == nil { best = value }
                    drawn.append(index)
                    if drawn.count >= max(1, Tuning.feedChoiceTopCandidates) { break }
                }
                probabilities = drawProbabilities(values: drawn.map { candidates[$0].score.total })
                first = drawn[drawIndex(probabilities, roll: roll)]
            }
            func equivalent(_ candidate: FeedComposerCandidate, to baseline: FeedComposerCandidate) -> Bool {
                candidate.item.kind == baseline.item.kind && candidate.zone == baseline.zone
                    && candidate.facts.coverageClass == baseline.facts.coverageClass
                    && candidate.facts.followed == baseline.facts.followed
                    && candidate.facts.sensitive == baseline.facts.sensitive
                    && (candidate.score.value?.total ?? candidate.score.total)
                        == (baseline.score.value?.total ?? baseline.score.total)
                    && eligible(candidate)
            }
            if explorePass {
                let baseline = candidates[first]
                // The ranker has already shuffled equal scores with independent seeded jitter.
                let tied = scripted ? 1 : 1 + candidates.indices.count {
                    $0 != first && candidates[$0].facts.exploreSeen == baseline.facts.exploreSeen
                        && equivalent(candidates[$0], to: baseline)
                }
                var domains: [String] = []
                for index in open where !domains.contains(candidates[index].facts.domainKey) {
                    domains.append(candidates[index].facts.domainKey)
                }
                return FeedComposerChoice(index: first, slotPropensity: 1 / Double(tied), propensity: 1 / Double(tied),
                                          eligible: open.count, exploreDomains: domains)
            }
            /// A declared interest breaks a tie between equal cards: the card a pick settles on.
            func settled(_ index: Int) -> Int {
                let baseline = candidates[index]
                guard !declaredInterests.isEmpty, !baseline.facts.sensitive,
                      baseline.facts.coverageClass != .ineligible,
                      !declaredInterests.contains(baseline.item.topic),
                      baseline.score.value != nil else { return index }
                return candidates.indices.first { other in
                    other != index && declaredInterests.contains(candidates[other].item.topic)
                        && equivalent(candidates[other], to: baseline)
                } ?? index
            }
            let chosen = settled(first)
            var choice = FeedComposerChoice(index: chosen)
            guard !drawn.isEmpty else { return choice }
            // The draw's probabilities, each on the card its pick settles on: the chosen card's
            // probability, what else the draw could have taken, and how many candidates kept the rules.
            var mass: [Int: Double] = [:]
            var order: [Int] = []
            for (index, probability) in zip(drawn, probabilities) {
                let final = settled(index)
                if mass[final] == nil { order.append(final) }
                mass[final, default: 0] += probability
            }
            choice.propensity = mass[chosen] ?? 1
            choice.alternatives = order.filter { $0 != chosen }
                .map { FeedComposerAlternative(index: $0, propensity: mass[$0] ?? 0) }
                .sorted { $0.propensity != $1.propensity ? $0.propensity > $1.propensity : $0.index < $1.index }
            var kept = 0
            for candidate in candidates where eligible(candidate) { kept += 1 }
            choice.eligible = kept
            return choice
        }
        for explorePass in passes {
            if zoneFirm {
                // Easing off (FE-12): the comfort zone holds until every other soft rule has relaxed.
                for step in zoneSteps {
                    if explorePass && step > 0 { break }   // exploring never leaves the comfort zone while easing
                    for level in 0..<5 {
                        if let i = find(explorePass, level, step) { return i }
                        if explorePass && level >= 1 { break }
                    }
                }
                continue
            }
            for level in 0..<5 {
                for step in zoneSteps {
                    if let i = find(explorePass, level, step) { return i }
                }
                // An exploration slot never relaxes its rules to explore: it becomes ordinary.
                if explorePass && level >= 1 { break }
            }
        }
        return lastResort ? FeedComposerChoice(index: 0) : nil
    }

    /// Book a placed content card into the composer's memory.
    static func book(_ c: FeedComposerCandidate, exploration: Bool, slotPropensity: Double? = nil,
                     into state: inout FeedCadence) {
        state.recentMarks.append(FeedComposerMark(nodeKey: c.facts.nodeKey, domainKey: c.facts.domainKey,
                                                  coverageClass: c.facts.coverageClass, sensitive: c.facts.sensitive,
                                                  followed: c.facts.followed, exploration: exploration,
                                                  isNews: c.facts.isNews, slotPropensity: slotPropensity))
        let keep = max(Tuning.feedDomainWindowCards, Tuning.feedTopicRunMax, Tuning.feedNodeWindowCards, 1)
        if state.recentMarks.count > keep { state.recentMarks.removeFirst(state.recentMarks.count - keep) }
        if c.facts.isNews { state.newsCards += 1 }
        if exploration { state.explorationCards += 1 }
    }

    /// The kind that has run `Tuning.feedMaxKindRun` times at the tail, if any.
    static func trailingRunKind(_ kinds: [FeedKind]) -> FeedKind? {
        guard Tuning.feedMaxKindRun > 0, kinds.count >= Tuning.feedMaxKindRun, let last = kinds.last else { return nil }
        return kinds.suffix(Tuning.feedMaxKindRun).allSatisfy { $0 == last } ? last : nil
    }

    // MARK: Tail

    /// The content cards of a recomposed tail: how many content slots to fill after the
    /// locked cards (at least `feedRecomposeMinContent`, so a swipe never empties the
    /// projected tail).
    static func tailContentTarget(removedContent: Int) -> Int {
        max(removedContent, Tuning.feedRecomposeMinContent)
    }
}

// MARK: - Tap calibration (§2.6 step 1)

/// The word taps a watched card drew against the taps FE-6's estimate expected for it.
/// Fewer taps than expected means the learner knows more than the estimate (τ up: the
/// window moves down, so items the estimate rates a little harder come in); more taps
/// means less (τ down). The step is small and bounded, so one card never swings the feed;
/// over a session the noise cancels and the bias does not. It moves the selection only:
/// no word becomes known, and a missing tap is never proof (owner, 8 December 2026).
nonisolated enum FeedTapCalibration {
    static func toleranceDelta(observedTaps: Int, expectedUnknownTypes: Double, watchedFraction: Double) -> Double {
        guard expectedUnknownTypes.isFinite, watchedFraction.isFinite,
              watchedFraction >= Tuning.feedTapCalibrationMinWatched else { return 0 }
        let expected = min(Tuning.feedTapCalibrationExpectedCap,
                           Tuning.feedTapCalibrationTapsPerUnknownType * max(0, expectedUnknownTypes)
                              * max(Tuning.feedTapCalibrationMinWatched, min(1, watchedFraction)))
        let gap = expected - Double(max(0, observedTaps))
        let step = max(-Tuning.feedTapCalibrationMaxStep, min(Tuning.feedTapCalibrationMaxStep, Tuning.feedTapCalibrationGain * gap))
        return abs(step) < 1e-9 ? 0 : step
    }
}
