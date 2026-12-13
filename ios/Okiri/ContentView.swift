//
//  ContentView.swift
//  Okiri
//
//  The app's root and cloud-sync coordinator.
//
//  Redesign pass 2 made the app guest-first: a first launch picks the two
//  languages and opens the app on this device with no account (`AppEntry`
//  decides every root screen; this view gathers the inputs and renders the
//  route). A guest never syncs — nothing is uploaded and no reconcile runs —
//  and is asked for an account the first time they save something
//  (`RootView`), or signs in from Profile.
//
//  Once an account is signed in, its progress is reconciled with the cloud
//  BEFORE any screen that reads it appears — or, when the device already holds
//  their record (a guest's record migrating up at first sign-in included), until
//  the launch budget runs out and the reconcile finishes in the background
//  (UX-09, decided in CloudSync) — and continuously backed up as they use the
//  app. A learner who has not placed is then offered the placement choice. This
//  view also owns the app lifecycle hooks: flush + upload on background,
//  reconcile again on foreground (signed in only).
//

import Foundation
import SwiftUI

struct ContentView: View {
    @Environment(AuthManager.self) private var auth
    @Environment(AppStore.self) private var store
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var cloud = CloudSync()
    /// Tracks whether a session was live, so we only act on a real sign-out —
    /// never on the first-launch (pre-login) screen, which must keep any existing
    /// on-device progress for the migration upload.
    @State private var hadUser = false
    /// The session ended on its own (revoked or expired refresh token). The local
    /// record is kept untouched and the learner is asked to sign back in.
    @State private var sessionEnded = false
    /// A different account signed in while this device still holds the previous
    /// account's record, part of which never reached that account. The wipe
    /// `AppStore.beginSession` would make is held until the learner chooses
    /// (store-10-2). Holds the id of the account that just signed in.
    @State private var pendingAccountSwitch: String?
    /// The account the placement choice is on screen for: a reconcile that starts
    /// mid-choice does not pull the app in underneath the learner (UX-14).
    @State private var placementChoiceShownFor: String?

    var body: some View {
        routeView
            .animation(Theme.motion(.easeInOut(duration: 0.25), reduceMotion: reduceMotion), value: route)
            .environment(cloud)
            .task(id: auth.user?.id) {
                await reconcileForCurrentUser()
            }
            .onAppear {
                auth.beforeSignOut = { [cloud, store] in
                    store.flush()
                    let owner = store.lastSignedInUserId
                    let backedUp = await cloud.pushForSignOut(store: store)
                    if let owner, PrivacyStore.shared.consents.hasPendingWithdrawal(for: owner) {
                        await AIConsentSync.flushPendingWithdrawal(accountID: owner)
                    }
                    return backedUp && !PrivacyStore.shared.consents.hasPendingWithdrawal(for: owner)
                }
            }
            .onChange(of: scenePhase) { _, phase in
                handleScenePhase(phase)
            }
            .onChange(of: store.isLessonInProgress) { _, inLesson in
                // A reconcile skipped because a lesson was running happens now.
                if !inLesson { reconcileOnForegroundIfDue() }
            }
            .onChange(of: route, initial: true) { _, newRoute in
                if newRoute == .placementChoice { placementChoiceShownFor = auth.user?.id }
            }
    }

    // MARK: - Route

    /// Everything `AppEntry` decides the root from.
    private var entryState: AppEntryState {
        let uid = auth.user?.id
        return AppEntryState(
            isRestoringSession: auth.isLoading,
            signedInUserId: uid,
            sessionEnded: sessionEnded,
            pendingAccountSwitchUserId: pendingAccountSwitch,
            hasLoadError: store.loadError != nil,
            launchGate: uid.map { cloud.launchGate(for: $0) } ?? .ready,
            isGuest: store.isGuest,
            hasChosenLanguages: store.hasChosenLanguages,
            needsPlacementChoice: store.needsPlacementChoice,
            isReconciling: cloud.isReconciling,
            placementChoiceShownForUserId: placementChoiceShownFor
        )
    }

    private var route: AppEntryRoute { AppEntry.route(for: entryState) }

