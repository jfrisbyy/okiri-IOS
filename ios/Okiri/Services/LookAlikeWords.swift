//
//  LookAlikeWords.swift
//  Okiri
//
//  Wave 5, "look-alike words first" (pass 3 notes, 8 December 2026, "Native-language help: decided"):
//  where a language pair has them (cognates such as "restaurant", "important"), a beginner's micro
//  lessons and quick checks lead with words that look like their meaning in the learner's own
//  language, for early wins.
//
//  The cognate data per pair is COMPUTED, never hand-written: a word is a look-alike when it and one
//  word of its native gloss (the meaning the item already carries) are orthographically close after
//  folding case and diacritics (normalised edit distance, `Tuning.lookAlikeMinScore`), counting only
//  words of `lookAlikeMinLetters` letters or more (short function words never qualify). A pair whose
//  scripts differ simply has none, so nothing changes for it; `lookAlikeDisabledPairs` can switch a
//  pair off. The ordering only prefers: no item is added or removed.
//
//  Pure and view-free. No target-language text here.
//

import Foundation

nonisolated enum LookAlikeWords {
    /// Lower-cased, diacritics folded, everything but letters a space.
    static func fold(_ text: String) -> String {
        let folded = text.folding(options: [.caseInsensitive, .diacriticInsensitive, .widthInsensitive], locale: nil).lowercased()
        return String(folded.unicodeScalars.map { CharacterSet.letters.contains($0) ? Character($0) : " " })
    }

    /// The folded words of a text long enough to count; a parenthetical note ("(masculine)") is ignored.
    static func words(_ text: String) -> [String] {
        let withoutNotes = text.replacingOccurrences(of: #"\([^)]*\)"#, with: " ", options: .regularExpression)
        return fold(withoutNotes).split(separator: " ").map(String.init).filter { $0.count >= max(1, Tuning.lookAlikeMinLetters) }
    }

    /// 1 − Levenshtein distance ÷ the longer length (1 = identical).
    static func similarity(_ a: String, _ b: String) -> Double {
        let x = Array(a), y = Array(b)
        guard !x.isEmpty || !y.isEmpty else { return 1 }
        guard !x.isEmpty, !y.isEmpty else { return 0 }
        var previous = Array(0...y.count)
        for i in 1...x.count {
            var current = [i] + Array(repeating: 0, count: y.count)
            for j in 1...y.count {
                current[j] = min(previous[j] + 1, current[j - 1] + 1, previous[j - 1] + (x[i - 1] == y[j - 1] ? 0 : 1))
            }
            previous = current
        }
        return 1 - Double(previous[y.count]) / Double(max(x.count, y.count))
    }

    /// The best similarity between any counted word of the target and any counted word of the gloss.
    static func score(target: String, gloss: String) -> Double {
        let t = words(target), g = words(gloss)
        var best = 0.0
        for a in t { for b in g { best = max(best, similarity(a, b)) } }
        return best
    }

    static func isLookAlike(target: String, gloss: String) -> Bool {
        score(target: target, gloss: gloss) >= Tuning.lookAlikeMinScore
    }

    /// Whether look-alikes lead for this learner: up to `lookAlikeEarlyUpTo`, the pair not switched off.
    static func applies(level: CEFRLevel, nativeCode: String, targetCode: String) -> Bool {
        let native = nativeCode.lowercased(), target = targetCode.lowercased()
        guard !native.isEmpty, native != target, level.order <= Tuning.lookAlikeEarlyUpTo.order else { return false }
        return !Tuning.lookAlikeDisabledPairs.contains("\(native)-\(target)")
    }

    /// The same items with look-alikes first, every other order kept (a stable partition).
    static func preferring<T>(_ items: [T], target: (T) -> String, gloss: (T) -> String) -> [T] {
        let flags = items.map { isLookAlike(target: target($0), gloss: gloss($0)) }
        return items.indices.filter { flags[$0] }.map { items[$0] } + items.indices.filter { !flags[$0] }.map { items[$0] }
    }

    /// Gaps with look-alikes first (the word and its meaning).
    static func preferring(_ gaps: [GapItem]) -> [GapItem] {
        preferring(gaps, target: { $0.frenchWord }, gloss: { $0.englishTranslation })
    }
}

extension AppStore {
    /// Whether this learner's early learning cards lead with look-alike words (their level and language pair).
    var lookAlikesFirst: Bool {
        let pair = currentLanguagePair
        return LookAlikeWords.applies(level: learnerLevel, nativeCode: pair.native.code, targetCode: pair.target.code)
    }
}
