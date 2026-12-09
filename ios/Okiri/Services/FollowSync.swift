//
//  FollowSync.swift
//  Okiri
//
//  FE-22: the follow list's account copy and the follow sheet's channel check.
//
//  The `follows` Edge Function (`backend/supabase/functions/follows`, wire v1, the
//  shared fixture `Fixtures/follows/sync_v1.json`):
//   • sync: the device pushes the changes the account has not confirmed (or none, to
//     pull) and gets the whole list for the language back, tombstones included; the
//     same merge runs on both sides (newest change wins, an unfollow wins a tie);
//   • check: before following a channel, is it a channel in this target language, or
//     another language's creator? Then the sheet offers the creator's linked channel in
//     the target language (owner-curated) or the channel's topics instead.
//
//  Guests keep their follows on the device (they still travel in every candidate
//  request); the first sync after an account exists pushes them up. Any failure
//  leaves the list as it is on the device and is retried on the next change or the
//  next time the feed opens. Follows are private: nothing here is shown to anyone
//  else or sent to YouTube.
//
//  `FollowStore` is the observable owner (one per `AppStore`, FE-22 block): views
//  read and change follows through it; the feed reads it per compose and request.
//

import Foundation
import Observation

// MARK: - Wire (v1)

nonisolated struct FollowWireEntry: Codable, Hashable, Sendable {
    let kind: String
    let ref: String
    let label: String
    let createdAt: String
    let updatedAt: String
    let removed: Bool
}

nonisolated struct FollowSyncRequest: Codable, Hashable, Sendable {
    let v: Int
    let language: String
    let action: String
    let entries: [FollowWireEntry]
}

nonisolated struct FollowCheckRequest: Codable, Hashable, Sendable {
    let v: Int
    let language: String
    let action: String
    let channelId: String
}

nonisolated struct FollowRejection: Codable, Hashable, Sendable {
    let kind: String
    let ref: String
    let reason: String
}

nonisolated struct FollowSyncResponse: Codable, Hashable, Sendable {
    let v: Int
    let language: String
    let entries: [FollowWireEntry]
    let rejected: [FollowRejection]?
    let max: Int?
}

/// The follow sheet's answer about a channel (`_shared/follows.ts` ChannelCheck).
nonisolated struct FollowChannelCheck: Codable, Hashable, Sendable {
    nonisolated struct Linked: Codable, Hashable, Sendable {
        let channelId: String
        let title: String?
    }

    let channelId: String
    /// "target", "other_language", "unavailable" or "unknown".
    let status: String
    let channelLanguage: String?
    let linked: Linked?
    let topics: [Int]
}

nonisolated struct FollowCheckResponse: Codable, Hashable, Sendable {
    let v: Int
    let language: String
    let check: FollowChannelCheck
}

// MARK: - Rules (pure)

nonisolated enum FollowSync {
    static var wireVersion: Int { Tuning.followSyncWireVersion }

    /// The push for one language: every change the account has not confirmed (none = a pull).
    static func syncRequest(language code: String, changes: [FollowEntry]) -> FollowSyncRequest {
        FollowSyncRequest(v: wireVersion, language: code, action: "sync", entries: changes.map(wire))
    }

    static func checkRequest(language code: String, channelId: String) -> FollowCheckRequest? {
        guard FollowList.isValid(kind: .channel, ref: channelId) else { return nil }
        return FollowCheckRequest(v: wireVersion, language: code, action: "check", channelId: channelId)
    }

    static func wire(_ e: FollowEntry) -> FollowWireEntry {
        FollowWireEntry(kind: e.kind.rawValue, ref: e.ref, label: e.label, createdAt: iso(e.createdAt),
                        updatedAt: iso(e.updatedAt), removed: e.removed)
    }

    /// Wire entries as follows; an entry of an unknown kind, a malformed ref or an
    /// unreadable date is skipped.
    static func entries(_ wire: [FollowWireEntry]) -> [FollowEntry] {
        wire.compactMap { w in
            guard let kind = FeedFollowHandle.Kind(rawValue: w.kind), FollowList.isValid(kind: kind, ref: w.ref),
                  let created = date(w.createdAt), let updated = date(w.updatedAt) else { return nil }
            return FollowEntry(kind: kind, ref: w.ref, label: FollowList.cleanLabel(w.label),
                               createdAt: min(created, updated), updatedAt: updated, removed: w.removed)
        }
    }

    /// Whether an answer is the one asked for.
    static func matches(_ reply: FollowSyncResponse, language code: String) -> Bool {
        reply.v == wireVersion && reply.language == code
    }

    /// The keys of the changes the account refused (not pushed again).
    static func rejectedKeys(_ reply: FollowSyncResponse) -> Set<String> {
        Set((reply.rejected ?? []).compactMap { r in
            FeedFollowHandle.Kind(rawValue: r.kind).map { FollowList.key($0, r.ref) }
        })
    }

    static func iso(_ date: Date) -> String {
        fractionalFormatter().string(from: date)
    }

    static func date(_ text: String) -> Date? {
        fractionalFormatter().date(from: text) ?? ISO8601DateFormatter().date(from: text)
    }

    /// The account clock has millisecond precision, as does the v1 wire.
    static func canonicalTimestamp(_ date: Date) -> Date {
        let formatter = fractionalFormatter()
        return formatter.date(from: formatter.string(from: date)) ?? date
    }

    private static func fractionalFormatter() -> ISO8601DateFormatter {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return formatter
    }
}

