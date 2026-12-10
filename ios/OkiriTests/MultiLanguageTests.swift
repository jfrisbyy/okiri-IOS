//
//  MultiLanguageTests.swift
//  OkiriTests
//
//  Task #36: several target languages per learner. Each language is like its own
//  account: a switch changes the feed, mastery, vocabulary, taste, follows, the Library
//  and the level, and nothing of one language leaks into another's. The streak, XP,
//  preferences and the native language are the learner's and stay. A save from before
//  this existed is the first language's record, with nothing moved and nothing lost;
//  the account row carries every language. Every suite runs from French and from the
//  synthetic "xx".
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct MultiLanguageTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day
    private static let registry: [TargetLanguageConfig] = TargetLanguageConfig.testRuns

    // MARK: Helpers

    /// A persisted store on `scratch` whose first language is `first`.
    private func store(_ scratch: ScratchDefaults, first: TargetLanguageConfig) throws -> AppStore {
        if scratch.defaults.data(forKey: AppStore.learnerLanguagesKey) == nil {
            scratch.defaults.set(try JSONEncoder().encode(LearnerLanguages(active: first.code)),
                                 forKey: AppStore.learnerLanguagesKey)
        }
        let s = AppStore(persistence: scratch.defaults, languageRegistry: Self.registry, allowsSyntheticLanguages: true)
        s.probeContent = EngineFixtures.syntheticProbes
        return s
    }

    private func other(than language: TargetLanguageConfig) -> TargetLanguageConfig {
        Self.registry.first { $0.code != language.code }!
    }

    private func savedItem(_ id: String) throws -> SavedFeedItem {
        let json = """
        {"id":"\(id)","kind":"short","title":"t \(id)","creator":"c","platform":"youtube","topic":"music",
         "savedAt":"2027-01-15T08:00:00Z"}
        """
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode(SavedFeedItem.self, from: Data(json.utf8))
    }

    private let channel = FeedFollowHandle(kind: .channel, ref: "UC" + String(repeating: "a", count: 22), label: "A channel")

    /// Put one of everything a language owns on the active record.
    private func learnSomething(_ s: AppStore, tag: String) throws {
        var gap = EngineFixtures.gap("\(tag)-1", concept: "negation")
        gap.language = nil
        s.gaps.append(gap)
        s.abilityTheta = 1.4
        s.hasCompletedAssessment = true
        s.assessedLevel = .B1
        s.savedFeedItems = [try savedItem("\(tag)-clip")]
        s.noteFullLessonPass(conceptId: "negation", now: now)
        s.recordConceptAnswer(conceptId: "negation", correct: true, evidence: [.recognition], now: now)
        s.recordWordTap(lemmaId: 4_242, band: 2, now: now)
        _ = s.follows.follow(channel, language: s.currentTargetLanguage.code, now: now)
        var taste = s.feedTaste
        taste.stretch = true
        s.feedTaste = taste
        s.recordLearningActivity(now: now)
        s.xp = 120
        s.save()
        s.flush()
    }

    // MARK: Migration

    @Test func aSingleLanguageSaveIsTheFirstLanguageWithNothingMoved() throws {
        let scratch = ScratchDefaults()
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        // An old build's save: no language list, no parked records, cards without a language.
        var gap = EngineFixtures.gap("old-1", concept: "negation")
        gap.language = nil
        scratch.defaults.set(try encoder.encode([gap]), forKey: "ff.gaps.v1")
        scratch.defaults.set(1.1, forKey: "ff.theta.v1")
        scratch.defaults.set(true, forKey: "ff.assessmentDone.v1")
        scratch.defaults.set(["2027-01-14", "2027-01-15"], forKey: "ff.masteryDays.v1")
        scratch.defaults.set(77, forKey: "ff.xp.v1")

        let s = AppStore(persistence: scratch.defaults, languageRegistry: Self.registry, allowsSyntheticLanguages: true)
        let legacy = TargetLanguageConfig.legacySaveLanguageCode
        #expect(s.learnerLanguages.codes == [legacy] && s.activeLanguageCode == legacy)
        #expect(s.gaps.map(\.id) == ["old-1"] && s.abilityTheta == 1.1 && s.hasCompletedAssessment)
        #expect(s.masteryDays.count == 2 && s.xp == 77)
        #expect(s.languagesForAccount == nil, "one language: the row looks as before")

        s.save(pushToCloud: false)
        s.flush()
        #expect(s.gaps.first?.language == nil, "an old card is the authored-content language's, never rewritten")
        #expect(GraderLanguageRules.rules(forGap: s.gaps[0]) == GraderLanguageRules.rules(for: legacy))
        let relaunched = AppStore(persistence: scratch.defaults, languageRegistry: Self.registry, allowsSyntheticLanguages: true)
        #expect(relaunched.learnerLanguages.codes == [legacy])
        #expect(relaunched.gaps.map(\.id) == ["old-1"] && relaunched.abilityTheta == 1.1 && relaunched.xp == 77)
        #expect(scratch.defaults.data(forKey: AppStore.languageRecordsKey) == nil)
    }

    @Test func recordsAndListsDecodeTolerantly() throws {
        let empty = try JSONDecoder().decode(LanguageRecord.self, from: Data("{}".utf8))
        #expect(empty == LanguageRecord() && empty.holdsNoLearnerActivity)
        let partial = try JSONDecoder().decode(LanguageRecord.self, from: Data(#"{"sessionIndex":3,"gaps":[{"bad":1}]}"#.utf8))
        #expect(partial.sessionIndex == 3 && partial.gaps.isEmpty, "a bad card is dropped, the rest reads")
        let list = try JSONDecoder().decode(LearnerLanguages.self, from: Data(#"{"codes":["fr"," XX ","fr"],"active":"de"}"#.utf8))
        #expect(list.codes == ["fr", "xx", "de"] && list.active == "de", "deduplicated, normalised, active listed")
        var languages = LearnerLanguages(active: "fr")
        languages.activate("xx")
        languages.activate("fr")
        #expect(languages.codes == ["fr", "xx"] && languages.active == "fr", "the order never jumps")
        #expect(languages.parkedCodes == ["xx"])
        languages.relabelActive(as: "de")
        #expect(languages.codes == ["de", "xx"] && languages.active == "de")
    }

    // MARK: Switching and isolation

    @Test func feedActivationChangesForEachLearnerAndTargetVisit() throws {
        let scratch = ScratchDefaults()
        let first = TargetLanguageConfig.default
        let second = other(than: first)
        let s = try store(scratch, first: first)
        let initial = s.feedActivationID
        try #require(s.switchTargetLanguage(to: first.code, now: now))
        #expect(s.feedActivationID == initial)

        try #require(s.switchTargetLanguage(to: second.code, now: now))
        let secondVisit = s.feedActivationID
        try #require(s.switchTargetLanguage(to: first.code, now: now))
        #expect(Set([initial, secondVisit, s.feedActivationID]).count == 3)

        let guestVisit = s.feedActivationID
        s.beginSession(userId: "test-learner")
        let signedInVisit = s.feedActivationID
        #expect(signedInVisit != guestVisit)
        s.beginSession(userId: "test-learner")
        #expect(s.feedActivationID == signedInVisit)

        s.beginSession(userId: "other-test-learner")
        let otherLearnerVisit = s.feedActivationID
        #expect(otherLearnerVisit != signedInVisit)
        s.clearForSignOut()
        let signedOutVisit = s.feedActivationID
        #expect(signedOutVisit != otherLearnerVisit)
        s.resetProgress()
        #expect(s.feedActivationID != signedOutVisit)
    }

    @Test func comprehensionReadsOnlyTheCurrentTargetEvidenceAndTheParkedTargetsLevel() throws {
        let spanish = TargetLanguageConfig.synthetic("es", capabilities: [.lexicon])
        let s = AppStore(persistence: nil, languageRegistry: [.french, spanish], allowsSyntheticLanguages: true)
        let lemma = 4_242
        let band = 6
        let frenchFeed = FeedModel(store: s, language: .french)
        let spanishFeed = FeedModel(store: s, language: spanish)
        let profile = FeedLexProfile(lemmaIds: [lemma], counts: [12], bands: [band], forms: [:], wps: nil, sps: nil)
        let card = FeedItem(id: "shared-id", kind: .short, topic: .science, level: .B1,
                            title: "Synthetic clip", source: FeedSource(creator: "fixture", platform: .youtube, url: nil),
                            video: FeedVideo(videoId: "fixture0001", durationSeconds: 12, isShort: true, thumbnailUrl: "",
                                             isTargetLanguageAudio: true, requiresTargetTranscript: false),
                            lex: profile)

        func recordProof() {
            s.recordVocabularyAnswer(lemmaId: lemma, band: band, correct: true, format: .multipleChoice,
                                     now: now.addingTimeInterval(-day))
            s.recordVocabularyAnswer(lemmaId: lemma, band: band, correct: true, format: .translation, now: now)
        }

        s.hasCompletedAssessment = true
        s.abilityTheta = 1.4
        recordProof()
        let french = try #require(frenchFeed.scoringInputs(now: now).vocabulary)
        #expect(french.languageCode == "fr" && french.level == .B2 && french.isProven(lemma))
        frenchFeed.lexProfiles[card.id] = profile
        #expect(frenchFeed.flowZone(for: card) == .comfort)
        let unopenedSpanish = spanishFeed.scoringInputs(now: now)
        #expect(unopenedSpanish.comprehension?.level == nil && unopenedSpanish.comprehension?.tolerance == 0)
        #expect(unopenedSpanish.vocabulary?.trackedKnown[lemma] == nil)
        #expect(spanishFeed.flowZone(for: card) == .hard)
        let initialTaste = s.feedTaste
        spanishFeed.record(.liked, for: card, now: now)
        spanishFeed.setStretch(true)
        #expect(s.feedTaste == initialTaste)

        #expect(s.switchTargetLanguage(to: spanish.code, now: now))
        #expect(frenchFeed.flowZone(for: card) == .hard, "the old activation's memoized French evidence is stale")
        let freshSpanish = spanishFeed.scoringInputs(now: now)
        let fresh = try #require(freshSpanish.vocabulary)
        let context = try #require(freshSpanish.comprehension)
        #expect(fresh.languageCode == "es" && fresh.trackedKnown[lemma] == nil && !fresh.isProven(lemma))
        #expect(Comprehensibility.assess(lex: profile, itemLevel: card.level, snapshot: french, context: context).coverage == nil)
        spanishFeed.playbackUnavailable(card, code: 150, preloaded: true, now: now)
        #expect(spanishFeed.scoringInputs(now: now).vocabulary == fresh)

        s.recordWordTap(lemmaId: lemma, band: band, now: now)
        #expect(spanishFeed.scoringInputs(now: now).vocabulary?.isProven(lemma) == false)
        recordProof()
        let qualifiedSpanish = try #require(spanishFeed.scoringInputs(now: now).vocabulary)
        #expect(qualifiedSpanish.isProven(lemma))
        #expect(qualifiedSpanish.knownProbability(lemmaId: lemma, band: band) == 1)

        let parkedFrench = frenchFeed.scoringInputs(now: now)
        #expect(parkedFrench.comprehension?.level == .B2)
        #expect(parkedFrench.vocabulary?.languageCode == "fr" && parkedFrench.vocabulary?.trackedKnown[lemma] == nil)
        #expect(s.switchTargetLanguage(to: "fr", now: now))
        #expect(frenchFeed.scoringInputs(now: now).vocabulary?.isProven(lemma) == true)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func aSwitchChangesEverythingAndLeaksNothing(_ first: TargetLanguageConfig) throws {
        let scratch = ScratchDefaults()
        let s = try store(scratch, first: first)
        let second = other(than: first)
        #expect(s.currentTargetLanguage == first)
        try learnSomething(s, tag: first.code)
        let streak = s.currentStreak(now: now)
        #expect(streak == 1)

        #expect(s.switchTargetLanguage(to: second.code, now: now))
        #expect(s.currentTargetLanguage == second && s.activeLanguageCode == second.code)
        #expect(s.learnerLanguages.codes == [first.code, second.code])
        // Nothing of the first language shows in the second.
        #expect(s.gaps.isEmpty, "cards")
        #expect(s.concepts.allSatisfy { $0.observationCount == 0 && $0.lastTestedAt == nil }, "mastery")
        #expect(!s.hasCompletedAssessment && s.abilityTheta == Tuning.defaultAbilityTheta, "placement and level")
        #expect(s.savedFeedItems.isEmpty && s.fullLessonPasses.isEmpty, "Library and passes")
        #expect(s.vocabularyModel.trackedCount == 0, "vocabulary")
        #expect(s.followList.isEmpty, "follows")
        #expect(s.feedTaste == FeedTaste(), "taste")
        #expect(FeedModel(store: s).language == second, "the feed runs on the new language")
        // What the learner owns as a whole stays.
        #expect(s.xp == 120 && s.currentStreak(now: now) == streak)

        // Learn in the second language, then come back: the first is exactly as left.
        var newCard = EngineFixtures.gap("\(second.code)-1", concept: "questions")
        newCard.language = nil
        s.gaps.append(newCard)
        s.save()
        #expect(s.gaps.first?.language == (second.code == LanguageOffer.authoredContentLanguageCode ? nil : second.code),
                "a new card carries its language (nil = the authored-content language)")
        #expect(s.switchTargetLanguage(to: first.code, now: now))
        #expect(s.gaps.map(\.id) == ["\(first.code)-1"])
        #expect(GraderLanguageRules.rules(forGap: s.gaps[0]) == GraderLanguageRules.rules(for: first.code))
        #expect(s.abilityTheta == 1.4 && s.hasCompletedAssessment && s.assessedLevel == .B1)
        #expect(s.savedFeedItems.map(\.id) == ["\(first.code)-clip"] && s.fullLessonPasses["negation"] != nil)
        #expect(s.vocabularyModel.trackedCount == 1 && !s.followList.isEmpty && s.feedTaste.stretch)
        #expect(s.concept("negation").map { $0.observationCount > 0 } == true)
        #expect(s.parkedLanguageRecord(second.code)?.gaps.map(\.id) == ["\(second.code)-1"])

        // A relaunch keeps both, with the last-used language open.
        let relaunched = try store(scratch, first: first)
        #expect(relaunched.activeLanguageCode == first.code && relaunched.learnerLanguages.codes == [first.code, second.code])
        #expect(relaunched.gaps.map(\.id) == ["\(first.code)-1"] && relaunched.feedTaste.stretch)
        #expect(relaunched.switchTargetLanguage(to: second.code, now: now))
        #expect(relaunched.gaps.map(\.id) == ["\(second.code)-1"] && !relaunched.feedTaste.stretch)
        #expect(relaunched.vocabularyModel.trackedCount == 0 && relaunched.followList.isEmpty)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theStreakIsOneAcrossLanguages(_ first: TargetLanguageConfig) throws {
        let s = try store(ScratchDefaults(), first: first)
        s.recordLearningActivity(now: now.addingTimeInterval(-day))
        #expect(s.switchTargetLanguage(to: other(than: first).code, now: now))
        s.recordLearningActivity(now: now)
        #expect(s.currentStreak(now: now) == 2, "any language's learning counts toward the one streak")
        #expect(s.switchTargetLanguage(to: first.code, now: now))
        #expect(s.currentStreak(now: now) == 2)
    }

    @Test func aSwitchIsRefusedWhenItCannotBeHonest() throws {
        let s = try store(ScratchDefaults(), first: .french)
        #expect(!s.switchTargetLanguage(to: "zz", now: now), "not offered")
        #expect(s.switchTargetLanguage(to: " FR ", now: now), "already active")
        s.beginLesson()
        #expect(!s.switchTargetLanguage(to: "xx", now: now), "never under an open lesson")
        s.endLesson()
        #expect(s.switchTargetLanguage(to: "xx", now: now))
        #expect(s.learnerLanguages.codes == ["fr", "xx"])
    }

    @Test func theBundledCurriculumNeverSeedsAnotherLanguage() throws {
        let s = try store(ScratchDefaults(), first: .french)
        #expect(s.activeLanguageHasAuthoredContent)
        #expect(s.switchTargetLanguage(to: TargetLanguageConfig.synthetic().code, now: now))
        #expect(!s.activeLanguageHasAuthoredContent)
        #expect(s.foundationSlice(conceptIds: ["negation", "questions"], now: now).isEmpty)
        #expect(s.seedConceptContentIfNeeded("negation", now: now) == 0 && s.gaps.isEmpty)
    }

    // MARK: The grader follows the card's language

    @Test func theGraderUsesTheActiveLanguagesRules() throws {
        let s = try store(ScratchDefaults(), first: .french)
        var card = EngineFixtures.gap("there", concept: nil)
        card.frenchWord = "juste là"
        card.englishTranslation = "right there"
        s.gaps.append(card)
        s.save()
        let french = try #require(s.gaps.first)
        #expect(french.language == nil && GraderLanguageRules.rules(forGap: french) == .authoredContent)
        #expect(AnswerGrader.grade(typed: "juste la", against: french, expected: "juste là", kind: .translation)
                == .incorrect, "a swapped strict homophone is another word in French")

        #expect(s.switchTargetLanguage(to: "xx", now: now))
        card.id = "there-xx"
        card.language = nil
        s.gaps.append(card)
        s.save()
        let synthetic = try #require(s.gaps.first)
        #expect(synthetic.language == "xx")
        #expect(AnswerGrader.grade(typed: "juste la", against: synthetic, expected: "juste là", kind: .translation)
                == .closeAccents(expected: "juste là"), "a language without rules folds accents")
        let prompt = FeedTypedPrompt(gapId: "there", conceptId: nil, kind: .translation, prompt: "Translate:",
                                     statement: "right there", hint: nil, answer: "juste là", explanation: nil,
                                     closeEnough: ["juste là !"])
        #expect(LenientGrading.grade("juste la !", prompt: prompt, gap: synthetic) != .incorrect)
        #expect(LenientGrading.grade("juste la !", prompt: prompt, gap: french) == .incorrect)
        #expect(GraderLanguageRules.rules(forGap: EngineFixtures.gap("legacy", concept: nil)) == .authoredContent,
                "a card from before languages were recorded is the authored content's")
    }

    // MARK: Account sync

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theAccountRowCarriesEveryLanguage(_ first: TargetLanguageConfig) throws {
        let a = try store(ScratchDefaults(), first: first)
        let second = other(than: first)
        try learnSomething(a, tag: first.code)
        #expect(a.switchTargetLanguage(to: second.code, now: now))
        var card = EngineFixtures.gap("\(second.code)-1", concept: "questions")
        card.language = nil
        a.gaps.append(card)
        a.save()

        let row = a.makeSnapshot()
        #expect(row.activeLanguage == second.code && row.learnerLanguages == [first.code, second.code])
        #expect(row.languages?.languageCodes == [first.code])
        #expect(row.languages?[first.code]?.metricsLog == nil, "device diagnostics stay on the device")
        #expect(!row.holdsNoLearnerActivity)
        let decoded = try roundTrip(row)
        #expect(decoded.languages?[first.code]?.gaps.map(\.id) == ["\(first.code)-1"])

        // A second device that runs the first language takes the row: the row's active
        // language opens, its own record is parked, and the first language comes back
        // as the account had it.
        let b = try store(ScratchDefaults(), first: first)
        b.apply(snapshot: decoded)
        #expect(b.activeLanguageCode == second.code && b.learnerLanguages.codes.sorted() == [first.code, second.code].sorted())
        #expect(b.gaps.map(\.id) == ["\(second.code)-1"])
        #expect(b.switchTargetLanguage(to: first.code, now: now))
        #expect(b.gaps.map(\.id) == ["\(first.code)-1"] && b.hasCompletedAssessment && b.abilityTheta == 1.4)
        #expect(b.savedFeedItems.map(\.id) == ["\(first.code)-clip"])
        #expect(b.xp == 120 && b.currentStreak(now: now) == 1, "the learner's own fields travel once")
    }

    @Test func aRowFromAnEarlierBuildNeverCostsALanguage() throws {
        let s = try store(ScratchDefaults(), first: .french)
        #expect(s.switchTargetLanguage(to: "xx", now: now))
        var card = EngineFixtures.gap("xx-1", concept: "questions")
        card.language = nil
        s.gaps.append(card)
        s.save()
        // An earlier build's row: no language fields, its record is the authored-content language's.
        var legacy = s.makeSnapshot()
        legacy.activeLanguage = nil
        legacy.learnerLanguages = nil
        legacy.languages = nil
        legacy.gaps = [EngineFixtures.gap("fr-cloud", concept: "negation")]
        s.apply(snapshot: legacy)
        #expect(s.activeLanguageCode == "fr" && s.gaps.map(\.id) == ["fr-cloud"])
        #expect(s.parkedLanguageRecord("xx")?.gaps.map(\.id) == ["xx-1"], "this device's other language is parked, not lost")
        #expect(s.learnerLanguages.codes.sorted() == ["fr", "xx"])
    }

    @Test func signOutClearsEveryLanguageButKeepsTheActiveChoice() throws {
        let s = try store(ScratchDefaults(), first: .french)
        try learnSomething(s, tag: "fr")
        #expect(s.switchTargetLanguage(to: "xx", now: now))
        s.clearForSignOut()
        #expect(s.activeLanguageCode == "xx" && s.learnerLanguages.codes == ["xx"])
        #expect(s.parkedLanguageRecord("fr") == nil && s.languagesForAccount == nil)
    }

    // MARK: The switcher

    @Test func theSwitcherListsTheLearnersLanguagesThenItsTwoActions() throws {
        let s = try store(ScratchDefaults(), first: .french)
        var menu = s.languageSwitcherMenu
        #expect(menu.rows.map(\.code) == ["fr"] && menu.rows.first?.isActive == true)
        #expect(menu.rows.first?.label == "French" && menu.rows.first?.levelBadge == s.certifiedLevel.rawValue)
        #expect(s.addableTargetLanguages.map(\.code) == ["xx"], "only ready languages not learned yet")

        #expect(s.switchTargetLanguage(to: "xx", now: now))
        menu = s.languageSwitcherMenu
        #expect(menu.rows.map(\.code) == ["fr", "xx"] && menu.rows.map(\.isActive) == [false, true])
        #expect(menu.rows[0].levelBadge != nil, "a parked language keeps its level label")
        #expect(LanguageSwitcherMenu.action(for: menu.rows[0]) == .switchTo("fr"))
        #expect(LanguageSwitcherMenu.action(for: menu.rows[1]) == nil, "the active language is already on")
        #expect(menu.rows[1].accessibilityLabel.hasSuffix("current language"))
        #expect(s.addableTargetLanguages.isEmpty)
        #expect(LanguageSwitcherMenu.newLanguageTitle == "Learn a new language")
        #expect(LanguageSwitcherMenu.openProfileTitle == "Open profile")

        // The shipped app offers exactly its shipped configs.
        let shipped = AppStore(persistence: nil)
        #expect(shipped.addableTargetLanguages.map(\.code) == TargetLanguageConfig.shipped.map(\.code).filter { !shipped.isLearning($0) })
        #expect(!shipped.switchTargetLanguage(to: "xx"), "a test language is never offered in the app")
    }

    private func roundTrip(_ snapshot: ProgressSnapshot) throws -> ProgressSnapshot {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode(ProgressSnapshot.self, from: encoder.encode(snapshot))
    }
}
