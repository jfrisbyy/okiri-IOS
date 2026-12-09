//
//  LessonViewModel.swift
//  Okiri
//
//  The lesson's main-actor glue: owns the `LessonSession` (the view-free state
//  machine in Services/LessonSession.swift), the per-question UI state, the AI
//  prefetch and the foreground timer, and forwards every piece of evidence the
//  session hands back to the store. The stage views render it and call its
//  intents; they never decide what an answer is worth.
//

import Foundation
import SwiftUI
import UIKit
import Observation

@MainActor
@Observable
final class LessonViewModel {
    enum Stage { case intro, teaching, generating, practice, complete }

    private(set) var lesson: AssembledLesson
    private(set) var isCapstone: Bool
    private(set) var stage: Stage = .intro
    private(set) var session: LessonSession

    // MARK: Per-question UI state (reset when a question loads)

    var selectedOption: String? = nil
    private(set) var textAnswer = ""
    private(set) var hasMarkedAnswerText = false
    @ObservationIgnored weak var answerTextField: UITextField?
    private var reviewedCheck: Task<Void, Never>?
    private(set) var reviewedAnswerUnavailable = false
    @ObservationIgnored private var answerRevision = UUID()
    private(set) var arranged: [String] = []
    /// The match round's right column, shuffled ONCE when the round loads (C4).
    private(set) var matchRights: [GapItem] = []
    private(set) var matchSelectedLeft: String? = nil
    private(set) var matchWrongRight: String? = nil
    /// A meaning was tapped before any French word: the left column flashes so the
    /// order is visible instead of the tap simply doing nothing.
    private(set) var matchNeedsLeft = false
    private(set) var revealed = false
    private(set) var feedback: LessonFeedback? = nil
    /// B11: "Nice — you've got <concept>, moving on."
    private(set) var releaseNote: String? = nil
    private(set) var masteryFlash: String? = nil
    private(set) var comboPop = false

    // MARK: Completion

    private(set) var summary: LessonSummary? = nil
    private(set) var unlockedConcepts: [String] = []
    private(set) var isNewBest = false
    /// What the completion screen says about the level (pass 2): a level-up, a
    /// full lesson passed, or how far it fell short. Nil for a review or a capstone.
    private(set) var levelMoment: LessonLevelMoment? = nil
    /// The pipeline's headline when "Practice these now" had nothing to offer (C23).
    private(set) var followUpNotice: String? = nil
    /// The day so far and whether a next lesson is on offer (UX-05). Set when a
    /// lesson that recorded answers is booked; nil for an empty lesson.
    private(set) var nextLessonOffer: NextLessonOffer? = nil
    /// "Next lesson" came back `.empty` (C23): the Smart selector has nothing
    /// practicable right now, so the button is withdrawn rather than left to repeat
    /// a no-op (see `LessonCompletionActions`).
    private(set) var nextLessonExhausted = false
    /// AI teaching summaries — only for skill cards without a content `teaching` block (C17 fallback).
    private(set) var conceptExplanations: [String: String] = [:]

    @ObservationIgnored private var prefetch: Task<[LessonQuestion]?, Never>? = nil
    @ObservationIgnored private var prefetchKey: (level: CEFRLevel, optionCount: Int)? = nil
    @ObservationIgnored private var generation: Task<Void, Never>? = nil
    @ObservationIgnored private var explaining: Task<Void, Never>? = nil
    @ObservationIgnored private var wrongFlash: Task<Void, Never>? = nil
    @ObservationIgnored private var needsLeftFlash: Task<Void, Never>? = nil
    @ObservationIgnored private var masteryTask: Task<Void, Never>? = nil
    @ObservationIgnored private var popTask: Task<Void, Never>? = nil
    @ObservationIgnored private var timer = LessonTimer()
    @ObservationIgnored private var placementAttempt: (questionId: UUID, attempt: ContinuousPlacementAttempt, assisted: Bool)?
    @ObservationIgnored private var presentedGapIds: Set<String> = []
    @ObservationIgnored private var taughtConceptIds: Set<String> = []
    /// Whether today already counted toward the streak when practice started, so
    /// the completion screen celebrates only the lesson that added today (UX-05).
    @ObservationIgnored private var practisedBeforeLesson = false

