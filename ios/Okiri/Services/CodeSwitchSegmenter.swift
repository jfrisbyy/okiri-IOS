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

/// Believes a model's spans only when they are well-formed: in range, not
/// overlapping, a language of target or native, and `said` echoing the words at
/// those indices (a span that does not echo is a hallucination and is dropped).
nonisolated enum SpanDetectionParser {
    static func valid(_ response: SpanDetectionResponse, words: [SpokenWord]) -> [DetectedSpan] {
        var taken: [SpeakWordRange] = []
        var kept: [DetectedSpan] = []
        for span in response.spans.sorted(by: { $0.range.first < $1.range.first }) {
            guard span.lang != .unsure, span.range.last < words.count,
                  !taken.contains(where: { $0.overlaps(span.range) }) else { continue }
            let said = words[span.range.first...span.range.last].map(\.text).joined(separator: " ")
            guard LanguageIDText.forms(in: said) == LanguageIDText.forms(in: span.said) else { continue }
            taken.append(span.range)
            kept.append(span)
        }
        return kept
    }

    /// The requests for the complete sentences not sent yet, as the transcript grows
    /// (live or chunk by chunk): sentences from word `sentThrough` on whose words are
    /// all settled (no volatile word), except the last one while the session goes on
    /// (it may still grow). Returns the requests and the new `sentThrough`.
    static func incrementalRequests(sessionId: String, language: String, nativeLanguage: String, words: [SpokenWord],
                                    sentences: [SpeakWordRange], sentThrough: Int,
                                    sessionEnded: Bool) -> (requests: [SpanDetectionRequest], sentThrough: Int) {
        let open = sentences.filter { $0.first >= sentThrough && $0.last < words.count }.sorted { $0.first < $1.first }
        var ready: [SpeakWordRange] = []
        for (k, sentence) in open.enumerated() {
            if !sessionEnded && k == open.count - 1 && sentence.last == words.count - 1 { break }
            if words[sentence.first...sentence.last].contains(where: { $0.state == .volatile }) { break }
            ready.append(sentence)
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
        /// The session is over: the last run is ended too.
        var sessionEnded: Bool = false
        /// The transcript's clock now (seconds from the start), for the silence rule; nil = unknown.
        var clock: Double? = nil

        init(tagsAreEvidence: Bool, fillers: Set<String> = [], names: Set<String> = [],
             sessionEnded: Bool = false, clock: Double? = nil) {
            self.tagsAreEvidence = tagsAreEvidence
            self.fillers = Set(fillers.map(LanguageIDText.form))
            self.names = Set(names.map(LanguageIDText.form))
            self.sessionEnded = sessionEnded
            self.clock = clock
        }
    }

    /// Where a word's label came from (an LLM span outranks a tag, a tag outranks language ID).
    nonisolated enum Source: Int, Hashable, Sendable, Comparable {
        case none = 0, languageID, recogniser, detected
        static func < (a: Source, b: Source) -> Bool { a.rawValue < b.rawValue }
    }

    /// One word's decided label, or nil for a word that takes its run's label (filler, name, no letters).
    nonisolated struct WordLabel: Hashable, Sendable {
        let lang: SpokenLanguageTag?
        let source: Source
    }

    /// Each word's language before the run rules.
    static func labels(words: [SpokenWord], options: Options, languageID: TranscriptLanguageID?,
                       detected: [DetectedSpan] = []) -> [WordLabel] {
        var out = words.map { word -> WordLabel in
            let form = LanguageIDText.form(word.text)
            if form.isEmpty || options.fillers.contains(form) || options.names.contains(form) {
                return WordLabel(lang: nil, source: .none)
            }
            if options.tagsAreEvidence, word.lang != .unsure {
                return WordLabel(lang: word.lang, source: .recogniser)
            }
            if let lid = languageID?.label(word.text), lid != .unsure {
                return WordLabel(lang: lid, source: .languageID)
            }
            // Nothing decided it: keep what the recogniser wrote (a monolingual pass's tag
            // is a weak prior; a code-switching recogniser's `unsure` stays unsure).
            return WordLabel(lang: word.lang, source: .none)
        }
        for span in detected where span.range.last < words.count {
            for i in span.range.indices where out[i].lang != nil || span.meta {
                out[i] = WordLabel(lang: span.lang, source: .detected)
            }
        }
        return out
    }

    /// The runs of a transcript (§1.5).
    static func segment(words: [SpokenWord], options: Options, languageID: TranscriptLanguageID? = nil,
                        detected: [DetectedSpan] = []) -> [CodeSwitchSpan] {
        guard !words.isEmpty else { return [] }
        let decided = labels(words: words, options: options, languageID: languageID, detected: detected)

        // Rule 5 and 2: fillers, names and symbols take the label of the run around them.
        var tags: [SpokenLanguageTag] = Array(repeating: .unsure, count: words.count)
        var last: SpokenLanguageTag? = nil
        for i in words.indices {
            if let lang = decided[i].lang { last = lang; tags[i] = lang } else if let last { tags[i] = last }
        }
        if let first = decided.firstIndex(where: { $0.lang != nil }) {
            for i in 0..<first { tags[i] = decided[first].lang ?? .unsure }
        }

        var runs = runs(of: tags)

        // Rule 1: a one-word island between two longer runs of the other language is unsure,
        // unless an LLM span or the recogniser decided it.
        let minNeighbour = max(1, Tuning.speakIslandNeighbourMinWords)
        for r in runs.indices where runs[r].range.count == 1 && r > 0 && r < runs.count - 1 {
            let (before, island, after) = (runs[r - 1], runs[r], runs[r + 1])
            guard island.lang != .unsure, before.lang == after.lang, before.lang != island.lang,
                  before.lang != .unsure, before.range.count >= minNeighbour, after.range.count >= minNeighbour,
                  decided[island.range.first].source < .detected else { continue }
            runs[r].lang = .unsure
        }

        // Rule 3: a short native or unsure run made of target-list forms is a loanword: target.
        for r in runs.indices where runs[r].lang != .target && runs[r].range.count <= Tuning.speakLoanwordMaxWords {
            let forms = runs[r].range.indices.map { words[$0].text }
            if let lid = languageID, decided[runs[r].range.first].source < .detected,
               forms.allSatisfy({ lid.isTargetForm($0) }) {
                runs[r].lang = .target
            }
        }
        runs = merged(runs)

        return runs.enumerated().map { index, run in
            let isLast = index == runs.count - 1
            let startTime = words[run.range.first].start
            let endTime = words[run.range.last].end
            var ended = !isLast || options.sessionEnded
            if !ended, let clock = options.clock, clock - endTime >= Tuning.speakSpanEndSilenceMs / 1000 { ended = true }
            let checkTarget = run.lang != .target && run.range.count <= Tuning.speakLoanwordMaxWords
            return CodeSwitchSpan(lang: run.lang, range: run.range, start: startTime, end: endTime,
                                  ended: ended, checkTarget: checkTarget)
        }
    }

    /// The words with their language set from the runs (what the analysis and guards read).
    static func retagged(_ words: [SpokenWord], spans: [CodeSwitchSpan]) -> [SpokenWord] {
        var out = words
        for span in spans {
            for i in span.range.indices where i < out.count { out[i].lang = span.lang }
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
        var detected = SpanDetectionParser.valid(SpanDetectionResponse(spans: known), words: session.words)
        let from = min(max(0, sentThrough), session.words.count)
        if from < session.words.count {
            let rest = Array(session.words[from...])
            let sentences = session.sentences.filter { $0.first >= from }
            for request in SpanDetectionParser.requests(sessionId: session.id, language: session.language,
                                                        nativeLanguage: session.nativeLanguage,
                                                        words: rest, sentences: sentences) {
                if let response = await detector.detectSpans(request) {
                    detected += SpanDetectionParser.valid(response, words: session.words)
                }
            }
        }
        let spans = segment(words: session.words, options: options, languageID: languageID, detected: detected)
        return (spans, retagged(session.words, spans: spans))
    }

    // MARK: Runs

    nonisolated struct Run: Hashable, Sendable {
        var lang: SpokenLanguageTag
        var range: SpeakWordRange
    }

    static func runs(of tags: [SpokenLanguageTag]) -> [Run] {
        var out: [Run] = []
        for (i, tag) in tags.enumerated() {
            if let lastRun = out.last, lastRun.lang == tag {
                out[out.count - 1].range = SpeakWordRange(lastRun.range.first, i)
            } else {
                out.append(Run(lang: tag, range: SpeakWordRange(i, i)))
            }
        }
        return out
    }

    static func merged(_ runs: [Run]) -> [Run] {
        var out: [Run] = []
        for run in runs {
            if let lastRun = out.last, lastRun.lang == run.lang {
                out[out.count - 1].range = SpeakWordRange(lastRun.range.first, run.range.last)
            } else {
                out.append(run)
            }
        }
        return out
    }
}
