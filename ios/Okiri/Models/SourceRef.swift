//
//  SourceRef.swift
//  Okiri
//
//  Source pages (owner, 8 December 2026, "Source pages"): tapping the creator,
//  channel or outlet name on any feed card opens that source's page. Every card
//  reports the tap through ONE callback, `FeedCardActions.onOpenSource(SourceRef)`,
//  and the source-pages package routes it. This file is the shared vocabulary
//  between the two: what a source is (`SourceRef`) and how a card names its own
//  (`SourceRef.of(_:)`).
//
//  Rules:
//   • a YouTube video's source is its channel, and only a well-formed channel id
//     makes one (a card with no channel id offers no page: its name opens the
//     details sheet as before);
//   • an Okiri news summary's source is the OUTLET the facts come from (its id is
//     the outlet's domain, the same ref a learner follows it by), never "Okiri";
//   • an Okiri story or discover piece with account attribution opens that account.
//     A story title is display copy and cannot supply a series identifier;
//   • an official Okiri account's card opens that account (its reserved follow ref).
//
//  Pure value type, view-free. Names are the server's (channel, outlet) or English
//  brand copy (the Okiri accounts); nothing here is target-language text.
//

import Foundation

/// A source a card can open a page for (coordinated by name with the source-pages
/// package: `SourceRef { kind: video|news|story|official, id, platform, name }`).
nonisolated struct SourceRef: Codable, Hashable, Sendable {
    /// What kind of source it is.
    enum Kind: String, Codable, Hashable, Sendable, CaseIterable {
        /// A YouTube creator or channel (`id` is the channel id, `UC…`).
        case video
        /// A news outlet behind Okiri summaries (`id` is its domain).
        case news
        /// Okiri's own stories and discover pieces (`id` is the account's okiri.app ref).
        case story
        /// An official Okiri account (`id` is its reserved follow ref, task #35).
        case official
    }

    let kind: Kind
    /// The source's stable id: a channel id, an outlet domain or an okiri.app ref.
    let id: String
    /// Where the source lives.
    let platform: FeedPlatform
    /// The name the card shows and the page's header starts from.
    let name: String

    /// "kind:id": unique across kinds (a key for caches and presentation).
    var key: String { "\(kind.rawValue):\(id)" }

    static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.kind == rhs.kind && lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(kind)
        hasher.combine(id)
    }

    /// English brand names of Okiri's own sources (the official account names, task #35).
    static let okiriName = "Okiri"
    static let okiriStoriesName = "Okiri Stories"
    /// The reserved refs Okiri's own pieces open (the official accounts' follow refs).
    static let okiriRef = FeedOfficialCredit.followDomain
    static let okiriStoriesRef = "stories.\(FeedOfficialCredit.followDomain)"

    /// The source a card's creator name opens, or nil when the card has none to open
    /// (practice cards, a video without a channel id, a news card with no outlet).
    static func of(_ item: FeedItem) -> SourceRef? {
        if let official = item.official {
            return SourceRef(kind: .official, id: official.followRef, platform: .okiri, name: official.name)
        }
        switch item.kind {
        case .short, .clip:
            guard let channel = item.channelId?.trimmingCharacters(in: .whitespacesAndNewlines),
                  FollowList.isValid(kind: .channel, ref: channel) else { return nil }
            let name = item.source.creator.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !name.isEmpty else { return nil }
            return SourceRef(kind: .video, id: channel, platform: .youtube, name: name)
        case .news:
            switch item.cardArticleKind ?? .news {
            case .story:
                return SourceRef(kind: .story, id: okiriStoriesRef, platform: .okiri, name: okiriStoriesName)
            case .discover:
                return SourceRef(kind: .story, id: okiriRef, platform: .okiri, name: okiriName)
            case .news:
                guard let credit = item.newsCredit else { return nil }
                let outlet = credit.outletId.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
                let name = credit.outletName.trimmingCharacters(in: .whitespacesAndNewlines)
                guard !outlet.isEmpty, !name.isEmpty else { return nil }
                return SourceRef(kind: .news, id: outlet, platform: .news, name: name)
            }
        case .quickCheck, .speakPrompt, .today, .microLesson, .progress, .talkScene, .textScene:
            return nil
        }
    }
}
