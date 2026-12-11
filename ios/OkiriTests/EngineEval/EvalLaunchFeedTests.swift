//
//  EvalLaunchFeedTests.swift
//  OkiriTests
//
//  Engine v3 study (docs/engine-v3-design.md): the LAUNCH goldens, measured on the REAL
//  `FeedModel`. The audit's feed suite (EvalFeedTasteTests) asks whether a week of feed matches
//  the viewer's taste. A launch with no users asks other things, which nothing measured:
//
//   • cold start: how good are the first 20 content cards, with nothing known (V-cold-*);
//   • how fast the feed answers a signal inside one session (V-react-8);
//   • whether exploration finds things the viewer likes (V-explore-*);
//   • whether personalising costs variety (V-div-*);
//   • what the learner gains per 15 minutes (V-gain-15, V-i+1-minutes).
//
//  The same FE-1 viewers and catalogue as the audit, three seeds each. Nothing here is asserted
//  yet: every golden is a known issue (ENG-V3) until the launch upgrades land, so the main
//  harness stays green and the scorecard shows the measured value. The Python lab
//  (ios/tools/engine-eval/v3/feedlab.py) computes the same goldens on its port of the engine.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
@Suite("EngineEval · launch feed (Engine v3)", .serialized)
struct EvalLaunchFeedTests {
    static let area = "launch"
    static let days = 6
    static let cards = 30
    static let seeds: [UInt64] = [3, 11, 29]
    static let archetypes: [SimArchetype] = [.beginnerSport, .a2MusicFood, .b1NewsJunkie, .b2Eclectic, .pickySingle, .impatientSkipper]

    struct Row {
        var cold = Double.nan
        var coldSkip = Double.nan
        var react = Double.nan
        var reactEvents = 0
        var exploreCards = 0
        var exploreHit = Double.nan
        var exploreLike = Double.nan
        var exploreBase = Double.nan
        var divDomains = Double.nan
        var divCreator = Double.nan
        var spacing = 0
        var gain15 = Double.nan
        var comfortMinutes = Double.nan
        var completion = Double.nan
        var contentCards = 0
        /// Brier score of the engine's P(complete) on the viewer's first 100 content cards: as
        /// predicted when each card was chosen, and with the per-learner calibration term taken out.
        var brier = Double.nan
        var brierRaw = Double.nan
        /// The calibration term (logit) at the viewer's last content card.
        var calibration = Double.nan
    }

    /// The viewer's true chance of finishing an item (`SyntheticViewer.react`'s completion logit).
    static func completion(_ viewer: SyntheticViewer, _ item: SimItem) -> Double {
        let f = viewer.fitOf(item)
        let z = SimBehaviour.completionBase + SimBehaviour.tasteWeight * viewer.taste(item)
            + SimBehaviour.fitWeight * (2 * f - 1) + SimBehaviour.qualityWeight * item.quality
            - (item.kind == .clip ? SimBehaviour.clipPenalty : 0) + viewer.spec.skipBias
        return 1 / (1 + exp(-z))
    }

