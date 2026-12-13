//
//  ProfileView.swift
//  Okiri
//
//  Profile (docs/redesign-spec.md, pass 2): opened as a sheet from the avatar at
//  the top right of the feed. An avatar ring, the learner's name and "Learning
//  French · level", three glass stat tiles (streak, words, time), the level ring
//  card (full lessons passed, `LevelProgress`), the clips saved from the feed,
//  and settings rows (Library, Feed preferences, practice preferences, level
//  check). Below them the practice streak, retention, error patterns, account
//  and backup, the debug tools and the version footer, as before.
//
//  Pass 2 removed the unlocks row (every module is open) and the weekly goal
//  (no daily goals).
//
//  What every tile, ring and row says is decided view-free
//  (`AppStore.profileSummary`, `AppStore.levelRingBadge`, `SavedClipDestination`);
//  this file only draws it.
//

import Foundation
import SwiftUI

private enum Layout {
    static let gutter: CGFloat = 20
    static let sectionSpacing: CGFloat = 22
    static let titleSize: CGFloat = 32
    static let titleTracking: CGFloat = -0.6
    static let avatar: CGFloat = 92
    static let avatarRingGap: CGFloat = 10
    static let avatarRingWidth: CGFloat = 3
    static let cardRadius: CGFloat = 26
    static let tileRadius: CGFloat = 22
    static let levelRing: CGFloat = 84
    static let levelRingLine: CGFloat = 8
    static let clipRadius: CGFloat = 16
    static let clipHeight: CGFloat = 168
    static let rowIcon: CGFloat = 38
}

/// A saved clip on its way to the Watch player.
private struct SavedWatchRequest: Identifiable {
    let id = UUID()
    let video: YTVideo
    let startAt: Double?
}

private extension View {
    /// The Profile's glass card: padded, full width, rounded glass.
    func profileCard(padding: CGFloat = 18) -> some View {
        self
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
    }
}

struct ProfileView: View {
    /// True when Profile is embedded with nothing to dismiss (no Done button).
    /// Pass 2 presents it as a sheet from the avatar, so the default is false.
    var isTab: Bool = false

    @Environment(AppStore.self) private var store
    @Environment(AuthManager.self) private var auth
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL
    @State private var showAssessment = false
    @State private var showPreferences = false
    @State private var showSignOutConfirm = false
    @State private var showSignIn = false
    @State private var showForceSignOutConfirm = false
    @State private var showResetConfirm = false
    @State private var showFeedSettings = false
    /// AS-2/AS-3: Privacy and legal; AS-1b: delete account (or a guest's data).
    @State private var showFeedback = false
    @State private var showPrivacyLegal = false
    @State private var showDeleteAccount = false
    /// RL-1: Settings → Notifications.
    @State private var showNotifications = false
    /// Built on first use: the feed settings sheet and saved-card removal go
    /// through the feed's own model, which persists them.
    @State private var feedModel: FeedModel? = nil
    @State private var watchRequest: SavedWatchRequest? = nil
    @State private var showAllSaved = false
    /// The Library (words, phrases, saved clips) is open.
    @State private var showLibrary = false
    @Environment(CloudSync.self) private var cloud: CloudSync?
    /// Icon medallions grow with the learner's text size so the glyphs inside
    /// them stay proportionate instead of overflowing.
    @ScaledMetric(relativeTo: .body) private var tileScale: CGFloat = 1
    /// Clamped multiplier: past `Theme.maxChromeScale` a tile would take the whole
    /// row it shares with text, so the containers stop growing there.
    private var tile: CGFloat { Theme.chromeScale(tileScale) }

    var body: some View {
        let summary = store.profileSummary
        return NavigationStack {
            ScrollView {
                VStack(spacing: Layout.sectionSpacing) {
                    topBar
                    profileHeader(summary)
                    statTiles(summary.stats)
                    levelCard(store.levelRingBadge)
                    savedClipsSection
                    settingsSection
                    PracticeStreakCard()
                    RetentionCard()
                    errorPatternsSection
                    accountSection
                    resetButton
                    versionFooter
                }
                .padding(.horizontal, Layout.gutter)
                .padding(.top, Space.sm)
                .padding(.bottom, 40)
            }
            .scrollIndicators(.hidden)
            .background(AuraBackground())
            .toolbar(.hidden, for: .navigationBar)
            .fullScreenCover(isPresented: $showAssessment) {
                AssessmentView(isFirstRun: false).environment(store)
            }
            .sheet(isPresented: $showPreferences) {
                PreferencesView(isOnboarding: false).environment(store)
            }
            .sheet(isPresented: $showSignIn) {
                // Pass 2: a guest signs in from Profile (AccountPromptSheet's own contract).
                AccountPromptSheet(ask: .signIn)
                    .environment(auth)
                    .presentationDragIndicator(.visible)
            }
            .sheet(isPresented: $showFeedSettings) {
                if let feedModel {
                    FeedSettingsSheet(model: feedModel).environment(store)
                }
            }
            .fullScreenCover(item: $watchRequest) { request in
                WatchPlayerView(video: request.video, startAt: request.startAt).environment(store)
            }
            .fullScreenCover(isPresented: $showLibrary) {
                DeckView(onClose: { showLibrary = false }).environment(store)
            }
            .sheet(isPresented: $showFeedback) { SupportDraftView() }
            .sheet(isPresented: $showPrivacyLegal) { PrivacyLegalView() }
            .sheet(isPresented: $showNotifications) { NotificationSettingsView() }
            .sheet(isPresented: $showDeleteAccount) {
                DeleteAccountSheet(isGuest: store.isGuest, usesSignInWithApple: auth.signedInWithApple)
                    .environment(store).environment(auth)
            }
        }
    }

