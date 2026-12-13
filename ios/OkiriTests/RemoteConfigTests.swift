//
//  RemoteConfigTests.swift
//  OkiriTests
//
//  FE-19 (wave 5): the remote config's typed defaults, tolerant decoding, the effective config per distribution
//  channel (store mode forced on App Store builds, the honest identity and no reverse videos in store mode), the
//  device cache and its fail-safe fallbacks, and the store's refresh, persistence and observers. No test writes the
//  shared `RemoteConfigState` (the stores here do not publish), so suites running in parallel never see it change.
//

import Foundation
import Testing
@testable import Okiri

nonisolated final class RemoteReplies: RemoteConfigTransport, @unchecked Sendable {
    private let lock = NSLock()
    private var replies: [Data?]
    private(set) var asked = 0

    init(_ replies: [Data?]) { self.replies = replies }

    func fetch() async -> Data? { next() }

    private func next() -> Data? {
        lock.lock(); defer { lock.unlock() }
        asked += 1
        return replies.isEmpty ? nil : replies.removeFirst()
    }

    var askedCount: Int {
        lock.lock(); defer { lock.unlock() }
        return asked
    }
}

@MainActor
struct RemoteConfigTests {
    private let now = EngineFixtures.now

    private func reply(_ object: [String: Any]) -> Data {
        (try? JSONSerialization.data(withJSONObject: object)) ?? Data()
    }

    private func full(storeMode: Bool = false, kiri: Bool = true, identity: String = "honest", version: Int = 42) -> Data {
        reply([
            "v": 1, "version": version,
            "switches": ["kiri_chat": kiri, "speech": true, "smart_search": true, "news": false, "reverse_videos": true,
                         "captions_overlay": true],
            "storeMode": storeMode, "playerIdentity": identity, "features": ["new_thing": true], "maxAgeSeconds": 600,
        ])
    }

    // MARK: - Defaults

    @Test func theDefaultsKeepEveryFeatureOnAndStoreModeAtTheBuildDefault() {
        let config = RemoteConfig.defaults
        #expect(config.version == 0)
        for name in RemoteSwitch.allCases {
            #expect(config.isOn(name) == name.deviceDefault, "\(name.rawValue)")
            #expect(config.isOn(name), "fail-safe: every kill switch defaults to on (\(name.rawValue))")
        }
        #expect(config.storeMode == Tuning.storeModeDefault)
        #expect(!Tuning.storeModeDefault, "store mode is off for the beta")
        #expect(config.playerIdentity == .honest)
        #expect(config.features.isEmpty && !config.feature("anything") && config.feature("anything", default: true))
        // A switch missing from the dictionary reads as its device default.
        var sparse = config
        sparse.switches = [:]
        #expect(sparse.isOn(.speech))
    }

    // MARK: - Decoding

    @Test func aFullReplyIsRead() throws {
        let config = try #require(RemoteConfigDecoding.decode(full(storeMode: true, kiri: false)))
        #expect(config.version == 42)
        #expect(!config.isOn(.kiriChat) && !config.isOn(.news) && config.isOn(.speech))
        #expect(config.storeMode)
        #expect(config.playerIdentity == .honest)
        #expect(config.feature("new_thing"))
        #expect(config.maxAgeSeconds == 600)
    }

    @Test func anotherVersionOrNotAnObjectIsNotRead() {
        #expect(RemoteConfigDecoding.decode(reply(["v": 2, "storeMode": true])) == nil)
        #expect(RemoteConfigDecoding.decode(reply(["storeMode": true])) == nil, "no version")
        #expect(RemoteConfigDecoding.decode(reply(["v": true])) == nil, "a boolean is not a version")
        #expect(RemoteConfigDecoding.decode(Data("[1,2]".utf8)) == nil)
        #expect(RemoteConfigDecoding.decode(Data("not json".utf8)) == nil)
        #expect(RemoteConfigDecoding.decode(Data()) == nil)
    }

