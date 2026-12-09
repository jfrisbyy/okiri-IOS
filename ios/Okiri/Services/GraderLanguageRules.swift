//
//  GraderLanguageRules.swift
//  Okiri
//
//  The per-language rules `AnswerGrader` applies to typed answers (owner, 8 December
//  2026, night, "Typed answers"):
//
//    • strict homophones — spellings that differ only in accents but are different
//      words. Swapping one for the other is wrong, never an accent slip: French a/à,
//      ou/où and la/là are not accent-folded.
//    • spoken forms — the colloquial way natives say the expected answer, accepted
//      leniently with a note (`AnswerVerdict.spokenForm`): « Qui tu as invité ? » for
//      « Qui est-ce que tu as invité ? », « je sais pas » for « je ne sais pas ».
//
//  The rules are keyed by target language. They describe comparison and the
//  supplemental keyboard. Item-specific script assets live on the question.
//  A language without an entry gets the legacy default.
//  View-free.
//

import Foundation

/// How speech shortens a written form, as transformations the grader can apply to the
/// expected answer.
nonisolated struct SpokenFormRules: Hashable, Sendable {
    /// Question frames speech drops after a question word.
    let questionFrames: [String]
    /// Negation particles speech drops when a partner follows.
    let negationParticles: [String]
    /// Words that complete a negation (the particle is dropped only before one of these).
    let negationPartners: Set<String>
    /// Clitics that elide before a vowel once a particle between them is gone.
    let elidingClitics: Set<String>
    /// Letters that make a word elision-taking (vowels, h, y).
    let elisionStarters: Set<Character>
}