    // MARK: Top bar + header

    private var topBar: some View {
        HStack(alignment: .center) {
            Text("Profile")
                .tracking(Layout.titleTracking)
                .scaledFont(Layout.titleSize, weight: .bold)
                .foregroundStyle(Theme.text)
                .accessibilityAddTraits(.isHeader)
            Spacer(minLength: 0)
            if !isTab {
                GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Done") { dismiss() }
                    .accessibilityHint("Closes your profile")
            }
        }
    }

    private func profileHeader(_ summary: ProfileSummary) -> some View {
        VStack(spacing: Space.md) {
            avatarRing
            VStack(spacing: 4) {
                Text(displayName)
                    .tracking(-0.4)
                    .scaledFont(26, weight: .bold)
                    .foregroundStyle(Theme.text)
                    .multilineTextAlignment(.center)
                Text(store.levelRingBadge.learningLine(language: store.currentTargetLanguage.displayName))
                    .scaledFont(15, weight: .medium)
                    .foregroundStyle(Theme.primaryText)
                    .multilineTextAlignment(.center)
                if let email = auth.user?.email, !email.isEmpty {
                    Text(email).scaledFont(13).foregroundStyle(Theme.textSecondary)
                }
            }
            .accessibilityElement(children: .combine)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, Space.sm)
    }

    private var avatarRing: some View {
        let ringSize = Layout.avatar + Layout.avatarRingGap
        return ZStack {
            Circle()
                .stroke(AngularGradient(gradient: Gradient(colors: [Theme.primary, Theme.accent,
                                                                    Theme.secondary, Theme.primary]),
                                        center: .center),
                        lineWidth: Layout.avatarRingWidth)
                .frame(width: ringSize, height: ringSize)
            avatar
                .frame(width: Layout.avatar, height: Layout.avatar)
                .clipShape(Circle())
        }
        .accessibilityHidden(true)
    }

    private var displayName: String {
        if let name = auth.user?.name, !name.isEmpty { return name }
        if let email = auth.user?.email, let handle = email.split(separator: "@").first {
            return String(handle)
        }
        return "Apprenant"
    }

    @ViewBuilder private var avatar: some View {
        if let urlString = auth.user?.avatarURL, let url = URL(string: urlString) {
            AsyncImage(url: url) { image in
                image.resizable().aspectRatio(contentMode: .fill)
            } placeholder: {
                Circle().fill(Theme.primaryLight)
            }
        } else {
            Image(systemName: "person.fill")
                .font(.system(size: 40, weight: .semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Theme.primaryGradient)
        }
    }

    // MARK: Stat tiles

    private func statTiles(_ stats: ProfileStats) -> some View {
        HStack(spacing: Space.md) {
            statTile(icon: stats.streak > 0 ? "flame.fill" : "flame", tint: Theme.primaryText,
                     value: "\(stats.streak)", label: "day streak",
                     spoken: "\(stats.streak) day streak")
            statTile(icon: "text.book.closed.fill", tint: Theme.secondary,
                     value: "\(stats.words)", label: "words",
                     spoken: HomeCopy.wordCount(stats.words))
            statTile(icon: "clock.fill", tint: Theme.accent,
                     value: HomeCopy.profileTime(minutes: stats.minutes), label: "practised",
                     spoken: "\(HomeCopy.profileTimeSpoken(minutes: stats.minutes)) practised")
        }
    }

    private func statTile(icon: String, tint: Color, value: String, label: String, spoken: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Image(systemName: icon).scaledFont(15, weight: .semibold).foregroundStyle(tint)
            Text(value).scaledFont(22, weight: .heavy).foregroundStyle(Theme.text)
                .lineLimit(1).minimumScaleFactor(0.6)
            Text(label).scaledFont(12, weight: .medium).foregroundStyle(Theme.textSecondary)
                .lineLimit(1).minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(spoken)
    }

    // MARK: Level ring

    /// The displayed level (pass 2: full lessons passed, `LevelProgress` — the same
    /// ring the feed's top button, Today and Learn show), with the placement result
    /// as the secondary line (D12). A retake ("Retake the level check") blends new
    /// evidence in and never lowers what was earned (D8).
    private func levelCard(_ ring: LevelRingBadge) -> some View {
        let placed = store.hasCompletedAssessment && !ring.isFindingLevel
        let placedAt = store.assessedLevel.rawValue
        return Button {
            Haptics.select(); showAssessment = true
        } label: {
            HStack(spacing: Space.lg) {
                ProgressRing(fraction: ring.fraction, lineWidth: Layout.levelRingLine, color: Theme.primary) {
                    Text(ring.badge).scaledFont(22, weight: .heavy).foregroundStyle(Theme.text)
                }
                .frame(width: Layout.levelRing * tile, height: Layout.levelRing * tile)
                .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 4) {
                    Text(ring.isFindingLevel ? ring.line : "Your level: \(ring.badge)")
                        .scaledFont(18, weight: .bold).foregroundStyle(Theme.text)
                    if !ring.isFindingLevel {
                        Text(ring.line)
                            .scaledFont(14, weight: .medium).foregroundStyle(Theme.primaryText)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    Text(placed
                         ? "Placed at \(placedAt) · \(ring.goalLine). Retake the level check any time — it can only raise your level"
                         : "\(ring.goalLine). Take the placement check to set your starting point")
                        .scaledFont(13).foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 0)
                Image(systemName: "arrow.clockwise").scaledFont(15, weight: .semibold).foregroundStyle(Theme.primaryText)
                    .accessibilityHidden(true)
            }
            .profileCard()
            .contentShape(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityLabel(placed ? "\(ring.spoken), placed at \(placedAt)" : ring.spoken)
        .accessibilityValue(ring.goalLine)
        .accessibilityHint(placed ? "Retake the level check. It can only raise your level." : "Take the placement check.")
    }

    // MARK: Saved clips

    private var savedClipsSection: some View {
        let saved = store.savedFeedItems
        let shown = showAllSaved ? saved : Array(saved.prefix(Tuning.profileSavedClipsPreview))
        return VStack(alignment: .leading, spacing: Space.md) {
            SectionHeader(title: "Saved clips", trailing: saved.isEmpty ? nil : "\(saved.count)")
            if saved.isEmpty {
                HStack(spacing: Space.md) {
                    Image(systemName: "bookmark")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(Theme.primaryText)
                        .frame(width: Layout.rowIcon, height: Layout.rowIcon)
                        .glassSurface(in: Circle())
                        .accessibilityHidden(true)
                    Text(HomeCopy.profileNoSavedClips)
                        .scaledFont(15).foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                    Spacer(minLength: 0)
                }
                .profileCard(padding: 16)
            } else {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: Space.sm), count: 3),
                          spacing: Space.sm) {
                    ForEach(shown) { item in
                        savedTile(item)
                    }
                }
                if saved.count > Tuning.profileSavedClipsPreview {
                    Button {
                        Haptics.tap()
                        showAllSaved.toggle()
                    } label: {
                        Label(showAllSaved ? "Show fewer" : "See all \(saved.count)",
                              systemImage: showAllSaved ? "chevron.up" : "chevron.down")
                    }
                    .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
                }
            }
        }
    }

