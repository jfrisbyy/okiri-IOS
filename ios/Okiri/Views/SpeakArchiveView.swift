import AVFoundation
import Foundation
import SwiftUI

private struct SpeakArchiveEnvironmentKey: EnvironmentKey {
    static let defaultValue = SpeakArchive.shared
}

extension EnvironmentValues {
    var speakArchive: SpeakArchive {
        get { self[SpeakArchiveEnvironmentKey.self] }
        set { self[SpeakArchiveEnvironmentKey.self] = newValue }
    }
}

/// An archive opened from a personal profile for its active target.
struct SpeakArchiveView: View {
    let ownerID: String
    let language: String
    @Environment(AppStore.self) private var store
    @Environment(\.speakArchive) private var archive
    @Environment(\.dismiss) private var dismiss
    @State private var entries: [SpeakArchiveEntry]?
    @State private var failure = false

    private var mayRead: Bool {
        let context = store.speakJournalContext
        return context.ownerID == ownerID && context.targetLanguage == language
    }

    var body: some View {
        NavigationStack {
            List {
                if mayRead, let entries {
                    if entries.isEmpty {
                        Text("Finished speaking journals appear here.")
                            .foregroundStyle(.secondary)
                            .accessibilityIdentifier("speak-archive-empty")
                    }
                    ForEach(entries, id: \.key) { entry in
                        NavigationLink(value: entry.key) {
                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Text(entry.session.startedAt, format: .dateTime.month().day().year())
                                    if entry.starred { Image(systemName: "star.fill").accessibilityLabel("Starred") }
                                }
                                Text(summary(for: entry)).font(.subheadline).foregroundStyle(.secondary)
                            }
                        }
                        .accessibilityIdentifier("speak-archive-entry")
                        .swipeActions(allowsFullSwipe: false) {
                            Button("Delete", role: .destructive) { Task { await delete(entry.key) } }
                        }
                    }
                } else if mayRead && !failure {
                    ProgressView()
                }
            }
            .navigationTitle("Your voice")
            .navigationDestination(for: SpeakArchiveKey.self) { key in
                SpeakArchiveDetail(key: key)
            }
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .task {
                await refresh()
                guard mayRead, !Task.isCancelled else { return }
                try? await archive.thin(ownerID: ownerID, language: language) { source, destination, seconds in
                    try await SpeakJournalRecording.highlight(source: source, destination: destination, seconds: seconds)
                }
                await refresh()
            }
            .refreshable { await refresh() }
        }
        .onChange(of: mayRead) { _, allowed in
            if !allowed { dismiss() }
        }
        .alert("Couldn’t update your journals", isPresented: $failure) {
            Button("OK", role: .cancel) {}
        }
    }

    private func summary(for entry: SpeakArchiveEntry) -> String {
        if entry.recap.state == .shell { return "Recap pending" }
        if entry.recap.state == .analysisFailed { return "Recap incomplete" }
        return "\(entry.recap.stats.targetWords) target-language words"
    }

    private func refresh() async {
        guard mayRead else { return }
        do {
            let snapshot = try await archive.entries(ownerID: ownerID, language: language)
            if mayRead { entries = snapshot }
        } catch {
            failure = true
        }
    }

    private func delete(_ key: SpeakArchiveKey) async {
        guard mayRead else { return }
        do {
            try await archive.delete(key: key)
            await refresh()
        } catch {
            failure = true
        }
    }
}

private struct SpeakArchiveDetail: View {
    let key: SpeakArchiveKey
    @Environment(AppStore.self) private var store
    @Environment(\.speakArchive) private var archive
    @State private var entry: SpeakArchiveEntry?
    @State private var player: AVAudioPlayer?
    @State private var playbackTask: Task<Void, Never>?
    @State private var error: String?
    @State private var retrying = false

    private var mayRead: Bool {
        let context = store.speakJournalContext
        return context.ownerID == key.ownerID && context.targetLanguage == key.language
    }

