//
//  NotificationPlanner.swift
//  Okiri
//
//  Plans the device's local notifications (retention RL-1, docs/retention-lifecycle-spec.md §3, §5). Pure: from the
//  learner's state, the settings, the ledger, `now` and a calendar, the full set of local notifications to have
//  pending. The scheduler replaces the pending set with it at every foreground and background, after a learning
//  moment, on a time-zone change and on a settings change, so practising cancels today's streak saver.
//
//  What it plans (the beta's local types):
//  - the streak saver, merged with review due when both qualify (one nudge): today when the learner has not
//    practised yet and the streak is ≥ 2; tomorrow only when today is practised (otherwise tomorrow has no streak);
//  - review due on its own: entitled to reviews (FeatureGate), ≥ 5 due, no review for 2 days;
//  - the weekly recap: Sunday 18:00 of THIS ISO week, only with ≥ 1 proven figure (none for an empty week).
//  Never on the install day (nudges), never inside quiet hours, never within 2 h after the app was last open, and
//  every candidate passes NotifyPolicy against the ledger plus what is already planned. At most 20 pending.
//
//  Fire time (§3.2): the habitual time, the median local minute of the learning moments of the last 14 days rounded
//  to 15 minutes, minus 30; 19:00 with fewer than 4 moments; clamped to [17:00, midnight − 2 h] and moved out of quiet
//  hours. Wall-clock components in the given calendar, so the time holds across DST.
//
//  The tap target is never a paid surface for a free learner: the streak saver opens a free learning card, review
//  due is planned only when reviews are open (`reviewsOpen`).
//

import Foundation

nonisolated enum NotificationRoute: String, Codable, Hashable, Sendable {
    /// A one-minute learning card at the top of For you (free-taste aware).
    case quickCard
    /// The swipe review.
    case review
    /// The recap.
    case recap
}

nonisolated struct PlannedNotification: Equatable, Sendable {
    /// Stable per type and day (`okiri.local.<type>.<yyyy-MM-dd>`).
    var id: String
    var type: NotifyType
    var fireAt: Date
    /// Wall-clock components for `UNCalendarNotificationTrigger` (year, month, day, hour, minute).
    var components: DateComponents
    var text: NotificationText
    var route: NotificationRoute
    var isPassive: Bool { type.isPassive }
}

nonisolated struct PlannerState: Sendable {
    var now: Date
    /// The current streak (today counts once practised; DST-safe, `AppStore.currentStreak`).
    var streak: Int
    var practisedToday: Bool
    /// Due review cards now, and whether the "due" framing is shown (`AppStore.showsDueCount`).
    var dueCount: Int = 0
    var showsDueCount: Bool = true
    var lastReviewAt: Date? = nil
    /// Reviews are open to this learner (FeatureGate: open week, trial, paid or the beta).
    var reviewsOpen: Bool = true
    /// This ISO week's proven figures for the recap (the active language's).
    var weekFigures = RecapFigures()
    var languageName: String
}

