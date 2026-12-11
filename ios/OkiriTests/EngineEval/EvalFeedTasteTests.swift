//
//  EvalFeedTasteTests.swift
//  OkiriTests
//
//  Engine accuracy harness: WHAT THE FEED SURFACES. The FE-1 synthetic viewers
//  (known true taste over the topic tree, known dislikes, a hidden interest and a
//  known vocabulary) scroll the REAL `FeedModel` for a week on the v2 quota path.
//  Every card shown is scored against the viewer's truth. This complements the
//  FE gates (which assert component recall and shares) with end-to-end accuracy
//  measures read from what the learner actually saw:
//
//   • taste lift: share of content in the viewer's true top-3 nodes, days 3+,
//     over that share in the catalogue (≥ 2×), and rising from day 0;
//   • dislike suppression: content from a disliked domain on days 2+ at most
//     a third of its catalogue share, and ≤ 3 % absolute;
//   • "not interested" honoured: after the tap, the same node appears in ≤ 5 %
//     of that viewer's later content cards and the same creator never again
//     within the session;
//   • no repeats: a content item is shown at most once in the week unless the
//     viewer liked or saved it;
//   • comprehensibility: ≤ 5 % of content cards are truly incomprehensible to
//     the viewer (ground-truth fit < 0.3);
//   • hidden interest: the hidden node's share on days 3+ above its catalogue share.
//
//  THREE SEEDS per viewer (engine v3 backlog item 6, adopted 11 December 2026). One
//  viewer's week moves a mean of six a long way: over 18 viewer-runs one week's
//  top-3 lift has a standard deviation of about 2, so the one-seed goldens could not
//  tell a real change from noise (design §4.1). Every golden below is read over
//  eighteen viewer-runs; the bars are the audit's.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
@Suite("EngineEval · feed surfacing")
struct EvalFeedTasteTests {
    static let area = "feed"
    static let days = 6
    static let cards = 30
    static let archetypes: [SimArchetype] = [.beginnerSport, .a2MusicFood, .b1NewsJunkie, .b2Eclectic, .pickySingle, .impatientSkipper]
    /// The seeds every viewer is run with (the launch suite's).
    static let seeds: [UInt64] = [3, 11, 29]

    struct Row {
        let archetype: SimArchetype
        var seed: UInt64 = 3
        var topLift = Double.nan
        var topShareDay0 = Double.nan
        var topShareLate = Double.nan
        var dislikedShareLate = Double.nan
        var dislikedCatalogue = Double.nan
        var niNodeLeak = Double.nan
        var niCreatorSameSession = 0
        var niTaps = 0
        var repeats = 0
        var incomprehensible = Double.nan
        var hiddenLift = Double.nan
        var contentCards = 0
    }

    static func evaluate(_ archetype: SimArchetype, seed: UInt64 = 3) async -> Row {
        let config = SimRunConfig(language: .french, mode: .v2Quotas, days: days, cardsPerSession: cards, seed: seed)
        let sim = FeedSimulation(archetype: archetype, catalogue: SimWorld.french, config: config)
        await sim.run()
        let viewer = sim.viewer
        let catalogue = SimWorld.french
        var row = Row(archetype: archetype, seed: seed)
        let content = sim.sessions.flatMap { $0.cards }.filter { $0.isContent && $0.node != nil }
        row.contentCards = content.count
        guard !content.isEmpty else { return row }
        let top = Set(viewer.topNodes(3))
        let catalogueTop = EvalStats.share(catalogue.items) { top.contains($0.node) }
        let day0 = content.filter { $0.day == 0 }
        let late = content.filter { $0.day >= 3 }
        row.topShareDay0 = EvalStats.share(day0) { top.contains($0.node!) }
        row.topShareLate = EvalStats.share(late) { top.contains($0.node!) }
        row.topLift = row.topShareLate / max(1e-9, catalogueTop)
        let disliked = Set(viewer.spec.disliked)
        if !disliked.isEmpty {
            row.dislikedCatalogue = EvalStats.share(catalogue.items) { disliked.contains(SimTopicTree.domain(ofNode: $0.node)) }
            row.dislikedShareLate = EvalStats.share(content.filter { $0.day >= 2 }) { disliked.contains($0.domain!) }
        }
        // "Not interested": node and creator after each tap.
        var leaks = 0, after = 0
        for (i, card) in content.enumerated() where card.reaction?.notInterested == true {
            row.niTaps += 1
            let later = content[(i + 1)...]
            after += later.count
            leaks += later.filter { $0.node == card.node }.count
            row.niCreatorSameSession += later.filter { $0.day == card.day && $0.session == card.session && $0.creator == card.creator }.count
        }
        if after > 0 { row.niNodeLeak = Double(leaks) / Double(after) }
        // Repeats.
        var shown: [String: Int] = [:]
        var kept = Set<String>()
        for card in content {
            shown[card.feedId, default: 0] += 1
            if card.reaction?.liked == true || card.reaction?.saved == true { kept.insert(card.feedId) }
        }
        row.repeats = shown.filter { $0.value > 1 && !kept.contains($0.key) }.map { $0.value - 1 }.reduce(0, +)
        // Comprehensibility against the viewer's truth at the end of the run (vocabulary only grows,
        // so this is a lower bound on what was incomprehensible when shown).
        let fits = content.compactMap { sim.source.truthItem(for: $0.feedId) }.map { viewer.fitOf($0) }
        row.incomprehensible = EvalStats.share(fits) { $0 < 0.3 }
        let hidden = viewer.hiddenNode
        let hiddenCatalogue = EvalStats.share(catalogue.items) { $0.node == hidden }
        row.hiddenLift = EvalStats.share(late) { $0.node == hidden } / max(1e-9, hiddenCatalogue)
        return row
    }

