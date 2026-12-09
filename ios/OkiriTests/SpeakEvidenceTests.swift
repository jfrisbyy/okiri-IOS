//
//  SpeakEvidenceTests.swift
//  OkiriTests
//
//  SE-6: speaking evidence goes through the scene door at the scene weight, with
//  the per-session caps, idempotence by session id and the switch routing (word /
//  phrase / grammar). Plus SE-14's simulation gates, asserted: a synthetic speaker
//  whose only errors are the recogniser's never loses mastery; a 30% true error rate
//  on a mastered concept makes it slip within 14 sessions (wave 2 hysteresis; was 3
//  under the dropped corroboration rule); the productive-proof days match the
//  mastery rule. French and the synthetic "xx".
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct SpeakEvidenceTests {
    private let now = EngineFixtures.now
    private let day: TimeInterval = 86_400

    private func store(_ config: TargetLanguageConfig = .default) -> AppStore {
        let store = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        store.learnerLanguages = LearnerLanguages(active: config.code)
        store.probeContent = EngineFixtures.syntheticProbes
        store.concepts = [EngineFixtures.concept("c-a"), EngineFixtures.concept("c-b")]
        store.abilityTheta = 0.2
        return store
    }

    private func analysis(_ session: SpeakSession, issues: [SpeakIssue] = [], uses: [SpeakUse] = [],
                          switches: [SpeakSwitch] = []) -> SpeakAnalysis {
        SpeakAnalysis(sessionId: session.id, issues: issues, switches: switches, uses: uses)
    }

    private func match(_ id: String = "m1", concept: String = "c-a", sentence: Int = 0, at range: SpeakWordRange = SpeakWordRange(0, 1)) -> SpeakMatch {
        SpeakMatch(m: id, sentence: sentence, conceptId: concept, form: "w0 w1", range: range)
    }

    // MARK: The door and the weight

    @Test func speakingWeighsExactlyLikeAScene() {
        #expect(Tuning.speakEvidenceWeight == Tuning.sceneUseEvidenceWeight)
        #expect(Tuning.speakEvidenceWeight > 0.30)
    }

    @Test func aCreditBooksProductiveProofTodayAndAMissWritesNoProof() {
        for config in TargetLanguageConfig.testRuns {
            let s = store(config)
            let session = SpeakFixtures.spoken("w0 w1 w2 w3", language: config.code)
            let a = analysis(session, issues: [SpeakFixtures.issue(at: SpeakWordRange(2, 3), said: "w2 w3", better: "v2 v3", conceptId: "c-b")],
                             uses: [SpeakUse(m: "m1", verdict: .correct)])
            let plan = s.finalizeSpeakFixture(session, analysis: a, matches: [match()], now: now)
            #expect(plan.decisions.map(\.reason) == [.creditConfirmed, .miss])
            #expect(plan.decisions.allSatisfy { $0.weight == Tuning.speakEvidenceWeight })
            #expect(s.concept("c-a")?.proof.productiveDays == [s.dayKey(now)])
            #expect(s.concept("c-b")?.proof.isEmpty == true)
            #expect(s.concept("c-b")?.beta ?? 0 > 1)
            #expect(s.masteryDays.contains(s.dayKey(now)), "the session counts for the day")
        }
    }

    @Test func oneCreditAndOneMissPerConceptPerSession() {
        let s = store()
        let session = SpeakFixtures.spoken("w0 w1 w2 w3 w4 w5", sentenceLength: 2)
        let issues = [SpeakFixtures.issue(at: SpeakWordRange(2, 2), said: "w2", better: "v"),
                      SpeakFixtures.issue(at: SpeakWordRange(4, 4), said: "w4", better: "v")]
        let matches = [match("m1"), match("m2", sentence: 1, at: SpeakWordRange(2, 3)), match("m3", sentence: 2, at: SpeakWordRange(4, 5))]
        let plan = s.finalizeSpeakFixture(session, analysis: analysis(session, issues: issues), matches: matches, now: now)
        #expect(plan.decisions.filter { $0.correct }.count == 1)
        #expect(plan.decisions.filter { !$0.correct }.count == 1)
    }

    /// Wave 2 (owner, 8 December 2026): the speaking-only corroboration rule is gone. A
    /// spoken miss on a mastered concept books at once, at the speaking weight — and
    /// mastery's own hysteresis (`Concept.holdsMastery`) keeps one or two of them from
    /// taking it away, as for any other source.
    @Test func aSpokenMissOnAMasteredConceptBooksAtOnceAndOneOrTwoNeverUnmaster() {
        for config in TargetLanguageConfig.testRuns {
            let s = store(config)
            EngineFixtures.prove(s, "c-a", from: now)
            #expect(s.concept("c-a")?.isProvenMastered == true)
            let betaBefore = s.concept("c-a")?.beta ?? 0
            let issue = SpeakFixtures.issue(at: SpeakWordRange(0, 0), said: "w0", better: "v0")
            let first = SpeakFixtures.spoken("w0 w1", language: config.code, id: "a")
            let p1 = s.finalizeSpeakFixture(first, analysis: analysis(first, issues: [issue]), matches: [], now: now + 2 * day)
            #expect(p1.decisions.map(\.reason) == [.miss], "booked at once, no pending lapse")
            #expect(p1.decisions.allSatisfy { $0.weight == Tuning.speakEvidenceWeight })
            #expect((s.concept("c-a")?.beta ?? 0) > betaBefore)
            #expect(s.concept("c-a")?.isProvenMastered == true, "one spoken slip never takes mastery away")

            let second = SpeakFixtures.spoken("w0 w1", language: config.code, id: "b")
            let p2 = s.finalizeSpeakFixture(second, analysis: analysis(second, issues: [issue]), matches: [], now: now + 3 * day)
            #expect(p2.decisions.map(\.reason) == [.miss])
            #expect(s.concept("c-a")?.isProvenMastered == true, "nor do two")
            #expect(s.concept("c-a")?.slippedAt == nil && s.concept("c-a")?.masteryStatus == .mastered,
                    "the learner sees no slip (the engine may re-check it quietly)")
        }
    }

    @Test func theSameErrorAtTwoSentencesIsStillOneMiss() {
        let s = store()
        EngineFixtures.prove(s, "c-a", from: now)
        let session = SpeakFixtures.spoken("w0 w1 w2 w3", sentenceLength: 2)
        let issues = [SpeakFixtures.issue(at: SpeakWordRange(0, 0), said: "w0", better: "v"),
                      SpeakFixtures.issue(at: SpeakWordRange(2, 2), said: "w2", better: "v")]
        let plan = s.finalizeSpeakFixture(session, analysis: analysis(session, issues: issues), matches: [], now: now + 2 * day)
        #expect(plan.decisions.map(\.reason) == [.miss])
    }

    @Test func aLedgerSavedWithTheOldCorroborationFieldsStillDecodes() throws {
        let old = """
        {"booked":{},"bookedOrder":[],"misses":[{"conceptId":"c-a","sessionId":"a","at":0}],
         "pendingLapses":[{"conceptId":"c-a","sessionId":"a","at":0}],"wordTargets":[],"phraseTargets":[],"conceptNeeds":[]}
        """
        let ledger = try JSONDecoder().decode(SpeakEvidenceLedger.self, from: Data(old.utf8))
        #expect(ledger.booked.isEmpty && ledger.wordTargets.isEmpty)
        let reencoded = String(decoding: try JSONEncoder().encode(ledger), as: UTF8.self)
        #expect(!reencoded.contains("pendingLapses") && !reencoded.contains("misses"))
    }

    @Test func reAnalysisBooksOnlyTheDifference() {
        for config in TargetLanguageConfig.testRuns {
            let s = store(config)
            let session = SpeakFixtures.spoken("w0 w1 w2", language: config.code)
            let a = analysis(session, uses: [SpeakUse(m: "m1", verdict: .correct)])
            #expect(s.finalizeSpeakFixture(session, analysis: a, matches: [match()], now: now).decisions.count == 1)
            let alphaAfter = s.concept("c-a")?.alpha
            #expect(s.finalizeSpeakFixture(session, analysis: a, matches: [match()], now: now).decisions.isEmpty)
            #expect(s.concept("c-a")?.alpha == alphaAfter)
            var longer = session
            longer.words += SpeakFixtures.words([("w40", .target)], start: 20)
                .map { SpokenWord(index: session.words.count, text: $0.text, start: $0.start, end: $0.end, confidence: $0.confidence, lang: $0.lang) }
            let more = analysis(longer, issues: [SpeakFixtures.issue(at: SpeakWordRange(2, 2), said: "w2", better: "v", conceptId: "c-b")],
                                uses: [SpeakUse(m: "m1", verdict: .correct)])
            let again = s.finalizeSpeakFixture(longer, analysis: more, matches: [match()], now: now)
            #expect(again.decisions.map(\.conceptId) == ["c-b"])
        }
    }

    @Test func withoutAnAnalysisOnlyPatternCreditsBook() {
        let s = store()
        let session = SpeakFixtures.spoken("w0 w1 w2")
        let plan = s.finalizeSpeakFixture(session, analysis: nil, matches: [match()], now: now)
        #expect(plan.decisions.map(\.reason) == [.creditPattern])
        // A rejected match is a miss, a confirmed one a confirmed credit.
        let other = SpeakFixtures.spoken("w0 w1 w2", id: "s-2")
        let rejected = s.finalizeSpeakFixture(other, analysis: analysis(other, uses: [SpeakUse(m: "m1", verdict: .incorrect)]),
                                            matches: [match()], now: now)
        #expect(rejected.decisions.map(\.reason) == [.miss])
    }

    @Test func speakingIsNeverACheckIn() {
        let s = store()
        EngineFixtures.prove(s, "c-a", from: now)
        let history = s.checkInHistory
        let session = SpeakFixtures.spoken("w0 w1 w2 w3", sentenceLength: 2)
        let issues = [SpeakFixtures.issue(at: SpeakWordRange(0, 0), said: "w0", better: "v"),
                      SpeakFixtures.issue(at: SpeakWordRange(2, 2), said: "w2", better: "v")]
        _ = s.finalizeSpeakFixture(session, analysis: analysis(session, issues: issues), matches: [], now: now + 2 * day)
        #expect(s.checkInHistory == history)
        #expect((s.concept("c-a")?.beta ?? 0) <= 1 + Tuning.speakEvidenceWeight + 1e-9, "no 2× check-in miss weight")
    }

    @Test func aTooShortSessionBooksNothing() {
        let s = store()
        let session = SpeakFixtures.session(SpeakFixtures.words(SpeakFixtures.targetWords(5)), audioSeconds: 10)
        let plan = s.finalizeSpeakFixture(session, analysis: nil, matches: [match()], now: now)
        #expect(plan.tooShort && plan.decisions.isEmpty && !plan.countsActivity)
        #expect(s.concept("c-a")?.alpha == 1)
    }

    // MARK: Switches are targets, never evidence

    @Test func switchesBecomeWordPhraseAndConceptTargets() {
        for config in TargetLanguageConfig.testRuns {
            let s = store(config)
            var specs = SpeakFixtures.targetWords(3)
            specs += [("n3", .native), ("n4", .native), ("n5", .native)]
            specs += SpeakFixtures.targetWords(40, prefix: "x")
            let session = SpeakFixtures.session(SpeakFixtures.words(specs), language: config.code)
            let switches = [
                SpeakSwitch(range: SpeakWordRange(3, 3), said: "n3", target: "t0", kind: .word, conceptId: nil, asked: true,
                            lex: SpeakLex(lemmaIds: [7], bands: [2])),
                SpeakSwitch(range: SpeakWordRange(4, 5), said: "n4 n5", target: "t1 t2", kind: .phrase, conceptId: nil, asked: false, lex: nil),
                SpeakSwitch(range: SpeakWordRange(5, 5), said: "n5", target: nil, kind: .grammar, conceptId: "c-b", asked: true, lex: nil),
            ]
            let plan = s.finalizeSpeakFixture(session, analysis: analysis(session, switches: switches), matches: [], now: now)
            #expect(plan.decisions.isEmpty, "a switch is never a concept miss")
            let ledger = s.speakEvidenceLedger(language: config.code)
            #expect(ledger.wordTargets.map(\.text) == ["t0"])
            #expect(ledger.wordTargets.first?.lemmaIds == [7] && ledger.wordTargets.first?.timesAsked == 1)
            #expect(ledger.phraseTargets.map(\.text) == ["t1 t2"])
            #expect(ledger.conceptNeeds.map(\.conceptId) == ["c-b"])
            #expect(s.concept("c-b")?.beta == 1, "grammar the learner reached for is needed, not wrong")
            // Idempotent per session; another session counts again.
            _ = s.finalizeSpeakFixture(session, analysis: analysis(session, switches: switches), matches: [], now: now)
            #expect(s.speakEvidenceLedger(language: config.code).wordTargets.first?.timesNeeded == 1)
            let next = SpeakSession(id: "s-2", language: config.code, nativeLanguage: "en", level: .A2, mode: .speech, activity: .journal,
                                route: .ownPipeline, startedAt: now, words: session.words, sentences: session.sentences, audioSeconds: 120)
            _ = s.finalizeSpeakFixture(next, analysis: analysis(next, switches: switches), matches: [], now: now + day)
            #expect(s.speakEvidenceLedger(language: config.code).wordTargets.first?.timesNeeded == 2)
            #expect(s.speakEvidenceLedger(language: config.code).conceptNeeds.first?.timesNeeded == 2)
            // The ledger is keyed by language.
            let other = TargetLanguageConfig.testRuns.first { $0.code != config.code }?.code ?? "zz"
            #expect(s.speakEvidenceLedger(language: other).wordTargets.isEmpty)
        }
    }

    @Test func withoutAnAnalysisTheBridgesShownBecomeTargets() {
        let s = store()
        let bridges = [ShownBridge(range: SpeakWordRange(3, 3), span: "n3", fragment: "b0", replaceBefore: 0, lemmaIds: [4], shownAt: 2),
                       ShownBridge(range: SpeakWordRange(9, 10), span: "n9 n10", fragment: "b1 b2", replaceBefore: 0, lemmaIds: [], shownAt: 5)]
        let session = SpeakFixtures.spoken("w0 w1", bridges: bridges)
        _ = s.finalizeSpeakFixture(session, analysis: nil, matches: [], now: now)
        let ledger = s.speakEvidenceLedger(language: "fr")
        #expect(ledger.wordTargets.map(\.text) == ["b0"])
        #expect(ledger.phraseTargets.map(\.text) == ["b1 b2"])
    }

    @Test func theLedgerPersistsInTheStoresDefaultsAndGoesWithAReset() throws {
        let suite = "speak-ledger-\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        var ledger = SpeakEvidenceLedger()
        ledger.conceptNeeds = [SpeakConceptNeed(conceptId: "c-a", timesNeeded: 2, lastNeededAt: now)]
        let first = AppStore(persistence: defaults)
        first.storeSpeakEvidenceLedger(ledger, language: "xx")
        let second = AppStore(persistence: defaults)
        #expect(second.speakEvidenceLedger(language: "xx") == ledger)
        #expect(second.speakEvidenceLedger(language: "fr") == SpeakEvidenceLedger())
    }

    // MARK: Pattern matches on a transcript

    @Test func matchesCarryTheWordRangeOfTheForm() throws {
        let plain = try #require(SceneTargets.form("w2 w3"))
        let frame = try #require(SceneTargets.form("w5... w7"))
        let targets = [SceneTarget(conceptId: "c-a", conceptName: "a", forms: [plain]),
                       SceneTarget(conceptId: "c-b", conceptName: "b", forms: [frame])]
        let session = SpeakFixtures.spoken("w0 w1 w2 w3 w4 w5 w6 w7 w8 w9")
        let matches = SpeakMatchFinder.matches(in: session, targets: targets)
        #expect(matches.map(\.conceptId) == ["c-a", "c-b"])
        #expect(matches.map(\.range) == [SpeakWordRange(2, 3), SpeakWordRange(5, 7)])
        #expect(Set(matches.map(\.m)).count == 2)
    }

    // MARK: SE-14 simulation gates (asserted)

    /// A seeded generator, so the gates are reproducible.
    private struct Rng {
        var state: UInt64
        mutating func next() -> Double {
            state = state &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
            return Double(state >> 11) / Double(1 << 53)
        }
    }

    /// One synthetic spoken session: `sentences` sentences of 6 words, each using concept
    /// c-a once at words 0–1 (wrong with probability `errorRate`), recogniser confidences
    /// drawn per word (a share of them under the floor), the model reporting an error on
    /// every word it thinks it heard wrong (misheard words included), a few low-confidence
    /// hallucinations, and — in a language with a phonetic key — silent-ending
    /// "corrections" that sound like what was said.
    private func syntheticSession(_ config: TargetLanguageConfig, id: String, errorRate: Double, rng: inout Rng,
                                  sentences: Int = 10) -> (SpeakSession, SpeakAnalysis, [SpeakMatch]) {
        var specs: [(String, SpokenLanguageTag)] = []
        var confidences: [Double] = []
        var wrong: [Bool] = []
        for s in 0..<sentences {
            wrong.append(rng.next() < errorRate)
            for w in 0..<6 {
                specs.append(("s\(s)w\(w)", .target))
                confidences.append(rng.next() < 0.15 ? 0.45 + 0.3 * rng.next() : 0.82 + 0.17 * rng.next())
            }
        }
        var words = SpeakFixtures.words(specs)
        for i in words.indices { words[i].confidence = confidences[i] }
        let session = SpeakSession(id: id, language: config.code, nativeLanguage: "en", level: .A2, mode: .speech, activity: .journal,
                                   route: .ownPipeline, startedAt: now, words: words,
                                   sentences: (0..<sentences).map { SpeakWordRange($0 * 6, $0 * 6 + 5) }, audioSeconds: 120)
        var issues: [SpeakIssue] = []
        var matches: [SpeakMatch] = []
        var uses: [SpeakUse] = []
        for s in 0..<sentences {
            let base = s * 6
            let use = SpeakWordRange(base, base + 1)
            if wrong[s] {
                issues.append(SpeakFixtures.issue(at: use, said: session.text(in: use), better: "fix\(s) form\(s)", confidence: 0.9))
            } else {
                let m = "m\(matches.count + 1)"
                matches.append(SpeakMatch(m: m, sentence: s, conceptId: "c-a", form: "form", range: use))
                uses.append(SpeakUse(m: m, verdict: .correct))
            }
            // Recogniser noise: the model calls a misheard word an error.
            for w in 2..<6 where (words[base + w].confidence ?? 1) < Tuning.speakMinWordConfidence {
                let r = SpeakWordRange(base + w, base + w)
                issues.append(SpeakFixtures.issue(at: r, said: words[base + w].text, better: "x\(base + w)", confidence: 0.9))
            }
            // A hallucinated, unsure finding on a clean word.
            issues.append(SpeakFixtures.issue(at: SpeakWordRange(base + 4, base + 4), said: words[base + 4].text, better: "h\(s)",
                                              confidence: 0.55))
            // A silent-ending "correction" (inaudible under the key; identity languages have none).
            if config.tokenizerId == FrenchPhoneticKey.tokenizerId {
                issues.append(SpeakFixtures.issue(at: SpeakWordRange(base + 5, base + 5), said: words[base + 5].text,
                                                  better: words[base + 5].text + "s", confidence: 0.95))
            }
        }
        return (session, SpeakAnalysis(sessionId: id, issues: issues, uses: uses), matches)
    }

    @Test func simGateRecogniserNoiseAloneNeverUnmasters() {
        for config in TargetLanguageConfig.testRuns {
            let s = store(config)
            EngineFixtures.prove(s, "c-a", from: now)
            var rng = Rng(state: 42)
            for session in 0..<30 {
                let (sess, a, m) = syntheticSession(config, id: "noise-\(session)", errorRate: 0, rng: &rng)
                _ = s.finalizeSpeakFixture(sess, analysis: a, matches: m, now: now + Double(2 + session) * day)
                #expect(s.concept("c-a")?.isProvenMastered == true, "\(config.code): session \(session) lost mastery to noise")
            }
            #expect(s.concept("c-a")?.lapsedAt == nil)
        }
    }

    /// Sessions within which a true 30% error rate must make a mastered concept slip.
    /// Was 3 under the speaking-only corroboration rule. Wave 2 replaced that rule with
    /// the mastery rule's hysteresis (`Tuning.masterySlipThreshold` after
    /// `Tuning.masterySlipMinAnswers` graded answers since the estimate last stood at
    /// the earn line). One credit and one miss are booked per session, so a 30%
    /// sentence error rate books about 50% accuracy at the speaking weight. Measured
    /// (seeded): a freshly proven concept slips in its 8th session, a long-held one in
    /// its 13th — early sessions' credits lift it back to the earn line and restart the
    /// count. The gate holds that it DOES slip, at the pace the owner's "over a
    /// meaningful number of answers" asks for, and never in the first session.
    private static let thirtyPercentSlipSessions = 14

    @Test func simGateATrueErrorRateOfThirtyPercentSlipsWithinFourteenSessions() {
        for config in TargetLanguageConfig.testRuns {
            // Freshly proven, and long-held (evidence at the weight-1 streak's fixed point).
            for longHeld in [false, true] {
                let s = store(config)
                EngineFixtures.prove(s, "c-a", from: now)
                if longHeld { for i in 0..<20 { s.recordConceptAnswer(conceptId: "c-a", correct: true, now: now + Double(i) * 3600) } }
                #expect(s.concept("c-a")?.isProvenMastered == true)
                var rng = Rng(state: 7)
                var slippedAt: Int? = nil
                for session in 0..<Self.thirtyPercentSlipSessions where slippedAt == nil {
                    let (sess, a, m) = syntheticSession(config, id: "err-\(session)", errorRate: 0.3, rng: &rng)
                    _ = s.finalizeSpeakFixture(sess, analysis: a, matches: m, now: now + Double(2 + session) * day)
                    if s.concept("c-a")?.isProvenMastered == false { slippedAt = session }
                }
                #expect(slippedAt != nil, "\(config.code) longHeld=\(longHeld): a 30% error rate must slip within \(Self.thirtyPercentSlipSessions) sessions")
                #expect(slippedAt.map { $0 >= 1 } ?? true, "one session never takes mastery away")
                #expect(s.concept("c-a")?.masteryStatus == .slipping, "and the learner sees it as needing a refresh")
            }
        }
    }

    @Test func simGateProductiveProofDaysMatchTheMasteryRule() {
        for config in TargetLanguageConfig.testRuns {
            let s = store(config)
            var rng = Rng(state: 99)
            // Five days, two sessions on each of days 1 and 3.
            let days: [Double] = [0, 1, 1, 2, 3, 3, 4]
            for (i, d) in days.enumerated() {
                let (sess, a, m) = syntheticSession(config, id: "proof-\(i)", errorRate: 0, rng: &rng)
                _ = s.finalizeSpeakFixture(sess, analysis: a, matches: m, now: now + d * day)
            }
            // The rule keeps the most recent `masteryProofDaysKept` days of each kind.
            let keep = max(Tuning.masteryProofMinDays, Tuning.masteryProofDaysKept)
            let expected = Set(Set(days.map { s.dayKey(now + $0 * day) }).sorted().suffix(keep))
            #expect(Set(s.concept("c-a")?.proof.productiveDays ?? []) == expected, "one productive day per day spoken, not per session")
            #expect(s.concept("c-a")?.proof.recognitionDays.isEmpty == true, "speaking proves production only")
        }
    }
}

@MainActor
private extension AppStore {
    /// The old lab fixtures supply a per-event clock separate from their transcript builder.
    func finalizeSpeakFixture(_ session: SpeakSession, analysis: SpeakAnalysis?, matches: [SpeakMatch],
                             now: Date) -> SpeakEvidencePlan {
        var fixture = session
        fixture.startedAt = now
        guard let origin = speakEvidenceOrigin(for: fixture) else {
            preconditionFailure("The fixture must have its originating learner and target active")
        }
        return recordSpeakSession(fixture, origin: origin, analysis: analysis, matches: matches)
    }
}
