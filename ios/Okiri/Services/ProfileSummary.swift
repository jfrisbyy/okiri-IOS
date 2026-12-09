//
//  ProfileSummary.swift
//  Okiri
//
//  What the My words and Profile tabs show, decided view-free (docs/redesign-spec.md):
//  a saved word's strength dashes and due chip, where a saved feed card opens,
//  the Profile stat tiles, the level ring and the unlocks row. The views only
//  render these values; every rule here is compiled and tested on Linux.
//
//  No French is authored here. Words come from the learner's deck, saved cards
//  from the feed, and every English line from `HomeCopy` / `ReadinessCopy`.
//

import Foundation

// MARK: - My words: strength dashes

/// A saved word's mastery streak as dashes: `filled` of `total`, where `total` is
/// the streak that earns the mastery badge (`Tuning.gapMasteryStreak`).
nonisolated struct WordStrength: Hashable, Sendable {
    /// Dashes lit: consecutive correct answers, capped at `total`.
    let filled: Int
    /// Dashes drawn: the mastery streak.
    let total: Int
    /// The streak has reached the mastery target.
    let isMastered: Bool

    init(consecutiveCorrect: Int, target: Int = Tuning.gapMasteryStreak) {
        let total = max(1, target)
        self.total = total
        self.filled = min(max(0, consecutiveCorrect), total)
        self.isMastered = consecutiveCorrect >= total
    }

    init(_ gap: GapItem) {
        self.init(consecutiveCorrect: gap.consecutiveCorrect)
    }

    /// How the dashes are coloured: green only at mastery, amber while a streak is
    /// building, unlit before the first correct answer (the card's existing rule).
    var tone: WordStrengthTone {
        if isMastered { return .mastered }
        return filled > 0 ? .building : .none
    }

    /// 0…1, for a bar.
    var fraction: Double { Double(filled) / Double(total) }

    /// What VoiceOver reads for the dashes.
    var spoken: String { "mastery streak \(filled) of \(total)" }
}

/// The colour family of `WordStrength` (mapped to a colour in the view).
nonisolated enum WordStrengthTone: Hashable, Sendable {
    case none, building, mastered
}

// MARK: - My words: due chip

/// A saved word's due chip, under the SAME rule as every count and every lesson
/// (firstrun-8-2, read-9-2). A word whose concept is still waiting on its
/// prerequisites is never offered by a lesson, so it says so instead of
/// "overdue"; a word still waiting for its meaning has the "Translation pending"
/// pill and no second chip.
nonisolated enum WordUrgency: Hashable, Sendable {
    case waitingOnEarlierSkills
    case overdue(days: Int)
    case dueNow

    /// Seconds in a day (a unit, not a tuning knob).
    private static let day: TimeInterval = 86_400

    /// The chip for a word, or nil when nothing is due.
    static func of(nextReviewAt: Date, needsTranslation: Bool, prerequisiteBlocked: Bool,
                   now: Date) -> WordUrgency? {
        if prerequisiteBlocked { return .waitingOnEarlierSkills }
        if needsTranslation { return nil }
        if nextReviewAt < now.addingTimeInterval(-day) {
            let days = Int(now.timeIntervalSince(nextReviewAt) / day)
            return .overdue(days: max(1, days))
        }
        if nextReviewAt <= now { return .dueNow }
        return nil
    }

    /// The chip's text.
    var text: String {
        switch self {
        case .waitingOnEarlierSkills: return "Waiting on earlier skills"
        case .overdue(let days): return "\(days)d overdue"
        case .dueNow: return HomeCopy.dueNowLabel
        }
    }

    /// The chip spelled out for VoiceOver ("3 days overdue", not "3d").
    var spoken: String {
        switch self {
        case .overdue(let days): return "\(days) day\(days == 1 ? "" : "s") overdue"
        default: return text
        }
    }

    /// Whether the chip is a real backlog (drawn in the error colour).
    var isOverdue: Bool {
        if case .overdue = self { return true }
        return false
    }
}

// MARK: - Saved feed cards

