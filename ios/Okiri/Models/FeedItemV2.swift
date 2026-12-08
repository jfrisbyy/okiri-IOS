//
//  FeedItemV2.swift
//  Okiri
//
//  FE-8: what a v2 pool item adds to a feed card, beyond the fields `FeedItem`
//  itself gained (topics, lex, priors, origin, flags): the content type a card
//  is shown as (a video, music, a news summary), the follow handles it offers
//  (its channel, its outlet, its topics), and an Okiri summary's structured
//  credit (outlet, original link, image and its credit).
//
//  Pure data and copy rules: no networking, no views. Every string a card shows
//  from here is either English UI copy ("Okiri summary", "Music", "Image") or a
//  field the server sent (an outlet's name, a channel's name, a topic label).
//  No target-language text is authored here.
//
//  Honesty rules (pass 3, 7 and 8 December 2026):
//   • a news summary is Okiri's own text: its credit reads
//     "Okiri summary · <outlet> · <source's publish date>", built from the
//     structured fields, never from generated text, and with no date when the
//     source gave none (`PublishedDate`);
//   • the outlet's own photo is credited "Image: <outlet>"; any other image
//     (licensed stock, Wikimedia) keeps the credit the server recorded with it.
//

import Foundation

// MARK: - Content type

/// How a content card presents itself (owner decision, 8 December 2026: music is
/// its own light type, shown with a small "Music" label and learned by taste).
nonisolated enum FeedContentType: String, Codable, CaseIterable, Hashable, Sendable {
    /// Any other Short or clip.
    case video
    /// A music video: YouTube category 10 or the topic tree's music domain.
    case music
    /// An Okiri summary of a news story (or a direct-path news article).
    case news

    /// The small label a card shows for its type; nil when the card shows none.
    var label: String? {
        switch self {
        case .music: return "Music"
        case .video, .news: return nil
        }
    }

    /// SF Symbol for the label.
    var systemImage: String {
        switch self {
        case .music: return "music.note"
        case .video: return "play.rectangle"
        case .news: return "newspaper"
        }
    }
}

// MARK: - Follow handles

/// Something a card lets the learner follow (build plan §2.13): its YouTube
/// channel, its outlet, or one of its topic nodes. Follows are Okiri's own list
/// (FE-22 keeps it); a handle only says what COULD be followed from this card.
nonisolated struct FeedFollowHandle: Codable, Hashable, Sendable, Identifiable {
    nonisolated enum Kind: String, Codable, CaseIterable, Hashable, Sendable {
        case channel, outlet, topic
    }

    let kind: Kind
    /// The followed reference as the server keys it: a channel id ("UC…"), an
    /// outlet id (its domain, "cnn.com"), or a topic node id as a decimal string.
    let ref: String
    /// What the follow sheet names: the channel's or outlet's name, the node's label.
    let label: String

    var id: String { "\(kind.rawValue):\(ref)" }

    /// The topic node id of a topic handle; nil for any other kind.
    var topicId: Int? { kind == .topic ? Int(ref) : nil }
}

// MARK: - News credit

