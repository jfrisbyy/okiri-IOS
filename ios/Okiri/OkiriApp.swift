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
            .task { await RemoteConfigLaunch.start(language: store.activeLanguageCode) }
            .onChange(of: store.activeLanguageCode) { _, code in
                RemoteConfigLaunch.languageChanged(code)
            }
            .onReceive(NotificationCenter.default.publisher(for: UIApplication.willEnterForegroundNotification)) { _ in
                Task { await RemoteConfigLaunch.foreground() }
            }
    }
}