    init(gaps: [GapItem], assembled: AssembledLesson?, isCapstone: Bool) {
        let lesson = LessonSession.lesson(for: gaps, assembled: assembled, isCapstone: isCapstone)
        self.lesson = lesson
        self.isCapstone = isCapstone
        self.session = LessonSession(lesson: lesson, isCapstone: isCapstone)
    }

    // MARK: Reading

    var gaps: [GapItem] { lesson.gaps }
    var current: LessonQuestion? { session.current }
    var answeredCount: Int { session.answered }
    var revealsLeft: Int { session.revealsLeft }
    var reasons: [String: String] { lesson.reasons }
    var conceptBlocks: [ConceptBlock] { lesson.conceptBlocks }
    var bestKind: LessonBestKind { isCapstone ? .capstone : (lesson.isScoped ? .scoped : .smart) }
    /// A quit from practice (or while generating) asks first (C13); earlier stages just close.
    var needsQuitConfirmation: Bool { stage == .practice || stage == .generating }

    /// Word cards for the teaching stage: ONLY items the lesson may teach
    /// (`LessonSession.mayTeach`), capped by `Tuning.teachingWordCards`.
    ///
    /// A word card shows the meaning, the example sentence and its translation — it
    /// is the answer to every question the lesson can ask about that item. Showing it
    /// for an item that is about to be TESTED (a check-in on a mastered concept, an
    /// interleaved review) turns the test into a memory test of the last screen: the
    /// check-in banks a pass the learner has not earned, and the review answer becomes
    /// FSRS interval growth. A check-in is excluded by its ROLE, not by its evidence:
    /// a provisional placement seed is verified on a never-reviewed gap.
    var teachingGaps: [GapItem] { session.teachingGaps }

    /// Whether a screen before the questions may print this item's meaning (the
    /// intro preview asks this per row). Same rule as `teachingGaps`, uncapped.
    func mayShowMeaning(for gap: GapItem) -> Bool { session.mayTeach(gap) }

    /// "Show me" is offered for the current question (C12).
    var canReveal: Bool { session.canReveal && !revealed }

    var canSubmit: Bool {
        guard let q = current, !revealed, !session.isOver, reviewedCheck == nil else { return false }
        switch q.kind {
        case .multipleChoice, .trueFalse: return selectedOption != nil
        case .fillBlank, .translation:
            return !hasMarkedAnswerText && !textAnswer.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case .arrange: return arranged.count == q.correctOrder.count
        case .match: return false
        }
    }

    /// What the bottom button says right now.
    var primaryButtonTitle: String {
        guard let q = current else { return "Continue" }
        if revealed {
            return session.isLast || session.isOver ? "Finish" : "Continue"
        }
        if reviewedCheck != nil { return "Checking…" }
        return q.kind == .match ? "Match all to continue" : "Check"
    }

    // MARK: Motion (G3)

    /// The animation to use for a stage change or a flash, honouring Reduce
    /// Motion. A view model has no SwiftUI environment, so the setting is read
    /// from UIKit; `Theme.motion` turns every spring into a short cross-fade
    /// when the learner has asked for less movement.
    private func motion(_ animation: Animation) -> Animation? {
        Theme.motion(animation, reduceMotion: UIAccessibility.isReduceMotionEnabled)
    }

    // MARK: Stage intents

    /// "Start" on the intro: capstones go straight to practice, everything else teaches
    /// first — unless there is nothing honest to teach (no skill card and no new word),
    /// which would leave an empty carousel between the intro and the questions.
    func begin(store: AppStore) {
        guard !gaps.isEmpty else { return }
        // The intro preview prints meanings for teachable items in its first five rows.
        presentedGapIds.formUnion(gaps.filter { !$0.isProbe }.prefix(5).filter(session.mayTeach).map(\.id))
        if isCapstone || (conceptBlocks.isEmpty && teachingGaps.isEmpty) {
            startPractice(store: store)
        } else {
            // Cards are available before practice. Treat their words, worked examples
            // and concepts as exposed even when the learner skips ahead in the carousel.
            presentedGapIds.formUnion(teachingGaps.map(\.id))
            presentedGapIds.formUnion(conceptBlocks.compactMap { $0.example?.id })
            taughtConceptIds.formUnion(conceptBlocks.map(\.id))
            withAnimation(motion(.spring(response: 0.4, dampingFraction: 0.85))) { stage = .teaching }
            startPrefetch(store: store)
        }
    }

