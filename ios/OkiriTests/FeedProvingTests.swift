//
//  FeedProvingTests.swift
//  OkiriTests
//
//  The For you feed as a full path (D6): concept-tagged recall in micro lessons
//  and quick checks, Say-it lines as unscored practice (pass 3), proving cards
//  preferred among the learning cards that are due (the feed stays mostly
//  media), and — headless, through the real `FeedModel` — a learner who only
//  scrolls the feed levels up, while one who only watches never masters
//  anything. Tokens, not French.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct FeedProvingTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day

    // MARK: - Fixtures

    private func news(_ id: String) -> FeedItem {
        FeedItem(id: "news:\(id)", kind: .news, topic: .news, level: .A1, title: "t-\(id)",
                 source: FeedSource(creator: "outlet-\(id)", platform: .news, url: nil))
    }

    private func insert(_ id: String, kind: FeedKind, proving: Bool = false) -> FeedItem {
        var item = FeedItem(id: "\(kind.rawValue):\(id)", kind: kind, topic: .learning, level: nil, title: "t-\(id)",
                            source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil))
        if proving { item.proving = FeedProvingTag(conceptId: "c-\(id)", requirement: .recall) }
        return item
    }

    /// Endless pages of news (each FeedModel starts at page 0; prefixes keep ids unique per session).
    private func stubSources(prefix: String, pages: Int = 6) -> FeedSources {
        FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                if request.page < pages {
                    batch.items = (0..<Tuning.feedPageSize).map { i in
                        FeedItem(id: "news:\(prefix)-\(request.page)-\(i)", kind: .news, topic: .news, level: .A1,
                                 title: "t", source: FeedSource(creator: "outlet-\(prefix)-\(request.page)-\(i)",
                                                                platform: .news, url: nil))
                    }
                }
                return batch
            },
            transcript: { _ in .noCaptions }
        )
    }

    /// A store teaching exactly `ids` from synthetic authored content, every item seeded.
    private func store(_ ids: [String], itemsEach: Int = 6) -> AppStore {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: ids, itemsEach: itemsEach)
        s.gaps = s.foundationContent(now)
        return s
    }

    private func teaching(_ id: String) -> FoundationTeachingContent? {
        FoundationTeachingContent(rule: "Synthetic rule for \(id).",
                                  examples: [FoundationExampleContent(fr: "Alpha w w.", en: "Alpha.")],
                                  commonMistake: nil)
    }

    // MARK: - Targets (pure)

    @Test func targetsAreTheConceptsClosestToMasteryAndTheRequirementTheyMiss() {
        let candidates = [
            FeedProvingCandidate(conceptId: "far", level: .A1, needs: [.estimate, .recognition, .recall, .anotherDay],
                                 mastery: 0.4, provedOnlyToday: false),
            FeedProvingCandidate(conceptId: "close", level: .A1, needs: [.productive], mastery: 0.9, provedOnlyToday: false),
            FeedProvingCandidate(conceptId: "tomorrow", level: .A1, needs: [.anotherDay], mastery: 0.9, provedOnlyToday: true),
            FeedProvingCandidate(conceptId: "seed", level: .A1, needs: [.verification], mastery: 0.9, provedOnlyToday: false),
            FeedProvingCandidate(conceptId: "day", level: .A1, needs: [.anotherDay], mastery: 0.8, provedOnlyToday: false),
        ]
        let targets = FeedProving.targets(candidates, limit: 5)
        #expect(targets.map(\.conceptId) == ["close", "day", "far"],
                "closest first; a seed is the check-ins' job; another day cannot be met today")
        #expect(targets.map(\.requirement) == [.productive, .anotherDay, .recognition])
        #expect(FeedProving.targets(candidates, limit: 1).map(\.conceptId) == ["close"])
        #expect(FeedProving.targets(candidates, limit: 0).isEmpty)
    }

    @Test func theStoreOffersOnlyObservedCountedConceptsOfTheBand() {
        let s = store(["present-er-verbs", "everyday-vocab", "guttural-r", "passe-compose-avoir"])
        #expect(s.feedProvingTargets(now: now).isEmpty, "nothing observed yet: teach first")
        for id in ["present-er-verbs", "guttural-r", "passe-compose-avoir"] {
            s.recordConceptAnswer(conceptId: id, correct: true, evidence: [.recognition], now: now)
        }
        let targets = s.feedProvingTargets(now: now)
        #expect(targets.map(\.conceptId) == ["present-er-verbs"],
                "pronunciation stays out (D8) and an A2 concept waits for the A2 band")
        #expect(targets.first?.requirement == .recall)
    }

    // MARK: - Micro lessons: recognition AND recall

    @Test func aMicroLessonOpensOnTapItemsAndEndsOnATypedRecallItem() throws {
        let s = store(["present-er-verbs"])
        var rng = LessonRandom(seed: 3)
        let lessons = s.feedMicroLessons(limit: 1, now: now, teaching: teaching, rng: &rng)
        let lesson = try #require(lessons.first)
        #expect(lesson.items.count >= Tuning.feedMicroLessonMinItems)
        #expect(lesson.items.first?.isTyped == false, "the lesson opens on recognition")
        #expect(lesson.items.filter(\.isTyped).count == Tuning.feedMicroLessonRecallItems)
        let typed = try #require(lesson.items.last?.typed)
        #expect(typed.kind == .fillBlank && typed.conceptId == "present-er-verbs")
        #expect(typed.prompt.contains(AnswerGrader.blankToken) && !typed.answer.isEmpty)
        #expect(lesson.items.last?.options.isEmpty == true && lesson.items.last?.isCorrect(0) == false)
    }

    @Test func aTypedMicroItemIsGradedAndRecordedAsALessonRecordsIt() async throws {
        let s = store(["present-er-verbs"])
        let model = FeedModel(store: s, sources: stubSources(prefix: "m"), seed: 4)
        await model.load(now: now)
        let card = try #require(model.items.first { $0.kind == .microLesson })
        let lesson = try #require(card.microLesson)
        let index = try #require(lesson.items.firstIndex { $0.isTyped })
        let prompt = try #require(lesson.items[index].typed)
        let gapBefore = try #require(s.gaps.first { $0.id == prompt.gapId })
        #expect(model.answerMicroLessonTyped(card, itemIndex: index, typed: "   ", now: now) == nil, "empty is no answer")
        let verdict = model.answerMicroLessonTyped(card, itemIndex: index, typed: prompt.answer, now: now)
        #expect(verdict == .correct)
        #expect(model.answerMicroLessonTyped(card, itemIndex: index, typed: prompt.answer, now: now) == nil, "once")
        #expect(model.isMicroLessonItemAnswered(card, itemIndex: index))
        #expect(model.microLessonScore(for: card).answered == 1 && model.microLessonScore(for: card).correct == 1)
        let concept = try #require(s.concept("present-er-verbs"))
        #expect(concept.proof.has(.recall) && concept.proof.has(.productive), "a typed answer is recall and a use")
        let gapAfter = try #require(s.gaps.first { $0.id == prompt.gapId })
        #expect(gapAfter.reviewCount == gapBefore.reviewCount + 1, "the schedule moves as in a lesson")
        #expect(model.answerMicroLesson(card, itemIndex: index, optionIndex: 0, now: now) == nil,
                "a typed item takes no tap")
        let verdictCopy = FeedMicroLessonFlow.verdict(typed: try #require(model.microLessonTypedAnswer(for: card, itemIndex: index)),
                                                      prompt: prompt)
        #expect(verdictCopy.isCorrect)
    }

    @Test func aWrongTypedAnswerIsAMissAndIsLogged() async throws {
        let s = store(["present-er-verbs"])
        let model = FeedModel(store: s, sources: stubSources(prefix: "w"), seed: 5)
        await model.load(now: now)
        let card = try #require(model.items.first { $0.kind == .microLesson })
        let index = try #require(card.microLesson?.items.firstIndex { $0.isTyped })
        #expect(model.answerMicroLessonTyped(card, itemIndex: index, typed: "zzz", now: now) == .incorrect)
        #expect(s.concept("present-er-verbs")?.proof.has(.recall) == false)
        #expect(!s.errors.isEmpty, "the miss lands in the mistakes list")
    }

    // MARK: - Quick checks: concept-linked, and typed recall

    @Test func aMeaningCheckOnALinkedWordIsConceptEvidenceWithoutAReview() async throws {
        let s = store(["everyday-vocab"], itemsEach: 4)
        // A word met in a lesson is linked through its authored concept.
        s.gaps = s.gaps.map { var g = $0; g.reviewCount = 1; return g }
        let model = FeedModel(store: s, sources: stubSources(prefix: "q"), seed: 6)
        // FE-12: the planner teaches a new concept with a micro lesson and gives a concept
        // one card a session; with lessons and prompts off, its meaning check is the card.
        model.setHidden(.microLesson, true)
        model.setHidden(.speakPrompt, true)
        await model.load(now: now)
        let card = try #require(model.items.first { $0.kind == .quickCheck && $0.quickCheck?.isRecall == false })
        let check = try #require(card.quickCheck)
        #expect(check.conceptId == "everyday-vocab")
        let scheduleBefore = s.gaps.map { $0.nextReviewAt }
        #expect(model.answerQuickCheck(card, optionIndex: check.correctIndex, now: now) == true)
        #expect(s.gaps.map { $0.nextReviewAt } == scheduleBefore, "no review is written")
        let concept = try #require(s.concept("everyday-vocab"))
        #expect(concept.observationCount > 0 && concept.proof.has(.recognition))
        #expect(s.practisedOn(now))
    }

    @Test func aShakyTagLinksNothing() {
        var shaky = EngineFixtures.gap("w1", concept: "everyday-vocab", sourceType: .reading)
        shaky.tagConfidence = Tuning.feedQuickCheckConceptTagFloor - 0.1
        #expect(FeedInserts.linkedConceptId(shaky) == nil)
        shaky.tagConfidence = Tuning.feedQuickCheckConceptTagFloor
        #expect(FeedInserts.linkedConceptId(shaky) == "everyday-vocab")
        shaky.tagConfidence = nil
        #expect(FeedInserts.linkedConceptId(shaky) == "everyday-vocab", "a content or tutor link carries no confidence")
        #expect(FeedInserts.linkedConceptId(EngineFixtures.gap("w2", concept: nil)) == nil)
    }

    @Test func recallChecksAreBuiltForTheProvingTargetsAndRecordedLikeALesson() async throws {
        let s = store(["present-er-verbs", "everyday-vocab"])
        // Recognized yesterday: FE-12 offers recall on a later day than recognition (§2.7).
        for id in ["present-er-verbs", "everyday-vocab"] {
            s.recordConceptAnswer(conceptId: id, correct: true, evidence: [.recognition], now: now.addingTimeInterval(-day))
        }
        let targets = s.feedProvingTargets(now: now)
        #expect(Set(targets.map(\.conceptId)) == ["present-er-verbs", "everyday-vocab"])
        var rng = LessonRandom(seed: 7)
        let checks = s.feedRecallChecks(targets: targets, limit: 4, now: now, rng: &rng)
        #expect(checks.count == 4)
        #expect(Set(checks.prefix(2).compactMap { $0.quickCheck?.conceptId }) == ["present-er-verbs", "everyday-vocab"],
                "one per target in turn")
        #expect(checks.allSatisfy { $0.kind == .quickCheck && $0.quickCheck?.isRecall == true && $0.proving != nil })
        #expect(Set(checks.map(\.id)).count == checks.count)
        #expect(checks.allSatisfy { $0.id.hasSuffix(":\(s.dayKey(now))") }, "a fresh card each day")

        let model = FeedModel(store: s, sources: stubSources(prefix: "r"), seed: 8)
        await model.load(now: now)
        let card = try #require(model.items.first { $0.quickCheck?.isRecall == true })
        let prompt = try #require(card.quickCheck?.recall)
        #expect(model.answerQuickCheck(card, optionIndex: 0, now: now) == nil, "a recall check takes no tap")
        #expect(model.answerRecallCheck(card, typed: prompt.answer, now: now) == .correct)
        #expect(model.recallCheckAnswer(for: card)?.verdict == .correct)
        let cid = try #require(prompt.conceptId)
        #expect(s.concept(cid)?.proof.has(.recall) == true && s.concept(cid)?.proof.has(.productive) == true)
    }

    @Test func staleRecallCannotGradeACollidingGapOrANewVisitToFrench() async throws {
        let skill = "present-er-verbs"
        let s = AppStore(persistence: nil, languageRegistry: [.french, .synthetic("es")], allowsSyntheticLanguages: true)
        s.foundationContent = EngineFixtures.syntheticContent(for: [skill], itemsEach: 6)
        s.gaps = s.foundationContent(now)
        s.recordConceptAnswer(conceptId: skill, correct: true, evidence: [.recognition], now: now.addingTimeInterval(-day))
        let model = FeedModel(store: s, sources: stubSources(prefix: "activation"), seed: 17)
        await model.load(now: now)
        let card = try #require(model.items.first { $0.quickCheck?.recall?.conceptId == skill })
        let prompt = try #require(card.quickCheck?.recall)
        let original = try #require(s.gaps.first { $0.id == prompt.gapId })

        try #require(s.switchTargetLanguage(to: "es", now: now))
        var collision = original
        collision.language = "es"
        s.gaps = [collision]
        #expect(model.answerRecallCheck(card, typed: prompt.answer, now: now) == nil)
        #expect(s.gaps == [collision])

        try #require(s.switchTargetLanguage(to: "fr", now: now))
        #expect(model.answerRecallCheck(card, typed: prompt.answer, now: now) == nil)
        #expect(s.gaps.first { $0.id == prompt.gapId } == original)
        #expect(s.concept(skill)?.proof.has(.recall) == false)
    }

    @Test func assistedRecognitionLeavesDayTwoRecallOwedAndIndependentRecallClearsIt() async throws {
        let conceptID = "present-er-verbs"
        let assisted = store([conceptID])
        let independent = store([conceptID])
        let dayTwo = now.addingTimeInterval(day)
        for history in [assisted, independent] {
            history.recordConceptCheck(conceptId: conceptID, format: .multipleChoice, correct: true, now: now)
        }
        var rng = LessonRandom(seed: 17)
        let dayOne = assisted.feedProvingTargets(now: now)
        #expect(assisted.feedRecallChecks(targets: dayOne, now: now, rng: &rng).isEmpty)
        #expect(assisted.feedConceptTargets(now: dayTwo)[conceptID]?.servableEvidence.contains(.recall) == true)

        let sources = stubSources(prefix: "same-catalogue")
        let model = FeedModel(store: assisted, sources: sources, seed: 17)
        await model.load(now: dayTwo)
        let recall = try #require(model.items.first { $0.quickCheck?.recall?.conceptId == conceptID })
        #expect(recall.proving?.requirement == .recall)

        let independentAttempt = FeedModel(store: independent, sources: sources, seed: 17)
        await independentAttempt.load(now: dayTwo)
        let independentRecall = try #require(independentAttempt.items.first { $0.quickCheck?.recall?.conceptId == conceptID })
        let prompt = try #require(independentRecall.quickCheck?.recall)
        #expect(independentAttempt.answerRecallCheck(independentRecall, typed: prompt.answer, now: dayTwo) == .correct)
        #expect(independent.feedConceptTargets(now: dayTwo)[conceptID]?.servableEvidence.contains(.recall) != true)
        let answered = FeedModel(store: independent, sources: sources, seed: 17)
        await answered.load(now: dayTwo)
        #expect(!answered.items.contains { $0.proving?.requirement == .recall && $0.proving?.conceptId == conceptID })

        let watchOnly = FeedModel(store: assisted, sources: sources, seed: 17)
        for kind in [FeedKind.quickCheck, .microLesson, .talkScene, .textScene, .speakPrompt] {
            watchOnly.setHidden(kind, true)
        }
        await watchOnly.load(now: dayTwo)
        #expect(watchOnly.items.contains { $0.kind.isContent })
        #expect(!watchOnly.items.contains(where: FeedFlow.isLearning))
        #expect(assisted.feedConceptTargets(now: dayTwo)[conceptID]?.servableEvidence.contains(.recall) == true)
    }

    // MARK: - Say it

    @Test func aSayItLineIsAnAuthoredSentenceWithItsTargetForms() throws {
        var gap = EngineFixtures.gap("s1", concept: "c1")
        gap.exampleSentence = "Alpha beta gamma."
        gap.exampleTranslation = "One two three."
        gap.blankForm = "beta gamma"
        gap.acceptedAnswers = ["beta gammas", "beta gamma"]
        let line = try #require(FeedProving.sayIt(for: gap, conceptName: "C1"))
        #expect(line.english == "One two three." && line.line == "Alpha beta gamma.")
        #expect(line.targetForms == ["beta gamma", "beta gammas"], "the blank and its accepted alternatives, deduped")
        var long = gap
        long.exampleSentence = Array(repeating: "w", count: Tuning.feedSayItMaxWords + 1).joined(separator: " ") + " beta gamma"
        #expect(FeedProving.sayIt(for: long, conceptName: "C1") == nil, "too long to say")
        var saved = gap
        saved.sourceType = .reading
        #expect(FeedProving.sayIt(for: saved, conceptName: "C1") == nil, "only authored items")
        var noEnglish = gap
        noEnglish.exampleTranslation = " "
        #expect(FeedProving.sayIt(for: noEnglish, conceptName: "C1") == nil)
    }

    @Test func aSayItMatchNeedsTheLineAndItsTargetForm() {
        let line = FeedSayIt(conceptId: "c1", conceptName: "C1", gapId: "s1", english: "One two three.",
                             line: "Alpha beta gamma delta epsilon.", targetForms: ["beta gamma", "beta gammas"])
        #expect(SayItGrader.grade(attempt: "alpha beta gamma delta epsilon", sayIt: line).isMatch)
        #expect(SayItGrader.grade(attempt: "Alpha, bêta gammas delta epsilon", sayIt: line).isMatch,
                "an accepted alternative, accents and punctuation folded")
        let missing = SayItGrader.grade(attempt: "alpha beta delta epsilon zeta", sayIt: line)
        #expect(!missing.saidTargetForm && !missing.isMatch, "close words without the form are not a use")
        #expect(!SayItGrader.grade(attempt: "beta gamma", sayIt: line).isMatch, "the form alone is not the line")
        #expect(SayItGrader.containsRun(["a", "b"], in: ["x", "a", "b"]))
        #expect(!SayItGrader.containsRun(["a", "b"], in: ["a", "x", "b"]))
        #expect(!SayItGrader.containsRun([], in: ["a"]))
    }

    @Test func aSayItCardIsPracticeAndBooksNothingTowardMastery() async throws {
        // Pass 3, "Say it is practice, not scoring": the learner hears the line and
        // says it; nothing is scored and nothing counts toward mastery or level.
        let s = store(["present-er-verbs"])
        s.recordConceptAnswer(conceptId: "present-er-verbs", correct: true, evidence: [.recognition], now: now)
        let cards = s.feedSayItCards(targets: s.feedProvingTargets(now: now), now: now)
        let card = try #require(cards.first)
        let sayIt = try #require(card.sayIt)
        #expect(card.kind == .speakPrompt && card.proving == nil, "a Say-it card proves nothing")
        #expect(card.why == FeedReason.speaking.line(language: .french, kind: .speakPrompt))
        let model = FeedModel(store: s, sources: stubSources(prefix: "s"), seed: 9)
        let before = try #require(s.concept("present-er-verbs"))
        let tomorrow = now.addingTimeInterval(day)

        #expect(model.recordSayItAttempt(card, transcript: "   ", now: tomorrow) == nil, "nothing heard")
        #expect(!s.practisedOn(tomorrow), "nothing heard counts nothing")
        let miss = try #require(model.recordSayItAttempt(card, transcript: "zzz", now: tomorrow))
        #expect(!miss.isMatch)
        #expect(FeedSayItFlow.resultLine(miss) == "Close, but the key words weren't there. Listen to the line and try again.")
        let hit = try #require(model.recordSayItAttempt(card, transcript: sayIt.line, now: tomorrow))
        #expect(hit.isMatch && FeedSayItFlow.resultLine(hit) == "Well said.", "light feedback, no score")
        #expect(model.sayItResult(for: card) == hit)

        let after = try #require(s.concept("present-er-verbs"))
        #expect(after.observationCount == before.observationCount && after.alpha == before.alpha
                && after.beta == before.beta, "no concept evidence")
        #expect(after.proof == before.proof && !after.proof.has(.productive), "no proof of any kind")
        #expect(s.practisedOn(tomorrow), "a heard attempt still counts the day toward the streak")
        #expect(model.isSayItRevealed(card), "after an attempt the French has been heard")
    }

    // MARK: - Ranker: proving first, the feed still mostly media

    @Test func provingCardsGoFirstAmongDueInsertsAndTheShareCapHolds() {
        let context = FeedRankContext(level: .A1, taste: FeedTaste(), now: now, watchingUnlocked: true, language: .french)
        let checks = (0..<10).map { insert("q\($0)", kind: .quickCheck) }
        // A quick check and a speaking card fall due on the same content card.
        var tie = FeedCadence()
        tie.sinceQuickCheck = Tuning.feedQuickCheckEvery - 1
        tie.sinceSpeakPrompt = Tuning.feedSpeakPromptEvery - 1
        tie.contentCards = 100
        var ranker = FeedRanker(seed: 1)
        let proving = ranker.compose(candidates: [news("n0")], quickChecks: checks,
                                     speakPrompts: (0..<10).map { insert("s\($0)", kind: .speakPrompt, proving: true) },
                                     context: context, cadence: tie, maxContent: 1)
        #expect(proving.items.map(\.kind) == [.news, .speakPrompt], "the proving card wins the tie")
        var plain = FeedRanker(seed: 1)
        let plainPage = plain.compose(candidates: [news("n0")], quickChecks: checks,
                                      speakPrompts: (0..<10).map { insert("p\($0)", kind: .speakPrompt) },
                                      context: context, cadence: tie, maxContent: 1)
        #expect(plainPage.items.map(\.kind) == [.news, .quickCheck], "with nothing proving, the old order holds")

        // Over a long page every insert is proving, and the share cap still holds.
        var long = FeedRanker(seed: 2)
        let page = long.compose(candidates: (0..<40).map { news("m\($0)") },
                                quickChecks: (0..<20).map { insert("r\($0)", kind: .quickCheck, proving: true) },
                                speakPrompts: (0..<20).map { insert("t\($0)", kind: .speakPrompt, proving: true) },
                                context: context, maxContent: 40,
                                microLessons: (0..<20).map { insert("u\($0)", kind: .microLesson, proving: true) })
        let inserts = page.items.filter { !$0.kind.isContent }.count
        let media = page.items.filter { $0.kind.isContent }.count
        #expect(media == 40 && inserts > 0)
        #expect(Double(inserts) <= Tuning.feedMaxInsertShare * Double(media), "learning cards stay a minority")
    }

    // MARK: - Headless: the feed alone levels a learner up

    /// What a learner who answers every learning card right does with one card.
    private func answerCorrectly(_ item: FeedItem, model: FeedModel, now: Date) {
        if let lesson = item.microLesson {
            for (index, question) in lesson.items.enumerated() {
                if let typed = question.typed {
                    model.answerMicroLessonTyped(item, itemIndex: index, typed: typed.answer, now: now)
                } else {
                    model.answerMicroLesson(item, itemIndex: index, optionIndex: question.correctIndex, now: now)
                }
            }
        } else if let check = item.quickCheck {
            if let recall = check.recall {
                model.answerRecallCheck(item, typed: recall.answer, now: now)
            } else {
                model.answerQuickCheck(item, optionIndex: check.correctIndex, now: now)
            }
        } else if let sayIt = item.sayIt {
            model.recordSayItAttempt(item, transcript: sayIt.line, now: now)
        }
    }

    /// One session: load the feed, scroll `cards` cards, see each, answer what asks.
    private func scroll(_ s: AppStore, day d: Int, cards: Int, answering: Bool) async -> FeedModel {
        let when = now.addingTimeInterval(Double(d) * day + 3600)
        let model = FeedModel(store: s, sources: stubSources(prefix: "d\(d)"), seed: UInt64(100 + d))
        await model.load(now: when)
        var index = 0
        while index < model.items.count && index < cards {
            let item = model.items[index]
            model.cardDidAppear(item, now: when)
            if item.kind.isContent {
                model.playbackDidStart(now: when)
                model.playbackDidStop(now: when.addingTimeInterval(30))
                model.cardDidDisappear(item, watchedSeconds: 30, now: when.addingTimeInterval(30))
            } else if answering {
                answerCorrectly(item, model: model, now: when)
            }
            index += 1
            await model.loadMoreIfNeeded(currentIndex: index, now: when)
        }
        model.flushWatchCredit(now: when.addingTimeInterval(60))
        return model
    }

    private let feedBand = ["present-er-verbs", "definite-articles", "everyday-vocab", "guttural-r"]

    @Test func aLearnerWhoOnlyUsesTheFeedLevelsUp() async throws {
        let s = store(feedBand)
        let counted = try #require(s.authoredConceptsByBand[.A1])
        #expect(counted == ["present-er-verbs", "definite-articles", "everyday-vocab"], "pronunciation is not required (D8)")
        #expect(s.certifiedLevel == .A1)

        var leveledOnDay: Int? = nil
        var learningCards = 0, mediaCards = 0
        for d in 0..<10 where leveledOnDay == nil {
            let model = await scroll(s, day: d, cards: 60, answering: true)
            learningCards += model.items.prefix(60).filter { !$0.kind.isContent && $0.kind != .today }.count
            mediaCards += model.items.prefix(60).filter { $0.kind.isContent }.count
            if s.certifiedLevel == .A2 { leveledOnDay = d }
        }
        let leveled = try #require(leveledOnDay, "a feed-only learner must be able to level up")
        print("=== feed-only learner: A1 → A2 on day \(leveled + 1), \(learningCards) learning cards among \(mediaCards) media cards ===")
        #expect(leveled >= 1, "mastery takes two different days")
        #expect(s.certifiedLevel == .A2)
        #expect(s.pendingLevelUp?.from == .A1 && s.pendingLevelUp?.to == .A2)
        for id in counted {
            let concept = try #require(s.concept(id))
            #expect(concept.isProvenMastered, "\(id): \(MasteryRule.needs(concept))")
            #expect(concept.proof.correctDays.count >= Tuning.masteryProofMinDays)
        }
        #expect(s.concept("present-er-verbs")?.proof.has(.productive) == true)
        // No lesson ever ran: the feed was the whole path.
        #expect(s.fullLessonPasses.isEmpty && s.sessionIndex == 0 && s.selectionLog.entries.isEmpty)
        #expect(Double(learningCards) <= Tuning.feedMaxInsertShare * Double(mediaCards),
                "and it stayed mostly media while doing it")
    }

    @Test func watchingAloneNeverMastersAnything() async {
        let s = store(feedBand)
        let before = s.concepts
        for d in 0..<10 {
            _ = await scroll(s, day: d, cards: 60, answering: false)
        }
        #expect(s.concepts.map(\.observationCount) == before.map(\.observationCount), "no concept evidence at all")
        #expect(s.concepts.allSatisfy { $0.proof.isEmpty && !$0.isProvenMastered })
        #expect(s.provenConceptIds.isEmpty && s.certifiedLevel == .A1 && s.pendingLevelUp == nil)
        #expect(s.totalMinutes(.watching) > 0, "the watching itself was credited")
    }
}
