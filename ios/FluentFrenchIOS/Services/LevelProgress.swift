//
//  LevelProgress.swift
//  FluentFrenchIOS
//
//  The displayed level and the level-up rule (redesign pass 2). A learner levels
//  up when they have passed the full lessons of their current level: every
//  authored concept of the band has a full lesson completed at or above
//  `Tuning.fullLessonPassAccuracy`. There is no separate exam.
//
//  Only what the learner SEES follows this rule — the level ring, "Learning
//  French · A2" and the level-up moment. The engine's own ability estimate
//  (`AppStore.abilityTheta` / `learnerLevel`) keeps driving selection untouched.
//
//  Pure and view-free: the store hands in which concepts are authored at which
//  band and which concepts the learner has passed, and this decides the rest.
//

import Foundation

/// How far the learner is through one band's full lessons.
nonisolated struct BandProgress: Hashable, Sendable {
    let level: CEFRLevel
    /// Authored concepts of the band that have a passed full lesson.
    let passed: Int
    /// Authored concepts of the band (the ones the app can actually teach).
    let total: Int

    /// A band with nothing authored can never be passed: there is nothing to pass.
    var isPassed: Bool { total > 0 && passed >= total }
    /// 0…1 for the level ring; 0 for a band with nothing authored.
    var fraction: Double { total > 0 ? min(1, Double(passed) / Double(total)) : 0 }
    /// Lessons still to pass before the next level.
    var remaining: Int { max(0, total - passed) }
}

/// The moment a learner moved up a level, for the UI to celebrate once.
nonisolated struct LevelUpEvent: Hashable, Sendable {
    let from: CEFRLevel
    let to: CEFRLevel
    let at: Date
}

nonisolated enum LevelProgress {
    /// The band after `level`, or nil at the top.
    static func next(after level: CEFRLevel) -> CEFRLevel? {
        let all = CEFRLevel.allCases
        guard let i = all.firstIndex(of: level), all.index(after: i) < all.endIndex else { return nil }
        return all[all.index(after: i)]
    }

    /// Authored concepts grouped by band: `teachable` is the set of concept ids the
    /// content can teach, `levels` the band of every known concept.
    static func authoredByBand(teachable: Set<String>, levels: [String: CEFRLevel]) -> [CEFRLevel: Set<String>] {
        var out: [CEFRLevel: Set<String>] = [:]
        for id in teachable {
            guard let level = levels[id] else { continue }
            out[level, default: []].insert(id)
        }
        return out
    }

    /// Progress through one band.
    static func progress(in level: CEFRLevel, authoredByBand: [CEFRLevel: Set<String>],
                         passed: Set<String>) -> BandProgress {
        let authored = authoredByBand[level] ?? []
        return BandProgress(level: level, passed: authored.intersection(passed).count, total: authored.count)
    }

    /// The displayed level: start at `floor` (where placement put the learner, A1
    /// for a beginner) and move up past every band whose full lessons are all
    /// passed. A band with nothing authored stops the climb, so passing all of A2
    /// shows B1 — the level now being worked on — and never skips past it.
    static func certifiedLevel(floor: CEFRLevel, authoredByBand: [CEFRLevel: Set<String>],
                               passed: Set<String>) -> CEFRLevel {
        var level = floor
        while progress(in: level, authoredByBand: authoredByBand, passed: passed).isPassed,
              let up = next(after: level) {
            level = up
        }
        return level
    }

    /// Whether a completed full lesson counts as a pass for its concept: a lesson
    /// played to the end (not a quit, not a capstone) at or above the pass accuracy.
    static func isPass(accuracy: Double, completed: Bool, isCapstone: Bool,
                       passAccuracy: Double = Tuning.fullLessonPassAccuracy) -> Bool {
        completed && !isCapstone && accuracy >= passAccuracy
    }

    /// The event to raise when the displayed level moved up; nil otherwise.
    static func levelUp(from before: CEFRLevel, to after: CEFRLevel, at now: Date) -> LevelUpEvent? {
        after.order > before.order ? LevelUpEvent(from: before, to: after, at: now) : nil
    }
}