    /// Start (or join) the AI question fetch while the skill cards are on screen (C9).
    func startPrefetch(store: AppStore) {
        guard prefetch == nil, !isCapstone else { return }
        let level = store.learnerLevel
        let count = store.optionCount
        prefetchKey = (level, count)
        prefetch = LessonService.prefetch(lesson: lesson, level: level, optionCount: count)
    }

    /// "Start practice": use cached AI questions at once, otherwise wait (cancellably)
    /// for the prefetch, otherwise the built-in schedule.
    func startPractice(store: AppStore) {
        guard stage != .practice, stage != .complete else { return }
        let level = store.learnerLevel
        let count = store.optionCount
        if isCapstone || !LessonService.hasKey {
            launch(ai: [], store: store)
            return
        }
        if let cached = LessonService.cachedQuestions(for: lesson, level: level, optionCount: count) {
            launch(ai: cached, store: store)
            return
        }
        if prefetch == nil { startPrefetch(store: store) }
        guard let prefetch else {
            launch(ai: [], store: store)
            return
        }
        withAnimation(motion(.spring(response: 0.4, dampingFraction: 0.85))) { stage = .generating }
        generation = Task { [weak self] in
            let ai = await prefetch.value ?? []
            guard !Task.isCancelled, let self else { return }
            self.launch(ai: ai, store: store)
        }
    }

    /// "Start with the built-in questions" on the generating stage (C9).
    func skipGeneration(store: AppStore) {
        generation?.cancel()
        generation = nil
        cancelPrefetch()
        launch(ai: [], store: store)
    }

    private func launch(ai: [LessonQuestion], store: AppStore) {
        generation = nil
        let schedule = LessonScheduler().schedule(for: lesson, abilityOptionCount: store.optionCount, ai: ai)
        session.start(with: schedule)
        guard !schedule.isEmpty else {
            // Nothing could be asked (e.g. probes without options): an honest empty completion, no bookkeeping.
            summary = session.summary
            withAnimation(motion(.spring(response: 0.45, dampingFraction: 0.85))) { stage = .complete }
            return
        }
        let now = Date()
        practisedBeforeLesson = store.practisedOn(now)
        timer.start(at: now)
        loadQuestion()
        beginPlacementAttempt(store: store, now: now)
        withAnimation(motion(.spring(response: 0.4, dampingFraction: 0.85))) { stage = .practice }
    }

    private func loadQuestion() {
        placementAttempt = nil
        cancelReviewedCheck()
        selectedOption = nil
        textAnswer = ""
        hasMarkedAnswerText = false
        answerTextField = nil
        arranged = []
        matchSelectedLeft = nil
        matchWrongRight = nil
        needsLeftFlash?.cancel()
        matchNeedsLeft = false
        revealed = false
        feedback = nil
        releaseNote = nil
        if let q = session.current, q.kind == .match {
            matchRights = q.matchGaps.shuffled()
        } else {
            matchRights = []
        }
    }

    /// Capture exposure at the transition that presents a question, before any answer
    /// or mastery write can change the eligibility of that encounter.
    private func beginPlacementAttempt(store: AppStore, now: Date = Date()) {
        guard let question = current else { return }
        if question.isInterstitial {
            presentedGapIds.formUnion(question.matchGaps.map(\.id))
            return
        }
        let previouslyPresented = !presentedGapIds.insert(question.gap.id).inserted
        guard question.source == .local, !question.isRemedial else { return }
        let previouslyExposed = previouslyPresented || !question.gap.isNew ||
            question.conceptId.map(taughtConceptIds.contains) == true
        guard let attempt = store.beginContinuousLessonAttempt(question, previouslyExposed: previouslyExposed, now: now) else { return }
        placementAttempt = (question.id, attempt, showsPlacementAssistance(for: question))
    }

