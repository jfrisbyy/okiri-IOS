//
//  SpeakSession.swift
//  Okiri
//
//  SE-0: the speaking engine's contracts (docs/speaking-engine-design.md §1–§2,
//  pass 3 notes of 8 December 2026). One session is a journal, a Kiri call or a
//  scenario mission; whatever wrote its transcript (a live streaming provider,
//  ElevenLabs Agents' post-call transcript, or the speech worker chunk by chunk
//  for Lingala, Haitian Creole and Igbo), it arrives in ONE shape: indexed words
//  with a language tag, a recogniser confidence, times and a state. Then the
//  same LLM span detection finds the native-language parts and the gaps.
//
//  The wire shapes are pinned by the fixtures under
//  `backend/supabase/functions/tests/fixtures/speak/` (byte-identical copies in
//  `OkiriTests/Fixtures/speak/`); both sides decode the same bytes.
//  Compact keys follow the design (§2.2): i, w, l, c, s, e, st, at.
//
//  Language-neutral by construction: nothing here names a language; codes are
//  data. Pure and view-free.
//

import Foundation

// MARK: - Words and ranges

/// Which language a transcript word is in: the target language, the learner's
/// own language, or unclassified relative to that pair. An optional source language
/// on an unclassified word or span identifies a supported third language.
nonisolated enum SpokenLanguageTag: String, Codable, Hashable, Sendable {
    case target = "t"
    case native = "n"
    case unsure = "u"
}

/// A word's place in the recogniser's life cycle (§1.8): interim words may still
/// change, finals never do, and words still volatile when a session ends are kept
/// as `unfinalised` (saved, never analysed for errors).
nonisolated enum SpokenWordState: String, Codable, Hashable, Sendable {
    case volatile
    case final
    case unfinalised
}

/// An inclusive range of word indices (`[first, last]` on the wire).
nonisolated struct SpeakWordRange: Codable, Hashable, Sendable {
    let first: Int
    let last: Int

    init(_ first: Int, _ last: Int) {
        self.first = min(first, last)
        self.last = max(first, last)
    }

    var count: Int { last - first + 1 }
    var indices: ClosedRange<Int> { first...last }

    func contains(_ index: Int) -> Bool { index >= first && index <= last }
    func overlaps(_ other: SpeakWordRange) -> Bool { first <= other.last && other.first <= last }

    /// One word either side, clamped to `0..<wordCount` (guard G4's window).
    func widened(by margin: Int, wordCount: Int) -> SpeakWordRange {
        SpeakWordRange(max(0, first - margin), min(max(0, wordCount - 1), last + margin))
    }

    init(from decoder: Decoder) throws {
        var c = try decoder.unkeyedContainer()
        let a = try c.decode(Int.self)
        let b = try c.decode(Int.self)
        guard a >= 0, b >= a, c.isAtEnd else {
            throw DecodingError.dataCorruptedError(in: c, debugDescription: "a word range is [first, last] with 0 ≤ first ≤ last")
        }
        self.init(a, b)
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.unkeyedContainer()
        try c.encode(first)
        try c.encode(last)
    }
}

