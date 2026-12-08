//
//  SpeakTestSupport.swift
//  FluentFrenchIOSTests
//
//  Builders for the speaking-engine suites (wave 2). Placeholder tokens unless a
//  test is about a language's own rules (the phonetic key), where the words come
//  from the design document's examples.
//

import Foundation
@testable import FluentFrenchIOS

nonisolated enum SpeakFixtures {
    static let start = Date(timeIntervalSince1970: 1_800_000_000)

    /// Words from (text, tag) pairs, `step` seconds apart, at one confidence.
    static func words(_ specs: [(String, SpokenLanguageTag)], confidence: Double? = 0.95, start: Double = 0,
                      step: Double = 0.4, state: SpokenWordState = .final) -> [SpokenWord] {
        specs.enumerated().map { i, spec in
            SpokenWord(index: i, text: spec.0, start: start + Double(i) * step, end: start + Double(i) * step + step * 0.9,
                       confidence: confidence, lang: spec.1, state: state)
        }
    }

    /// `n` target words "w0"… then whatever follows.
    static func targetWords(_ n: Int, prefix: String = "w") -> [(String, SpokenLanguageTag)] {
        (0..<n).map { ("\(prefix)\($0)", .target) }
    }

    /// A session over some words, with sentences of `sentenceLength` words.
    static func session(_ words: [SpokenWord], language: String = "fr", level: CEFRLevel = .A2, mode: SpeakMode = .speech,
                        id: String = "s-1", sentenceLength: Int = 10, bridges: [ShownBridge] = [],
                        audioSeconds: Double? = 120) -> SpeakSession {
        var sentences: [SpeakWordRange] = []
        var i = 0
        while i < words.count {
            sentences.append(SpeakWordRange(i, min(words.count - 1, i + sentenceLength - 1)))
            i += sentenceLength
        }
        return SpeakSession(id: id, language: language, nativeLanguage: "en", level: level, mode: mode,
                            activity: .journal, route: .ownPipelineLive, startedAt: start, words: words,
                            sentences: sentences, bridges: bridges, audioSeconds: audioSeconds)
    }

    /// A session whose words are given as text (each word target, confident) followed by
    /// enough filler target words to clear the evidence floor.
    static func spoken(_ text: String, language: String = "fr", mode: SpeakMode = .speech, confidence: Double = 0.95,
                       padTo: Int = 40, sentenceLength: Int = 10, bridges: [ShownBridge] = [], id: String = "s-1",
                       level: CEFRLevel = .A2) -> SpeakSession {
        var specs: [(String, SpokenLanguageTag)] = text.split(separator: " ").map { (String($0), .target) }
        while specs.count < padTo { specs.append(("p\(specs.count)", .target)) }
        return session(words(specs, confidence: confidence), language: language, level: level, mode: mode, id: id,
                       sentenceLength: sentenceLength, bridges: bridges)
    }

    static func issue(_ type: SpeakIssueType = .grammar, at range: SpeakWordRange, said: String, better: String,
                      conceptId: String? = "c-a", audible: Bool = true, confidence: Double = 0.9,
                      severity: SpeakSeverity = .noticeable) -> SpeakIssue {
        SpeakIssue(type: type, range: range, said: said, better: better, meaning: nil, explanation: nil,
                   conceptId: conceptId, audible: audible, severity: severity, confidence: confidence)
    }

    static func info(_ id: String, level: CEFRLevel = .A1, category: GapCategory = .grammar,
                     mastered: Bool = false, teachable: Bool = true) -> SpeakConceptInfo {
        SpeakConceptInfo(id: id, level: level, category: category, provenMastered: mastered, teachable: teachable)
    }

    static func context(_ session: SpeakSession, key: any PhoneticKeying = IdentityPhoneticKey(),
                        concepts: [SpeakConceptInfo] = [info("c-a")], level: CEFRLevel = .A2,
                        declaredRegister: Bool = false) -> SpeechGuardContext {
        SpeechGuardContext(session: session, key: key, learnerLevel: level,
                           concepts: Dictionary(uniqueKeysWithValues: concepts.map { ($0.id, $0) }),
                           promptDeclaresRegister: declaredRegister)
    }

    /// The phonetic key of a test language: French's own rules, identity for the synthetic language.
    static func key(for config: TargetLanguageConfig) -> any PhoneticKeying { PhoneticKeys.key(for: config) }
}

/// A span detector that answers from a table (tests).
nonisolated final class StubSpanDetector: CodeSwitchSpanDetector, @unchecked Sendable {
    let spans: [DetectedSpan]
    private(set) var calls = 0
    init(_ spans: [DetectedSpan]) { self.spans = spans }
    func detectSpans(_ request: SpanDetectionRequest) async -> SpanDetectionResponse? {
        calls += 1
        let ids = Set(request.words.map(\.i))
        return SpanDetectionResponse(spans: spans.filter { ids.contains($0.range.first) })
    }
}