    @ViewBuilder
    private var routeView: some View {
        switch route {
        case .launching:
            LaunchLoadingView()
        case .sessionEnded:
            SessionEndedView { sessionEnded = false }
        case .signIn:
            WelcomeView()
        case .chooseLanguages:
            LanguagePickView(offersSignIn: AppEntry.languagePickOffersSignIn(entryState))
        case .guestRecovery:
            GuestRecoveryView()
        case .accountSwitch, .localDataRecovery, .launchGate:
            if let user = auth.user {
                accountScreen(route, user: user)
            } else {
                LaunchLoadingView()
            }
        case .placementChoice:
            PlacementChoiceView()
        case .app:
            app
        }
    }

    /// The app, for a guest or a signed-in learner.
    private var app: some View {
        let deadline = scenePhase == .active ? store.continuousPlacementDeadline : nil
        return RootView()
            // No further answer is required to close an inconclusive first week.
            // Foregrounding also handles a deadline passed while the app was away.
            .task(id: deadline) {
                guard let deadline else { return }
                do {
                    try await Task.sleep(for: .seconds(max(0, deadline.timeIntervalSinceNow)))
                } catch { return }
                guard !Task.isCancelled, store.continuousPlacementDeadline == deadline else { return }
                store.commitContinuousStartingPoint()
            }
            .safeAreaInset(edge: .top, spacing: 0) {
                // A low-stakes blob (preferences / practice history) could not be
                // read: the app runs on defaults for it and says so, rather than
                // blocking the learner behind a cloud restore (store-1-5).
                if let notice = store.loadNoticeMessage {
                    LoadNoticeBanner(message: notice) { store.acknowledgeLoadNotices() }
                }
            }
            // AS-2: the one-time AI disclosure, raised when an action would send the learner's words first. It is
            // presented over the top-most screen (Kiri and the scenes are full-screen covers), not from here.
            .onChange(of: AIConsentCenter.shared.isAsking) { _, asking in
                if asking { AIConsentPresenter.present() } else { AIConsentPresenter.dismiss() }
            }
    }

    /// The signed-in screens ahead of the app: the account-switch question,
    /// corrupt local data → recovery, and whatever `CloudSync.launchGate` decides
    /// — loading (with "Continue offline" once the wait runs long), or the retry
    /// screen when the account is unreachable with nothing local.
    @ViewBuilder
    private func accountScreen(_ route: AppEntryRoute, user: AuthManager.AppUser) -> some View {
        switch route {
        case .accountSwitch:
            AccountSwitchView(
                signedInAs: user.email ?? user.name,
                eraseAndContinue: {
                    pendingAccountSwitch = nil
                    await startSession(userId: user.id)
                }
            )
        case .localDataRecovery:
            LocalDataRecoveryView(
                restore: { discardUnreadableCopy in
                    await cloud.restoreFromAccount(
                        store: store,
                        userId: user.id,
                        discardUnreadableCopy: discardUnreadableCopy
                    )
                },
                continueLocally: {
                    await cloud.continueWithLocalCopy(store: store, userId: user.id)
                }
            )
        case .launchGate(.stillSyncing):
            LaunchLoadingView(continueOffline: {
                cloud.continueOfflineAtLaunch(store: store, userId: user.id)
            })
        case .launchGate(.accountUnreachable):
            // An offline read on an empty device offers the same "Continue
            // offline" as a slow one (store-11-5).
            AccountUnreachableView(
                message: syncFailureMessage,
                continueOffline: cloud.offersOfflineContinue
                    ? { cloud.continueOfflineAtLaunch(store: store, userId: user.id) }
                    : nil
            ) {
                await cloud.reconcileAtLaunch(store: store, userId: user.id)
            }
        default:
            LaunchLoadingView()
        }
    }

    private var syncFailureMessage: String {
        if case .failed(let message) = cloud.syncState { return message }
        return "Couldn't reach your account."
    }

    // MARK: - Sign-in / sign-out

