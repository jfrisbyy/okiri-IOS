//
//  FeedCardFlowTests.swift
//  OkiriTests
//
//  The pass-2 feed cards' view-free decisions (`FeedCardFlows.swift`): a micro
//  lesson asks its items one at a time and resumes where it was, its verdicts
//  and sign-off, which progress cards lead to Learn, and "Copy the subtitle"
//  (which lines can be said, each step of the sheet, and when an attempt counts
//  toward the streak). Every word here is synthetic ("alpha beta"), never French
//  a learner would see.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct FeedCardFlowTests {

    private func item(_ id: String, options: [String] = ["a1", "b1", "c1"], correct: Int = 1,
                      explanation: String? = nil) -> FeedMicroItem {
        FeedMicroItem(gapId: id, kind: .multipleChoice, prompt: "p-\(id)", statement: "", options: options,
                      correctIndex: correct, explanation: explanation, claimedMeaning: nil)
    }

    // MARK: - Micro lesson phases

    @Test func microLessonAsksItemsInOrderAndShowsEachVerdictBeforeMovingOn() {
        #expect(FeedMicroLessonFlow.phase(itemCount: 3, answered: [], advanced: 0) == .asking(0))
        #expect(FeedMicroLessonFlow.phase(itemCount: 3, answered: [0], advanced: 0) == .answered(0))
        #expect(FeedMicroLessonFlow.phase(itemCount: 3, answered: [0], advanced: 1) == .asking(1))
        #expect(FeedMicroLessonFlow.phase(itemCount: 3, answered: [0, 1], advanced: 1) == .answered(1))
        #expect(FeedMicroLessonFlow.phase(itemCount: 3, answered: [0, 1, 2], advanced: 2) == .answered(2))
        #expect(FeedMicroLessonFlow.phase(itemCount: 3, answered: [0, 1, 2], advanced: 3) == .finished)
        #expect(FeedMicroLessonFlow.phase(itemCount: 3, answered: [0, 1, 2], advanced: 9) == .finished)
        #expect(FeedMicroLessonFlow.phase(itemCount: 0, answered: [], advanced: 0) == .finished)
        #expect(FeedMicroLessonFlow.phase(itemCount: 3, answered: [], advanced: 0).itemIndex == 0)
        #expect(FeedMicroLessonFlow.phase(itemCount: 1, answered: [0], advanced: 1).itemIndex == nil)
    }

    @Test func aRebuiltMicroLessonResumesAtItsLastAnswerAndNeverSkipsAnUnansweredItem() {
        // The page was rebuilt (view state lost) after two answers.
        #expect(FeedMicroLessonFlow.phase(itemCount: 4, answered: [0, 1], advanced: 0) == .answered(1))
        // Every item answered, view state lost: the last verdict shows again.
        #expect(FeedMicroLessonFlow.phase(itemCount: 3, answered: [0, 1, 2], advanced: 0) == .answered(2))
        // "Next" can never run past the first unanswered item.
        #expect(FeedMicroLessonFlow.phase(itemCount: 4, answered: [0], advanced: 3) == .asking(1))
        #expect(FeedMicroLessonFlow.phase(itemCount: 4, answered: [], advanced: 2) == .asking(0))
        #expect(FeedMicroLessonFlow.phase(itemCount: 4, answered: [1], advanced: 0) == .asking(0))
        #expect(FeedMicroLessonFlow.phase(itemCount: 4, answered: [0], advanced: -2) == .answered(0))
    }

    @Test func microProgressionOnlyConsumesAnActiveAnsweredPromptOnce() throws {
        var progression = FeedMicroProgression()
        progression.schedule(index: 0, phase: .asking(0))
        #expect(progression.ticket == nil)
        let uncommitted = progression.continueAnswer(index: 0, phase: .asking(0))
        #expect(!uncommitted)

        progression.schedule(index: 0, phase: .answered(0))
        let cancelled = try #require(progression.ticket)
        progression.hold()
        let held = progression.continueAnswer(index: 0, phase: .answered(0), automatic: cancelled)
        #expect(!held)
        #expect(progression.advanced == 0)
        let manual = progression.continueAnswer(index: 0, phase: .answered(0))
        #expect(manual)

        progression.schedule(index: 1, phase: .answered(1))
        let next = try #require(progression.ticket)
        let stale = progression.continueAnswer(index: 1, phase: .answered(1), automatic: cancelled)
        #expect(!stale)
        let automatic = progression.continueAnswer(index: 1, phase: .answered(1), automatic: next)
        #expect(automatic)
        let duplicate = progression.continueAnswer(index: 1, phase: .answered(1), automatic: next)
        #expect(!duplicate)
        #expect(FeedMicroLessonFlow.phase(itemCount: 2, answered: [0, 1], advanced: progression.advanced) == .finished)
    }

    @Test func microLessonContinueLabelFinishesOnTheLastItem() {
        #expect(FeedMicroLessonFlow.continueLabel(after: 0, itemCount: 3) == "Next")
        #expect(FeedMicroLessonFlow.continueLabel(after: 2, itemCount: 3) == "Finish")
    }

    // MARK: - Verdicts and sign-off

    @Test func microVerdictNamesTheRightOptionOnAMissAndKeepsTheContentNote() {
        let right = FeedMicroLessonFlow.verdict(for: item("g", explanation: "  note-1 "), chosen: 1)
        #expect(right.isCorrect && right.title == "That's it." && right.detail == "note-1")
        let wrong = FeedMicroLessonFlow.verdict(for: item("g"), chosen: 0)
        #expect(!wrong.isCorrect && wrong.title.contains("“b1”") && wrong.detail == nil)
        let blank = FeedMicroLessonFlow.verdict(for: item("g", explanation: "   "), chosen: 2)
        #expect(blank.detail == nil)
        let broken = FeedMicroLessonFlow.verdict(for: item("g", correct: 7), chosen: 0)
        #expect(!broken.isCorrect && broken.title == "Not quite.")
    }

    @Test func microSummaryNeverShowsAScore() {
        let all = FeedMicroLessonFlow.summary(FeedMicroScore(correct: 3, answered: 3, total: 3), conceptName: "c-name")
        let some = FeedMicroLessonFlow.summary(FeedMicroScore(correct: 1, answered: 3, total: 3), conceptName: "c-name")
        let none = FeedMicroLessonFlow.summary(FeedMicroScore(correct: 0, answered: 3, total: 3), conceptName: "c-name")
        #expect(all.title == "Nicely done" && all.detail.contains("c-name"))
        #expect(some.title == "Good practice" && none.title == "A good start")
        #expect(Set([all.title, some.title, none.title]).count == 3)
        for summary in [all, some, none] {
            #expect(!summary.detail.contains(where: { $0.isNumber }) && !summary.title.contains(where: { $0.isNumber }))
        }
        let unnamed = FeedMicroLessonFlow.summary(FeedMicroScore(correct: 2, answered: 2, total: 2), conceptName: " ")
        #expect(unnamed.title == "Nicely done" && !unnamed.detail.contains(" on "))
        #expect(FeedMicroLessonFlow.summary(FeedMicroScore(correct: 0, answered: 0, total: 0), conceptName: "x").title == "A good start")
    }

    // MARK: - Progress

    @Test func progressCardsOfferThePathForALevelUpOrAMasteredConceptOnly() {
        #expect(FeedProgress(moment: .levelUp(.A2)).offersPath)
        #expect(FeedProgress(moment: .conceptMastered(conceptId: "c1", name: "n")).offersPath)
        #expect(!FeedProgress(moment: .week(saved: 3, learned: 2)).offersPath)
        #expect(FeedProgress(moment: .levelUp(.B1)).featureLine == "B1")
        #expect(FeedProgress(moment: .conceptMastered(conceptId: "c1", name: " n-1 ")).featureLine == "n-1")
        let unnamed = FeedProgress(moment: .conceptMastered(conceptId: "c1", name: ""))
        #expect(unnamed.featureLine == unnamed.headline)
        #expect(FeedProgress(moment: .week(saved: 1, learned: 0)).featureLine == "This week")
    }

    // MARK: - Copy the subtitle

    @Test func onlyFeedLanguageLinesWithWordsCanBeSaid() {
        let line = TranscriptSegment(id: "1", text: "Alpha beta.", start: 0, duration: 2)
        #expect(FeedShadowing.canSay(line))
        #expect(!FeedShadowing.canSay(TranscriptSegment(id: "2", text: "Alpha beta.", start: 0, duration: 2, language: .english)))
        #expect(!FeedShadowing.canSay(TranscriptSegment(id: "3", text: " — … ", start: 0, duration: 2)))
    }

    @Test func micNoticeMatchesSpeakAPermissionDenialStillTriesTheRecorder() {
        #expect(FeedShadowing.micNotice(for: .ready) == nil)
        #expect(FeedShadowing.micNotice(for: .permissionDenied) == nil)
        #expect(FeedShadowing.micNotice(for: .transcriptionUnavailable)
                == MicAvailability.transcriptionUnavailable.message(typedAlternative: FeedShadowing.typedAlternative))
        #expect(FeedShadowing.micNotice(for: .noInputDevice) != nil)
        #expect(FeedShadowing.recordingSeconds == max(1, Tuning.feedShadowingRecordingSeconds))
    }

    @Test func aTranscribedAttemptIsScoredAgainstTheLineAndCountsTowardTheStreak() {
        let heard = TranscriptionOutcome.text("alpha gamma")
        let stage = FeedShadowing.stage(after: heard, line: "Alpha beta gamma delta.")
        guard case .result(let attempt, let result) = stage else {
            Issue.record("expected a result, got \(stage)")
            return
        }
        #expect(attempt == "alpha gamma")
        #expect(result == ShadowingScorer.score(attempt: "alpha gamma", target: "Alpha beta gamma delta."))
        #expect(FeedShadowing.headline(for: stage) == result.band.title)
        #expect(FeedShadowing.micLabel(for: stage) == "Try again")
        #expect(FeedShadowing.countsAsLearning(heard))

        let silent = FeedShadowing.stage(after: .nothingHeard, line: "Alpha beta")
        #expect(silent == .notice(TranscriptionOutcome.nothingHeard.message ?? ""))
        #expect(!FeedShadowing.countsAsLearning(.nothingHeard))
        #expect(!FeedShadowing.countsAsLearning(.failed(.noKey)))
        #expect(!FeedShadowing.countsAsLearning(.text("   ")))
        if case .notice(let text) = FeedShadowing.stage(after: .failed(.noKey), line: "Alpha") {
            #expect(!text.isEmpty)
        } else {
            Issue.record("a failure must read as a notice")
        }
    }

    @Test func theRecorderLiveStateWinsOverTheLastStep() {
        let notice = FeedShadowingStage.notice("n")
        #expect(FeedShadowing.displayed(stage: notice, isRecording: true, isTranscribing: false) == .recording)
        #expect(FeedShadowing.displayed(stage: .ready, isRecording: false, isTranscribing: true) == .transcribing)
        #expect(FeedShadowing.displayed(stage: notice, isRecording: false, isTranscribing: false) == notice)
        #expect(FeedShadowing.micLabel(for: .ready) == "Record")
        #expect(FeedShadowing.micLabel(for: .recording) == "Stop")
        #expect(FeedShadowing.headline(for: .ready) == "Say this line")
    }
}
