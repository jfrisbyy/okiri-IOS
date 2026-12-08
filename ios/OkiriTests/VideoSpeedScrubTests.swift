//
//  VideoSpeedScrubTests.swift
//  OkiriTests
//
//  Speed scrub sideways on every video (wave 4; pass 3 notes, "Speed controls
//  everywhere"): the drag locks to one axis (vertical stays the pager's), left is
//  slower and right faster in steps over 0.5×–1.5×, 1× is a wider snap, every step
//  ticks, the speed is remembered per language and level (French and `xx`), and
//  tapping a caption line goes back to it inside the clip.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct VideoSpeedScrubTests {
    private let width = 400.0
    private var step: Double { width * Tuning.videoScrubStepFraction }

    // MARK: The axis

    @Test func aDragLocksToOneAxisAndVerticalStaysThePagers() {
        let engage = Tuning.videoScrubEngagePoints
        #expect(VideoSpeedScrub.axis(dx: engage / 2, dy: 0) == .undecided, "too short to tell")
        #expect(VideoSpeedScrub.axis(dx: engage + 1, dy: 2) == .horizontal)
        #expect(VideoSpeedScrub.axis(dx: -(engage + 1), dy: -2) == .horizontal, "left is horizontal too")
        #expect(VideoSpeedScrub.axis(dx: 2, dy: engage + 1) == .vertical)
        #expect(VideoSpeedScrub.axis(dx: engage + 1, dy: engage) == .undecided, "a diagonal is not a scrub yet")
        #expect(VideoSpeedScrub.axis(dx: 200, dy: 190) == .vertical, "a long diagonal goes to the pager")
        // Once decided, it stays: a scrub that drifts down is still a scrub, a swipe that drifts sideways a swipe.
        #expect(VideoSpeedScrub.axis(dx: 5, dy: 300, current: .horizontal) == .horizontal)
        #expect(VideoSpeedScrub.axis(dx: 300, dy: 5, current: .vertical) == .vertical)
    }

    // MARK: The rate

    @Test func leftIsSlowerRightIsFasterInSupportedSteps() {
        #expect(VideoSpeedScrub.rates == [0.5, 0.75, 1.0, 1.25, 1.5])
        #expect(VideoSpeedScrub.rate(startRate: 1, dx: 0, width: width) == 1)
        let right = stride(from: 0.0, through: 6 * step, by: step / 4).map { VideoSpeedScrub.rate(startRate: 1, dx: $0, width: width) }
        #expect(zip(right, right.dropFirst()).allSatisfy { $0 <= $1 }, "never slower while moving right")
        #expect(right.last == 1.5, "clamped at the fastest")
        let left = stride(from: 0.0, through: 6 * step, by: step / 4).map { VideoSpeedScrub.rate(startRate: 1, dx: -$0, width: width) }
        #expect(zip(left, left.dropFirst()).allSatisfy { $0 >= $1 }, "never faster while moving left")
        #expect(left.last == 0.5, "clamped at the slowest")
        #expect(Set(right + left).isSubset(of: Set(VideoSpeedScrub.rates)), "only the player's supported rates")
    }

    @Test func oneTimesIsAWiderSnap() {
        // From 1×, a full step is not enough to leave it; from 0.75×, half a step reaches it.
        #expect(VideoSpeedScrub.rate(startRate: 1, dx: step * 0.95, width: width) == 1)
        #expect(VideoSpeedScrub.rate(startRate: 1, dx: step * 1.1, width: width) == 1.25)
        #expect(VideoSpeedScrub.rate(startRate: 1, dx: -step * 0.95, width: width) == 1)
        #expect(VideoSpeedScrub.rate(startRate: 0.75, dx: 0, width: width) == 0.75, "no drag, no change")
        #expect(VideoSpeedScrub.rate(startRate: 0.75, dx: step * 0.6, width: width) == 1)
        #expect(VideoSpeedScrub.rate(startRate: 1.5, dx: -step, width: width) == 1.25, "other steps keep their width")
        #expect(VideoSpeedScrub.rate(startRate: 0.5, dx: step * 3, width: width) == 1, "crossing to the other side needs the wider zone")
        #expect(VideoSpeedScrub.rate(startRate: 0.5, dx: step * 4.1, width: width) == 1.25)
        // A rate off the list starts from its nearest step.
        #expect(VideoSpeedScrub.rate(startRate: 1.3, dx: 0, width: width) == 1.25)
        // A zero-width view never divides by zero.
        #expect(VideoSpeedScrub.rates.contains(VideoSpeedScrub.rate(startRate: 1, dx: 50, width: 0)))
    }

    @Test func everyStepTicksAndOneTimesIsTheDetent() {
        #expect(VideoSpeedScrub.tick(from: 1, to: 1) == .none)
        #expect(VideoSpeedScrub.tick(from: 1, to: 1.25) == .step)
        #expect(VideoSpeedScrub.tick(from: 0.75, to: 1) == .detent)
        #expect(VideoSpeedScrub.tick(from: 1.25, to: 1.24) == .none, "the same step")
    }

    @Test func theIndicatorAndThePillReadTheRate() {
        #expect(VideoSpeedScrub.label(1) == "1×")
        #expect(VideoSpeedScrub.label(0.5) == "0.5×")
        #expect(VideoSpeedScrub.label(0.75) == "0.75×")
        #expect(VideoSpeedScrub.label(1.25) == "1.25×")
        #expect(VideoSpeedScrub.label(1.5) == "1.5×")
        #expect(VideoSpeedScrub.label(2) == "2×")
        let pill = Tuning.watchPlaybackSpeeds
        #expect(VideoSpeedScrub.next(after: 1, in: pill) == 1.25)
        #expect(VideoSpeedScrub.next(after: 1.25, in: pill) == 0.75, "wraps")
        #expect(VideoSpeedScrub.next(after: 1.5, in: pill) == 0.75, "a scrubbed rate off the list cycles on from it")
        #expect(VideoSpeedScrub.next(after: 0.5, in: pill) == 0.75)
    }

    // MARK: Remembered per language and level

    @Test func theSpeedIsRememberedPerLanguageAndLevelWithTheLevelsDefault() {
        var memory = VideoSpeedMemory()
        let fr = TargetLanguageConfig.french
        // Nothing chosen: the language's default for the level (A1 0.75×, A2 1×).
        #expect(memory.rate(language: "fr", level: .A1, defaultRate: fr.support(for: .A1)?.playbackSpeed) == 0.75)
        #expect(memory.rate(language: "fr", level: .A2, defaultRate: fr.support(for: .A2)?.playbackSpeed) == 1)
        #expect(memory.rate(language: "fr", level: nil, defaultRate: nil) == 1)
        memory.remember(1.25, language: "fr", level: .A1)
        #expect(memory.rate(language: "fr", level: .A1, defaultRate: 0.75) == 1.25)
        #expect(memory.rate(language: "fr", level: .A2, defaultRate: 1) == 1, "another level keeps its own")
        #expect(memory.rate(language: "xx", level: .A1, defaultRate: 0.75) == 0.75, "another language never inherits it")
        memory.remember(0.5, language: "xx", level: .A1)
        #expect(memory.rate(language: "xx", level: .A1, defaultRate: 0.75) == 0.5)
        #expect(memory.rate(language: "fr", level: .A1, defaultRate: 0.75) == 1.25)
        memory.remember(1.4, language: "fr", level: .B1)
        #expect(memory.rate(language: "fr", level: .B1, defaultRate: 1) == 1.5, "kept as a supported rate")
    }

    @Test func theStoreSurvivesARelaunch() throws {
        let defaults = try #require(UserDefaults(suiteName: "video-speed-\(UUID().uuidString)"))
        let xx = TargetLanguageConfig.testRuns.first { $0.code == "xx" } ?? TargetLanguageConfig.french
        let store = VideoSpeedStore(defaults: defaults, key: "k")
        let start = store.rate(language: xx, level: .B1)
        #expect(VideoSpeedScrub.rates.contains(start))
        store.remember(0.75, language: xx, level: .B1)
        #expect(VideoSpeedStore(defaults: defaults, key: "k").rate(language: xx, level: .B1) == 0.75)
    }

    // MARK: Tap a caption line

    @Test func tappingACaptionGoesBackToTheLineInsideTheClip() {
        let lead = Tuning.videoCaptionReplayLeadIn
        #expect(VideoCaptionReplay.seekTarget(lineStart: 12, window: nil) == 12 - lead)
        #expect(VideoCaptionReplay.seekTarget(lineStart: 0.1, window: nil) == 0)
        let window = ClipWindow(start: 30, end: 60)
        #expect(VideoCaptionReplay.seekTarget(lineStart: 40, window: window) == 40 - lead)
        #expect(VideoCaptionReplay.seekTarget(lineStart: 30.1, window: window) == 30, "never before the clip")
        #expect(VideoCaptionReplay.seekTarget(lineStart: 59.9, window: window) == 60 - Tuning.videoCaptionReplayEndGuard,
                "never at the clip's end, where the loop would fire")
    }
}
