//
//  ShadowingScorer.swift
//  FluentFrenchIOS
//
//  "Copy the subtitle" (pass 2): the learner taps a subtitle line, says it, and
//  sees how the recognised attempt compares with the line. Pure: two strings in,
//  a score and a per-word verdict out.
//
//  Words are compared accent-, case- and punctuation-insensitively with the
//  grader's own folding (`AnswerGrader.foldQuotes` / `AnswerGrader.fold`). Each
//  line word is split at apostrophes and hyphens, so "l'eau" / "l eau" and
//  "peut-être" / "peut être" compare equal whatever the recogniser printed. The
//  two word sequences are aligned in order (longest common subsequence): a line
//  word is matched when every part of it was said, in order.
//
//  score = matched parts / max(parts in the line, parts in the attempt)
//  — saying half the line scores about 0.5, and a long run of extra words lowers
//  the score as well, so reading something else entirely is never a match.
//

import Foundation

/// One word of the target line, as the subtitle shows it, and whether it was said.
nonisolated struct ShadowingWord: Hashable, Sendable, Identifiable {
    /// Position in the line (stable id for the view).
    let index: Int
    /// The word exactly as the line prints it (punctuation included).
    let text: String
    /// Every part of the word was found in the attempt, in order.
    let matched: Bool
    /// False for a token with no letters or digits ("—"): shown, never scored.
    let isScored: Bool

    var id: Int { index }
}

/// How an attempt reads at a glance.
nonisolated enum ShadowingBand: String, Hashable, Sendable {
    case match, close, tryAgain

    static func band(for score: Double) -> ShadowingBand {
        if score >= Tuning.shadowingGoodScore { return .match }
        if score >= Tuning.shadowingFairScore { return .close }
        return .tryAgain
    }

    /// English headline for the result.
    var title: String {
        switch self {
        case .match: return "Spot on"
        case .close: return "Close"
        case .tryAgain: return "Try again"
        }
    }
}

nonisolated struct ShadowingResult: Hashable, Sendable {
    /// 0…1.
    let score: Double
    /// The line's words in order, each matched or missed.
    let words: [ShadowingWord]
    /// The attempt's words that do not belong to the line, in order (folded form).
    let extraWords: [String]

    var band: ShadowingBand { ShadowingBand.band(for: score) }
    /// The line words the attempt missed, as printed.
    var missedWords: [String] { words.filter { $0.isScored && !$0.matched }.map { $0.text } }
    /// The line words the attempt said, as printed.
    var matchedWords: [String] { words.filter { $0.isScored && $0.matched }.map { $0.text } }
    /// Whole percent for display.
    var percent: Int { Int((score * 100).rounded()) }
}

nonisolated enum ShadowingScorer {
    /// Compare a recognised attempt with the target line.
    static func score(attempt: String, target: String) -> ShadowingResult {
        let display = target.split(whereSeparator: { $0.isWhitespace }).map(String.init)
        // The line's comparable parts, each tagged with the display word it came from.
        var targetParts: [(key: String, word: Int)] = []
        for (index, word) in display.enumerated() {
            for part in parts(of: word) { targetParts.append((part, index)) }
        }
        let limit = max(1, Tuning.shadowingMaxWords)
        if targetParts.count > limit { targetParts = Array(targetParts.prefix(limit)) }
        let attemptParts = Array(parts(of: attempt).prefix(limit))

        let pairs = alignment(targetParts.map { $0.key }, attemptParts)
        let matchedTarget = Set(pairs.map { $0.0 })
        let matchedAttempt = Set(pairs.map { $0.1 })

        var partsPerWord: [Int: (total: Int, matched: Int)] = [:]
        for (i, part) in targetParts.enumerated() {
            var entry = partsPerWord[part.word] ?? (0, 0)
            entry.total += 1
            if matchedTarget.contains(i) { entry.matched += 1 }
            partsPerWord[part.word] = entry
        }
        let words = display.enumerated().map { index, text -> ShadowingWord in
            guard let entry = partsPerWord[index], entry.total > 0 else {
                return ShadowingWord(index: index, text: text, matched: false, isScored: false)
            }
            return ShadowingWord(index: index, text: text, matched: entry.matched == entry.total, isScored: true)
        }
        let extras = attemptParts.enumerated().filter { !matchedAttempt.contains($0.offset) }.map { $0.element }
        let denominator = max(targetParts.count, attemptParts.count)
        let score = (targetParts.isEmpty || attemptParts.isEmpty || denominator == 0)
            ? 0 : min(1, max(0, Double(pairs.count) / Double(denominator)))
        return ShadowingResult(score: score, words: words, extraWords: extras)
    }

    /// The comparable parts of a text: quotes folded, split at whitespace,
    /// apostrophes and hyphens, accents and case folded, everything that is not a
    /// letter or digit removed; empty parts dropped.
    static func parts(of text: String) -> [String] {
        AnswerGrader.foldQuotes(text)
            .split(whereSeparator: { $0.isWhitespace || $0 == "'" || $0 == "-" || $0 == "\u{2011}" })
            .map { key(String($0)) }
            .filter { !$0.isEmpty }
    }

    /// One part's comparison key ("Être," → "etre").
    static func key(_ part: String) -> String {
        let folded = AnswerGrader.fold(part).lowercased()
        var kept = String.UnicodeScalarView()
        kept.append(contentsOf: folded.unicodeScalars.filter { CharacterSet.alphanumerics.contains($0) })
        return String(kept)
    }

    /// Index pairs (target, attempt) of a longest common subsequence, in order.
    /// Ties prefer the earliest match in the target.
    static func alignment(_ a: [String], _ b: [String]) -> [(Int, Int)] {
        guard !a.isEmpty, !b.isEmpty else { return [] }
        let n = a.count, m = b.count
        // lengths[i][j] = LCS of a[i...] and b[j...]
        var lengths = Array(repeating: Array(repeating: 0, count: m + 1), count: n + 1)
        for i in stride(from: n - 1, through: 0, by: -1) {
            for j in stride(from: m - 1, through: 0, by: -1) {
                lengths[i][j] = a[i] == b[j] ? lengths[i + 1][j + 1] + 1 : max(lengths[i + 1][j], lengths[i][j + 1])
            }
        }
        var pairs: [(Int, Int)] = []
        var i = 0, j = 0
        while i < n && j < m {
            if a[i] == b[j] {
                pairs.append((i, j))
                i += 1
                j += 1
            } else if lengths[i][j + 1] >= lengths[i + 1][j] {
                j += 1
            } else {
                i += 1
            }
        }
        return pairs
    }
}
