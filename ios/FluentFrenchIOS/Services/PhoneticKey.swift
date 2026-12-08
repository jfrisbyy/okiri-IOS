//
//  PhoneticKey.swift
//  FluentFrenchIOS
//
//  SE-5: the per-language phonetic key behind guard G5 (silent morphology) and G6
//  (near-homophones), docs/speaking-engine-design.md §2.3. A recogniser chooses
//  the spelling of what it heard, so a correction that sounds the same as what
//  was said cannot be the learner's audible error: it is never counted from speech.
//
//  A key is a per-language plug-in, selected by the config's `tokenizerId` (the
//  same plug-in id the server lexicon uses). Languages without one use the
//  identity, which turns G5 into "the spelling differs" and leaves every other
//  guard as it is (the synthetic "xx" runs this way). The French rules are code,
//  not content: a small, conservative rule set from the standard description of
//  French orthography (no G2P model, nothing GPL). A pair it wrongly folds only
//  LOSES evidence; it never adds a penalty.
//

import Foundation

nonisolated protocol PhoneticKeying: Sendable {
    /// The key of a phrase: equal keys sound alike.
    func key(_ text: String) -> String
}

/// The identity key: lower case, letters and digits, words concatenated.
nonisolated struct IdentityPhoneticKey: PhoneticKeying {
    init() {}
    func key(_ text: String) -> String {
        PhoneticKeys.words(text).joined()
    }
}

nonisolated enum PhoneticKeys {
    /// The key for a language, by its tokeniser plug-in id; the identity when it has none.
    static func key(forTokenizer id: String) -> any PhoneticKeying {
        switch id {
        case FrenchPhoneticKey.tokenizerId: return FrenchPhoneticKey()
        default: return IdentityPhoneticKey()
        }
    }

    static func key(for config: TargetLanguageConfig) -> any PhoneticKeying { key(forTokenizer: config.tokenizerId) }

    /// Lower-cased words split at spaces, apostrophes and hyphens, punctuation removed
    /// (diacritics kept: the key decides what they mean).
    static func words(_ text: String) -> [String] {
        text.lowercased()
            .split(whereSeparator: { $0.isWhitespace || $0 == "'" || $0 == "\u{2019}" || $0 == "-" })
            .map { String(String.UnicodeScalarView($0.unicodeScalars.filter {
                CharacterSet.letters.contains($0) || CharacterSet.decimalDigits.contains($0)
            })) }
            .filter { !$0.isEmpty }
    }

    /// Levenshtein distance over characters (G6).
    static func editDistance(_ a: String, _ b: String) -> Int {
        let x = Array(a), y = Array(b)
        if x.isEmpty { return y.count }
        if y.isEmpty { return x.count }
        var previous = Array(0...y.count)
        for i in 1...x.count {
            var current = [i] + Array(repeating: 0, count: y.count)
            for j in 1...y.count {
                current[j] = min(previous[j] + 1, current[j - 1] + 1, previous[j - 1] + (x[i - 1] == y[j - 1] ? 0 : 1))
            }
            previous = current
        }
        return previous[y.count]
    }
}

// MARK: - French

