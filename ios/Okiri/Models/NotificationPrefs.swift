//
//  NotificationPrefs.swift
//  Okiri
//
//  The learner's notification settings and the device's notification ledger (retention RL-1,
//  docs/retention-lifecycle-spec.md §3, §5, §6). Codable and tolerant: a missing or unknown field takes its default,
//  so an older or newer build's save always reads. Device-only in the beta (nothing here leaves the phone; the
//  account sync of these settings comes with the remote-push packages in wave 5). Not keyed by target language:
//  there is one streak across every language (R9), and the recap names the active language.
//

import Foundation

/// The notification types (§3.1). Wave 4 plans the local ones; the remote ones are listed so the ledger can record
/// them when RL-3/RL-5 deliver them.
nonisolated enum NotifyType: String, Codable, CaseIterable, Hashable, Sendable {
    case streakSaver = "streak_saver"
    case reviewDue = "review_due"
    case weeklyRecap = "weekly_recap"
    case openWeekEnding = "open_week_ending"
    case storiesEpisode = "stories_episode"
    case friendJoined = "friend_joined"
    case winbackPush = "winback_push"
    case billingProblem = "billing_problem"

    var kind: NotifyKind {
        switch self {
        case .streakSaver, .reviewDue, .openWeekEnding: return .nudge
        case .weeklyRecap, .storiesEpisode, .friendJoined, .winbackPush: return .content
        case .billingProblem: return .service
        }
    }

    /// §6.2: the recap and Stories are passive; everything else active. Never time-sensitive or critical.
    var isPassive: Bool { self == .weeklyRecap || self == .storiesEpisode }
}

/// §3.1 classes: a nudge asks for a small action; content brings something new; service (billing) bypasses the caps
/// but never quiet hours.
nonisolated enum NotifyKind: String, Codable, Hashable, Sendable {
    case nudge, content, service
}

nonisolated enum NotifyFrequency: String, Codable, CaseIterable, Hashable, Sendable {
    case normal, fewer

    var label: String { self == .normal ? "Normal" : "Fewer" }
}

/// The soft permission ask's history (§6.1).
nonisolated struct NotificationAskState: Codable, Equatable, Sendable {
    var timesAsked: Int = 0
    var lastAskedAt: Date? = nil
    /// The learner said "Yes, notify me" (the system prompt followed).
    var answeredYes: Bool = false
    /// The streak at the last ask (a re-ask needs a new, higher trigger).
    var lastAskStreak: Int = 0

    init() {}

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        timesAsked = max(0, (try? c.decodeIfPresent(Int.self, forKey: .timesAsked)) ?? 0)
        lastAskedAt = try? c.decodeIfPresent(Date.self, forKey: .lastAskedAt)
        answeredYes = (try? c.decodeIfPresent(Bool.self, forKey: .answeredYes)) ?? false
        lastAskStreak = max(0, (try? c.decodeIfPresent(Int.self, forKey: .lastAskStreak)) ?? 0)
    }

    private enum CodingKeys: String, CodingKey { case timesAsked, lastAskedAt, answeredYes, lastAskStreak }
}

nonisolated struct NotificationPrefs: Codable, Equatable, Sendable {
    var streakReminders: Bool = true
    var reviews: Bool = true
    var weeklyRecap: Bool = true
    var frequency: NotifyFrequency = .normal
    /// Quiet hours in local minutes from midnight; the window may wrap past midnight (the default 21:00–08:30 does).
    var quietStartMinute: Int = Tuning.notifyQuietStartMinute
    var quietEndMinute: Int = Tuning.notifyQuietEndMinute
    var ask = NotificationAskState()

    init() {}

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        streakReminders = (try? c.decodeIfPresent(Bool.self, forKey: .streakReminders)) ?? true
        reviews = (try? c.decodeIfPresent(Bool.self, forKey: .reviews)) ?? true
        weeklyRecap = (try? c.decodeIfPresent(Bool.self, forKey: .weeklyRecap)) ?? true
        frequency = (try? c.decodeIfPresent(NotifyFrequency.self, forKey: .frequency)) ?? .normal
        quietStartMinute = Self.minute((try? c.decodeIfPresent(Int.self, forKey: .quietStartMinute)) ?? nil, Tuning.notifyQuietStartMinute)
        quietEndMinute = Self.minute((try? c.decodeIfPresent(Int.self, forKey: .quietEndMinute)) ?? nil, Tuning.notifyQuietEndMinute)
        ask = (try? c.decodeIfPresent(NotificationAskState.self, forKey: .ask)) ?? NotificationAskState()
    }

    private enum CodingKeys: String, CodingKey {
        case streakReminders, reviews, weeklyRecap, frequency, quietStartMinute, quietEndMinute, ask
    }

    /// A minute of the day, or the default when out of range.
    static func minute(_ value: Int?, _ fallback: Int) -> Int {
        guard let value, (0..<1440).contains(value) else { return fallback }
        return value
    }

    /// Whether a type is switched on here (types without a toggle in the beta are on).
    func allows(_ type: NotifyType) -> Bool {
        switch type {
        case .streakSaver: return streakReminders
        case .reviewDue: return reviews
        case .weeklyRecap: return weeklyRecap
        default: return true
        }
    }
}

