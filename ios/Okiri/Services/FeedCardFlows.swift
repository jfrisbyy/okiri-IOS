//
//  FeedCardFlows.swift
//  Okiri
//
//  The decisions behind the pass-2 feed cards (docs/redesign-pass2-spec.md),
//  view-free so the Linux harness compiles and tests them:
//   • a micro lesson card asks its items one at a time: which item is on
//     display, whether its verdict is showing, what the verdict says and how
//     the card signs off (`FeedMicroLessonFlow`);
//   • a progress card offers the path in Learn for a level-up or a mastered
//     concept (`FeedProgress.offersPath`);
//   • "Copy the subtitle" on a video card: which lines can be said, what the
//     sheet shows at each step of record → transcribe → compare, and when an
//     attempt counts toward the streak (`FeedShadowing`).
//
//  The cards (`FeedPracticeCards.swift`, `FeedCards.swift`) and the "Say it"
//  sheet (`FeedSheets.swift`) only draw these and report taps. Answers are
//  recorded through `FeedModel.answerMicroLesson`; a spoken attempt through
//  `AppStore.recordLearningActivity`. No French is authored here: every French
//  string is a concept's content or a video's own subtitle line.
//

import Foundation

// MARK: - Micro lesson

/// Where a micro lesson card stands.
nonisolated enum FeedMicroLessonPhase: Hashable, Sendable {
    /// The item at this index waits for an answer.
    case asking(Int)
    /// The item at this index was answered: its verdict shows, with "Next".
    case answered(Int)
    /// Every item was answered and the learner moved past the last verdict.
    case finished

    /// The item on display, nil once finished.
    var itemIndex: Int? {
        switch self {
        case .asking(let index), .answered(let index): return index
        case .finished: return nil
        }
    }
}

/// Progresses through committed answers. A cancelled timer cannot consume a later answer.
nonisolated struct FeedMicroProgression {
    struct Ticket: Hashable, Sendable {
        let id = UUID()
        let index: Int
    }

    private(set) var advanced = 0
    private(set) var ticket: Ticket?

    mutating func schedule(index: Int, phase: FeedMicroLessonPhase) {
        guard phase == .answered(index), ticket == nil else { return }
        ticket = Ticket(index: index)
    }

    mutating func hold() {
        ticket = nil
    }

    mutating func continueAnswer(index: Int, phase: FeedMicroLessonPhase, automatic: Ticket? = nil) -> Bool {
        guard phase == .answered(index), index >= advanced else { return false }
        if let automatic, automatic.index != index || ticket != automatic { return false }
        hold()
        advanced = index + 1
        return true
    }
}

/// What the card says once an item is answered.
nonisolated struct FeedMicroVerdict: Hashable, Sendable {
    let isCorrect: Bool
    /// One English line ("That's it." / "The answer is “…”.").
    let title: String
    /// The content's own note or meaning, when the item has one.
    let detail: String?
}

/// How a finished micro lesson signs off: warm, with no score.
nonisolated struct FeedMicroSummary: Hashable, Sendable {
    let title: String
    let detail: String
    let systemImage: String
}

