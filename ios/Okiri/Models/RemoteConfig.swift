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
//  Offline with no cache, start with the device defaults and apply the same build restrictions as a live reply.
//
//  `effective(channel:)` resolves what the app runs: store mode is the server's word on every channel (an App Store
//  build is forced into it only while `Tuning.storeModeForcedOnAppStore` is on; it is off since 11 December 2026);
//  store mode forces the honest player identity and switches reverse videos off
//  (their subtitles are made from YouTube captions). `RemoteConfigState` holds the effective config for code that
//  cannot await the main actor (the feed's compose, the player's page). Pure value types, view-free.
//
//  HQ v1.1 (docs/okiri-hq-v11.md §1): the reply may carry `"rollouts": {name: {on, pct, apps?, langs?}}`. Each rule is
//  read on its own (an invalid one is dropped, the rest kept; at most 100) and evaluated per install, app and language
//  (`RolloutContext`, FNV-1a bucket). A rollout only narrows a kill switch (`isOn(_:context:)`), decides a feature
//  flag when it names one (`feature(_:context:default:)`), and never touches store mode or the player identity.
//  `isOn(_:)` and `feature(_:default:)` still read the switches and flags alone; `resolved(for:)` bakes the rules in.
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
    /// HQ v1.1 rollout rules by name (docs/okiri-hq-v11.md §1). Absent from caches written before v1.1: read as none.
    var rollouts: [String: RolloutRule] = [:]

    enum CodingKeys: String, CodingKey {
        case version, switches, storeMode, playerIdentity, features, maxAgeSeconds, rollouts
    }

    /// The device defaults: every kill switch on, store mode at the build's default, the honest identity.
    static var defaults: RemoteConfig {
        RemoteConfig(version: 0,
                     switches: Dictionary(uniqueKeysWithValues: RemoteSwitch.allCases.map { ($0.rawValue, $0.deviceDefault) }),
                     storeMode: Tuning.storeModeDefault, playerIdentity: .honest, features: [:],
                     maxAgeSeconds: Tuning.remoteConfigDefaultMaxAgeSeconds)
    }

    /// Whether a feature behind a kill switch is on (the switch alone; rollouts are read by `isOn(_:context:)`).
    func isOn(_ name: RemoteSwitch) -> Bool { switches[name.rawValue] ?? name.deviceDefault }

    /// A new-feature flag; `fallback` when the server does not name it (rollouts are read by `feature(_:context:default:)`).
    func feature(_ name: String, default fallback: Bool = false) -> Bool { features[name] ?? fallback }

    // MARK: Rollouts

    /// The rollout rule's answer for this install, app and language; nil when no rule names it (the caller's own
    /// value stands). `store_mode` and `player_identity` are never rollout-able.
    func rollout(_ name: String, context: RolloutContext) -> Bool? {
        guard !RemoteConfigDecoding.notRolloutable.contains(name), let rule = rollouts[name] else { return nil }
        return rule.evaluate(name: name, context: context)
    }

    /// A kill switch with its rollout: the switch AND the rule (when one exists). A rollout only narrows a switch.
    func isOn(_ name: RemoteSwitch, context: RolloutContext) -> Bool {
        isOn(name) && (rollout(name.rawValue, context: context) ?? true)
    }

    /// A feature flag with its rollout: the rule decides when one exists, else `features[name]`, else `fallback`.
    func feature(_ name: String, context: RolloutContext, default fallback: Bool = false) -> Bool {
        rollout(name, context: context) ?? feature(name, default: fallback)
    }

    /// This config with every rollout applied for one context, so code that reads `isOn(_:)` / `feature(_:default:)`
    /// (the feed's kill switches, the voice switches) sees the rollouts. The result holds no rules any more: resolving
    /// it again changes nothing. With no rules it is this config unchanged.
    func resolved(for context: RolloutContext) -> RemoteConfig {
        guard !rollouts.isEmpty else { return self }
        var resolved = self
        for (name, rule) in rollouts where !RemoteConfigDecoding.notRolloutable.contains(name) {
            let on = rule.evaluate(name: name, context: context)
            if let kill = RemoteSwitch(rawValue: name) { resolved.switches[name] = isOn(kill) && on }
            resolved.features[name] = on
        }
        resolved.rollouts = [:]
        return resolved
    }

    /// G09: test the full subtitle pipeline on a development build before enabling it for distribution.
    /// A cached server response or a 100% rollout cannot lift a build restriction.
    #if DEBUG
    static let reverseEnabledInBuild = true
    #else
    static let reverseEnabledInBuild = false
    #endif

    func effective(channel: DistributionChannel, reverseEnabledInBuild: Bool = Self.reverseEnabledInBuild) -> RemoteConfig {
        var resolved = self
        resolved.storeMode = StoreModeResolver.isOn(serverSays: storeMode, channel: channel)
        if resolved.storeMode { resolved.playerIdentity = .honest }
        if resolved.storeMode || !reverseEnabledInBuild {
            resolved.switches[RemoteSwitch.reverseVideos.rawValue] = false
        }
        return resolved
    }
}

