//
//  CodeSwitchSegmenter.swift
//  Okiri
//
//  SE-1: finding where the learner switched into their own language, over a
//  TRANSCRIPT (docs/speaking-engine-design.md §1.5; pass 3 notes, 8 December
//  2026: "code-switch detection for any language … does not need a vendor with
//  per-word language tags. A multilingual recogniser writes English words as
//  English, and a language-ID / LLM pass over the transcript marks the spans").
//
//  ONE path (owner, 8 December 2026): whatever recogniser wrote the transcript,
//  the LLM span detector reads it and finds the native-language parts and the
//  gaps. It is always asked; the rest is what it outranks, or the fallback when
//  it cannot answer (offline, a failure):
//   1. LLM span detection (`CodeSwitchSpanDetector`, an interface; the
//      `speak-assist` `segment` mode implements it server-side). Its spans are
//      validated by echo (`SpanDetectionParser`) before they are believed. During
//      a live or chunked session it runs as the transcript grows, sentence by
//      complete sentence (`SpanDetectionParser.incrementalRequests`).
//   2. The recogniser's own per-word tags, when it tags languages (the liveTagged
//      tier, `Options.tagsAreEvidence`): a hint that makes live bridges faster,
//      never a replacement for (1).
//   3. Language ID over the transcript's words (`TranscriptLanguageID`):
//      character n-gram models and word lists for the target and the native
//      language, built from frequency data the caller supplies. Nothing here
//      names a language or holds a word: it works for French with English,
//      Swahili with English, Lingala with French, or the synthetic "xx".
//
//  Then the design's rules: fillers and names never form a run, a one-word island
//  between two longer runs is `unsure`, a short native run may be a loanword
//  (`checkTarget`), and a run is "ended" when the other language follows it or a
//  silence does. Pure and harness-tested.
//

import Foundation

// MARK: - Language ID over transcript words

/// Text normalisation shared by the language-ID models and the word lists:
/// lower case, letters only (diacritics kept: they are evidence), apostrophes and
/// hyphens split.
nonisolated enum LanguageIDText {
    /// The comparable form of one word ("Ça," → "ça"); empty when it has no letters.
    static func form(_ word: String) -> String {
        String(String.UnicodeScalarView(word.lowercased().unicodeScalars.filter { CharacterSet.letters.contains($0) }))
    }

    /// Every comparable form in a text, in order.
    static func forms(in text: String) -> [String] {
        text.split(whereSeparator: { $0.isWhitespace || $0 == "'" || $0 == "\u{2019}" || $0 == "-" })
            .map { form(String($0)) }
            .filter { !$0.isEmpty }
    }
}

/// A character n-gram model of one language's words, from a word-frequency list.
nonisolated struct CharNgramModel: Hashable, Sendable {
    let order: Int
    private(set) var counts: [String: Double] = [:]
    private(set) var contexts: [String: Double] = [:]
    private(set) var alphabet: Set<Character> = []
    /// The word list's forms (`LanguageIDText.form`), for the in-list bonus.
    private(set) var forms: Set<String> = []

    /// Builds the model. Each word weighs 1 + ln(count), so a frequency list does not
    /// let a handful of function words drown the spelling patterns.
    init(words: [(String, Int)], order: Int = Tuning.speakLidNgramOrder) {
        self.order = max(2, order)
        for (raw, count) in words {
            let word = LanguageIDText.form(raw)
            guard !word.isEmpty else { continue }
            forms.insert(word)
            let weight = 1 + log(Double(max(1, count)))
            for ch in word { alphabet.insert(ch) }
            for (context, next) in Self.grams(word, order: self.order) {
                counts[context + String(next), default: 0] += weight
                contexts[context, default: 0] += weight
            }
        }
    }

    /// (context, next character) pairs of a padded word: "^^ab$" for order 3.
    static func grams(_ word: String, order: Int) -> [(String, Character)] {
        let padded = Array(String(repeating: "^", count: order - 1) + word + "$")
        guard padded.count >= order else { return [] }
        return (0...(padded.count - order)).map { start in
            (String(padded[start..<(start + order - 1)]), padded[start + order - 1])
        }
    }

    /// Mean log-probability per predicted character (higher = more like this language).
    func meanLogProbability(_ word: String, k: Double = Tuning.speakLidSmoothingK) -> Double {
        let grams = Self.grams(word, order: order)
        guard !grams.isEmpty else { return 0 }
        let v = Double(alphabet.count + 1)
        let total = grams.reduce(0.0) { sum, gram in
            let joint = counts[gram.0 + String(gram.1)] ?? 0
            let context = contexts[gram.0] ?? 0
            return sum + log((joint + k) / (context + k * v))
        }
        return total / Double(grams.count)
    }

    func contains(_ form: String) -> Bool { forms.contains(form) }
}