nonisolated enum NotificationPlanner {
    static func plan(state: PlannerState, prefs: NotificationPrefs, ledger: NotificationLedger,
                     calendar: Calendar) -> [PlannedNotification] {
        let now = state.now
        var candidates: [PlannedNotification] = []

        let minute = nudgeMinute(moments: ledger.learningMoments, now: now, prefs: prefs, calendar: calendar)
        for offset in 0...1 {
            guard let minute,
                  let day = calendar.date(byAdding: .day, value: offset, to: calendar.startOfDay(for: now)) else { continue }
            if let installed = ledger.installedAt, calendar.isDate(installed, inSameDayAs: day) { continue }
            // Today's saver only while today is still empty; tomorrow's only when today keeps the streak alive.
            let streakThen = offset == 0 ? (state.practisedToday ? 0 : state.streak) : (state.practisedToday ? state.streak : 0)
            let saver = prefs.streakReminders && streakThen >= Tuning.notifyStreakMin
            guard var fireAt = date(on: day, minute: minute, calendar: calendar) else { continue }
            if let foreground = ledger.lastForegroundAt {
                let earliest = foreground.addingTimeInterval(Tuning.notifyForegroundQuietSeconds)
                if fireAt < earliest {
                    guard calendar.isDate(earliest, inSameDayAs: day), inNudgeWindow(earliest, prefs: prefs, calendar: calendar) else { continue }
                    fireAt = earliest
                }
            }
            guard fireAt > now else { continue }
            let review = reviewQualifies(state, prefs: prefs, at: fireAt)
            if saver {
                let text = NotificationCopy.streakSaver(streak: streakThen, reviewDue: review ? state.dueCount : nil,
                                                        showsDueCount: state.showsDueCount)
                candidates.append(make(.streakSaver, fireAt: fireAt, text: text, route: review ? .review : .quickCard, calendar: calendar))
            } else if review {
                candidates.append(make(.reviewDue, fireAt: fireAt,
                                       text: NotificationCopy.reviewDue(state.dueCount, showsDueCount: state.showsDueCount),
                                       route: .review, calendar: calendar))
            }
        }

        if prefs.weeklyRecap, let recapAt = recapDate(now: now, calendar: calendar),
           let text = NotificationCopy.weeklyRecap(state.weekFigures, languageName: state.languageName) {
            candidates.append(make(.weeklyRecap, fireAt: recapAt, text: text, route: .recap, calendar: calendar))
        }

        // The policy, in time order, against the ledger plus what this plan already holds.
        var spent = ledger.delivered
        var planned: [PlannedNotification] = []
        for candidate in candidates.sorted(by: { $0.fireAt < $1.fireAt }) {
            guard planned.count < Tuning.notifyMaxPending else { break }
            guard prefs.allows(candidate.type) else { continue }
            let decision = NotifyPolicy.allows(NotifyCandidate(type: candidate.type, fireAt: candidate.fireAt),
                                               ledger: spent, prefs: prefs, calendar: calendar)
            guard decision.allowed else { continue }
            planned.append(candidate)
            spent.append(NotifyLedgerEntry(type: candidate.type, at: candidate.fireAt, planned: true))
        }
        return planned
    }

    // MARK: Pieces (internal for the tests)

    static func reviewQualifies(_ state: PlannerState, prefs: NotificationPrefs, at fireAt: Date) -> Bool {
        guard prefs.reviews, state.reviewsOpen, state.dueCount >= Tuning.notifyReviewDueMin else { return false }
        if let last = state.lastReviewAt, fireAt.timeIntervalSince(last) < Double(Tuning.notifyReviewIdleDays) * 86_400 { return false }
        return true
    }

    /// The habitual nudge minute (local minutes from midnight), or nil when quiet hours leave no room in the window.
    static func nudgeMinute(moments: [Date], now: Date, prefs: NotificationPrefs, calendar: Calendar) -> Int? {
        let since = now.addingTimeInterval(-Double(Tuning.notifyHabitLookbackDays) * 86_400)
        let minutes = moments.filter { $0 >= since && $0 <= now }.map { d -> Int in
            let c = calendar.dateComponents([.hour, .minute], from: d)
            return (c.hour ?? 0) * 60 + (c.minute ?? 0)
        }.sorted()
        var m: Int
        if minutes.count < Tuning.notifyHabitMinSamples {
            m = Tuning.notifyDefaultNudgeMinute
        } else {
            let mid = minutes.count / 2
            let median = minutes.count % 2 == 1 ? minutes[mid] : (minutes[mid - 1] + minutes[mid]) / 2
            let step = Tuning.notifyHabitRoundMinutes
            m = Int((Double(median) / Double(step)).rounded()) * step - Tuning.notifyHabitLeadMinutes
        }
        let latest = 24 * 60 - Tuning.notifyNudgeBeforeMidnightMinutes
        m = min(max(m, Tuning.notifyNudgeEarliestMinute), latest)
        // Out of quiet hours: step back to the last free quarter hour in the window.
        while NotifyPolicy.isQuiet(minute: m, prefs: prefs) {
            m -= Tuning.notifyHabitRoundMinutes
            if m < Tuning.notifyNudgeEarliestMinute { return nil }
        }
        return m
    }

    static func inNudgeWindow(_ date: Date, prefs: NotificationPrefs, calendar: Calendar) -> Bool {
        let c = calendar.dateComponents([.hour, .minute], from: date)
        let m = (c.hour ?? 0) * 60 + (c.minute ?? 0)
        return m >= Tuning.notifyNudgeEarliestMinute && m <= 24 * 60 - Tuning.notifyNudgeBeforeMidnightMinutes
            && !NotifyPolicy.isQuiet(minute: m, prefs: prefs)
    }

    /// The recap's moment in THIS ISO week (Monday-first weeks), nil once it has passed.
    static func recapDate(now: Date, calendar: Calendar) -> Date? {
        var iso = calendar
        iso.firstWeekday = 2
        iso.minimumDaysInFirstWeek = 4
        guard let week = iso.dateInterval(of: .weekOfYear, for: now) else { return nil }
        var day = iso.startOfDay(for: week.start)
        while day < week.end {
            if iso.component(.weekday, from: day) == Tuning.notifyRecapWeekday {
                guard let at = date(on: day, minute: Tuning.notifyRecapMinute, calendar: calendar), at > now else { return nil }
                return at
            }
            guard let next = iso.date(byAdding: .day, value: 1, to: day) else { break }
            day = next
        }
        return nil
    }

    /// The wall-clock moment `minute` on `day` in the calendar (DST-safe).
    static func date(on day: Date, minute: Int, calendar: Calendar) -> Date? {
        calendar.date(bySettingHour: minute / 60, minute: minute % 60, second: 0, of: day)
    }

    static func make(_ type: NotifyType, fireAt: Date, text: NotificationText, route: NotificationRoute,
                     calendar: Calendar) -> PlannedNotification {
        let comps = calendar.dateComponents([.year, .month, .day, .hour, .minute], from: fireAt)
        let id = "\(Tuning.notifyRequestPrefix)\(type.rawValue).\(DayKey.key(for: fireAt, calendar: calendar))"
        return PlannedNotification(id: id, type: type, fireAt: fireAt, components: comps, text: text, route: route)
    }
}