/// One recognised (or typed) word.
nonisolated struct SpokenWord: Codable, Hashable, Sendable {
    /// Position in the session's transcript; every span refers to it.
    private(set) var index: Int
    var text: String
    /// Seconds from the session start.
    var start: Double
    var end: Double
    /// The recogniser's confidence 0…1; nil when there is none (a corrected or typed word).
    var confidence: Double?
    var lang: SpokenLanguageTag
    var state: SpokenWordState
    var sourceLanguage: String?

    init(index: Int, text: String, start: Double, end: Double, confidence: Double?,
         lang: SpokenLanguageTag, state: SpokenWordState = .final, sourceLanguage: String? = nil) {
        self.index = index
        self.text = text
        self.start = start
        self.end = end
        self.confidence = confidence
        self.lang = lang
        self.state = state
        self.sourceLanguage = sourceLanguage
    }

    func reindexed(to index: Int, state: SpokenWordState? = nil) -> SpokenWord {
        var copy = self
        copy.index = index
        if let state { copy.state = state }
        return copy
    }

    private enum CodingKeys: String, CodingKey {
        case index = "i", text = "w", start = "s", end = "e", confidence = "c", lang = "l", state = "st", sourceLanguage
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        index = try c.decode(Int.self, forKey: .index)
        text = try c.decode(String.self, forKey: .text)
        start = try c.decode(Double.self, forKey: .start)
        end = try c.decode(Double.self, forKey: .end)
        confidence = try c.decodeIfPresent(Double.self, forKey: .confidence)
        lang = try c.decode(SpokenLanguageTag.self, forKey: .lang)
        state = try c.decodeIfPresent(SpokenWordState.self, forKey: .state) ?? .final
        sourceLanguage = try c.decodeIfPresent(String.self, forKey: .sourceLanguage)
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(index, forKey: .index)
        try c.encode(text, forKey: .text)
        try c.encode(start, forKey: .start)
        try c.encode(end, forKey: .end)
        try c.encode(confidence, forKey: .confidence)
        try c.encode(lang, forKey: .lang)
        try c.encode(state, forKey: .state)
        try c.encodeIfPresent(sourceLanguage, forKey: .sourceLanguage)
    }
}

// MARK: - Code-switch spans and bridges

/// A run of words in one language (SE-1's segmenter output, §1.5).
nonisolated struct CodeSwitchSpan: Codable, Hashable, Sendable {
    var lang: SpokenLanguageTag
    var range: SpeakWordRange
    var start: Double
    var end: Double
    /// The run is over: a word of the other language followed it, or a silence did.
    var ended: Bool
    /// A short native run that may be a loanword: the assist call checks the target
    /// lexicon before anything is shown (§1.5 rule 3).
    var checkTarget: Bool
    var sourceLanguage: String? = nil

    private enum CodingKeys: String, CodingKey {
        case lang = "l", range = "at", start = "s", end = "e", ended, checkTarget, sourceLanguage
    }
}

/// The help shown live for a native span: the missing part in the target language,
/// fitted to the learner's own sentence (§1.6). Kept on the session so credits can
/// exclude what was read off the screen (guard G11).
nonisolated struct ShownBridge: Codable, Hashable, Sendable {
    /// The native span it answered, when it came from a transcript.
    var range: SpeakWordRange?
    /// The native words as the learner said or typed them.
    var span: String
    /// The target-language fragment shown (runtime help, never authored content).
    var fragment: String
    /// How many of the words before the span the fragment replaced (0…2).
    var replaceBefore: Int
    var lemmaIds: [Int]
    /// Seconds from the session start at which it appeared.
    var shownAt: Double

    private enum CodingKeys: String, CodingKey {
        case range = "at", span, fragment, replaceBefore, lemmaIds, shownAt = "t"
    }
}

// MARK: - The session

/// How the learner produced the session.
nonisolated enum SpeakMode: String, Codable, Hashable, Sendable {
    /// A spoken monologue (the journal).
    case speech
    /// A written entry: mixed language expected; G5 (audibility) is off.
    case writing
    /// A live call (Kiri or a scenario character): the learner's turns are the words.
    case call
}

/// What the learner is doing: each activity routes differently (`SpeakRouting`).
nonisolated enum SpeakActivity: String, Codable, CaseIterable, Hashable, Sendable {
    /// The uninterrupted speaking journal: own pipeline only (transcript, then LLM span detection).
    case journal
    /// A call with Kiri (coach mode).
    case kiriCall
    /// A scenario mission (in character).
    case scenario
}

/// Which pipeline runs a session (pass 3, "voice models and live-call routing").
nonisolated enum SpeakRoute: String, Codable, Hashable, Sendable {
    /// ElevenLabs Agents, for every language it accepts as a conversation language (calls only).
    case elevenLabsAgent
    /// Okiri's own pipeline: ONE path. A recogniser writes the transcript (live, or
    /// chunk by chunk during the session); LLM span detection finds the native parts.
    case ownPipeline
    /// No pipeline serves this language for this activity yet: the feature is off for it.
    case unavailable
}

