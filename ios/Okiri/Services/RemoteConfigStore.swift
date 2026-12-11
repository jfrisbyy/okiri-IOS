//
//  RemoteConfigStore.swift
//  Okiri
//
//  FE-19 (wave 5): fetches the remote config at launch and on foreground, caches the last answer on the device and
//  publishes the effective config (`RemoteConfig.effective(channel:)`) to the views (observable) and to
//  `RemoteConfigState` (the feed's compose, the player page). Offline: the cached answer while it is younger than
//  `Tuning.remoteConfigCacheMaxAgeDays`, else the device defaults (every kill switch on). A failed or unreadable
//  reply never changes anything. Observers (`observe`) hear every change of the effective config: the player pool
//  rebuilds its pages when store mode or the player identity changes.
//  HQ v1.1: the store also keeps the rollout context (install id, app, active language) that `RemoteConfigLaunch`
//  sets; `isOn(_:language:)`, `feature(_:language:default:)` and `resolved(language:)` apply the rollout rules.
//
//  The request carries only the public project key: nothing about the learner or the install.
//

import Foundation
import Observation

// MARK: - Transport

nonisolated protocol RemoteConfigTransport: Sendable {
    /// The reply body (a 200), or nil on any failure (offline, a timeout, an error status, no project).
    func fetch() async -> Data?
}

nonisolated enum RemoteConfigRequests {
    /// `<base>/remote-config` with the public key (`apikey`, and as the bearer when it is a legacy JWT key).
    static func request(base: String, key: String, timeout: Double = Tuning.remoteConfigTimeoutSeconds) -> URLRequest? {
        let trimmedKey = key.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedBase = base.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedKey.isEmpty, !trimmedBase.isEmpty, URL(string: trimmedBase)?.host != nil else { return nil }
        let root = trimmedBase.hasSuffix("/") ? String(trimmedBase.dropLast()) : trimmedBase
        guard let url = URL(string: "\(root)/\(Tuning.proxyFunctionsPath)/\(Tuning.remoteConfigFunction)") else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = timeout
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue(trimmedKey, forHTTPHeaderField: "apikey")
        if trimmedKey.hasPrefix("eyJ") { request.setValue("Bearer \(trimmedKey)", forHTTPHeaderField: "Authorization") }
        return request
    }
}

nonisolated struct LiveRemoteConfigTransport: RemoteConfigTransport {
    func fetch() async -> Data? {
        guard let request = RemoteConfigRequests.request(base: OkiriBackend.url,
                                                         key: OkiriBackend.key) else { return nil }
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse, http.statusCode == 200 else { return nil }
            return data
        } catch {
            return nil
        }
    }
}

/// No server (tests, previews).
nonisolated struct OfflineRemoteConfigTransport: RemoteConfigTransport {
    func fetch() async -> Data? { nil }
}

// MARK: - Store

@MainActor
@Observable
final class RemoteConfigStore {
    static let defaultsKey = "ff.remoteConfig.v1"
    /// The build's last known channel (kept apart from the answer: it is known before any fetch).
    static let channelKey = "ff.distributionChannel.v1"
    static let shared = RemoteConfigStore(defaults: .standard, transport: LiveRemoteConfigTransport())

    /// What the app runs (the server's answer, resolved for this build's channel).
    private(set) var current: RemoteConfig
    /// The server's answer as received (or the defaults).
    private(set) var received: RemoteConfig
    /// When the answer in use was fetched (nil: the defaults).
    private(set) var fetchedAt: Date?
    private(set) var channel: DistributionChannel

    @ObservationIgnored private let defaults: UserDefaults?
    @ObservationIgnored private let transport: any RemoteConfigTransport
    @ObservationIgnored private var inFlight = false
    @ObservationIgnored private var observers: [(RemoteConfig) -> Void] = []
    /// Whether this store writes `RemoteConfigState` (the shared one does; test stores need not).
    @ObservationIgnored private let publishes: Bool

