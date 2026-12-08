//
//  AppHomeView.swift
//  Okiri
//
//  The feed-first home (redesign pass 2): For you is the whole screen, with no
//  tab bar. Its first card is the daily Today card; two small glass buttons stay
//  at the top — the level ring (left) opens Learn, the avatar (right) opens
//  Profile — and the bottom stays free for subtitles.
//
//  This view owns what the old Home owned at the root: the Today card's lesson,
//  mixed session and review (each through `AppStore.lessonOutcome`, the one
//  pipeline), the plan-of-record refreshes, the "Home is presenting" report the
//  onboarding preferences ask waits on (UX-06), and the level-up moment. The
//  onboarding flow shows it once onboarding is done.
//

import Combine
import Foundation
import SwiftUI

private enum Layout {
    /// Room below the top buttons for a banner.
    static let bannerTop: CGFloat = 64
    static let bannerIcon: CGFloat = 36
}

/// A short banner over the feed: a start with nothing to practise (C23) or the
/// level-up moment.
private struct HomeBanner: Equatable {
    let text: String
    let icon: String
    let tint: Color
}

struct AppHomeView: View {
    @Environment(AppStore.self) private var store
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var showLearn = false
    @State private var showProfile = false
    /// A lesson started from the Today card — always assembled by the pipeline.
    @State private var activeLesson: AssembledLesson? = nil
    /// The feed has one of its own sheets or covers up.
    @State private var feedOverlay = false
    /// Bumped when a cover closes, so the Today card re-reads the store.
    @State private var refreshToken = 0
    @State private var banner: HomeBanner? = nil
    @State private var bannerTask: Task<Void, Never>? = nil
    /// Task #36: "Learn a new language" is up, and the language chosen in it (switched to
    /// once the sheet is down).
    @State private var showAddLanguage = false
    @State private var chosenLanguage: String? = nil

    init() {}

    /// One of the home's own covers is over the feed.
    private var isCovered: Bool { showLearn || showProfile || activeLesson != nil || showAddLanguage }

    /// Any presentation on screen, reported to the store so the onboarding
    /// preferences ask waits for it to close (UX-06).
    private var isPresenting: Bool { isCovered || feedOverlay }

    var body: some View {
        FeedView(home: homeActions)
            .id(store.activeLanguageCode)   // task #36: a language switch builds the feed afresh
            .overlay(alignment: .top) { bannerView }
            .sheet(isPresented: $showAddLanguage, onDismiss: addLanguageClosed) {
                AddLanguageView(onChoose: { code in
                    chosenLanguage = code
                    showAddLanguage = false
                }, onClose: { showAddLanguage = false })
                .environment(store)
            }
            .modifier(AppHomePresentations(store: store, showLearn: $showLearn, showProfile: $showProfile,
                                           activeLesson: $activeLesson, onDismiss: coverClosed))
            .modifier(PlanRefresh(store: store))
            .modifier(EntitlementRefresh(store: store))   // MZ-7: the plan from the `entitlements` function
            .modifier(RetentionLifecycle(store: store, covered: isPresenting))   // RL-1: local notifications and the soft ask
            .onChange(of: isPresenting, initial: true) { _, presenting in
                store.setHomePresenting(presenting)
            }
            .onDisappear { store.setHomePresenting(false) }
            .onChange(of: scenePhase) { _, phase in
                // A new day may have started while away.
                if phase == .active {
                    _ = store.todaysPlan(now: Date())
                    refreshToken += 1
                }
            }
            // The level-up moment, once nothing covers the feed (after the lesson
            // that earned it has closed).
            .task(id: LevelUpTrigger(event: store.pendingLevelUp, covered: isCovered)) {
                await celebrateLevelUp()
            }
    }

    private var homeActions: FeedHomeActions {
        FeedHomeActions(
            refreshToken: refreshToken,
            isCovered: isCovered,
            openLearn: { showLearn = true },
            openProfile: { showProfile = true },
            addLanguage: { showAddLanguage = true },
            start: { start($0) },
            overlayChanged: { feedOverlay = $0 }
        )
    }

    // MARK: Starts

    /// Present what the pipeline decided: a lesson, or its own headline (C23).
    private func start(_ action: LearnStart) {
        switch store.lessonOutcome(for: action) {
        case .lesson(let lesson):
            activeLesson = lesson
        case .empty(let headline):
            showBanner(HomeBanner(text: headline, icon: "checkmark.circle", tint: Theme.success))
        }
    }