nonisolated extension RemoteConfig {
    /// Written by hand only so that a cache from before HQ v1.1 (no `rollouts` key) still reads: every other key
    /// stays required, as before.
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        version = try c.decode(Int.self, forKey: .version)
        switches = try c.decode([String: Bool].self, forKey: .switches)
        storeMode = try c.decode(Bool.self, forKey: .storeMode)
        playerIdentity = try c.decode(YouTubePlayerIdentityMode.self, forKey: .playerIdentity)
        features = try c.decode([String: Bool].self, forKey: .features)
        maxAgeSeconds = try c.decode(Double.self, forKey: .maxAgeSeconds)
        rollouts = try c.decodeIfPresent([String: RolloutRule].self, forKey: .rollouts) ?? [:]
    }
}

// MARK: - Rollouts (HQ v1.1, docs/okiri-hq-v11.md §1)

/// The app a rollout context names (a rule's `apps` keys).
nonisolated enum AppKind: String, CaseIterable, Codable, Hashable, Sendable {
    case okiri, kids
}

/// An app or language override inside a rule: at least one of the two (checked when read from the wire).
nonisolated struct RolloutOverride: Equatable, Codable, Sendable {
    var on: Bool?
    var pct: Int?

    init(on: Bool? = nil, pct: Int? = nil) {
        self.on = on
        self.pct = pct
    }
}

/// One rollout rule: `{on, pct, apps?, langs?}`.
nonisolated struct RolloutRule: Equatable, Codable, Sendable {
    var on: Bool
    var pct: Int
    var apps: [String: RolloutOverride]
    var langs: [String: RolloutOverride]

    init(on: Bool, pct: Int, apps: [String: RolloutOverride] = [:], langs: [String: RolloutOverride] = [:]) {
        self.on = on
        self.pct = pct
        self.apps = apps
        self.langs = langs
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        on = try c.decode(Bool.self, forKey: .on)
        pct = try c.decode(Int.self, forKey: .pct)
        apps = try c.decodeIfPresent([String: RolloutOverride].self, forKey: .apps) ?? [:]
        langs = try c.decodeIfPresent([String: RolloutOverride].self, forKey: .langs) ?? [:]
    }

    /// The contract's evaluation: off when the rule is off or the app or language override says off; else the
    /// install's bucket against the most specific percentage (language, then app, then the rule).
    func evaluate(name: String, context: RolloutContext) -> Bool {
        guard on else { return false }
        let app = apps[context.app.rawValue]
        let language = context.language.flatMap { langs[$0] }
        if app?.on == false || language?.on == false { return false }
        let percent = language?.pct ?? app?.pct ?? pct
        return RolloutBucket.bucket(name: name, installId: context.installId) < percent
    }
}

/// Who is asking: the app, the target language and the install (the telemetry install id; never a user id).
nonisolated struct RolloutContext: Equatable, Hashable, Sendable {
    var app: AppKind
    /// The language code in the rule's form (`fr`, `pt-BR`, `zh-Hant`), or nil.
    var language: String?
    var installId: String

    init(app: AppKind = Tuning.remoteConfigRolloutApp, language: String?, installId: String) {
        self.app = app
        self.language = Self.canonicalLanguage(language)
        self.installId = installId
    }

    /// The same context for another language (nil keeps this one's).
    func with(language code: String?) -> RolloutContext {
        guard let code else { return self }
        return RolloutContext(app: app, language: code, installId: installId)
    }

    /// The app's code in the rules' BCP 47 casing: `pt-br`/`pt_BR` → `pt-BR`, `zh-hant` → `zh-Hant`, `FR` → `fr`.
    /// Blank → nil.
    static func canonicalLanguage(_ code: String?) -> String? {
        guard let trimmed = code?.trimmingCharacters(in: .whitespacesAndNewlines), !trimmed.isEmpty else { return nil }
        let parts = trimmed.replacingOccurrences(of: "_", with: "-").split(separator: "-", omittingEmptySubsequences: false)
        var out = [parts[0].lowercased()]
        for part in parts.dropFirst() {
            switch part.count {
            case 2: out.append(part.uppercased())
            case 4: out.append(part.prefix(1).uppercased() + part.dropFirst().lowercased())
            default: out.append(String(part))
            }
        }
        return out.joined(separator: "-")
    }
}