    init(defaults: UserDefaults?, transport: any RemoteConfigTransport, channel: DistributionChannel = .unknown,
         publishes: Bool = true, now: Date = Date()) {
        self.defaults = defaults
        self.transport = transport
        self.publishes = publishes
        var start = RemoteConfig.defaults
        var startChannel = channel
        if startChannel == .unknown, let raw = defaults?.string(forKey: Self.channelKey),
           let saved = DistributionChannel(rawValue: raw) {
            startChannel = saved
        }
        var startFetched: Date? = nil
        if let data = defaults?.data(forKey: Self.defaultsKey),
           let entry = try? JSONDecoder().decode(RemoteConfigCacheEntry.self, from: data) {
            if entry.isUsable(now: now) {
                start = entry.config
                startFetched = entry.fetchedAt
            }
        }
        received = start
        fetchedAt = startFetched
        self.channel = startChannel
        current = start.effective(channel: startChannel)
        if publishes { RemoteConfigState.set(current) }
    }

    /// Whether a kill switch's feature is on (the switch alone).
    func isOn(_ name: RemoteSwitch) -> Bool { current.isOn(name) }

    // MARK: Rollouts (HQ v1.1)

    /// This install, app and active language, for the rollout rules (nil: not set yet; an unknown install is used).
    private(set) var rolloutContext: RolloutContext?

    /// Sets the rollout context (and, for the shared store, `RemoteConfigState`'s, for code off the main actor).
    func setRolloutContext(_ context: RolloutContext) {
        guard context != rolloutContext else { return }
        rolloutContext = context
        if publishes { RemoteConfigState.setContext(context) }
    }

    /// The active language changed: the rollout context follows (nothing before a context is set).
    func setRolloutLanguage(_ code: String) {
        guard let rolloutContext else { return }
        setRolloutContext(rolloutContext.with(language: code))
    }

    /// The context for a language (nil: the context's own).
    func rolloutContext(for language: String?) -> RolloutContext {
        guard let rolloutContext else { return RolloutContext(language: language, installId: "") }
        return rolloutContext.with(language: language)
    }

    /// A kill switch with its rollout (`language` nil: the context's). Never on when the switch is off.
    func isOn(_ name: RemoteSwitch, language: String?) -> Bool {
        current.isOn(name, context: rolloutContext(for: language))
    }

    /// A feature flag with its rollout (`language` nil: the context's).
    func feature(_ name: String, language: String?, default fallback: Bool = false) -> Bool {
        current.feature(name, context: rolloutContext(for: language), default: fallback)
    }

    /// What the app runs with the rollouts applied for a language (`language` nil: the context's).
    func resolved(language: String?) -> RemoteConfig {
        current.resolved(for: rolloutContext(for: language))
    }

    /// Store mode as the app runs it.
    var storeMode: Bool { current.storeMode }

    /// Called with the effective config after every change (not for an answer that changes nothing).
    func observe(_ handler: @escaping (RemoteConfig) -> Void) { observers.append(handler) }

    /// The build's channel, once known (an App Store build goes into store mode at once and stays there offline).
    func setChannel(_ channel: DistributionChannel) {
        guard channel != .unknown, channel != self.channel else { return }
        self.channel = channel
        defaults?.set(channel.rawValue, forKey: Self.channelKey)
        publish()
    }

    /// Whether a refresh is due: never fetched, or the answer is older than its max age (bounded below).
    func isDue(now: Date) -> Bool {
        guard let fetchedAt else { return true }
        let age = now.timeIntervalSince(fetchedAt)
        return age < 0 || age >= max(Tuning.remoteConfigMinRefreshSeconds, received.maxAgeSeconds)
    }

    /// Asks the server (when due, or always with `force`). Returns true when an answer was applied.
    @discardableResult
    func refresh(now: Date = Date(), force: Bool = false) async -> Bool {
        guard !inFlight, force || isDue(now: now) else { return false }
        inFlight = true
        defer { inFlight = false }
        guard let data = await transport.fetch(), let config = RemoteConfigDecoding.decode(data) else { return false }
        apply(config, fetchedAt: now)
        return true
    }

    /// Takes an answer (tests and previews may call it directly).
    func apply(_ config: RemoteConfig, fetchedAt: Date) {
        received = config
        self.fetchedAt = fetchedAt
        publish()
        persist()
    }

    private func publish() {
        let next = received.effective(channel: channel)
        guard next != current else { return }
        current = next
        if publishes { RemoteConfigState.set(next) }
        for observer in observers { observer(next) }
    }

    private func persist() {
        guard let fetchedAt else { return }
        let entry = RemoteConfigCacheEntry(config: received, fetchedAt: fetchedAt)
        if let data = try? JSONEncoder().encode(entry) { defaults?.set(data, forKey: Self.defaultsKey) }
    }
}
