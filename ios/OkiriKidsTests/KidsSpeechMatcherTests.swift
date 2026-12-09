//
//  KidsSpeechMatcherTests.swift
//  OkiriKidsTests
//
//  Lenient closed-set matching: normalising (case, accents, punctuation, leading articles), accepted
//  forms, containment, edit distance scaled by length, three-valued result with no score.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsSpeechMatcherTests {
    private typealias F = KidsFixtures

    @Test func normalisingFoldsCaseAccentsPunctuationAndArticles() {
        #expect(KidsSpeechMatcher.normalise("Le Chat !") == "chat")
        #expect(KidsSpeechMatcher.normalise("l'écureuil") == "ecureuil")
        #expect(KidsSpeechMatcher.normalise("L’Été") == "ete", "curly apostrophe too")
        #expect(KidsSpeechMatcher.normalise("  des   w1, w2. ") == "w1 w2")
        #expect(KidsSpeechMatcher.normalise("la") == "la", "a lone article is kept")
        #expect(KidsSpeechMatcher.normalise("Ça") == "ca")
        #expect(KidsSpeechMatcher.normalise("w1 le w2") == "w1 le w2", "only a LEADING article is dropped")
    }

    @Test func exactAndArticleFreeAnswersMatch() {
        #expect(KidsSpeechMatcher.match(transcript: "le chat", word: F.chat) == .match)
        #expect(KidsSpeechMatcher.match(transcript: "chat", word: F.chat) == .match)
        #expect(KidsSpeechMatcher.match(transcript: "Un chat.", word: F.chat) == .match)
        #expect(KidsSpeechMatcher.match(transcript: "ROUGE", word: F.rouge) == .match)
    }

    @Test func acceptedFormsCount() {
        let w = KidsFixtures.word("x", "w1", "placeholder", "1️⃣", "things", accepted: ["w9 form"])
        #expect(KidsSpeechMatcher.match(transcript: "w9 form", word: w) == .match)
        #expect(KidsSpeechMatcher.match(transcript: "w1", expected: ["zz", "w1"]) == .match)
    }

    @Test func containedAnswersMatch() {
        #expect(KidsSpeechMatcher.match(transcript: "c'est le chat", word: F.chat) == .match)
        #expect(KidsSpeechMatcher.match(transcript: "um rouge um", word: F.rouge) == .match)
        #expect(KidsSpeechMatcher.match(transcript: "chaton", word: F.chat) != .match, "containment is whole words only")
    }

    @Test func nearMissesAreScaledByLength() {
        #expect(KidsSpeechMatcher.match(transcript: "rouje", word: F.rouge) == .match, "one letter off a 5-letter word")
        #expect(KidsSpeechMatcher.match(transcript: "ruje", word: F.rouge) == .close)
        #expect(KidsSpeechMatcher.match(transcript: "blé", word: F.bleu) == .match, "bleu → ble: one edit")
        #expect(KidsSpeechMatcher.match(transcript: "chap", word: F.chat) == .match, "4 letters allow one edit")
        #expect(KidsSpeechMatcher.match(transcript: "ab", expected: ["ac"]) == .close, "short answers must be exact to match")
        #expect(KidsSpeechMatcher.match(transcript: "le chien", word: F.chat) == .noMatch)
        #expect(KidsSpeechMatcher.match(transcript: "il y a un chap ici", word: F.chat) == .match, "a near miss inside a phrase")
    }

    @Test func emptyOrJunkIsNoMatch() {
        #expect(KidsSpeechMatcher.match(transcript: "", word: F.chat) == .noMatch)
        #expect(KidsSpeechMatcher.match(transcript: "?!", word: F.chat) == .noMatch)
        #expect(KidsSpeechMatcher.match(transcript: "zzzzzz", word: F.rouge) == .noMatch)
    }

    @Test func theBestAlternativeWins() {
        #expect(KidsSpeechMatcher.match(transcripts: ["zzz", "ruje", "rouge"], word: F.rouge) == .match)
        #expect(KidsSpeechMatcher.match(transcripts: ["zzz", "ruje"], word: F.rouge) == .close)
        #expect(KidsSpeechMatcher.match(transcripts: [], word: F.rouge) == .noMatch)
    }

    @Test func editDistanceIsLevenshtein() {
        #expect(KidsSpeechMatcher.editDistance("kitten", "sitting") == 3)
        #expect(KidsSpeechMatcher.editDistance("", "abc") == 3)
        #expect(KidsSpeechMatcher.editDistance("abc", "abc") == 0)
    }

    @Test func toleranceGrowsWithLength() {
        var last = (match: -1, close: -1)
        for n in [1, 3, 4, 6, 7, 10, 11, 20] {
            let t = KidsTuning.speechTolerance(length: n)
            #expect(t.match < t.close)
            #expect(t.match >= last.match && t.close >= last.close)
            last = t
        }
    }
}