/// Language ID between the session's target and native languages, word by word.
nonisolated struct TranscriptLanguageID: Hashable, Sendable {
    let target: CharNgramModel
    let native: CharNgramModel

    init(target: CharNgramModel, native: CharNgramModel) {
        self.target = target
        self.native = native
    }

    /// From two word-frequency lists (the target's from the server lexicon or the
    /// speech worker's lexicons; the native one from the same kind of data).
    init(targetWords: [(String, Int)], nativeWords: [(String, Int)]) {
        self.init(target: CharNgramModel(words: targetWords), native: CharNgramModel(words: nativeWords))
    }

    /// Native minus target score for one word; nil when the word has no letters (a
    /// number, a symbol): it carries no language evidence.
    func margin(_ word: String) -> Double? {
        let form = LanguageIDText.form(word)
        guard !form.isEmpty else { return nil }
        let inTarget = target.contains(form)
        let inNative = native.contains(form)
        let bonus = Tuning.speakLidInListBonus
        if form.count < max(1, Tuning.speakLidMinLetters) {
            // Too short for n-grams: only the lists can tell.
            switch (inTarget, inNative) {
            case (true, false): return -bonus
            case (false, true): return bonus
            default: return 0
            }
        }
        let nativeScore = native.meanLogProbability(form) + (inNative ? bonus : 0)
        let targetScore = target.meanLogProbability(form) + (inTarget ? bonus : 0)
        return nativeScore - targetScore
    }

    /// The word's language by margin: decided only beyond `Tuning.speakLidMinMargin`.
    func label(_ word: String) -> SpokenLanguageTag? {
        guard let m = margin(word) else { return nil }
        if m >= Tuning.speakLidMinMargin { return .native }
        if m <= -Tuning.speakLidMinMargin { return .target }
        return .unsure
    }

    /// True when the target word list has this form (a loanword the target language uses).
    func isTargetForm(_ word: String) -> Bool { target.contains(LanguageIDText.form(word)) }
}

