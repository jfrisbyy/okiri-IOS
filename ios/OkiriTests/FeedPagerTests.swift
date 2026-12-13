//
//  FeedPagerTests.swift
//  OkiriTests
//
//  The feed bugs the owner found on a phone on 11 December 2026, as a guest: "i hear audio but the visual is
//  frozen" and "sometimes when i scroll down it just auto scrolls back up for no reason". Both came from a current
//  post that could differ from the post on screen. These pin the pager's rules (`FeedPagerState`, `FeedPagerPlan`):
//  the current post changes only when the scroll view has settled on another post; where a gesture rests is
//  decided once, when the finger lifts; and the model never moves or takes the post the feed settled on
//  (`FeedModel.pageSettled`). Every title and id here is synthetic.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct FeedPagerStateTests {
    /// A page as high as the container.
    private let page = 874.0

    private func resting(on id: String, at offset: Double = 0) -> FeedPagerState {
        var pager = FeedPagerState()
        pager.setPage(id)
        pager.phaseChanged(to: .idle, offset: offset, container: page, positionID: id)
        return pager
    }

    @Test func theFirstPageIsCurrentAtOnce() {
        var pager = FeedPagerState()
        #expect(pager.currentID == nil && pager.isSettled)
        let result1 = pager.setPage("a")
        #expect(result1)
        #expect(pager.currentID == "a")
        let result2 = pager.setPage("a")
        #expect(!result2, "the same post again changes nothing")
    }

    /// The old pager made the next post current as soon as the scroll position reported it, which happens within
    /// the first points of a drag: the next post's sound started behind the post still on screen.
    @Test func aDragNeverChangesThePostBeforeTheFeedSettles() {
        var pager = resting(on: "a")
        let result3 = pager.phaseChanged(to: .tracking, offset: 0, container: page, positionID: "a")
        #expect(!result3)
        #expect(pager.isSettled, "a finger resting on the feed moves nothing")
        // The position already reports the next post while the drag is under way.
        let result4 = pager.phaseChanged(to: .interacting, offset: 30, container: page, positionID: "b")
        #expect(!result4)
        #expect(pager.currentID == "a" && !pager.isSettled)
        let result5 = pager.positionHeld("b", offset: nil)
        #expect(!result5, "a report during a drag is never adopted")
        let result6 = pager.phaseChanged(to: .decelerating, offset: 400, container: page, positionID: "b")
        #expect(!result6)
        #expect(pager.currentID == "a")
        let result7 = pager.phaseChanged(to: .idle, offset: page, container: page, positionID: "b")
        #expect(result7)
        #expect(pager.currentID == "b" && pager.isSettled && pager.restOffset == page)
    }

    /// A short drag that comes back leaves the post alone, even when the position still reports the post it
    /// drifted towards (the report can lag the settle).
    @Test func aShortDragThatComesBackLeavesThePostAlone() {
        for report in ["a", "b"] {
            var pager = resting(on: "a")
            pager.phaseChanged(to: .tracking, offset: 0, container: page, positionID: "a")
            pager.phaseChanged(to: .interacting, offset: 35, container: page, positionID: "b")
            pager.phaseChanged(to: .decelerating, offset: 20, container: page, positionID: "b")
            let changed = pager.phaseChanged(to: .idle, offset: 0, container: page, positionID: report)
            #expect(!changed, "report \(report)")
            #expect(pager.currentID == "a" && pager.isSettled)
        }
    }

    /// A quick flick lifts after a few points and still lands one post on: the post it lands on is current, and
    /// nothing brings the old one back ("it just auto scrolls back up").
    @Test func aQuickFlickLandsOnTheNextPostAndStaysThere() {
        var pager = resting(on: "a")
        pager.phaseChanged(to: .interacting, offset: 12, container: page, positionID: "a")
        pager.phaseChanged(to: .decelerating, offset: 40, container: page, positionID: "a")
        let result8 = pager.phaseChanged(to: .idle, offset: page, container: page, positionID: "b")
        #expect(result8)
        #expect(pager.currentID == "b")
        // A wide post's page is shorter than the container: still another post.
        pager.phaseChanged(to: .interacting, offset: page + 10, container: page, positionID: "b")
        let result9 = pager.phaseChanged(to: .idle, offset: page + page * 0.88, container: page, positionID: "c")
        #expect(result9)
        #expect(pager.currentID == "c")
    }

    @Test func aRunOfSwipesChangesThePostOnceWhereItEnds() {
        var pager = resting(on: "a")
        var changes = 0
        let steps: [(FeedPagerState.Phase, Double, String)] = [
            (.tracking, 0, "a"), (.interacting, 20, "b"), (.decelerating, 500, "b"),
            (.tracking, 700, "b"), (.interacting, 720, "b"), (.decelerating, 1_300, "c"),
            (.interacting, 1_500, "c"), (.decelerating, 2_200, "d"), (.idle, page * 3, "d"),
        ]
        for (phase, offset, report) in steps {
            if pager.phaseChanged(to: phase, offset: offset, container: page, positionID: report) { changes += 1 }
            if phase != .idle { #expect(pager.currentID == "a" && !pager.isSettled || phase == .tracking && offset == 0) }
        }
        #expect(changes == 1 && pager.currentID == "d")
    }

    @Test func catchingAMovingFeedDoesNotSettleIt() {
        var pager = resting(on: "a")
        pager.phaseChanged(to: .interacting, offset: 20, container: page, positionID: "a")
        pager.phaseChanged(to: .decelerating, offset: 300, container: page, positionID: "b")
        pager.phaseChanged(to: .tracking, offset: 420, container: page, positionID: "b")
        #expect(!pager.isSettled && pager.currentID == "a", "a finger on a feed in flight: still between posts")
    }

    /// The scroll position can report the post a moment after the scroll settled.
    @Test func aLateReportIsAdoptedOnceItHasHeld() {
        var pager = resting(on: "a")
        pager.phaseChanged(to: .interacting, offset: 20, container: page, positionID: "a")
        let result10 = pager.phaseChanged(to: .idle, offset: page, container: page, positionID: "a")
        #expect(!result10, "the report is late")
        #expect(pager.currentID == "a")
        let result11 = pager.positionHeld("b", offset: nil)
        #expect(result11)
        #expect(pager.currentID == "b")
        let again = pager.positionHeld("b", offset: nil)
        let none = pager.positionHeld(nil, offset: nil)
        #expect(!again && !none)
    }

    /// A card placed or removed under a resting feed changes the post on screen without any scroll.
    @Test func aChangeUnderARestingFeedIsAdoptedOnceItHasHeld() {
        var pager = resting(on: "a", at: page)
        let result12 = pager.positionHeld("check", offset: page)
        #expect(result12)
        #expect(pager.currentID == "check" && pager.isSettled)
    }

    @Test func theFeedCanAskForAPostAtRestAndTheSettleDecidesDuringAScroll() {
        var pager = resting(on: "a")
        let result13 = pager.setPage("c")
        #expect(result13, "\"next\" after a practice card")
        #expect(pager.currentID == "c")
        pager.phaseChanged(to: .animating, offset: 10, container: page, positionID: "a")
        #expect(pager.currentID == "c")
        pager.phaseChanged(to: .idle, offset: page * 2, container: page, positionID: "c")
        #expect(pager.currentID == "c" && pager.restOffset == page * 2)

        pager.phaseChanged(to: .interacting, offset: page * 2 + 30, container: page, positionID: "c")
        let result14 = pager.setPage("f")
        #expect(!result14, "asked while the feed is moving")
        #expect(pager.currentID == "c")
        let result15 = pager.phaseChanged(to: .idle, offset: page * 5, container: page, positionID: "f")
        #expect(result15)
        #expect(pager.currentID == "f")
    }

    @Test func aRefreshClearsThePost() {
        var pager = resting(on: "a")
        let result16 = pager.setPage(nil)
        #expect(result16)
        #expect(pager.currentID == nil && pager.restOffset == nil)
        let result17 = pager.phaseChanged(to: .idle, offset: 0, container: page, positionID: nil)
        #expect(!result17)
        let fresh = pager.setPage("n")
        #expect(fresh && pager.currentID == "n")
    }

    /// A safeguard (no missing report has been observed): should the scroll view report "interacting" and then
    /// nothing more, the feed must not stay "not settled", playing nothing. Content lying still where it last
    /// rested settles the feed whatever was last reported.
    @Test func aGestureTheScrollViewNeverReportsTheEndOfStillSettles() {
        var pager = resting(on: "a")
        pager.phaseChanged(to: .interacting, offset: 0, container: page, positionID: "a")
        #expect(!pager.isSettled)
        let settled = pager.contentQuiet(at: 0, target: nil, positionID: "a")
        #expect(settled && pager.isSettled && pager.currentID == "a")
        let again = pager.contentQuiet(at: 0, target: nil, positionID: "a")
        #expect(!again, "already settled")

        // The next drag is not announced either (the scroll view still believes it is interacting): the
        // content leaving its resting place unsettles the feed, and the lift's target settles it again.
        #expect(!pager.hasLeftRest(at: 0.5))
        let moved = pager.contentMoved(to: 40)
        #expect(moved && !pager.isSettled && pager.currentID == "a")
        let held = pager.contentQuiet(at: 300, target: 0, positionID: "b")
        #expect(!held && !pager.isSettled, "a finger holding the feed between two posts settles nothing")
        let landed = pager.contentQuiet(at: page, target: page, positionID: "b")
        #expect(landed && pager.isSettled && pager.currentID == "b" && pager.restOffset == page)
    }

    /// Content can move with no gesture and no phase at all: the feed opening on a saved position (seen on a
    /// simulator on 11 December: "moved y 10018 with no phase"), or the page's size changing under a resting feed.
    @Test func contentThatMovedWithNoGestureSettlesWhereItComesToLie() {
        var pager = resting(on: "c", at: page * 2)
        let moved = pager.contentMoved(to: 804)
        #expect(moved && !pager.isSettled)
        let settled = pager.contentQuiet(at: 804, target: nil, positionID: "c")
        #expect(settled && pager.currentID == "c" && pager.restOffset == 804)
        let still = pager.contentMoved(to: 804.5)
        #expect(!still, "within the rest tolerance")
    }

    @Test func aNormalSettleNeedsNoQuietWatch() {
        var pager = resting(on: "a")
        pager.phaseChanged(to: .interacting, offset: 20, container: page, positionID: "a")
        pager.phaseChanged(to: .decelerating, offset: 300, container: page, positionID: "b")
        let early = pager.contentQuiet(at: 300, target: page, positionID: "b")
        #expect(!early, "still on its way")
        let changed = pager.phaseChanged(to: .idle, offset: page, container: page, positionID: "b")
        #expect(changed && pager.currentID == "b")
        let late = pager.contentQuiet(at: page, target: page, positionID: "b")
        #expect(!late)
    }

    /// Exactly one post owns the player through every phase of a swipe: the settled one.
    @Test func exactlyOnePostOwnsThePlayerThroughASwipe() {
        var pager = resting(on: "a")
        let posts = ["a", "b", "c"]
        func owners() -> [String] { posts.filter { $0 == pager.currentID } }
        #expect(owners() == ["a"])
        for (phase, offset, report) in [(FeedPagerState.Phase.tracking, 0.0, "a"), (.interacting, 60, "b"),
                                        (.decelerating, 600, "b")] {
            pager.phaseChanged(to: phase, offset: offset, container: page, positionID: report)
            #expect(owners() == ["a"], "the post under the finger keeps its picture")
        }
        pager.phaseChanged(to: .idle, offset: page, container: page, positionID: "b")
        #expect(owners() == ["b"])
        #expect(FeedPlayerPolicy.playerIdentifier(isShown: true) != FeedPlayerPolicy.playerIdentifier(isShown: false))
    }
}