    static func evaluate(_ archetype: SimArchetype, seed: UInt64) async -> Row {
        let catalogue = SimWorld.french
        // The oracle is taken on a fresh copy of the viewer, before the run teaches it words.
        let fresh = SyntheticViewer(archetype: archetype, catalogue: catalogue, seed: seed)
        let order = fresh.spec.level?.order ?? 0
        let low = max(0, order - SimCandidateSource.v2BandBelow), high = order + SimCandidateSource.v2BandAbove
        let eligible = catalogue.items.filter { $0.publishDay <= 0.75 && ($0.kind == .news || ($0.band.order >= low && $0.band.order <= high)) }
        let truths = eligible.map { completion(fresh, $0) }.sorted(by: >)
        let oracle = EvalStats.mean(Array(truths.prefix(20)))
        let random = EvalStats.mean(truths)
        let likedBase = EvalStats.share(eligible) { fresh.taste($0) >= 0.3 }
        var startTruth: [String: Double] = [:]
        for item in eligible { startTruth[item.feedId] = completion(fresh, item) }

        let config = SimRunConfig(language: .french, mode: .v2Quotas, days: days, cardsPerSession: cards, seed: seed)
        let sim = FeedSimulation(archetype: archetype, catalogue: catalogue, config: config)
        // Engine v3: what the engine predicted for each card when it chose it (`FeedSlotDecision`).
        var predicted: [String: (p: Double, raw: Double, term: Double)] = [:]
        sim.inspectBeforeDisplay = { model, item, _ in
            guard item.kind.isContent, let decision = model.slotDecisions[item.id] else { return }
            let p = decision.value.predictions.complete
            predicted[item.id] = (p, FeedScorer.sigmoid(FeedScorer.logit(p) - decision.calibration), decision.calibration)
        }
        await sim.run()
        let viewer = sim.viewer
        var row = Row()
        let content = sim.sessions.flatMap { $0.cards }.filter { $0.isContent && $0.node != nil && $0.reaction != nil }
        row.contentCards = content.count
        guard !content.isEmpty else { return row }

        // Cold start: the first 20 content cards of day 0.
        let first = Array(content.filter { $0.day == 0 }.prefix(20))
        let firstTruth = first.compactMap { card in startTruth[card.feedId] ?? sim.source.truthItem(for: card.feedId).map { completion(fresh, $0) } }
        if !firstTruth.isEmpty, oracle > random {
            row.cold = (EvalStats.mean(firstTruth) - random) / (oracle - random)
        }
        row.coldSkip = EvalStats.share(first) { $0.reaction?.fastSkip == true }

        // Reaction inside a session: after a like or a save, the same domain in the next 8 content cards,
        // over the domain's catalogue share.
        var lifts: [Double] = []
        for session in sim.sessions {
            let cards = session.cards.filter { $0.isContent && $0.node != nil }
            for (i, card) in cards.enumerated() where card.reaction?.liked == true || card.reaction?.saved == true {
                let next = Array(cards[(i + 1)...].prefix(8))
                guard next.count == 8, let domain = card.domain else { continue }
                let catalogueShare = EvalStats.share(catalogue.items) { $0.domain == domain }
                lifts.append(EvalStats.share(next) { $0.domain == domain } / max(1e-9, catalogueShare))
            }
        }
        row.reactEvents = lifts.count
        row.react = EvalStats.mean(lifts)

        // Exploration: the cards the engine itself labelled "exploring", days 1+.
        let explored = content.filter { $0.day >= 1 && $0.why == FeedReason.exploring.line(language: config.language, kind: $0.kind) }
        row.exploreCards = explored.count
        func liked(_ card: SimCardRecord) -> Bool {
            sim.source.truthItem(for: card.feedId).map { viewer.taste($0) >= 0.3 } ?? false
        }
        row.exploreHit = EvalStats.share(explored) { $0.reaction?.completed == true || liked($0) }
        row.exploreLike = EvalStats.share(explored) { liked($0) }
        row.exploreBase = likedBase

        // Variety, days 1+.
        var windows: [Double] = []
        for session in sim.sessions where session.day >= 1 {
            let cards = session.cards.filter { $0.isContent && $0.node != nil }
            guard cards.count >= 12 else { continue }
            for i in 0...(cards.count - 12) {
                windows.append(Double(Set(cards[i..<(i + 12)].compactMap(\.domain)).count))
            }
        }
        row.divDomains = EvalStats.mean(windows)
        var perCreator: [Int: Int] = [:]
        for card in content { if let c = card.creator { perCreator[c, default: 0] += 1 } }
        row.divCreator = Double(perCreator.values.max() ?? 0) / Double(content.count)
        for session in sim.sessions {
            let cards = session.cards.filter { $0.isContent && $0.creator != nil }
            for (i, card) in cards.enumerated() where i > 0 {
                if cards[max(0, i - 3)..<i].contains(where: { $0.creator == card.creator }) { row.spacing += 1 }
            }
        }

        // Learning per time. Feed time is the dwell on content cards; words learned are the viewer's own count.
        let minutes = content.reduce(0.0) { $0 + ($1.reaction?.dwellSeconds ?? 0) } / 60
        if minutes > 0 { row.gain15 = Double(viewer.learnedWords) / minutes * 15 }
        let window = viewer.window
        var good = 0.0, total = 0.0
        for card in content {
            guard let r = card.reaction else { continue }
            total += r.dwellSeconds
            if r.fit >= 0.3 && r.coverage <= window.plateauHigh { good += r.dwellSeconds }
        }
        if total > 0 { row.comfortMinutes = good / total }
        row.completion = EvalStats.share(content.filter { $0.day >= 1 }) { $0.reaction?.completed == true }

        // Calibration: the Brier score of P(complete) over the first 100 content cards.
        let scored = content.prefix(100).compactMap { card -> (p: Double, raw: Double, y: Double)? in
            guard let prediction = predicted[card.feedId], let reaction = card.reaction else { return nil }
            return (prediction.p, prediction.raw, reaction.completed ? 1 : 0)
        }
        if scored.count >= 50 {
            row.brier = EvalStats.mean(scored.map { pow($0.p - $0.y, 2) })
            row.brierRaw = EvalStats.mean(scored.map { pow($0.raw - $0.y, 2) })
        }
        row.calibration = content.last.flatMap { predicted[$0.feedId]?.term } ?? .nan
        return row
    }

