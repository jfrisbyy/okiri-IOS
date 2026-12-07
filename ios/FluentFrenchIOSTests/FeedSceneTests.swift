//
//  FeedSceneTests.swift
//  FluentFrenchIOSTests
//
//  Talk and Text cards in For you (pass 3): scenes built on the feed's proving
//  targets from the authored scenario library, replies judged by the scene judge
//  and booked through the store's evidence API, a tapped suggestion never judged,
//  scrolling away ending the scene, and scenes staying a minority of the feed.
//  The conversation service is stubbed with tokens; no French is written here.
//

import Foundation
import Testing
@testable import FluentFrenchIOS

/// A checker with a fixed verdict.
private struct FixedChecker: SceneUseChecker {
    let verdict: SceneCheckVerdict
    func check(reply: String, conceptName: String, form: String, level: CEFRLevel) async -> SceneCheckVerdict {
        verdict
    }
}

@MainActor
struct FeedSceneTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day
    private let concept = "present-er-verbs"

    // MARK: - Fixtures

    private func store(_ ids: [String], itemsEach: Int = 6) -> AppStore {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: ids, itemsEach: itemsEach)
        s.gaps = s.foundationContent(now)
        return s
    }

    /// The conversation service, stubbed: the character answers "tutor-<n>", a hint is "hint-<n>".
    private func responder(_ verdict: SceneCheckVerdict = .unavailable, failing: Bool = false) -> FeedSceneResponder {
        FeedSceneResponder(
            reply: { _, _, history, _ in
                failing ? .failure(.offline) : .success(ConverseReply(french: "tutor-\(history.count)", english: "t",
                                                                      correction: nil))
            },
            hint: { _, _, history in .success(ConverseReply(french: "hint-\(history.count)", english: "h", correction: nil)) },
            checker: FixedChecker(verdict: verdict))
    }

    private func news(_ id: String) -> FeedItem {
        FeedItem(id: "news:\(id)", kind: .news, topic: .news, level: .A1, title: "t-\(id)",
                 source: FeedSource(creator: "outlet-\(id)", platform: .news, url: nil))
    }

    /// Scene cards for the store's proving targets (each concept touched once, so it is a target).
    private func sceneCards(_ s: AppStore, _ ids: [String]) -> [FeedItem] {
        for id in ids { s.recordConceptAnswer(conceptId: id, correct: true, evidence: [.recognition], now: now) }
        return s.feedSceneCards(targets: s.feedProvingTargets(now: now), now: now)
    }

    private func form(_ s: AppStore, _ id: String) throws -> String {
        try #require(s.sceneTarget(for: id, now: now)?.forms.first?.display)
    }

    // MARK: - Building

    @Test func scenesTargetTheProvingConceptsOnAuthoredScenarios() throws {
        let s = store([concept, "definite-articles"])
        let cards = sceneCards(s, [concept, "definite-articles"])
        #expect(cards.count == Tuning.feedScenePoolSize)
        #expect(cards.map(\.kind) == [.talkScene, .textScene], "Talk and Text in turn")
        let targets = Set(s.feedProvingTargets(now: now).map(\.conceptId))
        for card in cards {
            let scene = try #require(card.scene)
            #expect(targets.contains(scene.conceptId), "a scene serves a proving target")
            #expect(card.proving?.requirement == .productive, "a grammar concept missing a productive use")
            #expect(card.id == "scene:\(scene.mode.rawValue):\(scene.conceptId):\(s.dayKey(now))")
            #expect(card.topic == .learning && !card.kind.isContent)
            let scenario = try #require(ConverseScenario.all.first { $0.id == scene.scenarioId })
            #expect(scene.opening == scenario.greetingFrench && scene.openingEnglish == scenario.greetingEnglish,
                    "the opening line is the scenario's own")
            #expect(scene.starter == scenario.starterPhraseFrench && scene.situation == scenario.description)
            #expect(scenario.requiredLevel.order <= s.learnerLevel.order)
            #expect(card.why == FeedReason.proving.line(language: .french, kind: card.kind))
        }
        // The same day rebuilds the same cards.
        #expect(s.feedSceneCards(targets: s.feedProvingTargets(now: now), now: now).map(\.id) == cards.map(\.id))
        #expect(s.feedSceneCards(targets: s.feedProvingTargets(now: now), limit: 0, now: now).isEmpty)
    }

    @Test func aConceptWithNoFormsToJudgeGetsNoScene() {
        let s = store([concept])
        // A target the judge cannot match (no authored items) is skipped.
        let ghost = FeedProvingTarget(conceptId: "definite-articles", requirement: .productive, needs: [.productive])
        #expect(s.feedSceneCards(targets: [ghost], now: now).isEmpty)
    }

    @Test func theScenarioLibraryAndTheTutorBrief() throws {
        #expect(FeedScenes.scenarios(atOrBelow: .A1).allSatisfy { $0.requiredLevel == .A1 })
        #expect(FeedScenes.scenarios(atOrBelow: .C2).count == ConverseScenario.all.count)
        let a1 = FeedScenes.scenarios(atOrBelow: .A1)
        let pick = FeedScenes.scenario(for: "c1", dayKey: "2027-01-15", mode: .talk, among: a1)
        #expect(pick != nil && pick == FeedScenes.scenario(for: "c1", dayKey: "2027-01-15", mode: .talk, among: a1))
        #expect(FeedScenes.scenario(for: "c1", dayKey: "d", mode: .talk, among: []) == nil)
        #expect(FeedScenes.mode(at: 0) == .talk && FeedScenes.mode(at: 1) == .text && FeedScenes.mode(at: 2) == .talk)

        let base = try #require(a1.first)
        let scene = FeedScenes.scene(.text, scenario: base, conceptId: "c1", conceptName: "Concept One", isRefresher: false)
        let tutor = try #require(FeedScenes.tutorScenario(for: scene))
        #expect(tutor.description.contains("Concept One") && tutor.description.hasPrefix(base.description))
        #expect(tutor.greetingFrench == base.greetingFrench && tutor.id == base.id)

        let ordered = FeedScenes.ordered([
            FeedProvingTarget(conceptId: "rest", requirement: .recall, needs: [.recall]),
            FeedProvingTarget(conceptId: "refresh", requirement: .estimate, needs: [.estimate], isRefresher: true),
            FeedProvingTarget(conceptId: "use", requirement: .recognition, needs: [.recognition, .productive]),
        ])
        #expect(ordered.map(\.conceptId) == ["use", "refresh", "rest"])
    }

    // MARK: - Playing a scene

    @Test func aSpokenReplyUsingTheFormIsAProductiveUse() async throws {
        let s = store([concept])
        let card = try #require(sceneCards(s, [concept]).first { $0.kind == .talkScene })
        let scenes = FeedSceneController(store: s, responder: responder(.confirmed))
        scenes.start(card)
        let opening = try #require(scenes.state(for: card))
        #expect(opening.turns.count == 1 && opening.turns[0].role == .tutor && opening.turns[0].french == card.scene?.opening)
        #expect(opening.suggestions.isEmpty, "Talk answers out loud")
        #expect(opening.status == .waiting)

        let when = now.addingTimeInterval(day)
        let used = try form(s, concept)
        let task = try #require(scenes.send(card, reply: "x \(used) y", source: .spoken, now: when))
        #expect(scenes.state(for: card)?.status == .replying)
        #expect(scenes.send(card, reply: "again", source: .spoken, now: when) == nil, "one turn at a time")
        await task.value
        let state = try #require(scenes.state(for: card))
        #expect(state.turns.map(\.role) == [.tutor, .user, .tutor] && state.turns.last?.french == "tutor-2")
        #expect(state.status == .waiting && state.learnerTurns == 1)
        guard case .correctUse(_, let confirmed)? = state.latestJudgement else {
            Issue.record("expected a credited use"); return
        }
        #expect(confirmed)
        let c = try #require(s.concept(concept))
        #expect(c.proof.productiveDays.contains(s.dayKey(when)), "booked through the evidence API")
        #expect(s.practisedOn(when), "a scene is learning activity for the streak")
        let judged = try #require(state.latestJudgement)
        #expect(FeedSceneFlow.judgementLine(judged, conceptName: "C") == "Nice: you used C.")
    }

    @Test func aTappedSuggestionIsNeverJudgedAndATypedMisuseIsAMiss() async throws {
        let s = store([concept, "definite-articles"])
        let card = try #require(sceneCards(s, [concept, "definite-articles"]).first {
            $0.kind == .textScene && $0.scene?.conceptId == concept
        })
        let scene = try #require(card.scene)
        let scenes = FeedSceneController(store: s, responder: responder(.rejected))
        scenes.start(card)
        #expect(scenes.state(for: card)?.suggestions == [scene.starter], "the scenario's starter is the first suggestion")

        let when = now.addingTimeInterval(day)
        let before = try #require(s.concept(concept))
        // Tapping the suggestion — even one that held the form — is not the learner's production.
        await scenes.send(card, reply: "x \(try form(s, concept)) y", source: .suggestion, now: when)?.value
        let afterTap = try #require(s.concept(concept))
        #expect(afterTap.observationCount == before.observationCount && afterTap.proof == before.proof)
        #expect(scenes.state(for: card)?.judgements.isEmpty == true)
        #expect(s.practisedOn(when), "it still counts the day")
        #expect(scenes.state(for: card)?.suggestions == ["hint-3"], "the thread continues with a fresh suggestion")

        // A typed reply the check rejects is a tested miss.
        await scenes.send(card, reply: "x \(try form(s, concept)) y", source: .typed, now: when)?.value
        let state = try #require(scenes.state(for: card))
        guard case .misuse? = state.latestJudgement else { Issue.record("expected a misuse"); return }
        let afterMiss = try #require(s.concept(concept))
        #expect(afterMiss.beta > afterTap.beta && afterMiss.observationCount > afterTap.observationCount)
        #expect(!afterMiss.proof.has(.productive))
        let missed = try #require(state.latestJudgement)
        let line = try #require(FeedSceneFlow.judgementLine(missed, conceptName: "C"))
        #expect(!line.lowercased().contains("wrong") && !line.lowercased().contains("worse"), "warm, never a score")

        // A reply that never tries the form books nothing but the day.
        let observed = afterMiss.observationCount
        await scenes.send(card, reply: "hello there friend", source: .typed, now: when)?.value
        #expect(s.concept(concept)?.observationCount == observed)
        #expect(scenes.state(for: card)?.latestJudgement == .notUsed)
        #expect(FeedSceneFlow.judgementLine(.notUsed, conceptName: "C") == nil, "no feedback line for it")
    }

    @Test func scrollingAwayEndsTheSceneButKeepsTheJudgement() async throws {
        let s = store([concept])
        let card = try #require(sceneCards(s, [concept]).first)
        let model = FeedModel(store: s, sources: FeedSources(fetch: { _ in FeedSourceBatch() }, transcript: { _ in .noCaptions }),
                              seed: 3, sceneResponder: responder(.unavailable))
        model.scenes.start(card)
        let when = now.addingTimeInterval(day)
        let used = try form(s, concept)
        let task = try #require(model.scenes.send(card, reply: "x \(used) y", source: .spoken, now: when))
        model.cardDidAppear(card, now: when)
        model.cardDidDisappear(card, now: when)
        await task.value
        let state = try #require(model.scenes.state(for: card))
        #expect(state.status == .left && state.status.isOver)
        #expect(state.turns.map(\.role) == [.tutor, .user], "the character's late reply is dropped")
        #expect(state.latestJudgement != nil && s.concept(concept)?.proof.has(.productive) == true,
                "the reply the learner gave keeps its judgement")
        #expect(model.scenes.send(card, reply: "more words here", source: .spoken, now: when) == nil, "over is over")
        model.scenes.start(card)
        #expect(model.scenes.state(for: card)?.status == .left, "a scene that is over stays over")
    }

    @Test func aSceneWrapsUpAfterItsTurnsAndAFailureCanBeRetried() async throws {
        let s = store([concept])
        let card = try #require(sceneCards(s, [concept]).first)
        let scenes = FeedSceneController(store: s, responder: responder())
        scenes.start(card)
        for turn in 0..<Tuning.feedSceneMaxLearnerTurns {
            await scenes.send(card, reply: "reply number \(turn)", source: .typed, now: now)?.value
        }
        #expect(scenes.state(for: card)?.status == .finished)
        #expect(scenes.send(card, reply: "one more time", source: .typed, now: now) == nil)

        let broken = FeedSceneController(store: s, responder: responder(failing: true))
        broken.start(card)
        await broken.send(card, reply: "words words", source: .typed, now: now)?.value
        #expect(broken.state(for: card)?.status == .failed(.offline))
        await broken.retry(card)?.value
        #expect(broken.state(for: card)?.status == .failed(.offline))
        #expect(broken.state(for: card)?.turns.count == 2, "a failure is never faked as a line")
        #expect(broken.retry(news("n")) == nil)
    }

    // MARK: - A minority of the feed

    @Test func scenesShareOneSlotAndStayAMinority() {
        let context = FeedRankContext(level: .A1, taste: FeedTaste(), now: now, watchingUnlocked: true, language: .french)
        func scene(_ i: Int, _ mode: FeedSceneMode) -> FeedItem {
            let s = FeedScene(mode: mode, scenarioId: "cafe", title: "t", situation: "s", emoji: "e", opening: "o",
                              openingEnglish: "o", starter: "s", starterEnglish: "s", conceptId: "c\(i)",
                              conceptName: "C", isRefresher: false)
            return FeedScenes.item(s, level: .A1, dayKey: "d\(i)", tag: nil, language: .french)
        }
        let pool = (0..<10).map { scene($0, .talk) } + (0..<10).map { scene($0, .text) }
        var ranker = FeedRanker(seed: 4)
        let page = ranker.compose(candidates: (0..<40).map { news("m\($0)") }, quickChecks: [], speakPrompts: [],
                                  context: context, maxContent: 40, scenes: pool)
        let placed = page.items.filter { $0.kind == .talkScene || $0.kind == .textScene }
        #expect(!placed.isEmpty)
        #expect(placed.count <= 40 / Tuning.feedSceneEvery, "one slot every \(Tuning.feedSceneEvery) content cards")
        #expect(Set(placed.prefix(2).map(\.kind)) == [.talkScene, .textScene], "Talk and Text alternate")
        #expect(Double(page.items.filter { !$0.kind.isContent }.count) <= Tuning.feedMaxInsertShare * 40)

        var hidden = FeedTaste()
        hidden.hiddenKinds.insert(.talkScene)
        var other = FeedRanker(seed: 4)
        let textOnly = other.compose(candidates: (0..<40).map { news("m\($0)") }, quickChecks: [], speakPrompts: [],
                                     context: FeedRankContext(level: .A1, taste: hidden, now: now, watchingUnlocked: true,
                                                              language: .french),
                                     maxContent: 40, scenes: pool)
        #expect(!textOnly.items.contains { $0.kind == .talkScene } && textOnly.items.contains { $0.kind == .textScene },
                "each kind can be turned off on its own")
    }
}
