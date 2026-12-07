//
//  SceneJudgeTests.swift
//  FluentFrenchIOSTests
//
//  The scene judge (D7): a pure pattern match on target forms derived from a
//  concept's authored items, with an optional LLM check on top that only ever
//  sees a matched reply. The synthetic cases use tokens; the content case reads
//  the shipped FoundationContent.json and only checks the matcher against the
//  content's own sentences — no French is written here.
//

import Foundation
import Testing
@testable import FluentFrenchIOS

/// A checker that answers a fixed verdict and counts how often it was asked.
private actor CountingChecker: SceneUseChecker {
    let verdict: SceneCheckVerdict
    private(set) var calls = 0

    init(_ verdict: SceneCheckVerdict) { self.verdict = verdict }

    func check(reply: String, conceptName: String, form: String, level: CEFRLevel) async -> SceneCheckVerdict {
        calls += 1
        return verdict
    }
}

@MainActor
struct SceneJudgeTests {
    private let now = EngineFixtures.now

    private func item(_ id: String, concept: String = "c1", fr: String, blank: String, alts: [String] = [],
                      testable: Bool = true) -> GapItem {
        var g = EngineFixtures.gap(id, concept: concept)
        g.frenchWord = fr
        g.blankForm = blank
        g.acceptedAnswers = alts
        g.isTestable = testable
        return g
    }

    // MARK: - Forms

