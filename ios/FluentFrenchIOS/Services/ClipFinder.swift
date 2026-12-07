//
//  ClipFinder.swift
//  FluentFrenchIOS
//
//  Picks the most watchable window of a long video from its transcript, for a
//  For You clip card. Pure: segments and a duration in, a `ClipWindow` out.
//
//  A window qualifies when it
//   • lasts between `Tuning.feedClipMinSeconds` and `Tuning.feedClipMaxSeconds`;
//   • starts at a sentence start and ends on sentence-end punctuation;
//   • starts after the intro (`feedClipIntroSkipSeconds` / `…Fraction`) and ends
//     before the outro (`feedClipOutroSkipSeconds`);
//   • keeps speech density inside the readable words-per-second band.
//  Qualifying windows are scored on density (closest to the middle of the band),
//  length (closest to `feedClipTargetSeconds`) and a capped bonus for "?" and
//  "!" as a reaction proxy. Auto-generated captions often carry no punctuation at
//  all, so when no window qualifies strictly the search runs again on plain
//  caption-line boundaries. With no usable transcript the window is a fixed
//  fraction into the video (`feedClipFallbackStartFraction`).
//

import Foundation

nonisolated enum ClipFinder {
    /// How a window was chosen (tests and diagnostics).
    enum Method: Equatable, Sendable {
        /// Sentence start to sentence end.
        case sentences
        /// Caption-line boundaries (the transcript had no usable punctuation).
        case captionLines
        /// No usable transcript: a fixed fraction into the video.
        case fallback
    }

    struct Choice: Equatable, Sendable {
        let window: ClipWindow
        let method: Method
    }

    /// The best window for a video of `durationSeconds` (0 = unknown) with this transcript.
    static func bestWindow(segments: [TranscriptSegment], durationSeconds: Int) -> ClipWindow {
        choose(segments: segments, durationSeconds: durationSeconds).window
    }

    /// `bestWindow` with the method that produced it.
    static func choose(segments: [TranscriptSegment], durationSeconds: Int) -> Choice {
        let lines = segments
            .filter { !$0.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && $0.start.isFinite && $0.duration.isFinite }
            .sorted { $0.start < $1.start }
        guard !lines.isEmpty else {
            return Choice(window: fallbackWindow(durationSeconds: durationSeconds), method: .fallback)
        }
        let lastEnd = lines.map { $0.start + max(0, $0.duration) }.max() ?? 0
        let duration = durationSeconds > 0 ? Double(durationSeconds) : lastEnd
        if let strict = search(lines, duration: duration, sentenceBounded: true) {
            return Choice(window: strict, method: .sentences)
        }
        if let relaxed = search(lines, duration: duration, sentenceBounded: false) {
            return Choice(window: relaxed, method: .captionLines)
        }
        return Choice(window: fallbackWindow(durationSeconds: Int(duration.rounded())), method: .fallback)
    }

    /// A target-length window `feedClipFallbackStartFraction` into the video;
    /// the whole video when it is shorter than the minimum clip.
    static func fallbackWindow(durationSeconds: Int) -> ClipWindow {
        let target = Tuning.feedClipTargetSeconds
        guard durationSeconds > 0 else { return ClipWindow(start: 0, end: target) }
        let duration = Double(durationSeconds)
        guard duration > Tuning.feedClipMinSeconds else { return ClipWindow(start: 0, end: duration) }
        let length = min(target, duration)
        let start = min(duration * Tuning.feedClipFallbackStartFraction, duration - length)
        return ClipWindow(start: max(0, start), end: max(0, start) + length)
    }

    // MARK: - Rules

    /// Sentence-end punctuation (closing quotes and brackets may follow it).
    static func endsSentence(_ text: String) -> Bool {
        var trimmed = Substring(text.trimmingCharacters(in: .whitespacesAndNewlines))
        while let last = trimmed.last, closers.contains(last) { trimmed = trimmed.dropLast() }
        trimmed = Substring(trimmed.trimmingCharacters(in: .whitespaces))
        guard let last = trimmed.last else { return false }
        return enders.contains(last)
    }

    /// A line starts a sentence when the line before it ended one (the first line
    /// always does) and it opens on an upper-case letter, a digit, a dash or a quote.
    static func startsSentence(_ text: String, after previous: String?) -> Bool {
        if let previous, !endsSentence(previous) { return false }
        guard let first = text.trimmingCharacters(in: .whitespacesAndNewlines).first else { return false }
        return first.isUppercase || first.isNumber || openers.contains(first)
    }

    /// Words in a line (whitespace-separated tokens holding a letter or digit).
    static func wordCount(_ text: String) -> Int {
        text.split(whereSeparator: { $0.isWhitespace })
            .filter { token in token.contains { $0.isLetter || $0.isNumber } }
            .count
    }

    /// "?" and "!" in a line, the reaction proxy.
    static func reactionMarks(_ text: String) -> Int {
        text.filter { $0 == "?" || $0 == "!" }.count
    }

    private static let enders: Set<Character> = [".", "!", "?", "…"]
    private static let closers: Set<Character> = ["\"", "»", "”", "’", ")", "]"]
    private static let openers: Set<Character> = ["\"", "«", "“", "-", "–", "—", "¿", "¡"]

    // MARK: - Search

    private static func search(_ lines: [TranscriptSegment], duration: Double, sentenceBounded: Bool) -> ClipWindow? {
        let introSkip = max(Tuning.feedClipIntroSkipSeconds, duration * Tuning.feedClipIntroSkipFraction)
        let latestEnd = duration - Tuning.feedClipOutroSkipSeconds
        let words = lines.map { wordCount($0.text) }
        let marks = lines.map { reactionMarks($0.text) }
        var best: (window: ClipWindow, score: Double)? = nil

        for i in lines.indices {
            let start = lines[i].start
            guard start >= introSkip else { continue }
            if sentenceBounded && !startsSentence(lines[i].text, after: i > 0 ? lines[i - 1].text : nil) { continue }
            var wordTotal = 0
            var markTotal = 0
            for j in i..<lines.count {
                wordTotal += words[j]
                markTotal += marks[j]
                let end = lines[j].start + max(0, lines[j].duration)
                let length = end - start
                if length > Tuning.feedClipMaxSeconds { break }
                if end > latestEnd { break }
                guard length >= Tuning.feedClipMinSeconds else { continue }
                if sentenceBounded && !endsSentence(lines[j].text) { continue }
                let density = Double(wordTotal) / length
                guard density >= Tuning.feedClipMinWordsPerSecond, density <= Tuning.feedClipMaxWordsPerSecond else { continue }
                let s = score(length: length, density: density, reactionMarks: markTotal)
                if let current = best, s <= current.score + scoreEpsilon { continue }
                best = (ClipWindow(start: start, end: end), s)
            }
        }
        return best?.window
    }

    /// Ties within this keep the earlier window.
    private static let scoreEpsilon = 1e-9

    /// Higher is better: density near the middle of the readable band, length
    /// near the target, plus the capped reaction bonus.
    static func score(length: Double, density: Double, reactionMarks: Int) -> Double {
        let low = Tuning.feedClipMinWordsPerSecond
        let high = Tuning.feedClipMaxWordsPerSecond
        let mid = (low + high) / 2
        let halfBand = max((high - low) / 2, .ulpOfOne)
        let densityPenalty = abs(density - mid) / halfBand * Tuning.feedClipDensityWeight
        let target = max(Tuning.feedClipTargetSeconds, .ulpOfOne)
        let lengthPenalty = abs(length - target) / target * Tuning.feedClipLengthWeight
        let reaction = min(Tuning.feedClipReactionBonusCap, Double(reactionMarks) * Tuning.feedClipReactionBonus)
        return 1 - densityPenalty - lengthPenalty + reaction
    }
}
