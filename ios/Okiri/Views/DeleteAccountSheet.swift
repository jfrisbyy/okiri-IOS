//
//  DeleteAccountSheet.swift
//  Okiri
//
//  Delete account (signed in) and Delete my data (guest), from Profile → Account (App Store 5.1.1(v);
//  docs/app-store-submission-kit.md §5.5, package AS-1b). It says what goes, what stays and how long it
//  takes; tells a possible subscriber that Apple keeps billing until they cancel (with "Manage
//  subscription"); asks once; shows Apple's sheet again to a Sign in with Apple learner (cancelling still
//  deletes); and wipes the device only after the server confirmed. The decisions are `AccountDeletionFlow`
//  (view-free, tested); this file draws them.
//

import SwiftUI
import StoreKit

struct DeleteAccountSheet: View {
    @Environment(AppStore.self) private var store
    @Environment(AuthManager.self) private var auth
    @Environment(\.dismiss) private var dismiss
    /// Cut as soon as the server confirmed, so a background flush never writes the deleted record back.
    @Environment(CloudSync.self) private var cloud: CloudSync?

    @State private var flow: AccountDeletionFlow
    @State private var showManageSubscriptions = false
    @State private var reauthorizer = AppleReauthorizer()
    var transport: AccountDeletionTransport = LiveAccountDeletionTransport()

    init(isGuest: Bool, usesSignInWithApple: Bool, hasStoreSubscription: Bool? = nil,
         transport: AccountDeletionTransport = LiveAccountDeletionTransport()) {
        _flow = State(initialValue: AccountDeletionFlow(isGuest: isGuest, usesSignInWithApple: usesSignInWithApple,
                                                        hasStoreSubscription: hasStoreSubscription))
        self.transport = transport
    }

    private enum Layout {
        static let padding: CGFloat = 24
        static let spacing: CGFloat = 16
        static let cardRadius: CGFloat = 22
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Layout.spacing) {
                header
                switch flow.step {
                case .done:
                    doneState
                default:
                    explanation
                    actions
                }
            }
            .padding(Layout.padding)
        }
        .background(AuraBackground())
        // Working: wait for the server. Deleted: "Done" closes it, so the confirmation is always seen.
        .interactiveDismissDisabled(flow.isWorking || flow.didWipeDevice)
        .onDisappear {
            // After a signed-in deletion the session ends on this device, however the sheet closed; the app
            // lands on its first screen and the coordinator clears the record without uploading.
            if flow.didWipeDevice && !flow.isGuest {
                Task { await auth.endSessionAfterDeletion() }
            }
        }
        .manageSubscriptionsSheet(isPresented: $showManageSubscriptions)
        .confirmationDialog(flow.confirmTitle, isPresented: confirmBinding, titleVisibility: .visible) {
            Button(AccountDeletionCopy.confirmAction, role: .destructive) {
                Task { await runDeletion() }
            }
            Button("Cancel", role: .cancel) { flow.cancelConfirmation() }
        } message: {
            Text(AccountDeletionCopy.confirmMessage)
        }
    }

    private var confirmBinding: Binding<Bool> {
        Binding(get: { flow.step == .confirm }, set: { shown in if !shown { flow.cancelConfirmation() } })
    }

    // MARK: Pieces

    private var header: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(flow.title)
                .scaledFont(26, weight: .bold)
                .tracking(-0.3)
                .foregroundStyle(Theme.text)
                .accessibilityAddTraits(.isHeader)
            Spacer()
            if !flow.isWorking {
                Button("Close") { finish() }
                    .scaledFont(15, weight: .semibold)
                    .foregroundStyle(Theme.primaryText)
                    .minimumHitTarget()
            }
        }
    }

    private var explanation: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("What goes")
                .scaledFont(15, weight: .semibold)
                .foregroundStyle(Theme.text)
            ForEach(flow.whatGoes, id: \.self) { line in
                HStack(alignment: .firstTextBaseline, spacing: 8) {
                    Image(systemName: "xmark.circle.fill").scaledFont(13).foregroundStyle(Theme.errorText)
                        .accessibilityHidden(true)
                    Text(line).scaledFont(15).foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Text(AccountDeletionCopy.stays)
                .scaledFont(14).foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
            if !flow.isGuest {
                Text(AccountDeletionCopy.timing)
                    .scaledFont(14).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if flow.showsSubscriptionNote {
                VStack(alignment: .leading, spacing: 8) {
                    Text(AccountDeletionCopy.subscriptionNote)
                        .scaledFont(14).foregroundStyle(Theme.warningText)
                        .fixedSize(horizontal: false, vertical: true)
                    Button(AccountDeletionCopy.manageSubscription) {
                        Haptics.select()
                        showManageSubscriptions = true
                    }
                    .buttonStyle(.okiriGlass)
                    .accessibilityHint("Opens your App Store subscriptions")
                }
            }
            if flow.needsAppleReauthorization {
                Text(AccountDeletionCopy.appleNote)
                    .scaledFont(14).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
    }

    @ViewBuilder
    private var actions: some View {
        if case .failed = flow.step, let message = flow.statusMessage {
            Text(message)
                .scaledFont(14, weight: .semibold)
                .foregroundStyle(Theme.errorText)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.updatesFrequently)
        }
        Button {
            Haptics.select()
            flow.requestConfirmation()
        } label: {
            HStack(spacing: 8) {
                if flow.isWorking { ProgressView().tint(.white).accessibilityHidden(true) }
                Text(flow.isWorking ? AccountDeletionCopy.working : flow.deleteButton)
            }
        }
        .buttonStyle(PrimaryCapsuleButtonStyle(fill: Theme.error))
        .disabled(flow.isWorking)
        .accessibilityHint(flow.isGuest ? "Deletes your data on this device and on our servers"
                                        : "Deletes your account and its data. Asks you to confirm first.")
    }

    private var doneState: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(flow.statusMessage ?? "")
                .scaledFont(17, weight: .semibold)
                .foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
            if flow.pendingJournalOwner != nil {
                Text("Some speaking journals may still be on this device.")
                    .foregroundStyle(Theme.errorText)
                Button("Retry journal deletion") {
                    Task { await flow.retryJournalDeletion() }
                }
                .buttonStyle(.okiriGlass)
            }
            Button("Done") { finish() }
                .buttonStyle(.okiriPrimary)
        }
    }

    // MARK: Actions

    private func runDeletion() async {
        let journalOwner = store.speakJournalContext.ownerID
        let code = flow.needsAppleReauthorization ? await reauthorizer.authorizationCode() : nil
        await flow.delete(appleCode: code, installId: store.telemetry.installId, transport: transport, journalOwner: journalOwner) {
            cloud?.setUser(nil)
            DeviceDataWipe.afterDeletion(store: store)
        }
        if case .done = flow.step { Haptics.success() } else { Haptics.error() }
    }

    /// Closes the sheet (`onDisappear` ends a deleted account's session).
    private func finish() {
        dismiss()
    }
}
