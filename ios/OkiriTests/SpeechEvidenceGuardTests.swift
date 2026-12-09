//
//  SpeechEvidenceGuardTests.swift
//  OkiriTests
//
//  SE-5: the analysis parser and guards G1–G11 (docs/speaking-engine-design.md
//  §2.2–2.4), and the per-language phonetic key behind G5/G6. The French pairs are
//  the design document's own examples; every language-neutral guard also runs under
//  the synthetic "xx" (identity key).
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct SpeechEvidenceGuardTests {
    private let french = FrenchPhoneticKey()

    // MARK: The phonetic key

    @Test func theFrenchKeyFoldsSilentMorphology() {
        let same: [(String, String)] = [("il mange", "ils mangent"), ("allé", "allée"), ("allé", "aller"), ("allé", "allez"),
                                        ("petit ami", "petite amie"), ("a", "à"), ("et", "est")]
        for (a, b) in same { #expect(french.key(a) == french.key(b), "\(a) / \(b) sound alike") }
    }

    @Test func theFrenchKeyKeepsAudibleDifferences() {
        let differ: [(String, String)] = [("grand", "grande"), ("il a", "ils ont"), ("petit", "petite"), ("je mange", "je mangeais")]
        for (a, b) in differ { #expect(french.key(a) != french.key(b), "\(a) / \(b) sound different") }
    }

    @Test func keysAreChosenByTokeniserAndTheSyntheticLanguageUsesTheIdentity() {
        #expect(PhoneticKeys.key(for: .french) is FrenchPhoneticKey)
        let identity = PhoneticKeys.key(for: .synthetic())
        #expect(identity is IdentityPhoneticKey)
        #expect(identity.key("Ab cd") == "abcd")
        #expect(identity.key("ab") != identity.key("abs"))
        #expect(PhoneticKeys.editDistance("kitten", "sitting") == 3)
    }

    // MARK: Session checks

    @Test func aHardToHearSessionOrAShortOneCountsNothing() {
        for config in TargetLanguageConfig.testRuns {
            let quiet = SpeakFixtures.spoken("w0 w1", language: config.code, confidence: 0.6)
            let q = SpeechEvidenceGuard.quality(of: quiet)
            #expect(q.lowQuality && !q.counts)
            let issue = SpeakFixtures.issue(at: SpeakWordRange(0, 1), said: "w0 w1", better: "v0 v1", confidence: 0.95)
            #expect(SpeechEvidenceGuard.guardIssue(issue, SpeakFixtures.context(quiet), quality: q).counts == false)

            let few = SpeakFixtures.spoken("w0 w1", language: config.code, padTo: Tuning.speakMinTargetWordsForEvidence - 1)
            #expect(SpeechEvidenceGuard.quality(of: few).belowFloor)
            let fine = SpeakFixtures.spoken("w0 w1", language: config.code)
            #expect(SpeechEvidenceGuard.quality(of: fine).counts)
        }
    }

    // MARK: Guards on issues

    @Test func aMisheardWordIsNeverCounted() {
        for config in TargetLanguageConfig.testRuns {
            var session = SpeakFixtures.spoken("w0 w1 w2 w3", language: config.code)
            session.words[1].confidence = 0.6
            let issue = SpeakFixtures.issue(at: SpeakWordRange(1, 1), said: "w1", better: "v1")
            let ctx = SpeakFixtures.context(session, key: SpeakFixtures.key(for: config))
            let guarded = SpeechEvidenceGuard.guardIssue(issue, ctx, quality: SpeechEvidenceGuard.quality(of: session))
            #expect(!guarded.counts)
            #expect(guarded.failed.contains(.g4RecogniserConfidence))
            #expect(guarded.shown, "shown: the model is confident and the correction is audible")
            // The neighbour's low confidence counts too (one word either side).
            let next = SpeakFixtures.issue(at: SpeakWordRange(2, 2), said: "w2", better: "v2")
            #expect(!SpeechEvidenceGuard.guardIssue(next, ctx, quality: SpeechEvidenceGuard.quality(of: session)).counts)
            let far = SpeakFixtures.issue(at: SpeakWordRange(3, 3), said: "w3", better: "v3")
            #expect(SpeechEvidenceGuard.guardIssue(far, ctx, quality: SpeechEvidenceGuard.quality(of: session)).counts)
        }
    }

    @Test func silentMorphologyIsNeverCountedInSpeechButIsInWriting() {
        let issue = SpeakFixtures.issue(at: SpeakWordRange(0, 1), said: "il mange", better: "ils mangent")
        let spoken = SpeakFixtures.spoken("il mange", language: "fr")
        let g = SpeechEvidenceGuard.guardIssues([issue], SpeakFixtures.context(spoken, key: french))[0]
        #expect(!g.counts && !g.shown && g.failed == [.g5Inaudible])

        let written = SpeakFixtures.spoken("il mange", language: "fr", mode: .writing)
        #expect(SpeechEvidenceGuard.guardIssues([issue], SpeakFixtures.context(written, key: french))[0].counts)

        let audible = SpeakFixtures.issue(at: SpeakWordRange(0, 0), said: "grand", better: "grande")
        let s = SpeakFixtures.spoken("grand", language: "fr")
        #expect(SpeechEvidenceGuard.guardIssues([audible], SpeakFixtures.context(s, key: french))[0].counts)
        // The model must agree it is audible too.
        let unsure = SpeakFixtures.issue(at: SpeakWordRange(0, 0), said: "grand", better: "grande", audible: false)
        #expect(!SpeechEvidenceGuard.guardIssues([unsure], SpeakFixtures.context(s, key: french))[0].counts)
    }

    @Test func aBridgeReadOffTheScreenIsNeitherCreditedNorAMiss() {
        for config in TargetLanguageConfig.testRuns {
            // The span "b0 b1" starts at word 4 (t = 1.6 s).
            let recent = ShownBridge(range: nil, span: "n", fragment: "b0 b1", replaceBefore: 0, lemmaIds: [], shownAt: 1.6 - 30)
            let session = SpeakFixtures.spoken("w0 w1 w2 w3 b0 b1", language: config.code, bridges: [recent])
            let issue = SpeakFixtures.issue(at: SpeakWordRange(4, 5), said: "b0 b1", better: "v0 v1")
            let ctx = SpeakFixtures.context(session, key: SpeakFixtures.key(for: config))
            let g = SpeechEvidenceGuard.guardIssues([issue], ctx)[0]
            #expect(!g.counts && !g.shown && g.failed == [.g11Assisted])
            let match = SpeakMatch(m: "m1", sentence: 0, conceptId: "c-a", form: "b0 b1", range: SpeakWordRange(4, 5))
            #expect(!SpeechEvidenceGuard.matchCounts(match, ctx, quality: SpeechEvidenceGuard.quality(of: session)))

            let old = ShownBridge(range: nil, span: "n", fragment: "b0 b1", replaceBefore: 0, lemmaIds: [], shownAt: 1.6 - 600)
            let later = SpeakFixtures.spoken("w0 w1 w2 w3 b0 b1", language: config.code, bridges: [old])
            let ctxLater = SpeakFixtures.context(later, key: SpeakFixtures.key(for: config))
            #expect(SpeechEvidenceGuard.guardIssues([issue], ctxLater)[0].counts, "ten minutes later it is the learner's own")
            #expect(SpeechEvidenceGuard.matchCounts(match, ctxLater, quality: SpeechEvidenceGuard.quality(of: later)))
        }
    }

    @Test func languageFinalityCategoryAndBandGuards() {
        for config in TargetLanguageConfig.testRuns {
            var session = SpeakFixtures.spoken("w0 w1 w2 w3 w4", language: config.code)
            session.words[1].lang = .native
            session.words[3].state = .unfinalised
            let ctx = SpeakFixtures.context(session, key: SpeakFixtures.key(for: config),
                                            concepts: [SpeakFixtures.info("c-a"), SpeakFixtures.info("c-p", category: .pronunciation),
                                                       SpeakFixtures.info("c-b2", level: .B2)])
            let q = SpeechEvidenceGuard.quality(of: session)
            let native = SpeechEvidenceGuard.guardIssue(SpeakFixtures.issue(at: SpeakWordRange(0, 1), said: "w0 w1", better: "v"), ctx, quality: q)
            #expect(native.failed == [.g2Language] && !native.shown)
            let volatile = SpeechEvidenceGuard.guardIssue(SpeakFixtures.issue(at: SpeakWordRange(3, 3), said: "w3", better: "v"), ctx, quality: q)
            #expect(volatile.failed == [.g3Unfinalised])
            let pron = SpeechEvidenceGuard.guardIssue(SpeakFixtures.issue(at: SpeakWordRange(0, 0), said: "w0", better: "v", conceptId: "c-p"),
                                                      ctx, quality: q)
            #expect(pron.failed == [.g9Pronunciation] && !pron.shown)
            let above = SpeechEvidenceGuard.guardIssue(SpeakFixtures.issue(at: SpeakWordRange(4, 4), said: "w4", better: "v", conceptId: "c-b2"),
                                                       ctx, quality: q)
            #expect(!above.counts && above.shown && above.asBetterPhrasing && above.failed.contains(.g8AboveBand))
            #expect(above.nameableConcept(ctx.concepts) == nil)
        }
    }

    @Test func theTaxonomyDecidesWhatCanEverBeAMiss() {
        for config in TargetLanguageConfig.testRuns {
            let session = SpeakFixtures.spoken("w0 w1 w2", language: config.code)
            let ctx = SpeakFixtures.context(session, key: SpeakFixtures.key(for: config))
            let q = SpeechEvidenceGuard.quality(of: session)
            let unnatural = SpeechEvidenceGuard.guardIssue(SpeakFixtures.issue(.unnatural, at: SpeakWordRange(0, 0), said: "w0", better: "v0"), ctx, quality: q)
            #expect(!unnatural.counts && unnatural.shown && unnatural.asBetterPhrasing)
            let register = SpeakFixtures.issue(.register, at: SpeakWordRange(1, 1), said: "w1", better: "v1")
            #expect(!SpeechEvidenceGuard.guardIssue(register, ctx, quality: q).counts)
            let declared = SpeakFixtures.context(session, key: SpeakFixtures.key(for: config), declaredRegister: true)
            #expect(SpeechEvidenceGuard.guardIssue(register, declared, quality: q).counts)
            let noConcept = SpeakFixtures.issue(at: SpeakWordRange(2, 2), said: "w2", better: "v2", conceptId: nil)
            let g = SpeechEvidenceGuard.guardIssue(noConcept, ctx, quality: q)
            #expect(!g.counts && g.shown)
            let lowModel = SpeakFixtures.issue(at: SpeakWordRange(2, 2), said: "w2", better: "v2", confidence: 0.6)
            let l = SpeechEvidenceGuard.guardIssue(lowModel, ctx, quality: q)
            #expect(!l.counts && l.shown && l.failed == [.g7ModelConfidence])
            let tooLow = SpeakFixtures.issue(at: SpeakWordRange(2, 2), said: "w2", better: "v2", confidence: 0.4)
            #expect(!SpeechEvidenceGuard.guardIssue(tooLow, ctx, quality: q).shown)

            let written = SpeakFixtures.spoken("w0 w1 w2", language: config.code, mode: .writing)
            let spelling = SpeakFixtures.issue(.spelling, at: SpeakWordRange(0, 0), said: "w0", better: "v0")
            let s = SpeechEvidenceGuard.guardIssue(spelling, SpeakFixtures.context(written), quality: SpeechEvidenceGuard.quality(of: written))
            #expect(s.shown && !s.counts, "spelling is shown, never evidence")
        }
    }

    @Test func aNearHomophoneWrongWordIsBetterPhrasingNotAMiss() {
        for config in TargetLanguageConfig.testRuns {
            let session = SpeakFixtures.spoken("abcd w1", language: config.code)
            let ctx = SpeakFixtures.context(session, key: IdentityPhoneticKey())
            let issue = SpeakFixtures.issue(.wrongWord, at: SpeakWordRange(0, 0), said: "abcd", better: "abce")
            let g = SpeechEvidenceGuard.guardIssues([issue], ctx)[0]
            #expect(!g.counts && g.shown && g.asBetterPhrasing && g.failed == [.g6NearHomophone])
            let written = SpeakFixtures.spoken("abcd w1", language: config.code, mode: .writing)
            #expect(SpeechEvidenceGuard.guardIssues([issue], SpeakFixtures.context(written))[0].counts, "G6 is off in writing")
        }
    }

    // MARK: The parser

    @Test func theParserDropsHallucinationsAndUnknownConceptsAndRejectsMalformedBodies() throws {
        for config in TargetLanguageConfig.testRuns {
            let session = SpeakFixtures.spoken("w0 w1 n2 w3", language: config.code)
            var raw = SpeakAnalysis(sessionId: session.id)
            raw.issues = [
                SpeakFixtures.issue(at: SpeakWordRange(0, 1), said: "w0 w1", better: "v", conceptId: "c-unknown"),
                SpeakFixtures.issue(at: SpeakWordRange(0, 1), said: "invented words", better: "v"),
                SpeakFixtures.issue(at: SpeakWordRange(80, 81), said: "w0", better: "v"),
            ] + (0..<20).map { _ in SpeakFixtures.issue(at: SpeakWordRange(3, 3), said: "w3", better: "v") }
            raw.switches = [
                SpeakSwitch(range: SpeakWordRange(2, 2), said: "n2", target: "t", kind: .grammar, conceptId: "c-unknown", asked: true, lex: nil),
                SpeakSwitch(range: SpeakWordRange(2, 2), said: "n2", target: "t", kind: .word, conceptId: nil, asked: false, lex: nil),
            ]
            raw.uses = [SpeakUse(m: "m1", verdict: .correct), SpeakUse(m: "m9", verdict: .incorrect), SpeakUse(m: "m1", verdict: .incorrect)]
            let data = try JSONEncoder().encode(raw)
            let parsed = try #require(SpeakAnalysisParser.parse(data, session: session, knownConceptIds: ["c-a"], sentMatchIds: ["m1"]))
            #expect(parsed.issues.count == Tuning.speakAnalysisMaxIssues)
            #expect(parsed.issues.first?.conceptId == nil, "an unknown concept id goes; the correction stays")
            #expect(!parsed.issues.contains { $0.said == "invented words" })
            #expect(parsed.switches.map(\.kind) == [.word], "a grammar switch needs a known concept")
            #expect(parsed.uses == [SpeakUse(m: "m1", verdict: .correct), SpeakUse(m: "m1", verdict: .incorrect)],
                    "the planner needs both verdicts to withhold credit for a conflict")
            #expect(SpeakAnalysisParser.parse(Data("{not json".utf8), session: session, knownConceptIds: [], sentMatchIds: []) == nil)
            let other = SpeakAnalysis(sessionId: "another", issues: raw.issues)
            #expect(SpeakAnalysisParser.parse(try JSONEncoder().encode(other), session: session, knownConceptIds: [], sentMatchIds: []) == nil)
        }
    }
}
