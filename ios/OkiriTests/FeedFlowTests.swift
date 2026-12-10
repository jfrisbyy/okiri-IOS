//
//  FeedFlowTests.swift
//  OkiriTests
//
//  FE-12: the balance and flow controller (owner direction, 8 December 2026):
//  the session mix by level, the 85% flow controller (ease off after a hard card,
//  a miss or a fast skip of a stretch clip; slip in stretch when cruising), the
//  comprehension-check policy, the context tilt, and the composer reading the
//  plan — plus the two engine defects FE-1 found: "not interested" stranding
//  learning cards (media share), and creator spacing relaxing once the unseen
//  pool ran dry. Ids and tokens only.
//

import Foundation
import Testing
@testable import Okiri

/// A zone estimate from a fixed table (tests).
nonisolated struct TableZones: FeedZoneEstimating {
    let table: [String: FeedSlotZone]
    func zone(for item: FeedItem) -> FeedSlotZone? { table[item.id] }
}

@MainActor
struct FeedFlowTests {
    private let now = EngineFixtures.now

    // MARK: - Fixtures

    private func content(_ id: String, creator: String? = nil, kind: FeedKind = .news, level: CEFRLevel? = nil) -> FeedItem {
        FeedItem(id: "news:\(id)", kind: kind, topic: .news, level: level, title: "t-\(id)",
                 source: FeedSource(creator: creator ?? "outlet-\(id)", platform: .news, url: nil))
    }