    private func reconcileForCurrentUser() async {
        if let uid = auth.user?.id {
            sessionEnded = false
            // store-10-2: `beginSession` wipes the device for a different account.
            // When the previous account's record has not all been uploaded — the
            // session ended on its own, and the learner then signed in with the
            // other provider — that wipe is held and the learner is asked. Nothing
            // is enabled for the new account meanwhile, and `hadUser` stays false,
            // so signing out from the prompt leaves the record and its sync markers
            // exactly as they were.
            if cloud.switchingAccountWouldDiscardUnsyncedProgress(to: uid, store: store) {
                hadUser = false
                store.cloud = nil
                cloud.setUser(nil, keepMarkers: true)
                pendingAccountSwitch = uid
                return
            }
            pendingAccountSwitch = nil
            await startSession(userId: uid)
        } else {
            pendingAccountSwitch = nil
            // Pre-login on a cold launch is NOT a sign-out: the saved session is
            // still restoring (`auth.isLoading`), and clearing the sync markers
            // here would disable the server-timestamp reconcile rule for the whole
            // launch (store-1-1). Only a session that actually ended gets here.
            guard !auth.isLoading, hadUser else { return }
            hadUser = false
            store.cloud = nil
            if auth.didSignOutExplicitly {
                cloud.setUser(nil)
                if let owner = store.lastSignedInUserId {
                    FeedSelectionScope(accountID: owner, target: store.activeLanguageCode).invalidateOwner()
                }
                store.clearForSignOut()
                PrivacyStore.shared.clearPersonal()   // AS-2: consents are the person's, not the device's
            } else {
                // The session ended on its own. Wiping here would destroy every
                // answer since the last successful upload, so the record — and the
                // sync markers that describe it — stay put (store-1-2).
                cloud.setUser(nil, keepMarkers: true)
                sessionEnded = true
            }
        }
    }

    /// Bind the device to `uid` and run the sign-in reconcile.
    private func startSession(userId uid: String) async {
        hadUser = true
        // A different learner on this device starts from a clean record; the
        // same learner keeps everything that has not been uploaded yet.
        if store.beginSession(userId: uid) {
            PrivacyStore.shared.clearPersonal()   // AS-2: another learner took over the device
        }
        retryAIWithdrawal()
        store.cloud = cloud
        // Uploads stay disabled until the reconcile has applied or pushed:
        // `cloud.setUser` is effectively called by the reconcile on success.
        // The wait is bounded for a learner whose record is on the device (UX-09).
        await cloud.reconcileAtLaunch(store: store, userId: uid)
    }

    // MARK: - Lifecycle

    private func retryAIWithdrawal() {
        guard let uid = auth.user?.id, uid == store.lastSignedInUserId,
              PrivacyStore.shared.consents.hasPendingWithdrawal(for: uid) else { return }
        Task { await AIConsentSync.flushPendingWithdrawal(accountID: uid) }
    }

    private func handleScenePhase(_ phase: ScenePhase) {
        switch phase {
        case .background, .inactive:
            store.flush()
            store.telemetry.didEnterBackground()
            if auth.user != nil {
                Task { await cloud.flushPending(store: store) }
            }
        case .active:
            retryAIWithdrawal()
            reconcileOnForegroundIfDue()
        @unknown default:
            break
        }
    }

    /// Foreground reconcile, unless a lesson is running: applying a remote snapshot
    /// mid-lesson replaces `gaps`/`concepts` underneath it, so the answers already
    /// recorded are lost and every later answer no-ops against an unknown gap id
    /// (store-1-3). It runs as soon as the lesson closes instead.
    private func reconcileOnForegroundIfDue() {
        guard !store.isLessonInProgress,
              let uid = auth.user?.id,
              store.loadError == nil,
              cloud.shouldReconcileOnForeground(userId: uid) else { return }
        Task { await cloud.reconcile(store: store, userId: uid, initial: false) }
    }
}

/// Brief branded loading state shown while the saved session restores on launch
/// and while the account snapshot is being reconciled after sign-in. When the
/// wait runs long with nothing on the device (UX-09, `LaunchGate.stillSyncing`)
/// it says so and offers to continue offline.
struct LaunchLoadingView: View {
    /// Non-nil once the wait has run long: shows "Still syncing…" and a
    /// "Continue offline" button that calls this.
    var continueOffline: (() -> Void)? = nil
    /// The launch mark grows with the learner's text size so the glyph never
    /// outgrows the circle it sits in.
    @ScaledMetric(relativeTo: .largeTitle) private var markScale: CGFloat = 1
    /// Clamped at `Theme.maxChromeScale` so the mark cannot swallow the screen.
    private var mark: CGFloat { Theme.chromeScale(markScale) }

