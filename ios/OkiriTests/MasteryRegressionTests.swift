//
//  MasteryRegressionTests.swift
//  OkiriTests
//
//  "Mastery can go backwards; the level can't" (pass 3). A concept the rule
//  counted mastered goes back to "learning" when the learner keeps making errors
//  with it — in Talk and Text scenes, typed answers, reviews or check-ins — and
//  the feed brings it back as a refresher. The displayed level never drops, and
//  nothing the learner reads says they are getting worse. The last test runs the
//  whole loop headless, through the real `FeedModel`. Tokens, not French.
//

import Foundation
import Testing
@testable import Okiri

private struct FixedChecker: SceneUseChecker {
    let verdict: SceneCheckVerdict
    func check(reply: String, conceptName: String, form: String, level: CEFRLevel) async -> SceneCheckVerdict {
        verdict
    }
}

@MainActor
struct MasteryRegressionTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day
    /// The A1 concepts the synthetic band counts (guttural-r is pronunciation: D8).
    private let band = ["present-er-verbs", "definite-articles", "everyday-vocab", "guttural-r"]
    private let concept = "present-er-verbs"

    /// Words the learner must never read about their own progress.
    private let discouraging = ["worse", "getting worse", "lost", "forgot", "slipp", "declin", "dropped", "fell"]

    // MARK: - Fixtures

    private func store() -> AppStore {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: band, itemsEach: 6)
        s.gaps = s.foundationContent(now)
        return s
    }

    /// Prove every counted A1 concept and keep answering right for a week, so mastery
    /// is well established (alpha near its ceiling). The level moves to A2.
    private func establishedStore() throws -> AppStore {
        let s = store()
        for id in band where id != "guttural-r" {
            EngineFixtures.prove(s, id, from: now)
            for d in 2..<9 {
                s.recordConceptAnswer(conceptId: id, correct: true, evidence: [.recognition],
                                      now: now.addingTimeInterval(Double(d) * day))
            }
            let c = try #require(s.concept(id))
            #expect(c.isProvenMastered && c.provenAt != nil, "\(id): \(MasteryRule.needs(c))")
        }
        #expect(s.certifiedLevel == .A2)
        s.acknowledgeLevelUp()
        return s
    }

    private func gap(_ s: AppStore, _ id: String) throws -> GapItem {
        try #require(s.gaps.first { $0.conceptId == id && !$0.isProbe })
    }

    /// The four doors errors come through.
    private enum Door: CaseIterable { case scene, typed, review, checkIn }

    private func err(_ s: AppStore, through door: Door, at when: Date) async throws {
        switch door {
        case .scene:
            let form = try #require(s.sceneTarget(for: concept, now: when)?.forms.first?.display)
            let judged = await s.judgeSceneReply("x \(form) y", conceptId: concept,
                                                 checker: FixedChecker(verdict: .rejected), now: when)
            #expect(judged == .misuse(form: form))
        case .typed:
            // A typed recall answer in the feed: the lesson's API, first try, never a check-in.
            s.recordAnswer(gapId: try gap(s, concept).id, correct: false, format: .fillBlank, firstTry: true,
                           isCheckIn: false, now: when)
        case .review:
            // A swipe review ("again"): self-judged, no format.
            s.recordReview(gapId: try gap(s, concept).id, correct: false, now: when)
        case .checkIn:
            s.recordAnswer(gapId: try gap(s, concept).id, correct: false, format: .multipleChoice, firstTry: true,
                           isCheckIn: true, now: when)
        }
    }

    // MARK: - Each door

    /// Most errors in a row before a well-established concept slips, through any door.
    /// Was 4 before wave 2's hysteresis: a slip now needs the estimate under
    /// `Tuning.masterySlipThreshold` AND `Tuning.masterySlipMinAnswers` graded answers
    /// since the earn line. Measured: a check-in miss (double weight) 4, a typed answer
    /// 5, a scene misuse (weight 0.8) 6, a swipe "again" (weight 0.5) 8.
    private static let maxErrorsToSlip = 8
    /// Most right answers for a slipped concept to be mastered again. Was 10. It now has
    /// to climb from under the slip line back to `Tuning.masteryEarnThreshold` (0.85,
    /// was 0.75): measured 15-20 answers in a row, whatever λ, because the earn line
    /// asks for about 5.7 parts of "knows it" evidence per part of "does not".
    private static let maxRightsToComeBack = 25

    @Test(arguments: [0, 1, 2, 3])
    func repeatedErrorsUnmasterAConceptButNeverTheLevel(doorIndex: Int) async throws {
        let door = Door.allCases[doorIndex]
        let s = try establishedStore()
        let level = s.certifiedLevel
        let proven = s.provenConceptIds
        var errors = 0
        var when = now.addingTimeInterval(10 * day)
        while s.concept(concept)?.isProvenMastered == true && errors < Self.maxErrorsToSlip + 2 {
            try await err(s, through: door, at: when)
            errors += 1
            when = when.addingTimeInterval(3600)
            #expect(s.certifiedLevel == level, "the displayed level never drops (\(door), error \(errors))")
        }
        let c = try #require(s.concept(concept))
        #expect(!c.isProvenMastered && c.state == .learning, "\(door): repeated errors flip it back to learning")
        #expect(errors >= Tuning.masterySlipMinAnswers, "\(door): one or two errors never take mastery away (took \(errors))")
        #expect(errors <= Self.maxErrorsToSlip, "\(door) took \(errors) errors")
        #expect(c.lapsedAt != nil, "marked lapsed, so the selector re-teaches it")
        #expect(c.provenAt != nil && s.provenConceptIds == proven, "the level's record is kept")
        #expect(MasteryRule.needs(c) == [.estimate], "the proof stays; only the estimate has to come back")
        #expect(s.certifiedLevel == level && s.pendingLevelUp == nil, "no level event either way")

        // The feed brings it back as a refresher.
        let targets = s.feedProvingTargets(now: when)
        let target = try #require(targets.first { $0.conceptId == concept })
        #expect(target.isRefresher && target.requirement == .estimate)
        #expect(targets.first?.conceptId == concept, "closest to mastery: it comes first")
        let refresh = FeedReason.refresher.line(language: .french, kind: .talkScene)
        let scenes = s.feedSceneCards(targets: targets, now: when)
        let scene = try #require(scenes.first { $0.scene?.conceptId == concept })
        #expect(scene.scene?.isRefresher == true && scene.why == refresh)
        var rng = LessonRandom(seed: 5)
        let recall = s.feedRecallChecks(targets: targets, now: when, rng: &rng)
        #expect(recall.contains { $0.quickCheck?.conceptId == concept
                                  && $0.why == FeedReason.refresher.line(language: .french, kind: .quickCheck) })
        for line in (scenes + recall).compactMap(\.why) {
            #expect(!discouraging.contains { line.lowercased().contains($0) }, "never told they are getting worse: \(line)")
        }

        // Answering right brings mastery back.
        var rights = 0
        while s.concept(concept)?.isProvenMastered != true && rights < Self.maxRightsToComeBack {
            rights += 1
            s.recordConceptAnswer(conceptId: concept, correct: true, evidence: [.recall, .productive],
                                  now: when.addingTimeInterval(Double(rights) * day))
        }
        #expect(s.concept(concept)?.isProvenMastered == true, "\(door): earned back in \(rights) right answers")
    }

    @Test func oneSceneSlipDoesNotUnmasterAnEstablishedConcept() async throws {
        let s = try establishedStore()
        try await err(s, through: .scene, at: now.addingTimeInterval(10 * day))
        #expect(s.concept(concept)?.isProvenMastered == true, "mastered means proven so far; one slip is not a pattern")
    }

    @Test func aRefresherIsCopyThatNeverSaysWorse() {
        let lines = [FeedReason.refresher, .scene, .proving].flatMap { reason in
            [FeedKind.talkScene, .textScene, .quickCheck, .microLesson].map { reason.line(language: .french, kind: $0) }
        } + [FeedSceneFlow.overLine, FeedSceneFlow.talkAction, FeedSceneFlow.textAction]
            + [SceneJudgement.misuse(form: "f"), .correctUse(form: "f", confirmedByModel: true)]
                .compactMap { FeedSceneFlow.judgementLine($0, conceptName: "C") }
        for line in lines {
            #expect(!discouraging.contains { line.lowercased().contains($0) }, "\(line)")
        }
    }

    // MARK: - Headless: the whole loop through the real FeedModel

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

    private func responder(_ verdict: SceneCheckVerdict) -> FeedSceneResponder {
        FeedSceneResponder(
            reply: { _, _, history, _ in .success(ConverseReply(french: "tutor-\(history.count)", english: "t", correction: nil)) },
            hint: { _, _, history in .success(ConverseReply(french: "hint-\(history.count)", english: "h", correction: nil)) },
            checker: FixedChecker(verdict: verdict))
    }

    /// What one feed session did.
    private struct Session {
        var cards: [FeedItem] = []
        var scenesPlayed = 0
    }

    /// Load the feed, scroll `cards` cards and answer every learning card — right, or
    /// wrong on the concepts in `wrongOn` (every answer on them a miss, every scene
    /// reply a misuse the check rejects).
    private func scroll(_ s: AppStore, day d: Int, cards: Int, wrongOn: Set<String>) async -> Session {
        let when = now.addingTimeInterval(Double(d) * day + 3600)
        let erring = !wrongOn.isEmpty
        let model = FeedModel(store: s, sources: stubSources(prefix: "r\(d)"), seed: UInt64(300 + d),
                              sceneResponder: responder(erring ? .rejected : .confirmed))
        model.guestAccessOverride = .open   // the fixture store has no account; scenes need a session (store phase B)
        await model.load(now: when)
        var session = Session()
        var index = 0
        while index < model.items.count && index < cards {
            let item = model.items[index]
            session.cards.append(item)
            model.cardDidAppear(item, now: when)
            await answer(item, model: model, store: s, wrongOn: wrongOn, now: when, session: &session)
            model.cardDidDisappear(item, watchedSeconds: item.kind.isContent ? 30 : nil, now: when)
            index += 1
            await model.loadMoreIfNeeded(currentIndex: index, now: when)
        }
        return session
    }

    private func answer(_ item: FeedItem, model: FeedModel, store s: AppStore, wrongOn: Set<String>, now when: Date,
                        session: inout Session) async {
        func wrong(_ conceptId: String?) -> Bool { conceptId.map(wrongOn.contains) ?? false }
        if let lesson = item.microLesson {
            let miss = wrong(lesson.conceptId)
            for (index, question) in lesson.items.enumerated() {
                if let typed = question.typed {
                    model.answerMicroLessonTyped(item, itemIndex: index, typed: miss ? "zzz" : typed.answer, now: when)
                } else {
                    let pick = miss ? (question.correctIndex + 1) % max(1, question.options.count) : question.correctIndex
                    model.answerMicroLesson(item, itemIndex: index, optionIndex: pick, now: when)
                }
            }
        } else if let check = item.quickCheck {
            let miss = wrong(check.conceptId)
            if let recall = check.recall {
                model.answerRecallCheck(item, typed: miss ? "zzz" : recall.answer, now: when)
            } else {
                let pick = miss ? (check.correctIndex + 1) % max(1, check.options.count) : check.correctIndex
                model.answerQuickCheck(item, optionIndex: pick, now: when)
            }
        } else if let scene = item.scene, let form = s.sceneTarget(for: scene.conceptId, now: when)?.forms.first {
            model.scenes.start(item)
            let source: FeedSceneReplySource = scene.mode == .talk ? .spoken : .typed
            await model.scenes.send(item, reply: "x \(form.display) y", source: source, now: when)?.value
            session.scenesPlayed += 1
        }
    }

    @Test func headlessAFeedLearnerWhoKeepsSlippingIsRefreshedAndNeverLosesTheLevel() async throws {
        let s = store()
        let counted = try #require(s.authoredConceptsByBand[.A1])

        // 1. The feed alone proves the band (scenes included) and levels the learner up.
        var d = 0
        var scenes = 0
        while s.certifiedLevel == .A1 && d < 12 {
            scenes += await scroll(s, day: d, cards: 60, wrongOn: []).scenesPlayed
            d += 1
        }
        #expect(s.certifiedLevel == .A2, "the feed levels a learner up")
        #expect(scenes > 0, "scenes were part of the feed path")
        #expect(counted.allSatisfy { s.concept($0)?.isProvenMastered == true })
        let level = s.certifiedLevel
        let proven = s.provenConceptIds

        // 2. Some days of errors on one concept, wherever it shows up in the feed.
        var lapsedOn: Int? = nil
        var everything: [FeedItem] = []
        for _ in 0..<8 where lapsedOn == nil {
            everything += await scroll(s, day: d, cards: 60, wrongOn: [concept]).cards
            #expect(s.certifiedLevel == level, "day \(d): the displayed level never drops")
            if s.concept(concept)?.isProvenMastered == false { lapsedOn = d }
            d += 1
        }
        _ = try #require(lapsedOn, "repeated errors must unmaster the concept")
        let lapsed = try #require(s.concept(concept))
        #expect(lapsed.state == .learning && lapsed.lapsedAt != nil && lapsed.provenAt != nil)
        // Nothing proven is ever lost; other concepts may have been proven meanwhile.
        #expect(proven.isSubset(of: s.provenConceptIds) && s.certifiedLevel == level)

        // 3. The feed brings it back as a refresher, and answering right re-masters it.
        var refreshers: [FeedItem] = []
        var remastered = false
        for _ in 0..<8 where !remastered {
            let cards = await scroll(s, day: d, cards: 60, wrongOn: []).cards
            everything += cards
            refreshers += cards.filter {
                ($0.scene?.conceptId == concept || $0.quickCheck?.conceptId == concept
                 || $0.microLesson?.conceptId == concept)
                    && $0.why?.hasPrefix("A skill you've learned before") == true
            }
            #expect(s.certifiedLevel == level)
            remastered = s.concept(concept)?.isProvenMastered == true
            d += 1
        }
        #expect(!refreshers.isEmpty, "the concept came back as a refresher")
        #expect(remastered, "and the learner earned it back")
        print("=== regression: lapsed on day \(lapsedOn ?? -1), \(refreshers.count) refresher cards, re-mastered by day \(d) ===")

        // Nothing the learner read said they were getting worse.
        for item in everything {
            let lines = [item.why, item.title, item.progress?.detail, item.progress?.headline,
                         item.today?.highlight?.line].compactMap { $0 }
            for line in lines {
                #expect(!discouraging.contains { line.lowercased().contains($0) }, "\(item.id): \(line)")
            }
        }
    }
}
