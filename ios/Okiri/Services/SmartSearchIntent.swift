//
//  SmartSearchIntent.swift
//  Okiri
//
//  What a search box query is asking for (docs/redesign-pass3-notes.md, "One box,
//  intent-aware results"), decided on the device, pure and instant, so the top
//  answer can start before any network source answers:
//
//    "how do you say good morning"   → translation (the existing translation service)
//    "what does <word> mean", a word the learner has met, or one with the target
//    language's own letters           → meaning (the existing gloss lookup)
//    a grammar concept's name         → concept (its lesson, practice and mastery)
//    something the learner saved      → library
//    anything else                    → topic (videos, web pages, news, posts)
//
//  The patterns are the UI language's (English) question shapes and the target
//  language's NAME from its configuration; no target-language word is written
//  here. Target-language words are recognised from what the learner's own deck
//  holds (`knownTargetWords`) or from letters outside basic Latin.
//

import Foundation

nonisolated enum SmartSearchIntent: Hashable, Sendable {
    /// Translate this UI-language phrase into the target language.
    case translation(english: String)
    /// Look this target-language word or phrase up.
    case meaning(term: String)
    /// An authored grammar concept.
    case concept(id: String)
    /// Something saved in the Library.
    case library
    /// Content about a topic.
    case topic

    /// The telemetry token (`search_submit.intent`): never the query.
    var telemetryName: String {
        switch self {
        case .translation: return "translation"
        case .meaning: return "meaning"
        case .concept: return "concept"
        case .library: return "library"
        case .topic: return "topic"
        }
    }

    /// The row kind this intent is about, which ranking boosts.
    var boostedKind: SmartSearchKind? {
        switch self {
        case .concept: return .lesson
        case .library, .meaning, .translation: return .library
        case .topic: return nil
        }
    }

    /// Whether the web source should write its short AI answer (a topic or a question).
    var wantsAIAnswer: Bool {
        switch self {
        case .topic: return true
        case .translation, .meaning, .concept, .library: return false
        }
    }
}

/// A concept the classifier can match by name.
nonisolated struct SmartSearchConceptName: Hashable, Sendable {
    let id: String
    let name: String
}

/// What the classifier knows about the learner, all on the device.
nonisolated struct SmartSearchIntentContext: Sendable {
    /// The target language's English name ("how do you say X in <name>").
    var targetLanguageName: String = ""
    /// Authored, teachable concepts.
    var concepts: [SmartSearchConceptName] = []
    /// Folded words and phrases the learner saved (the Library).
    var savedKeys: Set<String> = []
    /// Folded target-language headwords the learner's deck holds (saved or curriculum).
    var knownTargetWords: Set<String> = []
}