    /// Match the pre-answer UI: option rows can mark the answer, typed and
    /// arrange bodies print their hint, and the card may display a concept rule.
    private func showsPlacementAssistance(for question: LessonQuestion) -> Bool {
        switch question.kind {
        case .multipleChoice, .trueFalse:
            if question.showsAnswer { return true }
        case .fillBlank, .translation, .arrange:
            if let hint = question.hint, !hint.isEmpty { return true }
        case .match: return false
        }
        return LessonCopy.cardFooter(for: question, revealed: false,
                                     blocks: conceptBlocks, explanations: conceptExplanations) != nil
    }

    private func recordPlacementOutcome(for question: LessonQuestion, outcome: LessonAnswerOutcome,
                                        revealed: Bool, store: AppStore) {
        guard let captured = placementAttempt, captured.questionId == question.id else { return }
        placementAttempt = nil
        // A teaching explanation can arrive after the question opens. Recheck what
        // was available before submission and retain assistance shown at presentation.
        let assisted = revealed || captured.assisted || !outcome.firstTry || showsPlacementAssistance(for: question)
        store.recordContinuousLessonOutcome(captured.attempt, correct: outcome.correct, assisted: assisted)
    }

    // MARK: Answer intents

    func select(_ option: String) {
        guard !revealed else { return }
        Haptics.tap()
        selectedOption = option
    }

    func readAnswerField(_ field: UITextField, for questionID: UUID) {
        guard !revealed, answerTextField === field, current?.id == questionID else { return }
        let marked = field.markedTextRange != nil
        let committed = marked ? textAnswer : (field.text ?? "")
        if marked != hasMarkedAnswerText || !committed.utf8.elementsEqual(textAnswer.utf8) {
            cancelReviewedCheck()
        }
        hasMarkedAnswerText = marked
        textAnswer = committed
    }

    /// Both letter keys and authored tiles insert at the native cursor. A tap
    /// during IME composition leaves the candidate and its selection alone.
    func insertAnswerText(_ text: String, for questionID: UUID) {
        guard !revealed, current?.id == questionID, let field = answerTextField,
              field.markedTextRange == nil else { return }
        field.becomeFirstResponder()
        field.insertText(text)
        readAnswerField(field, for: questionID)
        Haptics.tap()
    }

    func appendToken(_ word: String) {
        guard !revealed, let q = current, q.kind == .arrange else { return }
        let capacity = q.tokens.filter { $0 == word }.count
        guard arranged.filter({ $0 == word }).count < capacity else { return }
        Haptics.tap()
        arranged.append(word)
    }

    func removeArranged(at index: Int) {
        guard !revealed, arranged.indices.contains(index) else { return }
        Haptics.tap()
        arranged.remove(at: index)
    }

    /// Whether every copy of `word` in the bank is already placed.
    func isTokenUsed(_ word: String) -> Bool {
        guard let q = current else { return false }
        return arranged.filter { $0 == word }.count >= q.tokens.filter { $0 == word }.count
    }

    func check(store: AppStore) {
        guard let q = current else { return }
        if q.kind.isTyped {
            guard let field = answerTextField else { return }
            readAnswerField(field, for: q.id)
            guard canSubmit else { return }
            if q.requiresReviewedSource {
                checkReviewedAnswer(q, field: field, store: store)
                return
            }
            guard let outcome = session.submitTyped(textAnswer, hasMarkedText: field.markedTextRange != nil,
                                                    target: store.currentTargetLanguage) else { return }
            recordPlacementOutcome(for: q, outcome: outcome, revealed: false, store: store)
            apply(outcome, store: store)
            return
        }
        guard canSubmit else { return }
        let answer: LessonAnswer
        switch q.kind {
        case .multipleChoice, .trueFalse: answer = .option(selectedOption ?? "")
        case .arrange: answer = .arranged(arranged)
        case .match, .fillBlank, .translation: return
        }
        guard let outcome = session.submit(answer) else { return }
        recordPlacementOutcome(for: q, outcome: outcome, revealed: false, store: store)
        apply(outcome, store: store)
    }