/// The French key (§2.3). Rules, in order, per word, with liaison across words:
/// h is silent and ç is s; a verb's -ent and a final e (or -es) after a consonant
/// are silent but keep that consonant; the é/è spellings (é, er, ez, et, ai, ais,
/// ait, aient, est, è, ê) fold to one vowel; a final s or x, and a final t, d, z or p
/// after a vowel or nasal, are silent unless the next word starts with a vowel
/// (liaison); nasal spellings fold to their vowel; doubled consonants reduce.
nonisolated struct FrenchPhoneticKey: PhoneticKeying {
    static let tokenizerId = "fr-elision-v1"

    init() {}

    private static let vowels: Set<Character> = ["a", "e", "i", "o", "u", "y", "é", "è", "ê", "ë", "à", "â", "î", "ï", "ô", "û", "ù", "ü", "E"]
    /// Endings that sound as the one é/è vowel, longest first.
    private static let eEndings = ["aient", "ées", "ée", "és", "ez", "er", "et", "ais", "ait", "est", "ai", "é", "è", "ê"]

    func key(_ text: String) -> String {
        let words = PhoneticKeys.words(text)
        return words.indices.map { i in
            let next = i + 1 < words.count ? words[i + 1] : nil
            return Self.wordKey(words[i], nextStartsWithVowel: next.map(Self.startsWithVowel) ?? false)
        }.joined()
    }

    static func startsWithVowel(_ word: String) -> Bool {
        let w = word.replacingOccurrences(of: "h", with: "")
        guard let first = w.first else { return false }
        return vowels.contains(first)
    }

    static func wordKey(_ raw: String, nextStartsWithVowel liaison: Bool) -> String {
        var w = raw.replacingOccurrences(of: "h", with: "").replacingOccurrences(of: "ç", with: "s")
            .replacingOccurrences(of: "œ", with: "eu").replacingOccurrences(of: "æ", with: "e")
        guard !w.isEmpty else { return "" }

        // Plural -s / -x: silent, or a liaison "z" before a vowel.
        if w.count > 1, let last = w.last, last == "s" || last == "x", !eEndings.contains(where: { w.hasSuffix($0) }) {
            w.removeLast()
            if liaison { w.append("z") }
        }

        var endingDone = false
        if w.count >= 5, w.hasSuffix("ent"), let before = w.dropLast(3).last, !vowels.contains(before) {
            w.removeLast(3)                       // ils mangent → mang
            endingDone = true
        } else if let ending = eEndings.first(where: { w.hasSuffix($0) && w.count > $0.count || w == $0 }) {
            w.removeLast(ending.count)
            w.append("E")                         // allé, allée, aller, allez, et, est → E
            endingDone = true
        } else if w.count > 1, w.hasSuffix("e") {
            w.removeLast()                        // grande → grand, amie → ami (the consonant stays)
            endingDone = true
        }
        if !endingDone, !liaison, w.count > 1, let last = w.last, "tdzp".contains(last) {
            let before = w.dropLast().last
            if let before, vowels.contains(before) || before == "n" || before == "m" {
                w.removeLast()                    // petit → peti, grand → gran
            }
        }

        // Accents.
        let accentFold: [Character: Character] = ["à": "a", "â": "a", "î": "i", "ï": "i", "ô": "o", "û": "u", "ù": "u", "ü": "u",
                                                   "é": "E", "è": "E", "ê": "E", "ë": "E"]
        w = String(w.map { accentFold[$0] ?? $0 })

        // Nasal spellings before a consonant or at the end.
        w = Self.foldNasals(w)

        // Doubled consonants.
        var out: [Character] = []
        for ch in w where !(out.last == ch && !vowels.contains(ch)) { out.append(ch) }
        return String(out)
    }

    /// an/am/en/em → "A", in/im/ain/ein/un/um/yn → "I", on/om → "O", when the n or m is
    /// not followed by a vowel or another n/m.
    static func foldNasals(_ word: String) -> String {
        let chars = Array(word)
        func closesNasal(_ j: Int) -> Bool {
            guard j < chars.count, chars[j] == "n" || chars[j] == "m" else { return false }
            let k = j + 1
            return k >= chars.count || !(vowels.contains(chars[k]) || chars[k] == "n" || chars[k] == "m")
        }
        var out = ""
        var i = 0
        while i < chars.count {
            let c = chars[i]
            if c == "a" || c == "e", i + 1 < chars.count, chars[i + 1] == "i", closesNasal(i + 2) {
                out.append("I")
                i += 3
                continue
            }
            if closesNasal(i + 1) {
                switch c {
                case "a", "e":
                    out.append("A")
                    i += 2
                    continue
                case "i", "u", "y":
                    out.append("I")
                    i += 2
                    continue
                case "o":
                    out.append("O")
                    i += 2
                    continue
                default:
                    break
                }
            }
            out.append(c)
            i += 1
        }
        return out
    }
}