@MainActor
struct FeedPagerPlanTests {
    private let page = 874.0

    private func snap(_ start: Double, _ projected: Double) -> Double? {
        FeedPagerPlan.snap(start: start, projected: projected, container: page, content: page * 5)
    }

    @Test func aShortSlowDragGoesBackToItsPostExactly() {
        #expect(snap(1_748, 1_748 + page * 0.04) == 1_748)
        #expect(snap(1_748.4, 1_700) == 1_748)
        #expect(snap(0, 151) == 0)
    }

    @Test func aQuickFlickMovesOnePostEvenWhenMomentumWouldSkipSeveral() {
        // The 10% flicks on an 874pt simulator projected 266 to 410pt of travel.
        for projection in [page * Tuning.feedPagerStayShare, 266, 403, 1_900, 8_000] {
            #expect(snap(0, projection) == page)
        }
        #expect(snap(page, page - 300) == 0)
        #expect(snap(page * 3, -3_000) == page * 2)
    }

    @Test func aLateGeometrySampleDoesNotSwallowTheTenthFlick() {
        // The simulator's geometry callback still reported 865 on lift. The next frame was at 796.
        let previous = FeedPagerPlan.snap(start: 874, projected: 688, released: 865,
                                          velocity: -0.225, container: page, content: page * 14)
        #expect(previous == 0)
        let next = FeedPagerPlan.snap(start: 874, projected: 1_060, released: 883,
                                      velocity: 0.225, container: page, content: page * 14)
        #expect(next == 1_748)
        // A lower speed can leave even the projection short. Recover the 70 pt drag from that projection.
        #expect(FeedPagerPlan.snap(start: 874, projected: 754, released: 865,
                                   velocity: -0.1, container: page, content: page * 14) == 0)
        // A 35 pt nudge with residual speed still stays on the same post.
        #expect(FeedPagerPlan.snap(start: 874, projected: 723, released: 865,
                                   velocity: -0.232, container: page, content: page * 14) == 874)
    }

    @Test func aRealDragChangesPagesEvenWhenTheReleaseHasNoMomentum() {
        let start = page * 2
        for direction in [-1.0, 1.0] {
            let release = start + direction * 0.08 * page
            let expected = start + direction * page
            #expect(FeedPagerPlan.snap(start: start, projected: release, released: release,
                                       container: page, content: page * 6) == expected)
            #expect(FeedPagerPlan.snap(start: start, projected: start, released: release,
                                       container: page, content: page * 6) == expected)
            #expect(FeedPagerPlan.snap(start: start, projected: start + direction * 151,
                                       released: start + direction * 35, container: page, content: page * 6) == start)
        }
    }

    @Test func onlyAnUnclaimedVerticalSwipeCanRecoverOnePage() {
        var swipe = FeedSwipeProbe()
        swipe.observe(on: "b")
        #expect(swipe.destination(current: "b", index: 1, count: 3, dx: 1, dy: -87, height: page) == 2)
        #expect(swipe.destination(current: "b", index: 1, count: 3, dx: 0, dy: 87, height: page) == 0)
        #expect(swipe.destination(current: "b", index: 1, count: 3, dx: 160, dy: -87, height: page) == nil)
        #expect(swipe.destination(current: "b", index: 1, count: 3, dx: 0, dy: 35, height: page) == nil)
        #expect(swipe.destination(current: "c", index: 2, count: 3, dx: 0, dy: 90, height: page) == nil)
        #expect(swipe.destination(current: "b", index: 0, count: 3, dx: 0, dy: 90, height: page) == nil)
        swipe.cancel()
        #expect(swipe.destination(current: "b", index: 1, count: 3, dx: 0, dy: -87, height: page) == nil,
                "native movement already handled the gesture")
    }

    @Test func interruptedScrollStillSnapsAndCannotPassEitherEnd() {
        #expect(snap(410, 420) == 0)
        #expect(snap(460, 470) == page)
        #expect(snap(0, -500) == 0)
        #expect(snap(4 * page, 7 * page) == 4 * page)
        #expect(FeedPagerPlan.snap(start: 0, projected: 800, container: page, content: page) == 0)
    }

    @Test func thePageOnScreenIsReadFromThePageGeometry() throws {
        let estimate = try #require(FeedPagerPlan.page(at: 96, count: 4, container: page))
        #expect(estimate.index == 0 && estimate.distance == 96)
        let second = try #require(FeedPagerPlan.page(at: page, count: 4, container: page))
        #expect(second.index == 1 && second.distance == 0)
        let between = try #require(FeedPagerPlan.page(at: page * 1.6, count: 4, container: page))
        #expect(between.index == 2)
        let past = try #require(FeedPagerPlan.page(at: page * 9, count: 4, container: page))
        #expect(past.index == 3)
        #expect(FeedPagerPlan.page(at: 0, count: 0, container: page) == nil)
        #expect(FeedPagerPlan.page(at: 0, count: 4, container: 0) == nil)
        #expect(FeedPagerPlan.page(at: .nan, count: 4, container: page) == nil)
    }

    @Test func invalidGeometryLeavesTheScrollTargetAlone() {
        #expect(snap(.nan, 0) == nil)
        #expect(FeedPagerPlan.snap(start: 0, projected: 0, container: 0, content: page) == nil)
    }
}