nonisolated enum FeedMicroLessonFlow {
    /// The phase for a card with `itemCount` items, the item indexes the model
    /// has recorded answers for, and how many times the learner tapped "Next"
    /// on this card (view state, lost when the page is rebuilt). Items are asked
    /// in order, so a rebuilt card resumes at its last answered item; it never
    /// skips past an item that has no answer.
    static func phase(itemCount: Int, answered: Set<Int>, advanced: Int) -> FeedMicroLessonPhase {
        guard itemCount > 0 else { return .finished }
        var leading = 0
        while leading < itemCount && answered.contains(leading) { leading += 1 }
        let position = min(max(max(0, advanced), leading - 1), leading)
        if position >= itemCount { return .finished }
        return answered.contains(position) ? .answered(position) : .asking(position)
    }

    /// The button under a verdict: "Next", or "Finish" on the last item.
    static func continueLabel(after index: Int, itemCount: Int) -> String {
        index + 1 >= itemCount ? "Finish" : "Next"
    }

    /// The verdict for `chosen` on `item`: the right option named on a miss,
    /// and the content's own explanation when it has one.
    static func verdict(for item: FeedMicroItem, chosen: Int) -> FeedMicroVerdict {
        let note = item.explanation?.trimmingCharacters(in: .whitespacesAndNewlines)
        let detail = (note?.isEmpty ?? true) ? nil : note
        if item.isCorrect(chosen) {
            return FeedMicroVerdict(isCorrect: true, title: "That's it.", detail: detail)
        }
        let right = item.options.indices.contains(item.correctIndex) ? item.options[item.correctIndex] : ""
        let title = right.isEmpty ? "Not quite." : "Not quite. The answer is “\(right)”."
        return FeedMicroVerdict(isCorrect: false, title: title, detail: detail)
    }

    /// The verdict for a typed recall answer (a micro-lesson item or a recall
    /// check), in the lesson's own words: right, right but for the accents, or the
    /// answer named.
    static func verdict(typed answer: FeedTypedAnswer, prompt: FeedTypedPrompt) -> FeedMicroVerdict {
        let note = prompt.explanation?.trimmingCharacters(in: .whitespacesAndNewlines)
        let detail = (note?.isEmpty ?? true) ? nil : note
        switch answer.verdict {
        case .correct:
            return FeedMicroVerdict(isCorrect: true, title: "That's it.", detail: detail)
        case .closeAccents(let expected):
            return FeedMicroVerdict(isCorrect: true, title: "Almost — check the accents: “\(expected)”.", detail: detail)
        case .closeEnough(let expected):
            return FeedMicroVerdict(isCorrect: true, title: "Close enough. Exactly: “\(expected)”.", detail: detail)
        case .spokenForm(let expected):
            return FeedMicroVerdict(isCorrect: true, title: "That's how it's said in speech. Written: “\(expected)”.", detail: detail)
        case .incorrect:
            let right = prompt.answer.trimmingCharacters(in: .whitespacesAndNewlines)
            return FeedMicroVerdict(isCorrect: false,
                                    title: right.isEmpty ? "Not quite." : "Not quite. The answer is “\(right)”.",
                                    detail: detail)
        }
    }

    /// The instruction over a typed recall field (English UI copy).
    static func typedInstruction(for prompt: FeedTypedPrompt) -> String {
        prompt.kind == .translation ? "Type it in French" : "Type the missing word"
    }

    /// The sign-off once every item is answered. No numbers: all right, some
    /// right, or none right, each pointing at what happens next.
    static func summary(_ score: FeedMicroScore, conceptName: String) -> FeedMicroSummary {
        let name = conceptName.trimmingCharacters(in: .whitespacesAndNewlines)
        if score.total > 0 && score.correct >= score.total {
            let detail = name.isEmpty
                ? "All right. It comes back now and then so it sticks."
                : "All right on \(name). It comes back now and then so it sticks."
            return FeedMicroSummary(title: "Nicely done", detail: detail, systemImage: "sparkles")
        }
        if score.correct > 0 {
            return FeedMicroSummary(title: "Good practice",
                                    detail: "The ones you missed come back in your reviews.",
                                    systemImage: "checkmark.circle.fill")
        }
        return FeedMicroSummary(title: "A good start",
                                detail: "These come back in your reviews, a little at a time.",
                                systemImage: "leaf.fill")
    }
}

// MARK: - Progress

extension FeedProgress {
    /// Whether the card offers "See your path" (Learn): a level-up, a mastered and a
    /// slipping concept lead somewhere; the week's words are just a moment to enjoy.
    nonisolated var offersPath: Bool {
        switch moment {
        case .levelUp, .conceptMastered, .conceptSlipping: return true
        case .week: return false
        }
    }

    /// The card's large line: the new level, the concept's existing name, or
    /// "This week" (English UI copy; the name is the concept's own).
    nonisolated var featureLine: String {
        switch moment {
        case .levelUp(let level): return level.rawValue
        case .conceptMastered(_, let name), .conceptSlipping(_, let name, _):
            let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
            return trimmed.isEmpty ? headline : trimmed
        case .week: return "This week"
        }
    }
}