    private func savedTile(_ item: SavedFeedItem) -> some View {
        let destination = SavedClipDestination.of(item)
        return Button {
            open(destination)
        } label: {
            ZStack(alignment: .bottomLeading) {
                savedThumbnail(item)
                LinearGradient(colors: [.clear, .black.opacity(0.7)], startPoint: .center, endPoint: .bottom)
                VStack(alignment: .leading, spacing: 4) {
                    Image(systemName: item.tileSymbol)
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(.white)
                    Text(item.title)
                        .scaledFont(12, weight: .semibold)
                        .foregroundStyle(.white)
                        .lineLimit(3)
                        .multilineTextAlignment(.leading)
                }
                .padding(Space.sm)
            }
            .frame(maxWidth: .infinity)
            .frame(height: Layout.clipHeight)
            .clipShape(RoundedRectangle(cornerRadius: Layout.clipRadius, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: Layout.clipRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(!destination.isOpenable)
        .contextMenu {
            Button(role: .destructive) {
                removeSaved(item)
            } label: {
                Label("Remove from saved", systemImage: "bookmark.slash")
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(item.creator.isEmpty ? item.title : "\(item.title), \(item.creator)")
        .accessibilityHint(savedHint(destination))
        .accessibilityAddTraits(.isButton)
        .accessibilityAction(named: "Remove from saved") { removeSaved(item) }
    }

    @ViewBuilder
    private func savedThumbnail(_ item: SavedFeedItem) -> some View {
        let cover = LinearGradient(colors: [Theme.primary.opacity(0.7), Theme.secondary.opacity(0.6)],
                                   startPoint: .topLeading, endPoint: .bottomTrailing)
        if let thumb = item.thumbnailUrl, let url = URL(string: thumb) {
            AsyncImage(url: url) { image in
                image.resizable().aspectRatio(contentMode: .fill)
            } placeholder: {
                cover
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .clipped()
        } else {
            cover
        }
    }

    private func savedHint(_ destination: SavedClipDestination) -> String {
        switch destination {
        case .video: return "Plays the video"
        case .link: return "Opens the original"
        case .unavailable: return "Nothing to open"
        }
    }

    private func open(_ destination: SavedClipDestination) {
        switch destination {
        case .video(let video, let startAt):
            Haptics.tap()
            watchRequest = SavedWatchRequest(video: video, startAt: startAt)
        case .link(let url):
            Haptics.tap()
            openURL(url)
        case .unavailable:
            break
        }
    }

    /// The feed's model, built once on first use (it holds no network state until
    /// it is asked to load, which Profile never does).
    private func ensureFeedModel() -> FeedModel {
        if let feedModel { return feedModel }
        let model = FeedModel(store: store)
        feedModel = model
        return model
    }

    private func removeSaved(_ item: SavedFeedItem) {
        Haptics.tap()
        ensureFeedModel().removeSaved(id: item.id)
    }

    // MARK: Settings

    private var settingsSection: some View {
        let prefs = store.preferences ?? .default
        let activities = LearningModality.allCases.filter { prefs.modalities.contains($0) }.map { $0.label }.joined(separator: ", ")
        let placed = store.hasCompletedAssessment
        return VStack(alignment: .leading, spacing: Space.md) {
            SectionHeader(title: "Settings")
            VStack(spacing: 0) {
                settingsRow(icon: "books.vertical.fill", tint: Theme.secondary,
                            title: "Library", subtitle: "Your words, phrases, review sets and saved clips",
                            hint: "Opens your Library") {
                    showLibrary = true
                }
                rowDivider
                settingsRow(icon: "sparkles.rectangle.stack", tint: Theme.primary,
                            title: "Feed preferences", subtitle: "Card types, level, follows and what it learned",
                            hint: "Opens your For you feed settings") {
                    _ = ensureFeedModel()
                    showFeedSettings = true
                }
                rowDivider
                // Pass 2: no daily goals, so the row names the activities only,
                // never a minute target.
                settingsRow(icon: "slider.horizontal.3", tint: Theme.purple,
                            title: "Practice preferences",
                            subtitle: activities.isEmpty ? "Set your activities" : activities,
                            hint: "Opens your practice preferences") {
                    showPreferences = true
                }
                rowDivider
                settingsRow(icon: "arrow.clockwise", tint: Theme.indigo,
                            title: placed ? "Retake the level check" : "Take the placement check",
                            subtitle: placed ? "It can only raise your level" : "Set your starting point",
                            hint: placed ? "Retake the level check. It can only raise your level." : "Take the placement check.") {
                    showAssessment = true
                }
                rowDivider
                settingsRow(icon: "bubble.left.and.exclamationmark.bubble.right", tint: Theme.indigo,
                            title: "Help and feedback", subtitle: "Find support or prepare a report",
                            hint: "Opens support and a private draft") {
                    showFeedback = true
                }
                rowDivider
                settingsRow(icon: "hand.raised.fill", tint: Theme.secondary,
                            title: "Privacy and legal", subtitle: "AI services, privacy policy, terms, support",
                            hint: "Opens your privacy choices and the legal links") {
                    showPrivacyLegal = true
                }
                rowDivider
                settingsRow(icon: "bell.fill", tint: Theme.indigo,
                            title: "Notifications", subtitle: "Streak reminders, reviews, quiet hours",
                            hint: "Opens your notification settings") {
                    showNotifications = true
                }
            }
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        }
    }

    private var rowDivider: some View {
        Rectangle().fill(Theme.border).frame(height: 0.5).padding(.leading, 66)
    }

    private func settingsRow(icon: String, tint: Color, title: String, subtitle: String, hint: String,
                             action: @escaping () -> Void) -> some View {
        Button {
            Haptics.select()
            action()
        } label: {
            HStack(spacing: 14) {
                Image(systemName: icon).scaledFont(16, weight: .semibold).foregroundStyle(.white)
                    .frame(width: Layout.rowIcon * tile, height: Layout.rowIcon * tile)
                    .background(Circle().fill(tint))
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title).scaledFont(16, weight: .semibold).foregroundStyle(Theme.text)
                    Text(subtitle).scaledFont(13).foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 0)
                Image(systemName: "chevron.right").scaledFont(14, weight: .semibold).foregroundStyle(Theme.textMuted)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, Space.lg)
            .padding(.vertical, 14)
            .frame(minHeight: Theme.minimumHitTarget)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityHint(hint)
    }

    // MARK: Account

    private var accountSection: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            SectionHeader(title: "Account")
            PlanStatusRow()   // MZ-7: the plan ("Okiri" in the all-open launch build)
            if store.isGuest {
                guestAccountButton
            } else {
                syncCard
                signOutButton
            }
            deleteDataButton
        }
        .confirmationDialog("Sign out of your account?", isPresented: $showSignOutConfirm, titleVisibility: .visible) {
            Button("Sign out", role: .destructive) {
                Task { await signOut(force: false) }
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Your progress will be backed up to your account first, and will be here when you sign back in.")
        }
        .confirmationDialog("Some changes haven’t synced. Sign out anyway?", isPresented: $showForceSignOutConfirm, titleVisibility: .visible) {
            Button("Sign out anyway", role: .destructive) {
                Task { await signOut(force: true) }
            }
            Button("Keep me signed in", role: .cancel) {}
        } message: {
            if PrivacyStore.shared.consents.hasPendingWithdrawal(for: store.lastSignedInUserId) {
                Text("Your account hasn’t confirmed AI is off. Signing out will discard the pending withdrawal and any unsynced progress. Stay signed in to retry, or withdraw again in Privacy and legal after signing back in.")
            } else {
                Text("Anything not yet backed up will be lost from this device. You can stay signed in and try again once you're back online.")
            }
        }
    }

    /// A guest has no account to sign out of: offer to create one or sign in instead.
    /// Everything done as a guest moves into the account at first sign-in.
    private var guestAccountButton: some View {
        Button {
            Haptics.select(); showSignIn = true
        } label: {
            HStack {
                Image(systemName: "person.crop.circle.badge.plus").scaledFont(15, weight: .semibold)
                    .accessibilityHidden(true)
                Text("Create an account or sign in").scaledFont(16, weight: .semibold)
                Spacer()
                Image(systemName: "chevron.right").scaledFont(13, weight: .semibold)
                    .foregroundStyle(Theme.textMuted).accessibilityHidden(true)
            }
            .foregroundStyle(Theme.text)
            .profileCard(padding: 16)
            .contentShape(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityHint("Saves your progress to an account so it follows you to other devices")
    }

    private var signOutButton: some View {
            Button {
                Haptics.select(); showSignOutConfirm = true
            } label: {
                HStack {
                    Image(systemName: "rectangle.portrait.and.arrow.right").scaledFont(15, weight: .semibold)
                        .accessibilityHidden(true)
                    Text(auth.isSigningOut ? "Backing up and signing out…" : "Sign out").scaledFont(16, weight: .semibold)
                    Spacer()
                    if auth.isSigningOut { ProgressView().tint(Theme.primary).accessibilityHidden(true) }
                }
                .foregroundStyle(Theme.text)
                .profileCard(padding: 16)
                .contentShape(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
            }
            .buttonStyle(.plain)
            .pressable()
            .disabled(auth.isSigningOut)
            .accessibilityHint("Backs up your progress, then signs you out")
    }

    /// AS-1b: "Delete account" (or a guest's "Delete my data"): destructive text, not a big red button.
    private var deleteDataButton: some View {
        Button {
            Haptics.select(); showDeleteAccount = true
        } label: {
            Text(store.isGuest ? AccountDeletionCopy.guestTitle : AccountDeletionCopy.deleteButton)
                .scaledFont(15, weight: .semibold)
                .foregroundStyle(Theme.errorText)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 16)
                .minimumHitTarget()
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(auth.isSigningOut)
        .accessibilityHint(store.isGuest ? "Explains what is deleted, then deletes your data after you confirm"
                                         : "Explains what is deleted, then deletes your account after you confirm")
    }

    /// Backup status card driven by `CloudSync.syncState`.
    private var syncCard: some View {
        HStack(spacing: 12) {
            Image(systemName: syncIcon).scaledFont(18).foregroundStyle(.white)
                .frame(width: Layout.rowIcon * tile, height: Layout.rowIcon * tile)
                .glassSurface(in: Circle(), tint: syncTint)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(syncTitle).scaledFont(16, weight: .semibold).foregroundStyle(Theme.text)
                Text(syncSubtitle).scaledFont(13).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .accessibilityElement(children: .combine)
            Spacer(minLength: 0)
            if case .syncing = syncState {
                ProgressView().tint(Theme.secondary).accessibilityHidden(true)
            } else if case .failed = syncState, cloud != nil {
                Button {
                    Haptics.select()
                    Task { await cloud?.flushPending(store: store) }
                } label: {
                    Text("Retry")
                }
                .buttonStyle(.okiriGlass)
                .accessibilityLabel("Retry backup")
                .accessibilityHint("Tries to send your latest progress to your account again")
            }
        }
        .profileCard(padding: 14)
    }

    private var syncState: SyncState { cloud?.syncState ?? .localOnly }

    private var syncTitle: String {
        switch syncState {
        case .synced(let date): return "Backed up · \(Self.relativeAge(of: date))"
        case .syncing: return "Backing up…"
        case .failed: return "Backup failed — retry"
        case .idle: return "Not backed up yet"
        case .localOnly: return "Not signed in"
        }
    }

    private var syncSubtitle: String {
        switch syncState {
        case .synced: return "Your progress syncs across devices."
        case .syncing: return "Sending your latest progress to your account."
        case .failed(let message): return message
        case .idle: return "Your next answer will be backed up automatically."
        case .localOnly: return "Progress is only on this device."
        }
    }

    private var syncIcon: String {
        switch syncState {
        case .synced: return "checkmark.icloud.fill"
        case .syncing: return "arrow.triangle.2.circlepath.icloud.fill"
        case .failed: return "exclamationmark.icloud.fill"
        case .idle: return "icloud.fill"
        case .localOnly: return "icloud.slash.fill"
        }
    }

    private var syncTint: Color {
        switch syncState {
        case .synced, .syncing, .idle: return Theme.secondary
        case .failed: return Theme.error
        case .localOnly: return Theme.textMuted
        }
    }

    /// "just now" / "2 min. ago" / "3 hr. ago".
    private static func relativeAge(of date: Date) -> String {
        if Date().timeIntervalSince(date) < 60 { return "just now" }
        return date.formatted(.relative(presentation: .numeric, unitsStyle: .abbreviated))
    }

    /// Back up, then sign out. A failed backup surfaces the "sign out anyway?"
    /// dialog instead of wiping local progress.
    private func signOut(force: Bool) async {
        do {
            try await auth.signOut(force: force)
        } catch is SignOutBlocked {
            Haptics.select()
            showForceSignOutConfirm = true
        } catch {
            showForceSignOutConfirm = true
        }
    }

    // MARK: Patterns

    private var errorPatternsSection: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            HStack {
                SectionHeader(title: "Your patterns")
                Spacer()
                NavigationLink { ErrorPatternsView() } label: {
                    Text("See all").scaledFont(14, weight: .semibold).foregroundStyle(Theme.primaryText)
                        .minimumHitTarget()
                }
                .accessibilityLabel("See all patterns")
            }
            if store.errorPatterns.isEmpty {
                Text("No mistake patterns yet — keep practicing.")
                    .scaledFont(15).foregroundStyle(Theme.textSecondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, Space.sm)
                    .profileCard()
            } else {
                ForEach(store.errorPatterns.prefix(3)) { pattern in
                    NavigationLink { ErrorPatternDetailView(pattern: pattern) } label: {
                        ErrorPatternCard(pattern: pattern)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    // MARK: Footer

    /// The app version and build, from the bundle (UX-26), so a beta tester can
    /// say exactly which build a problem was on.
    @ViewBuilder
    private var versionFooter: some View {
        if let line = AppVersion.current {
            Text(line)
                .font(.footnote).foregroundStyle(Theme.textSecondary)
                .frame(maxWidth: .infinity)
                .padding(.top, 4)
                .textSelection(.enabled)
        }
    }

    /// DEBUG-only developer tools: the engine diagnostics screen (B14) and a reset
    /// that wipes every field of the store after confirmation. Release builds
    /// render nothing here — a real learner never sees either.
    @ViewBuilder
    private var resetButton: some View {
#if DEBUG
        NavigationLink {
            DiagnosticsView().environment(store)
        } label: {
            HStack(spacing: 6) {
                Image(systemName: "waveform.path.ecg").scaledFont(13, weight: .semibold)
                    .accessibilityHidden(true)
                Text("Engine diagnostics (debug)").scaledFont(14, weight: .medium)
            }
            .foregroundStyle(Theme.textSecondary)
            .minimumHitTarget()
        }
        .padding(.top, 8)
        .accessibilityHint("Shows the per-lesson engine metrics log.")
        Button(role: .destructive) {
            showResetConfirm = true
        } label: {
            Text("Reset progress (debug)").scaledFont(14, weight: .medium).foregroundStyle(Theme.errorText)
                .minimumHitTarget()
        }
        .padding(.top, 8)
        .accessibilityHint("Deletes all progress on this device and in your account.")
        .confirmationDialog("Reset all progress?", isPresented: $showResetConfirm, titleVisibility: .visible) {
            Button("Reset everything", role: .destructive) {
                store.resetProgress()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("This wipes words, skills, streak, XP and preferences on this device and in your account. It cannot be undone.")
        }
#else
        EmptyView()
#endif
    }
}

// MARK: - Practice streak card

/// The practice streak. Never celebrates a streak of 0 (D19): a fresh record
/// reads "Start your streak today", and the flame only lights once there is one.
/// Pass 2 removed the weekly goal row: there are no daily or weekly targets.
struct PracticeStreakCard: View {
    @Environment(AppStore.self) private var store

    private var last7: [(date: Date, active: Bool)] {
        let today = Date()
        return (0..<7).reversed().map { offset in
            let d = store.calendar.date(byAdding: .day, value: -offset, to: today) ?? today
            return (d, store.practisedOn(d))
        }
    }

    var body: some View {
        let streak = store.currentStreak
        let best = store.longestStreak
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Image(systemName: streak > 0 ? "flame.fill" : "flame")
                    .foregroundStyle(streak > 0 ? Theme.primary : Theme.textMuted)
                    .accessibilityHidden(true)
                Text("Practice streak").scaledFont(20, weight: .semibold).foregroundStyle(Theme.text)
                    .accessibilityAddTraits(.isHeader)
                Spacer()
                if best > 0 {
                    Text("Best: \(best)d")
                        .scaledFont(12, weight: .semibold).foregroundStyle(Theme.primaryText)
                        .padding(.horizontal, 10).padding(.vertical, 4)
                        .background(Theme.primary.opacity(0.18)).clipShape(.capsule)
                        // "12d" reads as a bare letter without this.
                        .accessibilityLabel("Best streak")
                        .accessibilityValue("\(best) days")
                }
            }
            if streak > 0 {
                HStack(alignment: .bottom, spacing: 8) {
                    Text("\(streak)").scaledFont(44, weight: .heavy).foregroundStyle(Theme.primaryText)
                    Text(streak == 1 ? "day — keep it going" : "days in a row")
                        .scaledFont(15).foregroundStyle(Theme.textSecondary).padding(.bottom, 8)
                }
                .accessibilityElement(children: .combine)
            } else {
                Text("Start your streak today")
                    .scaledFont(22, weight: .bold).foregroundStyle(Theme.text)
                Text("Answer one card right and day one is yours.")
                    .scaledFont(15).foregroundStyle(Theme.textSecondary)
            }
            HStack(spacing: 8) {
                ForEach(Array(last7.enumerated()), id: \.offset) { _, day in
                    VStack(spacing: 4) {
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill(day.active ? Theme.primaryGradient : LinearGradient(colors: [Color.white.opacity(0.1)], startPoint: .top, endPoint: .bottom))
                            // Fixed: a Shape has no intrinsic height, so a minHeight
                            // here would let the row grow to fill the card. The only
                            // glyph inside is a scaled checkmark, which still fits.
                            .frame(height: 36)
                            .overlay {
                                if day.active { Image(systemName: "checkmark").scaledFont(12, weight: .bold).foregroundStyle(.white) }
                            }
                        Text(weekday(day.date)).scaledFont(11).foregroundStyle(Theme.textSecondary)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Last seven days")
            .accessibilityValue(last7Summary)
            Text("Counts days you practised — not minutes spent.")
                .scaledFont(12).foregroundStyle(Theme.textSecondary)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: 26, style: .continuous))
    }

    /// VoiceOver reading of the seven-day grid, which is otherwise colour-only.
    private var last7Summary: String {
        let days = last7
        let activeDays = days.filter { $0.active }
        let active = activeDays.count
        if active == 0 { return "No days practised" }
        let names = activeDays.map { fullWeekday($0.date) }
        return "\(active) of 7 days practised: \(names.joined(separator: ", "))"
    }

    private func fullWeekday(_ date: Date) -> String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "en_US_POSIX")
        f.calendar = store.calendar
        f.dateFormat = "EEEE"
        return f.string(from: date)
    }

    private func weekday(_ date: Date) -> String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "en_US_POSIX")
        f.calendar = store.calendar
        f.dateFormat = "EEEEE"
        return f.string(from: date)
    }
}

// MARK: - Retention card

struct RetentionCard: View {
    @Environment(AppStore.self) private var store

    var body: some View {
        let buckets = store.retention
        // No reviews yet → "—", never 100% over data that does not exist. Home
        // (HomeView) and Gaps show the same statistic behind the same guard.
        let hasEvidence = store.hasRetentionEvidence
        return VStack(alignment: .leading, spacing: 14) {
            HStack {
                Image(systemName: "waveform.path.ecg").foregroundStyle(Theme.secondary)
                    .accessibilityHidden(true)
                Text("Retention").scaledFont(20, weight: .semibold).foregroundStyle(Theme.text)
                Spacer()
                Text(hasEvidence ? "\(store.overallRetention)%" : "—")
                    .scaledFont(22, weight: .heavy).foregroundStyle(Theme.secondary)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Retention")
            .accessibilityValue(hasEvidence ? "\(store.overallRetention) percent" : "No reviews yet")
            .accessibilityAddTraits(.isHeader)
            // Curve bar
            GeometryReader { geo in
                let total = max(1, buckets.fresh.count + buckets.fading.count + buckets.atRisk.count)
                HStack(spacing: 2) {
                    segment(width: geo.size.width, fraction: Double(buckets.fresh.count) / Double(total), color: Theme.success)
                    segment(width: geo.size.width, fraction: Double(buckets.fading.count) / Double(total), color: Theme.warning)
                    segment(width: geo.size.width, fraction: Double(buckets.atRisk.count) / Double(total), color: Theme.error)
                }
            }
            .frame(height: 10)
            .background(Color.white.opacity(0.1))
            .clipShape(.capsule)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("How well you're holding what you've learned")
            .accessibilityValue("\(buckets.fresh.count) fresh, \(buckets.fading.count) fading, \(buckets.atRisk.count) at risk")

            HStack(spacing: 16) {
                legend(Theme.success, "Fresh", buckets.fresh.count)
                legend(Theme.warning, "Fading", buckets.fading.count)
                legend(Theme.error, "At risk", buckets.atRisk.count)
            }

            Rectangle().fill(Theme.border).frame(height: 0.5)
            // The only two "due" numbers the app shows (D13). Before any review the
            // queue is the seeded batch, and no surface calls it "due" (UX-15,
            // `showsDueCount`): Profile labels it as My words does (firstrun-11-6).
            HStack {
                retentionStat("\(store.masteredThisWeek)", "Mastered this week")
                Spacer()
                retentionStat("\(store.dueNowCount())", HomeCopy.deckQueueLabel(showsDueCount: store.showsDueCount))
                Spacer()
                retentionStat("\(store.upcoming.count)", HomeCopy.upcomingLabel)
            }
            NavigationLink { RetentionView() } label: {
                HStack {
                    Text("See full breakdown").scaledFont(15, weight: .semibold).foregroundStyle(Theme.secondary)
                    Spacer()
                    Image(systemName: "chevron.right").scaledFont(13).foregroundStyle(Theme.secondary)
                        .accessibilityHidden(true)
                }
                .frame(minHeight: Theme.minimumHitTarget)
                .contentShape(Rectangle())
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: 26, style: .continuous))
    }

    private func segment(width: CGFloat, fraction: Double, color: Color) -> some View {
        Rectangle().fill(color).frame(width: max(0, width * fraction))
    }

    private func legend(_ color: Color, _ label: String, _ count: Int) -> some View {
        HStack(spacing: 5) {
            Circle().fill(color).frame(width: 7, height: 7)
                .accessibilityHidden(true)
            Text("\(label) \(count)").scaledFont(13).foregroundStyle(Theme.textSecondary)
        }
        .accessibilityElement(children: .combine)
    }

    private func retentionStat(_ value: String, _ label: String) -> some View {
        VStack(spacing: 1) {
            Text(value).scaledFont(19, weight: .bold).foregroundStyle(Theme.text)
            Text(label).scaledFont(11).foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
        }
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Error pattern card

struct ErrorPatternCard: View {
    let pattern: AppStore.ErrorPattern
    var body: some View {
        HStack(spacing: 12) {
            Capsule().fill(pattern.category.color).frame(width: 4, height: 40)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 3) {
                Text(pattern.headline).scaledFont(15, weight: .semibold).foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
                Text("\(pattern.count) mistake\(pattern.count == 1 ? "" : "s") · \(pattern.category.label)")
                    .scaledFont(13).foregroundStyle(Theme.textSecondary)
            }
            Spacer()
            Image(systemName: "chevron.right").scaledFont(13).foregroundStyle(Theme.textSecondary)
                .accessibilityHidden(true)
        }
        .cardStyle(padding: 14, cornerRadius: 20)
        .accessibilityElement(children: .combine)
    }
}


/// Personal Library collections. Set settings are separate from the card's review history.
struct LibraryReviewSetsView: View {
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var creating = false
    @State private var name = ""
    let scope: LibraryReviewScope

    var body: some View {
        NavigationStack {
            List {
                if store.libraryReviewScope == scope {
                    ForEach(store.libraryReviewSets) { set in
                        NavigationLink {
                            LibraryReviewSetView(setID: set.id)
                        } label: {
                            Text(set.name)
                        }
                    }
                    Button {
                        name = ""
                        creating = true
                    } label: {
                        Label("New set", systemImage: "plus")
                    }
                }
            }
            .navigationTitle("Review sets")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .alert("New review set", isPresented: $creating) {
                TextField("Set name", text: $name)
                Button("Cancel", role: .cancel) {}
                Button("Create") {
                    store.createLibraryReviewSet(named: name, scope: scope)
                }
                .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
        .onChange(of: store.libraryReviewScope) { _, newScope in
            if newScope != scope { dismiss() }
        }
    }
}

private struct LibraryReviewSetView: View {
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var renaming = false
    @State private var deleting = false
    @State private var editingCards = false
    @State private var name = ""
    @State private var reviewQueue: SwipeReviewQueue?
    let setID: UUID

    var body: some View {
        if let set = store.libraryReviewSet(setID) {
            let queue = store.swipeReviewQueue(setID: setID)
            let cards = store.libraryReviewCandidates
            List {
                Button {
                    reviewQueue = store.swipeReviewQueue(setID: setID)
                } label: {
                    Label(queue.isDue ? "Review due cards" : "Review ahead", systemImage: "play.fill")
                }
                .disabled(queue.isEmpty)
                Section {
                    Button(editingCards ? "Done editing cards" : "Edit cards") {
                        editingCards.toggle()
                    }
                    ForEach(cards.filter { editingCards || set.cardIDs.contains($0.id) }) { card in
                        if editingCards {
                            Toggle(isOn: Binding(
                                get: { store.libraryReviewSet(setID)?.cardIDs.contains(card.id) == true },
                                set: { store.setLibraryReviewMembership(cardID: card.id, in: setID, included: $0) }
                            )) {
                                cardLabel(card)
                            }
                        } else {
                            cardLabel(card)
                        }
                    }
                } header: {
                    Text("Cards")
                }
                Section {
                    Button("Rename set") {
                        name = set.name
                        renaming = true
                    }
                    Button("Delete set", role: .destructive) { deleting = true }
                }
            }
            .navigationTitle(set.name)
            .alert("Rename review set", isPresented: $renaming) {
                TextField("Set name", text: $name)
                Button("Cancel", role: .cancel) {}
                Button("Save") { store.renameLibraryReviewSet(setID, to: name) }
                    .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .confirmationDialog("Delete this review set?", isPresented: $deleting, titleVisibility: .visible) {
                Button("Delete set", role: .destructive) {
                    store.deleteLibraryReviewSet(setID)
                    dismiss()
                }
            } message: {
                Text("Your cards and their review history will stay in your Library.")
            }
            .fullScreenCover(isPresented: Binding(
                get: { reviewQueue != nil },
                set: { if !$0 { reviewQueue = nil } }
            )) {
                if let reviewQueue {
                    SwipeReviewView(queue: reviewQueue).environment(store)
                }
            }
        }
    }

    private func cardLabel(_ card: GapItem) -> some View {
        VStack(alignment: .leading) {
            Text(card.frenchWord)
            if !card.englishTranslation.isEmpty {
                Text(card.englishTranslation)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

private struct SupportDraftView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var draft = SupportDraft()

    var body: some View {
        NavigationStack {
            Form {
                if let support = LegalLinks.link(.support) {
                    Section {
                        Link("Open support and find our email address", destination: support.url)
                    } footer: {
                        Text("Share your report with our support address using Mail, or copy it into TestFlight feedback.")
                    }
                }
                Section {
                    Picker("Topic", selection: $draft.category) {
                        ForEach(SupportDraft.Category.allCases, id: \.self) { category in
                            Text(category.rawValue).tag(category)
                        }
                    }
                    TextField("What happened? What did you expect?", text: $draft.text, axis: .vertical)
                        .lineLimit(4...8)
                } footer: {
                    Text("\(draft.text.count) of \(SupportDraft.limit) characters. Leave out personal details. Closing this sheet discards the draft.")
                }
                if let report = draft.report {
                    Section {
                        Text(report).textSelection(.enabled)
                        ShareLink(item: report, subject: Text("Okiri feedback")) {
                            Label("Share report", systemImage: "square.and.arrow.up")
                        }
                    } header: {
                        Text("Review before sharing")
                    } footer: {
                        Text("You choose the app and recipient. Okiri doesn’t upload this report.")
                    }
                }
            }
            .navigationTitle("Help and feedback")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } } }
        }
    }
}