    @Test("Launch goldens on the real feed model")
    func launch() async {
        var rows: [Row] = []
        for archetype in Self.archetypes {
            for seed in Self.seeds {
                let r = await Self.evaluate(archetype, seed: seed)
                rows.append(r)
                EvalScorecard.detail(area: Self.area, id: "V-\(archetype.rawValue)-\(seed)",
                                     "content \(r.contentCards); cold \(String(format: "%.2f", r.cold)) skip \(String(format: "%.2f", r.coldSkip)); react ×\(String(format: "%.1f", r.react)) (\(r.reactEvents)); explore \(r.exploreCards) hit \(String(format: "%.2f", r.exploreHit)) liked \(String(format: "%.2f", r.exploreLike)) base \(String(format: "%.2f", r.exploreBase)); domains/12 \(String(format: "%.1f", r.divDomains)); top creator \(String(format: "%.3f", r.divCreator)); spacing \(r.spacing); words/15min \(String(format: "%.2f", r.gain15)); i+1 minutes \(String(format: "%.2f", r.comfortMinutes)); completion \(String(format: "%.2f", r.completion))")
            }
        }
        func mean(_ key: KeyPath<Row, Double>) -> Double { EvalStats.mean(rows.map { $0[keyPath: key] }.filter { !$0.isNaN }) }
        var failed: [String] = []
        if !EvalScorecard.atLeast(Self.area, "V-cold-20", mean(\.cold), 0.25, "first 20 cards: expected completion, share of the way from random to the oracle") { failed.append("cold") }
        if !EvalScorecard.atMost(Self.area, "V-cold-skip", mean(\.coldSkip), 0.35, "first 20 cards: fast skips") { failed.append("cold-skip") }
        if !EvalScorecard.atLeast(Self.area, "V-react-8", mean(\.react), 2.0, "after a like or save: that domain in the next 8 cards, over its catalogue share") { failed.append("react") }
        if !EvalScorecard.atLeast(Self.area, "V-explore-hit", mean(\.exploreHit), 0.5, "exploration cards (days 1+) completed or truly liked") { failed.append("explore-hit") }
        let lift = EvalStats.mean(rows.filter { $0.exploreCards > 0 && !$0.exploreLike.isNaN }.map { $0.exploreLike / max(1e-9, $0.exploreBase) })
        if !EvalScorecard.atLeast(Self.area, "V-explore-lift", lift, 1.5, "exploration cards truly liked, over a random eligible card") { failed.append("explore-lift") }
        if !EvalScorecard.atLeast(Self.area, "V-div-domains", mean(\.divDomains), 4.0, "distinct domains per 12 consecutive content cards, days 1+") { failed.append("domains") }
        if !EvalScorecard.atMost(Self.area, "V-div-creator", rows.map(\.divCreator).filter { !$0.isNaN }.max() ?? 0, 0.10, "largest share of one creator in a viewer's week") { failed.append("creator") }
        if !EvalScorecard.atMost(Self.area, "V-div-spacing", Double(rows.map(\.spacing).reduce(0, +)), 0, "same creator inside 4 content cards") { failed.append("spacing") }
        _ = EvalScorecard.record(area: Self.area, id: "V-gain-15", value: mean(\.gain15), golden: "report", pass: true, "true words learned per 15 minutes of feed time")
        if !EvalScorecard.atLeast(Self.area, "V-i+1-minutes", mean(\.comfortMinutes), 0.75, "share of watch time on cards truly in the comfort or stretch window") { failed.append("i+1") }
        _ = EvalScorecard.record(area: Self.area, id: "V-completion", value: mean(\.completion), golden: "report", pass: true, "content cards watched to the end, days 1+")
        _ = EvalScorecard.record(area: Self.area, id: "V-explore-cards", value: Double(rows.map(\.exploreCards).reduce(0, +)) / Double(max(1, rows.count)), golden: "report", pass: true, "exploration cards per viewer-week (days 1+)")
        evalExpect(failed.isEmpty, known: "ENG-V3", "launch goldens missed: \(failed)")
        // Engine v3, per-learner calibration (asserted): the predictions it corrects are closer to
        // what the viewers did than the same predictions without it.
        evalExpect(Self.recordCalibration(rows, suffix: ""), "calibration goldens missed")
    }