/// An Okiri summary's structured credit, carried from the v2 wire (`FeedV2NewsSummary`)
/// on the card and in the device cache.
nonisolated struct FeedNewsCredit: Codable, Hashable, Sendable {
    /// The shared original's id (the `rewrite` function's `originalId`).
    let storyId: String
    /// The outlet's id (its domain): what a learner follows.
    let outletId: String
    /// The outlet's name, as the server recorded it.
    let outletName: String
    /// The original article (always linked).
    let originalUrl: String
    /// The level the shared version was written at.
    let summaryLevel: CEFRLevel
    /// The story's own language.
    let sourceLanguage: String
    /// intl, country or interests.
    let bucket: String
    /// The lead image and its credit; nil when the story has none.
    var image: FeedV2NewsImage? = nil

    /// "Okiri summary": English UI copy, the first part of every summary's credit.
    static var creditLabel: String { FeedV2NewsSummary.creditLabel }
    /// "Image": English UI copy before an outlet's name on its own photo.
    static let imageCreditLabel = "Image"
    /// The image origin of the outlet's own photo (`FeedV2NewsImage.origin`).
    static let outletImageOrigin = "search_result"

    init(storyId: String, outletId: String, outletName: String, originalUrl: String, summaryLevel: CEFRLevel,
         sourceLanguage: String, bucket: String, image: FeedV2NewsImage? = nil) {
        self.storyId = storyId
        self.outletId = outletId
        self.outletName = outletName
        self.originalUrl = originalUrl
        self.summaryLevel = summaryLevel
        self.sourceLanguage = sourceLanguage
        self.bucket = bucket
        self.image = image
    }

    /// From a decoded wire summary.
    init(_ news: FeedV2NewsSummary) {
        self.init(storyId: news.storyId, outletId: news.sourceOutlet.id, outletName: news.sourceOutlet.name,
                  originalUrl: news.originalUrl, summaryLevel: news.summaryLevel, sourceLanguage: news.sourceLanguage,
                  bucket: news.bucket, image: news.image)
    }

    /// "Okiri summary · Le Monde · 3 Dec 2026" in the reader's locale; with no
    /// publish date the line ends at the outlet (never a fetch date in its place).
    func creditLine(publishedAt: Date?, locale: Locale = .current, timeZone: TimeZone = .current) -> String {
        PublishedDate.creditLine([Self.creditLabel, outletName,
                                  PublishedDate.label(publishedAt, locale: locale, timeZone: timeZone)])
    }

    /// The lead image's credit line: "Image: <outlet>" for the outlet's own photo,
    /// the recorded credit for any other image, nil with no image (or no credit).
    var imageCreditLine: String? {
        guard let image else { return nil }
        let outlet = outletName.trimmingCharacters(in: .whitespacesAndNewlines)
        if image.origin == Self.outletImageOrigin, !outlet.isEmpty {
            return "\(Self.imageCreditLabel): \(outlet)"
        }
        let credit = image.credit.trimmingCharacters(in: .whitespacesAndNewlines)
        return credit.isEmpty ? nil : credit
    }

    /// The lead image's address, when it is https.
    var imageUrl: String? {
        guard let url = image?.url, url.hasPrefix("https://") else { return nil }
        return url
    }
}

// MARK: - FeedItem: v2 reading

nonisolated extension FeedItem {
    /// How the card presents itself; nil for a learning card.
    var contentType: FeedContentType? {
        switch kind {
        case .news: return .news
        case .short, .clip: return (isMusicTagged || topic == .music) ? .music : .video
        case .quickCheck, .speakPrompt, .today, .microLesson, .progress, .talkScene, .textScene: return nil
        }
    }

    /// True for a music video (the "Music" label, and music taste for FE-9).
    var isMusic: Bool { contentType == .music }

    /// An Okiri summary's credit line ("Okiri summary · <outlet> · <date>"); nil for
    /// any card that is not one.
    func newsCreditLine(locale: Locale = .current, timeZone: TimeZone = .current) -> String? {
        newsCredit?.creditLine(publishedAt: publishedAt, locale: locale, timeZone: timeZone)
    }

    /// What this card lets the learner follow: its channel (videos with a channel id),
    /// its outlet (Okiri summaries), then its topic nodes this build knows, strongest
    /// first. Labels come from the server (names) and the topic tree (node labels).
    func followHandles(in tree: FeedTopicTree = .bundled) -> [FeedFollowHandle] {
        var out: [FeedFollowHandle] = []
        if let official {   // Task #35: an official account is followed as itself, never as its YouTube channel
            out.append(official.handle)
        } else if kind.isVideo, let channelId, !channelId.isEmpty {
            out.append(FeedFollowHandle(kind: .channel, ref: channelId, label: source.creator))
        }
        if let newsCredit, !newsCredit.outletId.isEmpty {
            out.append(FeedFollowHandle(kind: .outlet, ref: newsCredit.outletId, label: newsCredit.outletName))
        }
        let ordered = topics.sorted { $0.w != $1.w ? $0.w > $1.w : $0.id < $1.id }
        for t in ordered where tree.isTaste(t.id) {
            guard let label = tree.label(of: t.id) else { continue }
            out.append(FeedFollowHandle(kind: .topic, ref: String(t.id), label: label))
        }
        return out
    }
}
