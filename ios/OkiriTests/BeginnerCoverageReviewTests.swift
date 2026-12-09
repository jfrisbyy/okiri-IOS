import Foundation
import Testing
@testable import Okiri

@MainActor
struct BeginnerCoverageReviewTests {
    private let now = EngineFixtures.now
    private let earlier = EngineFixtures.now.addingTimeInterval(-EngineFixtures.day)
    private let spanish = TargetLanguageConfig.synthetic("es")

    private func fixture(introducedAt: Date) throws -> (AppStore, FeedItem) {
        let data = try #require(FeedContractFixtures.data("lessons/library_responses.json"))
        let root = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        let responses = try #require(root["responses"] as? [[String: Any]])
        var response = try #require(responses.first { raw in
            (raw["item"] as? [String: Any])?["type"] as? String == "word_pack"
        })
        var rawItem = try #require(response["item"] as? [String: Any])
        rawItem["language"] = "fr"
        rawItem["personal"] = false
        response["item"] = rawItem
        let payload = try JSONSerialization.data(withJSONObject: response)
        let decoded = try JSONDecoder().decode(LibraryResponse.self, from: payload)
        let item = try #require(decoded.item)
        let map = CorePackLemmaMap(packId: "core:fr:101.102.103.104", lemmas: [
            CorePackLemma(lemmaId: 101, band: 1, target: "tgt-a"),
            CorePackLemma(lemmaId: 102, band: 1, target: "tgt-b"),
            CorePackLemma(lemmaId: 103, band: 1, target: "tgt-c"),
            CorePackLemma(lemmaId: 104, band: 1, target: "tgt-d"),
        ])
        let pack = try #require(MicroPackFlow.make(item: item, lemmaMap: map))
        let store = AppStore(persistence: nil, languageRegistry: [.french, spanish])
        store.foundationContent = { _ in [] }
        store.placeAsDeclaredBeginner(now: earlier.addingTimeInterval(-EngineFixtures.day))
        #expect(store.adoptMicroPack(pack, item: item, now: introducedAt) == 4)
        return (store, MicroPackFlow.card(pack, language: .french))
    }

    private func model(for store: AppStore, intro: FeedItem? = nil,
                       policy: BeginnerDifficultyPolicy = .gradedCoverage) -> FeedModel {
        let sources = FeedSources(fetch: { request in
            var batch = FeedSourceBatch()
            batch.items = (0..<Tuning.feedPageSize).map { index in
                let id = "coverage-fixture-\(request.page)-\(index)"
                return FeedItem(id: id, kind: .news, topic: .science, level: .A1, title: id,
                                source: FeedSource(creator: id, platform: .news, url: nil))
            }
            return batch
        }, transcript: { _ in .noCaptions })
        let feed = FeedModel(store: store, sources: sources, seed: 3)
        feed.beginnerDifficultyPolicy = policy
        feed.remoteConfig = { .defaults }
        if let intro {
            feed.microPacks = FeedMicroPackSource(cards: { _ in [intro] })
        }
        return feed
    }

    private func shownCard(_ feed: FeedModel, matching predicate: (FeedItem) -> Bool) async throws -> FeedItem {
        for _ in 0..<3 {
            if let card = feed.items.first(where: predicate) { return card }
            await feed.loadMoreIfNeeded(currentIndex: feed.items.count - 1, now: now)
        }
        let match = feed.items.first(where: predicate)
        return try #require(match)
    }

    @Test func twoPriorDayMissesLowerOnlyUntrackedCoverageOnTheNextCompose() async throws {
        let (store, _) = try fixture(introducedAt: earlier)
        store.recordVocabularyAnswer(lemmaId: 103, band: 1, correct: true, format: .multipleChoice, now: earlier)
        store.recordVocabularyAnswer(lemmaId: 501, band: 1, correct: true, format: .multipleChoice,
                                     now: earlier.addingTimeInterval(-EngineFixtures.day))
        store.recordVocabularyAnswer(lemmaId: 501, band: 1, correct: true, format: .translation, now: earlier)
        let feed = model(for: store)
        await feed.load(now: now)
        let card = try await shownCard(feed, matching: PackReview.isReviewCard)
        let lesson = try #require(card.microLesson)
        let pick = try #require(lesson.items.firstIndex { $0.kind == .multipleChoice })
        let recall = try #require(lesson.items.firstIndex { $0.typed?.kind == .translation })
        let firstGap = try #require(store.gaps.first { $0.id == lesson.items[pick].gapId })
        let secondGap = try #require(store.gaps.first { $0.id == lesson.items[recall].gapId })
        let firstLemma = try #require(firstGap.lemmaId)
        let secondLemma = try #require(secondGap.lemmaId)
        #expect(firstLemma != secondLemma && firstGap.frequencyBand == 1 && secondGap.frequencyBand == 1)
        #expect(store.vocabularyDay(firstGap.createdAt) < store.vocabularyDay(now))
        #expect(store.vocabularyDay(secondGap.createdAt) < store.vocabularyDay(now))

        feed.cardDidAppear(card, now: now)
        let wrong = try #require(lesson.items[pick].options.indices.first { $0 != lesson.items[pick].correctIndex })
        #expect(feed.answerMicroLesson(card, itemIndex: pick, optionIndex: wrong, now: now) == false)
        #expect(feed.beginnerCoverageEvidence.count == 1)
        #expect(feed.scoringInputs(now: now).vocabulary == feed.unadjustedPageVocabulary)
        #expect(feed.answerMicroLesson(card, itemIndex: pick, optionIndex: wrong, now: now) == nil)
        #expect(feed.beginnerCoverageEvidence.count == 1)

        let submittedAt = now.addingTimeInterval(2)
        #expect(feed.answerMicroLessonTyped(card, itemIndex: recall, typed: "fixture-miss", now: submittedAt) == .incorrect)
        #expect(feed.beginnerCoverageEvidence.count == 2)
        #expect(feed.scoringInputs(now: now.addingTimeInterval(1)).vocabulary == feed.unadjustedPageVocabulary,
                "a later answer does not change an earlier read on the same day")

        await feed.loadMoreIfNeeded(currentIndex: feed.items.count - 1, now: submittedAt)
        let scored = try #require(feed.composedComprehension?.vocabulary)
        let raw = try #require(feed.unadjustedPageVocabulary)
        let baseline = try #require(model(for: store, policy: .control).scoringInputs(now: submittedAt).vocabulary)
        #expect(raw == baseline)
        #expect(scored.knownProbability(lemmaId: 901, band: 1) < baseline.knownProbability(lemmaId: 901, band: 1))
        #expect(scored.knownProbability(lemmaId: 901, band: 2) == baseline.knownProbability(lemmaId: 901, band: 2))
        #expect(scored.trackedKnown == baseline.trackedKnown)
        #expect(scored.knownProbability(lemmaId: 501, band: 1) == 1 && scored.isProven(501))
        #expect(store.vocabularyModel.record(for: firstLemma)?.lastGradedCorrect == false)
        #expect(store.vocabularyModel.record(for: secondLemma)?.lastGradedCorrect == false)
        #expect(store.gaps.first { $0.id == firstGap.id }?.fsrs == FSRS.review(state: firstGap.fsrs, grade: .again, now: now))
        #expect(store.gaps.first { $0.id == secondGap.id }?.fsrs == FSRS.review(state: secondGap.fsrs, grade: .again, now: submittedAt))
    }

    @Test func todaysPackDrillAndReviewDoNotEnterTheCoverageSample() async throws {
        let (store, intro) = try fixture(introducedAt: now)
        let feed = model(for: store, intro: intro)
        await feed.load(now: now)
        let shownIntro = try await shownCard(feed) { $0.id == intro.id }
        feed.cardDidAppear(shownIntro, now: now)
        let drill = try #require(shownIntro.microLesson?.items.first)
        #expect(feed.answerMicroLesson(shownIntro, itemIndex: 0, optionIndex: drill.correctIndex, now: now) == true)
        #expect(feed.beginnerCoverageEvidence.count == 0)

        await feed.refresh(now: now)
        let card = try await shownCard(feed, matching: PackReview.isReviewCard)
        let pick = try #require(card.microLesson?.items.first)
        feed.cardDidAppear(card, now: now)
        #expect(feed.answerMicroLesson(card, itemIndex: 0, optionIndex: pick.correctIndex, now: now) == true)
        #expect(feed.beginnerCoverageEvidence.count == 0)
        #expect(feed.scoringInputs(now: now).vocabulary == feed.unadjustedPageVocabulary)
    }

    @Test func sameDayLookupAndLateAnswersFromAnOldActivationLeaveCoverageAlone() async throws {
        let (store, _) = try fixture(introducedAt: earlier)
        let feed = model(for: store)
        await feed.load(now: now)
        let review = try await shownCard(feed, matching: PackReview.isReviewCard)
        let items = try #require(review.microLesson?.items)
        let first = try #require(items.first)
        let gap = try #require(store.gaps.first { $0.id == first.gapId })
        let lemma = try #require(gap.lemmaId)
        store.recordWordTap(lemmaId: lemma, band: 1, now: now)
        let shownAt = now.addingTimeInterval(1)
        feed.cardDidAppear(review, now: shownAt)
        #expect(feed.answerMicroLesson(review, itemIndex: 0, optionIndex: first.correctIndex, now: shownAt) == true)
        #expect(feed.beginnerCoverageEvidence.count == 0)

        let second = try #require(items.dropFirst().first)
        #expect(feed.answerMicroLesson(review, itemIndex: 1, optionIndex: second.correctIndex, now: now) == true)
        #expect(feed.beginnerCoverageEvidence.count == 0, "a submission before its card appeared is ineligible")

        try #require(store.switchTargetLanguage(to: spanish.code, now: shownAt))
        try #require(store.switchTargetLanguage(to: "fr", now: shownAt))
        let late = try #require(items.dropFirst(2).first)
        _ = feed.answerMicroLesson(review, itemIndex: 2, optionIndex: late.correctIndex, now: shownAt)
        #expect(feed.beginnerCoverageEvidence.count == 0)
        #expect(feed.scoringInputs(now: shownAt).vocabulary == feed.unadjustedPageVocabulary)
    }
}
