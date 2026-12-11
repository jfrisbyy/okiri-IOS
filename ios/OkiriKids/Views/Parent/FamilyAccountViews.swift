//
//  FamilyAccountViews.swift
//  OkiriKids
//
//  The family account in the grown-ups area (docs/okiri-kids-spec.md §5.9), behind the parental gate:
//  a parent signs in with a one-time code sent to their email, links this device, makes a code for
//  another device, sees and removes the family's devices, syncs now, signs out, or deletes the family
//  account. A device without a parent can be paired with a code made elsewhere. The section says in
//  plain words what leaves the device once linked (children's details, your settings, daily counts)
//  and that nothing does before.
//

import Foundation
import SwiftUI

/// The row in the grown-ups list.
struct FamilyAccountSection: View {
    let model: KidsAppModel

    private var sync: KidsFamilySyncService { model.sync }

    var body: some View {
        Section {
            NavigationLink {
                FamilyAccountView(model: model)
            } label: {
                LabeledContent {
                    Text(status).foregroundStyle(.secondary)
                } label: {
                    Label("Family account", systemImage: "person.2.badge.key")
                }
            }
            if let problem = sync.problem ?? model.link.lastProblem, sync.isLinked {
                Text(problem)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        } footer: {
            Text(sync.isLinked
                 ? "Children, your settings and daily counts stay in step with your family account at Okiri."
                 : "Optional. Without it, everything stays on this device.")
        }
    }

    private var status: String {
        if sync.isSignedIn { return sync.isDeviceLinked ? "Linked" : "Signed in" }
        if sync.isDeviceLinked { return "Paired" }
        return "Off"
    }
}

/// The whole family account screen.
struct FamilyAccountView: View {
    let model: KidsAppModel

    @State private var signingIn = false
    @State private var pairing = false
    @State private var confirmDeleteFamily = false
    @State private var confirmUnlink = false
    @State private var showCode = false

    private var sync: KidsFamilySyncService { model.sync }