/// Where a card saved from the feed opens from the Profile grid: the Watch
/// player (at the saved clip's start), the original link, or nowhere.
nonisolated enum SavedClipDestination: Hashable, Sendable {
    case video(YTVideo, startAt: Double?)
    case link(URL)
    case unavailable

    static func of(_ saved: SavedFeedItem) -> SavedClipDestination {
        if let videoId = saved.videoId?.trimmingCharacters(in: .whitespacesAndNewlines), !videoId.isEmpty {
            let video = YTVideo(videoId: videoId,
                                title: saved.title,
                                channel: saved.creator,
                                thumbnailUrl: saved.thumbnailUrl ?? "",
                                durationSeconds: max(0, saved.durationSeconds ?? 0),
                                views: 0)
            // A clip reopens on the moment that was saved; a Short plays whole.
            let start: Double? = saved.kind == .clip ? saved.clipStart.map { max(0, $0) } : nil
            return .video(video, startAt: start)
        }
        if let raw = saved.url?.trimmingCharacters(in: .whitespacesAndNewlines),
           let url = URL(string: raw),
           let scheme = url.scheme?.lowercased(), scheme == "https" || scheme == "http" {
            return .link(url)
        }
        return .unavailable
    }

    /// Whether tapping the saved card does anything.
    var isOpenable: Bool { self != .unavailable }
}

extension SavedFeedItem {
    /// The SF Symbol on a saved card's tile.
    nonisolated var tileSymbol: String {
        switch kind {
        case .short: return "play.rectangle.on.rectangle.fill"
        case .clip: return "film.fill"
        case .news: return "newspaper.fill"
        case .quickCheck: return "checkmark.circle.fill"
        case .speakPrompt: return "mic.fill"
        // Pass 2 practice cards are never saved (`FeedChromeRules.allowsSave`); a symbol for completeness.
        case .today, .microLesson, .progress, .talkScene, .textScene: return "sparkles"
        }
    }
}

// MARK: - Profile: stat tiles

/// The three glass stat tiles: streak, words, time.
nonisolated struct ProfileStats: Hashable, Sendable {
    /// Current practice streak in days.
    let streak: Int
    /// Every learner-facing word in My words, mastered ones included.
    let words: Int
    /// Lifetime minutes: lessons plus every activity.
    let minutes: Int
}

// MARK: - Profile: level ring

/// The level ring card. Before placement the ring is empty; in the Foundation it
/// fills toward Reading (the gate's own count); after it, toward the next CEFR
/// band by ability (θ between the band floors in `Tuning.levelThetaFloor`).
nonisolated struct LevelRingSummary: Hashable, Sendable {
    /// 0…1.
    let fraction: Double
    /// Inside the ring: the level, or "—" before placement.
    let badge: String
    /// The line under the title: what the ring is counting toward.
    let progressLine: String

    static func make(placed: Bool, level: CEFRLevel, inFoundation: Bool, theta: Double,
                     foundationDone: Int, foundationTarget: Int,
                     readingHeldByGovernor: Bool) -> LevelRingSummary {
        guard placed else {
            return LevelRingSummary(fraction: 0, badge: "—", progressLine: HomeCopy.profileNotPlacedLine)
        }
        if inFoundation {
            let target = max(1, foundationTarget)
            let done = min(max(0, foundationDone), target)
            return LevelRingSummary(fraction: Double(done) / Double(target), badge: level.rawValue,
                                    progressLine: HomeCopy.foundationProgress(done: done, target: target,
                                                                              governorHeld: readingHeldByGovernor))
        }
        let next = nextLevel(after: level)
        let fraction = bandFraction(theta: theta, level: level)
        return LevelRingSummary(fraction: fraction, badge: level.rawValue,
                                progressLine: HomeCopy.profileLevelProgress(percent: Int((fraction * 100).rounded()),
                                                                            next: next))
    }

    /// The CEFR band after `level`, nil at the top.
    static func nextLevel(after level: CEFRLevel) -> CEFRLevel? {
        let all = CEFRLevel.allCases
        guard let index = all.firstIndex(of: level), index + 1 < all.count else { return nil }
        return all[index + 1]
    }

    /// How far θ has come through `level`'s band, 0…1; 1 at the top band. The
    /// lowest band has no floor of its own, so it starts at `Tuning.abilityThetaFloor`.
    static func bandFraction(theta: Double, level: CEFRLevel) -> Double {
        guard let next = nextLevel(after: level) else { return 1 }
        let rawFloor = Tuning.levelThetaFloor(for: level)
        let floor = rawFloor.isFinite ? rawFloor : Tuning.abilityThetaFloor
        let ceiling = Tuning.levelThetaFloor(for: next)
        guard ceiling > floor else { return 0 }
        return min(1, max(0, (theta - floor) / (ceiling - floor)))
    }
}

// MARK: - Profile: unlocks row