// MARK: - The follow sheet (other-language channels)

/// What the follow sheet offers for a channel (build plan §2.13): follow it; or, for a
/// creator in another language, their linked channel in the target language (when the
/// owner has linked one) or the channel's topics instead.
nonisolated enum FollowSheetPlan: Hashable, Sendable {
    case follow(FeedFollowHandle)
    case otherLanguage(linked: FeedFollowHandle?, topics: [FeedFollowHandle])
    case unavailable(topics: [FeedFollowHandle])

    /// The plan for following `handle`, from the server's check (nil: no answer, a guest,
    /// or not a channel; then simply follow it). Topic labels come from `tree`.
    static func plan(for handle: FeedFollowHandle, check: FollowChannelCheck?, tree: FeedTopicTree) -> FollowSheetPlan {
        guard handle.kind == .channel, let check, check.channelId == handle.ref else { return .follow(handle) }
        let topics = check.topics.compactMap { id -> FeedFollowHandle? in
            guard tree.isTaste(id), let label = tree.label(of: id) else { return nil }
            return FeedFollowHandle(kind: .topic, ref: String(id), label: label)
        }
        switch check.status {
        case "other_language":
            let linked = check.linked.flatMap { l -> FeedFollowHandle? in
                guard FollowList.isValid(kind: .channel, ref: l.channelId), l.channelId != handle.ref else { return nil }
                return FeedFollowHandle(kind: .channel, ref: l.channelId, label: l.title ?? handle.label)
            }
            return .otherLanguage(linked: linked, topics: topics)
        case "unavailable":
            return .unavailable(topics: topics)
        default:
            return .follow(handle)
        }
    }

    /// English UI copy for the sheet's explanation; nil when the plan is a plain follow.
    func message(channel: String, languageName: String) -> String? {
        switch self {
        case .follow:
            return nil
        case .otherLanguage(let linked, _):
            return linked == nil
                ? "\(channel) has no \(languageName) videos. Follow its topics instead?"
                : "\(channel) posts in another language. Follow their \(languageName) channel instead?"
        case .unavailable:
            return "\(channel) isn't available on Okiri. Follow its topics instead?"
        }
    }
}

// MARK: - Transport

nonisolated protocol FollowSyncTransport: Sendable {
    /// The account's answer, or nil on any failure (signed out, offline, a timeout, an error).
    func sync(_ request: FollowSyncRequest) async -> FollowSyncResponse?
    func check(_ request: FollowCheckRequest) async -> FollowCheckResponse?
    func sync(_ request: FollowSyncRequest, accountID: String?) async -> FollowSyncResponse?
    func check(_ request: FollowCheckRequest, accountID: String?) async -> FollowCheckResponse?
}

nonisolated extension FollowSyncTransport {
    func sync(_ request: FollowSyncRequest, accountID: String?) async -> FollowSyncResponse? {
        await sync(request)
    }

    func check(_ request: FollowCheckRequest, accountID: String?) async -> FollowCheckResponse? {
        await check(request)
    }
}