/// A close-time fallback for the one pair with bilingual examples shipped in the
/// app. Exact forms from this curriculum have limited lexical coverage.
nonisolated struct JournalLanguageID: Sendable {
    static let bundled = FoundationContentLoader.file.map(Self.init(content:))

    private let englishForms: Set<String>

    init(content: FoundationContentFile) {
        let items = content.skills.flatMap(\.items).filter { $0.isTestable && $0.verifiedBlank != nil && !$0.exEn.isEmpty }
        let french = Set(items.flatMap { Self.tokens(in: $0.ex).map(LanguageIDText.form) })
        var occurrences: [String: Int] = [:]
        for sentence in Set(items.map(\.exEn)) {
            for form in Set(Self.tokens(in: sentence).compactMap(Self.lowercaseForm)) {
                occurrences[form, default: 0] += 1
            }
        }
        englishForms = Set(occurrences.filter { $0.value >= 2 }.map(\.key)).subtracting(french)
    }

    static func supports(target: String, native: String) -> Bool {
        let pair = LanguagePair.englishToFrench
        return SpeakRouting.normalised(target) == pair.target.code && SpeakRouting.normalised(native) == pair.native.code
    }

    /// Require corroborating adjacent English forms in the same settled sentence.
    func nativeIndices(words: [SpokenWord], sentences: [SpeakWordRange], answered: [SpeakWordRange]) -> Set<Int> {
        let quoted = CodeSwitchSegmenter.quotedIndices(words)
        let covered = Set(answered.flatMap(\.indices))
        let hits = Set(words.indices.filter { index in
            let word = words[index]
            guard word.state == .final, word.sourceLanguage == nil, !covered.contains(index), !quoted.contains(index),
                  word.confidence.map({ $0 >= Tuning.speakMinWordConfidence }) ?? true,
                  let form = Self.lowercaseForm(word.text) else { return false }
            return englishForms.contains(form)
        })
        var native: Set<Int> = []
        for sentence in sentences where sentence.first >= 0 && sentence.last < words.count {
            for index in sentence.first..<sentence.last where hits.contains(index) && hits.contains(index + 1) {
                if let last = words[index].text.last, ".!?…".contains(last) { continue }
                native.insert(words[index].index)
                native.insert(words[index + 1].index)
            }
        }
        return native
    }

    private static func tokens(in sentence: String) -> [String] {
        sentence.split { !$0.isLetter && $0 != "'" && $0 != "’" && $0 != "-" }.map(String.init)
    }

    private static func lowercaseForm(_ token: String) -> String? {
        guard token.first(where: \.isLetter)?.isLowercase == true else { return nil }
        let form = LanguageIDText.form(token)
        return form.count >= Tuning.speakLidMinLetters ? form : nil
    }
}

// MARK: - LLM span detection (an interface)

/// Marks the learner's own-language spans in a transcript or typed text with a
/// language model (`speak-assist`, mode `segment`). Any failure is nil: the
/// segmenter then works from the other evidence.
nonisolated protocol CodeSwitchSpanDetector: Sendable {
    func detectSpans(_ request: SpanDetectionRequest) async -> SpanDetectionResponse?
}

/// No model: nothing detected (offline, tests, a language without the endpoint).
nonisolated struct NoSpanDetector: CodeSwitchSpanDetector {
    init() {}
    func detectSpans(_ request: SpanDetectionRequest) async -> SpanDetectionResponse? { nil }
}

