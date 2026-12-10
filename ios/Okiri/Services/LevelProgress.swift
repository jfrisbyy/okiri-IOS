//
//  LevelProgress.swift
//  Okiri
//
//  The displayed level and the level-up rule. A learner levels up automatically
//  when every concept of their band that counts toward the level is MASTERED
//  under the rule (`MasteryRule`: two days, recognition and recall, a
//  productive use for grammar; recognition alone for a concept the concept map
//  marks recognition-only, `Concept.productive`) — whichever path supplied the evidence: full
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
//  FE-18 (build plan FE-18; owner, 7 December 2026, evening: "a level needs its
//  concepts mastered and enough of the level's high-frequency words proven";
//  "the vocabulary part switches on only once the word-knowledge estimate is
//  reliable"): a band also needs `Tuning.vocabLevelGateShare` of its cumulative
//  word target proven in graded practice (FE-6's proof: graded correct answers on
//  two days, recognition and recall) or estimated known from graded evidence
//  (`VocabularyModel.levelGate`). Behind `Tuning.levelUpVocabularyEnabled`. An
//  estimate that is not yet reliable never blocks ("not yet measured"), and a
//  band the vocabulary part once let through stays passed: the level never drops.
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
    /// FE-18: the vocabulary part of this band's level-up; nil while it is switched off.
    /// "Not yet measured" (`.notMeasured`) never blocks.
    var vocabulary: VocabularyGateStatus? = nil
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
    ///
    /// FE-18: `vocabularyHeld` says whether a band's vocabulary part holds (always, while it
    /// is switched off); a band whose concepts are mastered but whose words are not stops the
    /// climb there.
    static func certifiedLevel(floor: CEFRLevel, authoredByBand: [CEFRLevel: Set<String>],
                               mastered: Set<String>,
                               scriptMilestoneMet: () -> Bool = { true },
                               vocabularyHeld: (CEFRLevel) -> Bool = { _ in true }) -> CEFRLevel {
        var level = floor
        while progress(in: level, authoredByBand: authoredByBand, mastered: mastered).isPassed,
              vocabularyHeld(level),
              level != .A1 || scriptMilestoneMet(),
              let up = next(after: level) {
            level = up
        }
        return level
    }

    // MARK: FE-18 — vocabulary in level-up

    /// Proven lemmas that fall inside a band's cumulative word target. Ranks never reach the
    /// device, so a band that STRADDLES the target is prorated by the share of the band at or
    /// below the target (band 1000-2000, target 1500: half its proven words count), rounded
    /// down. Counting it whole let words ranked above the target pay the gate (engine audit B16).
    /// A band with no upper edge counts whole.
    static func provenWithin(target: Int, provenPerBand: [Int], bandEdges: [Int]) -> Int {
        var lower = 0
        var total = 0.0
        for (i, proven) in provenPerBand.enumerated() {
            guard lower < target else { break }
            let count = Double(max(0, proven))
            if i < bandEdges.count, bandEdges[i] > target, bandEdges[i] > lower {
                total += count * Double(target - lower) / Double(bandEdges[i] - lower)
            } else {
                total += count
            }
            lower = i < bandEdges.count ? bandEdges[i] : Int.max
        }
        return Int(total.rounded(.down))
    }

    /// The vocabulary part of a level-up at `level`: passed once `vocabLevelGateShare` of the
    /// level's cumulative target is proven in graded practice, or estimated known from graded
    /// evidence (FE-6's gate, measured only when the estimate is reliable); otherwise not yet,
    /// or not yet measured while neither the proof nor a reliable estimate says enough.
    /// Taps, watching and self-reports never count (FE-6 books them nowhere near proof or a band).
    static func vocabularyStatus(model: VocabularyModel, level: CEFRLevel, config: TargetLanguageConfig,
                                 prior: VocabularyPrior) -> VocabularyGateStatus {
        let target = VocabularyPrior.target(config: config, level: level)
        let needed = Int((Tuning.vocabLevelGateShare * Double(target)).rounded(.up))
        let proven = provenWithin(target: target, provenPerBand: model.provenPerBand, bandEdges: config.bandEdges)
        if needed > 0 && proven >= needed { return .passed(known: proven, needed: needed) }
        switch model.levelGate(level: level, config: config, prior: prior) {
        case .notMeasured: return .notMeasured
        case .notYet(let known, let need): return .notYet(known: max(known, proven), needed: need)
        case .passed(let known, let need): return .passed(known: max(known, proven), needed: need)
        }
    }

    /// Whether the vocabulary part lets a band through: always while switched off (`status`
    /// nil), for a band the displayed level already passed (`heldThrough`: the level never
    /// drops), when passed, and when not yet measured (an unreliable estimate never blocks).
    static func vocabularyHolds(_ status: VocabularyGateStatus?, level: CEFRLevel, heldThrough: CEFRLevel?) -> Bool {
        if let held = heldThrough, level.order < held.order { return true }
        guard let status else { return true }
        if case .notYet = status { return false }
        return true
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