    private func learning(_ id: String, kind: FeedKind = .quickCheck, concept: String? = nil) -> FeedItem {
        let okiri = FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil)
        switch kind {
        case .microLesson:
            let lesson = FeedMicroLesson(conceptId: concept ?? "c-\(id)", conceptName: "n", rule: "r", exampleFrench: nil,
                                         exampleEnglish: nil, commonMistake: nil, items: [])
            return FeedItem(id: "micro:\(id)", kind: .microLesson, topic: .learning, level: nil, title: "t", source: okiri,
                            microLesson: lesson)
        case .speakPrompt:
            return FeedItem(id: "speak:\(id)", kind: .speakPrompt, topic: .learning, level: nil, title: "t", source: okiri)
        default:
            return FeedItem(id: "check:\(id)", kind: .quickCheck, topic: .learning, level: nil, title: "t", source: okiri,
                            quickCheck: FeedQuickCheck(gapId: id, french: "w", options: ["a", "b", "c"], correctIndex: 0,
                                                       conceptId: concept))
        }
    }

    private func plan(level: CEFRLevel = .A2, zones: any FeedZoneEstimating = TableZones(table: [:]),
                      flow: FeedFlowState = FeedFlowState(), context: FeedContextSignals = FeedContextSignals()) -> FeedSlotPlan {
        FeedSlotPlan.make(level: level, flow: flow, context: context, zones: zones, targets: [:],
                          profile: LearningPlannerProfile(level: level))
    }

    private func rankContext(_ language: TargetLanguageConfig, level: CEFRLevel = .A2) -> FeedRankContext {
        FeedRankContext(level: level, taste: FeedTaste(), now: now, watchingUnlocked: true, language: language)
    }

    // MARK: - The session mix

    @Test func theDefaultMixIsEntertainmentFirstWithMoreLearningAtA1() {
        var previous = 1.0
        for level in CEFRLevel.allCases {
            let mix = FeedFlow.sessionMix(level: level)
            #expect(mix.learning >= 0.15 - 1e-9 && mix.learning <= 0.20 + 1e-9, "\(level): 15–20% learning cards")
            #expect(mix.stretch >= 0.25 && mix.stretch <= 0.30, "25–30% stretch")
            #expect(mix.comfort >= 0.53 && mix.comfort <= 0.60, "about 55–60% comfort and taste picks")
            #expect(mix.learning <= previous, "more learning early, fewer later")
            previous = mix.learning
        }
        #expect(FeedFlow.sessionMix(level: .A1).learning > FeedFlow.sessionMix(level: .C2).learning)
    }

    @Test func theDoseFollowsMoodWithinBoundsAndNeverReachesZero() {
        let target = Tuning.feedMixLearningShare(.A2)
        let low = FeedFlow.sessionMix(level: .A2, dose: 0.01)
        let high = FeedFlow.sessionMix(level: .A2, dose: 10)
        #expect(abs(low.learning - max(target - Tuning.feedMixLearningShareMaxShift, Tuning.feedMixLearningShareFloor)) < 1e-9)
        #expect(abs(high.learning - (target + Tuning.feedMixLearningShareMaxShift)) < 1e-9)
        #expect(low.learning > 0)
        var flow = FeedFlowState()
        flow.record(.learningSkipped)
        #expect(flow.dose == 1, "one skip is not a mood")
        flow.record(.learningSkipped)
        #expect(abs(flow.dose - Tuning.feedMixDoseDown) < 1e-9)
        for _ in 0..<Tuning.feedMixAnswersToStepUp { flow.record(.learningAnswered) }
        #expect(abs(flow.dose - Tuning.feedMixDoseDown * Tuning.feedMixDoseUp) < 1e-9)
    }

    @Test func contextTiltsStretchTowardComfortButNeverTheLearningShare() {
        let base = FeedFlow.sessionMix(level: .B1)
        for signals in [FeedContextSignals(place: .work), FeedContextSignals(hour: 23), FeedContextSignals(hour: 2),
                        FeedContextSignals(justAfterLesson: true), FeedContextSignals(place: .commuting)] {
            let tilted = FeedFlow.sessionMix(level: .B1, context: signals)
            #expect(signals.tiltsToComfort)
            #expect(tilted.stretch < base.stretch && tilted.comfort > base.comfort)
            #expect(tilted.learning == base.learning)
        }
        for signals in [FeedContextSignals(hour: 14), FeedContextSignals(place: .home), FeedContextSignals()] {
            #expect(!signals.tiltsToComfort)
            #expect(FeedFlow.sessionMix(level: .B1, context: signals) == base)
        }
        #expect(FeedFlow.sessionMix(level: .B1, context: FeedContextSignals(push: 1)).stretch > base.stretch, "Push me")
        #expect(FeedFlow.sessionMix(level: .B1, context: FeedContextSignals(push: -1)).stretch < base.stretch, "Chill")
    }

    @Test func learningSlotsKeepTheShareWithinHalfACard() {
        for share in [0.15, 0.18, 0.2, 0.23] {
            var learning = 0, counted = 0
            for _ in 0..<60 {
                counted += 1 // a content card
                if FeedFlow.learningSlotDue(learningCards: learning, counted: counted, share: share) {
                    learning += 1
                    counted += 1
                }
                #expect(abs(Double(learning) - share * Double(counted)) <= 0.5 + share + 1e-9)
            }
            #expect(abs(Double(learning) / Double(counted) - share) < 0.02)
        }
    }

    @Test func theLevelStubEstimatesZonesFromStatedLevels() {
        let zones = FeedLevelZoneEstimator(level: .A2)
        #expect(zones.zone(for: content("a", level: .A1)) == .comfort)
        #expect(zones.zone(for: content("b", level: .A2)) == .comfort)
        #expect(zones.zone(for: content("c", level: .B1)) == .stretch)
        #expect(zones.zone(for: content("d", level: .B2)) == .hard)
        #expect(zones.zone(for: content("e", level: nil)) == nil, "no level, no zone: a pure taste pick")
        #expect(zones.zone(for: learning("l")) == nil)
    }

    // MARK: - The flow controller

    @Test func aMissAHardCardOrAFastSkipOfAStretchClipEasesOff() {
        var flow = FeedFlowState()
        let missed = flow.record(.answer(correct: false))
        #expect(missed)
        #expect(flow.isEasing && flow.bias == .ease && flow.easeRemaining == FeedFlowState.easeSpan)
        flow.record(.answer(correct: true))
        #expect(flow.easeRemaining == FeedFlowState.easeSpan, "answers are not cards: only cards leaving count down")
        for _ in 0..<FeedFlowState.easeSpan { flow.record(.content(zone: .comfort, fastSkip: false, hard: false, watchedFraction: 1)) }
        #expect(!flow.isEasing, "it eases off through the eased cards only")

        var hard = FeedFlowState()
        let hardEases = hard.record(.content(zone: .comfort, fastSkip: false, hard: true, watchedFraction: 1))
        #expect(hardEases)
        var skipStretch = FeedFlowState()
        let skipEases = skipStretch.record(.content(zone: .stretch, fastSkip: true, hard: false, watchedFraction: 0))
        #expect(skipEases)
        var skipComfort = FeedFlowState()
        let comfortEases = skipComfort.record(.content(zone: .comfort, fastSkip: true, hard: false, watchedFraction: 0))
        #expect(!comfortEases, "a fast skip of a comfort card is taste, not difficulty")
        let unknownEases = skipComfort.record(.content(zone: nil, fastSkip: true, hard: false, watchedFraction: 0))
        #expect(!unknownEases)
        #expect(skipComfort.sessionSuccessRate == nil)
    }

    @Test func aCruisingLearnerGetsStretchAndTheControllerAimsAt85Percent() {
        var flow = FeedFlowState()
        for _ in 0..<Tuning.feedFlowWindow { flow.record(.answer(correct: true)) }
        #expect(flow.isCruising && flow.bias == .stretch)
        #expect(FeedFlow.contentZone(stretchCards: 5, contentCards: 5, mix: FeedFlow.sessionMix(level: .A2), bias: flow.bias) == .stretch)
        var struggling = FeedFlowState()
        for i in 0..<Tuning.feedFlowWindow { struggling.record(.answer(correct: i % 2 == 0)) }
        #expect(struggling.isStruggling && struggling.bias == .ease)
        // At the target the bias is neutral and the zone follows the stretch share.
        var steady = FeedFlowState()
        let target = Int((Tuning.feedFlowTargetSuccess * Double(Tuning.feedFlowWindow)).rounded())
        for i in 0..<Tuning.feedFlowWindow { steady.record(.answer(correct: i < target)) }
        for _ in 0..<FeedFlowState.easeSpan { steady.record(.learningAnswered) }
        #expect(steady.bias == .neutral)
        let mix = FeedFlow.sessionMix(level: .A2)
        var stretch = 0
        for c in 0..<100 where FeedFlow.contentZone(stretchCards: stretch, contentCards: c, mix: mix, bias: .neutral) == .stretch {
            stretch += 1
        }
        #expect(abs(Double(stretch) / 100 - mix.stretchOfContent) < 0.02)
        #expect(FeedFlow.contentZone(stretchCards: 0, contentCards: 0, mix: mix, bias: .ease) == .comfort)
    }

    // MARK: - Comprehension checks

    @Test func comprehensionChecksAreRareNeverAfterASkipAndFavourStretch() {
        var ready = FeedFlowState()
        for _ in 0..<Tuning.feedCheckMinGapCards { ready.record(.content(zone: nil, fastSkip: true, hard: false, watchedFraction: nil)) }
        #expect(!FeedFlow.shouldOfferCheck(zone: .stretch, fastSkip: true, watchedFraction: 1, state: ready, roll: 0),
                "never after a fast skip")
        #expect(!FeedFlow.shouldOfferCheck(zone: .stretch, fastSkip: false, watchedFraction: 0.2, state: ready, roll: 0))
        #expect(!FeedFlow.shouldOfferCheck(zone: .hard, fastSkip: false, watchedFraction: 1, state: ready, roll: 0))
        #expect(FeedFlow.shouldOfferCheck(zone: .stretch, fastSkip: false, watchedFraction: 1, state: ready, roll: 0))
        let between = Tuning.feedCheckChance * Tuning.feedCheckComfortFactor
        #expect(FeedFlow.shouldOfferCheck(zone: .stretch, fastSkip: false, watchedFraction: 1, state: ready, roll: between))
        #expect(!FeedFlow.shouldOfferCheck(zone: .comfort, fastSkip: false, watchedFraction: 1, state: ready, roll: between),
                "stretch items are favoured over comfort items")
        #expect(!FeedFlow.shouldOfferCheck(zone: .stretch, fastSkip: false, watchedFraction: 1, state: ready,
                                           roll: Tuning.feedCheckChance), "rare")
        var fresh = FeedFlowState()
        #expect(!FeedFlow.shouldOfferCheck(zone: .stretch, fastSkip: false, watchedFraction: 1, state: fresh, roll: 0),
                "not in the first content cards of a session")
        var easing = ready
        easing.record(.answer(correct: false))
        #expect(!FeedFlow.shouldOfferCheck(zone: .stretch, fastSkip: false, watchedFraction: 1, state: easing, roll: 0))
        var capped = ready
        for _ in 0..<Tuning.feedCheckMaxPerSession {
            capped.checkShown()
            for _ in 0..<Tuning.feedCheckMinGapCards { capped.record(.content(zone: nil, fastSkip: true, hard: false, watchedFraction: nil)) }
        }
        #expect(!FeedFlow.shouldOfferCheck(zone: .stretch, fastSkip: false, watchedFraction: 1, state: capped, roll: 0))
        fresh.checkShown()
        #expect(fresh.checksShown == 1)
    }

    // MARK: - Per-swipe tail adjustments

    @Test func easingSwapsStretchContentAndDemandingCardsOutOfTheWindow() {
        let items = [content("0"), content("1"), content("s1"), learning("m", kind: .microLesson), content("s2"),
                     content("c1"), learning("q"), content("c2"), content("c3")]
        let zones = TableZones(table: ["news:s1": .stretch, "news:s2": .hard, "news:c1": .comfort, "news:c2": .comfort,
                                       "news:c3": .comfort, "news:0": .stretch])
        let eased = FeedFlow.easeTail(items, start: 2, count: 3, zones: zones)
        #expect(eased[0].id == "news:0" && eased[1].id == "news:1", "locked cards never move")
        #expect(eased[2...4].allSatisfy { !FeedFlow.isDemanding($0, zones: zones) })
        #expect(eased.map(\.kind.isContent) == items.map(\.kind.isContent), "content and learning keep their slots")
        #expect(eased[3].kind == .quickCheck, "the micro lesson waits; an easy check takes its place")
        #expect(Set(eased.map(\.id)) == Set(items.map(\.id)))
        // No comfort alternative: nothing moves.
        let stuck = [content("s1"), content("s2")]
        #expect(FeedFlow.easeTail(stuck, start: 0, count: 1, zones: zones).map(\.id) == stuck.map(\.id))
    }

    @Test func easingNeverBreaksCreatorSpacing() {
        // The only comfort card shares a creator with a neighbour of the window.
        let items = [content("a", creator: "X"), content("s", creator: "Y"), content("b", creator: "Z"),
                     content("c", creator: "X")]
        let zones = TableZones(table: ["news:s": .stretch, "news:b": .stretch, "news:c": .comfort])
        let eased = FeedFlow.easeTail(items, start: 1, count: 1, zones: zones)
        #expect(eased.map(\.id) == items.map(\.id), "a swap that repeats a creator within the spacing is refused")
    }

    @Test func cruisingSlipsAStretchCardIntoTheWindow() {
        let items = [content("0"), content("c1"), learning("q"), content("c2"), content("c3"), content("s1")]
        let zones = TableZones(table: ["news:s1": .stretch])
        let slipped = FeedFlow.slipStretch(items, start: 1, count: 3, zones: zones)
        #expect(slipped[1...3].contains { $0.id == "news:s1" })
        #expect(slipped[0].id == "news:0")
        // Already a stretch card in the window: nothing moves.
        #expect(FeedFlow.slipStretch(slipped, start: 1, count: 3, zones: zones).map(\.id) == slipped.map(\.id))
    }

    @Test func cardsThatCloseUpKeepCreatorSpacing() {
        // A card left between two of creator A's: the second A now sits too close.
        let items = [content("a1", creator: "A"), content("b", creator: "B"), content("a2", creator: "A"),
                     content("c", creator: "C"), content("d", creator: "D"), content("e", creator: "E")]
        let repaired = FeedFlow.repairSpacing(items, from: 0)
        let creators = repaired.kept.filter(\.kind.isContent).map(\.source.creatorKey)
        for (i, c) in creators.enumerated() {
            #expect(!creators[max(0, i - (Tuning.feedCreatorSpacing - 1))..<i].contains(c))
        }
        #expect(repaired.kept.count + repaired.removed.count == items.count)
        #expect(repaired.kept.first?.id == "news:a1")
        // Nothing to swap with: the card leaves (back to the pool).
        let stuck = [content("x1", creator: "X"), content("x2", creator: "X")]
        let out = FeedFlow.repairSpacing(stuck, from: 0)
        #expect(out.kept.map(\.id) == ["news:x1"] && out.removed.map(\.id) == ["news:x2"])
    }

    @Test func aPruneDropsTheLearningCardsItWouldStrand() {
        // After "not interested" removed content, two inserts sit side by side and the
        // inserts outnumber the cap: the upcoming ones that break the rules go.
        let items = [content("1"), learning("a"), content("2"), learning("b"), learning("c"), learning("d"), content("3")]
        let repaired = FeedFlow.repairInserts(items, lockedThrough: 1)
        #expect(repaired.dropped.map(\.id) == ["check:b", "check:c", "check:d"],
                "b would make 2 inserts for 2 content cards (over the cap); c and d sit after an insert")
        let kept = repaired.kept
        for (a, b) in zip(kept, kept.dropFirst()) {
            #expect(a.kind.isContent || b.kind.isContent, "no two inserts in a row")
        }
        let shown = FeedFlow.repairInserts(items, lockedThrough: items.count)
        #expect(shown.dropped.isEmpty, "cards already shown never move")
    }

    // MARK: - The composer with a plan

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theComposerDeliversTheLearningShareAndTheStretchShare(_ language: TargetLanguageConfig) {
        let zones = TableZones(table: Dictionary(uniqueKeysWithValues: (0..<300).map { i in
            ("news:\(i)", i % 3 == 0 ? FeedSlotZone.stretch : .comfort)
        }))
        let candidates = (0..<300).map { content("\($0)") }
        let quick = (0..<40).map { learning("q\($0)") }
        let speak = (0..<40).map { learning("p\($0)", kind: .speakPrompt) }
        var ranker = FeedRanker(seed: 7)
        var cadence = FeedCadence()
        var feed: [FeedItem] = []
        for _ in 0..<5 {
            let page = ranker.compose(candidates: candidates, quickChecks: quick, speakPrompts: speak,
                                      context: rankContext(language), cadence: cadence,
                                      excluding: Set(feed.map(\.id)), plan: plan(level: .A2, zones: zones))
            feed += page.items
            cadence = page.cadence
        }
        let counted = feed.filter { $0.kind != .today }
        let learningShare = Double(counted.filter(FeedFlow.isLearning).count) / Double(counted.count)
        #expect(abs(learningShare - Tuning.feedMixLearningShare(.A2)) <= 0.05, "learning \(learningShare)")
        #expect(cadence.learningCards == counted.filter(FeedFlow.isLearning).count)
        let mediaShare = Double(counted.filter(\.kind.isContent).count) / Double(counted.count)
        #expect(mediaShare >= 0.7)
        #expect(counted.first?.kind.isContent == true, "the first card is media")
        for (a, b) in zip(counted, counted.dropFirst()) { #expect(a.kind.isContent || b.kind.isContent) }
        let contentCards = counted.filter(\.kind.isContent)
        let stretch = Double(contentCards.filter { zones.zone(for: $0) == .stretch }.count) / Double(contentCards.count)
        let mix = FeedFlow.sessionMix(level: .A2)
        #expect(abs(stretch - mix.stretchOfContent) <= 0.05, "stretch \(stretch) vs \(mix.stretchOfContent)")
        #expect(cadence.planner.lastKind != nil)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func anEasingPageOpensOnComfort(_ language: TargetLanguageConfig) {
        let zones = TableZones(table: Dictionary(uniqueKeysWithValues: (0..<40).map { i in
            ("news:\(i)", i < 20 ? FeedSlotZone.stretch : .comfort)
        }))
        var flow = FeedFlowState()
        flow.record(.answer(correct: false))
        var ranker = FeedRanker(seed: 3)
        let page = ranker.compose(candidates: (0..<40).map { content("\($0)") }, quickChecks: [], speakPrompts: [],
                                  context: rankContext(language), plan: plan(zones: zones, flow: flow))
        let firsts = page.items.filter(\.kind.isContent).prefix(Tuning.feedFlowEaseCards)
        #expect(firsts.allSatisfy { zones.zone(for: $0) == .comfort })
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func creatorSpacingIsNotRelaxedToFillAPage(_ language: TargetLanguageConfig) {
        // One creator dominates the pool: once the others are used, the page ends
        // instead of repeating it within the spacing (FE-1 defect).
        let candidates = (0..<8).map { content("a\($0)", creator: "A") }
            + ["B", "C", "D", "E"].map { content($0, creator: $0) }
        for usePlan in [false, true] {
            var ranker = FeedRanker(seed: 1)
            let page = ranker.compose(candidates: candidates, quickChecks: [], speakPrompts: [],
                                      context: rankContext(language), plan: usePlan ? plan() : nil)
            let creators = page.items.filter(\.kind.isContent).map(\.source.creatorKey)
            #expect(creators.count < candidates.count, "the page ends early")
            for (i, c) in creators.enumerated() {
                #expect(!creators[max(0, i - (Tuning.feedCreatorSpacing - 1))..<i].contains(c))
            }
            // Seen cards never come back against the spacing.
            var taste = FeedTaste()
            for item in candidates { taste.markSeen(item.id) }
            var seenRanker = FeedRanker(seed: 1)
            let seenContext = FeedRankContext(level: .A2, taste: taste, now: now, watchingUnlocked: true, language: language)
            let reserved = seenRanker.compose(candidates: candidates, quickChecks: [], speakPrompts: [],
                                              context: seenContext, plan: usePlan ? plan() : nil)
            let again = reserved.items.filter(\.kind.isContent).map(\.source.creatorKey)
            for (i, c) in again.enumerated() {
                #expect(!again[max(0, i - (Tuning.feedCreatorSpacing - 1))..<i].contains(c))
            }
            // A fresh pool with fewer creators than the spacing still fills (a one-outlet fallback).
            var lone = FeedRanker(seed: 1)
            let single = lone.compose(candidates: (0..<5).map { content("x\($0)", creator: "A") }, quickChecks: [],
                                      speakPrompts: [], context: rankContext(language), plan: usePlan ? plan() : nil)
            #expect(single.items.filter(\.kind.isContent).count == 5)
        }
    }

    // MARK: - Through the model

    /// Pages of news from `creators` rotating outlets (ids unique per prefix).
    private func stubSources(prefix: String, creators: Int = 40, level: CEFRLevel = .A1) -> FeedSources {
        FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                if request.page < 6 {
                    batch.items = (0..<Tuning.feedPageSize).map { i in
                        let n = request.page * Tuning.feedPageSize + i
                        return FeedItem(id: "news:\(prefix)-\(n)", kind: .news, topic: .news, level: level, title: "t",
                                        source: FeedSource(creator: "outlet-\(n % creators)", platform: .news, url: nil))
                    }
                }
                return batch
            },
            transcript: { _ in .noCaptions }
        )
    }

    private func store(_ language: TargetLanguageConfig? = nil) -> AppStore {
        let s = language.map { EngineFixtures.store(selecting: $0) } ?? EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: ["present-er-verbs", "everyday-vocab"], itemsEach: 8)
        s.gaps = s.foundationContent(now)
        return s
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func notInterestedKeepsTheMediaShare(_ language: TargetLanguageConfig) async throws {
        let s = store(language)
        // Few outlets, so "not interested" in one removes several upcoming content cards.
        let model = FeedModel(store: s, language: language, sources: stubSources(prefix: "ni\(language.code)", creators: 6), seed: 5)
        await model.load(now: now)
        await model.loadMoreIfNeeded(currentIndex: model.items.count - 1, now: now)
        let first = try #require(model.items.first { $0.kind.isContent })
        model.cardDidAppear(first, now: now)
        model.notInterested(first)
        let counted = model.items.filter { $0.kind != .today }
        let content = counted.filter(\.kind.isContent).count
        let inserts = counted.count - content
        #expect(Double(inserts) <= Tuning.feedMaxInsertShare * Double(content) + 1e-9,
                "the inserts the prune would strand leave with it")
        for (a, b) in zip(counted, counted.dropFirst()) {
            #expect(a.kind.isContent || b.kind.isContent, "no two inserts in a row after a prune")
        }
        // Engine audit A4: every card of this fixture is NEWS, and a news card's creator is its
        // outlet. One "not interested" on one story is about the story's topic, so the outlet's
        // other stories stay (a video channel is still turned down; see
        // FeedEngineTests.notInterestedTurnsDownTheCreatorAndEventuallyTheTopic).
        #expect(first.kind == .news)
        #expect(!model.taste.notInterestedCreators.contains(first.source.creatorKey), "the outlet is not blocked")
        #expect(model.taste.allows(first), "one tap does not mute the story's topic either")
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func aMissEasesTheUpcomingCardsOffAtOnce(_ language: TargetLanguageConfig) async throws {
        let s = store()
        // Half the stories one level above the learner's (stretch for the level stub).
        let level = s.learnerLevel
        let above = CEFRLevel.allCases[min(level.order + 1, CEFRLevel.allCases.count - 1)]
        let sources = FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                if request.page < 6 {
                    batch.items = (0..<Tuning.feedPageSize).map { i in
                        let n = request.page * Tuning.feedPageSize + i
                        return FeedItem(id: "news:e\(language.code)-\(n)", kind: .news, topic: .news,
                                        level: n % 2 == 0 ? above : level, title: "t",
                                        source: FeedSource(creator: "outlet-\(n)", platform: .news, url: nil))
                    }
                }
                return batch
            },
            transcript: { _ in .noCaptions }
        )
        let model = FeedModel(store: s, language: language, sources: sources, seed: 9)
        await model.load(now: now)
        await model.loadMoreIfNeeded(currentIndex: model.items.count - 1, now: now)
        let zones = FeedLevelZoneEstimator(level: s.learnerLevel)
        // Fast-skip a stretch story: the controller eases off.
        let index = try #require(model.items.firstIndex { $0.kind.isContent && zones.zone(for: $0) == .stretch })
        let card = model.items[index]
        model.cardDidAppear(card, now: now)
        model.cardDidDisappear(card, watchedSeconds: nil, now: now.addingTimeInterval(0.5))
        #expect(model.flowState.isEasing)
        let window = try #require(model.flowWindows.last)
        #expect(window.bias == .ease)
        #expect(window.range.lowerBound == index + 2 + Tuning.feedFlowLockedAhead,
                "the card now on screen and the locked one after it never move")
        let eased = model.items[window.range].filter(\.kind.isContent)
        #expect(eased.allSatisfy { zones.zone(for: $0) != .stretch && zones.zone(for: $0) != .hard })
    }

    /// Engine audit A7: "Too hard" on a card the learner then read to the end is a hard
    /// moment for the flow controller, exactly as three word taps are: the upcoming cards
    /// ease off. "Too easy" and "Fine" are not, and a later "Fine" takes the answer back.
    @Test(arguments: TargetLanguageConfig.testRuns)
    func tooHardEasesTheUpcomingCardsOff(_ language: TargetLanguageConfig) async throws {
        let s = store()
        let level = s.learnerLevel
        let above = CEFRLevel.allCases[min(level.order + 1, CEFRLevel.allCases.count - 1)]
        let sources = FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                if request.page < 6 {
                    batch.items = (0..<Tuning.feedPageSize).map { i in
                        let n = request.page * Tuning.feedPageSize + i
                        return FeedItem(id: "news:h\(language.code)-\(n)", kind: .news, topic: .news,
                                        level: n % 2 == 0 ? above : level, title: "t",
                                        source: FeedSource(creator: "outlet-\(n)", platform: .news, url: nil))
                    }
                }
                return batch
            },
            transcript: { _ in .noCaptions }
        )
        let model = FeedModel(store: s, language: language, sources: sources, seed: 9)
        await model.load(now: now)
        await model.loadMoreIfNeeded(currentIndex: model.items.count - 1, now: now)
        let zones = FeedLevelZoneEstimator(level: s.learnerLevel)
        // The feed is scrolled in order. The first three content cards are read to the end
        // with no answer, with "Too easy", and with "Too hard" taken back: no ease-off.
        // The fourth is read to the end and called too hard: the controller eases off.
        let script: [[FeedDifficultyAnswer]] = [[], [.tooEasy], [.tooHard, .fine], [.tooHard]]
        var t = now
        var seen = 0
        var index = 0
        while index < model.items.count, seen < script.count {
            let card = model.items[index]
            model.cardDidAppear(card, now: t)
            if card.kind.isContent {
                for answer in script[seen] { model.difficultyAnswered(card, answer, now: t.addingTimeInterval(5)) }
            }
            t = t.addingTimeInterval(60)
            model.cardDidDisappear(card, watchedSeconds: nil, now: t)
            if card.kind.isContent {
                if seen < script.count - 1 {
                    #expect(!model.flowState.isEasing, "\(script[seen])")
                } else {
                    #expect(model.flowState.isEasing)
                    let window = try #require(model.flowWindows.last)
                    #expect(window.bias == .ease)
                    let eased = model.items[window.range].filter(\.kind.isContent)
                    #expect(!eased.isEmpty)
                    #expect(eased.allSatisfy { zones.zone(for: $0) != .stretch && zones.zone(for: $0) != .hard })
                }
                seen += 1
            }
            index += 1
        }
        #expect(seen == script.count)
    }

    /// Every content card is a stretch item.
    private struct AllStretch: FeedZoneEstimating {
        func zone(for item: FeedItem) -> FeedSlotZone? { item.kind.isContent ? .stretch : nil }
    }

    private static let checks = FeedComprehensionCheckSource { item, level in
        FeedItem(id: "ccheck:\(item.id)", kind: .quickCheck, topic: .learning, level: level, title: "t",
                 source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil),
                 quickCheck: FeedQuickCheck(gapId: "ccheck:\(item.id)", french: "w", options: ["a", "b", "c"], correctIndex: 0))
    }

    /// Watch (or fast-skip) every content card in turn; answer every check right.
    private func scroll(_ model: FeedModel, watch: Bool) async {
        var t = now
        var index = 0
        while index < model.items.count {
            let item = model.items[index]
            model.cardDidAppear(item, now: t)
            if item.id.hasPrefix("ccheck:") { model.answerQuickCheck(item, optionIndex: 0, now: t) }
            t = t.addingTimeInterval(watch || !item.kind.isContent ? 30 : 0.5)
            model.cardDidDisappear(item, watchedSeconds: nil, now: t)
            index += 1
            await model.loadMoreIfNeeded(currentIndex: index, now: t)
        }
    }

    @Test func comprehensionChecksFollowWatchedItemsRarelyAndNeverASkip() async {
        let s = store()
        let watched = FeedModel(store: s, language: .french, sources: stubSources(prefix: "cw", creators: 40), seed: 2)
        watched.zoneEstimator = AllStretch()
        watched.comprehensionChecks = Self.checks
        await watched.load(now: now)
        await scroll(watched, watch: true)
        let items = watched.items
        let checkIndices = items.indices.filter { items[$0].id.hasPrefix("ccheck:") }
        #expect(!checkIndices.isEmpty, "a long watched session meets one")
        #expect(checkIndices.count <= Tuning.feedCheckMaxPerSession)
        for i in checkIndices {
            #expect(items[i - 1].kind.isContent && items[i].id == "ccheck:\(items[i - 1].id)", "the item's own check, next")
            #expect(i + 1 >= items.count || items[i + 1].kind.isContent, "never two learning cards in a row")
        }
        #expect(watched.items.filter(\.kind.isContent).count >= 8 * checkIndices.count, "rare")

        let skipped = FeedModel(store: store(), language: .french, sources: stubSources(prefix: "cs", creators: 40), seed: 2)
        skipped.zoneEstimator = AllStretch()
        skipped.comprehensionChecks = Self.checks
        await skipped.load(now: now)
        await scroll(skipped, watch: false)
        #expect(!skipped.items.contains { $0.id.hasPrefix("ccheck:") }, "never after a fast skip")

        let none = FeedModel(store: store(), language: .french, sources: stubSources(prefix: "cn", creators: 40), seed: 2)
        none.zoneEstimator = AllStretch()
        await none.load(now: now)
        await scroll(none, watch: true)
        #expect(!none.items.contains { $0.id.hasPrefix("ccheck:") }, "no service yet: the stub offers none")
    }
}
