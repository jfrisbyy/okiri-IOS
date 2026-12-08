//
//  FeedPassTwoTests.swift
//  FluentFrenchIOSTests
//
//  The feed engine's pass-2 additions: the Today card pinned first, micro
//  lessons recorded through the lesson evidence API, progress cards, the insert
//  cap that keeps For you mostly media, the shadowing scorer, YouTube safe
//  content, and the on-device page cache. Every word here is synthetic
//  ("Alpha w w."), never French a learner would see.
//

import Foundation
import Testing
@testable import FluentFrenchIOS

@MainActor
struct FeedPassTwoTests {
    private let now = EngineFixtures.now

    // MARK: - Fixtures

    private func news(_ id: String, creator: String? = nil, level: CEFRLevel? = .A2) -> FeedItem {
        FeedItem(id: "news:\(id)", kind: .news, topic: .news, level: level, title: "t-\(id)",
                 source: FeedSource(creator: creator ?? "outlet-\(id)", platform: .news, url: nil))
    }

    private func insert(_ id: String, kind: FeedKind) -> FeedItem {
        FeedItem(id: "\(kind.rawValue):\(id)", kind: kind, topic: .learning, level: nil, title: "t-\(id)",
                 source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil))
    }

    private func context(taste: FeedTaste = FeedTaste()) -> FeedRankContext {
        FeedRankContext(level: .A2, taste: taste, now: now, watchingUnlocked: true, language: .french)
    }

    private func stubSources(pages: [[FeedItem]]) -> FeedSources {
        FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                batch.items = request.page < pages.count ? pages[request.page] : []
                return batch
            },
            transcript: { _ in .noCaptions }
        )
    }

    private func newsPage(_ prefix: String, count: Int) -> [FeedItem] {
        (0..<count).map { news("\(prefix)\($0)") }
    }

    /// A learning concept with `count` authored (Foundation) items, the last one
    /// with some evidence so it is asked at recall level.
    private func microStore(count: Int = 5) -> AppStore {
        var gaps: [GapItem] = (0..<count).map { i in
            var g = EngineFixtures.gap("c1-\(i)", concept: "c1", due: now)
            g.fsrs = EngineFixtures.freshFsrs(at: now)
            return g
        }
        gaps[count - 1].reviewCount = 2
        gaps[count - 1].consecutiveCorrect = 1
        return EngineFixtures.store(concepts: [EngineFixtures.learning("c1", mastery: 0.5)], gaps: gaps)
    }

    private func syntheticTeaching(_ conceptId: String) -> FoundationTeachingContent? {
        FoundationTeachingContent(rule: "Synthetic rule for \(conceptId).",
                                  examples: [FoundationExampleContent(fr: "c1-0-fr example", en: "leaks"),
                                             FoundationExampleContent(fr: "Alpha w w.", en: "Alpha.")],
                                  commonMistake: "Synthetic mistake.")
    }

    // MARK: - Kinds and taste

    @Test func todayIsNeverHiddenAndTheToggleListLeavesItOut() throws {
        #expect(!FeedKind.today.isHideable && !FeedKind.hideableCases.contains(.today))
        #expect(FeedKind.hideableCases.contains(.microLesson) && FeedKind.hideableCases.contains(.progress))
        #expect([FeedKind.today, .microLesson, .progress].allSatisfy { !$0.isContent && !$0.isVideo })
        var taste = FeedTaste()
        taste.hiddenKinds = [.today, .microLesson]
        #expect(!taste.isHidden(.today) && taste.isHidden(.microLesson))
        #expect(taste.allows(insert("d", kind: .today)))

        let data = Data(#"{"hiddenKinds":["today","progress"],"levelBaseline":"A2"}"#.utf8)
        let decoded = try JSONDecoder().decode(FeedTaste.self, from: data)
        #expect(decoded.hiddenKinds == [.progress], "a stored 'today' toggle is dropped")
        #expect(decoded.levelBaseline == .A2)
        let foreign = try JSONDecoder().decode(FeedTaste.self, from: Data(#"{"levelBaseline":"Z9"}"#.utf8))
        #expect(foreign.levelBaseline == nil)
        let round = try JSONDecoder().decode(FeedTaste.self, from: JSONEncoder().encode(decoded))
        #expect(round == decoded)
        var reset = decoded
        reset.reset()
        #expect(reset.levelBaseline == .A2, "reset keeps the level baseline")
    }

    // MARK: - Ranker

    @Test func todayIsPinnedFirstOncePerFeed() {
        let today = insert("day", kind: .today)
        var taste = FeedTaste()
        taste.hiddenKinds = [.today]
        taste.markSeen(today.id)
        var ranker = FeedRanker(seed: 1)
        let first = ranker.compose(candidates: newsPage("a", count: 6), quickChecks: [], speakPrompts: [],
                                   context: context(taste: taste), today: today)
        #expect(first.items.first?.id == today.id, "pinned first, even when seen")
        #expect(first.items.filter { $0.kind == .today }.count == 1)
        #expect(first.cadence.todayPlaced)
        let second = ranker.compose(candidates: newsPage("b", count: 6), quickChecks: [], speakPrompts: [],
                                    context: context(taste: taste), cadence: first.cadence, today: today)
        #expect(!second.items.contains { $0.kind == .today }, "one Today card per feed")
    }

    @Test func microLessonsAndProgressFollowTheirCadenceAndTheFeedStaysMostlyMedia() {
        let candidates = newsPage("n", count: 30)
        let micro = (0..<6).map { insert("m\($0)", kind: .microLesson) }
        let progress = (0..<6).map { insert("p\($0)", kind: .progress) }
        let checks = (0..<6).map { insert("q\($0)", kind: .quickCheck) }
        let prompts = (0..<6).map { insert("s\($0)", kind: .speakPrompt) }
        var ranker = FeedRanker(seed: 2)
        let page = ranker.compose(candidates: candidates, quickChecks: checks, speakPrompts: prompts,
                                  context: context(), maxContent: 30, today: insert("day", kind: .today),
                                  microLessons: micro, progress: progress)
        var content = 0, inserts = 0, sinceMicro = 0, sinceProgress = 0
        var previousWasInsert = false
        for item in page.items where item.kind != .today {
            if item.kind.isContent {
                content += 1; sinceMicro += 1; sinceProgress += 1
                previousWasInsert = false
                continue
            }
            #expect(!previousWasInsert, "at most one insert after a content card")
            previousWasInsert = true
            inserts += 1
            #expect(Double(inserts) <= Tuning.feedMaxInsertShare * Double(content), "inserts stay under the cap")
            if item.kind == .microLesson {
                #expect(sinceMicro >= Tuning.feedMicroLessonEvery)
                sinceMicro = 0
            }
            if item.kind == .progress {
                #expect(sinceProgress >= Tuning.feedProgressEvery)
                sinceProgress = 0
            }
        }
        #expect(content == 30)
        #expect(inserts < content, "never the majority")
        #expect(page.items.contains { $0.kind == .microLesson })
        #expect(page.items.contains { $0.kind == .progress })
        #expect(page.cadence.contentCards == 30 && page.cadence.insertCards == inserts)
    }

    @Test func seenProgressNeverReturnsAndHiddenPracticeKindsStayOut() {
        let candidates = newsPage("n", count: 24)
        let progress = [insert("p0", kind: .progress), insert("p1", kind: .progress)]
        var taste = FeedTaste()
        taste.markSeen(progress[0].id)
        var ranker = FeedRanker(seed: 3)
        let page = ranker.compose(candidates: candidates, quickChecks: [], speakPrompts: [],
                                  context: context(taste: taste), maxContent: 24, progress: progress)
        #expect(!page.items.contains { $0.id == progress[0].id }, "a seen progress card never comes back")
        #expect(page.items.contains { $0.id == progress[1].id })

        var hidden = FeedTaste()
        hidden.hiddenKinds = [.microLesson, .progress]
        var ranker2 = FeedRanker(seed: 4)
        let quiet = ranker2.compose(candidates: candidates, quickChecks: [], speakPrompts: [],
                                    context: context(taste: hidden), maxContent: 24,
                                    microLessons: [insert("m", kind: .microLesson)], progress: progress)
        #expect(quiet.items.allSatisfy { $0.kind.isContent })
    }

    // MARK: - Today and progress rules

    private func snapshot(mastered: [FeedMasteredConcept] = [], saved: Int = 0, learned: Int = 0,
                          streak: Int = 0, day: Int = 0, level: CEFRLevel = .A1) -> FeedPracticeSnapshot {
        var s = FeedPracticeSnapshot(now: now, dayKey: "d", dayNumber: day)
        s.masteredConcepts = mastered
        s.wordsSavedThisWeek = saved
        s.wordsLearnedThisWeek = learned
        s.streak = streak
        s.level = level
        s.weekKey = "2027-W03"
        return s
    }

    @Test func todaysHighlightLeadsWithANewMasteryAndOtherwiseRotatesDaily() {
        let fresh = FeedMasteredConcept(id: "c1", name: "Concept c1", lastTestedAt: now.addingTimeInterval(-3600))
        let old = FeedMasteredConcept(id: "c2", name: "Concept c2", lastTestedAt: now.addingTimeInterval(-30 * 86_400))
        #expect(FeedPractice.highlight(snapshot(mastered: [fresh, old], saved: 4, day: 7)) == .conceptMastered(name: "Concept c1"))
        #expect(FeedPractice.highlight(snapshot()) == nil, "nothing to celebrate yet")

        let base = snapshot(mastered: [old], saved: 4, learned: 2, streak: 3)
        let week = (0..<4).compactMap { day -> FeedTodayHighlight? in
            var s = base
            s.dayNumber = day
            return FeedPractice.highlight(s)
        }
        #expect(Set(week).count == 4, "four candidates, a different one each day")
        #expect(week.contains(.streak(days: 3)) && week.contains(.wordsLearned(count: 2)))

        var s = base
        s.nextLessonConceptId = "c9"
        s.nextLessonTitle = "Concept c9"
        s.reviewsDue = 3
        s.levelFraction = 7
        let item = FeedPractice.todayItem(s, language: .french)
        #expect(item.kind == .today && item.id == "today:d" && item.topic == .learning)
        let today = item.today
        #expect(today?.hasNextLesson == true && today?.nextLessonTitle == "Concept c9" && today?.hasReviews == true)
        #expect(today?.levelFraction == 1, "the ring is clamped")
    }

    @Test func progressMomentsAreLevelUpsRecentMasteryAndABusyWeek() {
        let recent = FeedMasteredConcept(id: "c1", name: "Concept c1", lastTestedAt: now.addingTimeInterval(-86_400))
        let old = FeedMasteredConcept(id: "c2", name: "Concept c2",
                                      lastTestedAt: now.addingTimeInterval(-Double(Tuning.feedProgressMasteredDays + 1) * 86_400))
        let s = snapshot(mastered: [recent, old], saved: Tuning.feedProgressWeekMinWords, learned: 0, level: .A2)
        let moments = FeedPractice.progressMoments(s, levelBaseline: .A1)
        #expect(moments == [.levelUp(.A2), .conceptMastered(conceptId: "c1", name: "Concept c1"),
                            .week(saved: Tuning.feedProgressWeekMinWords, learned: 0)])
        #expect(!FeedPractice.progressMoments(s, levelBaseline: .A2).contains(.levelUp(.A2)))
        #expect(!FeedPractice.progressMoments(s, levelBaseline: nil).contains(.levelUp(.A2)), "no baseline yet: nothing to compare")
        let quiet = snapshot(saved: Tuning.feedProgressWeekMinWords - 1)
        #expect(FeedPractice.progressMoments(quiet, levelBaseline: .A1).isEmpty)

        let items = FeedPractice.progressItems(s, levelBaseline: .A1, language: .french)
        #expect(items.map { $0.id } == ["progress:level:A2", "progress:mastered:c1", "progress:week:2027-W03"])
        #expect(items.allSatisfy { $0.kind == .progress && $0.progress != nil && !($0.progress?.detail.isEmpty ?? true) })
    }

    // MARK: - Micro lessons

    @Test func microLessonsComeFromTheSelectorWithTheConceptsAuthoredItems() throws {
        let store = microStore()
        var rng = LessonRandom(seed: 5)
        let lessons = store.feedMicroLessons(limit: 3, now: now, teaching: syntheticTeaching, rng: &rng)
        let lesson = try #require(lessons.first)
        #expect(lesson.conceptId == "c1" && lesson.conceptName == "Concept c1")
        #expect(lesson.rule == "Synthetic rule for c1.")
        #expect(lesson.exampleFrench == "Alpha w w.", "an example printing an asked item is withheld")
        #expect(lesson.commonMistake == "Synthetic mistake.")
        #expect(lesson.items.count >= Tuning.feedMicroLessonMinItems && lesson.items.count <= Tuning.feedMicroLessonMaxItems)
        let gapIds = Set(store.gaps.map { $0.id })
        for item in lesson.items {
            #expect(gapIds.contains(item.gapId))
            if let typed = item.typed {
                // D6: the lesson ends on one typed recall item (fill-blank or translation).
                #expect(item.kind == .fillBlank || item.kind == .translation)
                #expect(typed.gapId == item.gapId && item.options.isEmpty)
            } else {
                #expect(item.kind == .multipleChoice || item.kind == .trueFalse, "tap formats otherwise")
                #expect(item.options.indices.contains(item.correctIndex))
            }
        }
        #expect(lesson.items.filter(\.isTyped).count == Tuning.feedMicroLessonRecallItems)
        #expect(lesson.items.first?.isTyped == false && lesson.items.last?.isTyped == true)
        let recall = try #require(lesson.items.first { $0.gapId == "c1-4" })
        #expect(recall.kind == .trueFalse && recall.options == ["True", "False"], "an item with evidence is asked at recall")
        let mc = try #require(lesson.items.first { $0.kind == .multipleChoice })
        let gap = try #require(store.gaps.first { $0.id == mc.gapId })
        #expect(mc.options[mc.correctIndex] == gap.englishTranslation)

        // No skill card: the concept's own description is the rule.
        var rng2 = LessonRandom(seed: 5)
        let plain = store.feedMicroLessons(limit: 3, now: now, teaching: { _ in nil }, rng: &rng2)
        #expect(plain.first?.rule == "Synthetic concept c1." && plain.first?.exampleFrench == nil)

        // Too few items: no lesson.
        let thin = microStore(count: Tuning.feedMicroLessonMinItems - 1)
        var rng3 = LessonRandom(seed: 5)
        #expect(thin.feedMicroLessons(limit: 3, now: now, teaching: syntheticTeaching, rng: &rng3).isEmpty)
    }

    @Test func microLessonAnswersAreRecordedLikeLessonAnswers() async throws {
        let store = microStore()
        let model = FeedModel(store: store, sources: stubSources(pages: [newsPage("n", count: Tuning.feedPageSize)]), seed: 6)
        await model.load(now: now)
        let card = try #require(model.items.first { $0.kind == .microLesson })
        let lesson = try #require(card.microLesson)
        #expect(card.id == "micro:c1:\(store.dayKey(now))")
        // FE-12: the learning-slot planner places it (no fixed cadence); media comes first.
        let contentBefore = model.items.prefix { $0.id != card.id }.filter { $0.kind.isContent }.count
        #expect(contentBefore >= 1)

        let first = lesson.items[0]
        let before = try #require(store.gaps.first { $0.id == first.gapId })
        let observationsBefore = store.concept("c1")?.observationCount ?? 0
        #expect(model.answerMicroLesson(card, itemIndex: 0, optionIndex: first.correctIndex, now: now) == true)
        let after = try #require(store.gaps.first { $0.id == first.gapId })
        #expect(after.reviewCount == before.reviewCount + 1, "an FSRS review was written")
        #expect(after.lastReviewedAt == now)
        #expect((store.concept("c1")?.observationCount ?? 0) > observationsBefore, "mastery learns from it")
        #expect(model.answerMicroLesson(card, itemIndex: 0, optionIndex: 0, now: now) == nil, "one answer per item")
        #expect(model.microLessonChoice(for: card, itemIndex: 0) == first.correctIndex)

        let second = lesson.items[1]
        let wrong = second.options.indices.first { $0 != second.correctIndex } ?? 0
        let errorsBefore = store.errors.count
        #expect(model.answerMicroLesson(card, itemIndex: 1, optionIndex: wrong, now: now) == false)
        #expect(store.errors.count == errorsBefore + 1, "a miss is logged as a lesson logs it")
        let score = model.microLessonScore(for: card)
        #expect(score.correct == 1 && score.answered == 2 && score.total == lesson.items.count && !score.isFinished)
        #expect(model.answerMicroLesson(card, itemIndex: 99, optionIndex: 0, now: now) == nil)
        #expect(model.answerMicroLesson(news("x"), itemIndex: 0, optionIndex: 0, now: now) == nil)
        #expect(store.practisedOn(now), "a micro lesson counts the day toward the streak")
    }

    @Test func quickChecksStayCasualButCountTheDay() async throws {
        var gaps = ["a", "b", "c"].map { id -> GapItem in
            var g = EngineFixtures.gap(id, concept: nil, sourceType: .reading)
            g.englishTranslation = "m-\(id)"
            return g
        }
        gaps[0].reviewCount = 0
        let store = EngineFixtures.store()
        store.gaps = gaps
        let model = FeedModel(store: store, sources: stubSources(pages: [newsPage("q", count: Tuning.feedPageSize)]), seed: 11)
        await model.load(now: now)
        let card = try #require(model.items.first { $0.kind == .quickCheck })
        let check = try #require(card.quickCheck)
        let before = store.gaps
        #expect(!store.practisedOn(now))
        #expect(model.answerQuickCheck(card, optionIndex: check.correctIndex, now: now) == true)
        #expect(store.gaps == before, "no review is written")
        #expect(store.practisedOn(now), "but the day counts toward the streak")
    }

    // MARK: - FeedModel: Today and baseline

    @Test func theFeedOpensOnTodayAndKeepsExactlyOne() async throws {
        let store = EngineFixtures.store()
        let pages = [newsPage("a", count: Tuning.feedPageSize), newsPage("b", count: Tuning.feedPageSize)]
        let model = FeedModel(store: store, sources: stubSources(pages: pages), seed: 7)
        await model.load(now: now)
        let first = try #require(model.items.first)
        #expect(first.kind == .today && first.id == "today:\(store.dayKey(now))")
        #expect(model.today == first.today)
        await model.loadMoreIfNeeded(currentIndex: model.items.count - 1, now: now)
        #expect(model.items.filter { $0.kind == .today }.count == 1)
        model.setHidden(.today, true)
        #expect(!model.isHidden(.today) && model.items.first?.kind == .today)
        #expect(store.feedTaste.levelBaseline == store.certifiedLevel, "the first load sets the level baseline")
        await model.refresh(now: now)
        #expect(model.items.first?.kind == .today && model.items.filter { $0.kind == .today }.count == 1)
    }

    @Test func aLevelUpCardMovesTheBaselineWhenSeen() {
        let store = EngineFixtures.store()
        let model = FeedModel(store: store, sources: stubSources(pages: []), seed: 8)
        let card = FeedPractice.progressItems(snapshot(level: .B1), levelBaseline: .A1, language: .french)[0]
        model.cardDidAppear(card, now: now)
        #expect(store.feedTaste.levelBaseline == .B1)
        #expect(store.feedTaste.hasSeen("progress:level:B1"))
    }

    // MARK: - Shadowing

    @Test func shadowingIgnoresAccentsCasePunctuationAndElisionSpelling() {
        let exact = ShadowingScorer.score(attempt: "alpha beta, gamma", target: "Alpha bêta gamma !")
        #expect(exact.score == 1 && exact.band == .match && exact.missedWords.isEmpty)
        #expect(exact.words.map { $0.text } == ["Alpha", "bêta", "gamma", "!"])
        #expect(exact.words.last?.isScored == false, "a bare mark is shown, never scored")
        let elided = ShadowingScorer.score(attempt: "l alpha est ce", target: "L’alpha est-ce")
        #expect(elided.score == 1)
        let joined = ShadowingScorer.score(attempt: "l'alpha est-ce", target: "L alpha est ce")
        #expect(joined.score == 1)
    }

    @Test func shadowingScoresMissedAndExtraWords() {
        let half = ShadowingScorer.score(attempt: "alpha gamma", target: "Alpha beta gamma delta.")
        #expect(half.score == 0.5 && half.band == .close)
        #expect(half.missedWords == ["beta", "delta."] && half.matchedWords == ["Alpha", "gamma"])
        let padded = ShadowingScorer.score(attempt: "alpha beta gamma delta", target: "Alpha beta")
        #expect(padded.score == 0.5 && padded.extraWords == ["gamma", "delta"])
        let swapped = ShadowingScorer.score(attempt: "beta alpha", target: "alpha beta")
        #expect(swapped.score == 0.5, "order matters")
        let silent = ShadowingScorer.score(attempt: "  ", target: "Alpha beta")
        #expect(silent.score == 0 && silent.band == .tryAgain && silent.missedWords == ["Alpha", "beta"])
        #expect(ShadowingScorer.score(attempt: "alpha", target: "").score == 0)
        #expect(ShadowingBand.band(for: Tuning.shadowingGoodScore) == .match)
        #expect(ShadowingBand.band(for: Tuning.shadowingFairScore) == .close)
        #expect(half.percent == 50)
    }

    // MARK: - Safe content

    @Test func searchesAreSafeAndAgeRestrictedVideosNeverDecode() throws {
        #expect(YouTubeService.safeSearch == Tuning.feedSafeSearch)
        let url = try #require(YouTubeService.searchURL(query: "q", videoDuration: "short", regionCode: "FR",
                                                       relevanceLanguage: "fr", maxResults: 5))
        let query = Dictionary(uniqueKeysWithValues: (URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems ?? [])
            .map { ($0.name, $0.value ?? "") })
        #expect(query["safeSearch"] == "strict")
        let chart = try #require(YouTubeService.chartURL(categoryId: nil, regionCode: "FR", maxResults: 5, pageToken: nil))
        #expect(chart.absoluteString.contains("contentDetails"), "the rating comes with contentDetails")

        let data = Data("""
        {"items":[
          {"id":"aaaaaaaaaa1","snippet":{"title":"Open","channelTitle":"A","defaultAudioLanguage":"fr"},
           "contentDetails":{"duration":"PT40S","contentRating":{}}},
          {"id":"aaaaaaaaaa2","snippet":{"title":"Adult","channelTitle":"B","defaultAudioLanguage":"fr"},
           "contentDetails":{"duration":"PT40S","contentRating":{"ytRating":"ytAgeRestricted"}}},
          {"id":"aaaaaaaaaa3","snippet":{"title":"Unrated","channelTitle":"C","defaultAudioLanguage":"fr"},
           "contentDetails":{"duration":"PT40S"}}
        ]}
        """.utf8)
        let page = try YouTubeService.decodePage(data)
        #expect(page.videos.map { $0.title } == ["Open", "Unrated"], "the age-restricted video is skipped")
        let items = FeedSourceService.items(from: page.videos, language: .french, fallbackTopic: nil)
        #expect(!items.contains { $0.title == "Adult" })
    }

    // MARK: - Device cache

    private func video(_ id: String) -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        return FeedItem(id: "yt:\(videoId)", kind: .clip, topic: .music, level: nil, title: "t-\(id)",
                        source: FeedSource(creator: "c-\(id)", platform: .youtube, url: "u"),
                        publishedAt: now,
                        video: FeedVideo(videoId: videoId, durationSeconds: 600, clipStart: 40, clipEnd: 80,
                                         isShort: false, thumbnailUrl: "th", isTargetLanguageAudio: true,
                                         requiresTargetTranscript: false))
    }

    @Test func theCacheKeepsOnlyContentCardsAndRoundTrips() throws {
        let articles = FeedSourceService.items(from: NewsService.curated(for: .all)).prefix(2)
        let mixed = [insert("day", kind: .today), video("v1")] + articles + [insert("q", kind: .quickCheck)]
        let snapshot = FeedCacheRules.snapshot(items: Array(mixed), from: 0, language: .french, now: now)
        #expect(snapshot.cards.count == 3, "Today and practice cards are rebuilt, never cached")
        let decoded = try JSONDecoder().decode(FeedCacheSnapshot.self, from: JSONEncoder().encode(snapshot))
        let restored = FeedCacheRules.items(from: decoded, language: .french, now: now.addingTimeInterval(60))
        #expect(restored == [video("v1")] + Array(articles), "cards come back exactly, clip window and article included")
        #expect(FeedCacheRules.snapshot(items: Array(mixed), from: 2, language: .french, now: now).cards.count == 2,
                "only from the card on screen onward")

        let stale = now.addingTimeInterval(Tuning.feedCacheMaxAgeHours * 3600 + 1)
        #expect(FeedCacheRules.items(from: decoded, language: .french, now: stale).isEmpty)
        var foreign = decoded
        foreign.languageCode = "xx"
        #expect(FeedCacheRules.items(from: foreign, language: .french, now: now).isEmpty)

        let messy = Data("""
        {"savedAt":\(now.timeIntervalSinceReferenceDate),"languageCode":"fr","cards":[
          {"id":"yt:bad","kind":"short","topic":"music","title":"x","creator":"c","platform":"youtube",
           "video":{"videoId":"bad id","durationSeconds":30,"isShort":true,"thumbnailUrl":"",
                    "isTargetLanguageAudio":true,"requiresTargetTranscript":false}},
          {"id":"weird","kind":"hologram"},
          {"id":"news:n","kind":"news","topic":"news","title":"x","creator":"c","platform":"news"}
        ]}
        """.utf8)
        let tolerant = try JSONDecoder().decode(FeedCacheSnapshot.self, from: messy)
        #expect(tolerant.cards.count == 2, "an undecodable card is dropped, not the page")
        #expect(FeedCacheRules.items(from: tolerant, language: .french, now: now).isEmpty,
                "a bad video id or a news card with no article never shows")
    }

    @Test func aRelaunchShowsTheCachedPageAndRefreshesBehindIt() async throws {
        let scratch = ScratchDefaults()
        let store = AppStore(persistence: scratch.defaults)
        // Real news cards carry their article (a news card without one is never cached back).
        // One curated story: the curated stories share one outlet, and FE-12 never relaxes
        // creator spacing to fill a page.
        let firstPage = [video("cache1"), video("cache2")]
            + Array(FeedSourceService.items(from: NewsService.curated(for: .all)).prefix(1))
        let model = FeedModel(store: store, sources: stubSources(pages: [firstPage]), seed: 9)
        await model.load(now: now)
        #expect(scratch.defaults.data(forKey: FeedCache.defaultsKey) != nil, "the page is cached")
        #expect(store.localUpdatedAt == nil, "caching never bumps the sync clock")

        let relaunched = AppStore(persistence: scratch.defaults)
        let freshPage = [news("fresh1"), news("fresh2")]
        let next = FeedModel(store: relaunched, sources: stubSources(pages: [freshPage]), seed: 10)
        await next.load(now: now.addingTimeInterval(3600))
        #expect(next.items.first?.kind == .today)
        let ids = next.items.filter { $0.kind.isContent }.map { $0.id }
        #expect(Set(ids).isSuperset(of: firstPage.map { $0.id }), "cached cards show at once")
        #expect(Set(ids).isSuperset(of: freshPage.map { $0.id }), "the fresh page joins behind them")
        #expect(next.item(id: firstPage[0].id)?.video?.clipWindow == ClipWindow(start: 40, end: 80))
        #expect(!next.isShowingCachedPage)

        await next.refresh(now: now.addingTimeInterval(3600))
        #expect(!next.items.contains { $0.id == firstPage[0].id }, "pull to refresh skips the cache")

        relaunched.clearForSignOut()
        #expect(scratch.defaults.data(forKey: FeedCache.defaultsKey) == nil, "sign-out wipes the cached page")
        #expect(EngineFixtures.store().feedCache.load(language: .french, now: now).isEmpty, "an in-memory store caches nothing")
    }
}