nonisolated struct SupabaseFollowSyncTransport: FollowSyncTransport {
    var timeoutSeconds: Double = Tuning.followSyncTimeoutSeconds

    func sync(_ request: FollowSyncRequest) async -> FollowSyncResponse? {
        await sync(request, accountID: nil)
    }

    func check(_ request: FollowCheckRequest) async -> FollowCheckResponse? {
        await check(request, accountID: nil)
    }

    func sync(_ request: FollowSyncRequest, accountID: String?) async -> FollowSyncResponse? {
        await invoke(request, accountID: accountID)
    }

    func check(_ request: FollowCheckRequest, accountID: String?) async -> FollowCheckResponse? {
        await invoke(request, accountID: accountID)
    }

    private func invoke<Body: Encodable & Sendable, Reply: Decodable & Sendable>(
        _ body: Body, accountID: String?
    ) async -> Reply? {
        guard ProxyClient.isAvailable, let url = ProxyClient.functionURL(Tuning.followSyncFunction),
              let body = try? JSONEncoder().encode(body) else { return nil }
        var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: timeoutSeconds)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = body
        guard let signed = await ProxyClient.authorized(request, expectedUserID: accountID) else { return nil }
        return await PoolTimeout.race(seconds: timeoutSeconds, timedOut: nil) {
            guard let (data, response) = try? await URLSession.shared.data(for: signed),
                  (response as? HTTPURLResponse)?.statusCode == 200 else { return nil }
            return try? JSONDecoder().decode(Reply.self, from: data)
        }
    }
}

/// No account copy (tests, previews).
nonisolated struct OfflineFollowSyncTransport: FollowSyncTransport {
    func sync(_ request: FollowSyncRequest) async -> FollowSyncResponse? { nil }
    func check(_ request: FollowCheckRequest) async -> FollowCheckResponse? { nil }
}

// MARK: - Store

/// Every target language's follow list, persisted on the device and synced with the
/// account. Observable: a view showing a Follow button or the Following list updates
/// when a follow changes anywhere.
@Observable
final class FollowStore {
    /// Defaults key of every language's list (`LanguageKeyed<FollowList>`).
    static let defaultsKey = "ff.follows.v1"

    /// Every language's list.
    private(set) var lists: LanguageKeyed<FollowList>
    /// Bumped on every change (cheap to observe).
    private(set) var revision: Int = 0

    @ObservationIgnored private let defaults: UserDefaults?
    @ObservationIgnored private let transport: any FollowSyncTransport
    @ObservationIgnored private let isSignedIn: () -> Bool
    @ObservationIgnored private let accountID: () -> String?
    @ObservationIgnored private let allowsPersonalScope: (FeedTasteScope) -> Bool
    @ObservationIgnored private var recordID = UUID()
    @ObservationIgnored private var inFlight: [String: UUID] = [:]
    @ObservationIgnored private var pushTasks: [String: Task<Void, Never>] = [:]
    /// Seconds between the last change and its push (tests set 0 or call `sync` directly).
    @ObservationIgnored var debounceSeconds: Double = Tuning.followSyncDebounceSeconds

    init(defaults: UserDefaults?, transport: any FollowSyncTransport = SupabaseFollowSyncTransport(),
         isSignedIn: @escaping () -> Bool, accountID: @escaping () -> String? = { nil },
         allowsPersonalScope: @escaping (FeedTasteScope) -> Bool = { _ in false }) {
        self.defaults = defaults
        self.transport = transport
        self.isSignedIn = isSignedIn
        self.accountID = accountID
        self.allowsPersonalScope = allowsPersonalScope
        if let data = defaults?.data(forKey: Self.defaultsKey),
           var decoded = try? JSONDecoder().decode(LanguageKeyed<FollowList>.self, from: data) {
            for code in decoded.languageCodes { decoded[code]?.normalizeStoredTimestamps() }
            lists = decoded
        } else {
            lists = LanguageKeyed()
        }
    }

    // MARK: Reading

    func list(language code: String) -> FollowList { lists[code] ?? FollowList() }

    func list(scope: FeedTasteScope) -> FollowList {
        guard scope.context == .personal, allowsPersonalScope(scope) else { return .empty }
        return list(language: scope.targetLanguageCode)
    }

    func isFollowing(_ handle: FeedFollowHandle, language code: String) -> Bool {
        list(language: code).isFollowing(handle)
    }

    // MARK: Changing

    @discardableResult
    func follow(_ handle: FeedFollowHandle, scope: FeedTasteScope, now: Date = Date()) -> FollowOutcome {
        guard scope.context == .personal, allowsPersonalScope(scope) else { return .invalid }
        return follow(handle, language: scope.targetLanguageCode, now: now)
    }

