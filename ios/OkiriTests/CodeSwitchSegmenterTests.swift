//
//  CodeSwitchSegmenterTests.swift
//  OkiriTests
//
//  SE-1: transcript-level code-switch segmentation for ANY language (pass 3, 8
//  December 2026). Recogniser tags (a code-switching recogniser), language ID over
//  the transcript's words (character n-grams and word lists the caller supplies),
//  and LLM span detection (an interface, validated by echo). Covered: the design's
//  rules (islands, fillers, names, loanwords, the silence end), Swahili with English
//  mixed in from a monolingual transcript, and a synthetic language pair, so
//  nothing assumes French.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct CodeSwitchSegmenterTests {
    private typealias W = (String, SpokenLanguageTag)

    private func runs(_ spans: [CodeSwitchSpan]) -> [String] {
        spans.map { "\($0.lang.rawValue)\($0.range.first)-\($0.range.last)" }
    }

    // MARK: Rules over recogniser tags

    @Test func targetNativeTargetMakesThreeRunsAndTheNativeRunIsEnded() {
        let words = SpeakFixtures.words([("w0", .target), ("w1", .target), ("w2", .target), ("n3", .native), ("n4", .native),
                                         ("w5", .target), ("w6", .target)])
        let spans = CodeSwitchSegmenter.segment(words: words, options: .init(tagsAreEvidence: true))
        #expect(runs(spans) == ["t0-2", "n3-4", "t5-6"])
        #expect(spans[1].ended, "a target word follows the native run")
        #expect(spans[1].checkTarget, "a two-word native run may be a loanword")
        #expect(!spans[2].ended, "the last run waits for more speech")
    }

    @Test func aOneWordIslandBetweenLongerRunsIsUnsure() {
        let words = SpeakFixtures.words([("w0", .target), ("w1", .target), ("n2", .native), ("w3", .target), ("w4", .target)])
        let spans = CodeSwitchSegmenter.segment(words: words, options: .init(tagsAreEvidence: true))
        #expect(runs(spans) == ["t0-1", "u2-2", "t3-4"])
        #expect(spans[1].checkTarget, "the lexicon check resolves it")
        // With a one-word neighbour the island is a real switch.
        let short = SpeakFixtures.words([("w0", .target), ("n1", .native), ("w2", .target), ("w3", .target)])
        #expect(runs(CodeSwitchSegmenter.segment(words: short, options: .init(tagsAreEvidence: true))) == ["t0-0", "n1-1", "t2-3"])
    }

    @Test func aFillerNeverFormsARunAndNamesBelongToTheirRun() {
        let words = SpeakFixtures.words([("w0", .target), ("w1", .target), ("um", .native), ("w3", .target),
                                         ("Kofi", .native), ("w5", .target)])
        let options = CodeSwitchSegmenter.Options(tagsAreEvidence: true, fillers: ["um"], names: ["kofi"])
        #expect(runs(CodeSwitchSegmenter.segment(words: words, options: options)) == ["t0-5"])
    }

    @Test func metaTalkStaysInsideTheNativeRun() {
        // "… how do you say … <word> …": the remark and the word are one native run.
        let words = SpeakFixtures.words([("w0", .target), ("w1", .target), ("how", .native), ("do", .native), ("you", .native),
                                         ("say", .native), ("n6", .native), ("w7", .target), ("w8", .target)])
        let spans = CodeSwitchSegmenter.segment(words: words, options: .init(tagsAreEvidence: true))
        #expect(runs(spans) == ["t0-1", "n2-6", "t7-8"])
        #expect(!spans[1].checkTarget)
    }

    @Test func silenceEndsTheLastRun() {
        let words = SpeakFixtures.words([("w0", .target), ("w1", .target), ("n2", .native), ("n3", .native)], step: 0.4)
        let lastEnd = words[3].end
        let early = CodeSwitchSegmenter.segment(words: words, options: .init(tagsAreEvidence: true, clock: lastEnd + 0.3))
        #expect(early.last?.ended == false)
        let late = CodeSwitchSegmenter.segment(words: words,
                                               options: .init(tagsAreEvidence: true, clock: lastEnd + Tuning.speakSpanEndSilenceMs / 1000))
        #expect(late.last?.ended == true)
        #expect(CodeSwitchSegmenter.segment(words: words, options: .init(tagsAreEvidence: true, sessionEnded: true)).last?.ended == true)
    }

    // MARK: Language ID over a transcript (any language)

    /// Swahili with English mixed in, from a MONOLINGUAL transcript (every word tagged
    /// target): the language ID over the words finds the English span. The word lists
    /// stand in for frequency data (the server lexicon, the speech worker's lexicons).
    @Test func swahiliWithEnglishMixedInIsFoundFromTheTranscript() {
        let swahili: [(String, Int)] = [("ninataka", 40), ("kwenda", 60), ("sokoni", 20), ("leo", 80), ("na", 300), ("rafiki", 30),
                                        ("yangu", 90), ("kununua", 25), ("chakula", 35), ("kesho", 40), ("nyumbani", 30),
                                        ("tutakula", 10), ("pamoja", 25), ("asubuhi", 20), ("mama", 50), ("kwa", 200), ("ya", 250)]
        let english: [(String, Int)] = [("the", 900), ("and", 600), ("hardware", 5), ("store", 40), ("market", 30), ("want", 80),
                                        ("going", 70), ("shopping", 20), ("with", 300), ("friend", 40), ("tomorrow", 30),
                                        ("something", 50), ("thing", 60), ("this", 400), ("that", 450)]
        let lid = TranscriptLanguageID(targetWords: swahili, nativeWords: english)
        let words = SpeakFixtures.words([("ninataka", .target), ("kwenda", .target), ("the", .target), ("hardware", .target),
                                         ("store", .target), ("leo", .target), ("na", .target), ("rafiki", .target), ("yangu", .target)])
        let spans = CodeSwitchSegmenter.segment(words: words, options: .init(tagsAreEvidence: false), languageID: lid)
        #expect(runs(spans) == ["t0-1", "n2-4", "t5-8"])
        // Unseen words are decided by their spelling, not only by the lists.
        #expect(lid.label("shoppingcart") == .native)
        #expect((lid.margin("tunakwenda") ?? 0) < 0, "leans to the target language")
        #expect(lid.label("42") == nil, "no letters: no evidence")
    }

    /// The same machinery for a synthetic pair with nothing in common with any real
    /// language: CV syllables against consonant clusters.
    @Test func aSyntheticLanguagePairSegmentsTheSameWay() {
        let syllables = ["ka", "lo", "mi", "tu", "ne", "si", "ra", "po"]
        var target: [(String, Int)] = []
        for (i, a) in syllables.enumerated() { for b in syllables { target.append((a + b, 1 + i)) } }
        let clusters = ["str", "ght", "bl", "nd", "ck", "rth", "sp", "wh"]
        var native: [(String, Int)] = []
        for (i, a) in clusters.enumerated() { for v in ["e", "o", "ee"] { native.append((a + v + clusters[(i + 3) % clusters.count], 2)) } }
        let lid = TranscriptLanguageID(targetWords: target, nativeWords: native)
        let words = SpeakFixtures.words([("kalo", .unsure), ("mitu", .unsure), ("neka", .unsure), ("streeght", .unsure),
                                         ("blond", .unsure), ("sipo", .unsure), ("rami", .unsure)])
        let spans = CodeSwitchSegmenter.segment(words: words, options: .init(tagsAreEvidence: false), languageID: lid)
        #expect(runs(spans) == ["t0-2", "n3-4", "t5-6"])
    }

    @Test func aShortNativeRunOfTargetListFormsIsALoanword() {
        let target: [(String, Int)] = [("w0", 5), ("w1", 5), ("weekend", 30), ("w3", 5), ("w4", 5)]
        let native: [(String, Int)] = [("weekend", 40), ("store", 30)]
        let lid = TranscriptLanguageID(targetWords: target, nativeWords: native)
        let words = SpeakFixtures.words([("w0", .target), ("w1", .target), ("weekend", .native), ("w3", .target), ("w4", .target)])
        // Tags say native; the island rule makes it unsure; the target list claims it.
        let spans = CodeSwitchSegmenter.segment(words: words, options: .init(tagsAreEvidence: true), languageID: lid)
        #expect(runs(spans) == ["t0-4"])
    }

    // MARK: LLM span detection

    @Test func detectedSpansCountOnlyWhenTheyEchoTheTranscript() {
        let words = SpeakFixtures.words([("w0", .target), ("w1", .target), ("y2", .target), ("y3", .target), ("w4", .target)])
        let response = SpanDetectionResponse(spans: [
            DetectedSpan(range: SpeakWordRange(2, 3), lang: .native, said: "y2 y3"),
            DetectedSpan(range: SpeakWordRange(0, 0), lang: .native, said: "invented"),     // no echo
            DetectedSpan(range: SpeakWordRange(3, 4), lang: .native, said: "y3 w4"),        // overlaps a kept span
            DetectedSpan(range: SpeakWordRange(4, 9), lang: .native, said: "w4"),           // out of range
        ])
        let valid = SpanDetectionParser.valid(response, words: words)
        #expect(valid == [DetectedSpan(range: SpeakWordRange(2, 3), lang: .native, said: "y2 y3")])
        let spans = CodeSwitchSegmenter.segment(words: words, options: .init(tagsAreEvidence: false), detected: valid)
        #expect(runs(spans) == ["t0-1", "n2-3", "t4-4"])
    }

    @Test func theDetectorIsAlwaysAskedWhateverWroteTheTranscript() async {
        for config in TargetLanguageConfig.testRuns {
            // A code-switching recogniser tagged every word: the LLM still reads the transcript (one path),
            // and its spans outrank the tags.
            let tagged = SpeakFixtures.session(SpeakFixtures.words([("w0", .target), ("w1", .target), ("n2", .native), ("n3", .native)]),
                                               language: config.code)
            let detector = StubSpanDetector([DetectedSpan(range: SpeakWordRange(1, 3), lang: .native, said: "w1 n2 n3")])
            let fromTags = await CodeSwitchSegmenter.segment(session: tagged, options: .init(tagsAreEvidence: true), languageID: nil,
                                                             detector: detector)
            #expect(detector.calls == 1, "\(config.code): the span detector reads every transcript")
            #expect(runs(fromTags.spans) == ["t0-0", "n1-3"])

            // A target-only transcript (live target-only or chunked): the same call finds the native span.
            let mono = SpeakFixtures.session(SpeakFixtures.words([("w0", .target), ("w1", .target), ("y2", .target), ("y3", .target)]),
                                             language: config.code)
            let model = StubSpanDetector([DetectedSpan(range: SpeakWordRange(2, 3), lang: .native, said: "y2 y3")])
            let result = await CodeSwitchSegmenter.segment(session: mono, options: .init(tagsAreEvidence: false),
                                                           languageID: nil, detector: model)
            #expect(model.calls == 1)
            #expect(runs(result.spans) == ["t0-1", "n2-3"])
            #expect(result.words.map(\.lang) == [.target, .target, .native, .native], "the words are re-tagged for the analysis")

            // Offline (no answer): the tags are the fallback.
            let offline = await CodeSwitchSegmenter.segment(session: tagged, options: .init(tagsAreEvidence: true), languageID: nil,
                                                            detector: NoSpanDetector())
            #expect(runs(offline.spans) == ["t0-1", "n2-3"])
        }
    }

    @Test func spansFoundDuringTheSessionAreNotAskedForAgain() async {
        let words = SpeakFixtures.words([("w0", .target), ("y1", .target), ("w2", .target), ("w3", .target), ("y4", .target), ("w5", .target)])
        var session = SpeakFixtures.session(words, language: "xx", sentenceLength: 3)
        session.sentences = [SpeakWordRange(0, 2), SpeakWordRange(3, 5)]
        let known = [DetectedSpan(range: SpeakWordRange(1, 1), lang: .native, said: "y1")]
        let detector = StubSpanDetector([DetectedSpan(range: SpeakWordRange(4, 4), lang: .native, said: "y4")])
        let result = await CodeSwitchSegmenter.segment(session: session, options: .init(tagsAreEvidence: false), languageID: nil,
                                                       detector: detector, known: known, sentThrough: 3)
        #expect(detector.calls == 1)
        #expect(runs(result.spans) == ["t0-0", "n1-1", "t2-3", "n4-4", "t5-5"])
    }

    @Test func spanDetectionRunsAsTheTranscriptGrowsSentenceBySentence() {
        // Three sentences; the last is still open while the session goes on.
        var words = SpeakFixtures.words(SpeakFixtures.targetWords(9))
        let sentences = [SpeakWordRange(0, 2), SpeakWordRange(3, 5), SpeakWordRange(6, 8)]
        let first = SpanDetectionParser.incrementalRequests(sessionId: "s", language: "xx", nativeLanguage: "en", words: words,
                                                            sentences: sentences, sentThrough: 0, sessionEnded: false)
        #expect(first.requests.flatMap(\.words).map(\.i) == Array(0...5), "complete sentences only")
        #expect(first.sentThrough == 6)
        let again = SpanDetectionParser.incrementalRequests(sessionId: "s", language: "xx", nativeLanguage: "en", words: words,
                                                            sentences: sentences, sentThrough: first.sentThrough, sessionEnded: false)
        #expect(again.requests.isEmpty && again.sentThrough == 6, "nothing is sent twice")
        // A volatile word holds its sentence back, even at the end.
        words[7].state = .volatile
        let held = SpanDetectionParser.incrementalRequests(sessionId: "s", language: "xx", nativeLanguage: "en", words: words,
                                                           sentences: sentences, sentThrough: 6, sessionEnded: true)
        #expect(held.requests.isEmpty)
        words[7].state = .final
        let last = SpanDetectionParser.incrementalRequests(sessionId: "s", language: "xx", nativeLanguage: "en", words: words,
                                                           sentences: sentences, sentThrough: 6, sessionEnded: true)
        #expect(last.requests.flatMap(\.words).map(\.i) == [6, 7, 8])
        #expect(last.sentThrough == 9)
    }

    @Test func longTranscriptsAreSentInSentenceAlignedChunks() {
        let n = Tuning.speakSpanDetectionMaxWords + 50
        let words = SpeakFixtures.words(SpeakFixtures.targetWords(n))
        let sentences = stride(from: 0, to: n, by: 30).map { SpeakWordRange($0, min(n - 1, $0 + 29)) }
        let requests = SpanDetectionParser.requests(sessionId: "s", language: "xx", nativeLanguage: "en", words: words, sentences: sentences)
        #expect(requests.count == 2)
        #expect(requests.allSatisfy { $0.words.count <= Tuning.speakSpanDetectionMaxWords })
        #expect(requests.flatMap(\.words).map(\.i) == Array(0..<n))
        let firstEnd = (requests.first?.words.last?.i ?? 0) + 1
        #expect(sentences.contains { $0.last + 1 == firstEnd }, "the cut falls at a sentence end")
    }

    @Test func settledThreeLanguageJournalKeepsTheSwitchAndSuppressesAnOldRevision() async throws {
        var words = SpeakFixtures.words([
            ("Hier", .target), ("je", .target), ("suis", .target), ("passé", .target), ("chez", .target),
            ("Claude", .native), ("euh", .native), ("ferretería", .native), ("pour", .target), ("acheter.", .target),
            ("I", .native), ("said", .native), ("‘hardware", .native), ("store’", .native),
            ("puis", .target), ("je", .target), ("rentre.", .target), ("Peut-être", .target), ("après", .target),
        ])
        words[18].state = .volatile
        let sentences = [SpeakWordRange(0, 9), SpeakWordRange(10, 16)]
        let span = DetectedSpan(range: SpeakWordRange(7, 7), lang: .unsure, said: "ferretería", sourceLanguage: "es")
        let quote = DetectedSpan(range: SpeakWordRange(10, 13), lang: .unsure, said: "I said ‘hardware store’", aside: true)
        let options = CodeSwitchSegmenter.Options(tagsAreEvidence: true, fillers: ["euh"], names: ["Claude"],
                                                  sourceLanguages: ["es"])
        var detection = IncrementalSpanDetection(sessionId: "synthetic-journal", language: "fr", nativeLanguage: "en",
                                                 generation: 4, sourceLanguages: ["es"])
        let initial = try #require(detection.requests(words: words, sentences: sentences, revision: 1, sessionEnded: false).first)
        #expect(initial.words.map(\.i) == Array(0...16))
        #expect(detection.requests(words: words, sentences: sentences, revision: 1, sessionEnded: false).isEmpty)
        let updated = try #require(detection.requests(words: words, sentences: sentences, revision: 2,
                                                      sessionEnded: false, revisedFrom: 7).first)
        let old = SpanDetectionResponse(spans: [span], sessionId: initial.sessionId, generation: initial.generation,
                                        revision: initial.revision, range: initial.range)
        let acceptedOld = detection.accept(old, for: initial, words: words)
        let acceptedWrongRevision = detection.accept(old, for: updated, words: words)
        #expect(!acceptedOld)
        #expect(!acceptedWrongRevision)
        let found = SpanDetectionResponse(spans: [quote, span], sessionId: updated.sessionId, generation: updated.generation,
                                          revision: updated.revision, range: updated.range)
        let accepted = detection.accept(found, for: updated, words: words)
        let acceptedDuplicate = detection.accept(found, for: updated, words: words)
        #expect(accepted)
        #expect(!acceptedDuplicate)
        #expect(detection.requests(words: words, sentences: sentences, revision: 3, sessionEnded: false).isEmpty)
        #expect(detection.known == [span, quote])
        #expect(detection.sentThrough == 17)

        let hints = CodeSwitchSegmenter.hintCandidates(words: words, options: options, detected: detection.known)
        #expect(hints.map(\.range) == [span.range])
        #expect(hints.map(\.sourceLanguage) == ["es"])
        let final = await CodeSwitchSegmenter.segment(session: SpeakFixtures.session(words, language: "fr"), options: options,
                                                      languageID: nil, detector: NoSpanDetector(), known: detection.known,
                                                      sentThrough: detection.sentThrough)
        #expect(final.words[7].lang == .unsure && final.words[7].sourceLanguage == "es")
        #expect(final.words[10...13].allSatisfy { $0.lang == .unsure && $0.sourceLanguage == nil })
        detection.invalidate()
        let acceptedAfterInvalidation = detection.accept(found, for: updated, words: words)
        #expect(!acceptedAfterInvalidation)
        #expect(detection.known.isEmpty)
    }

    @Test func scopedDetectionRejectsUnsupportedSourcesAndRangesOutsideItsOwnBatch() throws {
        let words = SpeakFixtures.words([("ferretería", .target), ("Claude", .target), ("fin", .target)])
        var detection = IncrementalSpanDetection(sessionId: "synthetic-journal", language: "fr", nativeLanguage: "en",
                                                 generation: 4, sourceLanguages: ["es", "fr", "en"])
        let request = try #require(detection.requests(words: words, sentences: [SpeakWordRange(0, 1)],
                                                      revision: 1, sessionEnded: false).first)
        #expect(request.sourceLanguages == ["es"])
        let result = SpanDetectionResponse(spans: [
            DetectedSpan(range: SpeakWordRange(0, 0), lang: .unsure, said: "ferretería", sourceLanguage: "it"),
            DetectedSpan(range: SpeakWordRange(0, 0), lang: .unsure, said: "ferreteria", sourceLanguage: "es"),
            DetectedSpan(range: SpeakWordRange(1, 1), lang: .unsure, said: "Claude", aside: true),
            DetectedSpan(range: SpeakWordRange(2, 2), lang: .native, said: "fin"),
        ], sessionId: request.sessionId, generation: request.generation, revision: request.revision, range: request.range)
        let accepted = detection.accept(result, for: request, words: words)
        #expect(accepted)
        #expect(detection.known.map(\.said) == ["Claude"])
    }

    @Test func anEndedTagCanOfferAHintButDetectorUncertaintyAndQuotesSuppressIt() {
        let words = SpeakFixtures.words([
            ("Je", .target), ("vais", .target), ("hardware", .native), ("store", .native), ("demain.", .target),
            ("Il", .target), ("dit", .target), ("‘hardware", .native), ("store’", .native), ("ici.", .target),
        ])
        let options = CodeSwitchSegmenter.Options(tagsAreEvidence: true)
        #expect(CodeSwitchSegmenter.hintCandidates(words: words, options: options).map(\.range) == [SpeakWordRange(2, 3)])
        let uncertain = DetectedSpan(range: SpeakWordRange(2, 3), lang: .unsure, said: "hardware store")
        #expect(CodeSwitchSegmenter.hintCandidates(words: words, options: options, detected: [uncertain]).isEmpty)
    }
}