    /// The calibration goldens of one set of viewer-runs. `V-calibration` is the lab's golden
    /// (Brier score of P(complete), first 100 cards) and is recorded against the lab's bar;
    /// what is ASSERTED is what the per-learner term must do: take something off that score
    /// (`V-calibration-gain`) and hurt no viewer (`V-calibration-worst`). Returns those two.
    @discardableResult
    static func recordCalibration(_ rows: [Row], suffix: String) -> Bool {
        let scored = rows.filter { !$0.brier.isNaN && !$0.brierRaw.isNaN }
        let brier = EvalStats.mean(scored.map(\.brier)), raw = EvalStats.mean(scored.map(\.brierRaw))
        let worst = scored.map { $0.brierRaw - $0.brier }.min() ?? .nan
        _ = EvalScorecard.record(area: area, id: "V-calibration-raw" + suffix, value: raw, golden: "report", pass: true,
                                 "Brier score of P(complete) without the per-learner term, first 100 cards")
        _ = EvalScorecard.atMost(area, "V-calibration" + suffix, brier, 0.22, "Brier score of P(complete), first 100 cards")
        var ok = EvalScorecard.atLeast(area, "V-calibration-gain" + suffix, raw - brier, 0.005,
                                       "what the per-learner calibration takes off the Brier score")
        ok = EvalScorecard.atLeast(area, "V-calibration-worst" + suffix, worst, -0.01,
                                   "the same for the viewer-run it helps least (it must not hurt anyone)") && ok
        return ok
    }

