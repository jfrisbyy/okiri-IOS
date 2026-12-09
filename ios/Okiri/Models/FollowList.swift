//
//  FollowList.swift
//  Okiri
//
//  FE-22 (build plan §2.13; pass 3, 7 December 2026 evening, "Follow what you like"):
//  Okiri's own follow list for ONE target language. A learner follows a YouTube
//  channel (which covers artists), a news outlet (by its domain, as search results
//  cite it) or a topic node. Nothing is subscribed on YouTube, no YouTube account is
//  involved, and follows are private: they leave the device only for the account's
//  own copy (`follows` function) and in candidate requests.
//
//  Engine effect (read by others, owned here):
//   • taste (FE-9): a followed creator or outlet has Cr = 1 and a followed topic is
//     floored (`tasteContext`, read by `TasteSnapshot`);
//   • candidates (FE-7): `wireFollows` goes into every v2 request, so the server's
//     `follows` source nominates the followed channels' and topics' items and news
//     search narrows to followed outlets' domains;
//   • the composer: `FollowShare` keeps `Tuning.feedFollowShare` of content cards for
//     followed items while unseen ones exist.
//
//  Sync (with the account): every change is stamped; an unfollow is kept as a
//  tombstone for `Tuning.followTombstoneDays` so the account's other devices learn of
//  it; a merge keeps, per follow, the newest change, and an unfollow wins a tie (the
//  server's `apply_user_follows` and `_shared/follows.ts` use the same rule).
//
//  Pure value type, view-free. `AppStore` (FE-22 block) persists it per language
//  (`LanguageKeyed`).
//

import Foundation

/// One follow, or an unfollow kept as a tombstone.
nonisolated struct FollowEntry: Codable, Hashable, Sendable {
    let kind: FeedFollowHandle.Kind
    /// A channel id ("UC…"), an outlet's domain ("cnn.com"), or a topic node id as a decimal string.
    let ref: String
    /// What the learner saw it called (a channel's or outlet's name, a node's label). May be empty.
    var label: String
    /// When it was first followed.
    var createdAt: Date
    /// When it was last followed or unfollowed: the merge keeps the newest change.
    var updatedAt: Date
    /// True for an unfollow (a tombstone).
    var removed: Bool

    var key: String { FollowList.key(kind, ref) }
    var handle: FeedFollowHandle { FeedFollowHandle(kind: kind, ref: ref, label: label) }
    var topicId: Int? { kind == .topic ? Int(ref) : nil }

    /// Does this change win over `other` (the same follow)? Newest wins; an unfollow wins a tie.
    func wins(over other: FollowEntry) -> Bool {
        if updatedAt != other.updatedAt { return updatedAt > other.updatedAt }
        return removed && !other.removed
    }
}

/// What a follow attempt did.
nonisolated enum FollowOutcome: String, Hashable, Sendable {
    case followed
    case alreadyFollowing
    /// `Tuning.followMaxPerLanguage` active follows already.
    case limitReached
    /// Not a channel id, an outlet domain or a positive topic id.
    case invalid
}

