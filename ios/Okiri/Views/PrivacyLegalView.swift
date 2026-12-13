//
//  PrivacyLegalView.swift
//  Okiri
//
//  Profile → Settings → "Privacy and legal" (docs/app-store-submission-kit.md §4.6, §7 Y1, packages AS-2 and
//  AS-3). Privacy: the AI services consent as a toggle (turning it off means Kiri, scenes, the translator and
//  speaking practice ask again before anything is sent). Legal: Okiri's Privacy Policy and Terms, YouTube's
//  Terms of Service, Google's Privacy Policy, support, and the app version. Every link is one tap from here,
//  two from Profile. Links open in Safari (never an in-app browser: kit §3.3). Also the agreement line the
//  first screen shows (`LegalAgreementFooter`). The copy and URLs are view-free (`LegalLinks`, `AIConsentCopy`).
//

import SwiftUI

struct PrivacyLegalView: View {
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL
    @State private var choices = PrivacyStore.shared.consents
    @State private var sendingWithdrawal = false
    @State private var confirmedWithdrawalFor: String?
    @State private var recordingDeletionOwner: String?
    @State private var recordingDeletionFailed = false

    private enum Layout {
        static let gutter: CGFloat = 20
        static let cardRadius: CGFloat = 24
        static let rowIcon: CGFloat = 34
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Space.section) {
                    privacySection
                    legalSection
                }
                .padding(.horizontal, Layout.gutter)
                .padding(.vertical, Space.lg)
            }
            .background(AuraBackground())
            .navigationTitle("Privacy and legal")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .task(id: store.lastSignedInUserId) {
            confirmedWithdrawalFor = nil
            choices = PrivacyStore.shared.consents
            await sendPendingWithdrawal()
        }
        .onChange(of: AIConsentCenter.shared.grants) { _, _ in
            confirmedWithdrawalFor = nil
            choices = PrivacyStore.shared.consents
        }
        .confirmationDialog("Delete all private speaking journals?", isPresented: Binding(
            get: { recordingDeletionOwner != nil },
            set: { if !$0 { recordingDeletionOwner = nil } }
        ), titleVisibility: .visible) {
            Button("Delete journals", role: .destructive) {
                guard let owner = recordingDeletionOwner, owner == store.speakJournalContext.ownerID else { return }
                Task {
                    do { try await SpeakArchive.shared.deleteAll(ownerID: owner) }
                    catch { recordingDeletionFailed = true }
                }
            }
        } message: {
            Text("This removes your journal recordings, transcripts and recaps from this device.")
        }
        .alert("Couldn’t delete your journals", isPresented: $recordingDeletionFailed) {
            Button("OK", role: .cancel) {}
        }
    }

    // MARK: Privacy

    private var aiAllowed: Bool { choices.permitsAI(for: store.lastSignedInUserId) }

    private var ownsChoice: Bool {
        guard let account = store.lastSignedInUserId?.lowercased() else { return false }
        return (choices.aiConsentOwner ?? choices.aiConsentRecordedFor) == account
    }

    private var aiStatus: String {
        if store.isGuest { return AIConsentCopy.settingsGuestFooter }
        return aiAllowed ? AIConsentCopy.settingsOnFooter : AIConsentCopy.settingsOffFooter
    }

    private var privacySection: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            SectionHeader(title: "Privacy")
            VStack(alignment: .leading, spacing: 10) {
                Toggle(isOn: Binding(get: { aiAllowed }, set: setAI)) {
                    Text(AIConsentCopy.settingsToggle)
                        .scaledFont(16, weight: .semibold)
                        .foregroundStyle(Theme.text)
                }
                .tint(Theme.primary)
                .disabled(store.isGuest)
                Text(aiStatus)
                    .scaledFont(13)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                if ownsChoice, choices.pendingAIWithdrawal {
                    Text("AI is off on this device. Connect and retry before signing out so we can update your account.")
                        .scaledFont(13)
                        .foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                    Button("Retry withdrawal") { Task { await sendPendingWithdrawal() } }
                        .disabled(sendingWithdrawal)
                } else if !store.isGuest, !aiAllowed, let account = store.lastSignedInUserId {
                    if confirmedWithdrawalFor == account {
                        Text("AI permission withdrawn for this account.")
                    } else {
                        Button("Withdraw AI permission across devices") { setAI(false) }
                            .disabled(sendingWithdrawal)
                    }
                }
                Divider()
                Text(AIConsentCopy.journalStorage)
                    .scaledFont(13)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                Button("Delete all journal recordings", role: .destructive) {
                    recordingDeletionOwner = store.speakJournalContext.ownerID
                }
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        }
    }

    private func setAI(_ on: Bool) {
        guard let account = store.lastSignedInUserId else { return }
        Haptics.select()
        if on {
            AIConsentCenter.shared.consentNeeded(accountID: account)
        } else {
            guard !store.isGuest else { return }
            PrivacyStore.shared.withdrawAI(for: account)
            choices = PrivacyStore.shared.consents
            Task { await sendPendingWithdrawal() }
        }
    }

    private func sendPendingWithdrawal() async {
        guard let account = store.lastSignedInUserId, choices.pendingAIWithdrawal, !sendingWithdrawal else { return }
        sendingWithdrawal = true
        await AIConsentSync.flushPendingWithdrawal(accountID: account)
        sendingWithdrawal = false
        choices = PrivacyStore.shared.consents
        if store.lastSignedInUserId == account, ownsChoice, !choices.pendingAIWithdrawal, choices.aiConsent == nil {
            confirmedWithdrawalFor = account
        }
    }

    // MARK: Legal

    private var legalSection: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            SectionHeader(title: "Legal")
            VStack(spacing: 0) {
                ForEach(Array(LegalLinks.all.enumerated()), id: \.element.id) { index, link in
                    if index > 0 { divider }
                    linkRow(link)
                }
                divider
                HStack {
                    Text("Version").scaledFont(16, weight: .semibold).foregroundStyle(Theme.text)
                    Spacer()
                    Text(LegalLinks.versionLine()).scaledFont(14).foregroundStyle(Theme.textSecondary)
                        .textSelection(.enabled)
                }
                .padding(.horizontal, Space.lg)
                .padding(.vertical, 14)
                .accessibilityElement(children: .combine)
            }
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        }
    }

    private var divider: some View {
        Rectangle().fill(Theme.border).frame(height: 0.5).padding(.leading, Space.lg)
    }

    private func linkRow(_ link: LegalLink) -> some View {
        Button {
            Haptics.select()
            openURL(link.url)
        } label: {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(link.title).scaledFont(16, weight: .semibold).foregroundStyle(Theme.text)
                    Text(link.subtitle).scaledFont(13).foregroundStyle(Theme.textSecondary)
                }
                Spacer(minLength: 0)
                Image(systemName: "arrow.up.right").scaledFont(13, weight: .semibold).foregroundStyle(Theme.textMuted)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, Space.lg)
            .padding(.vertical, 12)
            .frame(minHeight: Theme.minimumHitTarget)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityHint("Opens in Safari")
    }
}

/// The first screen's agreement line (YouTube Developer Policies III.A.1/2): Okiri's Terms and Privacy Policy,
/// YouTube's Terms and Google's Privacy Policy, each a link. Choosing a language is the "continue" it names.
struct LegalAgreementFooter: View {
    var body: some View {
        Text(.init(LegalLinks.agreementMarkdown))
            .scaledFont(12)
            .foregroundStyle(Theme.textSecondary)
            .tint(Theme.primaryText)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .fixedSize(horizontal: false, vertical: true)
            .accessibilityLabel(LegalLinks.agreementSpoken)
    }
}