    var body: some View {
        List {
            if mayRead, let entry {
                Section {
                    if let recording = entry.recording {
                        Button(player == nil ? (recording == .highlight ? "Play highlight" : "Play recording") : "Stop playback",
                               systemImage: player == nil ? "play.fill" : "stop.fill") {
                            Task { await togglePlayback() }
                        }
                    }
                    Button(entry.starred ? "Remove star" : "Star journal",
                           systemImage: entry.starred ? "star.fill" : "star") {
                        Task { await star(!entry.starred) }
                    }
                }
                Section("Recap") {
                    Text("\(entry.recap.stats.targetWords) target-language words")
                    if entry.recap.state == .shell { Text("Your full recap is pending.").foregroundStyle(.secondary) }
                    if entry.recap.state == .analysisFailed { Text("Your full recap is incomplete.").foregroundStyle(.secondary) }
                    if entry.recap.state == .lowQuality { Text("It was hard to hear you clearly this time.").foregroundStyle(.secondary) }
                    if canRetry(entry) {
                        Button(retrying ? "Finishing recap…" : "Retry recap") {
                            Task { await retry(entry) }
                        }
                        .disabled(retrying)
                    }
                    ForEach(Array(entry.recap.everything.enumerated()), id: \.offset) { _, item in
                        VStack(alignment: .leading, spacing: 4) {
                            if let said = item.said { Text(said).foregroundStyle(.secondary) }
                            if let better = item.better { Text(better) }
                            if let meaning = item.meaning { Text(meaning).font(.subheadline) }
                        }
                    }
                }
                if !entry.session.words.isEmpty {
                    Section("Transcript") {
                        Text(entry.session.words.map(\.text).joined(separator: " "))
                            .textSelection(.enabled)
                            .accessibilityIdentifier("speak-archive-transcript")
                    }
                }
            }
            if let error { Text(error).foregroundStyle(.secondary) }
        }
        .navigationTitle(entry?.session.startedAt.formatted(date: .abbreviated, time: .omitted) ?? "Journal")
        .navigationBarTitleDisplayMode(.inline)
        .task { await refresh() }
        .refreshable { await refresh() }
        .onDisappear { stopPlayback() }
        .onChange(of: mayRead) { _, allowed in
            if !allowed { stopPlayback() }
        }
    }

    private func refresh() async {
        guard mayRead else { return }
        do {
            let saved = try await archive.entry(for: key)
            if mayRead { entry = saved }
        } catch {
            self.error = "Couldn’t open this journal."
        }
    }

    private func canRetry(_ entry: SpeakArchiveEntry) -> Bool {
        let context = store.speakJournalContext
        return mayRead && context.accountID != nil && context.processingConsent != nil
            && (entry.recap.state == .shell || entry.recap.state == .analysisFailed)
            && !entry.session.words.isEmpty
    }

    private func retry(_ entry: SpeakArchiveEntry) async {
        let pinned = store.speakJournalContext
        guard canRetry(entry), let accountID = pinned.accountID, !retrying else { return }
        retrying = true
        error = nil
        defer { retrying = false }
        do {
            let updated = try await archive.retryAnalysis(key: key, generation: entry.generation,
                                                                     accountID: accountID) { [store] in
                await MainActor.run {
                    let current = store.speakJournalContext
                    return current.hasSameAuthorization(as: pinned) && current.processingConsent != nil
                }
            }
            guard mayRead else { return }
            if let updated {
                store.recordJournalEvidence(updated, authorizedBy: pinned, current: store.speakJournalContext)
            }
            await refresh()
            if updated == nil, self.entry?.recap.state != .full { error = "Couldn’t finish this recap. Try again later." }
        } catch {
            self.error = "Couldn’t finish this recap. Try again later."
        }
    }

    private func star(_ starred: Bool) async {
        guard mayRead else { return }
        do {
            try await archive.setStarred(starred, key: key)
            await refresh()
        } catch SpeakArchive.ArchiveError.starLimit {
            self.error = "You can star up to \(SpeakArchiveRetention.maximumStars) journals."
        } catch {
            self.error = "Couldn’t update this journal."
        }
    }

    private func togglePlayback() async {
        if player != nil {
            stopPlayback()
            return
        }
        guard mayRead else { return }
        do {
            guard let url = try await archive.recordingURL(for: key), mayRead, !Task.isCancelled else { return }
            let next = try AVAudioPlayer(contentsOf: url)
            guard next.play() else { throw PlaybackError.unavailable }
            player = next
            playbackTask = Task {
                while next.isPlaying && !Task.isCancelled {
                    try? await Task.sleep(for: .milliseconds(200))
                }
                if !Task.isCancelled { stopPlayback() }
            }
        } catch {
            self.error = "Couldn’t play this recording."
        }
    }

    private func stopPlayback() {
        playbackTask?.cancel()
        playbackTask = nil
        player?.stop()
        player = nil
    }

    private enum PlaybackError: Error { case unavailable }
}
