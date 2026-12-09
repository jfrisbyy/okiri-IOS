//
//  LessonQuestion.swift
//  Okiri
//
//  The lesson's question model, view-free so the scheduler, grader and parser
//  can be exercised headlessly. `LessonView` only renders these.
//

import Foundation

// MARK: - Kinds and levels

/// The practice formats a lesson can present.
nonisolated enum QuestionKind: String, CaseIterable, Codable, Hashable {
    case multipleChoice, fillBlank, trueFalse, translation, arrange, match

    /// The evidence format the store records this kind as.
    var answerFormat: AnswerFormat {
        switch self {
        case .multipleChoice: return .multipleChoice
        case .fillBlank: return .fillBlank
        case .trueFalse: return .trueFalse
        case .translation: return .translation
        case .arrange: return .arrange
        case .match: return .match
        }
    }

    /// Typed formats go through `AnswerGrader`; the rest compare a selection.
    var isTyped: Bool { self == .fillBlank || self == .translation }

    /// The progression tier this format belongs to (C18).
    var level: QuestionLevel {
        switch self {
        case .multipleChoice, .match: return .recognition
        case .fillBlank, .trueFalse: return .recall
        case .translation, .arrange: return .production
        }
    }
}

/// Format progression by the gap's own evidence (C18): recognition for new
/// items, recall once there is some evidence, production once it is strong.
nonisolated enum QuestionLevel: Int, Comparable, Hashable, CaseIterable {
    case recognition = 0, recall = 1, production = 2

    nonisolated static func < (lhs: QuestionLevel, rhs: QuestionLevel) -> Bool { lhs.rawValue < rhs.rawValue }
}

/// Where a question came from — the local scheduler or the AI writer.
nonisolated enum QuestionSource: Hashable {
    case local, ai
}

// MARK: - Accent keys

/// The accented letters French spelling needs, offered as a key row above the
/// keyboard on typed questions (UX-21): on an English keyboard each one is a
/// long-press, so slips are frequent and land as "Almost — check the accents".
/// Lower case only — typed answers are graded case-insensitively.
nonisolated enum FrenchAccentKeys {
    static let characters: [String] = ["é", "è", "ê", "ë", "à", "â", "ç", "ù", "û", "ô", "î", "ï", "œ"]

    /// `text` with `key` typed over `selection` (an insertion point is an empty
    /// range), and the cursor's character offset just after the key. A missing or
    /// stale selection appends at the end.
    static func insert(_ key: String, into text: String,
                       replacing selection: Range<String.Index>?) -> (text: String, cursorOffset: Int) {
        guard let selection,
              selection.lowerBound >= text.startIndex, selection.upperBound <= text.endIndex else {
            return (text + key, text.count + key.count)
        }
        let start = text.distance(from: text.startIndex, to: selection.lowerBound)
        var out = text
        out.replaceSubrange(selection, with: key)
        return (out, start + key.count)
    }
}

// MARK: - Question

/// Approved per-item data supplied by the script exercise. Aliases belong only
/// to this item and are used only when its target is active.
nonisolated struct LessonScriptExercise: Sendable {
    enum Tiles: Sendable {
        case letters([String])
        case morphemes([String])
    }

    let targetCode: String
    var tiles: Tiles?
    var transliterations: [String] = []
}