/// How a session ended (§1.8): every way is treated as the swipe.
nonisolated enum SpeakEndReason: String, Codable, Hashable, Sendable {
    case swipe, background, interruption, hardCap, callEnded
}

/// One turn of a call. Agent turns are context only (never judged); learner turns
/// point at the session's words.
nonisolated struct SpeakTurn: Codable, Hashable, Sendable {
    nonisolated enum Role: String, Codable, Hashable, Sendable { case agent, learner }
    var role: Role
    var text: String?
    var range: SpeakWordRange?

    private enum CodingKeys: String, CodingKey { case role = "r", text, range = "at" }
}

/// A speaking session: the transcript and what was shown during it.
nonisolated struct SpeakSession: Codable, Hashable, Sendable {
    static let contractVersion = 1

    var v: Int = SpeakSession.contractVersion
    let id: String
    /// Target-language ISO code: every store and table keyed by it.
    let language: String
    let nativeLanguage: String
    let level: CEFRLevel
    var promptId: String?
    var mode: SpeakMode
    var activity: SpeakActivity
    var route: SpeakRoute
    var startedAt: Date
    var endedAt: Date?
    var endedBy: SpeakEndReason?
    var words: [SpokenWord]
    /// Sentences as inclusive word ranges, in order.
    var sentences: [SpeakWordRange]
    var spans: [CodeSwitchSpan]
    var bridges: [ShownBridge]
    var turns: [SpeakTurn]
    /// Length of the recording, seconds; nil for a written session.
    var audioSeconds: Double?

    init(id: String, language: String, nativeLanguage: String, level: CEFRLevel, promptId: String? = nil,
         mode: SpeakMode, activity: SpeakActivity, route: SpeakRoute, startedAt: Date, endedAt: Date? = nil,
         endedBy: SpeakEndReason? = nil, words: [SpokenWord], sentences: [SpeakWordRange], spans: [CodeSwitchSpan] = [],
         bridges: [ShownBridge] = [], turns: [SpeakTurn] = [], audioSeconds: Double? = nil) {
        self.id = id
        self.language = language
        self.nativeLanguage = nativeLanguage
        self.level = level
        self.promptId = promptId
        self.mode = mode
        self.activity = activity
        self.route = route
        self.startedAt = startedAt
        self.endedAt = endedAt
        self.endedBy = endedBy
        self.words = words
        self.sentences = sentences
        self.spans = spans
        self.bridges = bridges
        self.turns = turns
        self.audioSeconds = audioSeconds
    }

    private enum CodingKeys: String, CodingKey {
        case v, id = "sessionId", language, nativeLanguage, level, promptId, mode, activity, route
        case startedAt, endedAt, endedBy, words, sentences, spans, bridges, turns, audioSeconds
    }

    /// The words of a range (clamped; empty when out of range).
    func words(in range: SpeakWordRange) -> [SpokenWord] {
        guard range.first < words.count else { return [] }
        return Array(words[range.first...min(range.last, words.count - 1)])
    }

    /// The text of a range as the recogniser wrote it, words joined by spaces.
    func text(in range: SpeakWordRange) -> String {
        words(in: range).map(\.text).joined(separator: " ")
    }

    /// The sentence containing a word index.
    func sentence(containing index: Int) -> SpeakWordRange? {
        sentences.first { $0.contains(index) }
    }

    /// Target-language words, finalised (the words G10 counts).
    var finalTargetWords: [SpokenWord] { words.filter { $0.lang == .target && $0.state == .final } }
}

// MARK: - The live assist (bridge and span detection)

/// The bridge request (`speak-assist`, mode `bridge`, §1.6).
nonisolated struct BridgeRequest: Codable, Hashable, Sendable {
    var v: Int = SpeakSession.contractVersion
    let sessionId: String
    var mode: String = "bridge"
    let language: String
    let nativeLanguage: String
    let level: CEFRLevel
    /// The native span, as said.
    let span: String
    /// At most `Tuning.speakBridgeBeforeWords` target-language words before it.
    let before: String
    /// At most 3 target-language words after it, or empty.
    let after: String
    /// The ≤ 20 lemma ids being learned (never the known set).
    let learningLemmaIds: [Int]
    let register: String?
    /// Ask the server whether a short span is a target-language loanword.
    let checkTarget: Bool
    /// Scoped journal clients may bridge a supported third language.
    var sourceLanguage: String? = nil
    var beforeInSentence: Int? = nil
    var generation: Int? = nil
    var revision: Int? = nil
    var range: SpeakWordRange? = nil
}

