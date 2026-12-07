//
//  LevelProgress.swift
//  FluentFrenchIOS
//
//  The displayed level and the level-up rule. A learner levels up automatically
//  when every concept of their band that counts toward the level is MASTERED
//  under the rule (`MasteryRule`: two days, recognition and recall, a
//  productive use for grammar) — whichever path supplied the evidence: full
//  lessons, the For you feed's proving cards, or both (owner decisions D6, and
//  "Levelling up and the two paths" in docs/redesign-pass3-notes.md). There is
//  no separate exam. Pronunciation concepts stay out of the requirement until
//  phoneme-level scoring exists (D8, `Tuning.countsTowardLevel`).
//
//  A full lesson passed at `Tuning.fullLessonPassAccuracy` is still recorded for
//  the Learn path, but a pass alone no longer moves the level: it is one day of
//  evidence, and the rule asks for two.
//
//  Only what the learner SEES follows this rule — the level ring, "Learning
//  French · A2" and the level-up moment. The engine's own ability estimate
//  (`AppStore.abilityTheta` / `learnerLevel`) keeps driving selection untouched.
//
//  Pure and view-free: the store hands in which concepts are authored at which
//  band and which concepts are mastered under the rule, and this decides the rest.
//

import Foundation

/// How far the learner is through one band.
nonisolated struct BandProgress: Hashable, Sendable {
    let level: CEFRLevel
    /// Authored concepts of the band that are mastered under the rule.
    let mastered: Int
    /// Authored concepts of the band that count toward the level (the ones the app can teach).
    let total: Int

    /// A band with nothing authored can never be passed: there is nothing to master.
    var isPassed: Bool { total > 0 && mastered >= total }
    /// 0…1 for the level ring; 0 for a band with nothing authored.
    var fraction: Double { total > 0 ? min(1, Double(mastered) / Double(total)) : 0 }
    /// Skills still to master before the next level.
    var remaining: Int { max(0, total - mastered) }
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
    /// content can teach, `levels` the band of every known concept. `categories`,
    /// when given, drops the concepts whose category does not count toward the level
    /// (`Tuning.countsTowardLevel` — pronunciation, D8).
    static func authoredByBand(teachable: Set<String>, levels: [String: CEFRLevel],
                               categories: [String: GapCategory] = [:]) -> [CEFRLevel: Set<String>] {
        var out: [CEFRLevel: Set<String>] = [:]
        for id in teachable {
            guard let level = levels[id] else { continue }
            if let category = categories[id], !Tuning.countsTowardLevel(category) { continue }
            out[level, default: []].insert(id)
        }
        return out
    }

    /// Progress through one band: how many of its counted concepts are mastered.
    static func progress(in level: CEFRLevel, authoredByBand: [CEFRLevel: Set<String>],
                         mastered: Set<String>) -> BandProgress {
        let authored = authoredByBand[level] ?? []
        return BandProgress(level: level, mastered: authored.intersection(mastered).count, total: authored.count)
    }

    /// The displayed level: start at `floor` (where placement put the learner, A1
    /// for a beginner) and move up past every band whose counted concepts are all
    /// mastered under the rule. A band with nothing authored stops the climb, so
    /// mastering all of A2 shows B1 — the level now being worked on — and never
    /// skips past it.
    static func certifiedLevel(floor: CEFRLevel, authoredByBand: [CEFRLevel: Set<String>],
                               mastered: Set<String>) -> CEFRLevel {
        var level = floor
        while progress(in: level, authoredByBand: authoredByBand, mastered: mastered).isPassed,
              let up = next(after: level) {
            level = up
        }
        return level
    }

    /// Whether a completed full lesson counts as passed on the Learn path: a lesson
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