/// Okiri's follow list for one target language.
nonisolated struct FollowList: Codable, Hashable, Sendable {
    /// Every follow and live tombstone, by `key`.
    private(set) var entries: [String: FollowEntry] = [:]
    /// Keys changed on this device that the account has not confirmed yet (the next push).
    private(set) var unsynced: Set<String> = []
    /// When the account last answered a sync for this language.
    var lastSyncedAt: Date? = nil

    init(entries: [FollowEntry] = []) {
        for e in entries { self.entries[e.key] = e }
    }

    static func key(_ kind: FeedFollowHandle.Kind, _ ref: String) -> String { "\(kind.rawValue):\(ref)" }

    // MARK: Validation (the server's rules, `_shared/follows.ts` refProblem)

    /// A well-formed reference for its kind.
    static func isValid(kind: FeedFollowHandle.Kind, ref: String) -> Bool {
        switch kind {
        case .channel:
            guard ref.count == 24, ref.hasPrefix("UC") else { return false }
            return ref.dropFirst(2).unicodeScalars.allSatisfy { isAlphanumeric($0) || $0 == "_" || $0 == "-" }
        case .outlet:
            guard (3...100).contains(ref.count), ref.contains("."),
                  let first = ref.unicodeScalars.first, let last = ref.unicodeScalars.last,
                  isLowerAlphanumeric(first), isLowerAlphanumeric(last) else { return false }
            return ref.unicodeScalars.allSatisfy { isLowerAlphanumeric($0) || $0 == "." || $0 == "-" }
        case .topic:
            guard let first = ref.first, first != "0", ref.count <= 9 else { return false }
            return ref.allSatisfy(\.isASCII) && ref.allSatisfy(\.isNumber)
        }
    }

    private static func isAlphanumeric(_ s: Unicode.Scalar) -> Bool {
        ("a"..."z").contains(s) || ("A"..."Z").contains(s) || ("0"..."9").contains(s)
    }

    private static func isLowerAlphanumeric(_ s: Unicode.Scalar) -> Bool {
        ("a"..."z").contains(s) || ("0"..."9").contains(s)
    }

    /// A label as kept: control characters removed, whitespace collapsed, clipped.
    static func cleanLabel(_ raw: String) -> String {
        let flat = raw.unicodeScalars.map { CharacterSet.controlCharacters.contains($0) ? " " : String($0) }.joined()
        let words = flat.split(whereSeparator: { $0.isWhitespace })
        return String(words.joined(separator: " ").prefix(max(0, Tuning.followMaxLabelChars)))
    }

    // MARK: Reading

    /// Active follows, newest first.
    var active: [FollowEntry] {
        entries.values.filter { !$0.removed }
            .sorted { $0.createdAt != $1.createdAt ? $0.createdAt > $1.createdAt : $0.key < $1.key }
    }

    /// Active follows of one kind, newest first.
    func active(_ kind: FeedFollowHandle.Kind) -> [FollowEntry] { active.filter { $0.kind == kind } }

    var activeCount: Int { entries.values.filter { !$0.removed }.count }

    var isEmpty: Bool { activeCount == 0 }

    func isFollowing(_ kind: FeedFollowHandle.Kind, _ ref: String) -> Bool {
        guard let e = entries[Self.key(kind, ref)] else { return false }
        return !e.removed
    }

    func isFollowing(_ handle: FeedFollowHandle) -> Bool { isFollowing(handle.kind, handle.ref) }

    /// The followed channel and outlet keys (what a card's `TasteItemFeatures.followKeys` names).
    var followedCreators: Set<String> {
        Set(entries.values.filter { !$0.removed && $0.kind != .topic }.map(\.ref))
    }

    /// The followed topic nodes.
    var followedTopics: Set<Int> {
        Set(entries.values.filter { !$0.removed }.compactMap(\.topicId))
    }

    /// The follows a v2 candidate request carries (oldest first, as the server caps them).
    var wireFollows: FeedV2Follows {
        let oldestFirst = active.reversed()
        return FeedV2Follows(channels: oldestFirst.filter { $0.kind == .channel }.map(\.ref),
                             outlets: oldestFirst.filter { $0.kind == .outlet }.map(\.ref),
                             topics: oldestFirst.compactMap(\.topicId))
    }

    /// Taste's view (FE-9's `TasteReadContext`), with the caller's profile priors kept.
    func tasteContext(profileTopics: [FeedTopicWeight] = []) -> TasteReadContext {
        TasteReadContext(followedCreators: followedCreators, followedTopics: followedTopics, profileTopics: profileTopics)
    }

    /// The changes the next push carries.
    var pendingChanges: [FollowEntry] {
        unsynced.compactMap { entries[$0] }.sorted { $0.key < $1.key }
    }

    // MARK: Changing

    /// Follow `handle` at `now`. A label already known is kept unless the new one is non-empty.
    @discardableResult
    mutating func follow(_ handle: FeedFollowHandle, at now: Date) -> FollowOutcome {
        guard Self.isValid(kind: handle.kind, ref: handle.ref) else { return .invalid }
        let key = Self.key(handle.kind, handle.ref)
        if let e = entries[key], !e.removed { return .alreadyFollowing }
        guard activeCount < Tuning.followMaxPerLanguage else { return .limitReached }
        let label = Self.cleanLabel(handle.label)
        let stamp = Self.after(entries[key]?.updatedAt, now)
        entries[key] = FollowEntry(kind: handle.kind, ref: handle.ref,
                                   label: label.isEmpty ? (entries[key]?.label ?? "") : label,
                                   createdAt: stamp, updatedAt: stamp, removed: false)
        unsynced.insert(key)
        return .followed
    }

    /// Unfollow at `now` (kept as a tombstone). False when it was not followed.
    @discardableResult
    mutating func unfollow(_ kind: FeedFollowHandle.Kind, _ ref: String, at now: Date) -> Bool {
        let key = Self.key(kind, ref)
        guard var e = entries[key], !e.removed else { return false }
        e.removed = true
        e.updatedAt = Self.after(e.updatedAt, now)
        entries[key] = e
        unsynced.insert(key)
        return true
    }

    /// A change is always stamped after the one it replaces, so it wins the merge even
    /// when the clock reads the same instant.
    private static func after(_ previous: Date?, _ now: Date) -> Date {
        let stamp = FollowSync.canonicalTimestamp(now)
        guard let previous, previous >= stamp else { return stamp }
        return FollowSync.canonicalTimestamp(previous.addingTimeInterval(0.001))
    }

    // MARK: Merging (account sync)

    /// Old device records predate the wire-clock normalization.
    mutating func normalizeStoredTimestamps() {
        entries = entries.mapValues { entry in
            var normalized = entry
            normalized.createdAt = FollowSync.canonicalTimestamp(entry.createdAt)
            normalized.updatedAt = FollowSync.canonicalTimestamp(entry.updatedAt)
            return normalized
        }
    }

    /// Merge another copy's entries: per follow the winning change (`wins(over:)`), the
    /// earliest `createdAt`, a non-empty label kept. Order-independent.
    func merged(with others: [FollowEntry]) -> FollowList {
        var out = self
        for theirs in others {
            guard let mine = out.entries[theirs.key] else {
                out.entries[theirs.key] = theirs
                continue
            }
            let (winner, loser) = theirs.wins(over: mine) ? (theirs, mine) : (mine, theirs)
            var merged = winner
            if merged.label.isEmpty { merged.label = loser.label }
            merged.createdAt = min(mine.createdAt, theirs.createdAt)
            out.entries[theirs.key] = merged
        }
        return out
    }

    /// The account's answer to a push of `sent`: merged in. A sent change is synced once the
    /// account holds it (or something newer) and nothing newer was made here since the push;
    /// a change the account refused (`rejectedKeys`: malformed, or over its limit) is not
    /// pushed again, and stays on this device only.
    mutating func applyAccount(_ account: [FollowEntry], sent: [FollowEntry], rejectedKeys: Set<String> = [], at now: Date) {
        self = merged(with: account)
        var theirs: [String: FollowEntry] = [:]
        for e in account where theirs[e.key].map({ e.wins(over: $0) }) ?? true { theirs[e.key] = e }
        for change in sent {
            guard let current = entries[change.key] else { continue }
            if rejectedKeys.contains(change.key) {
                if !current.wins(over: change) || theirs[change.key].map({ !current.wins(over: $0) }) == true {
                    unsynced.remove(change.key)
                }
                continue
            }
            guard let held = theirs[change.key] else { continue }
            if !change.wins(over: held) && !current.wins(over: held) { unsynced.remove(change.key) }
        }
        lastSyncedAt = now
    }

    /// Drop tombstones older than `Tuning.followTombstoneDays` that the account already holds.
    func compacted(now: Date) -> FollowList {
        let horizon = now.addingTimeInterval(-Double(max(1, Tuning.followTombstoneDays)) * 86_400)
        var out = self
        out.entries = entries.filter { key, e in !(e.removed && e.updatedAt < horizon && !unsynced.contains(key)) }
        return out
    }

    /// Everything forgotten (a reset or another learner taking over).
    static let empty = FollowList()
}