    private func coverClosed() {
        refreshToken += 1
    }

    /// Task #36: the add-a-language sheet is down; switch to the chosen language. A learner
    /// with an account who has not placed in it then gets the placement choice (`AppEntry`).
    private func addLanguageClosed() {
        defer { chosenLanguage = nil }
        guard let code = chosenLanguage else { return }
        if store.switchTargetLanguage(to: code) { Haptics.success() }
        refreshToken += 1
    }

    // MARK: Level-up

    private func celebrateLevelUp() async {
        guard let event = store.pendingLevelUp, !isCovered else { return }
        Haptics.success()
        showBanner(HomeBanner(text: "Level up! You've reached \(event.to.rawValue).",
                              icon: "arrow.up.circle.fill", tint: Theme.primary))
        store.acknowledgeLevelUp()
        refreshToken += 1
    }

    // MARK: Banner

    private func showBanner(_ next: HomeBanner) {
        bannerTask?.cancel()
        withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.8), reduceMotion: reduceMotion)) {
            banner = next
        }
        bannerTask = Task {
            try? await Task.sleep(for: .seconds(Tuning.homeToastSeconds))
            guard !Task.isCancelled else { return }
            withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { banner = nil }
        }
    }

    @ViewBuilder private var bannerView: some View {
        if let banner {
            HStack(spacing: Space.sm) {
                Image(systemName: banner.icon)
                    .scaledFont(17, weight: .semibold)
                    .foregroundStyle(banner.tint)
                    .frame(width: Layout.bannerIcon, height: Layout.bannerIcon)
                    .accessibilityHidden(true)
                Text(banner.text)
                    .scaledFont(15, weight: .semibold)
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.horizontal, Space.lg)
            .padding(.vertical, Space.sm)
            .glassSurface(in: Capsule())
            .padding(.horizontal, Space.xxl)
            .padding(.top, Layout.bannerTop)
            .transition(reduceMotion ? AnyTransition.opacity
                                     : AnyTransition.move(edge: .top).combined(with: .opacity))
            .accessibilityElement(children: .combine)
            .accessibilityAddTraits(.updatesFrequently)
        }
    }
}

/// What the level-up task waits on: a pending event, and whether a cover is up.
private struct LevelUpTrigger: Equatable {
    let event: LevelUpEvent?
    let covered: Bool
}

// MARK: - Presentations

/// Learn (full screen), Profile (a sheet) and a Today-card lesson (full screen),
/// kept out of the body so the compiler checks them on their own.
private struct AppHomePresentations: ViewModifier {
    let store: AppStore
    @Binding var showLearn: Bool
    @Binding var showProfile: Bool
    @Binding var activeLesson: AssembledLesson?
    let onDismiss: () -> Void

    func body(content: Content) -> some View {
        content
            .fullScreenCover(isPresented: $showLearn, onDismiss: onDismiss) {
                LearnView(onClose: { showLearn = false })
                    .environment(store)
            }
            .sheet(isPresented: $showProfile, onDismiss: onDismiss) {
                ProfileView()
                    .environment(store)
            }
            .fullScreenCover(item: $activeLesson, onDismiss: onDismiss) { lesson in
                LessonView(gaps: lesson.gaps, assembled: lesson, isCapstone: lesson.isCapstone)
                    .environment(store)
            }
    }
}

// MARK: - Plan of record

/// The plan of record's refreshes, as the old Home ran them (D14): on appear, on
/// a calendar day change, after placement/reset/sign-in cleared it, and on a
/// preferences, unlock or governor change (firstrun-11-3). Pass 2 plans are
/// goal-free, but the store still keeps one per day.
private struct PlanRefresh: ViewModifier {
    let store: AppStore

    func body(content: Content) -> some View {
        content
            .onAppear { _ = store.todaysPlan() }
            .onReceive(NotificationCenter.default.publisher(for: .NSCalendarDayChanged)) { _ in
                _ = store.todaysPlan()
            }
            .onChange(of: store.dailyPlanDayKey) { _, key in
                if key == nil { _ = store.todaysPlan() }
            }
            .onChange(of: store.preferences) { _, _ in _ = store.recomputePlan() }
            .onChange(of: store.unlockedModalities) { _, _ in _ = store.recomputePlan() }
            .onChange(of: store.isGovernorActive) { _, _ in _ = store.recomputePlan() }
    }
}