nonisolated struct LessonQuestion: Identifiable {
    /// Kept for source compatibility with the existing view (`LessonQuestion.Kind`).
    typealias Kind = QuestionKind

    static let translationPrompt = "Translate to French:"

    let id = UUID()
    let gap: GapItem
    let kind: QuestionKind
    var prompt: String
    var correctAnswer: String
    var options: [String] = []
    var statement: String = ""
    /// A short pre-answer hint; nil when the content has nothing honest to say.
    var hint: String?
    var tokens: [String] = []          // arrange: shuffled word bank
    var correctOrder: [String] = []    // arrange: target order
    var matchGaps: [GapItem] = []      // match: the pairs to connect
    var isRemedial: Bool = false
    // --- Package C additions (all defaulted so existing call sites keep compiling) ---
    /// The selector's role for this gap (`.checkIn` → pass `isCheckIn: true` to the store).
    var role: SelectedItemRole = .review
    /// A blind-spot probe: one diagnostic MC item, never remediated (B13 / C19).
    var isProbe: Bool = false
    /// Part of a capstone: no remedials, no reveals, first attempt is the tally (C16).
    var isCapstone: Bool = false
    /// A stepped-down remedial that shows the correct answer before the learner picks (C6).
    var showsAnswer: Bool = false
    /// Multiple choice in the reverse direction: an English prompt with French
    /// options (the view speaks nothing for the prompt and French for the options).
    var isReversed: Bool = false
    /// True/false only: the meaning the statement CLAIMS for the French word — the
    /// item's own gloss when the statement is true, a distractor when it is false.
    /// The mistake log needs it, because "True" and "False" name neither the word
    /// nor what the learner got wrong. Nil for every other format.
    var claimedMeaning: String? = nil
    /// What the learner sees after answering, right or wrong (C10): the real meaning
    /// for true/false, the target sentence for arrange, the completed sentence for
    /// fill-blank, the content note otherwise.
    var explanation: String? = nil
    var source: QuestionSource = .local
    var scriptExercise: LessonScriptExercise? = nil
    var reviewedSourceAnalysis: ReviewedSourceAnalysis? = nil

    var requiresReviewedSource: Bool {
        reviewedSourceAnalysis != nil || gap.contextualSelection?.spans.contains { $0.reviewedReference != nil } == true
    }

    var reviewedSource: (reference: ReviewedSourceAnalysis.Reference, cue: SourceTextCue)? {
        if let analysis = reviewedSourceAnalysis {
            return (analysis.reference, .init(reference: analysis.reference.cueReference, text: analysis.sourceText))
        }
        guard let selection = gap.contextualSelection, selection.spans.count == 1,
              let span = selection.spans.first, let reference = span.reviewedReference,
              selection.itemID.utf8.elementsEqual(reference.itemId.utf8),
              selection.targetLanguageCode.utf8.elementsEqual(reference.targetLanguage.utf8),
              span.cueID.utf8.elementsEqual(reference.cueId.utf8),
              span.revision.utf8.elementsEqual(reference.textRevision.utf8),
              span.selectedText == correctAnswer else { return nil }
        return (reference, .init(reference: reference.cueReference, text: span.sourceText))
    }

    var conceptId: String? { gap.conceptId }

    func prompt(for target: TargetLanguageConfig) -> String {
        guard kind == .translation, prompt == Self.translationPrompt else { return prompt }
        return "Translate to \(target.displayName):"
    }

    var level: QuestionLevel { kind.level }
    /// The evidence format to record: a probe records as `.probe` whatever it looks like.
    var answerFormat: AnswerFormat { isProbe ? .probe : kind.answerFormat }
    var isCheckIn: Bool { role == .checkIn }
    /// A match interstitial spans several gaps; `gap` is only its first pair.
    var isInterstitial: Bool { kind == .match }
}

// MARK: - Grading verdict

/// What `AnswerGrader` says about a typed answer.
nonisolated enum AnswerVerdict: Equatable, Hashable {
    case correct
    /// Right apart from diacritics: counts as correct, graded `.hard`, and the
    /// lesson shows "Almost — check the accents: <expected>".
    case closeAccents(expected: String)
    /// Close enough (owner decision, 8 December 2026: "grading is lenient, with a
    /// note"): the right form with a little more around it — the whole word typed
    /// into a "___-y" blank, a listed lenient form. Accepted, graded `.hard` like an
    /// accent slip, and the learner sees the exact expected form alongside.
    case closeEnough(expected: String)
    /// The colloquial spoken form of the expected answer (owner, 8 December 2026,
    /// night: "accept colloquial spoken forms, leniently with a note"), for example
    /// « Qui tu as invité ? » for « Qui est-ce que tu as invité ? »
    /// (`GraderLanguageRules.spokenForms`). Accepted, graded `.hard`, and the learner
    /// sees the written form alongside.
    case spokenForm(expected: String)
    case incorrect

    /// Correct for scoring, hearts, XP and mastery (accent slips are not misses).
    var countsAsCorrect: Bool {
        if case .incorrect = self { return false }
        return true
    }

    var isExact: Bool {
        if case .correct = self { return true }
        return false
    }

    /// The honest feedback line for an accent slip; nil otherwise.
    var message: String? {
        if case .closeAccents(let expected) = self { return "Almost — check the accents: \(expected)" }
        if case .closeEnough(let expected) = self { return "Close enough — exactly: \(expected)" }
        if case .spokenForm(let expected) = self { return "That's how it's said in speech. Written: \(expected)" }
        return nil
    }

    /// A success short of exact: an accent slip, a close-enough answer or a spoken form (all `.hard`).
    var isNearMiss: Bool {
        switch self {
        case .closeAccents, .closeEnough, .spokenForm: return true
        case .correct, .incorrect: return false
        }
    }

    /// The FSRS grade to record: an accent slip or a close-enough answer is a
    /// `.hard` success (C3), every other outcome follows `Tuning.gradeMapping`.
    func reviewGrade(format: AnswerFormat, firstTry: Bool) -> ReviewGrade {
        switch self {
        case .closeAccents, .closeEnough, .spokenForm: return .hard
        case .correct: return Tuning.gradeMapping(format: format, correct: true, firstTry: firstTry)
        case .incorrect: return .again
        }
    }
}