/// The install's bucket for a rule: FNV-1a 32 of UTF-8 `name:installId`, mod 100 (the server's vectors check it).
nonisolated enum RolloutBucket {
    static func fnv1a32(_ text: String) -> UInt32 {
        var hash: UInt32 = 2_166_136_261
        for byte in text.utf8 {
            hash ^= UInt32(byte)
            hash = hash &* 16_777_619
        }
        return hash
    }

    /// 0…99.
    static func bucket(name: String, installId: String) -> Int {
        Int(fnv1a32(name + ":" + installId) % 100)
    }
}

nonisolated enum StoreModeResolver {
    /// Store mode as the app runs it: the server's word on every channel (an unknown one included). Only while
    /// `Tuning.storeModeForcedOnAppStore` is on does an App Store build stay in store mode whatever the server says.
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
        if case .object(let rules)? = object["rollouts"] { config.rollouts = rollouts(rules) }
        return config
    }

    // MARK: Rollouts

    /// Rule names the app never reads as rollouts (refused by `hq_rollouts_valid` too).
    static let notRolloutable: Set<String> = ["store_mode", "player_identity"]

    /// The valid rules, read one by one (an invalid rule is dropped, the rest kept), at most
    /// `Tuning.remoteConfigMaxRollouts` of them in name order.
    static func rollouts(_ rules: [String: RemoteJSON]) -> [String: RolloutRule] {
        var kept: [String: RolloutRule] = [:]
        for name in rules.keys.sorted() where kept.count < Tuning.remoteConfigMaxRollouts {
            guard isFeatureName(name), !notRolloutable.contains(name), let raw = rules[name],
                  let rule = rolloutRule(raw) else { continue }
            kept[name] = rule
        }
        return kept
    }

    /// One rule exactly as `hq_rollouts_valid` accepts it: `on` (boolean) and `pct` (integer 0…100) required;
    /// optional `apps` (keys `okiri`/`kids`) and `langs` (at most 60 language keys) of overrides; no other keys.
    static func rolloutRule(_ value: RemoteJSON) -> RolloutRule? {
        guard case .object(let object) = value,
              Set(object.keys).isSubset(of: ["on", "pct", "apps", "langs"]),
              case .bool(let on)? = object["on"],
              let pct = object["pct"].flatMap(percent) else { return nil }
        var rule = RolloutRule(on: on, pct: pct)
        if let raw = object["apps"] {
            guard case .object(let apps) = raw else { return nil }
            for (key, value) in apps {
                guard AppKind(rawValue: key) != nil, let override = rolloutOverride(value) else { return nil }
                rule.apps[key] = override
            }
        }
        if let raw = object["langs"] {
            guard case .object(let langs) = raw, langs.count <= Tuning.remoteConfigMaxRolloutLanguages else { return nil }
            for (key, value) in langs {
                guard isRolloutLanguage(key), let override = rolloutOverride(value) else { return nil }
                rule.langs[key] = override
            }
        }
        return rule
    }

    /// An override: optional `on` (boolean) and `pct` (integer 0…100), at least one, no other keys.
    static func rolloutOverride(_ value: RemoteJSON) -> RolloutOverride? {
        guard case .object(let object) = value, !object.isEmpty,
              Set(object.keys).isSubset(of: ["on", "pct"]) else { return nil }
        var override = RolloutOverride()
        if let raw = object["on"] {
            guard case .bool(let on) = raw else { return nil }
            override.on = on
        }
        if let raw = object["pct"] {
            guard let pct = percent(raw) else { return nil }
            override.pct = pct
        }
        return override
    }

    /// A language key: `^[a-z]{2,3}(-[A-Z]{2}|-[A-Z][a-z]{3})?$`.
    static func isRolloutLanguage(_ key: String) -> Bool {
        let parts = key.split(separator: "-", omittingEmptySubsequences: false)
        guard parts.count == 1 || parts.count == 2 else { return false }
        let lower = ("a"..."z") as ClosedRange<Unicode.Scalar>, upper = ("A"..."Z") as ClosedRange<Unicode.Scalar>
        let base = parts[0].unicodeScalars
        guard (2...3).contains(base.count), base.allSatisfy({ lower.contains($0) }) else { return false }
        guard parts.count == 2 else { return true }
        let region = Array(parts[1].unicodeScalars)
        if region.count == 2 { return region.allSatisfy { upper.contains($0) } }
        if region.count == 4 { return upper.contains(region[0]) && region.dropFirst().allSatisfy { lower.contains($0) } }
        return false
    }

    /// An integer 0…100 (a fraction, a boolean or a string is not one).
    private static func percent(_ value: RemoteJSON) -> Int? {
        guard let n = value.integer, (0...100).contains(n) else { return nil }
        return n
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

    /// Whether the entry may still be used offline.
    func isUsable(now: Date, maxAgeDays: Double = Tuning.remoteConfigCacheMaxAgeDays) -> Bool {
        let age = now.timeIntervalSince(fetchedAt)
        return age >= -60 && age <= maxAgeDays * 86_400
    }
}