nonisolated enum SmartSearchIntentClassifier {
    /// Question openings that ask for a translation (UI language).
    static let translationPrefixes = [
        "how do you say ", "how do i say ", "how to say ", "how would you say ", "how would i say ",
        "how does one say ", "how can i say ", "what's the word for ", "whats the word for ", "what is the word for ",
        "the word for ", "translate ", "say ",
    ]
    /// Question shapes that ask what a word means: (opening, ending).
    static let meaningShapes: [(String, String)] = [
        ("what does ", " mean"), ("what's the meaning of ", ""), ("what is the meaning of ", ""), ("meaning of ", ""),
        ("define ", ""), ("definition of ", ""), ("", " meaning"), ("", " definition"),
    ]
    /// Words that say a query is about grammar.
    static let grammarHints: Set<String> = [
        "grammar", "tense", "tenses", "conjugation", "conjugate", "conjugating", "agreement", "pronoun", "pronouns",
        "article", "articles", "verb", "verbs", "mood", "subjunctive", "conditional", "imperative", "negation",
        "preposition", "prepositions", "adjective", "adjectives", "plural", "gender",
    ]
    /// UI-language words that carry nothing when matching a concept name.
    static let fillerWords: Set<String> = [
        "the", "a", "an", "in", "of", "to", "how", "use", "using", "when", "what", "is", "are", "do", "does",
        "and", "or", "with", "for", "vs", "versus", "rule", "rules", "lesson", "explain", "explained",
    ]

    static func classify(_ rawQuery: String, context: SmartSearchIntentContext) -> SmartSearchIntent {
        let query = SmartSearchText.clean(rawQuery)
        let folded = stripPunctuation(SmartSearchText.fold(query))
        guard !folded.isEmpty else { return .topic }
        let language = SmartSearchText.fold(context.targetLanguageName)

        if let english = translationPhrase(folded: folded, original: query, language: language) {
            return .translation(english: english)
        }
        if let term = meaningTerm(folded: folded, original: query) {
            return .meaning(term: term)
        }
        if let id = concept(folded: folded, language: language, concepts: context.concepts) {
            return .concept(id: id)
        }
        if context.savedKeys.contains(folded) {
            return .library
        }
        if looksLikeTargetLanguage(query: query, folded: folded, known: context.knownTargetWords) {
            return .meaning(term: stripPunctuation(query))
        }
        return .topic
    }

    // MARK: Translation

    /// The UI-language phrase of "how do you say X (in <language>)", "X in <language>", or nil.
    static func translationPhrase(folded: String, original: String, language: String) -> String? {
        let suffix = language.isEmpty ? nil : " in \(language)"
        var body: String? = nil
        var start = 0
        for prefix in translationPrefixes where folded.hasPrefix(prefix) {
            // "say" alone only with the language named ("say thank you in <language>").
            if prefix == "say " && (suffix == nil || !folded.hasSuffix(suffix!)) { continue }
            body = String(folded.dropFirst(prefix.count))
            start = prefix.count
            break
        }
        var end = folded.count
        if let suffix, folded.hasSuffix(suffix) {
            end -= suffix.count
            if body == nil { body = String(folded.prefix(end)) }
        }
        guard body != nil, end > start else { return nil }
        // Cut the same span out of the original, so the learner's own spelling and accents stay.
        let chars = Array(stripPunctuation(original))
        let phrase: String
        if chars.count == folded.count {
            phrase = String(chars[start..<end])
        } else {
            phrase = String(Array(folded)[start..<end])
        }
        let clean = trimQuotes(phrase)
        return clean.isEmpty ? nil : clean
    }

    // MARK: Meaning

    /// The term of "what does X mean", "meaning of X", "X meaning", or nil.
    static func meaningTerm(folded: String, original: String) -> String? {
        let chars = Array(stripPunctuation(original))
        for (open, close) in meaningShapes where folded.hasPrefix(open) && folded.hasSuffix(close) {
            let start = open.count, end = folded.count - close.count
            guard end > start else { continue }
            let span = chars.count == folded.count ? String(chars[start..<end]) : String(Array(folded)[start..<end])
            let term = trimQuotes(span)
            if !term.isEmpty && term.split(separator: " ").count <= Tuning.smartSearchMeaningMaxWords { return term }
        }
        return nil
    }

    /// A short query that reads as the target language: a word the deck holds, or letters outside basic Latin.
    static func looksLikeTargetLanguage(query: String, folded: String, known: Set<String>) -> Bool {
        let words = folded.split(separator: " ")
        guard !words.isEmpty, words.count <= Tuning.smartSearchMeaningMaxWords else { return false }
        if known.contains(folded) { return true }
        return query.unicodeScalars.contains { $0.properties.isAlphabetic && $0.value > 0x7F }
    }

    // MARK: Concepts

    /// The concept a query names, or nil. A query covers a concept when enough of the
    /// name's words appear in it; a grammar word in the query lowers the bar to one word.
    static func concept(folded: String, language: String, concepts: [SmartSearchConceptName]) -> String? {
        let queryWords = Set(SmartSearchText.tokens(folded))
        let meaningful = queryWords.subtracting(fillerWords).subtracting(language.isEmpty ? [] : [language])
            .filter { $0.count >= Tuning.smartSearchConceptMinTokenChars }
        guard !meaningful.isEmpty else { return nil }
        let hinted = !queryWords.isDisjoint(with: grammarHints)
        var best: (id: String, score: Double)? = nil
        for concept in concepts {
            let nameWords = Set(SmartSearchText.tokens(concept.name)).subtracting(fillerWords)
                .filter { $0.count >= Tuning.smartSearchConceptMinTokenChars }
            guard !nameWords.isEmpty else { continue }
            let shared = nameWords.intersection(meaningful)
            guard !shared.isEmpty else { continue }
            let coverage = Double(shared.count) / Double(nameWords.count)
            let precision = Double(shared.count) / Double(meaningful.count)
            let exact = SmartSearchText.fold(concept.name) == folded
            let qualifies = exact || (coverage >= Tuning.smartSearchConceptMinCoverage && precision >= Tuning.smartSearchConceptMinPrecision) || hinted
            guard qualifies else { continue }
            let score = (exact ? 2 : 0) + coverage + precision
            if best == nil || score > best!.score { best = (concept.id, score) }
        }
        return best?.id
    }

    // MARK: Helpers

    /// Trailing question marks and the like removed; inner apostrophes and hyphens kept.
    static func stripPunctuation(_ text: String) -> String {
        var t = text.trimmingCharacters(in: .whitespacesAndNewlines)
        while let last = t.last, "?!.,;:".contains(last) { t.removeLast() }
        return t.trimmingCharacters(in: .whitespaces)
    }

    private static func trimQuotes(_ text: String) -> String {
        text.trimmingCharacters(in: CharacterSet(charactersIn: " \"'“”«»‘’"))
    }
}

