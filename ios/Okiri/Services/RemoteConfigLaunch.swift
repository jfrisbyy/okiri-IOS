//
//  RemoteConfigLaunch.swift
//  Okiri
//
//  FE-19 (wave 5): the app-side wiring of the remote config (not in the Linux engine harness: it uses StoreKit).
//   • At launch: the cached config is already in effect (`RemoteConfigStore.shared` reads it on first use); the
//     player pool takes its parameters (store mode, identity, the learner's language for YouTube's captions) and
//     warms one player; the build's channel is detected (an App Store build is always in store mode); then the
//     server is asked. A changed answer rebuilds the players only when their parameters change.
//   • On a language switch: YouTube's caption language follows (store mode only).
//   • On foreground: the server is asked again when the answer is older than its max age.
//

import Foundation
import StoreKit

@MainActor
enum RemoteConfigLaunch {
    private static var started = false

    static func start(language: String) async {
        guard !started else { return }
        started = true
        let store = RemoteConfigStore.shared
        let pool = YouTubePlayerPool.shared
        pool.configure(config: store.current, captionLanguage: language)
        pool.warmUp()
        store.observe { config in
            YouTubePlayerPool.shared.configure(config: config, captionLanguage: nil)
        }
        store.setChannel(await DistributionChannelProbe.detect())
        await store.refresh(force: true)
    }

    static func languageChanged(_ code: String) {
        YouTubePlayerPool.shared.configure(config: RemoteConfigStore.shared.current, captionLanguage: code)
    }

    static func foreground() async {
        await RemoteConfigStore.shared.refresh()
    }
}

/// Where this build came from: a development build, TestFlight (StoreKit's sandbox) or the App Store (production).
enum DistributionChannelProbe {
    static func detect() async -> DistributionChannel {
        #if DEBUG
        return .development
        #else
        guard let result = try? await AppTransaction.shared else { return .unknown }
        let transaction: AppTransaction
        switch result {
        case .verified(let value): transaction = value
        case .unverified(let value, _): transaction = value
        }
        switch transaction.environment {
        case .production: return .appStore
        case .sandbox: return .testFlight
        case .xcode: return .development
        default: return .unknown
        }
        #endif
    }
}
