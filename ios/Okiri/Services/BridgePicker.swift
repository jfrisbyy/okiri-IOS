//
//  BridgePicker.swift
//  Okiri
//
//  SE-1: the quiet bridge (docs/speaking-engine-design.md §1.6). When the learner
//  switches into their own language for something they can't say, the server
//  offers one or two target-language fragments that fit their sentence; the PHONE
//  picks the one whose words the learner knows best, so "use their known words"
//  works without the known-word set ever leaving the device (build plan §2.12).
//
//  Also here: the request's context (the target-language words before and after
//  the span) and the display (the kept context word, the fragment, the first word
//  after), both built on the phone, never by the model. Pure.
//

import Foundation

nonisolated enum BridgePicker {
    /// Known-word coverage of a candidate: known lemmas count 1, lemmas being learned
    /// count `Tuning.speakBridgeLearningLemmaCredit`, the rest 0; over all its lemmas.
    /// A candidate with no lemma ids scores 0 (nothing to show it is easy).
    static func coverage(_ candidate: BridgeCandidate, learning: Set<Int>,
                         knownProbability: (_ lemmaId: Int, _ band: Int) -> Double) -> Double {
        guard let lex = candidate.lex, !lex.lemmaIds.isEmpty else { return 0 }
        var credit = 0.0
        for (index, lemma) in lex.lemmaIds.enumerated() {
            let band = index < lex.bands.count ? lex.bands[index] : 8
            if knownProbability(lemma, band) >= Tuning.speakBridgeKnownMin {
                credit += 1
            } else if learning.contains(lemma) {
                credit += Tuning.speakBridgeLearningLemmaCredit
            }
        }
        return credit / Double(lex.lemmaIds.count)
    }

    /// The candidate to show: the highest coverage, ties broken by the server's order
    /// (the plainest first). Nil for an aside, a target-language word, or no candidate.
    /// - Parameters:
    ///   - before: the target-language words sent before the span, in order.
    ///   - beforeInSentence: how many of the last `before` words are in the span's own sentence.
    ///   - after: the target-language words after the span.
    static func pick(_ response: BridgeResponse, before: [String], beforeInSentence: Int, after: [String],
                     learning: Set<Int>, knownProbability: (_ lemmaId: Int, _ band: Int) -> Double) -> BridgeSuggestion? {
        guard !response.aside, !response.isTargetWord else { return nil }
        var best: BridgeSuggestion? = nil
        for (order, candidate) in response.candidates.enumerated() {
            let fragment = candidate.fragment.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !fragment.isEmpty else { continue }
            let score = coverage(candidate, learning: learning, knownProbability: knownProbability)
            if let current = best, current.coverage >= score { continue }
            let replace = clampedReplaceBefore(candidate.replaceBefore, before: before.count, beforeInSentence: beforeInSentence)
            best = BridgeSuggestion(candidate: candidate, order: order, coverage: score, replaceBefore: replace,
                                    display: display(fragment: fragment, before: before, beforeInSentence: beforeInSentence,
                                                     replaceBefore: replace, after: after))
        }
        return best
    }

    /// `replaceBefore` within 0…`Tuning.speakBridgeMaxReplaceBefore`, never past the
    /// current sentence's own words (a bridge never rewrites an earlier sentence).
    static func clampedReplaceBefore(_ raw: Int, before: Int, beforeInSentence: Int) -> Int {
        let inSentence = max(0, min(beforeInSentence, before))
        return max(0, min(raw, Tuning.speakBridgeMaxReplaceBefore, inSentence))
    }

    /// The bridge spot's content: up to `Tuning.speakBridgeDisplayKeptWords` kept words
    /// of the current sentence, the fragment, and the first word after the span.
    static func display(fragment: String, before: [String], beforeInSentence: Int, replaceBefore: Int,
                        after: [String]) -> BridgeDisplay {
        let inSentence = Array(before.suffix(max(0, min(beforeInSentence, before.count))))
        let kept = Array(inSentence.dropLast(replaceBefore).suffix(max(0, Tuning.speakBridgeDisplayKeptWords)))
        return BridgeDisplay(kept: kept, fragment: fragment, next: after.first)
    }
}

// MARK: - The request's context

/// The target-language context of a native span (§1.6): at most
/// `Tuning.speakBridgeBeforeWords` target words before it, from its own sentence and
/// the one before, and at most `Tuning.speakBridgeAfterWords` after it, from its own sentence.
nonisolated struct BridgeContext: Hashable, Sendable {
    let before: [String]
    /// How many of `before` are in the span's own sentence.
    let beforeInSentence: Int
    let after: [String]
    let span: String

    static func make(words: [SpokenWord], sentences: [SpeakWordRange], span: SpeakWordRange) -> BridgeContext? {
        guard span.first >= 0, span.last < words.count else { return nil }
        let own = sentences.first { $0.contains(span.first) } ?? SpeakWordRange(0, words.count - 1)
        guard own.first >= 0, own.last < words.count, own.contains(span.last) else { return nil }
        let previous = sentences.last { $0.first >= 0 && $0.last < own.first }
        let lowest = previous?.first ?? own.first
        let earlier = words[lowest..<span.first].filter { $0.lang == .target }
        let before = Array(earlier.suffix(max(0, Tuning.speakBridgeBeforeWords)))
        let inSentence = before.filter { $0.index >= own.first }.count
        let afterWords: [SpokenWord] = span.last + 1 <= own.last
            ? Array(words[(span.last + 1)...own.last].prefix { $0.lang == .target }.prefix(max(0, Tuning.speakBridgeAfterWords)))
            : []
        return BridgeContext(before: before.map(\.text), beforeInSentence: inSentence,
                             after: afterWords.map(\.text),
                             span: words[span.first...span.last].map(\.text).joined(separator: " "))
    }

    /// The `bridge` request for this context.
    func request(sessionId: String, language: String, nativeLanguage: String, level: CEFRLevel,
                 learningLemmaIds: [Int], register: String?, checkTarget: Bool) -> BridgeRequest {
        BridgeRequest(sessionId: sessionId, language: language, nativeLanguage: nativeLanguage, level: level,
                      span: span, before: before.joined(separator: " "), after: after.joined(separator: " "),
                      learningLemmaIds: Array(learningLemmaIds.prefix(FeedContract.maxLearningLemmas)), register: register, checkTarget: checkTarget)
    }
}
