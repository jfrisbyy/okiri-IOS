//
//  AIReportSheet.swift
//  Okiri
//
//  "Report this reply" (docs/app-store-submission-kit.md §10.2, package AS-2): a long-press on a Kiri or scene
//  reply offers it (`AIReportMenuItem`); the sheet asks why, and sends the reply's text only if the learner
//  ticks "Include the message". The body and the call are `AIReport` (view-free, tested).
//

import SwiftUI

struct AIReportSheet: View {
    @Environment(\.dismiss) private var dismiss
    let language: String
    let surface: AIReportSurface
    let reply: String

    @State private var reason: AIReportReason = .unsafe
    @State private var includeMessage = false
    @State private var sending = false
    @State private var outcome: String? = nil

    var body: some View {
        NavigationStack {
            Form {
                Section(AIReportCopy.prompt) {
                    Picker(AIReportCopy.prompt, selection: $reason) {
                        ForEach(AIReportReason.allCases) { r in Text(r.label).tag(r) }
                    }
                    .pickerStyle(.inline)
                    .labelsHidden()
                }
                Section {
                    Toggle(AIReportCopy.includeMessage, isOn: $includeMessage).tint(Theme.primary)
                } footer: {
                    Text(AIReportCopy.includeFooter)
                }
                if let outcome {
                    Section { Text(outcome).foregroundStyle(Theme.textSecondary) }
                }
            }
            .scrollContentBackground(.hidden)
            .background(AuraBackground())
            .navigationTitle(AIReportCopy.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(AIReportCopy.send) { Task { await send() } }
                        .disabled(sending || outcome == AIReportCopy.sent)
                }
            }
        }
    }

    private func send() async {
        sending = true
        let ok = await AIReportClient.send(AIReport(language: language, surface: surface, reason: reason,
                                                    reply: reply, includeMessage: includeMessage))
        sending = false
        outcome = ok ? AIReportCopy.sent : AIReportCopy.failed
        if ok {
            Haptics.success()
            try? await Task.sleep(for: .seconds(1))
            dismiss()
        } else {
            Haptics.error()
        }
    }
}

/// The long-press menu item on a Kiri or scene reply.
struct AIReportMenuItem: View {
    let action: () -> Void

    var body: some View {
        Button(role: .destructive, action: action) {
            Label(AIReportCopy.menuItem, systemImage: "flag")
        }
    }
}