/// One tile of the unlocks row, read off the gate (`AppStore.readiness`,
/// `canOpen`, `unlockCondition`).
nonisolated struct ProfileUnlock: Hashable, Sendable, Identifiable {
    let modality: LearningModality
    let readiness: ModalityReadiness
    /// The surface can be opened (Reading opens in the bridge state too).
    let isOpen: Bool
    /// The gate's own sentence when it is not fully open; nil when unlocked.
    let condition: String?

    var id: String { modality.rawValue }

    /// The tile's short status.
    var status: String { HomeCopy.profileUnlockStatus(readiness) }

    /// The order the row shows: the order the gate opens them.
    static let order: [LearningModality] = [.reading, .listening, .speaking, .watching]
}

// MARK: - Profile summary

/// Everything the Profile tab's header, tiles, ring and unlocks show.
nonisolated struct ProfileSummary: Hashable, Sendable {
    let stats: ProfileStats
    let ring: LevelRingSummary
    let unlocks: [ProfileUnlock]
    /// "Learning French · A2".
    let learningLine: String
}

/// What the active Personal target's local record can report. A missing day or
/// proof ledger is kept distinct from a recorded zero.
nonisolated struct PersonalLearningSummary: Equatable {
    struct Day: Equatable, Identifiable {
        let date: Date
        let minutes: [LearningModality: Int]
        let lessons: Int?
        let lessonMinutes: Int?

        var id: Date { date }
        var practiceMinutes: Int { minutes.values.reduce(0, +) + (lessonMinutes ?? 0) }
        var hasRecordedMinutes: Bool { !minutes.isEmpty || lessonMinutes != nil }
        var hasRecord: Bool { hasRecordedMinutes || lessons != nil }
    }

    let days: [Day]
    let reviewsDue: Int
    let recalledSkills: Int?
    let productiveSkills: Int?

    var practiceMix: [LearningModality: Int] {
        days.reduce(into: [:]) { mix, day in
            for (modality, minutes) in day.minutes { mix[modality, default: 0] += minutes }
        }
    }
}

extension AppStore {
    /// The active target owns these collections. AppStore parks and restores them
    /// together when the learner switches languages. Class views use class reports.
    func personalLearningSummary(now: Date = Date()) -> PersonalLearningSummary? {
        guard loadError == nil else { return nil }
        let today = calendar.startOfDay(for: now)
        let days = (-6...0).compactMap { offset -> PersonalLearningSummary.Day? in
            guard let date = calendar.date(byAdding: .day, value: offset, to: today) else { return nil }
            let key = dayKey(date)
            var minutes: [LearningModality: Int] = [:]
            for modality in LearningModality.allCases {
                if let recorded = activityProgress["\(key)|\(modality.rawValue)"] {
                    minutes[modality] = max(0, recorded)
                }
            }
            return PersonalLearningSummary.Day(date: date, minutes: minutes, lessons: lessonsCompletedByDay[key],
                                               lessonMinutes: lessonMinutes[key].map { max(0, $0) })
        }
        let proofs = concepts.map(\.proof).filter { !$0.isEmpty }
        return PersonalLearningSummary(days: days, reviewsDue: dueNowCount(at: now),
                                       recalledSkills: proofs.isEmpty ? nil : proofs.count { $0.has(.recall) },
                                       productiveSkills: proofs.isEmpty ? nil : proofs.count { $0.has(.productive) })
    }

    /// The Profile tab's summary, read once per render.
    var profileSummary: ProfileSummary {
        let placed = hasCompletedAssessment
        let level = learnerLevel
        let inFoundation = isInFoundation
        let foundation = foundationProgress()
        let minutes = totalLessonMinutes + LearningModality.allCases.reduce(0) { $0 + totalMinutes($1) }
        let stats = ProfileStats(streak: currentStreak,
                                 words: visibleGaps.count + masteredGaps.count,
                                 minutes: max(0, minutes))
        let ring = LevelRingSummary.make(placed: placed, level: level, inFoundation: inFoundation,
                                         theta: abilityTheta,
                                         foundationDone: foundation.done, foundationTarget: foundation.target,
                                         readingHeldByGovernor: isReadingHeldByGovernor)
        let unlocks = ProfileUnlock.order.map { modality in
            ProfileUnlock(modality: modality, readiness: readiness(for: modality),
                          isOpen: canOpen(modality), condition: unlockCondition(for: modality))
        }
        return ProfileSummary(stats: stats, ring: ring, unlocks: unlocks,
                              learningLine: HomeCopy.profileLearningLine(language: currentTargetLanguage.displayName,
                                                                         placed: placed, level: level,
                                                                         inFoundation: inFoundation))
    }
}
