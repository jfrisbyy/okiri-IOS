//
//  NotificationViews.swift
//  Okiri
//
//  The beta's local notifications on screen (retention RL-1, docs/retention-lifecycle-spec.md §6):
//  - `RetentionLifecycle`, the home view's modifier: records the foreground and learning moments, replans the local
//    notifications at every foreground and background, after a learning moment and on a time-zone change, and
//    offers the soft ask right after a learning win (never at launch, never over a video, never under a cover);
//  - `NotificationAskSheet`, the soft ask (the system prompt follows only after "Yes");
//  - `NotificationSettingsView`, Profile → Settings → Notifications (toggles, how often, quiet hours, the system
//    state). Thin: the rules are NotifyPolicy, NotificationPlanner and NotificationAskPolicy; the copy is
//    NotificationCopy.
//

import Foundation
import SwiftUI
import UIKit
import UserNotifications

struct RetentionLifecycle: ViewModifier {
    let store: AppStore
    /// A lesson, sheet or overlay covers the feed: no ask now.
    let covered: Bool
    var notifications: RetentionNotifications = .shared
    @Environment(\.scenePhase) private var scenePhase
    @State private var showAsk = false

    func body(content: Content) -> some View {
        content
            .task {
                notifications.recordForeground()
                await NotificationScheduler.reschedule(store: store, notifications: notifications)
            }
            .task {
                for await _ in NotificationCenter.default.notifications(named: .NSSystemTimeZoneDidChange) {
                    await NotificationScheduler.reschedule(store: store, notifications: notifications)
                }
            }
            .onChange(of: scenePhase) { _, phase in
                if phase == .active { notifications.recordForeground() }
                if phase == .active || phase == .background {
                    Task { await NotificationScheduler.reschedule(store: store, notifications: notifications) }
                }
            }
            .onChange(of: store.xp) { _, _ in learningMoment() }
            .onChange(of: store.masteryDays.count) { _, _ in learningMoment() }
            .onChange(of: notifications.prefs) { _, _ in
                Task { await NotificationScheduler.reschedule(store: store, notifications: notifications) }
            }
            .onChange(of: notifications.pendingRoute) { _, route in
                // Wave 4: a tap opens the app on For you; the 1-minute card and the review route come with RL-2.
                if route != nil { notifications.pendingRoute = nil }
            }
            .sheet(isPresented: $showAsk) {
                NotificationAskSheet(onYes: { answer(yes: true) }, onNotNow: { answer(yes: false) })
                    .presentationDetents([.medium])
                    .presentationDragIndicator(.visible)
            }
    }

    private func learningMoment() {
        notifications.recordLearningMoment()
        Task {
            await NotificationScheduler.reschedule(store: store, notifications: notifications)
            guard !covered, !showAsk else { return }
            let undetermined = await NotificationScheduler.authorizationStatus() == .notDetermined
            if notifications.shouldAsk(for: store, authorizationUndetermined: undetermined) { showAsk = true }
        }
    }

    private func answer(yes: Bool) {
        notifications.recordAsk(yes: yes, streak: store.currentStreak)
        showAsk = false
        guard yes else { return }
        Task {
            _ = await NotificationScheduler.requestAuthorization()
            await NotificationScheduler.reschedule(store: store, notifications: notifications)
        }
    }
}

struct NotificationAskSheet: View {
    let onYes: () -> Void
    let onNotNow: () -> Void

    @ScaledMetric(relativeTo: .largeTitle) private var markScale: CGFloat = 1
    private var mark: CGFloat { Theme.chromeScale(markScale) }

    var body: some View {
        ViewThatFits(in: .vertical) {
            content
            ScrollView { content }
        }
        .background(AuraBackground())
    }

    private var content: some View {
        VStack(spacing: 18) {
            ZStack {
                Circle().fill(Theme.primaryGradient).frame(width: 64 * mark, height: 64 * mark)
                Image(systemName: "bell.badge.fill").scaledFont(26, weight: .semibold).foregroundStyle(.white)
            }
            .accessibilityHidden(true)
            Text(NotificationCopy.askTitle)
                .scaledFont(22, weight: .bold)
                .foregroundStyle(Theme.text)
                .multilineTextAlignment(.center)
                .accessibilityAddTraits(.isHeader)
            Text(NotificationCopy.askBody)
                .scaledFont(15)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            Button(NotificationCopy.askYes) {
                Haptics.success()
                onYes()
            }
            .buttonStyle(.okiriPrimary)
            .accessibilityHint("Then iOS asks whether Okiri may send notifications")
            Button(NotificationCopy.askNotNow) {
                Haptics.select()
                onNotNow()
            }
            .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
        }
        .padding(24)
    }
}