    /// The audit's feed goldens read one seed per viewer, and one viewer's week swings a mean of
    /// six a long way (a top-3 lift of ×0.0 to ×6.1 in one run). The same measures over three
    /// seeds, reported only, so that a change between two engine states can be told from noise.
    @Test("The audit's feed goldens over three seeds (reported)")
    func auditGoldensOverSeeds() async {
        var rows: [EvalFeedTasteTests.Row] = []
        for archetype in Self.archetypes {
            for seed in Self.seeds { rows.append(await EvalFeedTasteTests.evaluate(archetype, seed: seed)) }
        }
        let lifts = rows.map(\.topLift).filter { !$0.isNaN }
        _ = EvalScorecard.record(area: Self.area, id: "F3-taste-lift", value: EvalStats.mean(lifts), golden: "report (>= 2)", pass: true,
                                 "three seeds: mean lift of true top-3 nodes, days 3+, over catalogue share")
        _ = EvalScorecard.record(area: Self.area, id: "F3-taste-rising", value: EvalStats.share(rows) { $0.topShareLate > $0.topShareDay0 },
                                 golden: "report (>= 1)", pass: true, "three seeds: share of viewer-runs whose top-3 share rose from day 0 to days 3+")
        let disliked = rows.filter { !$0.dislikedShareLate.isNaN }
        _ = EvalScorecard.record(area: Self.area, id: "F3-dislike-ratio",
                                 value: EvalStats.mean(disliked.map { $0.dislikedShareLate / max(1e-9, $0.dislikedCatalogue) }),
                                 golden: "report (<= 0.34)", pass: true, "three seeds: disliked-domain share days 2+ over its catalogue share")
        _ = EvalScorecard.record(area: Self.area, id: "F3-hidden-interest", value: EvalStats.share(rows) { $0.hiddenLift > 1 },
                                 golden: "report (>= 0.5)", pass: true, "three seeds: share of viewer-runs whose hidden interest is shown above its catalogue share")
        _ = EvalScorecard.record(area: Self.area, id: "F3-incomprehensible", value: rows.map(\.incomprehensible).filter { !$0.isNaN }.max() ?? 0,
                                 golden: "report (<= 0.05)", pass: true, "three seeds: worst share of content truly incomprehensible")
        let sd = lifts.count > 1 ? (lifts.map { pow($0 - EvalStats.mean(lifts), 2) }.reduce(0, +) / Double(lifts.count - 1)).squareRoot() : .nan
        EvalScorecard.detail(area: Self.area, id: "F3-noise", "top-3 lift over \(lifts.count) viewer-runs: mean \(String(format: "%.2f", EvalStats.mean(lifts))), sd \(String(format: "%.2f", sd)), standard error of a six-viewer mean \(String(format: "%.2f", sd / 6.0.squareRoot()))")
    }

    // MARK: no population statistics

    /// The launch has zero users, so the server knows nothing about quality (`.none`), or only a
    /// content-derived guess that also travels as a per-item prior (`.proxy`). Same viewers, same
    /// measures as the two tests above, reported only; the mode is a process-wide switch (see
    /// `SimCandidateSource.qualityKnowledge`), so this suite is serialized and always reset.
    @Test("Launch goldens with no population statistics, and with content-derived priors")
    func launchWithoutPopulationStatistics() async {
        defer { SimCandidateSource.qualityKnowledge = .truth }
        let modes: [(SimCandidateSource.QualityKnowledge, String)] = [(.none, "-nopop"), (.proxy(correlation: 0.45), "-prior")]
        for (mode, suffix) in modes {
            SimCandidateSource.qualityKnowledge = mode
            var rows: [Row] = []
            var audit: [EvalFeedTasteTests.Row] = []
            for archetype in Self.archetypes {
                for seed in Self.seeds {
                    let r = await Self.evaluate(archetype, seed: seed)
                    rows.append(r)
                    EvalScorecard.detail(area: Self.area, id: "V-\(archetype.rawValue)-\(seed)\(suffix)", Self.describe(r))
                    audit.append(await EvalFeedTasteTests.evaluate(archetype, seed: seed))
                }
            }
            Self.recordLaunch(rows, suffix: suffix)
            Self.recordCalibration(rows, suffix: suffix)
            Self.recordAudit(audit, suffix: suffix)
        }
        SimCandidateSource.qualityKnowledge = .truth
    }