// MARK: - Copy the subtitle

/// What the "Say it" sheet shows.
nonisolated enum FeedShadowingStage: Equatable {
    /// The line, with the mic ready.
    case ready
    /// The microphone is on.
    case recording
    /// The clip is on its way to speech-to-text.
    case transcribing
    /// What was heard, compared word by word with the line.
    case result(attempt: String, ShadowingResult)
    /// Why there is no result (nothing heard, a failure, the mic unavailable).
    case notice(String)
}

/// The decisions behind a Say-it card: a concept line to say, as practice. Say it
/// is practice, not scoring (pass 3): the feedback is light and nothing counts
/// toward mastery or the level.
nonisolated enum FeedSayItFlow {
    /// The card's instruction (English UI copy).
    static let instruction = "Say it in French"
    /// The button that shows the French before an attempt.
    static let revealLabel = "Show the French"
    /// What the sheet says before an attempt, while the French is hidden.
    static let readyHint = "Say it out loud in French, then check it against the line."

    /// The line under a result: light feedback on the attempt, never a score.
    static func resultLine(_ result: FeedSayItResult) -> String {
        if result.isMatch { return "Well said." }
        if !result.saidTargetForm {
            return "Close, but the key words weren't there. Listen to the line and try again."
        }
        return result.comparison.band == .close ? "Close. Try it once more." : "Try again."
    }
}

nonisolated enum FeedShadowing {
    /// What the mic notices offer instead of speaking (`MicAvailability.message`).
    static let typedAlternative = "keep watching with subtitles"

    /// Shown when the microphone could not start.
    static let micFailedNotice = "The microphone couldn't start. Try again in a moment."

    /// Longest recording of one line, in seconds.
    static var recordingSeconds: Int { max(1, Tuning.feedShadowingRecordingSeconds) }

    /// A line can be said when it is a feed-language line (never an English
    /// caption) with at least one word to compare.
    static func canSay(_ line: TranscriptSegment) -> Bool {
        line.allowsWordLookup && !ShadowingScorer.parts(of: line.text).isEmpty
    }

    /// Why the mic cannot be tried, nil when recording may start. A denied
    /// permission still tries (the recorder's failure opens the Settings alert),
    /// as Speak does.
    static func micNotice(for availability: MicAvailability) -> String? {
        if availability.isReady || availability == .permissionDenied { return nil }
        return availability.message(typedAlternative: typedAlternative)
    }

    /// What the sheet shows: the recorder's live state first, then the last step.
    static func displayed(stage: FeedShadowingStage, isRecording: Bool, isTranscribing: Bool) -> FeedShadowingStage {
        if isRecording { return .recording }
        if isTranscribing { return .transcribing }
        return stage
    }

    /// The step after a transcription: the attempt scored against the line, or
    /// the outcome's own learner-facing notice.
    static func stage(after outcome: TranscriptionOutcome, line: String) -> FeedShadowingStage {
        switch outcome {
        case .text(let attempt):
            return .result(attempt: attempt, ShadowingScorer.score(attempt: attempt, target: line))
        case .nothingHeard, .failed:
            return .notice(outcome.message ?? micFailedNotice)
        }
    }

    /// A spoken attempt that was heard counts the day toward the streak (pass 2:
    /// a speaking prompt teaches French); nothing heard does not.
    static func countsAsLearning(_ outcome: TranscriptionOutcome) -> Bool {
        guard let text = outcome.text else { return false }
        return !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    /// The mic button's label for a stage.
    static func micLabel(for stage: FeedShadowingStage) -> String {
        switch stage {
        case .recording: return "Stop"
        case .transcribing: return "Listening back…"
        case .result, .notice: return "Try again"
        case .ready: return "Record"
        }
    }

    /// The headline over a stage.
    static func headline(for stage: FeedShadowingStage) -> String {
        switch stage {
        case .ready: return "Say this line"
        case .recording: return "Listening…"
        case .transcribing: return "Checking what you said…"
        case .result(_, let result): return result.band.title
        case .notice: return "Let's try that again"
        }
    }
}
