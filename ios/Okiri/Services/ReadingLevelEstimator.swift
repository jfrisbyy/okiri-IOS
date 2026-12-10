//
//  ReadingLevelEstimator.swift
//  Okiri
//
//  A rough CEFR band for an un-graded French text (live headlines), from mean
//  sentence length and the share of long words. It is an ESTIMATE and every
//  surface that shows it says so ("≈ B1"); curated pieces carry an authored
//  level and never go through here. Thresholds live in `Tuning`.
//

import Foundation

nonisolated enum ReadingLevelEstimator {
    /// Estimate the band of a body text. Empty or near-empty text reads as B1 —
    /// the typical register of a news paragraph — rather than pretending to know.
    static func estimate(_ text: String) -> CEFRLevel {
        let sentences = SentenceExtractor.sentences(in: text)
        let words = sentences.flatMap { readingWords(in: $0) }
        guard !sentences.isEmpty, words.count >= 6 else { return .B1 }

        let wordsPerSentence = Double(words.count) / Double(sentences.count)
        var band: CEFRLevel
        switch wordsPerSentence {
        case ..<Tuning.readabilityA2WordsPerSentence: band = .A1
        case ..<Tuning.readabilityB1WordsPerSentence: band = .A2
        case ..<Tuning.readabilityB2WordsPerSentence: band = .B1
        default: band = .B2
        }

        let longShare = Double(words.filter { $0.count >= Tuning.readabilityLongWordLength }.count) / Double(words.count)
        if longShare >= Tuning.readabilityLongWordShare, let up = next(after: band) {
            band = up
        }
        return band
    }

    /// The band of a live article. The HEADLINE is deliberately left out: a
    /// headline carries no terminal punctuation, so joining it to the body adds
    /// its words to the first sentence without adding a sentence and inflates
    /// mean sentence length by roughly (title words) / (sentence count) — enough
    /// to push a typical feed item a band up (read-7-2). The body is what the
    /// reader shows; the summary is only used when there is no body.
    static func estimateArticle(summary: String, body: String) -> CEFRLevel {
        let text = body.trimmingCharacters(in: .whitespacesAndNewlines)
        return estimate(text.isEmpty ? summary : text)
    }

    /// The words of a sentence as a reader counts them. `SentenceExtractor.tokens` splits at
    /// the apostrophe so "eau" matches inside "l'eau"; for words per sentence that counts every
    /// French elision ("l'homme", "j'ai", "qu'il") as two, inflating the mean by 5-10% (engine
    /// audit C14). Here an elision is ONE word, measured by the word it elides into.
    static func readingWords(in sentence: String) -> [String] {
        sentence
            .replacingOccurrences(of: "’", with: "'")
            .split(whereSeparator: { $0.isWhitespace })
            .compactMap { chunk -> String? in
                let parts = chunk.split(separator: "'", omittingEmptySubsequences: true)
                    .map { SentenceExtractor.fold(String($0).trimmingCharacters(in: SentenceExtractor.edgePunctuation)) }
                    .filter { !$0.isEmpty }
                guard let last = parts.last else { return nil }
                guard parts.count > 1 else { return last }
                // "l'", "j'", "qu'", "jusqu'": the clitic is not the word. Anything longer
                // ("aujourd'hui") is one lexical word, kept whole.
                let clitics: Set<String> = ["qu", "jusqu", "lorsqu", "puisqu", "quoiqu"]
                let head = parts[0]
                return head.count <= 1 || clitics.contains(head) ? last : parts.joined()
            }
    }

    private static func next(after level: CEFRLevel) -> CEFRLevel? {
        let all = CEFRLevel.allCases
        guard let i = all.firstIndex(of: level), i + 1 < all.count else { return nil }
        return all[i + 1]
    }
}