    static func describe(_ r: Row) -> String {
        "content \(r.contentCards); cold \(String(format: "%.2f", r.cold)) skip \(String(format: "%.2f", r.coldSkip)); react ×\(String(format: "%.1f", r.react)) (\(r.reactEvents)); explore \(r.exploreCards) hit \(String(format: "%.2f", r.exploreHit)) liked \(String(format: "%.2f", r.exploreLike)) base \(String(format: "%.2f", r.exploreBase)); domains/12 \(String(format: "%.1f", r.divDomains)); top creator \(String(format: "%.3f", r.divCreator)); spacing \(r.spacing); words/15min \(String(format: "%.2f", r.gain15)); i+1 minutes \(String(format: "%.2f", r.comfortMinutes)); completion \(String(format: "%.2f", r.completion))"
    }

    static func recordLaunch(_ rows: [Row], suffix: String) {
        func mean(_ key: KeyPath<Row, Double>) -> Double { EvalStats.mean(rows.map { $0[keyPath: key] }.filter { !$0.isNaN }) }
        func report(_ id: String, _ value: Double, _ what: String) {
            _ = EvalScorecard.record(area: area, id: id + suffix, value: value, golden: "report", pass: true, what)
        }
        report("V-cold-20", mean(\.cold), "first 20 cards: expected completion, share of the way from random to the oracle")
        report("V-cold-skip", mean(\.coldSkip), "first 20 cards: fast skips")
        report("V-react-8", mean(\.react), "after a like or save: that domain in the next 8 cards, over its catalogue share")
        report("V-explore-hit", mean(\.exploreHit), "exploration cards (days 1+) completed or truly liked")
        report("V-explore-lift", EvalStats.mean(rows.filter { $0.exploreCards > 0 && !$0.exploreLike.isNaN }.map { $0.exploreLike / max(1e-9, $0.exploreBase) }),
               "exploration cards truly liked, over a random eligible card")
        report("V-div-domains", mean(\.divDomains), "distinct domains per 12 consecutive content cards, days 1+")
        report("V-div-creator", rows.map(\.divCreator).filter { !$0.isNaN }.max() ?? 0, "largest share of one creator in a viewer's week")
        report("V-div-spacing", Double(rows.map(\.spacing).reduce(0, +)), "same creator inside 4 content cards")
        report("V-gain-15", mean(\.gain15), "true words learned per 15 minutes of feed time")
        report("V-i+1-minutes", mean(\.comfortMinutes), "share of watch time on cards truly in the comfort or stretch window")
        report("V-completion", mean(\.completion), "content cards watched to the end, days 1+")
    }

    static func recordAudit(_ rows: [EvalFeedTasteTests.Row], suffix: String) {
        func report(_ id: String, _ value: Double, _ what: String) {
            _ = EvalScorecard.record(area: area, id: id + suffix, value: value, golden: "report", pass: true, what)
        }
        report("F3-taste-lift", EvalStats.mean(rows.map(\.topLift).filter { !$0.isNaN }), "three seeds: mean lift of true top-3 nodes, days 3+, over catalogue share")
        report("F3-taste-rising", EvalStats.share(rows) { $0.topShareLate > $0.topShareDay0 }, "three seeds: share of viewer-runs whose top-3 share rose from day 0 to days 3+")
        let disliked = rows.filter { !$0.dislikedShareLate.isNaN }
        report("F3-dislike-ratio", EvalStats.mean(disliked.map { $0.dislikedShareLate / max(1e-9, $0.dislikedCatalogue) }), "three seeds: disliked-domain share days 2+ over its catalogue share")
        report("F3-hidden-interest", EvalStats.share(rows) { $0.hiddenLift > 1 }, "three seeds: share of viewer-runs whose hidden interest is shown above its catalogue share")
        report("F3-incomprehensible", rows.map(\.incomprehensible).filter { !$0.isNaN }.max() ?? 0, "three seeds: worst share of content truly incomprehensible")
    }
}