/// The model's half: what a card leaving sets off (the tail's recompose) starts after the post the feed settled
/// on. Before `pageSettled`, the model still pointed at the card that left, so a run of quick swipes that passed
/// the locked cards put the post now on screen into the recomposed tail: it was taken out from under the learner
/// and the feed jumped.
@MainActor
struct FeedPagerSettleTests {
    private func model() -> FeedModel {
        let store = EngineFixtures.store()
        store.abilityTheta = Tuning.placementTheta(for: .A2)
        let source = SimCandidateSource(catalogue: SimWorld.catalogue(for: .french), mode: .v2Quotas,
                                        dayZero: EngineFixtures.now)
        var context = SimRequestContext(day: 1, level: .A2)
        context.domainAffinity = [:]
        source.setContext(context)
        let model = FeedModel(store: store, language: .french, sources: source.feedSources, seed: 7)
        model.tasteTree = SimTasteTree.tree
        return model
    }

    @Test func aRunOfQuickSwipesNeverTakesThePostTheFeedSettledOn() async throws {
        let model = model()
        let now = EngineFixtures.now
        await model.load(now: now)
        let firstIndex = try #require(model.items.firstIndex { $0.kind.isContent })
        let first = model.items[firstIndex]
        model.cardDidAppear(first, now: now)
        // Four quick swipes without the feed settling in between: past the cards a recompose keeps.
        let landingIndex = firstIndex + Tuning.feedLockedAhead + 2
        try #require(landingIndex < model.items.count - 1)
        let landing = model.items[landingIndex]
        // What stays put: everything up to the post on screen, and the cards after it that neither the recompose
        // nor the flow controller may move.
        let kept = min(Tuning.feedLockedAhead, Tuning.feedFlowLockedAhead)
        let throughLanding = Array(model.items.prefix(landingIndex + 1 + kept).map(\.id))

        model.pageSettled(on: landing.id)
        #expect(model.currentIndex == landingIndex)
        model.cardDidDisappear(first, watchedSeconds: 0.5, now: now.addingTimeInterval(1))

        #expect(!model.recomposeMillis.isEmpty, "the tail was recomposed")
        #expect(Array(model.items.prefix(throughLanding.count).map(\.id)) == throughLanding,
                "the post on screen, the cards before it and the next one stay where they are")
        #expect(model.item(id: landing.id) != nil)
        #expect(Set(model.items.map(\.id)).count == model.items.count, "no card twice")
        model.cardDidAppear(landing, now: now.addingTimeInterval(1))
        #expect(model.currentIndex == landingIndex)
    }

    @Test func settlingOnAnUnknownPostChangesNothing() async {
        let model = model()
        await model.load(now: EngineFixtures.now)
        let before = model.currentIndex
        model.pageSettled(on: "not-in-the-feed")
        #expect(model.currentIndex == before)
    }
}
