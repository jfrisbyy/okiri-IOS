//
//  LessonLibraryWire.swift
//  FluentFrenchIOS
//
//  The shared lesson library's wire shapes (wave 2; backend
//  `_shared/lesson_contract.ts`, v1): one need in — a micro lesson for a concept,
//  a pack for a learner's targets, a comprehension check for a clip window — and
//  one generated, checked library item out. The fixture
//  `Fixtures/lessons/library_responses.json` is byte-identical on both sides.
//
//  Privacy: the request carries a COVERAGE PROFILE (P(known) per frequency band,
//  rounded), never the learner's word list; recurring errors are concept ids and
//  interests are slugs, never free text.
//
//  Decoding is tolerant where the app can still act (unknown optional fields are
//  ignored, a missing list is empty) and strict where grading depends on it: an
//  item whose type, level or any question kind the app does not know is dropped
//  whole (`LibraryResponse.item == nil`), never shown half-gradable.
//

import Foundation

nonisolated enum LibraryItemType: String, Codable, CaseIterable, Hashable, Sendable {
    case microLesson = "micro_lesson"
    case lessonSet = "lesson_set"
    case wordPack = "word_pack"
    case phrasePack = "phrase_pack"
    case scenarioPack = "scenario_pack"
    case comprehensionCheck = "comprehension_check"

    var isPack: Bool { self == .wordPack || self == .phrasePack || self == .scenarioPack }
    var isLesson: Bool { self == .microLesson || self == .lessonSet }
}

nonisolated enum LibraryQuestionKind: String, Codable, Hashable, Sendable {
    case mc
    case tf
    case fillBlank = "fill_blank"
    case translate

    /// A typed (recall) question.
    var isTyped: Bool { self == .fillBlank || self == .translate }
}

nonisolated enum LibraryQuestionRole: String, Codable, Hashable, Sendable {
    case gist, detail, word
}

nonisolated enum LibraryPromptLanguage: String, Codable, Hashable, Sendable {
    case native, target
}

nonisolated enum LibraryItemStatus: String, Codable, Hashable, Sendable {
    case active, promoted, retired
}

/// One question of a library item, as the server checked it.
nonisolated struct LibraryQuestion: Decodable, Hashable, Sendable {
    let id: String
    let kind: LibraryQuestionKind
    let role: LibraryQuestionRole?
    let promptLanguage: LibraryPromptLanguage
    /// The question line; a fill-blank's is a target-language sentence with `AnswerGrader.blankToken` once.
    let prompt: String
    /// True/false: the claim. Translate: the native-language text to put into the target language.
    let statement: String?
    let options: [String]
    let correctIndex: Int?
    let correct: Bool?
    /// Typed kinds: the exact expected form.
    let answer: String?
    let accepted: [String]
    let closeEnough: [String]
    /// The target-language form the question is about, and its native meaning.
    let form: String?
    let meaning: String?
    let hint: String?
    let explanation: String?
    let conceptId: String?
    let targets: [String]

    private enum CodingKeys: String, CodingKey {
        case id, kind, role, promptLanguage, prompt, statement, options, correctIndex, correct, answer, accepted
        case closeEnough, form, meaning, hint, explanation, conceptId, targets
    }

    init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .id)
        kind = try c.decode(LibraryQuestionKind.self, forKey: .kind)
        role = try? c.decodeIfPresent(LibraryQuestionRole.self, forKey: .role)
        promptLanguage = (try? c.decodeIfPresent(LibraryPromptLanguage.self, forKey: .promptLanguage)) ?? .native
        prompt = try c.decode(String.self, forKey: .prompt)
        statement = try c.decodeIfPresent(String.self, forKey: .statement)
        options = try c.decodeIfPresent([String].self, forKey: .options) ?? []
        correctIndex = try c.decodeIfPresent(Int.self, forKey: .correctIndex)
        correct = try c.decodeIfPresent(Bool.self, forKey: .correct)
        answer = try c.decodeIfPresent(String.self, forKey: .answer)
        accepted = try c.decodeIfPresent([String].self, forKey: .accepted) ?? []
        closeEnough = try c.decodeIfPresent([String].self, forKey: .closeEnough) ?? []
        form = try c.decodeIfPresent(String.self, forKey: .form)
        meaning = try c.decodeIfPresent(String.self, forKey: .meaning)
        hint = try c.decodeIfPresent(String.self, forKey: .hint)
        explanation = try c.decodeIfPresent(String.self, forKey: .explanation)
        conceptId = try c.decodeIfPresent(String.self, forKey: .conceptId)
        targets = try c.decodeIfPresent([String].self, forKey: .targets) ?? []
    }
}

/// A pack's word or phrase.
nonisolated struct LibraryPackEntry: Decodable, Hashable, Sendable {
    let form: String
    let meaning: String
    let example: String?
    let exampleMeaning: String?
}

/// A lesson's one-line rule and worked example.
nonisolated struct LibraryIntro: Decodable, Hashable, Sendable {
    let rule: String
    let example: String?
    let exampleMeaning: String?
    let commonMistake: String?
}

/// A comprehension check's source (`clip:<videoId>:<start>-<end>` or `article:<originalId>`).
nonisolated struct LibrarySourceRef: Decodable, Hashable, Sendable {
    let kind: String
    let ref: String
}

