//
//  AppHomeView.swift
//  Okiri
//
//  Owns the workspace toolbar and Home presentations after AppEntry.

import Combine
import Foundation
import SwiftUI

private enum Layout {
    /// Room below the top buttons for a banner.
    static let bannerTop: CGFloat = 64
    static let bannerIcon: CGFloat = 36
    /// The kit's toolbar: side inset, top inset, the scrim behind it, and the disclosure badge on the avatar.
    static let toolbarInset: CGFloat = 10
    static let toolbarTop: CGFloat = 6
    static let toolbarScrim: CGFloat = 96
    static let disclosure: CGFloat = 14
    static let feedTitle: CGFloat = 19
    static let feedContext: CGFloat = 11
    /// A menu card: its distance below the status bar and from the sides (account, feed).
    static let menuTop: CGFloat = 55
    static let accountMenuInset: CGFloat = 11
    static let feedMenuInset: CGFloat = 14
    static let menuShade: Double = 0.28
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
    @Environment(AuthManager.self) private var auth

    var body: some View {
        let scope = FeedSelectionScope(accountID: auth.user?.id, target: store.activeLanguageCode)
        AppHomeScreen(scope: scope)
            .id(store.learnerActivation)
            .id(scope)
    }
}

private struct AppHomeScreen: View {
    @Environment(AppStore.self) private var store
    @Environment(AuthManager.self) private var auth
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var showLearn = false
    @State private var presentation: HomeDestination?
    @State private var queuedStart: LearnStart?
    @State private var menu: HomeMenu?
    @State private var searchOpen = false
    @State private var selection: FeedSelection
    @State private var feedActivation = FeedHomeActivation()
    @State private var classroom: FeedClassMembership?
    @State private var classGrant: WorkspaceGrant?
    @State private var classes: FeedClassDirectoryState = .disabled
    @State private var directoryRefresh = 0
    @State private var showStaffVerification = false
    @State private var classRefresh = 0
    @State private var applyTask: Task<Void, Never>?
    @State private var pickerNotice: String?
    @AccessibilityFocusState private var toolbarFocus: HomeMenu?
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

    let scope: FeedSelectionScope

    init(scope: FeedSelectionScope) {
        self.scope = scope
        _selection = State(initialValue: scope.loadSelection())
    }

    /// One of the home's own covers is over the feed.
    private var isCovered: Bool {
        showLearn || presentation != nil || activeLesson != nil || showAddLanguage || menu != nil
            || searchOpen || showStaffVerification || store.needsAccount
    }

