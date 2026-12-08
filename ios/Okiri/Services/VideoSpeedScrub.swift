//
//  VideoSpeedScrub.swift
//  Okiri
//
//  Speed controls on every video (owner, 8 December 2026: "scrub anywhere to change
//  speed"; music follow-up: "speed (scrub sideways) and 'go back to this line' (tap a
//  word or line in the captions) work the same on every video"):
//   • a horizontal drag anywhere on a playing video changes its speed: left slower,
//     right faster, in steps over the player's supported rates from 0.5× to 1.5×;
//     it snaps to 1× (a wider step there), shows the speed and ticks on each step;
//   • vertical swipes still move between cards (a drag is locked to one axis once
//     it is clearly one or the other); seeking stays on the progress bar;
//   • the speed is remembered per learner, per language and level; a level with no
//     choice yet starts at the language's default for it (A1 0.75×, build plan §2.4);
//   • tapping a caption line goes back to that line (a short lead-in, inside the clip).
//
//  Pure: the views only feed translations and widths in and apply the rate.
//

import Foundation

nonisolated enum VideoSpeedScrub {
    /// Which way a drag is going. Decided once and kept for the rest of the drag.
    enum Axis: Hashable, Sendable {
        case undecided, horizontal, vertical
    }

    /// What the view plays when the rate changes.
    enum Tick: Hashable, Sendable {
        case none
        /// Another step.
        case step
        /// Landed on 1×.
        case detent
    }

    /// The rates a scrub lands on, slowest first.
    static var rates: [Double] { Tuning.videoScrubRates }

    /// The axis of a drag so far (`current` is what it was decided as, if anything).
    static func axis(dx: Double, dy: Double, current: Axis = .undecided) -> Axis {
        guard current == .undecided else { return current }
        let ax = abs(dx), ay = abs(dy)
        let engage = Tuning.videoScrubEngagePoints
        if ax >= engage && ax >= ay * Tuning.videoScrubAxisRatio { return .horizontal }
        if ay >= engage && ay >= ax * Tuning.videoScrubAxisRatio { return .vertical }
        // Far along both without a clear winner: leave it to the vertical pager.
        if max(ax, ay) >= engage * Tuning.videoScrubAxisRatio * 2 { return .vertical }
        return .undecided
    }

    /// The index of the supported rate nearest `rate`.
    static func index(of rate: Double) -> Int {
        let list = rates
        guard !list.isEmpty else { return 0 }
        var best = 0
        for (i, r) in list.enumerated() where abs(r - rate) < abs(list[best] - rate) { best = i }
        return best
    }

    /// The rate a horizontal drag of `dx` points lands on, from `startRate`, on a video
    /// `width` points wide. One step per `Tuning.videoScrubStepFraction` of the width;
    /// 1× holds for an extra `Tuning.videoScrubDetentSteps` of a step on either side.
    static func rate(startRate: Double, dx: Double, width: Double) -> Double {
        let list = rates
        guard !list.isEmpty else { return 1 }
        let stepWidth = max(1, width * Tuning.videoScrubStepFraction)
        let one = Double(index(of: 1))
        let detent = max(0, Tuning.videoScrubDetentSteps)
        // Drag space: every step one unit wide, except 1×, which is 1 + 2·detent wide.
        func dragPosition(_ i: Double) -> Double { i == one ? one : i + (i > one ? detent : -detent) }
        let position = dragPosition(Double(index(of: startRate))) + dx / stepWidth
        let snapped: Double
        if abs(position - one) < 0.5 + detent {
            snapped = one
        } else {
            snapped = (position - (position > one ? detent : -detent)).rounded()
        }
        let clamped = Int(min(Double(list.count - 1), max(0, snapped)))
        return list[clamped]
    }

    /// The feedback for a change from one rate to the next.
    static func tick(from old: Double, to new: Double) -> Tick {
        guard index(of: old) != index(of: new) else { return .none }
        return index(of: new) == index(of: 1) ? .detent : .step
    }

    /// "0.75×", "1×", "1.5×": the indicator and the speed pill.
    static func label(_ rate: Double) -> String {
        let hundredths = Int((rate * 100).rounded())
        var text = String(hundredths / 100)
        let fraction = hundredths % 100
        if fraction != 0 {
            text += fraction % 10 == 0 ? ".\(fraction / 10)" : (fraction < 10 ? ".0\(fraction)" : ".\(fraction)")
        }
        return text + "×"
    }

    /// The next rate a speed button cycles to from `rate` (the first one past it, wrapping).
    static func next(after rate: Double, in speeds: [Double]) -> Double {
        guard let first = speeds.first else { return 1 }
        return speeds.first(where: { $0 > rate + 1e-9 }) ?? first
    }
}

// MARK: - Remembered per learner, per language and level

nonisolated struct VideoSpeedMemory: Codable, Hashable, Sendable {
    /// Rate by "language|level" ("fr|A1"); "language|-" before a level exists.
    private(set) var rates: [String: Double] = [:]

    init() {}

    static func key(language: String, level: CEFRLevel?) -> String {
        "\(language.lowercased())|\(level?.rawValue ?? "-")"
    }

    /// The rate to start a video at: the learner's choice for this language and level,
    /// else the language's default for the level, else 1×. Always a supported rate.
    func rate(language: String, level: CEFRLevel?, defaultRate: Double?) -> Double {
        let chosen = rates[Self.key(language: language, level: level)] ?? defaultRate ?? 1
        return VideoSpeedScrub.rates[VideoSpeedScrub.index(of: chosen)]
    }

    /// Keeps the learner's choice (a supported rate) for this language and level.
    mutating func remember(_ rate: Double, language: String, level: CEFRLevel?) {
        rates[Self.key(language: language, level: level)] = VideoSpeedScrub.rates[VideoSpeedScrub.index(of: rate)]
    }
}

/// The device's memory of the learner's speeds (UserDefaults).
@MainActor
final class VideoSpeedStore {
    static let shared = VideoSpeedStore()

    private let defaults: UserDefaults
    private let key: String
    private(set) var memory: VideoSpeedMemory

    init(defaults: UserDefaults = .standard, key: String = Tuning.videoSpeedMemoryKey) {
        self.defaults = defaults
        self.key = key
        self.memory = defaults.data(forKey: key).flatMap { try? JSONDecoder().decode(VideoSpeedMemory.self, from: $0) } ?? VideoSpeedMemory()
    }

    /// The start rate for a video in `language` at `level`.
    func rate(language: TargetLanguageConfig, level: CEFRLevel?) -> Double {
        memory.rate(language: language.code, level: level, defaultRate: language.support(for: level)?.playbackSpeed)
    }

    func remember(_ rate: Double, language: TargetLanguageConfig, level: CEFRLevel?) {
        memory.remember(rate, language: language.code, level: level)
        if let data = try? JSONEncoder().encode(memory) { defaults.set(data, forKey: key) }
    }
}

// MARK: - Tap a caption line: go back to it

nonisolated enum VideoCaptionReplay {
    /// Where "go back to this line" seeks: the line's start less a short lead-in,
    /// kept inside the card's window when it has one.
    static func seekTarget(lineStart: Double, window: ClipWindow?) -> Double {
        let target = max(0, lineStart - Tuning.videoCaptionReplayLeadIn)
        guard let window else { return target }
        return min(max(target, window.start), max(window.start, window.end - Tuning.videoCaptionReplayEndGuard))
    }
}