    private func checkReviewedAnswer(_ question: LessonQuestion, field: UITextField, store: AppStore) {
        guard let source = question.reviewedSource else {
            reviewedAnswerUnavailable = true
            return
        }
        reviewedAnswerUnavailable = false
        let commit = ReviewedAnswerCommit(revision: answerRevision, text: textAnswer)
        let account = store.lastSignedInUserId
        let target = store.currentTargetLanguage
        reviewedCheck = Task { [weak self, weak field] in
            let fresh = await ReviewedSourceAnalysis.load(source.reference)
            guard let self, self.answerRevision == commit.revision else { return }
            self.reviewedCheck = nil
            guard !Task.isCancelled, let field, self.answerTextField === field,
                  self.current?.id == question.id, store.lastSignedInUserId == account,
                  store.currentTargetLanguage == target,
                  commit.matches(revision: self.answerRevision, text: field.text ?? "",
                                 hasMarkedText: field.markedTextRange != nil) else { return }
            guard let fresh, let outcome = self.session.submitTyped(commit.text, hasMarkedText: false, target: target,
                                                                    reviewedAnalysis: fresh) else {
                self.reviewedAnswerUnavailable = true
                return
            }
            self.recordPlacementOutcome(for: question, outcome: outcome, revealed: false, store: store)
            self.apply(outcome, store: store)
        }
    }

    private func cancelReviewedCheck() {
        reviewedAnswerUnavailable = false
        answerRevision = UUID()
        reviewedCheck?.cancel()
        reviewedCheck = nil
    }

    /// "Show me" (C12): the answer is shown and a miss is recorded — never an error-log entry.
    func reveal(store: AppStore) {
        if let q = current, q.kind.isTyped {
            guard answerTextField?.markedTextRange == nil,
                  GraderLanguageRules.targetCode(forGap: q.gap) == store.currentTargetLanguage.code else { return }
        }
        guard let q = current, let outcome = session.reveal() else { return }
        recordPlacementOutcome(for: q, outcome: outcome, revealed: true, store: store)
        apply(outcome, store: store)
    }

    func selectMatchLeft(_ gapId: String) {
        guard !revealed, !session.matchedIds.contains(gapId) else { return }
        Haptics.tap()
        // The "pick a French word first" flash has been answered: end it now, or
        // its remaining 900 ms would highlight every left button and hide which
        // word was just picked (lesson-3-6).
        needsLeftFlash?.cancel()
        if matchNeedsLeft {
            withAnimation(motion(.default)) { matchNeedsLeft = false }
        }
        matchSelectedLeft = gapId
    }

    /// True while the round still needs a French word picked: the right column is
    /// dimmed until then, and a tap on it flashes the left column (lesson-3-6).
    var matchAwaitsLeft: Bool {
        guard let q = current, q.kind == .match, !revealed else { return false }
        return matchSelectedLeft == nil
    }

    func selectMatchRight(_ gapId: String, store: AppStore) {
        guard !revealed else { return }
        guard let left = matchSelectedLeft else {
            // A meaning tapped with no word picked is not an answer, but it must not
            // be a dead tap either: say so instead of ignoring it.
            flashNeedsLeft()
            return
        }
        guard let outcome = session.matchPair(left: left, right: gapId) else {
            // A pair already tried this round: flash it again, but record nothing.
            if left != gapId, !session.matchedIds.contains(gapId) { flashWrongRight(gapId) }
            return
        }
        if outcome.correct {
            matchSelectedLeft = nil
        } else {
            flashWrongRight(gapId)
        }
        apply(outcome, store: store)
    }

    func isMatched(_ gapId: String) -> Bool { session.matchedIds.contains(gapId) }

    /// After the feedback: the next question, or the completion / recap screen.
    func advance(store: AppStore) {
        guard revealed else { return }
        if session.advance() {
            withAnimation(motion(.spring(response: 0.4, dampingFraction: 0.85))) { loadQuestion() }
            beginPlacementAttempt(store: store)
        } else {
            finish(store: store)
        }
    }

    // MARK: Evidence

