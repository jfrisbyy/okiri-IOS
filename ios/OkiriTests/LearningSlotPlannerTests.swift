//
//  LearningSlotPlannerTests.swift
//  OkiriTests
//
//  FE-12: concept targets (the engine leads along the concept map; proven gaps
//  add weight) and the learning-slot planner (build plan §2.7): which learning
//  card fills a slot, the hard rules (recall on a later day, one card per concept
//  a session, no material no target), and that planning never writes evidence.
//  Ids and tokens only, never target-language text.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct LearningSlotPlannerTests {
    private let now = EngineFixtures.now
    private let today = "2027-01-15"
    private let yesterday = "2027-01-14"

    // MARK: - Fixtures

    private func input(_ id: String, level: CEFRLevel = .A1, category: GapCategory = .grammar,
                       state: Concept.MasteryState = .learning, mastery: Double = 0.5, observations: Double = 6,
                       proof: MasteryProof = MasteryProof(), lapsed: Bool = false, prerequisitesMet: Bool = true,
                       hasMaterial: Bool = true, gapSignals: Double = 0) -> ConceptTargetInput {
        let needs: [MasteryRequirement] = state == .mastered && MasteryRule.isProven(proof, category: category)
            ? [] : [.estimate] + MasteryRule.missingProof(proof, category: category)
        return ConceptTargetInput(conceptId: id, level: level, category: category, state: state, mastery: mastery,
                                  observations: observations, needs: needs, proof: proof, lapsed: lapsed,
                                  prerequisitesMet: prerequisitesMet, hasMaterial: hasMaterial, gapSignals: gapSignals)
    }

    private func proof(recognition: [String] = [], recall: [String] = [], productive: [String] = []) -> MasteryProof {
        var p = MasteryProof()
        for d in recognition { p.record([.recognition], dayKey: d) }
        for d in recall { p.record([.recall], dayKey: d) }
        for d in productive { p.record([.productive], dayKey: d) }
        return p
    }

    private func targets(_ inputs: [ConceptTargetInput], level: CEFRLevel = .A1) -> [String: ConceptTarget] {
        ConceptTargets.build(inputs, learnerLevel: level, today: today)
    }

    private func micro(_ concept: String) -> LearningCardCandidate {
        LearningCardCandidate(id: "micro:\(concept)", kind: .microLesson, conceptId: concept,
                              evidenceKinds: [.recognition, .recall, .productive], primaryEvidence: [.recognition],
                              teaches: true)
    }

    private func recall(_ concept: String) -> LearningCardCandidate {
        LearningCardCandidate(id: "recall:\(concept)", kind: .recallCheck, conceptId: concept,
                              evidenceKinds: [.recall, .productive])
    }

    private func scene(_ concept: String) -> LearningCardCandidate {
        LearningCardCandidate(id: "scene:\(concept)", kind: .scene, conceptId: concept, evidenceKinds: [.productive])
    }

    private func meaning(_ concept: String?, id: String) -> LearningCardCandidate {
        LearningCardCandidate(id: "check:\(id)", kind: .meaningCheck, conceptId: concept,
                              evidenceKinds: concept == nil ? [] : [.recognition])
    }

    private func profile(_ level: CEFRLevel = .A1) -> LearningPlannerProfile { LearningPlannerProfile(level: level) }

    // MARK: - Targets: the engine leads along the map

    @Test func levelImpliedUnknownsAreTargetsBeforeAnyEvidence() throws {
        let t = targets([
            input("at-level", level: .A1, state: .neverObserved, mastery: 0.5, observations: 0),
            input("below", level: .A1, state: .neverObserved, observations: 0),
            input("next-ready", level: .A2, state: .neverObserved, observations: 0, prerequisitesMet: true),
            input("next-blocked", level: .A2, state: .neverObserved, observations: 0, prerequisitesMet: false),
            input("two-above", level: .B1, state: .neverObserved, observations: 0),
        ], level: .A1)
        let atLevel = try #require(t["at-level"])
        #expect(atLevel.targetClass == .frontier && atLevel.isLevelImplied && atLevel.frontierFit == 1)
        #expect(atLevel.missingEvidence == [.recognition, .recall, .productive], "read from the mastery rule")
        #expect(t["next-ready"]?.frontierFit == Tuning.feedLVNextBandFactor, "the next step on the path, weaker")
        #expect(t["next-blocked"] == nil && t["two-above"] == nil, "not yet on the path")
        #expect(ConceptTargets.frontier(t, limit: 3) == ["at-level", "below", "next-ready"])
        #expect(ConceptTargets.frontier(t, limit: 0).isEmpty)
    }

    @Test func conceptsInPlayAreClassedAndProvenGapsAddWeight() throws {
        let t = targets([
            input("near", mastery: 0.8, proof: proof(recognition: [yesterday], recall: [yesterday])),
            input("weak", mastery: 0.3, observations: Tuning.minObservations),
            input("weak-unsure", mastery: 0.3, observations: Tuning.minObservations - 1),
            input("slipped", mastery: 0.8, lapsed: true),
            input("errors", mastery: 0.5, gapSignals: Tuning.feedLVProvenGapFull * 2),
            input("done", state: .mastered, mastery: 0.95,
                  proof: proof(recognition: [yesterday, today], recall: [today], productive: [today])),
            input("no-material", state: .neverObserved, observations: 0, hasMaterial: false),
        ])
        #expect(t["near"]?.targetClass == .nearMastery)
        #expect(t["near"]?.missingEvidence == [.productive], "a grammar concept still needs a productive use")
        #expect(t["weak"]?.targetClass == .weak)
        #expect(t["weak-unsure"]?.targetClass == .learning, "weak only after enough observations")
        #expect(t["slipped"]?.targetClass == .lapsed)
        #expect(t["errors"]?.gapWeight == 1 && t["near"]?.gapWeight == 0)
        #expect(t["done"] == nil, "a mastered concept is not a target")
        #expect(t["no-material"] == nil, "no material, no target (evidence integrity)")
    }

    @Test func recallWaitsForADayAfterTheFirstRecognition() throws {
        let t = targets([
            input("today-only", mastery: 0.8, proof: proof(recognition: [today])),
            input("earlier", mastery: 0.8, proof: proof(recognition: [yesterday])),
        ])
        #expect(t["today-only"]?.recallAllowedToday == false)
        #expect(t["today-only"]?.servableEvidence.contains(.recall) == false)
        #expect(t["earlier"]?.recallAllowedToday == true)
        // The planner never offers a recall check the same day as the first recognition.
        let session = LearningPlannerSession()
        #expect(!LearningSlotPlanner.isEligible(recall("today-only"), targets: t))
        #expect(LearningSlotPlanner.isEligible(recall("earlier"), targets: t))
        let pick = LearningSlotPlanner.pick([recall("today-only"), meaning(nil, id: "casual")], targets: t,
                                            session: session, profile: profile())
        #expect(pick == 1)
    }

    // MARK: - Planner

    @Test func dueRecallWinsOverTeachingTheSameConceptUntilIndependentSuccess() {
        let assisted = input("practice", proof: proof(recognition: [yesterday]))
        let independent = input("practice", proof: proof(recognition: [yesterday], recall: [today], productive: [today]))
        let candidates = [micro("practice"), recall("practice")]
        let session = LearningPlannerSession()
        #expect(LearningSlotPlanner.pick(candidates, targets: targets([assisted]), session: session, profile: profile()) == 1)
        #expect(LearningSlotPlanner.pick(candidates, targets: targets([independent]), session: session, profile: profile()) == 0)
    }

    @Test func aNearMasteryGrammarConceptMissingProductionGetsASceneOrTypedRecallNotAMicroLesson() throws {
        let t = targets([input("near", mastery: 0.85, proof: proof(recognition: [yesterday], recall: [yesterday]))])
        #expect(t["near"]?.servableEvidence == [.productive])
        let pool = [micro("near"), scene("near"), meaning("near", id: "m")]
        let pick = try #require(LearningSlotPlanner.pick(pool, targets: t, session: LearningPlannerSession(),
                                                         profile: profile()))
        #expect(pool[pick].kind == .scene)
        let withRecall = [micro("near"), recall("near")]
        let second = try #require(LearningSlotPlanner.pick(withRecall, targets: t, session: LearningPlannerSession(),
                                                           profile: profile()))
        #expect(withRecall[second].kind == .recallCheck)
        // Missing recall AND a productive use: typed recall books both at once, so it beats a scene.
        let both = targets([input("both", mastery: 0.85, proof: proof(recognition: [yesterday]))])
        let mixed = [scene("both"), recall("both"), micro("both")]
        let third = try #require(LearningSlotPlanner.pick(mixed, targets: both, session: LearningPlannerSession(),
                                                          profile: profile()))
        #expect(mixed[third].kind == .recallCheck)
        // Say it is unscored practice: it serves no proof kind, so it earns no certNeed.
        let sayIt = LearningCardCandidate(id: "sayit:near", kind: .sayIt, conceptId: "near")
        let v = LearningSlotPlanner.value(sayIt, targets: t, session: LearningPlannerSession(), profile: profile())
        #expect(v < LearningSlotPlanner.value(scene("near"), targets: t, session: LearningPlannerSession(), profile: profile()))
    }

    @Test func theEngineTeachesALevelImpliedUnknownAndProvenGapsBreakTies() throws {
        let t = targets([
            input("new-a", state: .neverObserved, observations: 0),
            input("new-b", state: .neverObserved, observations: 0, gapSignals: Tuning.feedLVProvenGapFull),
        ])
        let pool = [micro("new-a"), micro("new-b"), meaning(nil, id: "casual")]
        let pick = try #require(LearningSlotPlanner.pick(pool, targets: t, session: LearningPlannerSession(), profile: profile()))
        #expect(pool[pick].conceptId == "new-b", "proven gaps are additive on top of the level-implied target")
        let noGap = [micro("new-a"), meaning(nil, id: "casual")]
        #expect(LearningSlotPlanner.pick(noGap, targets: t, session: LearningPlannerSession(), profile: profile()) == 0,
                "a level-implied unknown is taught before any evidence exists")
    }

    @Test func beginnersGetAWordPackAsTheFirstLearningCard() throws {
        let t = targets([input("new-a", state: .neverObserved, observations: 0)])
        let pack = LearningCardCandidate(id: "pack:core-1", kind: .wordPack, lemmaIds: [11, 12, 13, 14], packId: "core-1")
        let pool = [micro("new-a"), pack, meaning(nil, id: "casual")]
        var beginner = profile(.A1)
        beginner.unprovenShare = { _ in 1 }
        let pick = try #require(LearningSlotPlanner.pick(pool, targets: t, session: LearningPlannerSession(), profile: beginner))
        #expect(pool[pick].kind == .wordPack, "coreNeed(A1) makes packs lead early learning slots")
        var advanced = profile(.C1)
        advanced.unprovenShare = { _ in 0.5 }
        let later = try #require(LearningSlotPlanner.pick(pool, targets: t, session: LearningPlannerSession(), profile: advanced))
        #expect(pool[later].kind == .microLesson, "less core-word need later")
    }

    @Test func aConceptIsShownOnceASessionUnlessNothingElseIsLeft() throws {
        let t = targets([input("weak", mastery: 0.2, observations: 8), input("other", mastery: 0.5)])
        var session = LearningPlannerSession()
        session.shown(micro("weak"))
        let pool = [meaning("weak", id: "w"), meaning("other", id: "o")]
        let pick = try #require(LearningSlotPlanner.pick(pool, targets: t, session: session, profile: profile()))
        #expect(pool[pick].conceptId == "other", "the weak concept is worth more, but it already had its card")
        let only = [meaning("weak", id: "w")]
        #expect(LearningSlotPlanner.pick(only, targets: t, session: session, profile: profile()) == 0,
                "the same concept again only when nothing else exists")
        #expect(LearningSlotPlanner.pick([], targets: t, session: session, profile: profile()) == nil)
    }

    /// Bundled speaking prompts serve no concept and never run out. Alone they are not "something else left":
    /// they used to take every learning slot once each concept in play had had its one card.
    @Test func speakingPromptsAloneDoNotShutOutTheConceptsAlreadyShown() throws {
        let t = targets([input("weak", mastery: 0.2, observations: 8), input("other", mastery: 0.5)])
        var session = LearningPlannerSession()
        session.shown(micro("weak"))
        session.shown(micro("other"))
        let prompt = LearningCardCandidate(id: "speak:p1", kind: .speakPrompt)
        let mixed = [prompt, meaning("weak", id: "w")]
        let pick = try #require(LearningSlotPlanner.pick(mixed, targets: t, session: session, profile: profile()))
        #expect(mixed[pick].id == "check:w", "a check on a concept already shown is worth more than a casual prompt")
        // A concept the session has not touched still goes before both.
        let withNew = mixed + [meaning("new", id: "n")]
        let third = targets([input("weak", mastery: 0.2, observations: 8), input("other", mastery: 0.5),
                             input("new", mastery: 0.5)])
        let fresh = try #require(LearningSlotPlanner.pick(withNew, targets: third, session: session, profile: profile()))
        #expect(withNew[fresh].conceptId == "new")
        // With nothing but prompts on offer a prompt fills the slot, as before.
        #expect(LearningSlotPlanner.pick([prompt], targets: t, session: session, profile: profile()) == 0)
    }

    @Test func theFlowBiasEasesOffTeachingAndProductionAndStretchesWhenCruising() throws {
        let t = targets([input("new-a", state: .neverObserved, observations: 0), input("in-play", mastery: 0.5)])
        let pool = [micro("new-a"), meaning("in-play", id: "m"), scene("in-play")]
        var session = LearningPlannerSession()
        session.bias = .ease
        let eased = try #require(LearningSlotPlanner.pick(pool, targets: t, session: session, profile: profile()))
        #expect(pool[eased].kind == .meaningCheck, "after a miss: an easy recognition card")
        session.bias = .stretch
        let stretched = try #require(LearningSlotPlanner.pick([micro("new-a"), meaning(nil, id: "casual")], targets: t,
                                                              session: session, profile: profile()))
        #expect(stretched == 0, "cruising: teach the next concept on the path")
        // Production fatigue and the repeat-kind penalty.
        var tired = LearningPlannerSession()
        tired.productionCards = Tuning.feedLVProductionFatigueCards
        tired.lastKind = .scene
        let fresh = LearningSlotPlanner.value(scene("in-play"), targets: t, session: LearningPlannerSession(), profile: profile())
        let worn = LearningSlotPlanner.value(scene("in-play"), targets: t, session: tired, profile: profile())
        #expect(abs((fresh - worn) - (-Tuning.feedLVProductionFatigue - Tuning.feedLVRepeatKind)) < 1e-9)
    }

    @Test func feedCardsAdaptIntoCandidates() throws {
        let okiri = FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil)
        let lesson = FeedMicroLesson(conceptId: "c1", conceptName: "n", rule: "r", exampleFrench: nil, exampleEnglish: nil,
                                     commonMistake: nil, items: [])
        let microItem = FeedItem(id: "micro:c1", kind: .microLesson, topic: .learning, level: .A1, title: "t", source: okiri,
                                 microLesson: lesson)
        let m = try #require(LearningCardCandidate.from(microItem))
        #expect(m.kind == .microLesson && m.teaches && m.mainEvidence == [.recognition] && m.conceptId == "c1")
        let casual = FeedItem(id: "check:g", kind: .quickCheck, topic: .learning, level: nil, title: "t", source: okiri,
                              quickCheck: FeedQuickCheck(gapId: "g", french: "w", options: ["a", "b", "c"], correctIndex: 0))
        let c = try #require(LearningCardCandidate.from(casual))
        #expect(c.kind == .meaningCheck && c.evidenceKinds.isEmpty && c.conceptId == nil)
        let prompt = FeedItem(id: "speak:p", kind: .speakPrompt, topic: .learning, level: nil, title: "t", source: okiri)
        #expect(LearningCardCandidate.from(prompt)?.kind == .speakPrompt)
        #expect(LearningCardCandidate.from(prompt)?.kind.isProduction == true)
        let clip = FeedItem(id: "news:n", kind: .news, topic: .news, level: .A1, title: "t",
                            source: FeedSource(creator: "o", platform: .news, url: nil))
        #expect(LearningCardCandidate.from(clip) == nil)
    }

    // MARK: - Through the store and the model

    private func stubSources(prefix: String) -> FeedSources {
        FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                if request.page < 6 {
                    batch.items = (0..<Tuning.feedPageSize).map { i in
                        FeedItem(id: "news:\(prefix)-\(request.page)-\(i)", kind: .news, topic: .news, level: .A1,
                                 title: "t", source: FeedSource(creator: "outlet-\(prefix)-\(request.page)-\(i)",
                                                                platform: .news, url: nil))
                    }
                }
                return batch
            },
            transcript: { _ in .noCaptions }
        )
    }

    @Test func theStoreTargetsOnlyConceptsWithMaterial() {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: ["present-er-verbs"], itemsEach: 6)
        s.gaps = s.foundationContent(now)
        let t = s.feedConceptTargets(now: now)
        #expect(t["present-er-verbs"]?.targetClass == .frontier, "taught before any evidence")
        #expect(t.keys.allSatisfy { s.hasTeachableMaterial($0, now: now) })
        // An error on the concept is a proven gap.
        if let gap = s.gaps.first(where: { $0.conceptId == "present-er-verbs" }) {
            s.recordError(gap: gap, userAnswer: "zzq", correctAnswer: "x", now: now)
        }
        #expect((s.feedConceptTargets(now: now)["present-er-verbs"]?.gapWeight ?? 0) > 0)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theFeedLeadsAlongTheMapAndPlanningWritesNoEvidence(_ language: TargetLanguageConfig) async {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: ["present-er-verbs"], itemsEach: 6)
        s.gaps = s.foundationContent(now)
        let before = s.concepts
        let gapsBefore = s.gaps
        let model = FeedModel(store: s, language: language, sources: stubSources(prefix: language.code), seed: 3)
        await model.load(now: now)
        await model.loadMoreIfNeeded(currentIndex: model.items.count - 1, now: now)
        #expect(s.concepts == before && s.gaps == gapsBefore, "the planner decides which card, never writes evidence")
        let micro = model.items.filter { $0.kind == .microLesson }
        if language.readiness.offersConceptCards {
            #expect(micro.contains { $0.microLesson?.conceptId == "present-er-verbs" },
                    "a never-met concept at the learner's level is taught on the feed")
        } else {
            #expect(micro.isEmpty && !model.items.contains { $0.kind == .quickCheck }, "no concept map, no concept cards")
        }
    }
}
