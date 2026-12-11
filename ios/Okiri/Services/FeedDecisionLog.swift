//
//  FeedDecisionLog.swift
//  Okiri
//
//  Engine v3, decision logging, device half (docs/engine-v3-design.md §6; the server
//  half is `events` with `_shared/feed_decision.ts`, `feed_serve_log` and migration 0071).
//
//  A learned ranker, a tuned weight, a calibrated prior and an honest experiment all
//  need one thing for every card shown: what the engine knew, what it chose among,
//  how likely that choice was, and what happened. The first three were not recorded
//  (gap G5), and events cannot be back-filled.
//
//  `FeedSlotDecision` is made by the ranker when it places a content card
//  (`FeedRanker.compose`) and kept by `FeedModel` until the card is seen and left.
//  Two things read it: the per-learner calibration, which checks the P(complete) the
//  scorer gave the card against what the learner then did (`FeedCalibration`), and
//  `FeedDecisionLog.record`, which turns it into the `feed_decision` event sent with
//  the card's impression. Later events about the card carry the same `decisionId`
//  (`FeedDecisionLog.stamped`).
//
//  What the record holds, and what it never holds (design §6.1):
//   • what the engine BELIEVED: the value and its terms, the predictions, coverage as
//     an estimate, coarse learner state, the slot's probability and alternatives;
//   • the item's Okiri-derived features, because item rows are deleted after 30 days:
//     level, window length, age, topic nodes, the lexical profile as eight band shares;
//   • never the learner's raw knowledge and nothing copied from a video provider: no
//     known word, lemma id, search text, transcript or title has a key here, and the
//     creator travels as a one-way hash of its key, not as a name.
//
//  Okiri Kids sends none of this. The Kids app has no telemetry at all; on top of
//  that, the recorder drops these events for any build that names itself Kids
//  (`TelemetryCatalog.isAllowed(_:appVersion:platform:)`), as the server refuses them.
//
//  Pure and view-free.
//

import Foundation

// MARK: - What the composer knew

/// What the composer knew when it filled one content slot.
nonisolated struct FeedSlotDecision: Sendable {
    /// The kind of slot the card filled (events_v2.json `slotType`, content slots).
    nonisolated enum Slot: String, Hashable, Sendable {
        case content, explore, follow, script
    }

    /// A candidate the slot's draw could have taken instead.
    nonisolated struct Alternative: Hashable, Sendable {
        var itemId: String
        /// Its value on the slot.
        var value: Double
        /// The probability the draw gave it.
        var propensity: Double
    }

    /// The chosen card's value as it was scored for this compose: the total, its named
    /// terms, the six predictions, the comprehension estimate and the taste read.
    var value: FeedValue
    /// The per-learner calibration term that was inside `value.predictions.complete`
    /// (`FeedCalibration.logit`), so the uncalibrated prediction can be recovered.
    var calibration: Double = 0
    var slot: Slot = .content
    /// The probability this card was chosen for its slot (1 when the slot had no draw).
    var propensity: Double = 1
    /// Candidates that could have filled the slot under the rules it was filled with.
    var candidates: Int = 1
    /// The best candidates not chosen, with the probability the draw gave each.
    var alternatives: [Alternative] = []
    /// The share of cards that might be "hard" this compose (the 85 % rule's budget).
    var loadBudget: Double? = nil
    /// The flow controller was easing off when the slot was filled.
    var easing = false

    /// The level-1 node id of a composer domain key ("d:<id>"), nil for a topic key.
    static func domainId(_ key: String) -> Int? {
        key.hasPrefix("d:") ? Int(key.dropFirst(2)) : nil
    }
}

// MARK: - The record