    @discardableResult
    func unfollow(_ handle: FeedFollowHandle, scope: FeedTasteScope, now: Date = Date()) -> Bool {
        guard scope.context == .personal, allowsPersonalScope(scope) else { return false }
        return unfollow(handle, language: scope.targetLanguageCode, now: now)
    }

    @discardableResult
    func follow(_ handle: FeedFollowHandle, language code: String, now: Date = Date()) -> FollowOutcome {
        var l = list(language: code)
        let outcome = l.follow(handle, at: now)
        guard outcome == .followed else { return outcome }
        store(l, language: code)
        schedulePush(language: code)
        return outcome
    }

    @discardableResult
    func unfollow(_ handle: FeedFollowHandle, language code: String, now: Date = Date()) -> Bool {
        var l = list(language: code)
        guard l.unfollow(handle.kind, handle.ref, at: now) else { return false }
        store(l, language: code)
        schedulePush(language: code)
        return true
    }

    /// Everything forgotten (a reset, a sign-out, another learner taking over).
    func reset() {
        for task in pushTasks.values { task.cancel() }
        pushTasks = [:]
        recordID = UUID()
        inFlight = [:]
        lists = LanguageKeyed()
        revision += 1
        defaults?.removeObject(forKey: Self.defaultsKey)
    }

    // MARK: Account sync

    /// Push this language's changes after `debounceSeconds` (one push for taps in a row).
    func schedulePush(language code: String) {
        guard isSignedIn() else { return }
        pushTasks[code]?.cancel()
        let delay = max(0, debounceSeconds)
        pushTasks[code] = Task { [weak self] in
            if delay > 0 { try? await Task.sleep(nanoseconds: UInt64(delay * 1_000_000_000)) }
            guard !Task.isCancelled else { return }
            _ = await self?.sync(language: code)
        }
    }

    /// Pull (and push any pending changes) when the account has not been asked for
    /// `Tuning.followSyncMinIntervalSeconds`, or when changes wait. The feed calls it on open.
    func syncIfDue(language code: String, now: Date = Date()) {
        guard isSignedIn() else { return }
        let l = list(language: code)
        let stale = l.lastSyncedAt.map { now.timeIntervalSince($0) >= Tuning.followSyncMinIntervalSeconds } ?? true
        guard stale || !l.pendingChanges.isEmpty else { return }
        let recordID = self.recordID
        Task { [weak self] in
            guard let self, self.recordID == recordID else { return }
            _ = await self.sync(language: code, now: now)
        }
    }

    /// One round trip for `code`: push the unconfirmed changes, merge the account's list.
    /// True when the account answered.
    @discardableResult
    func sync(language code: String, now: Date = Date()) async -> Bool {
        guard isSignedIn(), inFlight[code] == nil else { return false }
        let recordID = self.recordID
        inFlight[code] = recordID
        defer {
            if inFlight[code] == recordID { inFlight[code] = nil }
        }
        let owner = accountID()
        let sent = list(language: code).pendingChanges
        let request = FollowSync.syncRequest(language: code, changes: sent)
        guard let reply = await transport.sync(request, accountID: owner),
              self.recordID == recordID, isSignedIn(), accountID() == owner,
              FollowSync.matches(reply, language: code) else { return false }
        var l = list(language: code)   // the list may have changed while the request was out
        l.applyAccount(FollowSync.entries(reply.entries), sent: sent, rejectedKeys: FollowSync.rejectedKeys(reply), at: now)
        store(l.compacted(now: now), language: code)
        if l.pendingChanges.contains(where: { pending in
            sent.first(where: { $0.key == pending.key }).map { pending.wins(over: $0) } ?? true
        }) {
            schedulePush(language: code)
        }
        return true
    }

    /// The follow sheet's question about a channel; nil without an answer.
    func check(channelId: String, language code: String) async -> FollowChannelCheck? {
        guard isSignedIn(), let request = FollowSync.checkRequest(language: code, channelId: channelId) else { return nil }
        let recordID = self.recordID
        let owner = accountID()
        guard let reply = await transport.check(request, accountID: owner),
              self.recordID == recordID, isSignedIn(), accountID() == owner,
              reply.v == FollowSync.wireVersion,
              reply.language == code, reply.check.channelId == channelId else { return nil }
        return reply.check
    }

    // MARK: Persistence

    private func store(_ list: FollowList, language code: String) {
        lists[code] = list
        revision += 1
        if let defaults, let data = try? JSONEncoder().encode(lists) {
            defaults.set(data, forKey: Self.defaultsKey)
        }
    }
}
