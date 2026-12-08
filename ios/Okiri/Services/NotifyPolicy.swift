//
//  NotifyPolicy.swift
//  Okiri
//
//  The frequency policy every notification passes (retention RL-1, docs/retention-lifecycle-spec.md §5.1). Pure.
//  The same rules run on the server for remote push (RL-3, `_shared/notify_policy.ts`, wave 5) from the shared
//  fixture `fixtures/notify/policy_cases_v1.json`, so the two cannot drift.
//
//  | Rule                | Normal                  | Fewer          |
//  | Nudges a day        | 1                       | 1 every other day |
//  | Content a day       | 1                       | 1              |
//  | Total a day         | 2                       | 1              |
//  | Rolling 7 days      | 5                       | 3              |
//  | Minimum gap         | 3 h                     | 3 h            |
//  | Fatigue             | 3 unopened in a row → nudges every other day; 5 → nudges off (recap only) until an open |
//  | Quiet hours         | 21:00–08:30 local, learner-editable |
//  Service notifications (billing) are exempt from every cap, never from quiet hours.
//

import Foundation

nonisolated struct NotifyCandidate: Equatable, Sendable {
    var type: NotifyType
    var fireAt: Date
    var kind: NotifyKind { type.kind }
}

nonisolated enum NotifyDenial: String, Equatable, Sendable {
    case quietHours, nudgeCap, contentCap, dailyCap, weeklyCap, minGap, everyOtherDay, fatigueNudgesOff
}

nonisolated enum NotifyDecision: Equatable, Sendable {
    case allow
    case deny(NotifyDenial)

    var allowed: Bool { self == .allow }
}

nonisolated enum NotifyPolicy {
    static func allows(_ candidate: NotifyCandidate, ledger: [NotifyLedgerEntry], prefs: NotificationPrefs,
                       calendar: Calendar) -> NotifyDecision {
        let at = candidate.fireAt
        if isQuiet(at, prefs: prefs, calendar: calendar) { return .deny(.quietHours) }
        if candidate.kind == .service { return .allow }

        let fewer = prefs.frequency == .fewer
        let counted = ledger.filter { $0.kind != .service }
        let sameDay = counted.filter { calendar.isDate($0.at, inSameDayAs: at) }

        if candidate.kind == .nudge {
            let run = unopenedRun(ledger, before: at)
            if run >= Tuning.notifyFatigueNudgesOff { return .deny(.fatigueNudgesOff) }
            if sameDay.filter({ $0.kind == .nudge }).count >= Tuning.notifyNudgesPerDay { return .deny(.nudgeCap) }
            if fewer || run >= Tuning.notifyFatigueEveryOtherDay,
               let yesterday = calendar.date(byAdding: .day, value: -1, to: at),
               counted.contains(where: { $0.kind == .nudge && calendar.isDate($0.at, inSameDayAs: yesterday) }) {
                return .deny(.everyOtherDay)
            }
        }
        if candidate.kind == .content, sameDay.filter({ $0.kind == .content }).count >= Tuning.notifyContentPerDay {
            return .deny(.contentCap)
        }
        let dayCap = fewer ? Tuning.notifyTotalPerDayFewer : Tuning.notifyTotalPerDay
        if sameDay.count >= dayCap { return .deny(.dailyCap) }

        let weekStart = at.addingTimeInterval(-7 * 86_400)
        let weekCap = fewer ? Tuning.notifyRollingWeekFewer : Tuning.notifyRollingWeek
        if counted.filter({ $0.at > weekStart && $0.at <= at }).count >= weekCap { return .deny(.weeklyCap) }

        if counted.contains(where: { abs($0.at.timeIntervalSince(at)) < Tuning.notifyMinGapSeconds }) { return .deny(.minGap) }
        return .allow
    }

    /// Whether a moment falls in the learner's quiet hours (local wall time; the window may wrap past midnight).
    static func isQuiet(_ date: Date, prefs: NotificationPrefs, calendar: Calendar) -> Bool {
        let c = calendar.dateComponents([.hour, .minute], from: date)
        return isQuiet(minute: (c.hour ?? 0) * 60 + (c.minute ?? 0), prefs: prefs)
    }

    static func isQuiet(minute: Int, prefs: NotificationPrefs) -> Bool {
        let start = prefs.quietStartMinute, end = prefs.quietEndMinute
        if start == end { return false }
        return start < end ? (minute >= start && minute < end) : (minute >= start || minute < end)
    }

    /// Delivered notifications in a row, newest first before `date`, none of them opened (planned ones never count).
    static func unopenedRun(_ ledger: [NotifyLedgerEntry], before date: Date) -> Int {
        var run = 0
        for entry in ledger.filter({ !$0.planned && $0.at < date && $0.kind != .service }).sorted(by: { $0.at > $1.at }) {
            if entry.opened { break }
            run += 1
        }
        return run
    }
}
