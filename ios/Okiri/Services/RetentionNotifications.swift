//
//  RetentionNotifications.swift
//  Okiri
//
//  The device's notification state and its adapter to the learner's progress (retention RL-1,
//  docs/retention-lifecycle-spec.md §12). Observable and persisted in the defaults domain (device-only in the beta).
//  The UserNotifications side (authorization, the pending set, the delegate) is NotificationScheduler.swift, which
//  is iOS-only; everything here also runs in the Linux harness.
//

import Foundation
import Observation

@MainActor
@Observable
final class RetentionNotifications {
    static let defaultsKey = "ff.notifications.v1"
    /// The app's one instance (the standard defaults domain); tests make their own.
    static let shared = RetentionNotifications(defaults: .standard)

    private(set) var prefs: NotificationPrefs
    private(set) var ledger: NotificationLedger
    /// Where a tapped notification asked to go; the home view consumes it.
    var pendingRoute: NotificationRoute? = nil

    @ObservationIgnored private let defaults: UserDefaults?

    private struct Saved: Codable {
        var prefs: NotificationPrefs
        var ledger: NotificationLedger
    }

    init(defaults: UserDefaults?) {
        self.defaults = defaults
        if let data = defaults?.data(forKey: Self.defaultsKey), let saved = try? JSONDecoder().decode(Saved.self, from: data) {
            prefs = saved.prefs
            ledger = saved.ledger
        } else {
            prefs = NotificationPrefs()
            ledger = NotificationLedger()
        }
    }

    // MARK: Recording

    /// The app came to the foreground (or launched): the install day is set once.
    func recordForeground(_ now: Date = Date()) {
        if ledger.installedAt == nil { ledger.installedAt = now }
        ledger.lastForegroundAt = now
        save()
    }

    func recordLearningMoment(_ now: Date = Date()) {
        let before = ledger.learningMoments.count
        ledger.recordLearningMoment(now)
        if ledger.learningMoments.count != before { save() }
    }

    func recordDelivered(id: String, type: NotifyType, at: Date) {
        ledger.recordDelivered(id: id, type: type, at: at)
        save()
    }

    func recordOpened(id: String, type: NotifyType, at: Date, route: NotificationRoute?) {
        ledger.recordOpened(id: id, type: type, at: at)
        pendingRoute = route
        save()
    }

    func update(_ change: (inout NotificationPrefs) -> Void) {
        var next = prefs
        change(&next)
        next.quietStartMinute = NotificationPrefs.minute(next.quietStartMinute, Tuning.notifyQuietStartMinute)
        next.quietEndMinute = NotificationPrefs.minute(next.quietEndMinute, Tuning.notifyQuietEndMinute)
        guard next != prefs else { return }
        prefs = next
        save()
    }

    func recordAsk(yes: Bool, streak: Int, now: Date = Date()) {
        update { NotificationAskPolicy.recordAsked(&$0, yes: yes, streak: streak, now: now) }
    }

    // MARK: Planning

    func plan(for store: AppStore, now: Date = Date(), calendar: Calendar = .current) -> [PlannedNotification] {
        NotificationPlanner.plan(state: store.notificationPlannerState(now: now, calendar: calendar), prefs: prefs,
                                 ledger: ledger, calendar: calendar)
    }

    func shouldAsk(for store: AppStore, authorizationUndetermined: Bool, now: Date = Date(),
                   calendar: Calendar = .current) -> Bool {
        NotificationAskPolicy.shouldAsk(prefs: prefs, authorizationUndetermined: authorizationUndetermined,
                                        practiceDayCount: store.masteryDays.count, practisedToday: store.practisedOn(now),
                                        streak: store.currentStreak(now: now), now: now, calendar: calendar)
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(Saved(prefs: prefs, ledger: ledger)) else { return }
        defaults?.set(data, forKey: Self.defaultsKey)
    }
}

// MARK: - Store adapter

extension AppStore {
    /// What the notification planner reads from the learner's progress (§12 "PlannerState is built from AppStore").
    /// The recap figures are the active language's, for this ISO week, proven things only.
    func notificationPlannerState(now: Date, calendar: Calendar = .current) -> PlannerState {
        var iso = calendar
        iso.firstWeekday = 2
        iso.minimumDaysInFirstWeek = 4
        let week = iso.dateInterval(of: .weekOfYear, for: now)
        let weekStart = week?.start ?? now.addingTimeInterval(-7 * 86_400)
        let practisedThisWeek = masteryDays.contains { key in
            guard let day = DayKey.date(from: key, calendar: calendar) else { return false }
            return day >= weekStart && day <= now
        }
        var figures = RecapFigures()
        if practisedThisWeek {
            figures.conceptsMastered = concepts.filter { $0.holdsMastery && ($0.provenAt ?? .distantPast) >= weekStart }.count
            figures.wordsProven = gaps.filter { !$0.isProbe && ($0.masteredAt ?? .distantPast) >= weekStart }.count
            let streak = currentStreak(now: now)
            figures.streak = streak >= Tuning.notifyStreakMin ? streak : 0
        }
        return PlannerState(
            now: now,
            streak: currentStreak(now: now),
            practisedToday: practisedOn(now),
            dueCount: dueGaps(at: now).count,
            showsDueCount: showsDueCount,
            lastReviewAt: gaps.compactMap(\.lastReviewedAt).max(),
            reviewsOpen: gate(.reviews, surface: .screen, now: now).allows,
            weekFigures: figures,
            languageName: currentTargetLanguage.displayName
        )
    }
}
