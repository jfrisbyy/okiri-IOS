//
//  LibraryTests.swift
//  OkiriTests
//
//  Redesign pass 2 — the Library (words, phrases, concepts, saved clips), the
//  swipe review over the existing scheduling, and the lesson's level moment
//  (Services/LibraryModel.swift).
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct LibraryTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day

    private func card(_ id: String, french: String? = nil, concept: String? = nil,
                      category: GapCategory = .vocabulary, source: SourceType = .foundation,
                      reviews: Int = 0, due: Date? = nil, correct: Int = 0,
                      mastered: Date? = nil) -> GapItem {
        var g = EngineFixtures.gap(id, concept: concept, category: category, due: due ?? now,
                                   consecutiveCorrect: correct, reviewCount: reviews,
                                   mastered: mastered, sourceType: source)
        if let french { g.frenchWord = french }
        return g
    }

    @Test func sourceOriginalAndExcerptRestoreDistinctBookmarks() throws {
        let scratch = ScratchDefaults()
        let store = AppStore(persistence: scratch.defaults)
        let access = store.personalLibraryAccess
        let ref = SourceRef(kind: .video, id: "UCabcdefghijklmnopqrstuv", platform: .youtube, name: "Test source")
        let video = YTVideo(videoId: "Source00001", title: "Test episode", channel: ref.name, thumbnailUrl: "",
                            durationSeconds: 100, views: 0)
        let original = SourcePlayTarget(video: video, startAt: nil, needsFirstPlay: false, channelId: ref.id)
        let moment = SourcePlayTarget(video: video, startAt: 12, needsFirstPlay: false, channelId: ref.id,
                                      moment: ClipWindow(start: 12, end: 25))
        #expect(store.saveSourceVideo(original, source: ref, access: access, now: now))
        #expect(store.saveSourceVideo(moment, source: ref, access: access, now: now))
        #expect(store.saveSourceVideo(moment, source: ref, access: access, now: now))
        #expect(!store.saveSourceVideo(original, source: ref, access: store.libraryAccess(in: .classroom(id: "class")), now: now))
        store.flush()

        let restored = AppStore(persistence: scratch.defaults)
        #expect(restored.savedFeedItems.count == 2)
        let excerpt = try #require(restored.savedFeedItems.first { $0.videoWindow != nil })
        let full = try #require(restored.savedFeedItems.first { $0.videoWindow == nil })
        #expect(excerpt.id != full.id)
        #expect(excerpt.videoId == full.videoId)
        #expect(excerpt.sourcePageRef == ref)
        #expect(excerpt.checksSourceEntryOnOpen == true)
        #expect(excerpt.videoWindow == moment.moment)
        guard case .video(_, startAt: let excerptStart) = SavedClipDestination.of(excerpt),
              case .video(_, startAt: let fullStart) = SavedClipDestination.of(full) else {
            Issue.record("Expected both bookmarks to retain their provider destination.")
            return
        }
        #expect(excerptStart == 12)
        #expect(fullStart == nil)
    }

    // MARK: Words and phrases

    @Test func theLibraryHoldsOnlyCardsTheLearnerHasMet() {
        let seeded = card("seeded")                                   // never asked
        let asked = card("asked", reviews: 1)                         // a lesson asked it
        let saved = card("saved", source: .reading)                   // saved by the learner
        var probe = card("probe", source: .reading)
        probe.isProbe = true
        #expect(!LibraryCatalog.hasMet(seeded), "untaught curriculum is not the learner's yet")
        #expect(LibraryCatalog.hasMet(asked))
        #expect(LibraryCatalog.hasMet(saved), "a capture is in the Library before any review")
        #expect(!LibraryCatalog.hasMet(probe), "probes are never cards")
    }

    @Test func multiWordCardsArePhrasesAndTheRestAreWords() {
        let gaps = [card("a", french: "chat", source: .reading),
                    card("b", french: "  il y a  ", source: .reading),
                    card("c", french: "ça marche bien", source: .speech),
                    card("d", french: "maison")]                       // seeded, unmet
        #expect(LibraryCatalog.isPhrase("il y a") && !LibraryCatalog.isPhrase(" chat "))
        #expect(LibraryCatalog.cards(gaps, in: .words).map(\.id) == ["a"])
        #expect(LibraryCatalog.cards(gaps, in: .phrases).map(\.id) == ["b", "c"])
        #expect(LibraryCatalog.cards(gaps, in: .concepts).isEmpty && LibraryCatalog.cards(gaps, in: .clips).isEmpty)
    }

    @Test func categoryChipsFollowTheTaxonomyAndCount() {
        let gaps = [card("a", category: .register, source: .reading),
                    card("b", category: .vocabulary, source: .reading),
                    card("c", category: .register, source: .reading)]
        #expect(LibraryCatalog.categories(in: gaps) == [.vocabulary, .register])
        #expect(LibraryCatalog.counts(gaps) == [.register: 2, .vocabulary: 1])
        #expect(LibraryCatalog.filter(gaps, category: .register).map(\.id) == ["a", "c"])
        #expect(LibraryCatalog.filter(gaps, category: nil).count == 3)
    }

    // MARK: Concepts

    @Test func conceptsAreTheAuthoredOnesBandByBandWithStateAndPass() {
        let concepts = [
            EngineFixtures.concept("b1-skill", level: .B1),
            EngineFixtures.learning("a2-skill", mastery: 0.5, level: .A2),
            EngineFixtures.provenMastered("a1-second", level: .A1, prerequisites: ["a1-first"]),
            EngineFixtures.concept("a1-first", level: .A1),
            EngineFixtures.concept("unauthored", level: .A1),
            EngineFixtures.concept("a1-first", level: .A2),               // listed twice: first band wins
        ]
        let rows = LibraryCatalog.concepts(concepts, teachable: ["b1-skill", "a2-skill", "a1-second", "a1-first"],
                                           passed: ["a1-second"], metCards: ["a2-skill": 3])
        #expect(rows.map(\.id) == ["a1-first", "a1-second", "a2-skill", "b1-skill"],
                "authored only, each once, by band, prerequisites first")
        let second = rows[1], learning = rows[2], untouched = rows[0]
        #expect(second.status == .mastered && second.passedFullLesson)
        #expect(second.statusLine == "Mastered · Full lesson passed")
        #expect(learning.status == .learning && !learning.passedFullLesson && learning.metCards == 3)
        #expect(abs(learning.mastery - 0.5) < 0.0001)
        #expect(untouched.status == .notStarted && untouched.mastery == 0, "no evidence reads as zero, not the prior")
        #expect(LibraryCatalog.filter(rows, by: .passed).map(\.id) == ["a1-second"])
        #expect(LibraryCatalog.filter(rows, by: .notStarted).map(\.id) == ["a1-first", "b1-skill"])
        #expect(LibraryCatalog.filter(rows, by: .all).count == 4)
        #expect(second.spoken.contains("A1") && second.spoken.contains("Full lesson passed"))
    }

    @Test func metCardsAreCountedPerConcept() {
        let gaps = [card("a", concept: "neg", reviews: 2), card("b", concept: "neg"),
                    card("c", concept: "neg", source: .reading), card("d", concept: nil, source: .reading)]
        #expect(LibraryCatalog.metCardsByConcept(gaps) == ["neg": 2])
    }

    @Test func theStoreListsItsAuthoredConcepts() {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: ["negation", "questions"])
        s.completeLesson(targetConceptId: "negation", isCapstone: false, accuracy: 1, now: now)
        let rows = s.libraryConcepts
        #expect(Set(rows.map(\.id)) == ["negation", "questions"])
        #expect(rows.first { $0.id == "negation" }?.passedFullLesson == true)
        #expect(rows.first { $0.id == "questions" }?.passedFullLesson == false)
    }

    @Test func aConceptPracticesItsVisibleCards() {
        var probe = card("p", concept: "neg")
        probe.isProbe = true
        let s = EngineFixtures.store(concepts: [EngineFixtures.concept("neg")],
                                     gaps: [card("a", concept: "neg"), probe, card("b", concept: "other")])
        #expect(s.libraryPracticeIds(conceptId: "neg") == ["a"])
        #expect(s.libraryPracticeIds(conceptId: "none").isEmpty)
    }

    // MARK: Saved clips

    @Test func clipFiltersSplitVideosFromArticles() {
        let short = FeedItem(id: "yt:short", kind: .short, topic: .music, level: nil, title: "s",
                             source: FeedSource(creator: "c", platform: .youtube, url: nil))
        let news = FeedItem(id: "news:n", kind: .news, topic: .news, level: nil, title: "n",
                            source: FeedSource(creator: "o", platform: .news, url: nil))
        let saved = [SavedFeedItem(item: short, savedAt: now), SavedFeedItem(item: news, savedAt: now)]
        #expect(LibraryCatalog.clips(saved, filter: .videos).map(\.id) == ["yt:short"])
        #expect(LibraryCatalog.clips(saved, filter: .articles).map(\.id) == ["news:n"])
        #expect(LibraryCatalog.clips(saved, filter: .all).count == 2)

        let s = EngineFixtures.store()
        s.savedFeedItems = saved
        s.removeSavedClip(id: "yt:short")
        #expect(s.savedFeedItems.map(\.id) == ["news:n"])
    }

    // MARK: Swipe review — the deck

    @Test func theQueueIsDueFirstWeakestFirstAndOnlyReviewable() {
        var pending = card("pending", source: .reading)
        pending.needsTranslation = true
        let due = [card("strong", reviews: 1, correct: 3), card("weak", reviews: 1, correct: 0),
                   card("unmet"), pending, card("weak", reviews: 1)]
        let q = SwipeReviewRules.queue(due: due, ahead: [card("ahead", reviews: 1)], now: now, limit: 10)
        #expect(q.isDue && q.gapIds == ["weak", "strong"],
                "weakest first, each once; untaught and meaning-less cards are left out")
        #expect(SwipeReviewRules.queue(due: due, ahead: [], now: now, limit: 1).gapIds == ["weak"])

        let ahead = SwipeReviewRules.queue(due: [card("unmet")], ahead: [card("ahead", reviews: 1)], now: now, limit: 10)
        #expect(!ahead.isDue && ahead.gapIds == ["ahead"], "nothing due: a review ahead")
        #expect(SwipeReviewRules.queue(due: [], ahead: [], now: now, limit: 10).isEmpty)
    }

    @Test func aReleasedDragCommitsOnlyPastTheDistance() {
        let d = Tuning.swipeReviewCommitDistance
        #expect(SwipeReviewRules.verdict(dragWidth: d, predictedEndWidth: d) == .knewIt)
        #expect(SwipeReviewRules.verdict(dragWidth: -d - 1, predictedEndWidth: 0) == .again)
        #expect(SwipeReviewRules.verdict(dragWidth: d / 2, predictedEndWidth: d / 2) == nil)
        #expect(SwipeReviewRules.verdict(dragWidth: 20, predictedEndWidth: d * 2) == .knewIt, "a flick commits")
        #expect(SwipeReviewRules.verdict(dragWidth: -20, predictedEndWidth: -d * 2) == .again)
    }

    @Test func theDeckWalksItsCardsAndKeepsTheMisses() {
        var deck = SwipeReviewDeck(gapIds: ["a", "b", "c"])
        #expect(deck.currentId == "a" && deck.nextId == "b" && deck.segmentCurrent == 0 && deck.segmentFill == 0)
        #expect(deck.record(.knewIt) == "a")
        #expect(deck.record(.again) == "b")
        #expect(deck.currentId == "c" && deck.nextId == nil && deck.segmentCurrent == 2)
        #expect(deck.record(.again) == "c")
        #expect(deck.isFinished && deck.currentId == nil && deck.segmentFill == 1 && deck.segmentCurrent == 2)
        #expect(deck.record(.knewIt) == nil, "a finished deck books nothing")
        #expect(deck.knewCount == 1 && deck.againCount == 2 && deck.againIds == ["b", "c"])
        #expect(SwipeReviewDeck(gapIds: []).isFinished)
    }

    // MARK: Swipe review — the store

    @Test func aSwipeBooksThroughTheExistingSchedule() throws {
        let concept = EngineFixtures.mastered("neg")
        let s = EngineFixtures.store(concepts: [concept],
                                     gaps: [card("k", concept: "neg", reviews: 1, due: now - day),
                                            card("x", concept: "neg", reviews: 1, due: now - day, correct: 2)])
        let checkIns = s.checkInHistory
        s.recordSwipeReview(gapId: "k", verdict: .knewIt, now: now)
        s.recordSwipeReview(gapId: "x", verdict: .again, now: now)
        let knew = try #require(s.gaps.first { $0.id == "k" })
        let again = try #require(s.gaps.first { $0.id == "x" })
        #expect(knew.reviewCount == 2 && knew.consecutiveCorrect == 1 && knew.nextReviewAt > now)
        #expect(again.reviewCount == 2 && again.consecutiveCorrect == 0)
        #expect(s.checkInHistory == checkIns, "a self-judged card never stands as a check-in")
        #expect(s.practisedOn(now), "a review is a streak day")
        #expect(SwipeVerdict.knewIt.grade == Tuning.swipeReviewKnewGrade && SwipeVerdict.again.grade == .again)
    }

    @Test func theStoreQueueSkipsUntaughtCurriculum() {
        let s = EngineFixtures.store(concepts: [EngineFixtures.concept("neg")],
                                     gaps: [card("seed", concept: "neg"),
                                            card("met", concept: "neg", reviews: 1),
                                            card("mine", source: .reading)])
        let q = s.swipeReviewQueue(now: now)
        #expect(q.isDue && Set(q.gapIds) == ["met", "mine"])
        #expect(s.libraryCards(.words).map(\.id).sorted() == ["met", "mine"])
    }

    @Test func namedSetsShareOneScheduleAndRemovingMembershipKeepsTheCard() throws {
        let scratch = ScratchDefaults()
        let store = AppStore(persistence: scratch.defaults)
        store.gaps = [card("shared", source: .reading), card("loose", source: .reading)]
        let first = try #require(store.createLibraryReviewSet(named: "Clips", scope: store.libraryReviewScope))
        let second = try #require(store.createLibraryReviewSet(named: "Phrases", scope: store.libraryReviewScope))
        for set in [first, second] {
            store.setLibraryReviewMembership(cardID: "shared", in: set.id, included: true)
            store.setLibraryReviewMembership(cardID: "shared", in: set.id, included: true)
        }
        #expect(store.libraryReviewSet(first.id)?.cardIDs == ["shared"])
        let queue = store.swipeReviewQueue(setID: first.id, now: now)
        #expect(queue.isDue && queue.gapIds == ["shared"])
        #expect(store.swipeReviewQueue(setID: second.id, now: now).isDue)
        #expect(store.recordSwipeReview(gapId: "shared", in: queue, verdict: .knewIt, now: now))
        let shared = try #require(store.gaps.first { $0.id == "shared" })
        #expect(shared.reviewCount == 1 && shared.nextReviewAt > now)
        #expect(!store.swipeReviewQueue(setID: second.id, now: now).isDue)
        let otherQueue = store.swipeReviewQueue(setID: second.id, now: shared.nextReviewAt)
        #expect(otherQueue.isDue && otherQueue.gapIds == ["shared"])
        #expect(store.swipeReviewCard("shared", in: otherQueue)?.nextReviewAt == shared.nextReviewAt)

        store.renameLibraryReviewSet(second.id, to: " Sentences ")
        store.setLibraryReviewMembership(cardID: "shared", in: first.id, included: false)
        #expect(!store.recordSwipeReview(gapId: "shared", in: queue, verdict: .again, now: now))
        #expect(store.swipeReviewQueue(setID: first.id, now: now).isEmpty)
        store.deleteLibraryReviewSet(first.id)
        store.flush()

        let reopened = AppStore(persistence: scratch.defaults)
        #expect(reopened.libraryReviewSets.map(\.name) == ["Sentences"])
        #expect(reopened.libraryReviewSet(second.id)?.cardIDs == ["shared"])
        #expect(reopened.gaps.first { $0.id == "shared" }?.nextReviewAt == shared.nextReviewAt)
        #expect(Set(reopened.libraryReviewCandidates.map(\.id)) == ["loose", "shared"])
        reopened.deleteLibraryReviewSet(second.id)
        #expect(reopened.libraryReviewSets.isEmpty)
        #expect(Set(reopened.swipeReviewQueue(now: shared.nextReviewAt).gapIds) == ["loose", "shared"])
    }

    @Test func namedSetsAndOldQueuesStayWithTheirLearnerAndTarget() throws {
        let scratch = ScratchDefaults()
        let store = AppStore(persistence: scratch.defaults, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        store.beginSession(userId: "synthetic-learner-a")
        store.gaps = [card("overlapping", source: .reading)]
        let first = try #require(store.createLibraryReviewSet(named: "French", scope: store.libraryReviewScope))
        store.setLibraryReviewMembership(cardID: "overlapping", in: first.id, included: true)
        let oldScope = store.libraryReviewScope
        let oldQueue = store.swipeReviewQueue(setID: first.id, now: now)
        #expect(store.switchTargetLanguage(to: "xx", now: now))
        var other = card("overlapping", source: .reading)
        other.language = "xx"
        store.gaps = [other]
        #expect(store.libraryReviewSets.isEmpty)
        #expect(store.createLibraryReviewSet(named: "Stale", scope: oldScope) == nil)
        #expect(!store.recordSwipeReview(gapId: "overlapping", in: oldQueue, verdict: .again, now: now))
        #expect(store.gaps.first?.reviewCount == 0)
        let second = try #require(store.createLibraryReviewSet(named: "Synthetic", scope: store.libraryReviewScope))
        store.setLibraryReviewMembership(cardID: "overlapping", in: second.id, included: true)

        #expect(store.switchTargetLanguage(to: "fr", now: now))
        #expect(store.libraryReviewSet(first.id)?.cardIDs == ["overlapping"])
        #expect(store.libraryReviewSet(second.id) == nil)
        #expect(store.beginSession(userId: "synthetic-learner-b"))
        store.gaps = [card("overlapping", source: .reading)]
        #expect(store.libraryReviewSets.isEmpty)
        #expect(!store.recordSwipeReview(gapId: "overlapping", in: oldQueue, verdict: .again, now: now))
        #expect(store.gaps.first?.reviewCount == 0)
    }

    @Test func applyingAnAccountSnapshotWithoutSetFieldsKeepsLocalSets() throws {
        let store = EngineFixtures.store(concepts: [], gaps: [card("shared", source: .reading)])
        let snapshot = store.makeSnapshot()
        let set = try #require(store.createLibraryReviewSet(named: "Local", scope: store.libraryReviewScope))
        store.setLibraryReviewMembership(cardID: "shared", in: set.id, included: true)
        store.apply(snapshot: snapshot)
        #expect(store.libraryReviewSet(set.id)?.cardIDs == ["shared"])
        #expect(store.swipeReviewQueue(setID: set.id, now: now).gapIds == ["shared"])
    }

    @Test func classOriginCardCanBeReviewedInPersonalSetsOnly() throws {
        let store = EngineFixtures.store(concepts: [], gaps: [])
        store.beginSession(userId: "synthetic-learner")
        let classA = ContextualCaptureScope.classroom(id: "synthetic-class-a")
        let classB = ContextualCaptureScope.classroom(id: "synthetic-class-b")
        store.maySaveContextualSelection = { selection, access in
            selection.scope == classA && access.scope == classA
        }
        let cue = ContextualCaptureSpan(cueID: "synthetic-cue", revision: "r1",
                                        sourceText: "Le banc est vert.", range: 3..<7, timestamp: 1)
        let gloss = WordGloss(term: "banc", translation: "bench", explanation: "",
                              example: "", exampleTranslation: "")
        let sense = ReviewedSense(inventoryID: "synthetic-inventory", senseID: "synthetic-seat", examples: [])
        func draft(scope: ContextualCaptureScope) throws -> CaptureDraft {
            let selection = ContextualCaptureSelection(scope: scope, targetLanguageCode: "fr",
                itemID: "synthetic-item", attributionID: "synthetic-source", spans: [cue])
            return try #require(CaptureBuilder.contextualDraft(selection: selection,
                access: store.libraryAccess(in: scope), sourceType: .listening, sourceTab: "watch",
                lookup: .gloss(gloss), reviewed: ReviewedCaptureGloss(selection: selection, gloss: gloss, sense: sense)))
        }

        guard case .saved(let card) = store.capture(try draft(scope: classA), now: now) else {
            Issue.record("The fixture-authorized class capture should save to the personal Library")
            return
        }
        guard case .rejected = store.capture(try draft(scope: classB), now: now) else {
            Issue.record("Overlapping source identities must not grant the second class access")
            return
        }
        #expect(card.contextualSelection?.scope == classA)
        let set = try #require(store.createLibraryReviewSet(named: "Private", scope: store.libraryReviewScope))
        let personal = store.personalLibraryAccess
        store.setLibraryReviewMembership(cardID: card.id, in: set.id, included: true, access: personal)
        let queue = store.swipeReviewQueue(setID: set.id, access: personal, now: now)
        #expect(queue.isDue && queue.gapIds == [card.id])

        for scope in [classA, classB] {
            let classroom = store.libraryAccess(in: scope)
            #expect(store.libraryReviewSet(set.id, access: classroom) == nil)
            #expect(store.swipeReviewQueue(setID: set.id, access: classroom, now: now).isEmpty)
            #expect(store.swipeReviewCard(card.id, in: queue, access: classroom) == nil)
            #expect(!store.recordSwipeReview(gapId: card.id, in: queue, verdict: .again, access: classroom, now: now))
            store.setLibraryReviewMembership(cardID: card.id, in: set.id, included: false, access: classroom)
            store.renameLibraryReviewSet(set.id, to: "Classroom", access: classroom)
            store.deleteLibraryReviewSet(set.id, access: classroom)
        }
        #expect(store.libraryReviewSet(set.id)?.cardIDs == [card.id])
        #expect(store.libraryReviewSet(set.id)?.name == "Private")
        #expect(store.swipeReviewCard(card.id, in: queue, access: personal)?.reviewCount == 0)
        #expect(store.recordSwipeReview(gapId: card.id, in: queue, verdict: .knewIt, access: personal, now: now))
        #expect(store.swipeReviewCard(card.id, in: queue, access: personal)?.reviewCount == 1)
    }

    // MARK: The lesson's level moment

    private func badge(_ level: CEFRLevel, passed: Int, total: Int) -> LevelRingBadge {
        LevelRingBadge.make(level: level, progress: BandProgress(level: level, mastered: passed, total: total))
    }

    @Test func theLevelMomentFollowsTheRule() {
        let up = LevelUpEvent(from: .A1, to: .A2, at: now)
        let level = LessonLevelMoment.make(levelUp: up, targetName: "Negation", wasPassed: false, isPassed: true,
                                           completed: true, isCapstone: false, badge: badge(.A2, passed: 0, total: 3))
        #expect(level?.isLevelUp == true && level?.title == "Level up! You've reached A2")
        #expect(level?.line == "You've mastered every A1 skill.")

        let passed = LessonLevelMoment.make(levelUp: nil, targetName: "Negation", wasPassed: false, isPassed: true,
                                            completed: true, isCapstone: false, badge: badge(.A1, passed: 1, total: 3))
        #expect(passed?.kind == .passed(conceptName: "Negation") && passed?.title == "Full lesson passed")
        #expect(passed?.line.contains("2 more skills to master to reach A2") == true)

        let short = LessonLevelMoment.make(levelUp: nil, targetName: "Negation", wasPassed: false, isPassed: false,
                                           completed: true, isCapstone: false, badge: badge(.A1, passed: 0, total: 3))
        #expect(short?.kind == .notYet(conceptName: "Negation"))
        #expect(short?.line.contains("\(Int((Tuning.fullLessonPassAccuracy * 100).rounded()))%") == true)

        let b = badge(.A1, passed: 1, total: 3)
        #expect(LessonLevelMoment.make(levelUp: nil, targetName: "Negation", wasPassed: true, isPassed: true,
                                       completed: true, isCapstone: false, badge: b) == nil, "passed before: nothing new")
        #expect(LessonLevelMoment.make(levelUp: nil, targetName: nil, wasPassed: false, isPassed: false,
                                       completed: true, isCapstone: false, badge: b) == nil, "a review has no target")
        #expect(LessonLevelMoment.make(levelUp: nil, targetName: "Negation", wasPassed: false, isPassed: false,
                                       completed: false, isCapstone: false, badge: b) == nil)
        #expect(LessonLevelMoment.make(levelUp: nil, targetName: "Negation", wasPassed: false, isPassed: false,
                                       completed: true, isCapstone: true, badge: b) == nil)
    }

    @Test func theIntroNoteReplacesTheHeartsRule() {
        let full = LessonLevelMoment.introNote(isCapstone: false, targetName: "Negation", alreadyPassed: false)
        #expect(full.contains("pass Negation") && full.contains("\(Int((Tuning.fullLessonPassAccuracy * 100).rounded()))%"))
        let again = LessonLevelMoment.introNote(isCapstone: false, targetName: "Negation", alreadyPassed: true)
        #expect(again.hasPrefix("Mistakes never end a lesson"))
        #expect(LessonLevelMoment.introNote(isCapstone: false, targetName: nil, alreadyPassed: false) == again)
        #expect(LessonLevelMoment.introNote(isCapstone: true, targetName: "Negation", alreadyPassed: false).hasPrefix("A capstone"))
        for note in [full, again] { #expect(!note.lowercased().contains("heart")) }
    }

    // MARK: Copy

    @Test func reviewCopyNamesTheQueue() {
        let due = SwipeReviewQueue(gapIds: ["a", "b"], isDue: true)
        let ahead = SwipeReviewQueue(gapIds: ["a"], isDue: false)
        let none = SwipeReviewQueue(gapIds: [], isDue: false)
        #expect(LibraryCopy.reviewTitle(due) == "2 to review")
        #expect(LibraryCopy.reviewTitle(ahead) == "Review ahead")
        #expect(LibraryCopy.reviewTitle(none) == "All caught up")
        #expect(LibraryCopy.reviewLine(none, upcoming: 3).hasPrefix("3 coming up"))
        #expect(LibraryCopy.reviewLine(ahead, upcoming: 0).contains("1 card early"))
        #expect(LibraryCopy.reviewSummary(knew: 2, total: 2).hasPrefix("You knew all 2"))
        #expect(LibraryCopy.reviewSummary(knew: 1, total: 3) == "You knew 1 of 3. The rest come back sooner.")
        #expect(LibraryCopy.count(1, of: .phrases) == "1 phrase" && LibraryCopy.count(4, of: .clips) == "4 saved")
    }
}