    @Test func wrongTypesAndUnknownKeysKeepTheDefaults() throws {
        let config = try #require(RemoteConfigDecoding.decode(reply([
            "v": 1, "version": "7",
            "switches": ["kiri_chat": 0, "speech": "false", "news": NSNull(), "unknown": false, "smart_search": false],
            "storeMode": 1, "playerIdentity": "spoofed", "features": ["Bad-Name": true, "ok_name": "yes", "fine": false],
            "maxAgeSeconds": 1,
        ])))
        #expect(config.version == 0, "a string is not a version")
        #expect(config.isOn(.kiriChat), "0 is not false")
        #expect(config.isOn(.speech), "\"false\" is not false")
        #expect(config.isOn(.news))
        #expect(!config.isOn(.smartSearch))
        #expect(config.switches["unknown"] == nil)
        #expect(config.storeMode == Tuning.storeModeDefault, "1 never turns store mode on")
        #expect(config.playerIdentity == .honest)
        #expect(config.features == ["fine": false])
        #expect(config.maxAgeSeconds == Tuning.remoteConfigMinRefreshSeconds, "bounded below")
    }

    @Test func featureFlagsAreCapped() throws {
        var flags: [String: Bool] = [:]
        for i in 0..<(Tuning.remoteConfigMaxFeatures + 20) { flags["flag_\(i)"] = true }
        let config = try #require(RemoteConfigDecoding.decode(reply(["v": 1, "features": flags])))
        #expect(config.features.count == Tuning.remoteConfigMaxFeatures)
        #expect(RemoteConfigDecoding.isFeatureName("a_1") && !RemoteConfigDecoding.isFeatureName("1a")
                && !RemoteConfigDecoding.isFeatureName("A") && !RemoteConfigDecoding.isFeatureName(""))
    }

    // MARK: - Effective config

    /// Owner, 11 December 2026: the server switch decides store mode on every channel (the App Store force is off).
    @Test func everyChannelFollowsTheServersStoreMode() {
        #expect(!Tuning.storeModeForcedOnAppStore)
        var off = RemoteConfig.defaults
        off.storeMode = false
        var on = off
        on.storeMode = true
        for channel in [DistributionChannel.appStore, .testFlight, .development, .unknown] {
            #expect(!off.effective(channel: channel).storeMode, "\(channel)")
            #expect(on.effective(channel: channel).storeMode, "switchable remotely without an update: \(channel)")
            #expect(StoreModeResolver.isOn(serverSays: false, channel: channel) == false)
            #expect(StoreModeResolver.isOn(serverSays: true, channel: channel))
        }
        // The force is still there for the day it is switched back on, and only for an App Store build.
        #expect(StoreModeResolver.isOn(serverSays: false, channel: .appStore, forcedOnAppStore: true))
        #expect(!StoreModeResolver.isOn(serverSays: false, channel: .unknown, forcedOnAppStore: true))
        #expect(!StoreModeResolver.isOn(serverSays: false, channel: .appStore, forcedOnAppStore: false))
    }

    @Test func storeModeForcesTheHonestIdentityAndNoReverseVideos() {
        var config = RemoteConfig.defaults
        config.playerIdentity = .legacyOrigin
        #expect(config.effective(channel: .testFlight).playerIdentity == .legacyOrigin, "a rollback outside store mode")
        #expect(config.effective(channel: .testFlight).isOn(.reverseVideos) == RemoteConfig.reverseEnabledInBuild)
        config.storeMode = true
        let store = config.effective(channel: .testFlight)
        #expect(store.playerIdentity == .honest)
        #expect(!store.isOn(.reverseVideos), "reverse subtitles are made from YouTube captions")
        #expect(store.isOn(.kiriChat) && store.isOn(.speech), "the other switches are untouched")
    }

    // MARK: - Cache

    @Test func aCacheEntryIsUsableForItsMaxAgeOnly() {
        let entry = RemoteConfigCacheEntry(config: .defaults, fetchedAt: now)
        #expect(entry.isUsable(now: now))
        #expect(entry.isUsable(now: now.addingTimeInterval(Tuning.remoteConfigCacheMaxAgeDays * 86_400 - 1)))
        #expect(!entry.isUsable(now: now.addingTimeInterval(Tuning.remoteConfigCacheMaxAgeDays * 86_400 + 1)))
        #expect(!entry.isUsable(now: now.addingTimeInterval(-3_600)), "a clock far behind the fetch")
    }

    // MARK: - Store

    @Test func offlineWithNoCacheTheStoreRunsTheDefaults() async {
        let scratch = ScratchDefaults()
        let replies = RemoteReplies([nil])
        let store = RemoteConfigStore(defaults: scratch.defaults, transport: replies, publishes: false, now: now)
        #expect(store.current == RemoteConfig.defaults.effective(channel: .unknown))
        #expect(store.isDue(now: now))
        #expect(await store.refresh(now: now) == false)
        #expect(store.current == RemoteConfig.defaults.effective(channel: .unknown), "a failure changes nothing")
        #expect(store.fetchedAt == nil)
    }

    @Test func anAnswerIsAppliedPersistedAndReadBackOffline() async {
        let scratch = ScratchDefaults()
        var heard: [RemoteConfig] = []
        let store = RemoteConfigStore(defaults: scratch.defaults, transport: RemoteReplies([full(storeMode: true, kiri: false)]),
                                      publishes: false, now: now)
        store.observe { heard.append($0) }
        #expect(await store.refresh(now: now))
        #expect(store.storeMode && !store.isOn(.kiriChat))
        #expect(heard.count == 1 && heard.first?.storeMode == true)
        #expect(!store.isDue(now: now.addingTimeInterval(599)) && store.isDue(now: now.addingTimeInterval(600)))
        // The next launch, offline: the cached answer.
        let offline = RemoteConfigStore(defaults: scratch.defaults, transport: RemoteReplies([nil]), publishes: false,
                                        now: now.addingTimeInterval(86_400))
        #expect(offline.storeMode && !offline.isOn(.kiriChat))
        #expect(offline.received.version == 42)
        // Long after: too old to trust, the defaults again.
        let stale = RemoteConfigStore(defaults: scratch.defaults, transport: RemoteReplies([nil]), publishes: false,
                                      now: now.addingTimeInterval((Tuning.remoteConfigCacheMaxAgeDays + 1) * 86_400))
        #expect(stale.current == RemoteConfig.defaults.effective(channel: .unknown))
    }

    @Test func anUnreadableAnswerKeepsTheLastOneAndAnUnchangedOneIsSilent() async {
        let scratch = ScratchDefaults()
        let store = RemoteConfigStore(defaults: scratch.defaults,
                                      transport: RemoteReplies([full(storeMode: true), Data("{}".utf8), full(storeMode: true)]),
                                      publishes: false, now: now)
        var heard = 0
        store.observe { _ in heard += 1 }
        #expect(await store.refresh(now: now))
        #expect(await store.refresh(now: now, force: true) == false, "another contract: not read")
        #expect(store.storeMode)
        #expect(await store.refresh(now: now.addingTimeInterval(700)))
        #expect(heard == 1, "the same answer again changes nothing")
        #expect(await store.refresh(now: now.addingTimeInterval(710)) == false, "not due")
    }

    @Test func theChannelIsKeptAndNeverSwitchesStoreModeOnByItself() {
        let scratch = ScratchDefaults()
        let store = RemoteConfigStore(defaults: scratch.defaults, transport: RemoteReplies([]), publishes: false, now: now)
        #expect(!store.storeMode)
        var heard: [Bool] = []
        store.observe { heard.append($0.storeMode) }
        store.setChannel(.appStore)
        #expect(!store.storeMode && heard.isEmpty, "an App Store build follows the server's switch")
        store.setChannel(.unknown)
        #expect(store.channel == .appStore, "an unknown answer never replaces a known channel")
        let next = RemoteConfigStore(defaults: scratch.defaults, transport: RemoteReplies([]), publishes: false, now: now)
        #expect(next.channel == .appStore && !next.storeMode, "a kept channel does not bring store mode back")
    }

    /// A cached answer from when the server said store mode was on is only what the app starts with: the first
    /// answer that says off switches it off (and the players are rebuilt through the observer).
    @Test func aStaleCachedStoreModeGivesWayToTheServersAnswer() async {
        let scratch = ScratchDefaults()
        let first = RemoteConfigStore(defaults: scratch.defaults, transport: RemoteReplies([full(storeMode: true)]),
                                      publishes: false, now: now)
        #expect(await first.refresh(now: now) && first.storeMode)
        let next = RemoteConfigStore(defaults: scratch.defaults, transport: RemoteReplies([full(storeMode: false)]),
                                     channel: .appStore, publishes: false, now: now.addingTimeInterval(60))
        #expect(next.storeMode, "the cached answer, until the server is asked")
        var heard: [Bool] = []
        next.observe { heard.append($0.storeMode) }
        #expect(await next.refresh(now: now.addingTimeInterval(61), force: true))
        #expect(!next.storeMode && heard == [false])
        let later = RemoteConfigStore(defaults: scratch.defaults, transport: RemoteReplies([]), publishes: false,
                                      now: now.addingTimeInterval(120))
        #expect(!later.storeMode, "and the cache now holds the newer answer")
    }

    @Test func aTestStoreNeverTouchesTheSharedState() async {
        let before = RemoteConfigState.current
        let scratch = ScratchDefaults()
        let store = RemoteConfigStore(defaults: scratch.defaults, transport: RemoteReplies([full(storeMode: true)]),
                                      publishes: false, now: now)
        _ = await store.refresh(now: now)
        #expect(RemoteConfigState.current == before)
    }

    // MARK: - Request

    @Test func theRequestCarriesOnlyThePublicKey() throws {
        let request = try #require(RemoteConfigRequests.request(base: "https://example.supabase.co/", key: "sb_publishable_x"))
        #expect(request.url?.absoluteString == "https://example.supabase.co/\(Tuning.proxyFunctionsPath)/\(Tuning.remoteConfigFunction)")
        #expect(request.httpMethod == "GET")
        #expect(request.value(forHTTPHeaderField: "apikey") == "sb_publishable_x")
        #expect(request.value(forHTTPHeaderField: "Authorization") == nil, "a publishable key is not a bearer")
        #expect(request.httpBody == nil)
        let legacy = try #require(RemoteConfigRequests.request(base: "https://example.supabase.co", key: "eyJabc"))
        #expect(legacy.value(forHTTPHeaderField: "Authorization") == "Bearer eyJabc")
        #expect(RemoteConfigRequests.request(base: "", key: "k") == nil)
        #expect(RemoteConfigRequests.request(base: "https://example.supabase.co", key: " ") == nil)
    }
}