nonisolated enum FeedDecisionLog {
    /// What produced the decision (design §6.1 rule 5: versions on everything).
    nonisolated struct Policy: Hashable, Sendable {
        /// The app build.
        var build: String?
        var rankerConfigVersion: Int
        /// The experiment arm ("control" until arms exist).
        var arm: String = Tuning.decisionLogDefaultArm
    }

    /// Coarse learner state at the decision. Numbers are bucketed where exact values add nothing.
    nonisolated struct Learner: Hashable, Sendable {
        var band: CEFRLevel
        /// The difficulty tolerance τ.
        var tolerance: Double
        /// The session's success rate so far (nil before it has one).
        var flowSuccess: Double?
        /// Decayed content impressions behind the taste.
        var tasteImpressions: Double
    }

    /// The events that exist only for the decision log.
    static let events: Set<TelemetryEventName> = [.feedDecision, .levelBelief]

    /// Whether a build may send the decision log at all: never one that names itself
    /// Kids (the server's own marker, `ENGINE_V3_CONFIG.logging.kidsMarker`).
    static func isAllowed(appVersion: String?, platform: String?) -> Bool {
        let marker = Tuning.decisionLogKidsMarker.lowercased()
        return ![appVersion, platform].contains { $0?.lowercased().contains(marker) == true }
    }

    /// Whether a decision lists its alternatives: a fixed share of decisions
    /// (`Tuning.decisionLogAlternativesShare`), decided by the decision's own id so a
    /// retry of the same decision answers the same.
    static func sendsAlternatives(decisionId: String) -> Bool {
        let share = min(1, max(0, Tuning.decisionLogAlternativesShare))
        guard share > 0 else { return false }
        var hash: UInt64 = 0xcbf29ce484222325
        for byte in decisionId.utf8 { hash = (hash ^ UInt64(byte)) &* 0x100000001b3 }
        return Double(hash % 10_000) < share * 10_000
    }

    /// A value rounded to `places` decimals (the wire carries no false precision).
    static func rounded(_ x: Double, places: Int = 4) -> Double {
        guard x.isFinite else { return 0 }
        let scale = pow(10, Double(places))
        return (x * scale).rounded() / scale
    }

    static func unit(_ x: Double) -> Double { rounded(min(1, max(0, x.isFinite ? x : 0))) }

    /// The creator as a one-way hash of its key: the same creator gives the same token,
    /// and the token names nobody.
    static func creatorToken(_ creatorKey: String) -> String? {
        creatorKey.isEmpty ? nil : "c" + TelemetryCatalog.fnv1a(creatorKey)
    }

    /// The item's lexical profile as shares of its tokens per frequency band (1…8).
    static func bandShares(_ lex: FeedLexProfile?) -> [Double]? {
        guard let lex, lex.isWellFormed, lex.tokenCount > 0 else { return nil }
        var counts = [Double](repeating: 0, count: FeedContract.lexBands.count)
        for (band, count) in zip(lex.bands, lex.counts) where FeedContract.lexBands.contains(band) {
            counts[band - FeedContract.lexBands.lowerBound] += Double(count)
        }
        let total = counts.reduce(0, +)
        guard total > 0 else { return nil }
        // Rounded down, so the shares never sum above 1.
        return counts.map { (($0 / total) * 10_000).rounded(.down) / 10_000 }
    }

    /// The `item` map: the Okiri-derived features that must outlive the item row.
    static func itemFeatures(_ item: FeedItem, lex: FeedLexProfile?, now: Date) -> [String: TelemetryScalar] {
        var out: [String: TelemetryScalar] = ["kind": .string(item.kind.rawValue), "levelIsEstimate": .bool(item.levelIsEstimate)]
        if let level = item.level { out["level"] = .string(level.rawValue) }
        if let window = item.playWindow, window.duration > 0 { out["windowSec"] = .int(Int(window.duration.rounded())) }
        if let published = item.publishedAt {
            out["ageDays"] = .int(max(0, Int((now.timeIntervalSince(published) / 86_400).rounded(.down))))
        }
        if let creator = creatorToken(item.source.creatorKey) { out["creatorKey"] = .string(creator) }
        if let origin = item.origin, origin.candidateSource != nil {
            out["source"] = .string(origin.source)
            if origin.score.isFinite { out["sourceScore"] = .double(rounded(origin.score)) }
            if origin.propensity.isFinite { out["sourcePropensity"] = .double(unit(origin.propensity)) }
        }
        let usable = lex?.isWellFormed == true
        out["hasLex"] = .bool(usable)
        if usable, let lex {
            out["tokens"] = .int(lex.tokenCount)
            if let wps = lex.wps, wps.isFinite, wps >= 0 { out["wps"] = .double(rounded(wps, places: 2)) }
        }
        return out
    }

    /// The `feed_decision` of one content card's impression (design §6.2, in the flat
    /// shape of the event grammar: the nested groups are maps, the alternatives three
    /// parallel lists, topics and band shares lists beside the `item` map).
    static func record(decisionId: String, item: FeedItem, position: Int, sessionCardIndex: Int, requestId: String?,
                       decision: FeedSlotDecision, topics: [(node: Int, weight: Double)], lex: FeedLexProfile?,
                       policy: Policy, learner: Learner, now: Date) -> TelemetryRecord {
        var p = base(decisionId: decisionId, item: item, position: position, sessionCardIndex: sessionCardIndex,
                     requestId: requestId, slot: decision.slot.rawValue, propensity: decision.propensity,
                     candidates: decision.candidates, policy: policy)
        // The alternatives, on a sample of decisions. Their probabilities and the chosen
        // card's never sum above 1: they are shares of one draw.
        if sendsAlternatives(decisionId: decisionId) {
            let room = max(0, 1 - min(1, decision.propensity))
            var listed: [FeedSlotDecision.Alternative] = []
            var used = 0.0
            for alternative in decision.alternatives.prefix(max(0, Tuning.decisionLogMaxAlternatives))
            where alternative.itemId != item.id && alternative.propensity.isFinite && alternative.propensity >= 0 {
                let share = (alternative.propensity * 10_000).rounded(.down) / 10_000
                guard used + share <= room + 1e-9 else { continue }
                used += share
                listed.append(FeedSlotDecision.Alternative(itemId: alternative.itemId, value: alternative.value, propensity: share))
            }
            p["alternativesSampled"] = .bool(true)
            if !listed.isEmpty {
                p["altItemIds"] = .strings(listed.map { TelemetryCatalog.wireId($0.itemId) })
                p["altValues"] = .doubles(listed.map { rounded($0.value) })
                p["altPropensities"] = .doubles(listed.map { $0.propensity })
            }
        }
        // The feature snapshot.
        p["item"] = .scalars(itemFeatures(item, lex: lex, now: now))
        let nodes = topics.filter { $0.weight.isFinite && $0.weight > 0 }.sorted { $0.weight != $1.weight ? $0.weight > $1.weight : $0.node < $1.node }
            .prefix(Tuning.decisionLogMaxTopics)
        if !nodes.isEmpty {
            p["topicNodes"] = .ints(nodes.map { $0.node })
            p["topicWeights"] = .doubles(nodes.map { unit($0.weight) })
        }
        if let shares = bandShares(lex) { p["bandShares"] = .doubles(shares) }
        // The value, its terms and the predictions.
        let value = decision.value
        p["value"] = .double(rounded(value.total))
        p["terms"] = .numbers([
            "engagement": rounded(value.term(.engagement)), "taste": rounded(value.term(.taste)),
            "learning": rounded(value.term(.learning)), "freshness": rounded(value.term(.freshness)),
            "load": rounded(value.term(.load)), "exploration": rounded(value.term(.exploration)),
        ])
        let predictions = value.predictions
        p["pred"] = .numbers([
            "complete": unit(predictions.complete), "like": unit(predictions.like), "save": unit(predictions.save),
            "share": unit(predictions.share), "fastSkip": unit(predictions.fastSkip),
            "notInterested": unit(predictions.notInterested), "hard": unit(predictions.hard),
        ])
        // Taste as scalars only, never the taste table.
        let taste = value.taste
        p["taste"] = .scalars([
            "combined": .double(rounded(taste.combined)), "longTerm": .double(rounded(taste.longTerm)),
            "session": .double(rounded(taste.session)), "creator": .double(rounded(taste.creator)),
            "format": .double(rounded(taste.format)), "evidence": .int(Int(max(0, taste.evidence).rounded())),
            "nearBlocked": .bool(taste.nearBlocked),
        ])
        // Comprehension as the engine estimated it, never the words behind it.
        let comprehension = value.comprehension
        var read: [String: TelemetryScalar] = ["fit": .double(unit(comprehension.fit)),
                                               "newWords": .double(unit(comprehension.newWords))]
        if let coverage = comprehension.coverage { read["coverage"] = .double(unit(coverage)) }
        read["class"] = .string(comprehension.coverageClass?.rawValue ?? "unknown")
        if let zone = comprehension.zone { read["zone"] = .string(zone.rawValue) }
        if let unknown = value.unknownTypes, unknown.isFinite { read["unknownTypes"] = .double(rounded(max(0, unknown), places: 1)) }
        p["comprehension"] = .scalars(read)
        p["learner"] = .scalars(learnerState(learner, decision: decision))
        if let reason = TelemetryCatalog.token(value.reason.token) { p["reason"] = .string(reason) }
        return TelemetryRecord(name: .feedDecision, properties: p)
    }

    /// The `feed_decision` of a learning card: the planner's pick, with no draw. It says
    /// which slot the card filled and under which policy; a content slot's features,
    /// value and predictions do not apply. (A card that fills no slot, such as Today or
    /// a progress card, has no decision.)
    static func plainRecord(decisionId: String, item: FeedItem, position: Int, sessionCardIndex: Int,
                            requestId: String?, policy: Policy, learner: Learner) -> TelemetryRecord {
        var p = base(decisionId: decisionId, item: item, position: position, sessionCardIndex: sessionCardIndex,
                     requestId: requestId, slot: TelemetrySlot.learning.rawValue, propensity: 1, candidates: 1, policy: policy)
        p["learner"] = .scalars(learnerState(learner, decision: nil))
        return TelemetryRecord(name: .feedDecision, properties: p)
    }

    private static func base(decisionId: String, item: FeedItem, position: Int, sessionCardIndex: Int, requestId: String?,
                             slot: String, propensity: Double, candidates: Int, policy: Policy) -> TelemetryProperties {
        var map: [String: TelemetryScalar] = [
            "rankerConfigVersion": .int(policy.rankerConfigVersion), "arm": .string(policy.arm),
            "embedModel": .string(Tuning.decisionLogEmbedModel), "taggerVersion": .int(Tuning.decisionLogTaggerVersion),
        ]
        if let build = policy.build { map["build"] = .string(build) }
        var p: TelemetryProperties = [
            "decisionId": .string(decisionId),
            "itemId": .string(TelemetryCatalog.wireId(item.id)),
            "kind": .string(item.kind.rawValue),
            "position": .int(max(0, position)),
            "sessionCardIndex": .int(max(0, sessionCardIndex)),
            "slotType": .string(slot),
            // 0 < p ≤ 1 on the wire: a probability too small to print is still not zero.
            "propensity": .double(min(1, max(0.0001, rounded(propensity.isFinite ? propensity : 1)))),
            "candidates": .int(max(1, candidates)),
            "policy": .scalars(map),
        ]
        if let requestId { p["requestId"] = .string(requestId) }
        return p
    }

    private static func learnerState(_ learner: Learner, decision: FeedSlotDecision?) -> [String: TelemetryScalar] {
        var out: [String: TelemetryScalar] = [
            "band": .string(learner.band.rawValue),
            "tolerance": .double(rounded(learner.tolerance, places: 2)),
            "tasteImpressions": .int(Int(max(0, learner.tasteImpressions).rounded())),
        ]
        if let flow = learner.flowSuccess, flow.isFinite { out["flowSuccess"] = .double(rounded(min(1, max(0, flow)), places: 2)) }
        if let decision {
            if let budget = decision.loadBudget, budget.isFinite { out["loadBudget"] = .double(rounded(budget, places: 2)) }
            out["easing"] = .bool(decision.easing)
        }
        return out
    }

    /// An event about a card with its decision's id added, when the card has one
    /// (`feed_card_view`, the exit, actions, word taps, difficulty, the subtitle switch,
    /// a learning card's answer): outcomes join the decision on it. `decisionIds` is
    /// keyed by the card's wire id (`TelemetryCatalog.wireId`).
    static func stamped(_ record: TelemetryRecord, decisionIds: [String: String]) -> TelemetryRecord {
        guard TelemetryCatalog.properties[record.name]?.contains("decisionId") == true,
              record.properties["decisionId"] == nil else { return record }
        let key = record.properties["itemId"] ?? record.properties["cardId"]
        guard case .string(let wireId)? = key, let decisionId = decisionIds[wireId] else { return record }
        var out = record
        out.properties["decisionId"] = .string(decisionId)
        return out
    }

    // MARK: The level belief

    /// `level_belief`: the belief over levels after a day's cold answers, the level
    /// read and the level-check items asked that day (design §6.2; at most one a day).
    static func levelBelief(_ belief: LevelBelief, probesAsked: Int, now: Date) -> TelemetryRecord {
        let distribution = belief.distribution(now: now)
        var map: [String: Double] = [:]
        // Rounded so that the values still sum to 1: the last band takes what is left.
        var left = 1.0
        for (index, level) in CEFRLevel.allCases.enumerated() {
            let share = index == CEFRLevel.allCases.count - 1 ? max(0, left) : min(left, rounded(distribution[index]))
            map[level.rawValue] = rounded(share)
            left -= share
        }
        return TelemetryRecord(name: .levelBelief, properties: [
            "belief": .numbers(map),
            "levelRead": .string(belief.read.rawValue),
            "probesAsked": .int(min(100, max(0, probesAsked))),
        ])
    }
}

// MARK: - The reason as a token

nonisolated extension FeedReason {
    /// The "why you're seeing this" reason as a wire token (no topic or level text).
    var token: String {
        switch self {
        case .topic: return "topic"
        case .atLevel: return "at_level"
        case .stretch: return "stretch"
        case .fresh: return "fresh"
        case .trending: return "trending"
        case .news: return "news"
        case .exploring: return "exploring"
        case .savedWord: return "saved_word"
        case .metWord: return "met_word"
        case .speaking: return "speaking"
        case .today: return "today"
        case .microLesson: return "micro_lesson"
        case .progress: return "progress"
        case .proving: return "proving"
        case .scene: return "scene"
        case .refresher: return "refresher"
        case .adjacent: return "adjacent"
        case .easyWin: return "easy_win"
        case .wordsYoureLearning: return "words_learning"
        case .coreWords: return "core_words"
        case .trendingAtLevel: return "trending_at_level"
        case .newsPreference: return "news_preference"
        case .familiarWithSubtitles: return "familiar_subtitles"
        }
    }
}