/// Lemma ids and bands the server attached (FE-5); ranks never reach the phone.
nonisolated struct SpeakLex: Codable, Hashable, Sendable {
    let lemmaIds: [Int]
    let bands: [Int]
}

/// One candidate fragment from the server (the plainest first).
nonisolated struct BridgeCandidate: Codable, Hashable, Sendable {
    let replaceBefore: Int
    let fragment: String
    let lex: SpeakLex?
}

nonisolated struct BridgeResponse: Codable, Hashable, Sendable {
    var v: Int = SpeakSession.contractVersion
    /// The span was an aside ("sorry", "wait"): show nothing.
    let aside: Bool
    /// The span is a target-language word (a loanword): show nothing, re-tag it.
    let isTargetWord: Bool
    let candidates: [BridgeCandidate]
}

/// What the bridge spot shows: the kept context words, the fragment (bold), and the
/// first word after the span. Built on the phone, never by the model (§1.6).
nonisolated struct BridgeDisplay: Hashable, Sendable {
    let kept: [String]
    let fragment: String
    let next: String?
}

/// The candidate the phone picked, with its known-word coverage (`BridgePicker`).
nonisolated struct BridgeSuggestion: Hashable, Sendable {
    let candidate: BridgeCandidate
    /// Order in the server's list.
    let order: Int
    /// Known-lemma coverage 0…1 (learning lemmas count half).
    let coverage: Double
    /// `candidate.replaceBefore` clamped to 0…2 and to the current sentence.
    let replaceBefore: Int
    let display: BridgeDisplay
}

/// One word of a span-detection request (LLM span detection, §5 `segment`).
nonisolated struct SpanDetectionWord: Codable, Hashable, Sendable {
    let i: Int
    let w: String
}

/// LLM span detection over a transcript or typed text (`speak-assist`, mode `segment`).
nonisolated struct SpanDetectionRequest: Codable, Hashable, Sendable {
    var v: Int = SpeakSession.contractVersion
    let sessionId: String
    var mode: String = "segment"
    let language: String
    let nativeLanguage: String
    let words: [SpanDetectionWord]
    var generation: Int? = nil
    var revision: Int? = nil
    var range: SpeakWordRange? = nil
    var sourceLanguages: [String]? = nil
}

/// A span the model marked, by word index, with an echo of the words it covers.
nonisolated struct DetectedSpan: Codable, Hashable, Sendable {
    let range: SpeakWordRange
    let lang: SpokenLanguageTag
    let said: String
    /// Talk about the language itself ("how do you say…"): kept inside the run.
    let meta: Bool
    let sourceLanguage: String?
    /// A name, filler, or quotation that should not generate a hint.
    let aside: Bool

    private enum CodingKeys: String, CodingKey { case range = "at", lang = "l", said, meta, sourceLanguage, aside }

    init(range: SpeakWordRange, lang: SpokenLanguageTag, said: String, meta: Bool = false,
         sourceLanguage: String? = nil, aside: Bool = false) {
        self.range = range
        self.lang = lang
        self.said = said
        self.meta = meta
        self.sourceLanguage = sourceLanguage
        self.aside = aside
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        range = try c.decode(SpeakWordRange.self, forKey: .range)
        lang = try c.decode(SpokenLanguageTag.self, forKey: .lang)
        said = try c.decode(String.self, forKey: .said)
        meta = try c.decodeIfPresent(Bool.self, forKey: .meta) ?? false
        sourceLanguage = try c.decodeIfPresent(String.self, forKey: .sourceLanguage)
        aside = try c.decodeIfPresent(Bool.self, forKey: .aside) ?? false
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(range, forKey: .range)
        try c.encode(lang, forKey: .lang)
        try c.encode(said, forKey: .said)
        try c.encode(meta, forKey: .meta)
        try c.encodeIfPresent(sourceLanguage, forKey: .sourceLanguage)
        if aside { try c.encode(aside, forKey: .aside) }
    }
}