// MARK: - The soft permission ask (§6.1)

nonisolated enum NotificationAskPolicy {
    /// Whether to show the soft ask now. Never at first launch or in the first session: the first ask needs a learning
    /// win on a second distinct day (or a streak of 3); a "Not now" allows at most two re-asks, each ≥ 7 days later and
    /// at a new, higher streak trigger (3, then 7). Never once the system has decided, never after "Yes".
    static func shouldAsk(prefs: NotificationPrefs, authorizationUndetermined: Bool, practiceDayCount: Int,
                          practisedToday: Bool, streak: Int, now: Date, calendar: Calendar) -> Bool {
        guard authorizationUndetermined, !prefs.ask.answeredYes else { return false }
        let ask = prefs.ask
        guard ask.timesAsked < Tuning.notifyAskMaxTimes else { return false }
        if ask.timesAsked == 0 {
            return practisedToday && (practiceDayCount >= 2 || streak >= Tuning.notifyAskStreakTrigger)
        }
        guard let last = ask.lastAskedAt,
              let days = calendar.dateComponents([.day], from: calendar.startOfDay(for: last), to: calendar.startOfDay(for: now)).day,
              days >= Tuning.notifyAskMinDaysApart else { return false }
        let triggers = Tuning.notifyAskReaskStreaks
        let index = min(ask.timesAsked - 1, triggers.count - 1)
        let trigger = triggers[max(0, index)]
        return practisedToday && streak >= trigger && streak > ask.lastAskStreak
    }

    static func recordAsked(_ prefs: inout NotificationPrefs, yes: Bool, streak: Int, now: Date) {
        prefs.ask.timesAsked += 1
        prefs.ask.lastAskedAt = now
        prefs.ask.lastAskStreak = streak
        if yes { prefs.ask.answeredYes = true }
    }
}