/// One library item.
nonisolated struct LibraryItem: Decodable, Hashable, Sendable {
    let v: Int
    let id: String
    let type: LibraryItemType
    let language: String
    /// Nil for a target-only item (no native-language text).
    let nativeLanguage: String?
    let level: CEFRLevel
    let conceptId: String?
    let targets: [String]
    let theme: String?
    let source: LibrarySourceRef?
    let title: String
    let intro: LibraryIntro?
    let entries: [LibraryPackEntry]
    let scenario: String?
    let questions: [LibraryQuestion]
    let personal: Bool
    let status: LibraryItemStatus

    private enum CodingKeys: String, CodingKey {
        case v, id, type, language, nativeLanguage, level, conceptId, targets, theme, source, title, intro, entries
        case scenario, questions, personal, status
    }

    init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        v = try c.decode(Int.self, forKey: .v)
        id = try c.decode(String.self, forKey: .id)
        type = try c.decode(LibraryItemType.self, forKey: .type)
        language = try c.decode(String.self, forKey: .language)
        nativeLanguage = try c.decodeIfPresent(String.self, forKey: .nativeLanguage)
        level = try c.decode(CEFRLevel.self, forKey: .level)
        conceptId = try c.decodeIfPresent(String.self, forKey: .conceptId)
        targets = try c.decodeIfPresent([String].self, forKey: .targets) ?? []
        theme = try c.decodeIfPresent(String.self, forKey: .theme)
        source = try? c.decodeIfPresent(LibrarySourceRef.self, forKey: .source)
        title = try c.decodeIfPresent(String.self, forKey: .title) ?? ""
        intro = try? c.decodeIfPresent(LibraryIntro.self, forKey: .intro)
        entries = try c.decodeIfPresent([LibraryPackEntry].self, forKey: .entries) ?? []
        scenario = try c.decodeIfPresent(String.self, forKey: .scenario)
        questions = try c.decode([LibraryQuestion].self, forKey: .questions)
        personal = try c.decodeIfPresent(Bool.self, forKey: .personal) ?? false
        status = (try? c.decodeIfPresent(LibraryItemStatus.self, forKey: .status)) ?? .active
    }
}

/// The answer to a get request. `item` is nil when it did not decode (dropped whole).
nonisolated struct LibraryResponse: Decodable, Hashable, Sendable {
    let v: Int
    let requestId: String
    let item: LibraryItem?
    let reused: Bool
    let fit: Double?

    private enum CodingKeys: String, CodingKey { case v, requestId, item, reused, fit }

    init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        v = try c.decode(Int.self, forKey: .v)
        requestId = try c.decode(String.self, forKey: .requestId)
        item = try? c.decodeIfPresent(LibraryItem.self, forKey: .item)
        reused = try c.decodeIfPresent(Bool.self, forKey: .reused) ?? false
        fit = try c.decodeIfPresent(Double.self, forKey: .fit)
    }
}

// MARK: - Requests

/// Where a comprehension check's text comes from (the server fetches its own copy).
nonisolated enum LibraryNeedSource: Hashable, Sendable, Encodable {
    case clip(videoId: String, start: Int, end: Int)
    case article(originalId: String)

    private enum CodingKeys: String, CodingKey { case kind, videoId, start, end, originalId }

    func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case .clip(let videoId, let start, let end):
            try c.encode("clip", forKey: .kind)
            try c.encode(videoId, forKey: .videoId)
            try c.encode(start, forKey: .start)
            try c.encode(end, forKey: .end)
        case .article(let originalId):
            try c.encode("article", forKey: .kind)
            try c.encode(originalId, forKey: .originalId)
        }
    }
}

/// What one request asks for.
nonisolated struct LibraryNeed: Encodable, Hashable, Sendable {
    let type: LibraryItemType
    let language: String
    let nativeLanguage: String
    let level: CEFRLevel
    let conceptId: String?
    let targets: [String]
    let theme: String?
    let source: LibraryNeedSource?
}

/// What the server may know of the learner for choosing: no word list, no free text.
nonisolated struct LibraryLearnerContext: Encodable, Hashable, Sendable {
    /// P(known) per frequency band, index = band − 1, rounded.
    let coverageByBand: [Double]
    let recurringErrors: [String]
    let interests: [String]
    let seenItemIds: [String]
}

nonisolated struct LibraryGetRequest: Encodable, Hashable, Sendable {
    var v: Int = LessonLibraryContract.version
    var op: String = "get"
    let requestId: String
    /// "guest" | "free" | "paid": a display hint; the server reads the tier it can verify.
    let entitlement: String?
    let need: LibraryNeed
    let learner: LibraryLearnerContext
}

/// How one served item went, for the variant's quality (counts only).
nonisolated struct LibraryItemOutcome: Encodable, Hashable, Sendable {
    let completed: Bool
    let answered: Int
    let correct: Int
    let closeEnough: Int
    let retained: Bool?
    let report: Bool
}

nonisolated struct LibraryOutcomeRequest: Encodable, Hashable, Sendable {
    var v: Int = LessonLibraryContract.version
    var op: String = "outcome"
    let itemId: String
    let outcome: LibraryItemOutcome
}

nonisolated struct LibraryOutcomeResponse: Decodable, Hashable, Sendable {
    let v: Int
    let itemId: String
    let status: LibraryItemStatus
}

nonisolated enum LessonLibraryContract {
    /// The wire version (`v`), the backend's `LESSON_CONTRACT_VERSION`.
    static let version = 1
    /// The Edge Function (backend/supabase/functions/lessons).
    static let functionName = "lessons"
}
