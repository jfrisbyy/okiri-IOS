//
//  NotificationScheduler.swift
//  Okiri
//
//  The UserNotifications side of the beta's local notifications (retention RL-1, docs/retention-lifecycle-spec.md
//  §4, §6, §12). iOS only (not in the Linux harness; the planning is NotificationPlanner, which is).
//
//  - Authorization: the system prompt is asked only after the learner said "Yes" to the soft ask (§6.1), with
//    `.providesAppNotificationSettings` so iOS Settings links to Okiri's own notification settings.
//  - Rescheduling replaces Okiri's pending local requests (ids with `Tuning.notifyRequestPrefix`) with the plan, after
//    copying what was delivered into the ledger. Called at foreground and background, after a learning moment, on a
//    time-zone change and on a settings change.
//  - The delegate records a tap (`opened`) and the route; while the app is open, a nudge is not shown (the learner is
//    already here).
//  No APNs, no remote registration (RL-4, wave 5).
//

import Foundation
import UserNotifications

@MainActor
enum NotificationScheduler {
    /// Called once at launch, before the app finishes launching (OkiriApp.init), so a tap that launched the app is seen.
    static func installDelegate() {
        UNUserNotificationCenter.current().delegate = OkiriNotificationDelegate.shared
    }

    static func authorizationStatus() async -> UNAuthorizationStatus {
        await UNUserNotificationCenter.current().notificationSettings().authorizationStatus
    }

    /// The system prompt (only after the soft ask's "Yes"). True when alerts are allowed.
    static func requestAuthorization() async -> Bool {
        let options: UNAuthorizationOptions = [.alert, .sound, .badge, .providesAppNotificationSettings]
        return (try? await UNUserNotificationCenter.current().requestAuthorization(options: options)) ?? false
    }

    /// Replaces Okiri's pending local notifications with the current plan.
    static func reschedule(store: AppStore, notifications: RetentionNotifications = .shared, now: Date = Date()) async {
        let center = UNUserNotificationCenter.current()
        await recordDelivered(center: center, notifications: notifications)

        let pending = await center.pendingNotificationRequests().map(\.identifier).filter { $0.hasPrefix(Tuning.notifyRequestPrefix) }
        center.removePendingNotificationRequests(withIdentifiers: pending)

        let status = await authorizationStatus()
        guard status == .authorized || status == .provisional || status == .ephemeral else { return }
        for planned in notifications.plan(for: store, now: now) {
            let content = UNMutableNotificationContent()
            content.title = planned.text.title
            content.body = planned.text.body
            content.sound = planned.isPassive ? nil : .default
            content.interruptionLevel = planned.isPassive ? .passive : .active
            content.relevanceScore = planned.type == .streakSaver ? 0.8 : 0.4
            content.threadIdentifier = planned.type.rawValue
            content.userInfo = ["type": planned.type.rawValue, "route": planned.route.rawValue]
            let trigger = UNCalendarNotificationTrigger(dateMatching: planned.components, repeats: false)
            try? await center.add(UNNotificationRequest(identifier: planned.id, content: content, trigger: trigger))
        }
    }

    /// Okiri's delivered notifications go into the ledger once each (the caps and the fatigue rule read it).
    static func recordDelivered(center: UNUserNotificationCenter, notifications: RetentionNotifications) async {
        for note in await center.deliveredNotifications() where note.request.identifier.hasPrefix(Tuning.notifyRequestPrefix) {
            guard let raw = note.request.content.userInfo["type"] as? String, let type = NotifyType(rawValue: raw) else { continue }
            notifications.recordDelivered(id: note.request.identifier, type: type, at: note.date)
        }
    }
}

final class OkiriNotificationDelegate: NSObject, UNUserNotificationCenterDelegate {
    static let shared = OkiriNotificationDelegate()

    /// In the app: Okiri's local nudges and the recap are not shown as banners (the learner is already here).
    nonisolated func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification,
                                            withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        completionHandler(notification.request.identifier.hasPrefix(Tuning.notifyRequestPrefix) ? [.list] : [.banner, .list])
    }

    /// A tap: recorded as opened (it resets the fatigue run) and routed.
    nonisolated func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse,
                                            withCompletionHandler completionHandler: @escaping () -> Void) {
        let request = response.notification.request
        let id = request.identifier
        let date = response.notification.date
        let typeRaw = request.content.userInfo["type"] as? String
        let routeRaw = request.content.userInfo["route"] as? String
        Task { @MainActor in
            if let typeRaw, let type = NotifyType(rawValue: typeRaw) {
                RetentionNotifications.shared.recordOpened(id: id, type: type, at: date,
                                                           route: routeRaw.flatMap(NotificationRoute.init(rawValue:)))
            }
        }
        completionHandler()
    }
}