    private func apply(_ outcome: LessonAnswerOutcome, store: AppStore) {
        for evidence in outcome.evidence { record(evidence, store: store) }
        if outcome.xp > 0 { store.awardXP(outcome.xp) }
        if outcome.correct {
            Haptics.success()
            if outcome.roundComplete { pop() }
        } else {
            UINotificationFeedbackGenerator().notificationOccurred(.error)
        }
        // Pass 2: lessons run without hearts, so a round never ends early; the
        // engine's dormant hearts end still reveals rather than stalling.
        if outcome.roundComplete || outcome.endedByHearts {
            feedback = outcome.feedback
            withAnimation(motion(.spring(response: 0.35, dampingFraction: 0.8))) { revealed = true }
        }
        if let word = outcome.masteredWord { showMastery(word) }
        if let conceptId = outcome.releasedConceptId {
            let name = store.concept(conceptId)?.name ?? "this skill"
            releaseNote = "Nice — you've got \(name), moving on."
        }
    }

    /// Every answer goes through `recordAnswer` (B6 / C11); a grade decided by the
    /// session (the accent slip's `.hard`) goes through `recordGradedAnswer`.
    private func record(_ evidence: LessonEvidence, store: AppStore) {
        if let grade = evidence.grade {
            store.recordGradedAnswer(gapId: evidence.gapId, grade: grade, format: evidence.format,
                                     conceptWeight: evidence.conceptWeight, isCheckIn: evidence.isCheckIn,
                                     firstTry: evidence.firstTry)
        } else {
            store.recordAnswer(gapId: evidence.gapId, correct: evidence.correct, format: evidence.format,
                               firstTry: evidence.firstTry, conceptWeight: evidence.conceptWeight,
                               isCheckIn: evidence.isCheckIn)
        }
        if let wrong = evidence.loggedAnswer {
            store.recordError(gap: evidence.gap, userAnswer: wrong, correctAnswer: evidence.correctAnswer)
        }
        // A miss that named another item on the table is a mix-up: link the pair so
        // the selector can rank it and the assembler can show the two together.
        if let partner = evidence.confusedWithGapId {
            store.recordConfusion(gapId: evidence.gapId, partnerGapId: partner)
        }
    }

    // MARK: Lesson end

    /// Completion bookkeeping (C13 / C14 / C25): minutes, `completeLesson`, the best
    /// for this lesson kind. A lesson cut short early records its evidence and minutes
    /// but is booked as abandoned (C5): no day count, no finishing XP.
    func finish(store: AppStore) {
        guard stage != .complete else { return }
        let now = Date()
        timer.pause(at: now)
        cancelPending()
        let result = session.summary
        let target = session.targetConceptId
        let wasPassed = target.map { store.hasPassedFullLesson($0) } ?? false
        unlockedConcepts = book(result, store: store, now: now)
        if result.answered > 0 { noteLevelMoment(result, target: target, wasPassed: wasPassed, store: store) }
        if result.answered > 0 {
            let offer = store.nextLessonOffer(counted: result.isCompleted,
                                              practisedBeforeLesson: practisedBeforeLesson, now: now)
            nextLessonOffer = offer
            // The one celebratory beat (UX-05): the streak ticked in this lesson.
            if offer.celebrates { Haptics.success() }
        }
        summary = result
        withAnimation(motion(.spring(response: 0.45, dampingFraction: 0.85))) { stage = .complete }
    }

    /// The learner confirmed a quit (C13). Same bookkeeping as `finish`: which
    /// control ended the lesson does not decide whether it counts — `session.quit()`
    /// settles the end reason and `LessonSummary.isCompleted` the completion rule, so
    /// the X counts exactly as finishing the last question would.
    func confirmQuit(store: AppStore) {
        let now = Date()
        timer.pause(at: now)
        cancelPending()
        session.quit()
        book(session.summary, store: store, now: now)
    }