nonisolated struct SpanDetectionResponse: Codable, Hashable, Sendable {
    var v: Int = SpeakSession.contractVersion
    let spans: [DetectedSpan]
    var sessionId: String? = nil
    var generation: Int? = nil
    var revision: Int? = nil
    var range: SpeakWordRange? = nil
}

// MARK: - The analysis (speak-analyze, §2.2)

/// The error taxonomy (§2.1), plus `spelling` for written mode (shown, never evidence).
nonisolated enum SpeakIssueType: String, Codable, Hashable, Sendable {
    case grammar
    case obligatoryContext = "obligatory_context"
    case wrongWord = "wrong_word"
    case register
    case unnatural
    case spelling
}

nonisolated enum SpeakSeverity: String, Codable, Hashable, Sendable {
    case blocksMeaning = "blocks_meaning"
    case noticeable
    case minor
}

/// One finding about the learner's target-language words.
nonisolated struct SpeakIssue: Codable, Hashable, Sendable {
    let type: SpeakIssueType
    let range: SpeakWordRange
    /// What was said, copied from the transcript (G1 checks the echo).
    let said: String
    /// The corrected or more natural version (runtime text, never authored content).
    let better: String
    let meaning: String?
    let explanation: String?
    let conceptId: String?
    /// The model's view: a listener would hear the difference (G5 needs it AND the phonetic key).
    let audible: Bool
    let severity: SpeakSeverity
    let confidence: Double

    private enum CodingKeys: String, CodingKey {
        case type, range = "at", said, better, meaning, explanation, conceptId, audible, severity, confidence
    }
}

/// How a switch into the learner's own language is used by the engine (pass 3,
/// "Language switches in speaking are flexible targets, not just words").
nonisolated enum SpeakSwitchKind: String, Codable, Hashable, Sendable {
    /// A missing word: a word target.
    case word
    /// A missing phrase, chunk or idiom: a phrase (or pack) target.
    case phrase
    /// A missing form or structure ("in the past tense"): a concept signal, never an error.
    case grammar
}

/// One switch into the learner's own language ("vocabulary gap" in the design's taxonomy).
nonisolated struct SpeakSwitch: Codable, Hashable, Sendable {
    let range: SpeakWordRange
    let said: String
    /// The target-language way to say it at the learner's level (runtime text).
    let target: String?
    let kind: SpeakSwitchKind
    /// For `grammar`: the concept that was needed.
    let conceptId: String?
    /// The learner asked ("how do I say…") rather than just switched.
    let asked: Bool
    let lex: SpeakLex?

    private enum CodingKeys: String, CodingKey { case range = "at", said, target, kind, conceptId, asked, lex }
}

nonisolated enum SpeakUseVerdict: String, Codable, Hashable, Sendable {
    case correct, incorrect
}

/// The model's word on one pattern match the phone sent (`matches[].m`).
nonisolated struct SpeakUse: Codable, Hashable, Sendable {
    let m: String
    let verdict: SpeakUseVerdict
}

nonisolated struct SpeakWentWell: Codable, Hashable, Sendable {
    let range: SpeakWordRange
    let conceptId: String?

    private enum CodingKeys: String, CodingKey { case range = "at", conceptId }
}

nonisolated struct SpeakStyleNote: Codable, Hashable, Sendable {
    let register: String?
    /// The address form as a language-neutral token ("informal", "formal", "mixed", "none").
    let address: String?
    let tenses: [String]
    let calques: Int
}

/// A pronunciation remark from a call's analysis. Display only: a transcript cannot
/// judge pronunciation (D8), so it never books evidence.
nonisolated struct SpeakPronunciationNote: Codable, Hashable, Sendable {
    let range: SpeakWordRange
    let note: String

    private enum CodingKeys: String, CodingKey { case range = "at", note }
}

