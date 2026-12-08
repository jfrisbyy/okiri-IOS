//
//  OfficialAccounts.swift
//  Okiri
//
//  Task #35 (marketing plan §13, owner, 8 December 2026): finished marketing content
//  surfaces in the feed from the official Okiri accounts (Okiri, Okiri News, Okiri
//  Sports, Okiri Stories), shown like any creator, clearly labelled as Okiri's own,
//  followable, and never over-dominating the feed.
//
//  The server merges an account's items into the v2 page on its own small cap
//  (`_shared/official_accounts.ts`, origin source `official`); each carries
//  `official {account, name, followRef}`. On the device:
//   • the card shows the "By Okiri" badge and the account as its creator;
//   • the account is followed as an `outlet` follow with its reserved okiri.app ref
//     (FE-22 lists, sync and the server take it unchanged), and taste learns the
//     account as a creator of its own (its "own taste signal");
//   • `OfficialShare` caps what a compose may place: at most
//     `Tuning.feedOfficialShareMax` of the recent content window (more when followed),
//     and at most `Tuning.feedOfficialMaxPerCompose` per compose.
//
//  Pure value types, view-free. The account names are English brand copy; titles are
//  the marketing items' own reviewed text, never generated here.
//

import Foundation

/// The wire form (FE-0 item field `official`, task #35).
nonisolated struct FeedV2Official: Codable, Hashable, Sendable {
    let account: String
    let name: String
    let followRef: String
}

/// A card's official-account credit: which Okiri account it comes from, and how to follow it.
nonisolated struct FeedOfficialCredit: Codable, Hashable, Sendable {
    /// okiri, news, sports, stories (the server's `OFFICIAL_CONFIG.accounts` keys).
    let account: String
    /// "Okiri News": what the card names as its creator.
    let name: String
    /// The reserved outlet ref a learner follows the account by ("news.okiri.app").
    let followRef: String

    /// The badge every official card shows (English UI copy).
    static let badge = "By Okiri"
    /// The domain every official follow ref sits under.
    static let followDomain = "okiri.app"

    init(account: String, name: String, followRef: String) {
        self.account = account
        self.name = name
        self.followRef = followRef
    }

    /// From the wire; nil unless the ref is an official one and the name is an Okiri name.
    init?(_ wire: FeedV2Official) {
        let ref = wire.followRef.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let name = wire.name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard Self.isOfficialRef(ref), name.hasPrefix("Okiri"), !wire.account.isEmpty,
              FollowList.isValid(kind: .outlet, ref: ref) else { return nil }
        self.init(account: wire.account, name: name, followRef: ref)
    }

    /// Is `ref` an official account's follow ref (okiri.app or below it)?
    static func isOfficialRef(_ ref: String) -> Bool {
        let r = ref.lowercased()
        return r == followDomain || r.hasSuffix(".\(followDomain)")
    }

    /// The follow handle the card offers (an outlet follow, FE-22).
    var handle: FeedFollowHandle { FeedFollowHandle(kind: .outlet, ref: followRef, label: name) }

    /// The taste key the account learns under (its follow ref).
    var tasteKey: String { followRef }
}

/// The composer-side cap on official cards (task #35: "never over-dominating the feed").
nonisolated enum OfficialShare {
    /// The share cap for this learner: larger when they follow an official account.
    static func cap(followsAnOfficialAccount: Bool) -> Double {
        followsAnOfficialAccount ? Tuning.feedOfficialShareMaxFollowed : Tuning.feedOfficialShareMax
    }

    /// How many official cards one compose may still place, given the content already shown.
    /// The window is the last `Tuning.feedOfficialShareWindow` content cards; the room is what
    /// keeps official cards at or under the cap over that window, and never more than
    /// `Tuning.feedOfficialMaxPerCompose`.
    static func room(shown: [FeedItem], followsAnOfficialAccount: Bool) -> Int {
        let window = max(1, Tuning.feedOfficialShareWindow)
        let recent = shown.filter { $0.kind.isContent }.suffix(window)
        let official = recent.filter { $0.official != nil }.count
        let allowed = Int((cap(followsAnOfficialAccount: followsAnOfficialAccount) * Double(window)).rounded(.down))
        return max(0, min(Tuning.feedOfficialMaxPerCompose, allowed - official))
    }

    /// The candidates one compose sees: every non-official card, plus at most `room` official
    /// cards (followed accounts first, then the pool's order). The rest wait for a later compose.
    static func candidates(_ pool: [FeedItem], shown: [FeedItem], follows: FollowList) -> [FeedItem] {
        guard pool.contains(where: { $0.official != nil }) else { return pool }
        let followed = Set(follows.active.filter { $0.kind == .outlet && FeedOfficialCredit.isOfficialRef($0.ref) }.map(\.ref))
        let room = room(shown: shown, followsAnOfficialAccount: !followed.isEmpty)
        let official = pool.filter { $0.official != nil }
        let ordered = official.filter { followed.contains($0.official?.followRef ?? "") }
            + official.filter { !followed.contains($0.official?.followRef ?? "") }
        let admitted = Set(ordered.prefix(room).map(\.id))
        return pool.filter { $0.official == nil || admitted.contains($0.id) }
    }
}