    /// Any presentation on screen, reported to the store so the onboarding
    /// preferences ask waits for it to close (UX-06).
    private var isPresenting: Bool { isCovered || feedOverlay }

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .top) {
                workspace
                    .accessibilityHidden(menu != nil)
                toolbar
                    .accessibilityHidden(menu != nil)
                if let menu {
                    menuOverlay(menu, maxHeight: geometry.size.height)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
            .overlay(alignment: .top) { bannerView }
            .task(id: directoryRefresh) { await loadDirectory() }
            .task(id: ClassRefresh(membership: classroom, revision: classRefresh, foreground: scenePhase == .active)) {
                await validateClassroom()
            }
            .onDisappear { applyTask?.cancel() }
            .sheet(isPresented: $showStaffVerification) {
                NativeClassroomStaffVerification(accountID: scope.accountID) {
                    showStaffVerification = false
                    open(.feed)
                }
            }
            .sheet(isPresented: $showAddLanguage, onDismiss: addLanguageClosed) {
                AddLanguageView(onChoose: { code in
                    chosenLanguage = code
                    showAddLanguage = false
                }, onClose: { showAddLanguage = false })
                .environment(store)
            }
            .modifier(AppHomePresentations(store: store, showLearn: $showLearn,
                                           activeLesson: $activeLesson, onDismiss: coverClosed))
            .fullScreenCover(item: $presentation, onDismiss: destinationClosed) { route in
                destination(route)
                    .environment(store)
            }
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
                    directoryRefresh += 1
                    classRefresh += 1
                } else if classroom != nil {
                    classGrant = nil
                    presentation = nil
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
            selection: selection,
            scope: scope,
            activation: feedActivation,
            openPicker: { open(.feed) },
            resetFormats: { applySelection(FeedSelection(stream: selection.stream), nil) },
            showForYou: { showForYou() },
            start: { start($0) },
            overlayChanged: { feedOverlay = $0 }
        )
    }

    private var identity: NativeAccountIdentity {
        NativeAccountIdentity(name: auth.user?.name, avatarURL: auth.user?.avatarURL, isGuest: store.isGuest)
    }

    private var currentClassGrant: WorkspaceGrant? {
        guard let classGrant, classGrant.expiresAt > Date() else { return nil }
        return classGrant
    }

    @ViewBuilder private var workspace: some View {
        if let classroom {
            if let grant = currentClassGrant {
                NativeClassroomFeed(membership: classroom, grant: grant) { present(.classProgress) }
                    .id(ClassroomSocialOrigin(grant: grant))
                    .safeAreaInset(edge: .bottom, spacing: 0) {
                        LiveClassInvitation(membership: classroom, grant: grant).id(classroom)
                    }
            } else {
                ContentUnavailableView {
                    Label("Classroom access unavailable", systemImage: "lock")
                } description: {
                    Text("Check your current enrollment and try again.")
                } actions: {
                    Button("Retry") { classRefresh += 1 }
                    Button("Return to Personal") { self.classroom = nil }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Theme.feedPaper.ignoresSafeArea())
                .foregroundStyle(Theme.feedInk)
            }
        } else {
            FeedView(home: homeActions)
                .id(selection)
        }
    }

    // MARK: Toolbar (native kit: avatar with a disclosure, the centred feed selector, one Search)

    private var toolbar: some View {
        ZStack {
            HStack(spacing: 0) {
                accountButton
                Spacer(minLength: Space.sm)
                searchSlot
            }
            feedButton
        }
        .padding(.horizontal, Layout.toolbarInset)
        .padding(.top, Layout.toolbarTop)
        .frame(maxWidth: .infinity)
        .background(alignment: .top) {
            Theme.kitToolbarScrim
                .ignoresSafeArea(edges: .top)
                .frame(height: Layout.toolbarScrim)
                .allowsHitTesting(false)
                .accessibilityHidden(true)
        }
    }

    private var accountButton: some View {
        Button {
            open(.account)
        } label: {
            NativeAccountAvatar(identity: identity, size: KitMetrics.toolbarAvatar)
                .overlay(Circle().strokeBorder(Color.white, lineWidth: 1.5))
                .overlay(alignment: .bottomTrailing) {
                    disclosureBadge.offset(x: 4, y: 2)
                }
                .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Account menu")
        .accessibilityIdentifier("home-account")
        .accessibilityFocused($toolbarFocus, equals: .account)
    }

    private var disclosureBadge: some View {
        Image(systemName: "chevron.down")
            .font(.system(size: 7, weight: .heavy))
            .foregroundStyle(Theme.kitForest)
            .frame(width: Layout.disclosure, height: Layout.disclosure)
            .background(Theme.kitCream, in: Circle())
            .overlay(Circle().strokeBorder(Theme.kitMoss, lineWidth: 1))
            .accessibilityHidden(true)
    }

    @ViewBuilder
    private var searchSlot: some View {
        if classroom == nil, RemoteConfigStore.shared.isOn(.smartSearch) {
            SmartSearchTopButton(isOpen: $searchOpen, plain: true)
        } else {
            Color.clear.frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                .accessibilityHidden(true)
        }
    }

    private var feedButton: some View {
        Button {
            open(.feed)
        } label: {
            VStack(spacing: 1) {
                if let context = feedContext {
                    Text(context)
                        .kitSans(Layout.feedContext, weight: .medium)
                        .lineLimit(1)
                }
                HStack(spacing: 6) {
                    Text(feedTitle)
                        .kitSans(Layout.feedTitle, weight: .semibold, tight: true)
                        .lineLimit(1)
                    Image(systemName: "chevron.down")
                        .font(.system(size: 11, weight: .bold))
                        .accessibilityHidden(true)
                }
            }
            .foregroundStyle(.white)
            .shadow(color: Color(hex: "162B22").opacity(0.45), radius: 5, y: 1)
            .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
            .frame(maxWidth: 220)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("home-feed-picker")
        .accessibilityLabel("Feed picker")
        .accessibilityValue("\(classroom?.title ?? selection.stream.title), \(formatLabel)")
        .accessibilityFocused($toolbarFocus, equals: .feed)
    }

    /// The selector's large line: the chosen format (or "Mixed" for a blend), else the stream; a class shows its feed.
    private var feedTitle: String {
        if classroom != nil { return "Class feed" }
        if selection.formats.count == 1, let format = selection.formats.first { return format.title }
        if selection.formats.count > 1 { return "Mixed" }
        return selection.stream.title
    }

    /// The selector's small line above: the class name, or "Following" when a format is the large line.
    private var feedContext: String? {
        if let classroom { return classroom.title }
        if !selection.formats.isEmpty, selection.stream == .following { return selection.stream.title }
        return nil
    }

    private var formatLabel: String {
        if classroom != nil { return "Class discussion" }
        if selection.formats.isEmpty { return "All formats" }
        return selection.formats.count == 1 ? selection.formats.first?.title ?? "All formats" : "Mixed formats"
    }

    // MARK: Menus

    private func menuOverlay(_ menu: HomeMenu, maxHeight: CGFloat) -> some View {
        let alignment: Alignment = menu == .account ? .topLeading : .top
        let inset = menu == .account ? Layout.accountMenuInset : Layout.feedMenuInset
        return ZStack(alignment: alignment) {
            Color(hex: "111714").opacity(Layout.menuShade)
                .ignoresSafeArea()
                .contentShape(Rectangle())
                .onTapGesture { closeMenu() }
                .accessibilityHidden(true)
            menuCard(menu)
                .frame(maxWidth: .infinity, maxHeight: max(110, maxHeight - Layout.menuTop - Space.md), alignment: alignment)
                .padding(.top, Layout.menuTop)
                .padding(.horizontal, inset)
                .accessibilityAction(.escape) { closeMenu() }
                .onKeyPress(.escape) {
                    closeMenu()
                    return .handled
                }
        }
        .transition(.opacity)
    }

    @ViewBuilder
    private func menuCard(_ menu: HomeMenu) -> some View {
        switch menu {
        case .account:
            NativeAccountMenu(identity: identity, context: classroom?.title ?? "Personal",
                              target: classroom?.targetName ?? store.currentTargetLanguage.displayName,
                              actions: accountActions,
                              languages: classroom == nil ? store.languageSwitcherMenu.rows : [],
                              onLanguage: { code in
                                  closeMenu()
                                  _ = store.switchTargetLanguage(to: code)
                              },
                              onClose: closeMenu)
        case .feed:
            VStack(spacing: Space.sm) {
                NativeFeedPicker(selection: selection, activeClass: classroom, classes: classes,
                                 formats: FeedFormat.allCases,
                                 onApply: applySelection, onRetry: { directoryRefresh += 1 },
                                 onClose: closeMenu)
                if let pickerNotice {
                    Text(pickerNotice)
                        .kitSans(13, weight: .medium)
                        .multilineTextAlignment(.center)
                        .padding(Space.sm)
                        .frame(maxWidth: 345)
                        .foregroundStyle(Theme.kitInk)
                        .background(Theme.kitMenuPaper, in: RoundedRectangle(cornerRadius: 12))
                }
            }
        }
    }

    private var accountActions: [NativeAccountAction] {
        if let classroom {
            var actions: [NativeAccountAction] = []
            if !classroom.isStaff {
                actions.append(.init(title: "My class progress", symbol: "chart.bar", action: { present(.classProgress) }))
            }
            actions.append(.init(title: "Return to Personal", symbol: "person", action: {
                applySelection(selection, nil)
            }))
            return actions
        }
        // Native kit: Today's "next practice" and due reviews live here and in My learning, not pinned in the feed.
        let due = store.personalLearningSummary()?.reviewsDue ?? 0
        let dueDetail: String? = due > 0 ? "\(due) due" : nil
        var actions: [NativeAccountAction] = [
            .init(title: "My learning", symbol: "chart.bar", detail: dueDetail, action: { present(.learning) }),
            .init(title: "Next practice", symbol: "arrow.right.circle", detail: due > 0 ? "Review" : nil, action: {
                closeMenu()
                start(due > 0 ? .review : .continueLesson)
            }),
            .init(title: "Learn", symbol: "book", action: { closeMenu(); showLearn = true }),
            .init(title: "Library", symbol: "books.vertical", action: { present(.library) })
        ]
        if RemoteConfigStore.shared.isOn(.kiriChat) {
            actions.append(.init(title: "Talk", symbol: "phone", action: { present(.talk) }))
        }
        if RemoteConfigStore.shared.isOn(.speech) {
            actions.append(.init(title: "Speak", symbol: "mic", action: { present(.speak) }))
        }
        if !store.addableTargetLanguages.isEmpty {
            actions.append(.init(title: "Learn a new language", symbol: "plus", action: {
                closeMenu()
                showAddLanguage = true
            }))
        }
        if FeedClassroomClient.enabled, UUID(uuidString: scope.accountID ?? "") != nil {
            actions.append(.init(title: "Teach live", symbol: "dot.radiowaves.left.and.right",
                                 action: { present(.liveStaff) }))
        }
        if FeedClassroomClient.enabled, scope.accountID != nil {
            actions.append(.init(title: "Verify staff access", symbol: "lock.shield", action: {
                closeMenu()
                showStaffVerification = true
            }))
        }
        actions.append(.init(title: "Settings", symbol: "gearshape", action: { present(.settings) }))
        return actions
    }

    private func open(_ value: HomeMenu) {
        Haptics.tap()
        withAnimation(Theme.motion(.easeOut(duration: 0.14), reduceMotion: reduceMotion)) { menu = value }
        if value == .feed { directoryRefresh += 1 }
    }

    private func closeMenu() {
        applyTask?.cancel()
        applyTask = nil
        pickerNotice = nil
        toolbarFocus = menu
        withAnimation(Theme.motion(.easeOut(duration: 0.14), reduceMotion: reduceMotion)) { menu = nil }
    }

    /// An empty Following leads back to For you, keeping the chosen formats.
    private func showForYou() {
        var next = selection
        next.selectStream(.forYou)
        applySelection(next, nil)
    }

    private func present(_ route: HomeDestination) {
        closeMenu()
        presentation = route
    }

    @ViewBuilder private func destination(_ route: HomeDestination) -> some View {
        switch route {
        case .learning:
            MyLearningView { action in
                queuedStart = action
                presentation = nil
            }
        case .library:
            DeckView(onClose: { presentation = nil })
        case .talk:
            ConverseView(onClose: { presentation = nil })
        case .speak:
            SpeakView(onClose: { presentation = nil })
        case .settings:
            ProfileView()
        case .classProgress:
            if let classroom, !classroom.isStaff, let grant = currentClassGrant {
                NativeClassProgressView(membership: classroom, grant: grant)
            }
        case .liveStaff:
            if let accountID = UUID(uuidString: scope.accountID ?? "") {
                LiveClassStaffEntry(accountID: accountID)
            }
        }
    }

    private func destinationClosed() {
        coverClosed()
        guard let action = queuedStart else { return }
        queuedStart = nil
        start(action)
    }

    private func loadDirectory() async {
        if FeedClassroomClient.enabled, scope.accountID != nil { classes = .loading }
        let directory = await FeedClassroomClient().directory(accountID: scope.accountID)
        guard !Task.isCancelled, scope.accountID == auth.user?.id else { return }
        classes = directory
    }

    private func applySelection(_ draft: FeedSelection, _ membership: FeedClassMembership?) {
        applyTask?.cancel()
        guard let membership else {
            if classroom != nil || selection != draft { feedActivation.epoch = UUID() }
            classroom = nil
            classGrant = nil
            selection = draft
            scope.saveSelection(draft)
            closeMenu()
            return
        }
        pickerNotice = "Checking classroom access…"
        applyTask = Task {
            let grant = await FeedClassroomClient().verify(membership)
            guard !Task.isCancelled, scope.accountID == auth.user?.id, menu == .feed else { return }
            guard let grant, grant.expiresAt > Date() else {
                pickerNotice = "Classroom access could not be confirmed. Try again or choose Personal."
                return
            }
            if classroom != membership { feedActivation.epoch = UUID() }
            classroom = membership
            classGrant = grant
            closeMenu()
        }
    }

    private func validateClassroom() async {
        guard let classroom, scenePhase == .active else { return }
        var grant = currentClassGrant
        while !Task.isCancelled, self.classroom == classroom, scope.accountID == auth.user?.id {
            if let grant {
                let interval = min(30, max(0, grant.expiresAt.timeIntervalSinceNow))
                try? await Task.sleep(for: .seconds(interval))
                guard !Task.isCancelled else { return }
                if grant.expiresAt <= Date() {
                    classGrant = nil
                    presentation = nil
                }
            }
            grant = await FeedClassroomClient().verify(classroom)
            guard !Task.isCancelled, self.classroom == classroom, scope.accountID == auth.user?.id else { return }
            classGrant = grant
            if grant == nil {
                presentation = nil
                return
            }
        }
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

private enum HomeMenu: Hashable {
    case account, feed
}

private enum HomeDestination: String, Identifiable {
    case learning, library, talk, speak, settings, classProgress, liveStaff

    var id: String { rawValue }
}

private struct ClassRefresh: Equatable {
    var membership: FeedClassMembership?
    var revision: Int
    var foreground: Bool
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
    @Binding var activeLesson: AssembledLesson?
    let onDismiss: () -> Void

    func body(content: Content) -> some View {
        content
            .fullScreenCover(isPresented: $showLearn, onDismiss: onDismiss) {
                LearnView(onClose: { showLearn = false })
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