    var body: some View {
        List {
            if sync.isSignedIn {
                signedInSection
                thisDeviceSection
                otherDevicesSection
                syncSection
                dangerSection
            } else if sync.isDeviceLinked {
                pairedSection
                syncSection
            } else {
                startSection
            }
            whatLeavesSection
        }
        .navigationTitle("Family account")
        .sheet(isPresented: $signingIn) {
            ParentSignInSheet(model: model)
        }
        .sheet(isPresented: $pairing) {
            PairWithCodeSheet(model: model)
        }
        .sheet(isPresented: $showCode) {
            PairingCodeSheet(model: model)
        }
        .confirmationDialog("Delete the family account?", isPresented: $confirmDeleteFamily, titleVisibility: .visible) {
            Button("Delete family account and all data", role: .destructive) {
                Task {
                    if await sync.deleteFamilyEverywhere() {
                        model.deleteAllData()
                    }
                }
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Every child, setting, daily count and linked device is removed from Okiri, and everything is removed from this device too. This can't be undone.")
        }
        .confirmationDialog("Unlink this device?", isPresented: $confirmUnlink, titleVisibility: .visible) {
            Button("Unlink", role: .destructive) { sync.unlinkThisDevice() }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("This device stops syncing and forgets this week's downloaded pack. The children and their progress stay on the device.")
        }
        .task {
            if sync.isSignedIn { await sync.refreshDevices() }
        }
    }

    // MARK: Not linked yet

    private var startSection: some View {
        Section {
            Button {
                signingIn = true
            } label: {
                Label("Sign in with your email", systemImage: "envelope")
            }
            Button {
                pairing = true
            } label: {
                Label("Pair with a code from another device", systemImage: "number")
            }
            if let problem = sync.problem {
                Text(problem).font(.footnote).foregroundStyle(.secondary)
            }
        } header: {
            Text("Set up")
        } footer: {
            Text("Sign in once, with a code we email you (no password). Then your children's settings follow them to any linked device, this week's content pack downloads, and you can see minutes and words from any device. Children never sign in.")
        }
    }

    // MARK: Signed in

    private var signedInSection: some View {
        Section("Parent") {
            LabeledContent("Signed in as", value: sync.parentEmail ?? "parent")
            Button("Sign out") {
                Task { await sync.signOut() }
            }
        }
    }

    private var thisDeviceSection: some View {
        Section {
            if sync.isDeviceLinked {
                LabeledContent("This device", value: "Linked")
                Button("Unlink this device", role: .destructive) { confirmUnlink = true }
            } else {
                Button {
                    Task { _ = await sync.linkThisDevice() }
                } label: {
                    Label("Link this device", systemImage: "link")
                }
                .disabled(sync.isBusy)
            }
        } header: {
            Text("This device")
        } footer: {
            Text("A linked device gets this week's content pack and sends the children's daily counts.")
        }
    }

    private var otherDevicesSection: some View {
        Section {
            Button {
                Task {
                    if await sync.makePairingCode() { showCode = true }
                }
            } label: {
                Label("Pair another device", systemImage: "plus.rectangle.on.rectangle")
            }
            .disabled(sync.isBusy)
            ForEach(sync.devices) { d in
                LabeledContent("Device", value: deviceDate(d))
                    .swipeActions {
                        Button("Remove", role: .destructive) {
                            Task { await sync.revoke(d) }
                        }
                    }
            }
            if sync.devices.isEmpty {
                Text("No linked devices yet.").foregroundStyle(.secondary)
            }
        } header: {
            Text("Devices")
        } footer: {
            Text("Each device the family uses, by the day it was linked. Swipe to remove one; it stops syncing at once.")
        }
    }

    private func deviceDate(_ d: KidsServerDevice) -> String {
        let iso = ISO8601DateFormatter()
        iso.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        let date = iso.date(from: d.createdAt) ?? ISO8601DateFormatter().date(from: d.createdAt)
        let linked = date.map { "linked \($0.formatted(date: .abbreviated, time: .omitted))" } ?? "linked"
        if let seen = d.lastSeenOn { return "\(linked), last used \(seen)" }
        return linked
    }

    // MARK: Paired without a parent here

    private var pairedSection: some View {
        Section {
            LabeledContent("This device", value: "Paired with your family")
            Button {
                signingIn = true
            } label: {
                Label("Sign in as the parent here too", systemImage: "envelope")
            }
            Button("Unlink this device", role: .destructive) { confirmUnlink = true }
        } header: {
            Text("This device")
        } footer: {
            Text("Settings made by the parent follow the children here, this week's pack downloads, and daily counts are sent. Signing in here lets you change settings for every device.")
        }
    }

    // MARK: Sync

    private var syncSection: some View {
        Section {
            Button {
                Task { await sync.sync() }
            } label: {
                if sync.isBusy {
                    Label("Syncing…", systemImage: "arrow.triangle.2.circlepath")
                } else {
                    Label("Sync now", systemImage: "arrow.triangle.2.circlepath")
                }
            }
            .disabled(sync.isBusy)
            if let last = model.link.lastSyncAt {
                LabeledContent("Last sync", value: last.formatted(date: .abbreviated, time: .shortened))
            }
            ForEach(model.link.packs.keys.sorted(), id: \.self) { lang in
                if let entry = model.link.packs[lang] {
                    LabeledContent("\(languageName(lang)) pack",
                                   value: "\(entry.revision), until \(entry.expiresAt.formatted(date: .abbreviated, time: .omitted))")
                }
            }
            if let problem = sync.problem ?? model.link.lastProblem {
                Text(problem).font(.footnote).foregroundStyle(.secondary)
            }
        } header: {
            Text("Sync")
        } footer: {
            Text("Syncs when the app opens, at most every 15 minutes. A downloaded pack plays offline for a week; after that the built-in content is used until the next sync.")
        }
    }

    private var dangerSection: some View {
        Section {
            Button("Delete the family account", role: .destructive) { confirmDeleteFamily = true }
        } footer: {
            Text("Removes the family and every child from Okiri, and everything from this device.")
        }
    }

    private var whatLeavesSection: some View {
        Section("What leaves this device") {
            Text(sync.isLinked
                 ? "Each child's nickname, picture, age group and language; your settings for them; and per-day counts (minutes played, words proven, songs learned, stories finished). Nothing else: no words, voice, answers or stickers. It goes to Okiri's own servers only."
                 : "Nothing yet. Once you sign in or pair, only each child's nickname, picture, age group and language, your settings and per-day counts go to Okiri's own servers. Never voice or answers.")
                .font(.callout)
            Link(destination: URL(string: "https://okiri.app/kids/privacy")!) {
                Label("Children's privacy policy", systemImage: "hand.raised")
            }
        }
    }

    private func languageName(_ code: String) -> String {
        Locale(identifier: "en").localizedString(forLanguageCode: code) ?? code
    }
}

// MARK: - Sign in with a one-time email code

struct ParentSignInSheet: View {
    let model: KidsAppModel

    @Environment(\.dismiss) private var dismiss
    @State private var email = ""
    @State private var code = ""
    @State private var linked = false
    @FocusState private var emailFocused: Bool

    private var sync: KidsFamilySyncService { model.sync }

