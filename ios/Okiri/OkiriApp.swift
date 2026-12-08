//
//  OkiriApp.swift
//  Okiri
//
//  Created by Rork on June 22, 2026.
//

import SwiftUI

@main
struct OkiriApp: App {
    @State private var auth = AuthManager()
    @State private var store = AppStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(auth)
                .environment(store)
                // Warm one YouTube player at launch (the IFrame API loads once), so the
                // feed's first video is as fast as the rest (docs/unavailable-videos.md).
                .task { YouTubePlayerPool.shared.warmUp() }
        }
    }
}