/// Validates a response against its submitted transcript and language capability.
nonisolated enum SpanDetectionParser {
    static func valid(_ response: SpanDetectionResponse, words: [SpokenWord], request: SpanDetectionRequest? = nil,
                      sourceLanguages: Set<String> = [], allowUncertain: Bool = false) -> [DetectedSpan] {
        guard response.v == SpeakSession.contractVersion else { return [] }
        if let request, !matches(response, request: request) { return [] }
        let supported = request.map { Set($0.sourceLanguages ?? []) } ?? sourceLanguages
        let permitsUncertain = request.map { $0.range != nil } ?? allowUncertain
        var taken: [SpeakWordRange] = []
        var kept: [DetectedSpan] = []
        for span in response.spans.sorted(by: { ($0.range.first, $0.range.last) < ($1.range.first, $1.range.last) }) {
            guard span.range.first >= 0, span.range.last < words.count,
                  !taken.contains(where: { $0.overlaps(span.range) }) else { continue }
            if let source = span.sourceLanguage {
                guard permitsUncertain, span.lang == .unsure, !span.aside, supported.contains(source) else { continue }
            } else if span.lang == .unsure {
                guard permitsUncertain, !span.meta else { continue }
            }
            if span.aside && span.lang != .unsure { continue }
            let covered = words[span.range.first...span.range.last]
            guard covered.allSatisfy({ $0.state == .final }),
                  covered.map(\.index).elementsEqual(span.range.indices),
                  covered.map(\.text).joined(separator: " ").utf8.elementsEqual(span.said.utf8) else { continue }
            if let request {
                guard let low = request.words.first?.i, let high = request.words.last?.i,
                      low >= 0, span.range.first >= low, span.range.last <= high,
                      request.words.indices.contains(span.range.last - low) else { continue }
                let submitted = request.words[(span.range.first - low)...(span.range.last - low)]
                guard zip(covered, submitted).allSatisfy({ current, sent in
                    current.index == sent.i && current.text.utf8.elementsEqual(sent.w.utf8)
                }) else { continue }
            }
            taken.append(span.range)
            kept.append(span)
        }
        return kept
    }

    static func matches(_ response: SpanDetectionResponse, request: SpanDetectionRequest) -> Bool {
        guard response.v == request.v else { return false }
        if request.range == nil {
            return response.sessionId == nil && response.generation == nil && response.revision == nil && response.range == nil
        }
        return response.sessionId == request.sessionId && response.generation == request.generation
            && response.revision == request.revision && response.range == request.range
    }

    /// The requests for the complete sentences not sent yet, as the transcript grows
    /// (live or chunk by chunk): sentences from word `sentThrough` on whose words are
    /// all settled (no volatile word), except the last one while the session goes on
    /// (it may still grow). Returns the requests and the new `sentThrough`.
    static func incrementalRequests(sessionId: String, language: String, nativeLanguage: String, words: [SpokenWord],
                                    sentences: [SpeakWordRange], sentThrough: Int,
                                    sessionEnded: Bool, settledSentencesOnly: Bool = false)
        -> (requests: [SpanDetectionRequest], sentThrough: Int) {
        guard (0..<words.count).contains(sentThrough) else { return ([], sentThrough) }
        let open = sentences.filter { $0.first >= sentThrough && $0.last < words.count }.sorted { $0.first < $1.first }
        var ready: [SpeakWordRange] = []
        var next = sentThrough
        for (k, sentence) in open.enumerated() {
            if !settledSentencesOnly && !sessionEnded && k == open.count - 1 && sentence.last == words.count - 1 { break }
            let covered = words[sentence.first...sentence.last]
            guard sentence.first == next, covered.allSatisfy({ $0.state == .final }),
                  covered.map(\.index).elementsEqual(sentence.indices) else { break }
            ready.append(sentence)
            next = sentence.last + 1
        }
        guard let last = ready.last else { return ([], sentThrough) }
        let slice = Array(words[sentThrough...last.last])
        let requests = Self.requests(sessionId: sessionId, language: language, nativeLanguage: nativeLanguage,
                                     words: slice, sentences: ready)
        return (requests, last.last + 1)
    }

    /// The request for a run of words (at most `Tuning.speakSpanDetectionMaxWords`, cut
    /// at a sentence end where one falls inside the limit). `words` may be a later part
    /// of the transcript: sentences are word indices, positions are offset by the first word's.
    static func requests(sessionId: String, language: String, nativeLanguage: String, words: [SpokenWord],
                         sentences: [SpeakWordRange]) -> [SpanDetectionRequest] {
        let limit = max(1, Tuning.speakSpanDetectionMaxWords)
        let base = words.first?.index ?? 0
        var out: [SpanDetectionRequest] = []
        var start = 0
        while start < words.count {
            var end = min(words.count, start + limit)
            if end < words.count,
               let cut = sentences.map({ $0.last + 1 - base }).filter({ $0 > start && $0 < end }).max() {
                end = cut
            }
            out.append(SpanDetectionRequest(sessionId: sessionId, language: language, nativeLanguage: nativeLanguage,
                                            words: words[start..<end].map { SpanDetectionWord(i: $0.index, w: $0.text) }))
            start = end
        }
        return out
    }
}

