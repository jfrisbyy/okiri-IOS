//
//  RemoteConfigLaunch.swift
//  Okiri
//
//  FE-19 (wave 5): the app-side wiring of the remote config (not in the Linux engine harness: it uses StoreKit).
//   • At launch: the cached config is already in effect (`RemoteConfigStore.shared` reads it on first use); the
//     player pool takes its parameters (store mode, identity, the learner's language for YouTube's captions) and
//     warms one player; the server is asked; then the build's channel is detected (kept for the day an App Store
//     build is forced into store mode again: `Tuning.storeModeForcedOnAppStore`, off since 11 December 2026). A
//     changed answer rebuilds the players only when their parameters change.
//   • On a language switch: YouTube's caption language follows (store mode only), and so does the rollout context.
//   • On foreground: the server is asked again when the answer is older than its max age.
//   • HQ v1.1: the rollout context (the telemetry install id, this app, the active language) is set at launch and on
//     foreground (the install id changes when a guest deletes their data), before the server is asked.
//

import Foundation
import StoreKit

@MainActor
enum RemoteConfigLaunch {
    private static var started = false

    static func start(language: String, installId: String) async {
        guard !started else { return }
        started = true
        let store = RemoteConfigStore.shared
        store.setRolloutContext(RolloutContext(language: language, installId: installId))
        let pool = YouTubePlayerPool.shared
        pool.configure(config: store.current, captionLanguage: language)
        pool.warmUp()
        store.observe { config in
            YouTubePlayerPool.shared.configure(config: config, captionLanguage: nil)
        }
        // The server is asked first: its answer decides store mode on every channel, and a cached answer from an
        // earlier day (store mode on, say) must not stay in force while StoreKit is asked where the build came from.
        await store.refresh(force: true)
        store.setChannel(await DistributionChannelProbe.detect())
    }

    static func languageChanged(_ code: String) {
        RemoteConfigStore.shared.setRolloutLanguage(code)
        YouTubePlayerPool.shared.configure(config: RemoteConfigStore.shared.current, captionLanguage: code)
    }

    static func foreground(installId: String) async {
        let store = RemoteConfigStore.shared
        if let context = store.rolloutContext, context.installId != installId {
            store.setRolloutContext(RolloutContext(app: context.app, language: context.language, installId: installId))
        }
        await store.refresh()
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