struct NotificationSettingsView: View {
    var notifications: RetentionNotifications = .shared
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL
    @Environment(\.scenePhase) private var scenePhase
    @State private var status: UNAuthorizationStatus = .notDetermined

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Space.section) {
                    systemSection
                    typesSection
                    frequencySection
                    quietSection
                }
                .padding(.horizontal, 20)
                .padding(.vertical, Space.lg)
            }
            .background(AuraBackground())
            .navigationTitle("Notifications")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) { Button("Done") { dismiss() } }
            }
        }
        .task { status = await NotificationScheduler.authorizationStatus() }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active { Task { status = await NotificationScheduler.authorizationStatus() } }
        }
    }

    // MARK: Sections

    @ViewBuilder
    private var systemSection: some View {
        if status == .denied {
            card {
                Text(NotificationCopy.deniedLine).scaledFont(16, weight: .semibold).foregroundStyle(Theme.text)
                Button(NotificationCopy.openSettings) {
                    Haptics.select()
                    if let url = URL(string: UIApplication.openNotificationSettingsURLString) { openURL(url) }
                }
                .scaledFont(15, weight: .semibold)
                .foregroundStyle(Theme.primaryText)
                .minimumHitTarget()
            }
        } else if status == .notDetermined {
            card {
                Text("Okiri hasn't asked to send notifications yet.").scaledFont(15).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                Button("Turn on notifications") {
                    Haptics.select()
                    Task {
                        _ = await NotificationScheduler.requestAuthorization()
                        status = await NotificationScheduler.authorizationStatus()
                    }
                }
                .buttonStyle(.okiriPrimary)
            }
        }
    }

    private var typesSection: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            SectionHeader(title: "What Okiri may send")
            card {
                toggle("Streak reminders", "One quick card keeps your streak going.", \.streakReminders)
                toggle("Reviews", "When words are ready for a quick review.", \.reviews)
                toggle("Weekly recap", "What you proved this week, on Sunday evening.", \.weeklyRecap)
            }
        }
    }

    private var frequencySection: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            SectionHeader(title: "How often")
            card {
                Picker("How often", selection: Binding(get: { notifications.prefs.frequency },
                                                       set: { value in notifications.update { $0.frequency = value } })) {
                    ForEach(NotifyFrequency.allCases, id: \.self) { Text($0.label).tag($0) }
                }
                .pickerStyle(.segmented)
                Text("Normal: at most one reminder and one recap a day, five a week. Fewer: one a day, three a week.")
                    .scaledFont(13).foregroundStyle(Theme.textSecondary).fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private var quietSection: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            SectionHeader(title: "Quiet hours")
            card {
                DatePicker("From", selection: minuteBinding(\.quietStartMinute), displayedComponents: .hourAndMinute)
                    .scaledFont(16, weight: .semibold)
                DatePicker("Until", selection: minuteBinding(\.quietEndMinute), displayedComponents: .hourAndMinute)
                    .scaledFont(16, weight: .semibold)
                Text("Nothing arrives in these hours, in your own time zone.")
                    .scaledFont(13).foregroundStyle(Theme.textSecondary)
            }
        }
    }

    // MARK: Pieces

    private func card<Content: View>(@ViewBuilder _ content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) { content() }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .glassSurface(in: RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private func toggle(_ title: String, _ detail: String, _ key: WritableKeyPath<NotificationPrefs, Bool>) -> some View {
        Toggle(isOn: Binding(get: { notifications.prefs[keyPath: key] },
                             set: { value in Haptics.select(); notifications.update { $0[keyPath: key] = value } })) {
            VStack(alignment: .leading, spacing: 2) {
                Text(title).scaledFont(16, weight: .semibold).foregroundStyle(Theme.text)
                Text(detail).scaledFont(13).foregroundStyle(Theme.textSecondary).fixedSize(horizontal: false, vertical: true)
            }
        }
        .tint(Theme.primary)
    }

    /// A minute-of-day setting as a time-of-day picker value (today's date, the local calendar).
    private func minuteBinding(_ key: WritableKeyPath<NotificationPrefs, Int>) -> Binding<Date> {
        Binding(
            get: {
                let m = notifications.prefs[keyPath: key]
                return Calendar.current.date(bySettingHour: m / 60, minute: m % 60, second: 0, of: Date()) ?? Date()
            },
            set: { date in
                let c = Calendar.current.dateComponents([.hour, .minute], from: date)
                notifications.update { $0[keyPath: key] = (c.hour ?? 0) * 60 + (c.minute ?? 0) }
            }
        )
    }
}
