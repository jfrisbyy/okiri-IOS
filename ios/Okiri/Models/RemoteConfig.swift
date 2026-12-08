//
//  RemoteConfig.swift
//  Okiri
//
//  FE-19 (wave 5): the server-held remote config, the kill switches and the YouTube "store mode" switch (owner,
//  8 December 2026: "YouTube compliance stance"). The `remote-config` function (migration 0032) answers
//
//    {"v": 1, "version", "switches": {kiri_chat, speech, smart_search, news, reverse_videos, captions_overlay},
//     "storeMode", "playerIdentity": "honest"|"legacy_origin", "features": {name: bool}, "maxAgeSeconds"}
//
//  Read tolerantly: a missing or ill-typed value keeps the device default (Tuning MARK "Remote config, kill switches
//  and the YouTube store mode"); an unknown key is ignored; a reply in another contract version is not read at all.
//  Fail-safe: offline with no cache, every kill switch is ON and store mode is the build's default (off for the beta)
//  — a feature is only ever switched off by an answer the app actually received.
//
//  `effective(channel:)` resolves what the app runs: an App Store build is always in store mode
//  (`Tuning.storeModeForcedOnAppStore`); store mode forces the honest player identity and switches reverse videos off
//  (their subtitles are made from YouTube captions). `RemoteConfigState` holds the effective config for code that
//  cannot await the main actor (the feed's compose, the player's page). Pure value types, view-free.
//

import Foundation

/// A kill switch the server can turn off. The raw value is the `remote_config` key.
nonisolated enum RemoteSwitch: String, CaseIterable, Codable, Hashable, Sendable {
    case kiriChat = "kiri_chat"
    case speech
    case smartSearch = "smart_search"
    case news
    case reverseVideos = "reverse_videos"
    case captionsOverlay = "captions_overlay"

    /// The device default (Tuning).
    var deviceDefault: Bool {
        switch self {
        case .kiriChat: return Tuning.remoteDefaultKiriChat
        case .speech: return Tuning.remoteDefaultSpeech
        case .smartSearch: return Tuning.remoteDefaultSmartSearch
        case .news: return Tuning.remoteDefaultNews
        case .reverseVideos: return Tuning.remoteDefaultReverseVideos
        case .captionsOverlay: return Tuning.remoteDefaultCaptionsOverlay
        }
    }
}

/// How the YouTube player names itself (YouTube RMF "API Client Identity").
nonisolated enum YouTubePlayerIdentityMode: String, Codable, Hashable, Sendable {
    /// The app's own origin, `https://<bundle id>`, as page origin, Referer and `origin` (both modes; the default).
    case honest
    /// Rollback for the full experience only (never in store mode): the origin the app used before wave 5.
    case legacyOrigin = "legacy_origin"
}

/// Where this build came from (it decides whether store mode can be switched off).
nonisolated enum DistributionChannel: String, Codable, Hashable, Sendable {
    case development, testFlight, appStore, unknown
}

nonisolated struct RemoteConfig: Equatable, Codable, Sendable {
    /// The server's version (0: the device defaults, never fetched).
    var version: Int
    /// Kill switch states by `RemoteSwitch` raw value; a missing one reads as its device default.
    var switches: [String: Bool]
    var storeMode: Bool
    var playerIdentity: YouTubePlayerIdentityMode
    /// New-feature flags (`feature(_:default:)`).
    var features: [String: Bool]
    /// Seconds before a foreground refresh is due.
    var maxAgeSeconds: Double

    /// The device defaults: every kill switch on, store mode at the build's default, the honest identity.
    static var defaults: RemoteConfig {
        RemoteConfig(version: 0,
                     switches: Dictionary(uniqueKeysWithValues: RemoteSwitch.allCases.map { ($0.rawValue, $0.deviceDefault) }),
                     storeMode: Tuning.storeModeDefault, playerIdentity: .honest, features: [:],
                     maxAgeSeconds: Tuning.remoteConfigDefaultMaxAgeSeconds)
    }

    /// Whether a feature behind a kill switch is on.
    func isOn(_ name: RemoteSwitch) -> Bool { switches[name.rawValue] ?? name.deviceDefault }

    /// A new-feature flag; `fallback` when the server does not name it.
    func feature(_ name: String, default fallback: Bool = false) -> Bool { features[name] ?? fallback }

    /// What the app runs on this channel: store mode forced on App Store builds; store mode means the honest identity
    /// and no reverse videos.
    func effective(channel: DistributionChannel) -> RemoteConfig {
        var resolved = self
        resolved.storeMode = StoreModeResolver.isOn(serverSays: storeMode, channel: channel)
        if resolved.storeMode {
            resolved.playerIdentity = .honest
            resolved.switches[RemoteSwitch.reverseVideos.rawValue] = false
        }
        return resolved
    }
}