    /// Hand one finished lesson to the store: minutes, the lesson itself (abandoned
    /// decided in one place), and the personal best for a lesson played to the end.
    /// Nothing answered means nothing to book. Returns the concepts it unlocked.
    @discardableResult
    private func book(_ result: LessonSummary, store: AppStore, now: Date) -> [String] {
        guard result.answered > 0 else { return [] }
        store.recordLessonMinutes(timer.creditedMinutes(at: now), now: now)
        // The accuracy marks the full lesson passed on the Learn path: only a lesson
        // with a target concept, played to the end at or above
        // `Tuning.fullLessonPassAccuracy`, is a pass (`LevelProgress.isPass`). The
        // level itself follows proven mastery (`MasteryRule`, D6), which the
        // lesson's answers have already booked.
        let unlocked = store.completeLesson(targetConceptId: session.targetConceptId, isCapstone: isCapstone,
                                            abandoned: !result.isCompleted, answered: result.answered,
                                            accuracy: result.accuracy, now: now)
        if result.end == .finished {
            isNewBest = store.recordLessonBest(kind: bestKind, accuracy: result.accuracy,
                                               streak: result.bestCombo, now: now)
        }
        return unlocked
    }

    /// The level moment for a lesson that just finished. The completion screen is
    /// where a level-up is celebrated, so it is acknowledged here and the feed
    /// does not celebrate it a second time.
    private func noteLevelMoment(_ result: LessonSummary, target: String?, wasPassed: Bool, store: AppStore) {
        let levelUp = store.pendingLevelUp
        let badge = LevelRingBadge.make(level: store.certifiedLevel, progress: store.levelProgress)
        levelMoment = LessonLevelMoment.make(levelUp: levelUp, targetName: store.concept(target)?.name,
                                             wasPassed: wasPassed,
                                             isPassed: target.map { store.hasPassedFullLesson($0) } ?? false,
                                             completed: result.isCompleted, isCapstone: isCapstone, badge: badge)
        if levelUp != nil { store.acknowledgeLevelUp() }
    }

    /// What the quit confirmation promises about today's count. The lesson is booked
    /// by `LessonSummary.isCompleted`, so the dialog reads the same rule instead of
    /// promising the learner something the booking will not do.
    var quitMessage: String {
        guard answeredCount > 0 else { return "Nothing has been answered yet." }
        return session.summary.isCompleted
            ? "What you've answered is kept, and you've done enough of this lesson for it to count toward today."
            : "What you've answered so far is kept; the lesson won't count as finished."
    }

    /// Drop every in-flight task (the cover is going away or the lesson is over).
    func cancelPending() {
        placementAttempt = nil
        cancelReviewedCheck()
        generation?.cancel()
        generation = nil
        explaining?.cancel()
        explaining = nil
        cancelPrefetch()
    }

    private func cancelPrefetch() {
        if let key = prefetchKey {
            LessonService.cancelPrefetch(lesson: lesson, level: key.level, optionCount: key.optionCount)
        }
        prefetch = nil
        prefetchKey = nil
    }

    /// Lesson time counts only while the app is active (C14 / D9).
    func scenePhaseChanged(_ phase: ScenePhase) {
        let now = Date()
        if phase == .active {
            timer.resume(at: now)
        } else {
            timer.pause(at: now)
        }
    }

    // MARK: Follow-up (C26)

    /// "Practice these now": a scoped lesson over the missed items replaces this one
    /// in place; an empty outcome shows the pipeline's own headline.
    ///
    /// The missed items lead, and `followUpGapIds` tops the scope up with their own
    /// concepts' other cards (lesson-8-4): a one-item follow-up has no French to
    /// build a reversed round from and no meanings to draw distractors from, so it
    /// would ask the same question twice against "hello" and "thank you".
    func practiceMissed(store: AppStore) {
        guard let summary, !summary.missed.isEmpty else { return }
        // Cards this lesson already drilled correctly must not come back as fill-ins:
        // re-grading them seconds later feeds FSRS a near-zero interval and wastes the
        // follow-up on material the learner just proved. The misses themselves stay in
        // the pool — they lead the scope and carry the concepts the top-up draws from.
        let alreadyReviewed = Set(lesson.gaps.map(\.id)).subtracting(summary.missedGapIds)
        let ids = LessonScheduler.followUpGapIds(missed: summary.missedGapIds,
                                                 from: store.gaps.filter { !alreadyReviewed.contains($0.id) })
        switch LessonPipeline(store: store).outcome(for: .gapIds(ids, name: "Missed items")) {
        case .lesson(let next):
            restart(with: next)
        case .empty(let headline):
            followUpNotice = headline
        }
    }

