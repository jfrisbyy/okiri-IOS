//
//  KidsSpeechMatcher.swift
//  OkiriKids
//
//  Lenient, closed-set matching of an ON-DEVICE transcript to the answer(s) a game expects
//  (docs/okiri-kids-spec.md §5.8). Children's voices are higher and less steady and recognisers are
//  trained mostly on adults, so near misses count. The result is three-valued and never a number:
//  the views say "Yes!", "So close — listen again…" or "Great try! Listen again…". No score is ever
//  computed for display, stored or sent anywhere; the transcript itself is dropped by the caller.
//
//  Normalising: lowercase, fold diacritics, apostrophes to spaces, strip punctuation, collapse
//  spaces, drop one leading article (le / la / les / l' / un / une / des). A word's `accepted`
//  forms are extra expected answers.
//
//  Accepting, in order: exact; the expected words appear as a whole-word run inside the transcript
//  ("c'est le chat" ⊇ "chat"); or a small edit distance (scaled by length, KidsTuning) against the
//  whole transcript or any same-length run of its words.
//

import Foundation

nonisolated enum KidsSpeechMatch: String, Hashable, Sendable {
    case match
    case close
    case noMatch
}

nonisolated enum KidsSpeechMatcher {
    /// Match a transcript (or the recogniser's alternatives) against a word's target and accepted forms.
    static func match(transcripts: [String], word: KidsWord) -> KidsSpeechMatch {
        match(transcripts: transcripts, expected: [word.target] + word.accepted)
    }

    static func match(transcript: String, word: KidsWord) -> KidsSpeechMatch {
        match(transcripts: [transcript], expected: [word.target] + word.accepted)
    }

    static func match(transcript: String, expected: [String]) -> KidsSpeechMatch {
        match(transcripts: [transcript], expected: expected)
    }

    /// The best result over every transcript alternative and every expected form.
    static func match(transcripts: [String], expected: [String]) -> KidsSpeechMatch {
        var best = KidsSpeechMatch.noMatch
        for t in transcripts {
            for e in expected {
                switch single(t, e) {
                case .match: return .match
                case .close: best = .close
                case .noMatch: break
                }
            }
        }
        return best
    }

    /// Lowercased, diacritics folded, punctuation stripped, one leading article dropped.
    static func normalise(_ s: String) -> String {
        tokens(s).joined(separator: " ")
    }

    // MARK: - Internals

    static func tokens(_ s: String) -> [String] {
        let decomposed = s.lowercased().decomposedStringWithCanonicalMapping
        var cleaned = String.UnicodeScalarView()
        for scalar in decomposed.unicodeScalars {
            switch scalar.properties.generalCategory {
            case .nonspacingMark, .spacingMark, .enclosingMark:
                continue     // the accent of a folded letter
            default:
                if scalar.properties.isAlphabetic || ("0"..."9").contains(scalar) {
                    cleaned.append(scalar)
                } else {
                    cleaned.append(" ")   // apostrophes, hyphens, punctuation
                }
            }
        }
        var words = String(cleaned).split(separator: " ").map(String.init)
        if words.count > 1, KidsTuning.speechDroppedArticles.contains(words[0]) {
            words.removeFirst()
        }
        return words
    }

    private static func single(_ transcript: String, _ expected: String) -> KidsSpeechMatch {
        let t = tokens(transcript)
        let e = tokens(expected)
        guard !t.isEmpty, !e.isEmpty else { return .noMatch }
        let tJoined = t.joined(separator: " ")
        let eJoined = e.joined(separator: " ")
        if tJoined == eJoined { return .match }
        if t.count >= e.count {
            for start in 0...(t.count - e.count) where Array(t[start..<(start + e.count)]) == e {
                return .match
            }
        }
        let tolerance = KidsTuning.speechTolerance(length: eJoined.count)
        var bestDistance = editDistance(tJoined, eJoined)
        if t.count > e.count {
            for start in 0...(t.count - e.count) {
                let window = t[start..<(start + e.count)].joined(separator: " ")
                bestDistance = min(bestDistance, editDistance(window, eJoined))
            }
        }
        if bestDistance <= tolerance.match { return .match }
        if bestDistance <= tolerance.close { return .close }
        return .noMatch
    }

    /// Levenshtein distance over characters.
    static func editDistance(_ a: String, _ b: String) -> Int {
        let a = Array(a), b = Array(b)
        if a.isEmpty { return b.count }
        if b.isEmpty { return a.count }
        var previous = Array(0...b.count)
        var current = [Int](repeating: 0, count: b.count + 1)
        for i in 1...a.count {
            current[0] = i
            for j in 1...b.count {
                let cost = a[i - 1] == b[j - 1] ? 0 : 1
                current[j] = Swift.min(previous[j] + 1, current[j - 1] + 1, previous[j - 1] + cost)
            }
            swap(&previous, &current)
        }
        return previous[b.count]
    }
}