// MARK: - Items and follows

nonisolated extension FollowList {
    /// Whether a card comes from something the learner follows: its channel or outlet, or a
    /// followed topic node (or an ancestor of one of its nodes, in `tree`).
    func follows(_ item: FeedItem, tree: FeedTopicTree) -> Bool {
        if isEmpty { return false }
        let creators = followedCreators
        if let channel = item.channelId, creators.contains(channel) { return true }
        if let outlet = item.newsCredit?.outletId, creators.contains(outlet) { return true }
        if let official = item.official?.followRef, creators.contains(official) { return true }   // task #35
        let topics = followedTopics
        guard !topics.isEmpty else { return false }
        return item.topics.contains { t in ([t.id] + tree.ancestors(of: t.id)).contains { topics.contains($0) } }
    }

    /// The followed handle a card's creator matches (its channel or outlet), nil when none.
    func followedCreatorHandle(of item: FeedItem) -> FeedFollowHandle? {
        if let channel = item.channelId, let e = entries[Self.key(.channel, channel)], !e.removed { return e.handle }
        if let outlet = item.newsCredit?.outletId, let e = entries[Self.key(.outlet, outlet)], !e.removed { return e.handle }
        if let official = item.official?.followRef, let e = entries[Self.key(.outlet, official)], !e.removed { return e.handle }
        return nil
    }
}

// MARK: - Feed surfaces

/// Where a follow or unfollow was made (the `follow` / `unfollow` event's `surface`).
nonisolated enum FollowSurface: String, Hashable, Sendable {
    case card, ask, search, settings
    /// Wave 5: the Follow button on a source's page.
    case sourcePage = "source_page"
}

/// "Not interested" on a card from a followed channel or outlet: the view asks "Unfollow?"
/// (build plan §2.13: never silently over a follow), and `FeedModel.answerUnfollowAsk` decides.
nonisolated struct FeedUnfollowAsk: Hashable, Sendable, Identifiable {
    let item: FeedItem
    let handle: FeedFollowHandle
    var id: String { "\(item.id)|\(handle.id)" }
}