/// One notification the device planned or saw delivered.
nonisolated struct NotifyLedgerEntry: Codable, Equatable, Sendable {
    var type: NotifyType
    var at: Date
    /// The learner opened it (a tap). Unknown or not yet: false.
    var opened: Bool = false
    /// Planned but not yet delivered (counts against the caps, never toward fatigue).
    var planned: Bool = false

    var kind: NotifyKind { type.kind }

    init(type: NotifyType, at: Date, opened: Bool = false, planned: Bool = false) {
        self.type = type
        self.at = at
        self.opened = opened
        self.planned = planned
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        type = try c.decode(NotifyType.self, forKey: .type)
        at = try c.decode(Date.self, forKey: .at)
        opened = (try? c.decodeIfPresent(Bool.self, forKey: .opened)) ?? false
        planned = (try? c.decodeIfPresent(Bool.self, forKey: .planned)) ?? false
    }

    private enum CodingKeys: String, CodingKey { case type, at, opened, planned }
}

/// The device's memory for the planner: delivered notifications, the learning-moment times (habitual time), the
/// install day and the last foreground. Device-only.
nonisolated struct NotificationLedger: Codable, Equatable, Sendable {
    var delivered: [NotifyLedgerEntry] = []
    var learningMoments: [Date] = []
    var installedAt: Date? = nil
    var lastForegroundAt: Date? = nil
    /// Request identifiers already recorded as delivered (so a re-read of the delivered list counts each once).
    var recordedIds: [String] = []

    init() {}

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        delivered = (try? c.decodeIfPresent([NotifyLedgerEntry].self, forKey: .delivered)) ?? []
        learningMoments = (try? c.decodeIfPresent([Date].self, forKey: .learningMoments)) ?? []
        installedAt = try? c.decodeIfPresent(Date.self, forKey: .installedAt)
        lastForegroundAt = try? c.decodeIfPresent(Date.self, forKey: .lastForegroundAt)
        recordedIds = (try? c.decodeIfPresent([String].self, forKey: .recordedIds)) ?? []
    }

    private enum CodingKeys: String, CodingKey { case delivered, learningMoments, installedAt, lastForegroundAt, recordedIds }

    /// A learning moment at `now`; moments closer than the merge window count once; the oldest go past the cap.
    mutating func recordLearningMoment(_ now: Date) {
        if let last = learningMoments.last, abs(now.timeIntervalSince(last)) < Tuning.notifyLearningMomentMergeSeconds { return }
        learningMoments.append(now)
        if learningMoments.count > Tuning.notifyLearningMomentsKept {
            learningMoments.removeFirst(learningMoments.count - Tuning.notifyLearningMomentsKept)
        }
    }

    /// A delivered notification (once per request id).
    mutating func recordDelivered(id: String, type: NotifyType, at: Date) {
        guard !recordedIds.contains(id) else { return }
        recordedIds.append(id)
        delivered.append(NotifyLedgerEntry(type: type, at: at))
        trim()
    }

    /// The learner opened a notification: marks it (recording it first if the delivered list had not been read).
    mutating func recordOpened(id: String, type: NotifyType, at: Date) {
        if !recordedIds.contains(id) {
            recordedIds.append(id)
            delivered.append(NotifyLedgerEntry(type: type, at: at, opened: true))
        } else if let i = delivered.lastIndex(where: { $0.type == type && abs($0.at.timeIntervalSince(at)) < 86_400 }) {
            delivered[i].opened = true
        }
        trim()
    }

    private mutating func trim() {
        if delivered.count > Tuning.notifyLedgerKept { delivered.removeFirst(delivered.count - Tuning.notifyLedgerKept) }
        if recordedIds.count > Tuning.notifyLedgerKept * 2 { recordedIds.removeFirst(recordedIds.count - Tuning.notifyLedgerKept * 2) }
    }
}