    /// "Next lesson" on the completion screen (UX-05): the same Smart selection
    /// Home's lesson button asks for, played in this cover so the learner does not
    /// go back through Home. An empty outcome withdraws the button and says why.
    func startNextLesson(store: AppStore) {
        switch LessonPipeline(store: store).outcome(for: .smart()) {
        case .lesson(let next):
            restart(with: next)
        case .empty:
            nextLessonExhausted = true
        }
    }

    /// The completion screen's buttons and which one leads, from what the lesson
    /// ended with and what the follow-ups already came back with.
    var completionActions: LessonCompletionActions {
        LessonCompletionActions.resolve(outOfHearts: summary?.end == .outOfHearts,
                                        hasMissed: !(summary?.missed.isEmpty ?? true),
                                        practiceExhausted: followUpNotice != nil,
                                        nextAvailable: nextLessonOffer?.nextAvailable == true,
                                        nextExhausted: nextLessonExhausted)
    }

    private func restart(with next: AssembledLesson) {
        cancelPending()
        lesson = next
        isCapstone = false
        session = LessonSession(lesson: next, isCapstone: false)
        summary = nil
        unlockedConcepts = []
        isNewBest = false
        levelMoment = nil
        followUpNotice = nil
        nextLessonOffer = nil
        nextLessonExhausted = false
        conceptExplanations = [:]
        masteryFlash = nil
        timer = LessonTimer()
        loadQuestion()
        withAnimation(motion(.spring(response: 0.4, dampingFraction: 0.85))) { stage = .intro }
    }

    // MARK: Teaching fallback (C17)

    /// AI summaries only for skill cards the content did not write a `teaching` block
    /// for, and only when the stored description is thin. Best-effort, cancellable.
    func loadConceptExplanations() {
        guard explaining == nil, LessonService.hasKey else { return }
        let thin = conceptBlocks.filter {
            $0.teaching == nil && $0.explanation.count < Tuning.thinExplanationLength && conceptExplanations[$0.id] == nil
        }
        guard !thin.isEmpty else { return }
        explaining = Task { [weak self] in
            for block in thin {
                guard !Task.isCancelled else { return }
                if let text = await LessonService.explainConcept(name: block.concept.name,
                                                                 category: block.concept.category.label,
                                                                 level: block.concept.cefrLevel) {
                    self?.conceptExplanations[block.id] = text
                }
            }
        }
    }

    // MARK: Transient flashes

    private func flashNeedsLeft() {
        Haptics.tap()
        withAnimation(motion(.default)) { matchNeedsLeft = true }
        needsLeftFlash?.cancel()
        needsLeftFlash = Task { [weak self] in
            try? await Task.sleep(for: .milliseconds(900))
            guard !Task.isCancelled, let self else { return }
            withAnimation(self.motion(.default)) { self.matchNeedsLeft = false }
        }
    }

    private func flashWrongRight(_ gapId: String) {
        withAnimation(motion(.default)) { matchWrongRight = gapId }
        wrongFlash?.cancel()
        wrongFlash = Task { [weak self] in
            try? await Task.sleep(for: .milliseconds(500))
            guard !Task.isCancelled, let self else { return }
            withAnimation(self.motion(.default)) { self.matchWrongRight = nil }
        }
    }

    private func showMastery(_ word: String) {
        withAnimation(motion(.spring(response: 0.4, dampingFraction: 0.6))) { masteryFlash = word }
        masteryTask?.cancel()
        masteryTask = Task { [weak self] in
            try? await Task.sleep(for: .seconds(Tuning.lessonFlashSeconds))
            guard !Task.isCancelled, let self else { return }
            withAnimation(self.motion(.default)) { self.masteryFlash = nil }
        }
    }

    private func pop() {
        comboPop = true
        popTask?.cancel()
        popTask = Task { [weak self] in
            try? await Task.sleep(for: .milliseconds(320))
            guard !Task.isCancelled, let self else { return }
            self.comboPop = false
        }
    }
}