nonisolated struct GraderLanguageRules: Hashable, Sendable {
    enum ScriptComparison: Hashable, Sendable {
        case legacy, hangul, cyrillic
    }

    /// Groups of spellings that differ only in accents and are different words.
    let strictHomophones: [Set<String>]
    let spoken: SpokenFormRules?
    var scriptComparison: ScriptComparison = .legacy
    var supplementalKeys: [String] = []

    /// Resolve from the current target. The gap-based lookup remains for callers
    /// that grade a saved card outside the lesson UI.
    static func rules(for config: TargetLanguageConfig) -> GraderLanguageRules {
        rules(for: config.code)
    }

    /// No language-specific rule: accents fold, nothing is a spoken form.
    static let none = GraderLanguageRules(strictHomophones: [], spoken: nil)

    /// The rules for a target language's ISO code; `.none` when it has none.
    static func rules(for language: String) -> GraderLanguageRules {
        registry[languageKey(language)] ?? .none
    }

    /// The rules for a card: its own language's (task #36: every card on the active
    /// language's record carries that language), or the authored content's for a card from
    /// before languages were recorded.
    static func rules(forGap gap: GapItem) -> GraderLanguageRules {
        rules(for: targetCode(forGap: gap))
    }

    static func targetCode(forGap gap: GapItem) -> String {
        languageKey(gap.language ?? TargetLanguageConfig.legacySaveLanguageCode)
    }

    private static func languageKey(_ code: String) -> String {
        code.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }

    /// The rules of the shipped authored lessons (FoundationContent.json is the French
    /// course), which every grader call without an explicit language uses.
    static var authoredContent: GraderLanguageRules { rules(for: TargetLanguageConfig.french.code) }

    /// Every word that belongs to a strict-homophone group.
    var strictWords: Set<String> { strictHomophones.reduce(into: Set<String>()) { $0.formUnion($1) } }

    private static let registry: [String: GraderLanguageRules] = [
        TargetLanguageConfig.french.code: GraderLanguageRules(
            strictHomophones: [["a", "à"], ["ou", "où"], ["la", "là"]],
            spoken: SpokenFormRules(
                questionFrames: ["est-ce que", "est-ce qu'"],
                negationParticles: ["ne", "n'"],
                negationPartners: ["pas", "jamais", "rien", "plus", "personne", "guère", "point", "aucun", "aucune"],
                elidingClitics: ["je", "me", "te", "se", "le", "que", "ce", "de"],
                elisionStarters: ["a", "e", "i", "o", "u", "y", "h", "à", "â", "é", "è", "ê", "î", "ô", "û"]),
            supplementalKeys: FrenchAccentKeys.characters),
        "ko": GraderLanguageRules(
            strictHomophones: [], spoken: nil, scriptComparison: .hangul,
            supplementalKeys: Array("ㄱㄲㄴㄷㄸㄹㅁㅂㅃㅅㅆㅇㅈㅉㅊㅋㅌㅍㅎㅏㅐㅑㅒㅓㅔㅕㅖㅗㅘㅙㅚㅛㅜㅝㅞㅟㅠㅡㅢㅣ").map(String.init)),
        "ru": GraderLanguageRules(
            strictHomophones: [], spoken: nil, scriptComparison: .cyrillic,
            supplementalKeys: Array("абвгдеёжзийклмнопрстуфхцчшщъыьэюя").map(String.init)),
    ]

    /// Builds comparison keys from copies. Standard Hangul syllables and
    /// conjoining jamo are canonically equivalent. For standalone jamo, also
    /// recognize Unicode's compatibility spelling.
    func scriptKey(_ text: String) -> String {
        let normalized = AnswerGrader.normalize(text)
        switch scriptComparison {
        case .legacy:
            return normalized
        case .hangul:
            if normalized.unicodeScalars.count == 1,
               let scalar = normalized.unicodeScalars.first, (0x3131...0x318E).contains(scalar.value) {
                return normalized.precomposedStringWithCompatibilityMapping
            }
            return normalized
        case .cyrillic:
            let unstressed = normalized.decomposedStringWithCanonicalMapping.unicodeScalars.filter {
                $0 != "\u{0301}" && $0 != "\u{0300}"
            }
            return String(String.UnicodeScalarView(unstressed)).precomposedStringWithCanonicalMapping
                .replacingOccurrences(of: "ё", with: "е")
        }
    }

    func containsTargetScript(_ text: String) -> Bool {
        switch scriptComparison {
        case .legacy:
            return false
        case .hangul:
            return text.unicodeScalars.contains {
                (0x1100...0x11FF).contains($0.value) || (0x3131...0x318E).contains($0.value)
                    || (0xAC00...0xD7A3).contains($0.value)
            }
        case .cyrillic:
            return text.unicodeScalars.contains { (0x0400...0x052F).contains($0.value) && CharacterSet.letters.contains($0) }
        }
    }

    /// Authored input assets stay bound to the active target, even when two
    /// targets happen to use the same local question or gap identifier.
    static func scriptExercise(for question: LessonQuestion, target: TargetLanguageConfig) -> LessonScriptExercise? {
        guard targetCode(forGap: question.gap) == target.code,
              let exercise = question.scriptExercise, exercise.targetCode == target.code,
              rules(for: target).scriptComparison != .legacy else { return nil }
        return exercise
    }

    static func transliteratedAnswer(_ text: String, for question: LessonQuestion,
                                     target: TargetLanguageConfig) -> String? {
        let rules = rules(for: target)
        guard let exercise = scriptExercise(for: question, target: target),
              rules.containsTargetScript(question.correctAnswer) else { return nil }
        let input = AnswerGrader.normalize(text)
        guard !rules.containsTargetScript(input), input.range(of: #"\p{Latin}"#, options: .regularExpression) != nil,
              exercise.transliterations.contains(where: { AnswerGrader.normalize($0) == input }) else { return nil }
        return question.correctAnswer
    }

    // MARK: Strict homophones

    /// True when `a` and `b` are the same words except that one swaps a strict homophone
    /// for its partner ("ou" for "où", "la bas" for "là-bas"). A misplaced accent on a
    /// word outside the groups ("oú") is not a swap.
    func swapsHomophone(_ a: String, _ b: String) -> Bool {
        guard !strictHomophones.isEmpty else { return false }
        let ra = Self.letterRuns(a), rb = Self.letterRuns(b)
        guard ra.count == rb.count else { return false }
        for (x, y) in zip(ra, rb) where x != y {
            if strictHomophones.contains(where: { $0.contains(x) && $0.contains(y) }) { return true }
        }
        return false
    }

    /// The lowercased runs of letters in a string (words, split at spaces, apostrophes and hyphens).
    static func letterRuns(_ s: String) -> [String] {
        s.lowercased().split(whereSeparator: { !$0.isLetter && !$0.isNumber }).map(String.init)
    }

    // MARK: Spoken forms

    /// The colloquial forms of a NORMALISED expected answer (lowercase, single spaces,
    /// ASCII apostrophes), each different from it. In a fill-blank (`standsAlone` false)
    /// a dropped particle that would make a word outside the answer elide is not
    /// offered: "avais" for the blank "n'avais" would read "je avais".
    func spokenForms(of expected: String, standsAlone: Bool) -> [String] {
        guard let spoken else { return [] }
        var out: [String] = []
        let framed = dropFrames(expected, spoken)
        if framed != expected { out.append(framed) }
        for base in [expected, framed] {
            if let negated = dropNegation(base, spoken, standsAlone: standsAlone), negated != expected { out.append(negated) }
        }
        var seen = Set<String>()
        return out.filter { !$0.isEmpty && seen.insert($0).inserted }
    }

    /// The form with every question frame dropped where speech drops it: after a word,
    /// never right after an apostrophe ("qu'est-ce que" is a fixed form, not a frame).
    private func dropFrames(_ s: String, _ rules: SpokenFormRules) -> String {
        var t = s
        for frame in rules.questionFrames.sorted(by: { $0.count > $1.count }) {
            var searchFrom = t.startIndex
            while let r = t.range(of: frame, range: searchFrom..<t.endIndex) {
                let before = r.lowerBound > t.startIndex ? t[t.index(before: r.lowerBound)] : nil
                let afterOK = r.upperBound == t.endIndex || frame.hasSuffix("'") || t[r.upperBound] == " "
                let beforeOK = before == nil || before == " "
                guard beforeOK, afterOK, before != "'" else {
                    searchFrom = t.index(after: r.lowerBound)
                    continue
                }
                t.replaceSubrange(r, with: "")
                t = t.replacingOccurrences(of: #"\s+"#, with: " ", options: .regularExpression)
                    .trimmingCharacters(in: .whitespaces)
                searchFrom = t.startIndex
            }
        }
        return t
    }

    /// The form with the negation particle dropped (only when a partner follows it), the
    /// clitic before it re-elided where the next word needs it; nil when nothing applies
    /// or the change would reach outside a fill-blank's answer.
    private func dropNegation(_ s: String, _ rules: SpokenFormRules, standsAlone: Bool) -> String? {
        var words = s.split(separator: " ").map(String.init)
        var changed = false
        var i = 0
        while i < words.count {
            let word = words[i]
            let later = words[(i + 1)...].flatMap { Self.letterRuns($0) }
            guard later.contains(where: { rules.negationPartners.contains($0) }) else { i += 1; continue }
            if rules.negationParticles.contains(word) {
                words.remove(at: i)
                changed = true
                continue
            }
            if let particle = rules.negationParticles.first(where: { $0.hasSuffix("'") && word.hasPrefix($0) }) {
                let rest = String(word.dropFirst(particle.count))
                guard !rest.isEmpty else { i += 1; continue }
                let needsElision = rest.first.map { rules.elisionStarters.contains($0) } ?? false
                if needsElision {
                    guard i > 0 else {
                        // The clitic that would elide sits outside the answer (a fill-blank): no spoken form.
                        if !standsAlone { return nil }
                        words[i] = rest
                        changed = true
                        i += 1
                        continue
                    }
                    let previous = words[i - 1]
                    if rules.elidingClitics.contains(previous) {
                        words[i - 1] = String(previous.dropLast()) + "'" + rest
                        words.remove(at: i)
                        changed = true
                        continue
                    }
                }
                words[i] = rest
                changed = true
            }
            i += 1
        }
        return changed ? words.joined(separator: " ") : nil
    }
}