/// The analysis result, as the server returns it (re-validated by `SpeakAnalysisParser`).
nonisolated struct SpeakAnalysis: Codable, Hashable, Sendable {
    var v: Int = SpeakSession.contractVersion
    let sessionId: String
    var issues: [SpeakIssue]
    var switches: [SpeakSwitch]
    var uses: [SpeakUse]
    var wentWell: [SpeakWentWell]
    /// FE-4 topic node ids (the server maps labels; only ids reach the phone).
    var topics: [Int]
    var style: SpeakStyleNote?
    var pronunciationNotes: [SpeakPronunciationNote]

    init(sessionId: String, issues: [SpeakIssue] = [], switches: [SpeakSwitch] = [], uses: [SpeakUse] = [],
         wentWell: [SpeakWentWell] = [], topics: [Int] = [], style: SpeakStyleNote? = nil,
         pronunciationNotes: [SpeakPronunciationNote] = []) {
        self.sessionId = sessionId
        self.issues = issues
        self.switches = switches
        self.uses = uses
        self.wentWell = wentWell
        self.topics = topics
        self.style = style
        self.pronunciationNotes = pronunciationNotes
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        v = try c.decodeIfPresent(Int.self, forKey: .v) ?? SpeakSession.contractVersion
        sessionId = try c.decode(String.self, forKey: .sessionId)
        issues = try c.decodeIfPresent([SpeakIssue].self, forKey: .issues) ?? []
        switches = try c.decodeIfPresent([SpeakSwitch].self, forKey: .switches) ?? []
        uses = try c.decodeIfPresent([SpeakUse].self, forKey: .uses) ?? []
        wentWell = try c.decodeIfPresent([SpeakWentWell].self, forKey: .wentWell) ?? []
        topics = try c.decodeIfPresent([Int].self, forKey: .topics) ?? []
        style = try c.decodeIfPresent(SpeakStyleNote.self, forKey: .style)
        pronunciationNotes = try c.decodeIfPresent([SpeakPronunciationNote].self, forKey: .pronunciationNotes) ?? []
    }
}

/// A `SceneJudge` pattern match the phone found and sends for confirmation (§2.5).
nonisolated struct SpeakMatch: Codable, Hashable, Sendable {
    let m: String
    let sentence: Int
    let conceptId: String
    let form: String
    let range: SpeakWordRange

    private enum CodingKeys: String, CodingKey { case m, sentence, conceptId, form, range = "at" }
}

/// The analysis request (built on the phone; the server stores nothing).
nonisolated struct SpeakAnalysisRequest: Codable, Hashable, Sendable {
    nonisolated struct Prompt: Codable, Hashable, Sendable {
        let id: String
        let register: String?
        let elicits: [String]
    }
    nonisolated struct Word: Codable, Hashable, Sendable {
        let i: Int
        let w: String
        let l: SpokenLanguageTag
        let c: Double?
        var sourceLanguage: String? = nil
    }
    nonisolated struct ConceptRef: Codable, Hashable, Sendable {
        let id: String
        let name: String
        let cat: String
    }

    var v: Int = SpeakSession.contractVersion
    let sessionId: String
    let mode: SpeakMode
    let language: String
    let nativeLanguage: String
    let level: CEFRLevel
    let prompt: Prompt?
    let words: [Word]
    let sentences: [SpeakWordRange]
    let concepts: [ConceptRef]
    let matches: [SpeakMatch]
    let turns: [SpeakTurn]
}

// MARK: - The recap

nonisolated enum SpeakRecapState: String, Codable, Hashable, Sendable {
    /// Local stats and the bridges already shown; the analysis is on its way.
    case shell
    case full
    /// The analysis failed twice: no errors, no evidence (pattern credits only).
    case analysisFailed
    /// Hard to hear (median confidence under the floor): nothing booked.
    case lowQuality
}

nonisolated enum SpeakRecapItemKind: String, Codable, Hashable, Sendable {
    case wentWell, error, `switch`, betterPhrasing, bridge
}