    @Test("Feed surfacing scored against the viewer's truth")
    func surfacing() async {
        var rows: [Row] = []
        for archetype in Self.archetypes {
            for seed in Self.seeds { rows.append(await Self.evaluate(archetype, seed: seed)) }
        }
        for r in rows {
            EvalScorecard.detail(area: Self.area, id: "F-\(r.archetype.rawValue)-\(r.seed)",
                                 "content \(r.contentCards); top3 day0 \(String(format: "%.2f", r.topShareDay0)) → days3+ \(String(format: "%.2f", r.topShareLate)) (lift ×\(String(format: "%.1f", r.topLift))); disliked days2+ \(String(format: "%.3f", r.dislikedShareLate)) vs catalogue \(String(format: "%.3f", r.dislikedCatalogue)); NI taps \(r.niTaps) node-leak \(String(format: "%.3f", r.niNodeLeak)) creator-same-session \(r.niCreatorSameSession); repeats \(r.repeats); incomprehensible \(String(format: "%.3f", r.incomprehensible)); hidden lift ×\(String(format: "%.1f", r.hiddenLift))")
        }
        var failed: [String] = []
        let lifts = rows.map(\.topLift).filter { !$0.isNaN }
        let lift = EvalStats.mean(lifts)
        // How far one viewer-week swings, so a change between two engine states can be told from noise.
        let sd = lifts.count > 1 ? (lifts.map { pow($0 - lift, 2) }.reduce(0, +) / Double(lifts.count - 1)).squareRoot() : .nan
        EvalScorecard.detail(area: Self.area, id: "F-noise", "top-3 lift over \(lifts.count) viewer-runs: mean \(String(format: "%.2f", lift)), sd \(String(format: "%.2f", sd)), standard error \(String(format: "%.2f", sd / Double(max(1, lifts.count)).squareRoot()))")
        if !EvalScorecard.atLeast(Self.area, "F-taste-lift", lift, 2.0, "three seeds: mean lift of true top-3 nodes, days 3+, over catalogue share") { failed.append("lift") }
        let rising = EvalStats.share(rows) { $0.topShareLate > $0.topShareDay0 }
        if !EvalScorecard.atLeast(Self.area, "F-taste-rising", rising, 1.0, "three seeds: share of viewer-runs whose top-3 share rose from day 0 to days 3+") { failed.append("rising") }
        let dislikeRows = rows.filter { !$0.dislikedShareLate.isNaN }
        let dislikeRatio = EvalStats.mean(dislikeRows.map { $0.dislikedShareLate / max(1e-9, $0.dislikedCatalogue) })
        if !EvalScorecard.atMost(Self.area, "F-dislike-ratio", dislikeRatio, 0.34, "disliked-domain share days 2+ over its catalogue share") { failed.append("dislike-ratio") }
        let dislikeAbs = dislikeRows.map(\.dislikedShareLate).max() ?? 0
        if !EvalScorecard.atMost(Self.area, "F-dislike-abs", dislikeAbs, 0.03, "worst disliked-domain share of content days 2+") { failed.append("dislike-abs") }
        let niRows = rows.filter { !$0.niNodeLeak.isNaN }
        let niLeak = niRows.map(\.niNodeLeak).max() ?? 0
        EvalScorecard.detail(area: Self.area, id: "F-ni", "viewers who tapped not-interested: \(niRows.count), taps \(rows.map(\.niTaps).reduce(0, +))")
        if !EvalScorecard.atMost(Self.area, "F-not-interested-node", niLeak, 0.05, "worst share of later content from a node the viewer marked not interested") { failed.append("ni-node") }
        let niCreator = Double(rows.map(\.niCreatorSameSession).reduce(0, +))
        if !EvalScorecard.atMost(Self.area, "F-not-interested-creator", niCreator, 0, "same-creator cards later in the session after not interested") { failed.append("ni-creator") }
        let repeats = Double(rows.map(\.repeats).reduce(0, +))
        if !EvalScorecard.atMost(Self.area, "F-repeats", repeats, 0, "content items shown twice in the week (not liked or saved)") { failed.append("repeats") }
        let incomp = rows.map(\.incomprehensible).max() ?? 0
        if !EvalScorecard.atMost(Self.area, "F-incomprehensible", incomp, 0.05, "worst share of content truly incomprehensible to the viewer") { failed.append("incomprehensible") }
        let hidden = EvalStats.share(rows) { $0.hiddenLift > 1 }
        if !EvalScorecard.atLeast(Self.area, "F-hidden-interest", hidden, 0.5, "three seeds: share of viewer-runs whose hidden interest is shown above its catalogue share, days 3+") { failed.append("hidden") }
        evalExpect(failed.isEmpty, known: "ENG-FEED", "feed surfacing goldens missed: \(failed)")
    }
}