    @Test func formsComeFromBlanksAlternativesAndFramedHeadwords() {
        let items = [
            item("i1", fr: "alpha... omega", blank: "alpha beta omega", alts: ["alpha beta omega"]),
            item("i2", fr: "gamma", blank: "gammas", alts: ["gammes"]),
            item("i3", fr: "xy", blank: "xy"),
            item("i4", fr: "zeta", blank: "zeta", testable: false),
        ]
        let forms = SceneTargets.forms(from: items)
        #expect(forms.map(\.display) == ["alpha beta omega", "alpha... omega", "gammas", "gammes"],
                "longest first, deduped; a lone short word and an untestable label give nothing")
        #expect(forms.first { $0.display == "alpha... omega" }?.segments == [["alpha"], ["omega"]])
        var saved = item("i5", fr: "theta", blank: "theta")
        saved.sourceType = .reading
        var probe = item("i6", fr: "iota", blank: "iota")
        probe.isProbe = true
        #expect(SceneTargets.forms(from: [saved, probe]).isEmpty, "only the content's own items")
        #expect(SceneTargets.form("  ") == nil && SceneTargets.form("ab") == nil)
        #expect(SceneTargets.form("l'ab")?.segments == [["l", "ab"]], "an elided pair is two words, not a short one")
        #expect(SceneTargets.isFrame("ne… pas") && SceneTargets.isFrame("ne... pas") && !SceneTargets.isFrame("ne pas"))
    }

    // MARK: - The pattern match (pure)

    private var target: SceneTarget {
        SceneTarget(conceptId: "c1", conceptName: "C1", forms: SceneTargets.forms(from: [
            item("i1", fr: "alpha... omega", blank: "alpha beta omega"),
            item("i2", fr: "gamma", blank: "gammas"),
        ]))
    }

    @Test func aReplyUsesAFormContiguouslyOrAsAFrame() {
        #expect(SceneJudge.match(reply: "Yes, gammas please.", target: target) == .used(form: "gammas"))
        #expect(SceneJudge.match(reply: "I alpha beta omega today", target: target) == .used(form: "alpha beta omega"),
                "the longest form wins")
        #expect(SceneJudge.match(reply: "Alpha w1 w2 omega now", target: target) == .used(form: "alpha... omega"),
                "a frame wraps words")
        let tooWide = "alpha " + Array(repeating: "w", count: Tuning.sceneJudgeMaxFrameGapWords + 1).joined(separator: " ") + " omega"
        #expect(SceneJudge.match(reply: tooWide, target: target) == .notUsed, "a frame stretched too far is not one")
        #expect(SceneJudge.match(reply: "omega then alpha", target: target) == .notUsed, "in order")
        #expect(SceneJudge.match(reply: "GÂMMAS, oui", target: target) == .used(form: "gammas"), "accents and case fold")
        #expect(SceneJudge.match(reply: "gammasx yes", target: target) == .notUsed, "whole words only")
        #expect(SceneJudge.match(reply: "gammas", target: target) == .notUsed, "a one-word reply is not judged")
    }

    // MARK: - The LLM check on top

    @Test func theCheckerOnlySeesMatchedRepliesAndDecidesOnTop() async {
        let silent = CountingChecker(.confirmed)
        #expect(await SceneJudgeService.judge(reply: "nothing here at all", target: target, level: .A1,
                                              checker: silent) == .notUsed)
        #expect(await silent.calls == 0, "a reply that never tried the form costs no model call")

        let reply = "Yes, gammas please."
        #expect(await SceneJudgeService.judge(reply: reply, target: target, level: .A1,
                                              checker: CountingChecker(.confirmed))
                == .correctUse(form: "gammas", confirmedByModel: true))
        #expect(await SceneJudgeService.judge(reply: reply, target: target, level: .A1,
                                              checker: CountingChecker(.rejected)) == .misuse(form: "gammas"))
        #expect(await SceneJudgeService.judge(reply: reply, target: target, level: .A1,
                                              checker: OfflineSceneUseChecker())
                == .correctUse(form: "gammas", confirmedByModel: false), "offline, the pattern match stands")
    }

    @Test func theLiveCheckersAnswerIsParsedConservatively() {
        #expect(LiveSceneUseChecker.parse(#"{"correct":true}"#) == .confirmed)
        #expect(LiveSceneUseChecker.parse("Sure! ```json\n{\"correct\": false}\n```") == .rejected)
        #expect(LiveSceneUseChecker.parse("I think so") == .unavailable, "unreadable is never a rejection")
        #expect(LiveSceneUseChecker.parse(#"{"correct":"yes"}"#) == .unavailable)
    }

    // MARK: - Booking

    @Test func aCreditedUseIsAProductiveUseAndARejectedOneAMiss() async throws {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: ["present-er-verbs"], itemsEach: 3)
        let sceneTarget = try #require(s.sceneTarget(for: "present-er-verbs", now: now))
        #expect(sceneTarget.forms.map(\.display).contains("present-er-verbs-w0"))
        #expect(s.sceneTarget(for: "no-such-concept", now: now) == nil)

        let reply = "x present-er-verbs-w1 y"
        let used = await s.judgeSceneReply(reply, conceptId: "present-er-verbs", checker: OfflineSceneUseChecker(), now: now)
        #expect(used == .correctUse(form: "present-er-verbs-w1", confirmedByModel: false))
        let concept = try #require(s.concept("present-er-verbs"))
        #expect(concept.proof.productiveDays == [s.dayKey(now)] && concept.alpha > 1)
        #expect(concept.isProvisional == false && concept.nextCheckInAt == nil, "never a check-in")

        let alphaBefore = concept.alpha
        let betaBefore = concept.beta
        let missed = await s.judgeSceneReply(reply, conceptId: "present-er-verbs", checker: CountingChecker(.rejected), now: now)
        #expect(missed == .misuse(form: "present-er-verbs-w1"))
        let after = try #require(s.concept("present-er-verbs"))
        #expect(after.beta > betaBefore - 0.0001 && after.alpha <= alphaBefore, "a misuse is a tested miss")

        let observed = after.observationCount
        let ignored = await s.judgeSceneReply("hello there friend", conceptId: "present-er-verbs",
                                              checker: CountingChecker(.confirmed), now: now)
        #expect(ignored == .notUsed && s.concept("present-er-verbs")?.observationCount == observed,
                "a reply that did not try the form books nothing")
        #expect(s.practisedOn(now))
    }

    // MARK: - Shipped content: every grammar item's own sentence uses its concept's form

    private func shippedFile() -> FoundationContentFile? {
        let candidates = [
            URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
                .appendingPathComponent("FluentFrenchIOS/Resources/FoundationContent.json"),
            URL(fileURLWithPath: FileManager.default.currentDirectoryPath).appendingPathComponent("Resources/FoundationContent.json"),
        ]
        for url in candidates {
            if let data = try? Data(contentsOf: url),
               let file = try? JSONDecoder().decode(FoundationContentFile.self, from: data) { return file }
        }
        return nil
    }

    @Test func theJudgeIsBuiltFromAuthoredContentAndRecognisesItsOwnSentences() throws {
        let file = try #require(shippedFile(), "the shipped content must be readable")
        let gaps = FoundationContentLoader.gaps(from: file, now: now)
        let categories = Dictionary(ConceptTaxonomy.seed().map { ($0.id, $0.category) }, uniquingKeysWith: { a, _ in a })
        let grammar = Set(gaps.compactMap { $0.conceptId }).filter { categories[$0] == .grammar }
        #expect(!grammar.isEmpty)
        var unmatched: [String] = []
        var judged = 0
        for conceptId in grammar.sorted() {
            let items = gaps.filter { $0.conceptId == conceptId }
            let target = try #require(SceneTargets.target(conceptId: conceptId, conceptName: conceptId, items: items),
                                      "\(conceptId) has scene forms")
            for item in items where item.isTestable {
                // An item whose own form is a lone short word gives the judge nothing to
                // credit on its own; every other item's example must read as a use.
                guard let own = SceneTargets.form(AnswerGrader.blankForm(for: item)) else { continue }
                let words = ShadowingScorer.parts(of: item.exampleSentence)
                guard words.count >= Tuning.sceneJudgeMinReplyWords else { continue }
                judged += 1
                if !SceneJudge.occurs(own, in: words) || SceneJudge.match(reply: item.exampleSentence, target: target) == .notUsed {
                    unmatched.append("\(conceptId): \(item.exampleSentence)")
                }
            }
        }
        #expect(judged > 100)
        #expect(unmatched.isEmpty, "\(unmatched.prefix(10))")
    }
}