/// A discovery selector is independent of lesson, translation and meaning classification.
nonisolated enum SmartSearchTypedQuery: Codable, Hashable, Sendable {
    case hashtag(String)
    case text(String)
    case lookup(String)

    enum Kind: String, Codable, Sendable { case hashtag, text, lookup }

    var kind: Kind {
        switch self {
        case .hashtag: .hashtag
        case .text: .text
        case .lookup: .lookup
        }
    }

    var value: String {
        switch self {
        case let .hashtag(value), let .text(value), let .lookup(value): value
        }
    }

    static func discovery(_ raw: String) -> Self {
        if let tag = normalizedHashtag(raw) { return .hashtag(tag) }
        return .text(raw)
    }

    // Keep in step with normalizeCatalogueHashtag. Lowercase in Unicode default locale,
    // regularize Greek sigma and preserve accents, compatibility forms and distinct scripts.
    static func normalizedHashtag(_ raw: String) -> String? {
        let tag = raw.replacingOccurrences(of: #"\A\p{White_Space}+|\p{White_Space}+\z"#,
                                           with: "", options: .regularExpression).precomposedStringWithCanonicalMapping
        guard tag.unicodeScalars.count <= 100,
              tag.range(of: #"\A#\p{L}[\p{L}\p{M}\p{N}_]*\z"#, options: .regularExpression) != nil else { return nil }
        return tag.lowercased().replacingOccurrences(of: "ς", with: "σ").precomposedStringWithCanonicalMapping
    }

    private enum CodingKeys: String, CodingKey { case kind, value }

    init(from decoder: Decoder) throws {
        let fields = try decoder.container(keyedBy: CodingKeys.self)
        let value = try fields.decode(String.self, forKey: .value)
        switch try fields.decode(Kind.self, forKey: .kind) {
        case .hashtag: self = .hashtag(value)
        case .text: self = .text(value)
        case .lookup: self = .lookup(value)
        }
    }

    func encode(to encoder: Encoder) throws {
        var fields = encoder.container(keyedBy: CodingKeys.self)
        try fields.encode(kind, forKey: .kind)
        try fields.encode(value, forKey: .value)
    }
}