// MARK: - The effective config, readable anywhere

/// The effective config the app runs, readable without the main actor (the feed's compose, the player page). The
/// `RemoteConfigStore` writes it; tests set it with `set` and put the defaults back with `reset`.
///
/// HQ v1.1: it also holds the rollout context (this install, this app, the active language), set at launch by
/// `RemoteConfigLaunch`. `current` stays the config without rollouts applied; `isOn(_:language:)`,
/// `feature(_:language:default:)` and `resolved(language:)` apply them (a nil language means the context's). Before a
/// context is set the rules are read with an empty install id. A test may make its own instance instead of the shared one.
nonisolated final class RemoteConfigState: @unchecked Sendable {
    private static let shared = RemoteConfigState()
    private let lock = NSLock()
    private var value: RemoteConfig = RemoteConfig.defaults.effective(channel: .unknown)
    private var rolloutContext: RolloutContext?

    init() {}

    // MARK: Instance

    var config: RemoteConfig {
        lock.lock()
        defer { lock.unlock() }
        return value
    }

    func store(_ config: RemoteConfig) {
        lock.lock()
        value = config
        lock.unlock()
    }

    func setContext(_ context: RolloutContext?) {
        lock.lock()
        rolloutContext = context
        lock.unlock()
    }

    /// The context for a language (nil: the context's own); before any context, an unknown install.
    func context(language: String? = nil) -> RolloutContext {
        lock.lock()
        let saved = rolloutContext
        lock.unlock()
        guard let saved else { return RolloutContext(language: language, installId: "") }
        return saved.with(language: language)
    }

    func isOn(_ name: RemoteSwitch, language: String? = nil) -> Bool {
        config.isOn(name, context: context(language: language))
    }

    func feature(_ name: String, language: String? = nil, default fallback: Bool = false) -> Bool {
        config.feature(name, context: context(language: language), default: fallback)
    }

    func resolved(language: String? = nil) -> RemoteConfig {
        config.resolved(for: context(language: language))
    }

    // MARK: The shared state

    static var current: RemoteConfig { shared.config }

    static func set(_ config: RemoteConfig) { shared.store(config) }

    static func reset() {
        shared.store(RemoteConfig.defaults.effective(channel: .unknown))
        shared.setContext(nil)
    }

    /// The rollout context (this install, this app, the active language).
    static func setContext(_ context: RolloutContext?) { shared.setContext(context) }

    static func context(language: String? = nil) -> RolloutContext { shared.context(language: language) }

    /// A kill switch with its rollout for the context (`language` nil: the context's).
    static func isOn(_ name: RemoteSwitch, language: String? = nil) -> Bool { shared.isOn(name, language: language) }

    /// A feature flag with its rollout for the context (`language` nil: the context's).
    static func feature(_ name: String, language: String? = nil, default fallback: Bool = false) -> Bool {
        shared.feature(name, language: language, default: fallback)
    }

    /// The current config with the rollouts applied for the context (for code that reads a whole `RemoteConfig`).
    static func resolved(language: String? = nil) -> RemoteConfig { shared.resolved(language: language) }
}