nonisolated enum StoreModeResolver {
    /// Store mode as the app runs it: the server's word, except that an App Store build is always in store mode.
    static func isOn(serverSays: Bool, channel: DistributionChannel,
                     forcedOnAppStore: Bool = Tuning.storeModeForcedOnAppStore) -> Bool {
        if forcedOnAppStore && channel == .appStore { return true }
        return serverSays
    }
}

// MARK: - Decoding (tolerant)

nonisolated enum RemoteConfigDecoding {
    /// A feature flag name the app keeps.
    static func isFeatureName(_ name: String) -> Bool {
        guard let first = name.unicodeScalars.first, ("a"..."z").contains(first), name.count <= 64 else { return false }
        return name.unicodeScalars.allSatisfy { ("a"..."z").contains($0) || ("0"..."9").contains($0) || $0 == "_" }
    }

    /// The reply read onto the defaults; nil when it is not a JSON object or names another contract version.
    static func decode(_ data: Data, base: RemoteConfig = .defaults) -> RemoteConfig? {
        guard case .object(let object)? = try? JSONDecoder().decode(RemoteJSON.self, from: data) else { return nil }
        guard let v = object["v"]?.integer, v == Tuning.remoteConfigContractVersion else { return nil }
        var config = base
        if let version = object["version"]?.integer, version >= 0 { config.version = version }
        if case .object(let switches)? = object["switches"] {
            for name in RemoteSwitch.allCases {
                if case .bool(let on)? = switches[name.rawValue] { config.switches[name.rawValue] = on }
            }
        }
        if case .bool(let store)? = object["storeMode"] { config.storeMode = store }
        if case .string(let raw)? = object["playerIdentity"], let mode = YouTubePlayerIdentityMode(rawValue: raw) {
            config.playerIdentity = mode
        }
        if case .object(let features)? = object["features"] {
            var kept: [String: Bool] = [:]
            for name in features.keys.sorted() where kept.count < Tuning.remoteConfigMaxFeatures {
                if isFeatureName(name), case .bool(let on)? = features[name] { kept[name] = on }
            }
            config.features = kept
        }
        if case .number(let seconds)? = object["maxAgeSeconds"], seconds.isFinite, seconds > 0 {
            config.maxAgeSeconds = max(Tuning.remoteConfigMinRefreshSeconds, seconds)
        }
        return config
    }
}

/// Any JSON value, strictly typed: a boolean is never a number and a number never a boolean.
nonisolated enum RemoteJSON: Decodable, Equatable, Sendable {
    case bool(Bool)
    case number(Double)
    case string(String)
    case object([String: RemoteJSON])
    case array([RemoteJSON])
    case null

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if container.decodeNil() { self = .null; return }
        if let value = try? container.decode(Bool.self) { self = .bool(value); return }
        if let value = try? container.decode(Double.self) { self = .number(value); return }
        if let value = try? container.decode(String.self) { self = .string(value); return }
        if let value = try? container.decode([String: RemoteJSON].self) { self = .object(value); return }
        self = .array(try container.decode([RemoteJSON].self))
    }

    /// A whole number (nil for a fraction, a boolean or anything else).
    var integer: Int? {
        guard case .number(let d) = self, d.isFinite, d.rounded() == d, abs(d) < 9_007_199_254_740_992 else { return nil }
        return Int(d)
    }
}

// MARK: - Cache

/// The last answer the app received, as stored on the device.
nonisolated struct RemoteConfigCacheEntry: Codable, Equatable, Sendable {
    var config: RemoteConfig
    var fetchedAt: Date
    /// The build's channel when it was last known (an App Store build stays in store mode while offline).
    var channel: DistributionChannel = .unknown

    /// Whether the entry may still be used offline.
    func isUsable(now: Date, maxAgeDays: Double = Tuning.remoteConfigCacheMaxAgeDays) -> Bool {
        let age = now.timeIntervalSince(fetchedAt)
        return age >= -60 && age <= maxAgeDays * 86_400
    }
}

// MARK: - The effective config, readable anywhere

/// The effective config the app runs, readable without the main actor (the feed's compose, the player page). The
/// `RemoteConfigStore` writes it; tests set it with `set` and put the defaults back with `reset`.
nonisolated final class RemoteConfigState: @unchecked Sendable {
    private static let shared = RemoteConfigState()
    private let lock = NSLock()
    private var value: RemoteConfig = RemoteConfig.defaults.effective(channel: .unknown)

    static var current: RemoteConfig {
        shared.lock.lock()
        defer { shared.lock.unlock() }
        return shared.value
    }

    static func set(_ config: RemoteConfig) {
        shared.lock.lock()
        shared.value = config
        shared.lock.unlock()
    }

    static func reset() { set(RemoteConfig.defaults.effective(channel: .unknown)) }
}
