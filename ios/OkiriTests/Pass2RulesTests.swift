//
//  Pass2RulesTests.swift
//  OkiriTests
//
//  Redesign pass 2 — the owner's new rules, store side: every module open from
//  day one, a streak day for any learning action, level-up by passing the full
//  lessons of a band, the language pair, guest-first saving with one account ask,
//  and the two placement choices after the account. (Hearts are covered in
//  LessonSessionTests, daily goals in DailyPlanEngineTests.)
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct Pass2RulesTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day

    private func draft(_ word: String, _ meaning: String) -> CaptureDraft {
        CaptureDraft(frenchWord: word, englishTranslation: meaning, sourceType: .reading, sourceTab: "read")
    }

    // MARK: Time-based unlocks removed

    @Test func everyModuleIsOpenFromDayOne() {
        let s = EngineFixtures.store()
        #expect(Tuning.modulesOpenFromStart)
        #expect(s.baseCoverage == 0 && s.totalMinutes(.reading) == 0, "a brand-new learner")
        for modality in LearningModality.allCases {
            #expect(s.canOpen(modality), "\(modality.label) opens on day one")
        }
        #expect(s.readiness(for: .listening) == .unlocked)
        #expect(s.readiness(for: .speaking) == .unlocked)
        #expect(s.readiness(for: .watching) == .unlocked)
        // Reading is open, matched to the learner's level (short pieces), never locked.
        #expect(s.readiness(for: .reading) == .foundation)
        #expect(s.lockedChosenModalities.isEmpty)
        #expect(s.homeSurfaces.lockedModalities.isEmpty && s.homeSurfaces.nextUnlock == nil)
        for modality in LearningModality.allCases where modality != .reading {
            #expect(s.unlockCondition(for: modality) == nil, "no minutes to read before \(modality.label)")
        }
    }

    /// The retention governor still steers lessons toward review, but it no longer
    /// holds any module shut.
    @Test func theGovernorNeverClosesAModule() {
        let s = EngineFixtures.store()
        s.checkInHistory = Array(repeating: false, count: Tuning.governorWindow)
        #expect(s.isGovernorActive)
        for modality in LearningModality.allCases { #expect(s.canOpen(modality)) }
    }

    /// Activity minutes still count (stats read them); they just open nothing.
    @Test func activityCreditStillRecordsMinutes() {
        let s = EngineFixtures.store()
        let credited = s.creditActivity(.listening, activeSeconds: 5 * 60, now: now)
        #expect(credited == 5)
        #expect(s.totalMinutes(.listening) == 5 && s.minutesToday(.listening) >= 0)
    }

    // MARK: Streak — any learning action

    @Test func aWrongAnswerStillCountsTheDay() {
        let s = EngineFixtures.store()
        s.gaps = EngineFixtures.foundationGaps(for: s.concepts.filter { $0.id == "negation" }, perConcept: 1, at: now)
        s.recordReview(gapId: s.gaps[0].id, correct: false, now: now)
        #expect(s.practisedOn(now), "a review is a learning action, right or wrong")
        #expect(s.currentStreak(now: now) == 1)
    }

    @Test func recordLearningActivityCountsOncePerDayAndBuildsTheStreak() {
        let s = EngineFixtures.store()
        #expect(s.currentStreak(now: now) == 0)
        s.recordLearningActivity(now: now.addingTimeInterval(-day))
        s.recordLearningActivity(now: now)
        s.recordLearningActivity(now: now.addingTimeInterval(60))
        #expect(s.masteryDays.count == 2)
        #expect(s.currentStreak(now: now) == 2)
        #expect(s.journeyStartedAt != nil)
    }

    @Test func aLessonAndASpeakingPromptEachCountTheDay() {
        let lesson = EngineFixtures.store()
        lesson.completeLesson(targetConceptId: nil, isCapstone: false, abandoned: true, answered: 1, now: now)
        #expect(lesson.practisedOn(now), "even a lesson left early counts once something was answered")

        let speak = EngineFixtures.store()
        let feedback = SpeakFeedback(corrected: "", note: "", natural: "", score: 0)
        _ = speak.recordSpeakFeedback(original: "x", feedback: feedback, promptText: "p", now: now)
        #expect(speak.practisedOn(now), "answering a speaking prompt counts the day")
    }

    // MARK: Level-up by full lessons (pure)

    @Test func aBandIsPassedOnlyWhenEveryAuthoredConceptHasAPass() {
        let authored: [CEFRLevel: Set<String>] = [.A1: ["a", "b"], .A2: ["c"]]
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: []) == .A1)
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: ["a"]) == .A1)
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: ["a", "b"]) == .A2)
        // A band with nothing authored stops the climb: finishing A2 shows B1, never C2.
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: ["a", "b", "c"]) == .B1)
        // Passes below the floor do not matter; passes above it do not skip a band.
        #expect(LevelProgress.certifiedLevel(floor: .A2, authoredByBand: authored, mastered: ["a", "b"]) == .A2)
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: ["c"]) == .A1)
        let progress = LevelProgress.progress(in: .A1, authoredByBand: authored, mastered: ["a", "x"])
        #expect(progress == BandProgress(level: .A1, mastered: 1, total: 2))
        #expect(progress.fraction == 0.5 && progress.remaining == 1 && !progress.isPassed)
        let empty = LevelProgress.progress(in: .C1, authoredByBand: authored, mastered: [])
        #expect(!empty.isPassed && empty.fraction == 0)
        #expect(LevelProgress.next(after: .C2) == nil && LevelProgress.next(after: .A1) == .A2)
    }

    @Test func aPassNeedsACompletedFullLessonAtThePassAccuracy() {
        let bar = Tuning.fullLessonPassAccuracy
        #expect(bar > 0 && bar <= 1)
        #expect(LevelProgress.isPass(accuracy: bar, completed: true, isCapstone: false))
        #expect(!LevelProgress.isPass(accuracy: bar - 0.01, completed: true, isCapstone: false))
        #expect(!LevelProgress.isPass(accuracy: 1, completed: false, isCapstone: false), "a quit is not a pass")
        #expect(!LevelProgress.isPass(accuracy: 1, completed: true, isCapstone: true), "a capstone is not a full lesson")
        #expect(LevelProgress.levelUp(from: .A1, to: .A2, at: now) == LevelUpEvent(from: .A1, to: .A2, at: now))
        #expect(LevelProgress.levelUp(from: .A2, to: .A2, at: now) == nil)
    }

    // MARK: Level-up by proven mastery (store, D6)

    /// A store whose content authors exactly two A1 concepts and one A2 concept.
    private func levelStore() -> AppStore {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: ["negation", "questions", "passe-compose-avoir"])
        return s
    }

    /// Full lessons are still recorded as passed for the Learn path, but a pass
    /// alone is one day of evidence: it never moves the level (D6).
    @Test func passingFullLessonsAloneNeverLevelsUp() {
        let s = levelStore()
        #expect(s.concept("negation")?.cefrLevel == .A1 && s.concept("questions")?.cefrLevel == .A1)
        #expect(s.concept("passe-compose-avoir")?.cefrLevel == .A2)
        #expect(s.certifiedLevel == .A1 && s.levelProgress == BandProgress(level: .A1, mastered: 0, total: 2))

        // Below the bar: no pass. A quit: no pass. A capstone: no pass.
        s.completeLesson(targetConceptId: "negation", isCapstone: false,
                         accuracy: Tuning.fullLessonPassAccuracy - 0.1, now: now)
        s.completeLesson(targetConceptId: "negation", isCapstone: false, abandoned: true, answered: 3,
                         accuracy: 1, now: now)
        s.completeLesson(targetConceptId: "negation", isCapstone: true, accuracy: 1, now: now)
        #expect(!s.hasPassedFullLesson("negation") && s.pendingLevelUp == nil)

        s.completeLesson(targetConceptId: "negation", isCapstone: false, accuracy: 1, now: now)
        s.completeLesson(targetConceptId: "questions", isCapstone: false,
                         accuracy: Tuning.fullLessonPassAccuracy, now: now.addingTimeInterval(60))
        #expect(s.hasPassedFullLesson("negation") && s.hasPassedFullLesson("questions"))
        #expect(s.certifiedLevel == .A1 && s.pendingLevelUp == nil, "passes are not mastery")
        #expect(s.levelProgress.mastered == 0)
        // A second pass changes nothing.
        s.completeLesson(targetConceptId: "questions", isCapstone: false, accuracy: 1, now: now.addingTimeInterval(120))
        #expect(s.fullLessonPasses["questions"] == now.addingTimeInterval(60))
    }

    @Test func provingEveryConceptOfTheBandLevelsUpOnce() throws {
        let s = levelStore()
        EngineFixtures.prove(s, "negation", from: now)
        #expect(s.concept("negation")?.isProvenMastered == true && s.levelProgress.mastered == 1)
        #expect(s.certifiedLevel == .A1 && s.pendingLevelUp == nil, "half the band is not a level")

        EngineFixtures.prove(s, "questions", from: now)
        #expect(s.certifiedLevel == .A2)
        let event = try #require(s.pendingLevelUp)
        #expect(event.from == .A1 && event.to == .A2)
        #expect(s.levelProgress == BandProgress(level: .A2, mastered: 0, total: 1))
        s.acknowledgeLevelUp()
        #expect(s.pendingLevelUp == nil)

        // More proof on a mastered concept changes nothing and raises nothing.
        s.recordConceptAnswer(conceptId: "questions", correct: true, evidence: [.recall],
                              now: now.addingTimeInterval(3 * EngineFixtures.day))
        #expect(s.pendingLevelUp == nil && s.certifiedLevel == .A2)
    }

    /// The displayed level follows the rule; the engine's own ability estimate does
    /// not move with it (selection keeps reading θ).
    @Test func theDisplayedLevelNeverMovesTheEnginesAbility() {
        let s = levelStore()
        let theta = s.abilityTheta
        let engineLevel = s.learnerLevel
        EngineFixtures.prove(s, "negation", from: now)
        EngineFixtures.prove(s, "questions", from: now)
        #expect(s.certifiedLevel == .A2)
        #expect(s.abilityTheta == theta && s.learnerLevel == engineLevel)
    }

    @Test func thePlacedLevelIsTheFloor() {
        let s = levelStore()
        s.hasCompletedAssessment = true
        s.assessedLevel = .A2
        #expect(s.levelFloor == .A2 && s.certifiedLevel == .A2)
        #expect(s.levelProgress.total == 1)
    }

    @Test func passesPersistAndAnOldSaveWithoutThemDecodes() {
        let scratch = ScratchDefaults()
        let old = AppStore(persistence: scratch.defaults)
        old.awardXP(40)
        old.flush()
        // A save written before pass 2 carries none of the new keys.
        scratch.defaults.removeObject(forKey: "ff.fullLessonPasses.v1")
        scratch.defaults.removeObject(forKey: "ff.languagePair.v1")
        scratch.defaults.removeObject(forKey: "ff.accountAsked.v1")
        let reloaded = AppStore(persistence: scratch.defaults)
        #expect(reloaded.loadError == nil && reloaded.xp == 40)
        #expect(reloaded.fullLessonPasses.isEmpty && reloaded.languagePair == nil && !reloaded.needsAccount)
        #expect(reloaded.certifiedLevel == .A1)

        reloaded.noteFullLessonPass(conceptId: "negation", now: now)
        _ = reloaded.chooseLanguages(native: .english, target: .french)
        reloaded.flush()
        let again = AppStore(persistence: scratch.defaults)
        #expect(again.fullLessonPasses == ["negation": now])
        #expect(again.languagePair == .englishToFrench)
    }

    // MARK: Languages

    @Test func onlyEnglishToFrenchCanBeChosen() {
        #expect(LanguagePair.nativeOptions.filter { $0.isSelectable }.map { $0.language } == [.english])
        #expect(LanguagePair.targetOptions.filter { $0.isSelectable }.map { $0.language } == [.french])
        #expect(LanguagePair.nativeOptions.first?.language == .english, "the available language leads")
        #expect(LanguagePair.targetOptions.count == AppLanguage.allCases.count, "the rest are listed")
        #expect(LanguagePair.targetOptions.filter { !$0.isSelectable }.allSatisfy { $0.availability.badge == "Coming soon" })
        #expect(LanguagePair.resolve(native: .english, target: .french) == .englishToFrench)
        #expect(LanguagePair.resolve(native: .english, target: .spanish) == nil)
        #expect(LanguagePair.resolve(native: .french, target: .french) == nil)

        let s = EngineFixtures.store()
        #expect(!s.hasChosenLanguages && s.currentLanguagePair == .englishToFrench)
        #expect(!s.chooseLanguages(native: .english, target: .german))
        #expect(s.languagePair == nil, "a Coming soon language is never stored")
        #expect(s.chooseLanguages(native: .english, target: .french))
        #expect(s.hasChosenLanguages && s.languagePair == .englishToFrench)
        #expect(s.localUpdatedAt == nil, "a device choice does not bump the sync clock")
    }

    @Test func aLearnerPlacedBeforePass2IsNotAskedForLanguages() {
        let s = EngineFixtures.store()
        s.hasCompletedAssessment = true
        #expect(s.hasChosenLanguages)
    }

    @Test func theLanguageChoiceSurvivesASignOut() {
        let s = EngineFixtures.store()
        _ = s.chooseLanguages(native: .english, target: .french)
        s.clearForSignOut()
        #expect(s.languagePair == .englishToFrench)
    }

    // MARK: Guest-first

    // Wave 5 (first open): saving never asks for an account; the ask comes after about a minute
    // of active scrolling (FirstOpenTests).
    @Test func aGuestsSaveNeverAsksForAnAccountAndKeepsTheWord() {
        let s = EngineFixtures.store()
        #expect(s.isGuest && !s.needsAccount)
        let outcome = s.capture(draft("tok-one", "token one"), now: now)
        if case .saved = outcome {} else { Issue.record("the guest's word is saved") }
        #expect(s.gaps.contains { $0.frenchWord == "tok-one" }, "nothing is lost")
        #expect(!s.needsAccount, "saving keeps working without an account")
        _ = s.capture(draft("tok-two", "token two"), now: now)
        #expect(!s.needsAccount)
        #expect(s.gaps.count == 2)
    }

    @Test func aFeedClipSaveNeverAsksAndASignedInLearnerIsNeverAsked() {
        let guest = EngineFixtures.store()
        guest.noteLearnerSave()
        #expect(!guest.needsAccount)
        guest.raiseAccountPrompt()
        #expect(guest.needsAccount, "the scrolling ask is the guest's")

        let member = EngineFixtures.store()
        member.beginSession(userId: "user-1")
        #expect(!member.isGuest)
        member.noteLearnerSave()
        member.raiseAccountPrompt()
        _ = member.capture(draft("tok-one", "token one"), now: now)
        #expect(!member.needsAccount)
    }

    @Test func signingInClearsTheAskAndKeepsTheGuestRecord() {
        let s = EngineFixtures.store()
        _ = s.capture(draft("tok-one", "token one"), now: now)
        s.recordLearningActivity(now: now)
        s.raiseAccountPrompt()
        #expect(s.needsAccount)
        let wiped = s.beginSession(userId: "user-1")
        #expect(!wiped && !s.needsAccount && !s.isGuest)
        #expect(s.gaps.contains { $0.frenchWord == "tok-one" } && s.practisedOn(now))
    }

    @Test func anAutomaticSpeakingCorrectionIsNotADeliberateSave() {
        let s = EngineFixtures.store()
        let feedback = SpeakFeedback(corrected: "tok corrected", note: "", natural: "", score: 0)
        _ = s.recordSpeakFeedback(original: "tok wrong", feedback: feedback, promptText: "p", now: now)
        #expect(!s.needsAccount)
    }

    // MARK: Placement choice after the account

    @Test func thePlacementChoiceIsOfferedOnlyAfterTheAccount() {
        let s = EngineFixtures.store()
        #expect(!s.needsPlacementChoice, "a guest goes straight to the feed")
        s.beginSession(userId: "user-1")
        #expect(s.needsPlacementChoice)
        s.placeAsDeclaredBeginner(now: now)
        #expect(!s.needsPlacementChoice && s.hasCompletedAssessment)
    }

    @Test func letOkiriFigureItOutIsTheDeclaredBeginnerPath() {
        let s = EngineFixtures.store()
        s.beginSession(userId: "user-1")
        s.placeAsDeclaredBeginner(now: now)
        #expect(s.hasCompletedAssessment && s.assessedLevel == .A1)
        #expect(s.isInFoundation, "a declared beginner starts in Foundation")
        #expect(s.certifiedLevel == .A1)
        // Already placed: nothing changes.
        s.assessedLevel = .A2
        s.placeAsDeclaredBeginner(now: now)
        #expect(s.assessedLevel == .A2)
    }

    @Test func thePlacementTestIsTheExistingAssessment() {
        let s = EngineFixtures.store()
        var engine = s.makePlacementTest(seed: 7)
        var asked = 0
        while let q = engine.next(), asked < 200 {
            engine.record(q, correct: true)
            asked += 1
        }
        #expect(asked > 0, "the bank has questions")
        let result = engine.result()
        s.applyPlacementTest(result, now: now)
        #expect(s.hasCompletedAssessment && s.assessedLevel == result.estimatedLevel)
    }

    /// Guest-first: what the learner did before placing — a saved word, the streak,
    /// XP — survives the first placement.
    @Test func nothingTheGuestDidIsLostAtFirstPlacement() {
        let s = EngineFixtures.store()
        _ = s.capture(draft("tok-one", "token one"), now: now)
        s.recordLearningActivity(now: now)
        s.awardXP(30)
        s.beginSession(userId: "user-1")
        s.placeAsDeclaredBeginner(now: now)
        #expect(s.gaps.contains { $0.frenchWord == "tok-one" }, "the saved word is kept")
        #expect(s.gaps.contains { $0.sourceType == .foundation }, "and the Foundation slice is seeded beside it")
        #expect(s.practisedOn(now) && s.xp == 30)
        #expect(Set(s.gaps.map { $0.id }).count == s.gaps.count, "no card twice")
    }
}
