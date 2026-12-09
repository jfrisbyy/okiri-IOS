import Foundation
import Testing
@testable import Okiri

@MainActor
struct BeginnerPairedBatchRankingTests {
    @Test func pairedCoverageRanksTheWholeOrdinaryLoaderBatch() async throws {
        let seed: UInt64 = 1
        let now = EngineFixtures.now
        let previousDay = now.addingTimeInterval(-EngineFixtures.day)
        let catalogue = BeginnerInventoryPartition.development(SimWorld.french)
        let source = SimCandidateSource(catalogue: catalogue, mode: .v2Quotas, dayZero: previousDay)
        source.setContext(SimRequestContext(day: 1, level: .A1))
        source.recordSupply()

        let store = EngineFixtures.store()
        store.foundationContent = { _ in [] }
        store.placeAsDeclaredBeginner(now: previousDay.addingTimeInterval(-EngineFixtures.day))
        let ids = (101...104).map(SyntheticCatalogue.opaqueId(rank:))
        let library = try #require(SimCorePacks.item(ids: ids, language: "fr", packIndex: 1))
        let pack = try #require(MicroPackFlow.make(item: library, lemmaMap: SimCorePacks.map(ids: ids, band: 1, language: "fr")))
        try #require(store.adoptMicroPack(pack, item: library, now: previousDay) == ids.count)
        store.recordVocabularyAnswer(lemmaId: ids[2], band: 1, correct: true, format: .multipleChoice, now: previousDay)
        let controlModel = FeedModel(store: store, sources: source.feedSources, seed: seed)
        controlModel.tasteTree = SimTasteTree.tree
        controlModel.remoteConfig = { .defaults }
        controlModel.firstCardBudgetMs = 0
        controlModel.recordsBeginnerEvidence = true
        controlModel.beginnerDifficultyPolicy = .control
        await controlModel.load(now: now)

        let first = try #require(source.recordedSupply.pages.first)
        let request = try #require(first.request.pool)
        let batch = first.batch.items
        let batchIDs = Set(batch.map(\.id))
        try #require(first.request.page == 0 && request.language == "fr")
        try #require(request.limit == SimCandidateSource.v2Limit && batch.count >= 100)
        try #require(batchIDs.count == batch.count)
        let loadedContent = controlModel.items.filter { $0.kind.isContent }
        try #require(!loadedContent.isEmpty && loadedContent.allSatisfy { batchIDs.contains($0.id) },
                     "the real load composed from the captured supply")

        for _ in 0..<3 {
            if controlModel.items.contains(where: PackReview.isReviewCard) { break }
            await controlModel.loadMoreIfNeeded(currentIndex: controlModel.items.count - 1, now: now)
        }
        let review = try #require(controlModel.items.first(where: PackReview.isReviewCard))
        let questions = try #require(review.microLesson?.items)
        let recognition = try #require(questions.firstIndex { $0.kind == .multipleChoice })
        let recall = try #require(questions.firstIndex { $0.typed?.kind == .translation })
        let recognitionGap = try #require(store.gaps.first { $0.id == questions[recognition].gapId })
        let recallGap = try #require(store.gaps.first { $0.id == questions[recall].gapId })
        let recognitionLemma = try #require(recognitionGap.lemmaId)
        let recallLemma = try #require(recallGap.lemmaId)
        let lex = try #require(review.lex)
        try #require(recognitionLemma != recallLemma && recognitionGap.frequencyBand == 1 && recallGap.frequencyBand == 1)
        let recognitionLexIndex = try #require(lex.lemmaIds.firstIndex(of: recognitionLemma))
        let recallLexIndex = try #require(lex.lemmaIds.firstIndex(of: recallLemma))
        #expect(lex.bands[recognitionLexIndex] == 1 && lex.bands[recallLexIndex] == 1)
        #expect(store.vocabularyDay(recognitionGap.createdAt) < store.vocabularyDay(now))
        #expect(store.vocabularyDay(recallGap.createdAt) < store.vocabularyDay(now))

        controlModel.cardDidAppear(review, now: now)
        let miss = try #require(questions[recognition].options.indices.first { $0 != questions[recognition].correctIndex })
        try #require(controlModel.answerMicroLesson(review, itemIndex: recognition, optionIndex: miss, now: now) == false)
        let day = store.vocabularyDay(now)
        let singleton = controlModel.beginnerCoverageEvidence
        #expect(singleton.support(for: 1, on: day) == .insufficient(1))
        let scoredAt = now.addingTimeInterval(2)
        try #require(controlModel.answerMicroLessonTyped(review, itemIndex: recall, typed: "fixture-miss", now: scoredAt) == .incorrect)
        let evidence = controlModel.beginnerCoverageEvidence
        try #require(evidence.count == 2 && evidence.support(for: 1, on: day) == .paired)