    var body: some View {
        ZStack {
            AuraBackground()
            VStack(spacing: 18) {
                VStack(spacing: 18) {
                    ZStack {
                        Circle().fill(Theme.primaryGradient)
                            .frame(width: 76 * mark, height: 76 * mark)
                        Image(systemName: "sparkles")
                            .scaledFont(32, weight: .semibold)
                            .foregroundStyle(.white)
                    }
                    ProgressView().tint(Theme.primary)
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("Loading your progress")

                if let continueOffline {
                    Text("Still syncing…")
                        .scaledFont(17, weight: .semibold)
                        .foregroundStyle(Theme.text)
                        .accessibilityAddTraits(.isHeader)
                    Text("You can start on this device now. If your account already has progress, it replaces what you do here as soon as it loads.")
                        .scaledFont(14)
                        .foregroundStyle(Theme.textSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 28)
                    Button {
                        continueOffline()
                    } label: {
                        Text("Continue offline")
                    }
                    .buttonStyle(.okiriGlass)
                    .accessibilityHint("Opens the app without waiting for your account")
                }
            }
        }
    }
}

/// Shown when the learner's on-device record could not be read. The first two
/// choices restore it from the account backup — the unreadable device copy is
/// never compared with or pushed over the cloud row (CloudSync
/// `restoreFromAccount` bypasses the newer-side rule); they differ only in
/// whether the unreadable copy is discarded or kept on the device for support.
/// Both need the network, so the screen also offers two offline escapes — carry
/// on with what was readable, or sign out — and is never a dead end (store-1-6).
struct LocalDataRecoveryView: View {
    @Environment(CloudSync.self) private var cloud
    @Environment(AuthManager.self) private var auth
    /// Restore from the account; the argument says whether to discard the
    /// preserved unreadable copy. Returns true once the store has left its
    /// recovery state.
    let restore: (_ discardUnreadableCopy: Bool) async -> Bool
    /// Leave the recovery state without a restore: keep using the device with
    /// whatever was readable, uploads disabled until the account copy can be read.
    let continueLocally: () async -> Void
    @State private var isRestoring = false
    @State private var isContinuing = false
    @State private var lastAttemptFailed = false
    /// Sign-out from here is a force sign-out (the backup cannot be verified while
    /// the device copy is unreadable), so it is never one tap (store-9-1).
    @State private var showSignOutConfirm = false