/// One recap line. Runtime text only; `fact` names a measured fact for slot 1
/// when nothing better went well ("targetSeconds", "targetWords").
nonisolated struct SpeakRecapItem: Codable, Hashable, Sendable {
    let kind: SpeakRecapItemKind
    let said: String?
    let better: String?
    let meaning: String?
    /// Named only for counted, teachable concepts (§2.7 rule 2).
    let conceptId: String?
    let range: SpeakWordRange?
    let fact: String?

    private enum CodingKeys: String, CodingKey { case kind, said, better, meaning, conceptId, range = "at", fact }
}

nonisolated struct SpeakRecapStats: Codable, Hashable, Sendable {
    let spokenSeconds: Double
    let targetSeconds: Double
    let targetWords: Int
    let switches: Int
}

/// A scenario's outcome: judged on whether the learner got it done.
nonisolated struct SpeakMissionOutcome: Codable, Hashable, Sendable {
    let scenarioId: String
    let goalId: String
    let accomplished: Bool
}

/// The card after a session or a call (§2.7). Never a score.
nonisolated struct SpeakRecap: Codable, Hashable, Sendable {
    var v: Int = SpeakSession.contractVersion
    let sessionId: String
    let state: SpeakRecapState
    let stats: SpeakRecapStats
    /// 2–4 items; slot 1 always went well.
    let items: [SpeakRecapItem]
    /// Everything else ("Everything from this session"), collapsed.
    let everything: [SpeakRecapItem]
    let mission: SpeakMissionOutcome?
}

// MARK: - Chunked transcription during the session (speak-transcribe)

/// The audio of one chunk the phone uploads while the learner speaks (multipart
/// fields; the file travels beside them). `start`/`end` are seconds from the session start.
nonisolated struct SpeakTranscribeChunkUpload: Hashable, Sendable {
    var v: Int = SpeakSession.contractVersion
    let sessionId: String
    let seq: Int
    let language: String
    /// "training" (the worker may keep the clip) or "none".
    let consent: String
    let start: Double
    let end: Double
}

/// The answer to a chunk upload: accepted (a re-send of the same bytes is a duplicate).
nonisolated struct SpeakTranscribeAccepted: Codable, Hashable, Sendable {
    var v: Int = SpeakSession.contractVersion
    let sessionId: String
    let seq: Int
    let status: String
    let duplicate: Bool
    let pollAfterSeconds: Double
}

/// A poll, or the final "done" (which names the last seq): JSON to `speak-transcribe`.
nonisolated struct SpeakTranscribeStatusRequest: Codable, Hashable, Sendable {
    nonisolated enum Op: String, Codable, Hashable, Sendable { case poll, done }
    var v: Int = SpeakSession.contractVersion
    let op: Op
    let sessionId: String
    /// The chunks whose results the phone still needs (at most `Tuning.speakTranscribeMaxSeqsPerPoll`).
    let seqs: [Int]
    /// `done` only.
    let lastSeq: Int?
}

/// One chunk's state on the server.
nonisolated enum SpeakTranscribeChunkStatus: String, Codable, Hashable, Sendable {
    case queued, running, done, failed
    /// Never received (only `done` can say a chunk is missing for good).
    case missing
}

/// One chunk's result. Times are CHUNK-relative (`SpeakChunkMerger` shifts them by
/// `start`); the words are tagged target (the worker ran the target model; LLM span
/// detection finds the native parts), final, with the heard text of any word an LLM
/// corrected (the learner is judged on what was heard).
nonisolated struct SpeakTranscribeChunkResult: Codable, Hashable, Sendable {
    let seq: Int
    let start: Double?
    let end: Double?
    let status: SpeakTranscribeChunkStatus
    let durationSeconds: Double?
    let model: String?
    let words: [SpokenWord]?
    let sentences: [SpeakWordRange]?
}

/// What a poll or "done" answers.
nonisolated struct SpeakTranscribeStatus: Codable, Hashable, Sendable {
    var v: Int = SpeakSession.contractVersion
    let sessionId: String
    /// The phone said "done".
    let done: Bool
    let lastSeq: Int?
    /// After done: the seqs up to `lastSeq` the server never received (re-send them).
    let missing: [Int]
    let pollAfterSeconds: Double
    let chunks: [SpeakTranscribeChunkResult]
}