/// The journal keeps one instance for its pinned personal scope. A response can
/// only consume its original batch while the submitted settled words still match.
nonisolated struct IncrementalSpanDetection: Sendable {
    private nonisolated struct Batch: Sendable {
        let request: SpanDetectionRequest
        let words: [SpokenWord]
        var spans: [DetectedSpan]?
        var answered = false

        func matches(_ current: [SpokenWord]) -> Bool {
            guard let range = request.range, range.last < current.count else { return false }
            return current[range.first...range.last].elementsEqual(words) { first, second in
                first == second && first.text.utf8.elementsEqual(second.text.utf8)
            }
        }
    }

    private let sessionId: String
    private let language: String
    private let nativeLanguage: String
    private let generation: Int
    private let sourceLanguages: [String]
    private var active = true
    private var revision = -1
    private var batches: [Batch] = []

    var known: [DetectedSpan] { batches.flatMap { $0.spans ?? [] } }
    var sentThrough: Int { batches.last?.request.range.map { $0.last + 1 } ?? 0 }
    var answeredRanges: [SpeakWordRange] { batches.filter(\.answered).compactMap(\.request.range) }

    init(sessionId: String, language: String, nativeLanguage: String, generation: Int,
         sourceLanguages: Set<String> = []) {
        self.sessionId = sessionId
        self.language = SpeakRouting.normalised(language)
        self.nativeLanguage = SpeakRouting.normalised(nativeLanguage)
        self.generation = generation
        self.sourceLanguages = Set(sourceLanguages.map(SpeakRouting.normalised))
            .subtracting([self.language, self.nativeLanguage]).filter(Self.isLanguageCode).sorted()
    }

    /// When the adapter explicitly revisions settled words, pass the first affected
    /// word even if the new revision carries identical text. Interim changes do
    /// not affect earlier, unchanged batches.
    mutating func requests(words: [SpokenWord], sentences: [SpeakWordRange], revision: Int,
                           sessionEnded: Bool, revisedFrom: Int? = nil) -> [SpanDetectionRequest] {
        guard active, revision >= 0, revision >= self.revision else { return [] }
        let changedFrom = revision > self.revision ? revisedFrom : nil
        self.revision = revision
        removeSuperseded(words: words, revisedFrom: changedFrom)
        let pending = SpanDetectionParser.incrementalRequests(sessionId: sessionId, language: language,
                                                              nativeLanguage: nativeLanguage, words: words,
                                                              sentences: sentences, sentThrough: sentThrough,
                                                              sessionEnded: sessionEnded, settledSentencesOnly: true)
        return pending.requests.compactMap { original in
            guard let first = original.words.first?.i, let last = original.words.last?.i else { return nil }
            let range = SpeakWordRange(first, last)
            var request = original
            request.generation = generation
            request.revision = revision
            request.range = range
            request.sourceLanguages = sourceLanguages
            batches.append(Batch(request: request, words: Array(words[range.first...range.last])))
            return request
        }
    }

    @discardableResult
    mutating func accept(_ response: SpanDetectionResponse?, for request: SpanDetectionRequest,
                         words: [SpokenWord]) -> Bool {
        guard active, let index = batches.firstIndex(where: { $0.request == request && $0.spans == nil }),
              batches[index].matches(words), let response, SpanDetectionParser.matches(response, request: request) else { return false }
        let spans = SpanDetectionParser.valid(response, words: words, request: request)
        batches[index].spans = spans
        batches[index].answered = spans.count == response.spans.count
        return true
    }

    mutating func invalidate() {
        active = false
        batches.removeAll()
    }

    private mutating func removeSuperseded(words: [SpokenWord], revisedFrom: Int?) {
        if let first = batches.firstIndex(where: { batch in
            !batch.matches(words) || revisedFrom.map { (batch.request.range?.last ?? -1) >= $0 } == true
        }) {
            batches.removeSubrange(first...)
        }
    }

    private static func isLanguageCode(_ code: String) -> Bool {
        (2...3).contains(code.utf8.count) && code.utf8.allSatisfy { (97...122).contains($0) }
    }
}

// MARK: - The segmenter

