//
//  BridgePickerTests.swift
//  FluentFrenchIOSTests
//
//  SE-1: the bridge picker (§1.6). The phone picks the server's candidate whose
//  lemmas the learner knows best (learning lemmas count half, ties by order), so
//  the known-word set never leaves the device; `replaceBefore` is clamped to 0–2
//  and never reaches past the current sentence; the display is built on the phone.
//  Runs for French and the synthetic "xx". Placeholder tokens only.
//

import Foundation
import Testing
@testable import FluentFrenchIOS

@MainActor
struct BridgePickerTests {
    private func candidate(_ fragment: String, _ lemmas: [Int], replace: Int = 0) -> BridgeCandidate {
        BridgeCandidate(replaceBefore: replace, fragment: fragment, lex: SpeakLex(lemmaIds: lemmas, bands: lemmas.map { _ in 2 }))
    }

    private func known(_ ids: Set<Int>) -> (Int, Int) -> Double {
        { id, _ in ids.contains(id) ? 0.9 : 0.1 }
    }

    @Test func thePickerPrefersHigherKnownCoverageAndBreaksTiesByOrder() {
        let response = BridgeResponse(aside: false, isTargetWord: false,
                                      candidates: [candidate("a0 a1", [1, 2]), candidate("b0", [3])])
        let pick = BridgePicker.pick(response, before: ["w0", "w1"], beforeInSentence: 2, after: ["w5"], learning: [],
                                     knownProbability: known([3]))
        #expect(pick?.candidate.fragment == "b0")
        #expect(pick?.coverage == 1)
        let tie = BridgePicker.pick(response, before: [], beforeInSentence: 0, after: [], learning: [], knownProbability: known([]))
        #expect(tie?.order == 0, "equal coverage: the plainest (first) wins")
    }

    @Test func learningLemmasCountHalf() {
        let c = candidate("a0 a1", [1, 2])
        #expect(BridgePicker.coverage(c, learning: [2], knownProbability: known([1])) == (1 + Tuning.speakBridgeLearningLemmaCredit) / 2)
        #expect(BridgePicker.coverage(BridgeCandidate(replaceBefore: 0, fragment: "x", lex: nil), learning: [], knownProbability: known([])) == 0)
    }

    @Test func anAsideOrATargetWordShowsNothing() {
        let c = [candidate("a0", [1])]
        #expect(BridgePicker.pick(BridgeResponse(aside: true, isTargetWord: false, candidates: c), before: [], beforeInSentence: 0,
                                  after: [], learning: [], knownProbability: known([1])) == nil)
        #expect(BridgePicker.pick(BridgeResponse(aside: false, isTargetWord: true, candidates: c), before: [], beforeInSentence: 0,
                                  after: [], learning: [], knownProbability: known([1])) == nil)
        #expect(BridgePicker.pick(BridgeResponse(aside: false, isTargetWord: false, candidates: [candidate("  ", [1])]), before: [],
                                  beforeInSentence: 0, after: [], learning: [], knownProbability: known([1])) == nil)
    }

    @Test func replaceBeforeIsClampedAndNeverReachesPastTheSentence() {
        #expect(BridgePicker.clampedReplaceBefore(5, before: 6, beforeInSentence: 6) == Tuning.speakBridgeMaxReplaceBefore)
        #expect(BridgePicker.clampedReplaceBefore(-1, before: 6, beforeInSentence: 6) == 0)
        #expect(BridgePicker.clampedReplaceBefore(2, before: 6, beforeInSentence: 1) == 1, "only one word of this sentence precedes the span")
        #expect(BridgePicker.clampedReplaceBefore(2, before: 6, beforeInSentence: 0) == 0)
    }

    @Test func theDisplayKeepsContextFromTheSentenceAndTheFirstWordAfter() {
        let response = BridgeResponse(aside: false, isTargetWord: false, candidates: [candidate("f0 f1", [1], replace: 1)])
        let pick = BridgePicker.pick(response, before: ["p0", "w0", "w1", "w2"], beforeInSentence: 3, after: ["w4", "w5"],
                                     learning: [], knownProbability: known([1]))
        #expect(pick?.replaceBefore == 1)
        #expect(pick?.display == BridgeDisplay(kept: ["w1"], fragment: "f0 f1", next: "w4"))
    }

    @Test func theRequestContextTakesTargetWordsFromThisSentenceAndTheOneBefore() {
        for config in TargetLanguageConfig.testRuns {
            // Sentence 0: w0…w14 ; sentence 1: w15 w16 n17 n18 w19 w20 w21 w22.
            var specs: [(String, SpokenLanguageTag)] = SpeakFixtures.targetWords(15)
            specs += [("w15", .target), ("w16", .target), ("n17", .native), ("n18", .native),
                      ("w19", .target), ("w20", .target), ("w21", .target), ("w22", .target)]
            let words = SpeakFixtures.words(specs)
            let sentences = [SpeakWordRange(0, 14), SpeakWordRange(15, 22)]
            let context = BridgeContext.make(words: words, sentences: sentences, span: SpeakWordRange(17, 18))
            #expect(context?.before.count == Tuning.speakBridgeBeforeWords)
            #expect(context?.before.last == "w16")
            #expect(context?.beforeInSentence == 2)
            #expect(context?.after == Array(["w19", "w20", "w21"].prefix(Tuning.speakBridgeAfterWords)))
            #expect(context?.span == "n17 n18")
            let request = context?.request(sessionId: "s", language: config.code, nativeLanguage: "en", level: .A2,
                                           learningLemmaIds: Array(0..<30), register: nil, checkTarget: false)
            #expect(request?.mode == "bridge")
            #expect(request?.learningLemmaIds.count == 20, "the ≤ 20 learning ids, never the known set")
            #expect(request?.language == config.code)
        }
    }
}