    var body: some View {
        StatusScreen(
            icon: "exclamationmark.triangle.fill",
            tint: Theme.warning,
            title: "We couldn't read the progress saved on this device",
            message: "Your account backup is unaffected. Restore from it now — discarding the unreadable copy, or keeping it on this device for support. If you can't get online, you can carry on here instead and the backup will take over as soon as it's reachable."
        ) {
            if lastAttemptFailed {
                Text(failureMessage)
                    .scaledFont(14)
                    .foregroundStyle(Theme.errorText)
                    .multilineTextAlignment(.center)
                    .padding(.bottom, 4)
            }

            Button {
                attempt(discardUnreadableCopy: true)
            } label: {
                HStack(spacing: 8) {
                    if isRestoring { ProgressView().tint(.white) }
                    Text("Restore from my account")
                }
                .scaledFont(16, weight: .semibold)
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(.okiriPrimary)
            .disabled(isBusy)
            .accessibilityHint("Replaces the unreadable copy on this device with your account backup")

            Button {
                attempt(discardUnreadableCopy: false)
            } label: {
                Text("Restore, but keep the unreadable copy")
                    .scaledFont(15, weight: .medium)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
            .disabled(isBusy)
            .accessibilityHint("Restores from your account and keeps the unreadable copy on this device for support")

            Button {
                continueOnDevice()
            } label: {
                HStack(spacing: 8) {
                    if isContinuing { ProgressView().tint(Theme.textSecondary) }
                    Text("Continue on this device")
                }
                .scaledFont(15, weight: .medium)
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
            .disabled(isBusy)
            .accessibilityHint("Carries on with the part that was readable. Nothing is uploaded, and your account backup replaces this copy as soon as it can be reached.")

            Button("Sign out") {
                showSignOutConfirm = true
            }
            .scaledFont(15, weight: .medium)
            .foregroundStyle(Theme.textSecondary)
            .frame(minHeight: Theme.minimumHitTarget)
            .disabled(isBusy)
            .accessibilityHint("Signs out without backing up. Asks you to confirm first.")
        }
        .confirmationDialog("Sign out without backing up?", isPresented: $showSignOutConfirm,
                            titleVisibility: .visible) {
            Button("Sign out anyway", role: .destructive) {
                Task { try? await auth.signOut(force: true) }
            }
            Button("Stay signed in", role: .cancel) {}
        } message: {
            Text("Your progress can't be backed up while this device's copy is unreadable, so everything on this device that hasn't reached your account yet will be erased — including the part that was still readable. If your account has no backup yet, it can't be recovered. The unreadable copy is kept on this device.")
        }
    }

    private var isBusy: Bool { isRestoring || isContinuing || auth.isSigningOut }

    private var failureMessage: String {
        if case .failed(let message) = cloud.syncState { return message }
        return "Couldn't reach your account. Try again."
    }

    private func attempt(discardUnreadableCopy: Bool) {
        guard !isBusy else { return }
        isRestoring = true
        lastAttemptFailed = false
        Task {
            let restored = await restore(discardUnreadableCopy)
            lastAttemptFailed = !restored
            isRestoring = false
        }
    }

    private func continueOnDevice() {
        guard !isBusy else { return }
        isContinuing = true
        lastAttemptFailed = false
        Task {
            await continueLocally()
            isContinuing = false
        }
    }
}

/// The session ended without the learner asking for it (an expired or revoked
/// refresh token). Everything on the device is kept exactly as it was — signing
/// back in with the same account resumes it — so this is a prompt, not a wipe.
struct SessionEndedView: View {
    /// Dismiss to the sign-in screen.
    let onContinue: () -> Void

    var body: some View {
        StatusScreen(
            icon: "person.crop.circle.badge.exclamationmark",
            tint: Theme.warning,
            title: "Your session ended",
            message: "Sign back in to keep your progress backed up. Everything on this device is still here, and syncing resumes as soon as you're signed in."
        ) {
            Button {
                onContinue()
            } label: {
                Text("Sign back in")
                    .scaledFont(16, weight: .semibold)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.okiriPrimary)
        }
    }
}

/// A different account signed in while this device holds another account's
/// progress that never fully reached it — typically after a session ended on its
/// own and the learner chose the other sign-in provider. Erasing is never silent
/// (store-10-2): the safe choice signs out so the learner can sign back in with
/// the account the progress belongs to; erasing needs a second, explicit tap.
struct AccountSwitchView: View {
    @Environment(AuthManager.self) private var auth
    /// Email (or name) of the account that just signed in, when known.
    let signedInAs: String?
    /// Clear the device record and start this account's session.
    let eraseAndContinue: () async -> Void
    @State private var showEraseConfirm = false
    @State private var isErasing = false

    private var message: String {
        let who = signedInAs.map { "You're signed in as \($0), which" } ?? "The account you just signed in with"
        return "\(who) isn't the account the progress on this device belongs to, and some of that progress hasn't been backed up yet. To keep it, sign out and sign back in the way you did before — with Apple or with Google."
    }

    var body: some View {
        StatusScreen(
            icon: "person.2.badge.gearshape",
            tint: Theme.warning,
            title: "This device has another account's progress",
            message: message
        ) {
            Button {
                Task { try? await auth.signOut(force: true) }
            } label: {
                Text("Sign out")
                    .scaledFont(16, weight: .semibold)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.okiriPrimary)
            .disabled(isBusy)
            .accessibilityHint("Keeps the progress on this device so you can sign back in with the account it belongs to")

            Button {
                showEraseConfirm = true
            } label: {
                HStack(spacing: 8) {
                    if isErasing { ProgressView().tint(Theme.textSecondary) }
                    Text("Erase it and use this account")
                }
                .scaledFont(15, weight: .medium)
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
            .disabled(isBusy)
            .accessibilityHint("Erases the progress on this device that hasn't been backed up. Asks you to confirm first.")
        }
        .confirmationDialog("Erase the progress on this device?", isPresented: $showEraseConfirm,
                            titleVisibility: .visible) {
            Button("Erase and continue", role: .destructive) {
                guard !isBusy else { return }
                isErasing = true
                Task {
                    await eraseAndContinue()
                    isErasing = false
                }
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Progress that hasn't reached the other account will be lost for good. Whatever that account already backed up stays in it.")
        }
    }

    private var isBusy: Bool { isErasing || auth.isSigningOut }
}

/// Non-blocking notice for a low-stakes blob that could not be read (plan
/// preferences, practice history). The learner keeps working; the message says
/// what started over.
struct LoadNoticeBanner: View {
    let message: String
    let onDismiss: () -> Void

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "exclamationmark.circle.fill")
                .foregroundStyle(Theme.warning)
                .accessibilityHidden(true)
            Text(message)
                .scaledFont(13)
                .foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
            Button {
                onDismiss()
            } label: {
                Image(systemName: "xmark")
                    .scaledFont(13, weight: .semibold)
                    .foregroundStyle(Theme.textSecondary)
                    .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
            }
            .accessibilityLabel("Dismiss notice")
        }
        .padding(.leading, 14)
        .padding(.vertical, 10)
        .glassSurface(in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(Theme.warning.opacity(0.4), lineWidth: 1)
        )
        .padding(.horizontal, 16)
        .shadow(color: .black.opacity(0.08), radius: 8, y: 2)
    }
}

/// Shown when the sign-in reconcile could not read the account and the device
/// has no progress of its own: there is nothing safe to show, so the ways
/// forward are to retry or sign out — and, when the read failed only because
/// the device is offline, to continue offline (store-11-5).
struct AccountUnreachableView: View {
    @Environment(AuthManager.self) private var auth
    let message: String
    /// Non-nil when `CloudSync` offers "Continue offline" (`offersOfflineContinue`).
    var continueOffline: (() -> Void)? = nil
    let retry: () async -> Void
    @State private var isRetrying = false

    var body: some View {
        StatusScreen(
            icon: "icloud.slash",
            tint: Theme.error,
            title: "Couldn't load your progress",
            message: message
        ) {
            Button {
                guard !isRetrying else { return }
                isRetrying = true
                Task {
                    await retry()
                    isRetrying = false
                }
            } label: {
                HStack(spacing: 8) {
                    if isRetrying { ProgressView().tint(.white) }
                    Text("Try again")
                }
                .scaledFont(16, weight: .semibold)
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(.okiriPrimary)
            .disabled(isRetrying)
            .accessibilityHint("Tries to load your progress from your account again")

            if let continueOffline {
                Button {
                    continueOffline()
                } label: {
                    Text("Continue offline")
                        .scaledFont(15, weight: .medium)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
                .disabled(isRetrying)
                .accessibilityHint("Opens the app without waiting for your account")
            }

            Button("Sign out") {
                Task { try? await auth.signOut(force: true) }
            }
            .scaledFont(15, weight: .medium)
            .foregroundStyle(Theme.textSecondary)
            .frame(minHeight: Theme.minimumHitTarget)
        }
    }
}

/// A GUEST's on-device record could not be read (redesign pass 2). There is no
/// account to restore from unless the progress was backed up before a sign-out,
/// so the ways forward are to carry on with the part that could be read (the
/// unreadable copy stays on the device, as on the signed-in recovery screen) or
/// to sign in, which leads to that screen's restore. Never a dead end.
struct GuestRecoveryView: View {
    @Environment(AppStore.self) private var store
    @Environment(AuthManager.self) private var auth
    @State private var showSignIn = false

    var body: some View {
        StatusScreen(
            icon: "exclamationmark.triangle.fill",
            tint: Theme.warning,
            title: OnboardingCopy.guestRecoveryTitle,
            message: OnboardingCopy.guestRecoveryMessage
        ) {
            Button {
                store.acknowledgeLoadError(discard: false)
            } label: {
                Text("Continue on this device")
            }
            .buttonStyle(.okiriPrimary)
            .accessibilityHint("Carries on with the part that could be read and keeps the unreadable copy on this device")

            Button {
                showSignIn = true
            } label: {
                Text("Sign in to restore")
            }
            .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
            .accessibilityHint("Sign in to restore progress backed up to your account")
        }
        .sheet(isPresented: $showSignIn) {
            AccountPromptSheet(ask: .signIn)
                .environment(auth)
                .presentationDragIndicator(.visible)
        }
    }
}

/// Shared layout for the full-screen status states above.
private struct StatusScreen<Actions: View>: View {
    let icon: String
    let tint: Color
    let title: String
    let message: String
    @ViewBuilder let actions: Actions

    var body: some View {
        ZStack {
            AuraBackground()
            VStack(spacing: 0) {
                Spacer()
                Image(systemName: icon)
                    .scaledFont(44, weight: .semibold)
                    .foregroundStyle(tint)
                    .accessibilityHidden(true)
                Text(title)
                    .scaledFont(26, weight: .heavy)
                    .tracking(-0.3)
                    .foregroundStyle(Theme.text)
                    .multilineTextAlignment(.center)
                    .padding(.top, 18)
                    .accessibilityAddTraits(.isHeader)
                Text(message)
                    .scaledFont(15)
                    .foregroundStyle(Theme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.top, 10)
                Spacer()
                VStack(spacing: 12) { actions }
            }
            .padding(.horizontal, 28)
            .padding(.bottom, 44)
        }
    }
}

#Preview {
    ContentView()
        .environment(AuthManager())
        .environment(AppStore())
}