nonisolated enum CodeSwitchSegmenter {
    /// What the caller knows about the transcript.
    nonisolated struct Options: Hashable, Sendable {
        /// The recogniser tagged languages per word (a code-switching recogniser). False
        /// for a monolingual pass, whose tags only say which model ran.
        var tagsAreEvidence: Bool
        /// Fillers in either language (per-language DATA, never written here): they never form a run.
        var fillers: Set<String> = []
        /// Names (the prompt's slot fillers, the learner's own names): they belong to the run around them.
        var names: Set<String> = []
        /// Third languages the pinned route supports for this session.
        var sourceLanguages: Set<String> = []
        /// The session is over: the last run is ended too.
        var sessionEnded: Bool = false
        /// The transcript's clock now (seconds from the start), for the silence rule; nil = unknown.
        var clock: Double? = nil

        init(tagsAreEvidence: Bool, fillers: Set<String> = [], names: Set<String> = [],
             sessionEnded: Bool = false, clock: Double? = nil, sourceLanguages: Set<String> = []) {
            self.tagsAreEvidence = tagsAreEvidence
            self.fillers = Set(fillers.map(LanguageIDText.form))
            self.names = Set(names.map(LanguageIDText.form))
            self.sessionEnded = sessionEnded
            self.clock = clock
            self.sourceLanguages = Set(sourceLanguages.map(SpeakRouting.normalised))
        }
    }

    /// Where a word's label came from (an LLM span outranks a tag, a tag outranks language ID).
    nonisolated enum Source: Int, Hashable, Sendable, Comparable {
        case none = 0, languageID, recogniser, detected
        static func < (a: Source, b: Source) -> Bool { a.rawValue < b.rawValue }
    }

    /// One word's decided label, or nil for a word that takes its run's label (filler, name, no letters).
    nonisolated struct WordLabel: Hashable, Sendable {
        let language: Language?
        let source: Source
    }

    nonisolated struct Language: Hashable, Sendable {
        let tag: SpokenLanguageTag
        var code: String? = nil

        static let unsure = Language(tag: .unsure)
        static let target = Language(tag: .target)
    }

    private static func inheritsLabel(_ word: SpokenWord, options: Options) -> Bool {
        let form = LanguageIDText.form(word.text)
        return form.isEmpty || options.fillers.contains(form) || options.names.contains(form)
    }

    /// Preserve explicit quotations as transcript text without proposing a bridge
    /// for the quotation. Apostrophes within a word (for example l'école) are lexical.
    fileprivate static func quotedIndices(_ words: [SpokenWord]) -> Set<Int> {
        let delimiters: [Character: Character] = ["«": "»", "“": "”", "‘": "’", "\"": "\"", "'": "'"]
        let trailingPunctuation = CharacterSet(charactersIn: ".,!?;:…)]}")
        var closing: Character?
        var quoted: Set<Int> = []
        for (i, word) in words.enumerated() {
            guard let first = word.text.first else { continue }
            if closing == nil, let end = delimiters[first] {
                closing = end
                if word.text.count == 1 {
                    quoted.insert(i)
                    continue
                }
            }
            if let end = closing {
                quoted.insert(i)
                if word.text.trimmingCharacters(in: trailingPunctuation).last == end { closing = nil }
            }
        }
        return quoted
    }

    /// Each word's language before the run rules.
    static func labels(words: [SpokenWord], options: Options, languageID: TranscriptLanguageID?,
                       detected: [DetectedSpan] = [], localNativeIndices: Set<Int> = []) -> [WordLabel] {
        let quoted = quotedIndices(words)
        var out = words.map { word -> WordLabel in
            if inheritsLabel(word, options: options) {
                return WordLabel(language: nil, source: .none)
            }
            if let code = word.sourceLanguage, options.tagsAreEvidence {
                let support = word.lang == .unsure && options.sourceLanguages.contains(code)
                return WordLabel(language: support ? Language(tag: .unsure, code: code) : .unsure, source: .recogniser)
            }
            if options.tagsAreEvidence, word.lang != .unsure {
                return WordLabel(language: Language(tag: word.lang), source: .recogniser)
            }
            if localNativeIndices.contains(word.index) {
                return WordLabel(language: Language(tag: .native), source: .languageID)
            }
            if let lid = languageID?.label(word.text), lid != .unsure {
                return WordLabel(language: Language(tag: lid), source: .languageID)
            }
            // Nothing decided it: keep what the recogniser wrote (a monolingual pass's tag
            // is a weak prior; a code-switching recogniser's `unsure` stays unsure).
            return WordLabel(language: Language(tag: word.lang), source: .none)
        }
        for span in detected where span.range.first >= 0 && span.range.last < words.count {
            let code = span.sourceLanguage.flatMap { options.sourceLanguages.contains($0) ? $0 : nil }
            for i in span.range.indices where out[i].language != nil || span.meta || span.aside {
                out[i] = WordLabel(language: Language(tag: span.lang, code: code), source: .detected)
            }
        }
        for i in quoted { out[i] = WordLabel(language: .unsure, source: .detected) }
        return out
    }

    /// The runs of a transcript (§1.5).
    static func segment(words: [SpokenWord], options: Options, languageID: TranscriptLanguageID? = nil,
                        detected: [DetectedSpan] = [], localNativeIndices: Set<Int> = []) -> [CodeSwitchSpan] {
        guard !words.isEmpty else { return [] }
        let decided = labels(words: words, options: options, languageID: languageID, detected: detected,
                             localNativeIndices: localNativeIndices)

        // Rule 5 and 2: fillers, names and symbols take the label of the run around them.
        var tags: [Language] = Array(repeating: .unsure, count: words.count)
        var last: Language? = nil
        for i in words.indices {
            if let language = decided[i].language { last = language; tags[i] = language } else if let last { tags[i] = last }
        }
        if let first = decided.firstIndex(where: { $0.language != nil }) {
            for i in 0..<first { tags[i] = decided[first].language ?? .unsure }
        }

        var runs = runs(of: tags)

        // Rule 1: a one-word island between two longer runs of the other language is unsure,
        // unless the detector verified it.
        let minNeighbour = max(1, Tuning.speakIslandNeighbourMinWords)
        for r in runs.indices where runs[r].range.count == 1 && r > 0 && r < runs.count - 1 {
            let (before, island, after) = (runs[r - 1], runs[r], runs[r + 1])
            guard island.language != .unsure, before.language == after.language, before.language != island.language,
                  before.language != .unsure, before.range.count >= minNeighbour, after.range.count >= minNeighbour,
                  decided[island.range.first].source < .detected else { continue }
            runs[r].language = .unsure
        }

        // Rule 3: a short native or unsure run made of target-list forms is a loanword: target.
        for r in runs.indices where runs[r].language != .target && runs[r].range.count <= Tuning.speakLoanwordMaxWords {
            let forms = runs[r].range.indices.map { words[$0].text }
            if let lid = languageID, runs[r].range.indices.allSatisfy({ decided[$0].source < .detected }),
               forms.allSatisfy({ lid.isTargetForm($0) }) {
                runs[r].language = .target
            }
        }
        runs = merged(runs)

        return runs.enumerated().map { index, run in
            let isLast = index == runs.count - 1
            let startTime = words[run.range.first].start
            let endTime = words[run.range.last].end
            var ended = !isLast || options.sessionEnded
            if !ended, let clock = options.clock, clock - endTime >= Tuning.speakSpanEndSilenceMs / 1000 { ended = true }
            let checkTarget = run.language.tag != .target && run.range.count <= Tuning.speakLoanwordMaxWords
            return CodeSwitchSpan(lang: run.language.tag, range: run.range, start: startTime, end: endTime,
                                  ended: ended, checkTarget: checkTarget, sourceLanguage: run.language.code)
        }
    }

    /// Ended, finalized native or supported third-language fragments for bridges.
    static func hintCandidates(words: [SpokenWord], options: Options, languageID: TranscriptLanguageID? = nil,
                               detected: [DetectedSpan] = []) -> [CodeSwitchSpan] {
        let settled = Array(words.prefix { $0.state == .final })
        let spans = segment(words: settled, options: options, languageID: languageID, detected: detected)
        return spans.filter { $0.ended && ($0.lang == .native || $0.sourceLanguage != nil) }.flatMap { span in
            var ranges: [SpeakWordRange] = []
            for index in span.range.indices where !inheritsLabel(settled[index], options: options) {
                if let last = ranges.last, last.last + 1 == index {
                    ranges[ranges.count - 1] = SpeakWordRange(last.first, index)
                } else {
                    ranges.append(SpeakWordRange(index, index))
                }
            }
            return ranges.map { range in
                CodeSwitchSpan(lang: span.lang, range: range, start: settled[range.first].start, end: settled[range.last].end,
                               ended: true, checkTarget: range.count <= Tuning.speakLoanwordMaxWords,
                               sourceLanguage: span.sourceLanguage)
            }
        }
    }

    /// The words with their language set from the runs (what the analysis and guards read).
    static func retagged(_ words: [SpokenWord], spans: [CodeSwitchSpan]) -> [SpokenWord] {
        var out = words
        for span in spans {
            for i in span.range.indices where out.indices.contains(i) {
                out[i].lang = span.lang
                out[i].sourceLanguage = span.sourceLanguage
            }
        }
        return out
    }

    /// The one path: the LLM span detector reads the whole transcript (in every tier;
    /// spans already found during the session can be passed in `known` and their words
    /// are not sent again), its spans count after `SpanDetectionParser` validates them,
    /// and the recogniser's tags and language ID fill in only what it left undecided.
    static func segment(session: SpeakSession, options: Options, languageID: TranscriptLanguageID?,
                        detector: any CodeSwitchSpanDetector, known: [DetectedSpan] = [],
                        sentThrough: Int = 0) async -> (spans: [CodeSwitchSpan], words: [SpokenWord]) {
        var detected = SpanDetectionParser.valid(SpanDetectionResponse(spans: known), words: session.words,
                                                 sourceLanguages: options.sourceLanguages, allowUncertain: true)
        let from = min(max(0, sentThrough), session.words.count)
        if from < session.words.count {
            let rest = Array(session.words[from...].prefix { $0.state == .final })
            let sentences = session.sentences.filter { $0.first >= from }
            for request in SpanDetectionParser.requests(sessionId: session.id, language: session.language,
                                                        nativeLanguage: session.nativeLanguage,
                                                        words: rest, sentences: sentences) {
                if let response = await detector.detectSpans(request) {
                    detected += SpanDetectionParser.valid(response, words: session.words, request: request)
                }
            }
        }
        let spans = segment(words: session.words, options: options, languageID: languageID, detected: detected)
        return (spans, retagged(session.words, spans: spans))
    }

    // MARK: Runs

    nonisolated struct Run: Hashable, Sendable {
        var language: Language
        var range: SpeakWordRange
    }

    static func runs(of tags: [Language]) -> [Run] {
        var out: [Run] = []
        for (i, tag) in tags.enumerated() {
            if let lastRun = out.last, lastRun.language == tag {
                out[out.count - 1].range = SpeakWordRange(lastRun.range.first, i)
            } else {
                out.append(Run(language: tag, range: SpeakWordRange(i, i)))
            }
        }
        return out
    }

    static func merged(_ runs: [Run]) -> [Run] {
        var out: [Run] = []
        for run in runs {
            if let lastRun = out.last, lastRun.language == run.language {
                out[out.count - 1].range = SpeakWordRange(lastRun.range.first, run.range.last)
            } else {
                out.append(run)
            }
        }
        return out
    }
}