    var body: some View {
        NavigationStack {
            Form {
                if sync.isSignedIn {
                    doneSection
                } else if sync.pendingEmail != nil {
                    codeSection
                } else {
                    emailSection
                }
                if let problem = sync.problem {
                    Section {
                        Text(problem).foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("Parent sign-in")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(sync.isSignedIn ? "Done" : "Cancel") {
                        if !sync.isSignedIn { sync.cancelSignIn() }
                        dismiss()
                    }
                }
            }
            .onAppear { emailFocused = true }
        }
    }

    private var emailSection: some View {
        Section {
            TextField("Your email", text: $email)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .textContentType(.emailAddress)
                .focused($emailFocused)
            Button {
                Task { _ = await sync.sendCode(to: email) }
            } label: {
                if sync.isBusy {
                    Text("Sending…")
                } else {
                    Text("Email me a code")
                }
            }
            .disabled(sync.isBusy || !email.contains("@"))
        } header: {
            Text("Your email")
        } footer: {
            Text("We email you a \(KidsTuning.parentEmailCodeLength)-digit code; there is no password. By signing in you confirm you are the parent or guardian of the children on this device and accept the Okiri Kids notice (okiri.app/kids/privacy): their nickname, picture, age group, language, your settings and daily counts are kept in your family account at Okiri.")
        }
    }

    private var codeSection: some View {
        Section {
            VStack(spacing: 16) {
                ParentDigitDisplay(text: code, length: KidsTuning.parentEmailCodeLength, secure: false)
                ParentDigitKeypad(
                    onDigit: { d in if code.count < KidsTuning.parentEmailCodeLength { code.append(d) } },
                    onDelete: { if !code.isEmpty { code.removeLast() } },
                    onSubmit: verify,
                    canSubmit: code.count == KidsTuning.parentEmailCodeLength && !sync.isBusy)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            Button("Use a different email") {
                sync.cancelSignIn()
                code = ""
            }
        } header: {
            Text("Enter the code we emailed to \(sync.pendingEmail ?? "you")")
        } footer: {
            Text("Codes last a few minutes. Check your spam folder if it hasn't arrived.")
        }
    }

    private var doneSection: some View {
        Section {
            LabeledContent("Signed in as", value: sync.parentEmail ?? "parent")
            LabeledContent("This device", value: sync.isDeviceLinked ? "Linked" : (sync.isBusy ? "Linking…" : "Not linked"))
        } footer: {
            Text(sync.isDeviceLinked
                 ? "Your children's settings now sync, this week's pack downloads, and you can pair other devices from the family account."
                 : "You can link this device from the family account.")
        }
    }

    private func verify() {
        guard code.count == KidsTuning.parentEmailCodeLength else { return }
        Task {
            if await sync.verify(code: code) {
                code = ""
                if !sync.isDeviceLinked, !linked {
                    linked = true
                    _ = await sync.linkThisDevice()
                    sync.syncIfDue(force: true)
                }
            } else {
                code = ""
            }
        }
    }
}

// MARK: - Pair this device with a code from another device

struct PairWithCodeSheet: View {
    let model: KidsAppModel

    @Environment(\.dismiss) private var dismiss
    @State private var code = ""
    @FocusState private var focused: Bool

    private var sync: KidsFamilySyncService { model.sync }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("ABCD-EFGH", text: $code)
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()
                        .font(.title2.monospaced())
                        .focused($focused)
                    Button {
                        Task {
                            if await sync.pair(code: code) {
                                sync.syncIfDue(force: true)
                                dismiss()
                            }
                        }
                    } label: {
                        Text(sync.isBusy ? "Pairing…" : "Pair this device")
                    }
                    .disabled(sync.isBusy || KidsPairingCode.normalize(code) == nil)
                } header: {
                    Text("Pairing code")
                } footer: {
                    Text("On a device where you're signed in, open Grown-ups → Family account → Pair another device and read the code out. It works once and for 10 minutes.")
                }
                if let problem = sync.problem {
                    Section {
                        Text(problem).foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("Pair this device")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
            .onAppear { focused = true }
        }
    }
}

// MARK: - A code for another device

struct PairingCodeSheet: View {
    let model: KidsAppModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                if let made = model.sync.pairingCode {
                    Text("On the other device, open Grown-ups → Family account → Pair with a code, and type:")
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)
                    Text(KidsPairingCode.display(made.code))
                        .font(.system(size: 40, weight: .bold, design: .monospaced))
                        .textSelection(.enabled)
                        .accessibilityLabel(made.code.map(String.init).joined(separator: " "))
                    TimelineView(.periodic(from: .now, by: 1)) { context in
                        let left = Int(made.expiresAt.timeIntervalSince(context.date))
                        Text(left > 0 ? "Works once, for \(left / 60) min \(left % 60) s" : "This code has expired.")
                            .font(.callout)
                            .foregroundStyle(.secondary)
                    }
                } else {
                    Text("No code yet.").foregroundStyle(.secondary)
                }
            }
            .padding()
            .navigationTitle("Pair another device")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