        var control = FeedRankContext(level: store.learnerLevel, taste: store.feedTaste, now: scoredAt,
                                      watchingUnlocked: store.readiness(for: .watching) == .unlocked, language: .french)
        control.scoring = controlModel.scoringInputs(now: scoredAt)
        let raw = try #require(control.scoring?.vocabulary)
        #expect(raw == controlModel.unadjustedPageVocabulary)
        #expect(singleton.adjusted(raw) == raw)
        let adjusted = evidence.adjusted(raw)
        try #require(adjusted != raw)
        #expect(adjusted == controlModel.experimentalCoverageSnapshot(raw, now: scoredAt))
        #expect(adjusted.trackedKnown == raw.trackedKnown && adjusted.proven == raw.proven)
        var candidate = control
        candidate.scoring?.vocabulary = adjusted

        let plan = ComposerFixtures.plan(control, language: .french)
        let scorer = FeedScorer(context: control)
        let correctedScorer = FeedScorer(context: candidate)
        let scored = batch.map { ($0.id, scorer.value($0)) }
        let corrected = batch.map { ($0.id, correctedScorer.value($0)) }
        let baselineOrder = order(scored)
        let correctedOrder = order(corrected)
        let scoreChanges = zip(scored, corrected).count { $0.0.1.total != $0.1.1.total }
        let moved = zip(baselineOrder, correctedOrder).count { pair in pair.0 != pair.1 }
        #expect(scoreChanges > 0 && moved > 0, "the two observations influence ranking across the actual supply")

        let k = Tuning.feedPageSize
        let follows = FollowShare(list: controlModel.followList, tree: controlModel.tasteTree, feed: [])
        var baselineRanker = FeedRanker(seed: seed)
        var candidateRanker = FeedRanker(seed: seed)
        let baselineTop = baselineRanker.compose(candidates: batch, quickChecks: [], speakPrompts: [], context: control,
                                                maxContent: k, plan: plan, follows: follows).items.map(\.id)
        let candidateTop = candidateRanker.compose(candidates: batch, quickChecks: [], speakPrompts: [], context: candidate,
                                                  maxContent: k, plan: plan, follows: follows).items.map(\.id)
        try #require(baselineTop.count == k && candidateTop.count == k)
        let overlap = Set(baselineTop).intersection(candidateTop).count
        let topMoves = zip(baselineTop, candidateTop).count { pair in pair.0 != pair.1 }

        // Evaluator truth is consulted only after both full scoring and composition passes.
        let viewer = SyntheticViewer(archetype: .beginnerSport, catalogue: catalogue, seed: seed)
        let errors = zip(scored, corrected).compactMap { before, after -> (Double, Double)? in
            guard let truthItem = source.truthItem(for: before.0),
                  let old = before.1.comprehension.coverage, let new = after.1.comprehension.coverage else { return nil }
            let truth = viewer.coverage(truthItem)
            return (abs(old - truth), abs(new - truth))
        }
        try #require(!errors.isEmpty)
        let controlMAE = errors.reduce(0.0) { $0 + $1.0 } / Double(errors.count)
        let candidateMAE = errors.reduce(0.0) { $0 + $1.1 } / Double(errors.count)
        print("BEGINNER PAIRED BATCH requested=\(request.limit) count=\(batch.count) starter=\(request.starter) band1=\(raw.textBandKnown[0])->\(adjusted.textBandKnown[0]) scoreChanges=\(scoreChanges) baseOrderMoves=\(moved) topK=\(k) topMoves=\(topMoves) overlap=\(overlap) coverageAudited=\(errors.count) controlMAE=\(controlMAE) adjustedMAE=\(candidateMAE)")
        print("BEGINNER PAIRED BATCH baselineTop=\(baselineTop) adjustedTop=\(candidateTop)")
    }

    private func order(_ values: [(String, FeedValue)]) -> [String] {
        values.sorted { $0.1.total == $1.1.total ? $0.0 < $1.0 : $0.1.total > $1.1.total }.map(\.0)
    }
}
