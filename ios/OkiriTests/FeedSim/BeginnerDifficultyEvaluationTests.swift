import Foundation
import Testing
@testable import Okiri

@MainActor
struct BeginnerDifficultyEvaluationTests {
    // Frozen before revealing any learner seeds or scoring a held-out source.
    private nonisolated static let success = 0.75...0.95
    private nonisolated static let flowMargin = 0.05
    private nonisolated static let comfortMargin = 0.02
    private nonisolated static let tasteMeanMargin = 0.05
    private nonisolated static let tasteWorstMargin = 0.10
    private nonisolated static let recallMargin = 0.05
    private nonisolated static let giniMargin = 0.05
    private nonisolated static let tolerance = 1e-9

    @Test func beginnerDifficultyDevelopmentPair() async throws {
        let catalogue = BeginnerInventoryPartition.development(SimWorld.french)
        _ = try await pair(.beginnerSport, seed: 1, catalogue: catalogue, cohort: "development")
    }

    @Test(.enabled(if: FeedContractFixtures.data("beginner-holdout-seeds.txt") != nil),
          arguments: [2_421_349_466, 2_653_264_142] as [UInt64])
    func beginnerPairedPlacementPinsMissedRecordIdentityAndClock(seed: UInt64) {
        // These pairs failed the initial-state check in the frozen matrix. Replay placement only.
        let profile: SimArchetype = seed == 2_421_349_466 ? .b2Eclectic : .b1NewsJunkie
        let catalogue = BeginnerInventoryPartition.holdout(SimWorld.french)
        func setup(pinPlacement: Bool) -> InitialEvidence {
            let sim = FeedSimulation(archetype: profile, catalogue: catalogue,
                                     config: SimRunConfig(mode: .v2Quotas, seed: seed))
            if pinPlacement {
                sim.preparePlacement = { supplied, now in
                    let pinned = Self.pinPlacement(supplied, at: now)
                    for (index, (original, fixed)) in zip(supplied.missedGaps, pinned.missedGaps).enumerated() {
                        let expectedID = UUID(uuidString: original.id) == nil ? original.id : "sim-placement-miss-\(index)"
                        #expect(fixed.id == expectedID && fixed.createdAt == now && fixed.nextReviewAt == now)
                        #expect(original.contentItemId == fixed.contentItemId)
                        #expect(original.fsrs?.stability == fixed.fsrs?.stability && original.fsrs?.difficulty == fixed.fsrs?.difficulty)
                        if let fsrs = fixed.fsrs, fsrs.reps == 0 { #expect(fsrs.dueAt == now) }
                    }
                    return pinned
                }
            }
            sim.setUp()
            return InitialEvidence(store: sim.store, now: sim.dayZero)
        }
        let rawControl = setup(pinPlacement: false)
        let rawCandidate = setup(pinPlacement: false)
        let gaps = Array(zip(rawControl.gaps, rawCandidate.gaps))
        let differences = (
            identity: gaps.count { $0.0.id != $0.1.id },
            created: gaps.count { $0.0.createdAt != $0.1.createdAt },
            due: gaps.count { $0.0.nextReviewAt != $0.1.nextReviewAt },
            schedule: gaps.count { $0.0.fsrs != $0.1.fsrs }
        )
        #expect(rawControl.vocabulary == rawCandidate.vocabulary)
        #expect(rawControl.taste == rawCandidate.taste && rawControl.mastery == rawCandidate.mastery)
        #expect(rawControl.gaps.count == rawCandidate.gaps.count)
        let pinnedControl = setup(pinPlacement: true)
        let pinnedCandidate = setup(pinPlacement: true)
        #expect(pinnedControl == pinnedCandidate)
        #expect(pinnedControl.gaps.count == rawControl.gaps.count)
        print("BEGINNER paired placement seed=\(seed) profile=\(profile.rawValue) rawGaps=\(gaps.count) idDifferences=\(differences.identity) createdDifferences=\(differences.created) dueDifferences=\(differences.due) scheduleDifferences=\(differences.schedule) pinnedEqual=\(pinnedControl == pinnedCandidate)")
    }

    @Test(.enabled(if: FeedContractFixtures.data("beginner-holdout-enable.txt") != nil))
    func beginnerDifficultySealedHoldout() async throws {
        let data = try #require(FeedContractFixtures.data("beginner-holdout-seeds.txt"))
        let seal = "1486b6ea144e90f1e54f7c71afddf7aec526e706bdced81ca95c1e7f4ecfc3dc"
        try #require(FixtureSHA256.hex(data) == seal, "Fresh learner seeds must match the frozen seal")
        let lines = String(decoding: data, as: UTF8.self).split(whereSeparator: \.isNewline)
        let seeds = lines.compactMap { UInt64($0) }
        try #require(lines.count == 3 && seeds.count == 3 && Set(seeds).count == 3)
        try #require(seeds.allSatisfy { $0 > 4 })
        let catalogue = BeginnerInventoryPartition.holdout(SimWorld.french)
        let placed = SimArchetype.allCases.filter { $0.spec.level != nil }
        try #require(placed.count == 9)
        print("BEGINNER_TSV " + Self.receiptHeader)
        var checks: [String: Bool] = [:]
        var seenRecallControl = Recall()
        var seenRecallCandidate = Recall()
        var holdoutRecallControl = Recall()
        var holdoutRecallCandidate = Recall()
        func accumulate(_ pair: Pair, cohort: String, trueBeginner: Bool) {
            for (gate, passed) in pair.checks(trueBeginner: trueBeginner) {
                let key = "\(cohort)-\(gate)"
                checks[key, default: true] = checks[key, default: true] && passed
            }
        }
        for seed in seeds {
            let seen = try await pair(.beginnerSport, seed: seed, catalogue: SimWorld.french, cohort: "seen-source-mix")
            accumulate(seen, cohort: "seen-source-mix", trueBeginner: true)
            seenRecallControl.add(seen.control.recall)
            seenRecallCandidate.add(seen.candidate.recall)
            let held = try await pair(.beginnerSport, seed: seed, catalogue: catalogue, cohort: "held-out-sources")
            accumulate(held, cohort: "held-out-sources", trueBeginner: true)
            holdoutRecallControl.add(held.control.recall)
            holdoutRecallCandidate.add(held.candidate.recall)
            for archetype in placed {
                let run = try await pair(archetype, seed: seed, catalogue: catalogue, cohort: "held-out-sources")
                accumulate(run, cohort: "held-out-sources", trueBeginner: false)
            }
        }
        checks["seen-source-mix-G17b-diagnostic-recall"] = Self.noLower(seenRecallCandidate.accuracy, than: seenRecallControl.accuracy, by: Self.recallMargin)
        checks["held-out-sources-G17b-diagnostic-recall"] = Self.noLower(holdoutRecallCandidate.accuracy, than: holdoutRecallControl.accuracy, by: Self.recallMargin)
        print("BEGINNER seen-source-mix recall control=\(seenRecallControl) candidate=\(seenRecallCandidate)")
        print("BEGINNER held-out-sources recall control=\(holdoutRecallControl) candidate=\(holdoutRecallCandidate)")
        let rejected = checks.filter { !$0.value }.keys.sorted()
        print("BEGINNER holdout gates=\(checks.keys.sorted().map { "\($0)=\(checks[$0] == true ? "PASS" : "FAIL")" }) efficacyDecision=\(rejected.isEmpty ? "eligible-subject-to-G13" : "retain-control")")
        // Efficacy failures are reported so the opt-in replay can finish every pair.
        // The structural assertions below still reject an invalid comparison.
    }

    @Test func beginnerDifficultyCandidateSwipeBudget() async throws {
        let catalogue = BeginnerInventoryPartition.development(SimWorld.french)
        let run = await trajectory(.beginnerSport, seed: 1, catalogue: catalogue, candidate: true, days: 1)
        let swipes = run.sim.sessions.flatMap(\.recomposeMillis).sorted()
        try #require(swipes.count >= 10)
        let median = swipes[swipes.count / 2]
        let p90 = swipes[min(swipes.count - 1, Int(Double(swipes.count) * 0.9))]
        print("BEGINNER G13 release=\(FeedRecomposeBench.isOptimised) swipeMedian=\(median) swipeP90=\(p90) swipes=\(swipes.count) \(run.fixed.detail(days: 1))")
        if FeedRecomposeBench.isOptimised { #expect(median <= Tuning.feedRecomposeBudgetMs) }
    }

    private func pair(_ learner: SimArchetype, seed: UInt64, catalogue: SyntheticCatalogue, cohort: String) async throws -> Pair {
        let control = await trajectory(learner, seed: seed, catalogue: catalogue, candidate: false)
        let candidate = await trajectory(learner, seed: seed, catalogue: catalogue, candidate: true,
                                         replay: control.sim.source.recordedSupply)
        let baseline = control.sim.source.recordedSupply.pages
        let replay = candidate.sim.source.recordedSupply.pages
        let identicalEvidence = control.initial != nil && control.initial == candidate.initial
        let identicalSupply = !baseline.isEmpty && baseline.count == replay.count && zip(baseline, replay).allSatisfy { page in
            let (original, replayed) = page
            return original.sessionIndex == replayed.sessionIndex && original.request.page == replayed.request.page
                && original.request.language.code == replayed.request.language.code && original.batch.items == replayed.batch.items
        }
        #expect(identicalEvidence, "Both policies must begin with the same learner evidence")
        #expect(candidate.sim.source.replayedExactly && identicalSupply, "Both policies must receive the same ordered session and page supply")
        let result = Pair(control: Outcome(control), candidate: Outcome(candidate),
                          validInputs: identicalEvidence && candidate.sim.source.replayedExactly && identicalSupply)
        let receipt = result.receipt(cohort: cohort, seed: seed, learner: learner)
        #expect(receipt.split(separator: "\t", omittingEmptySubsequences: false).count == Self.receiptHeader.split(separator: "\t").count)
        let label = "\(cohort) \(learner.rawValue) seed=\(seed)"
        if cohort != "development" {
            print("BEGINNER_TSV " + receipt)
        }
        result.control.report("\(label) control")
        result.candidate.report("\(label) candidate")
        let delta = zip(result.control.daily, result.candidate.daily).map { lhs, rhs in
            Self.number(lhs.rate.flatMap { c in rhs.rate.map { $0 - c } })
        }
        print("BEGINNER pair \(label) dailyDelta=\(delta) controlWorst=\(Self.number(result.control.worst)) candidateWorst=\(Self.number(result.candidate.worst)) gates=\(result.checks(trueBeginner: learner.spec.level == nil).sorted { $0.key < $1.key })")
        return result
    }

    private func trajectory(_ learner: SimArchetype, seed: UInt64, catalogue: SyntheticCatalogue, candidate: Bool,
                            replay: SimCandidateSource.Supply? = nil, days: Int = 3) async -> Trajectory {
        let sim = FeedSimulation(archetype: learner, catalogue: catalogue,
                                 config: SimRunConfig(mode: .v2Quotas, days: days, cardsPerSession: 40, seed: seed))
        if let replay { sim.source.replaySupply(replay) } else { sim.source.recordSupply() }
        var initial: InitialEvidence?
        var fixed = FixedState()
        sim.preparePlacement = Self.pinPlacement
        sim.prepare = { store, _ in
            initial = InitialEvidence(store: store, now: EngineFixtures.now)
        }
        sim.configureModel = { model in
            model.recordsBeginnerEvidence = true
            model.beginnerDifficultyPolicy = candidate ? .gradedCoverage : .control
        }
        sim.inspectBeforeDisplay = { [source = sim.source, viewer = sim.viewer, store = sim.store] model, item, now in
            guard item.kind.isVideo else { return }
            fixed.inspect(model: model, store: store, item: item, now: now,
                          truth: source.truthItem(for: item.id).map(viewer.coverage),
                          orderedCandidates: { source.recordedSupply.pages.last?.batch.items ?? [] })
        }
        await sim.run()
        return Trajectory(sim: sim, initial: initial, fixed: fixed)
    }

    /// The normal placement result stamps missed items with wall time and may
    /// assign opaque UUIDs. Keep the real probe decisions and pin only those
    /// synthetic input fields before the store builds either paired state.
    private static func pinPlacement(_ supplied: PlacementResult, at now: Date) -> PlacementResult {
        var result = supplied
        result.missedGaps = result.missedGaps.enumerated().map { index, item in
            var gap = item
            if UUID(uuidString: gap.id) != nil { gap.id = "sim-placement-miss-\(index)" }
            gap.createdAt = now
            gap.nextReviewAt = now
            if gap.fsrs?.reps == 0 {
                gap.fsrs?.dueAt = now
                if gap.fsrs?.lastReviewAt != nil { gap.fsrs?.lastReviewAt = now }
            }
            return gap
        }
        return result
    }

    private struct InitialEvidence: Equatable {
        let vocabulary: VocabularySnapshot
        let taste: FeedTaste
        let mastery: [Concept]
        let gaps: [GapItem]

        @MainActor init(store: AppStore, now: Date) {
            vocabulary = store.vocabularySnapshot(now: now)
            taste = store.feedTaste
            mastery = store.concepts
            gaps = store.gaps
        }
    }

    private struct Trajectory {
        let sim: FeedSimulation
        let initial: InitialEvidence?
        let fixed: FixedState
    }

    private struct Count: CustomStringConvertible {
        let correct: Int
        let total: Int
        var rate: Double? { total == 0 ? nil : Double(correct) / Double(total) }
        var description: String { "\(correct)/\(total)" }
    }

    private struct Recall: CustomStringConvertible {
        private(set) var offered = 0
        private(set) var attempted = 0
        private(set) var correct = 0
        var accuracy: Double? { Count(correct: correct, total: attempted).rate }
        var description: String { "\(correct)/\(attempted) attempted, \(offered) shown" }

        mutating func record(_ card: SimCardRecord) {
            offered += 1
            if card.answered { attempted += 1 }
            if card.answered && card.correct { correct += 1 }
        }

        mutating func add(_ other: Recall) {
            offered += other.offered
            attempted += other.attempted
            correct += other.correct
        }
    }

    /// Both scorers receive this exact learner state, clock, ranking and lexical input.
    /// The runner consults synthetic truth only after both read-only scores are computed.
    private struct FixedState {
        var paired = 0
        var changed = 0
        var changedZone = 0
        var evidenceByDay: [Int: Int] = [:]
        var pairedBandsByDay: [Int: Int] = [:]
        var subtitleSupportByDay: [Int: Set<String>] = [:]
        var opportunitiesByDay: [Int: Int] = [:]
        var appliedByDay: [Int: Int] = [:]
        var firstChange: String?
        var firstRankAuditByDay: [Int: String] = [:]
        var audited = 0
        var controlError = 0.0
        var candidateError = 0.0

        @MainActor mutating func inspect(model: FeedModel, store: AppStore, item: FeedItem, now: Date, truth: Double?,
                                         orderedCandidates: () -> [FeedItem]) {
            guard let raw = model.unadjustedPageVocabulary, let basis = model.composedComprehension else { return }
            let corrected = model.experimentalCoverageSnapshot(raw, now: now)
            let day = Int(now.timeIntervalSince(EngineFixtures.now) / 86_400)
            let evidence = model.beginnerCoverageEvidence
            let pairedBands = (1...raw.bandCount).count { evidence.support(for: $0, on: raw.day) == .paired }
            evidenceByDay[day] = max(evidenceByDay[day, default: 0], evidence.count)
            pairedBandsByDay[day] = max(pairedBandsByDay[day, default: 0], pairedBands)
            subtitleSupportByDay[day, default: []].insert(basis.context.support.rawValue)
            if corrected != raw { opportunitiesByDay[day, default: 0] += 1 }
            if basis.vocabulary != raw { appliedByDay[day, default: 0] += 1 }
            let context = FeedRankContext(level: store.learnerLevel, taste: store.feedTaste, now: now,
                                          watchingUnlocked: true, language: model.language)
            let outcomes = model.flowState.successes + model.flowState.failures
            let recentFlow = outcomes >= max(1, Tuning.feedFlowMinOutcomes) ? model.flowState.sessionSuccessRate : nil
            var inputs = FeedScoringInputs(taste: model.tasteSnapshot(now: now), tree: model.tasteTree, vocabulary: raw,
                                           comprehension: basis.context, profiles: model.lexProfiles, config: model.rankerConfig,
                                           flowSuccess: recentFlow)
            let controlScorer = FeedScorer(context: context, inputs: inputs)
            inputs.vocabulary = corrected
            let candidateScorer = FeedScorer(context: context, inputs: inputs)
            let control = controlScorer.value(item)
            let candidate = candidateScorer.value(item)
            if corrected != raw, firstRankAuditByDay[day] == nil {
                let ordered = orderedCandidates().filter {
                    $0.kind.isVideo && store.feedTaste.allows($0) && !store.feedTaste.hasSeen($0.id)
                        && model.preparationState(for: $0) != .unavailable
                }
                func top(_ scorer: FeedScorer) -> [String] {
                    let scored = ordered.enumerated().map { ($0.offset, $0.element.id, scorer.value($0.element).total) }
                    return scored.sorted { a, b in a.2 == b.2 ? a.0 < b.0 : a.2 > b.2 }.prefix(10).map { $0.1 }
                }
                let lhs = top(controlScorer), rhs = top(candidateScorer)
                firstRankAuditByDay[day] = "top10Equal=\(lhs == rhs) overlap=\(Set(lhs).intersection(rhs).count)/\(lhs.count)"
            }
            paired += 1
            if control.total != candidate.total {
                changed += 1
                if firstChange == nil {
                    firstChange = "\(item.id) control=\(control.total) candidate=\(candidate.total) evidence=\(model.beginnerCoverageEvidence.count)"
                }
            }
            if control.comprehension.zone != candidate.comprehension.zone { changedZone += 1 }
            if let truth, let lhs = control.comprehension.coverage, let rhs = candidate.comprehension.coverage {
                audited += 1
                controlError += abs(lhs - truth)
                candidateError += abs(rhs - truth)
            }
        }

        func detail(days: Int) -> String {
            let days = Array(0..<days)
            let evidence = days.map { evidenceByDay[$0, default: 0] }
            let support = days.map { pairedBandsByDay[$0, default: 0] }
            let subtitleSupport = days.map { subtitleSupportByDay[$0, default: []].sorted() }
            let opportunities = days.map { opportunitiesByDay[$0, default: 0] }
            let applied = days.map { appliedByDay[$0, default: 0] }
            let ranks = days.map { firstRankAuditByDay[$0, default: "n/a"] }
            return "paired=\(paired) scoreChanges=\(changed) zoneChanges=\(changedZone) evidenceMaxByDay=\(evidence) pairedBandsMaxByDay=\(support) subtitleSupportByDay=\(subtitleSupport) activeOpportunitiesByDay=\(opportunities) appliedByDay=\(applied) rankAuditByDay=\(ranks) audited=\(audited) controlMAE=\(Self.mae(controlError, audited)) correctedMAE=\(Self.mae(candidateError, audited)) firstChange=\(firstChange ?? "none")"
        }

        private static func mae(_ error: Double, _ count: Int) -> String {
            BeginnerDifficultyEvaluationTests.number(count == 0 ? nil : error / Double(count))
        }
    }

    private struct Outcome {
        let metrics: SimMetrics
        let daily: [Count]
        let recallsByDay: [Recall]
        let recall: Recall
        let fixed: FixedState
        let exclusions: [Int]
        let swipeMedian: Double?
        let swipeP90: Double?

        @MainActor init(_ run: Trajectory) {
            metrics = SimMetrics(run.sim)
            let days = Dictionary(grouping: run.sim.sessions, by: \.day)
            let orderedDays = days.keys.sorted().compactMap { days[$0] }
            daily = orderedDays.map { sessions in
                Count(correct: sessions.reduce(0) { $0 + $1.flowOutcomes.successes },
                      total: sessions.reduce(0) { $0 + $1.flowOutcomes.total })
            }
            recallsByDay = orderedDays.map { sessions in
                sessions.flatMap(\.cards).filter(\.isDiagnosticRecall).reduce(into: Recall()) { $0.record($1) }
            }
            recall = recallsByDay.reduce(into: Recall()) { $0.add($1) }
            fixed = run.fixed
            exclusions = run.sim.source.recordedSupply.pages.map { $0.request.pool?.exclude.count ?? 0 }
            let swipes = run.sim.sessions.flatMap(\.recomposeMillis).sorted()
            swipeMedian = swipes.isEmpty ? nil : swipes[swipes.count / 2]
            swipeP90 = swipes.isEmpty ? nil : swipes[min(swipes.count - 1, Int(Double(swipes.count) * 0.9))]
        }

        var worst: Double? { daily.compactMap(\.rate).min() }

        var receiptFields: [String] {
            typealias Format = BeginnerDifficultyEvaluationTests
            let days = Array(0..<daily.count)
            let dailyRecall = recallsByDay.map { "\($0.correct)/\($0.attempted)/\($0.offered)" }
            let diversity = [metrics.distinctNodesPer20Mean.map { Format.number($0) } ?? "n/a",
                             metrics.distinctNodesPer20Min.map(String.init) ?? "n/a",
                             String(metrics.creatorRepeatsWithin4), Format.number(metrics.creatorGiniMax)]
            let subtitleSupport = days.map { fixed.subtitleSupportByDay[$0, default: []].sorted().joined(separator: "+") }
            return [
                daily.map(\.description).joined(separator: ","), Format.number(metrics.flowSuccessMean), Format.number(worst),
                "\(Format.number(metrics.comfortShare))/\(metrics.videoImpressions)", Format.number(metrics.belowFloorShare),
                metrics.tasteRecallBySession.map { Format.number($0) }.joined(separator: ","),
                dailyRecall.joined(separator: ","), diversity.joined(separator: "/"), Format.number(metrics.mediaShareMin),
                exclusions.map(String.init).joined(separator: ","), subtitleSupport.joined(separator: ","),
                days.map { String(fixed.evidenceByDay[$0, default: 0]) }.joined(separator: ","),
                days.map { String(fixed.pairedBandsByDay[$0, default: 0]) }.joined(separator: ","),
                days.map { String(fixed.opportunitiesByDay[$0, default: 0]) }.joined(separator: ","),
                days.map { String(fixed.appliedByDay[$0, default: 0]) }.joined(separator: ","),
                "\(fixed.changed)/\(fixed.paired)", Format.number(swipeMedian), Format.number(swipeP90),
            ]
        }

        func report(_ label: String) {
            let taste = metrics.tasteRecallBySession
            let undefinedFlowDays = daily.indices.filter { daily[$0].rate == nil }.map { $0 + 1 }
            let undefinedRecallDays = recallsByDay.indices.filter { recallsByDay[$0].accuracy == nil }.map { $0 + 1 }
            print("BEGINNER \(label) daily=\(daily) undefinedFlowDays=\(undefinedFlowDays) mean=\(BeginnerDifficultyEvaluationTests.number(metrics.flowSuccessMean)) worst=\(BeginnerDifficultyEvaluationTests.number(worst)) comfort=\(metrics.comfortShare) videos=\(metrics.videoImpressions) belowFloor=\(metrics.belowFloorShare) exclusions=\(exclusions) interestRecall=\(taste) topicMean=\(BeginnerDifficultyEvaluationTests.number(metrics.distinctNodesPer20Mean)) topicWorst=\(metrics.distinctNodesPer20Min ?? 0) creatorRepeats=\(metrics.creatorRepeatsWithin4) creatorGini=\(metrics.creatorGiniMax) mediaMin=\(metrics.mediaShareMin) recall=\(recallsByDay) undefinedRecallDays=\(undefinedRecallDays) fixedState=[\(fixed.detail(days: daily.count))]")
        }
    }

    private struct Pair {
        let control: Outcome
        let candidate: Outcome
        let validInputs: Bool

        func receipt(cohort: String, seed: UInt64, learner: SimArchetype) -> String {
            let gates = checks(trueBeginner: learner.spec.level == nil).sorted { $0.key < $1.key }
                .map { "\($0.key)=\($0.value ? "PASS" : "FAIL")" }.joined(separator: ",")
            let values = [cohort, String(seed), learner.rawValue] + control.receiptFields + candidate.receiptFields + [gates]
            return values.joined(separator: "\t")
        }

        func checks(trueBeginner: Bool) -> [String: Bool] {
            let category = trueBeginner ? "G17b" : "G17"
            let c = control.metrics, t = candidate.metrics
            let baseTaste = c.tasteRecallBySession, candidateTaste = t.tasteRecallBySession
            typealias Gates = BeginnerDifficultyEvaluationTests
            let dailyPairs = zip(control.daily, candidate.daily)
            var checks: [String: Bool] = [
                "\(category)-paired-inputs": validInputs,
                category: t.flowSuccessMean.map(Gates.success.contains) == true,
                "\(category)-paired-flow": Gates.noLower(t.flowSuccessMean, than: c.flowSuccessMean, by: Gates.flowMargin)
                    && control.daily.count == candidate.daily.count
                    && dailyPairs.allSatisfy { Gates.noLower($0.1.rate, than: $0.0.rate, by: Gates.flowMargin) },
                "\(category)-comfort": Gates.noLower(t.comfortShare, than: c.comfortShare, by: Gates.comfortMargin)
                    && t.belowFloorShare <= c.belowFloorShare + Gates.comfortMargin + Gates.tolerance,
                "\(category)-taste": Gates.noLower(Gates.mean(candidateTaste), than: Gates.mean(baseTaste), by: Gates.tasteMeanMargin)
                    && Gates.noLower(candidateTaste.min(), than: baseTaste.min(), by: Gates.tasteWorstMargin),
                "\(category)-diversity": (t.distinctNodesPer20Min ?? 0) >= FeedSimGates.distinctNodesPer20
                    && (t.distinctNodesPer20Min ?? 0) >= (c.distinctNodesPer20Min ?? 0) - 1
                    && t.creatorRepeatsWithin4 <= c.creatorRepeatsWithin4
                    && t.creatorGiniMax <= min(FeedSimGates.creatorGiniMax, c.creatorGiniMax + Gates.giniMargin) + Gates.tolerance,
                "\(category)-media": t.mediaShareMin + Gates.tolerance >= FeedSimGates.mediaShareMin,
            ]
            if trueBeginner { checks["\(category)-active-observation"] = !candidate.fixed.appliedByDay.isEmpty }
            return checks
        }
    }

    private nonisolated static var receiptHeader: String {
        let perArm = ["daily_flow", "flow_mean", "worst_day", "comfort_share_video_count", "below_floor",
                      "interest_recall_by_session", "recall_correct_attempted_offered_by_day", "topics_mean_min_repeats_gini",
                      "min_media_share", "page_exclusions", "subtitle_support_by_day", "max_evidence_by_day",
                      "max_paired_bands_by_day", "active_opportunities_by_day", "applied_by_day", "same_state_changed_total",
                      "swipe_median_ms", "swipe_p90_ms"]
        let heads = ["cohort", "seed", "profile"] + perArm.map { "control_\($0)" }
            + perArm.map { "candidate_\($0)" } + ["gates"]
        return heads.joined(separator: "\t")
    }

    private nonisolated static func number(_ value: Double?) -> String { value.map { String(format: "%.4f", $0) } ?? "n/a" }

    private nonisolated static func mean(_ values: [Double]) -> Double? {
        values.isEmpty ? nil : values.reduce(0, +) / Double(values.count)
    }

    private nonisolated static func noLower(_ test: Double?, than control: Double?, by margin: Double) -> Bool {
        guard let test, let control else { return false }
        return test + margin + tolerance >= control
    }
}
