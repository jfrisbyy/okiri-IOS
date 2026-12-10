//
//  OkiriApp.swift
//  Okiri
//
//  Created by Rork on June 22, 2026.
//

import Foundation
import SwiftUI
import UIKit

@main
struct OkiriApp: App {
    @State private var auth = AuthManager()
    @State private var store = AppStore()

    init() {
        // RL-1: the notification delegate is set before launch finishes, so a tap that opened the app is seen.
        NotificationScheduler.installDelegate()
#if DEBUG
        // App Store screenshots (ios/tools/screenshots/README.md): an in-memory store with the preview
        // sample record, so the app opens straight on the home with no onboarding and writes nothing.
        if let seeded = ScreenshotSeed.store() { _store = State(initialValue: seeded) }
#endif
    }

    var body: some Scene {
        WindowGroup {
#if DEBUG
            if ProcessInfo.processInfo.arguments.contains("-test-article-reader") {
                NavigationStack { ArticleReaderView(article: Self.readerTestArticle) }
                    .environment(store)
            } else if ProcessInfo.processInfo.arguments.contains("-test-watch-catalogue") {
                WatchView(onClose: {}).environment(store)
            } else if ProcessInfo.processInfo.arguments.contains("-test-smart-search-source-profile") {
                SmartSearchSourceFixtureLauncher()
            } else if ProcessInfo.processInfo.arguments.contains("-test-talk-replay") {
                TalkReplayLaunchView()
            } else if let replay = SpeakArchiveReplayLaunchView.options {
                SpeakArchiveReplayLaunchView(options: replay).environment(auth)
            } else if let entry = SpeakJournalReplayLaunchView.entry {
                SpeakJournalReplayLaunchView(entry: entry).environment(auth)
            } else {
                root
            }
#else
            root
#endif
        }
    }

#if DEBUG
    /// The article fixture for `-test-article-reader`: the bundled preview pieces (ArticlePreviewData).
    private static var readerTestArticle: NewsArticle {
        if ProcessInfo.processInfo.arguments.contains("short") { return ArticlePreviewData.news }
        var article = ArticlePreviewData.discover
        article.images = []
        return article
    }
#endif

    private var root: some View {
        ContentView()
            .environment(auth)
            .environment(store)
            // Task #41: the voice router reads the active language and plan from this store.
            .task { VoiceRoutingState.bind(store) }
            // Warm one YouTube player at launch (the IFrame API loads once), so the
            // feed's first video is as fast as the rest (docs/unavailable-videos.md).
            // FE-19: the cached remote config first (store mode decides the player's
            // parameters), then the server's answer, which rebuilds the players only
            // when store mode or the player identity changed.
            // HQ v1.1: with the rollout context (the telemetry install id; it never leaves the device here).
            .task { await RemoteConfigLaunch.start(language: store.activeLanguageCode, installId: store.telemetry.installId) }
            .onChange(of: store.activeLanguageCode) { _, code in
                RemoteConfigLaunch.languageChanged(code)
            }
            .onReceive(NotificationCenter.default.publisher(for: UIApplication.willEnterForegroundNotification)) { _ in
                let installId = store.telemetry.installId
                Task { await RemoteConfigLaunch.foreground(installId: installId) }
            }
    }
}

#if DEBUG
/// The App Store screenshot run (`-screenshots`, ios/OkiriUITests/AppStoreScreenshotTests.swift).
/// It swaps the app's store for `AppStore.preview`: in memory only (nothing read from or written to
/// this device), the bundled sample words, placed (so no language pick or placement choice), a guest
/// (so no account screens), with practice preferences set (so the onboarding preferences ask stays
/// away). Every other screen keeps its real data source: the feed, glosses and search are the live
/// server's. Compiled out of release builds.
enum ScreenshotSeed {
    static let launchArgument = "-screenshots"

    static var isOn: Bool { ProcessInfo.processInfo.arguments.contains(launchArgument) }

    /// The seeded store for a screenshot run; nil on any other launch.
    static func store() -> AppStore? {
        guard isOn else { return nil }
        let store = AppStore.preview
        store.preferences = .default
        return store
    }
}
#endif
