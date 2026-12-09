//
//  SourcePageWire.swift
//  Okiri
//
//  Wave 5, source pages: the `source` function's answer as the app decodes it
//  (backend `_shared/source_page.ts`, `SourcePageResponse`). Pool items reuse the
//  feed's own wire item (`FeedV2Item`), so a page's cards decode exactly like the
//  feed's. Decoding is lenient where the feed's is: an episode or an article that
//  fails to decode is dropped, never the page. View-free; nothing here is
//  target-language text (titles and names are the platform's or the pool's).
//

import Foundation

/// One of our moments inside a full video (a pool clip window), seconds.
nonisolated struct SourceMomentWire: Codable, Hashable, Sendable {
    let start: Double
    let end: Double
    let level: CEFRLevel?

    init(start: Double, end: Double, level: CEFRLevel?) {
        self.start = start
        self.end = end
        self.level = level
    }

    private enum CodingKeys: String, CodingKey { case start, end, level }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        start = try c.decode(Double.self, forKey: .start)
        end = try c.decode(Double.self, forKey: .end)
        level = try? c.decodeIfPresent(CEFRLevel.self, forKey: .level)
    }
}

/// A full video on a page: a pool video (with its card and our moments), or an upload
/// that passed the checks but was never played ("level appears after first watch").
nonisolated struct SourceEpisodeWire: Codable, Hashable, Sendable {
    let videoId: String
    let title: String
    let thumbnailUrl: String
    let durationSeconds: Int
    let isShort: Bool
    let publishedAt: String?
    let viewCount: Int?
    let level: CEFRLevel?
    let levelIsEstimate: Bool
    let levelPending: Bool
    let inPool: Bool
    let reverse: Bool
    let topic: String?
    let moments: [SourceMomentWire]
    let item: FeedV2Item?

    init(videoId: String, title: String, thumbnailUrl: String, durationSeconds: Int, isShort: Bool,
         publishedAt: String? = nil, viewCount: Int? = nil, level: CEFRLevel? = nil, levelIsEstimate: Bool = false,
         levelPending: Bool = false, inPool: Bool = true, reverse: Bool = false, topic: String? = nil,
         moments: [SourceMomentWire] = [], item: FeedV2Item? = nil) {
        self.videoId = videoId
        self.title = title
        self.thumbnailUrl = thumbnailUrl
        self.durationSeconds = durationSeconds
        self.isShort = isShort
        self.publishedAt = publishedAt
        self.viewCount = viewCount
        self.level = level
        self.levelIsEstimate = levelIsEstimate
        self.levelPending = levelPending
        self.inPool = inPool
        self.reverse = reverse
        self.topic = topic
        self.moments = moments
        self.item = item
    }

    private enum CodingKeys: String, CodingKey {
        case videoId, title, thumbnailUrl, durationSeconds, isShort, publishedAt, viewCount, level, levelIsEstimate,
             levelPending, inPool, reverse, topic, moments, item
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        videoId = try c.decode(String.self, forKey: .videoId)
        title = try c.decode(String.self, forKey: .title)
        thumbnailUrl = (try? c.decodeIfPresent(String.self, forKey: .thumbnailUrl)) ?? ""
        durationSeconds = try c.decode(Int.self, forKey: .durationSeconds)
        isShort = (try? c.decodeIfPresent(Bool.self, forKey: .isShort)) ?? false
        publishedAt = try? c.decodeIfPresent(String.self, forKey: .publishedAt)
        viewCount = try? c.decodeIfPresent(Int.self, forKey: .viewCount)
        level = try? c.decodeIfPresent(CEFRLevel.self, forKey: .level)
        levelIsEstimate = (try? c.decodeIfPresent(Bool.self, forKey: .levelIsEstimate)) ?? false
        levelPending = (try? c.decodeIfPresent(Bool.self, forKey: .levelPending)) ?? false
        inPool = (try? c.decodeIfPresent(Bool.self, forKey: .inPool)) ?? false
        reverse = (try? c.decodeIfPresent(Bool.self, forKey: .reverse)) ?? false
        topic = try? c.decodeIfPresent(String.self, forKey: .topic)
        moments = ((try? c.decodeIfPresent([SourceLossy<SourceMomentWire>].self, forKey: .moments)) ?? []).compactMap(\.value)
        item = try? c.decodeIfPresent(FeedV2Item.self, forKey: .item)
    }
}

/// The page's header facts.
nonisolated struct SourceProfileWire: Codable, Hashable, Sendable {
    struct LevelRange: Codable, Hashable, Sendable {
        let low: CEFRLevel
        let high: CEFRLevel
    }

    let name: String
    let pictureUrl: String?
    /// youtube | news | okiri
    let platform: String
    let followerCount: Int?
    /// FeedTopic raw values.
    let covers: [String]
    let levelRange: LevelRange?
    let description: String?

    init(name: String, pictureUrl: String? = nil, platform: String, followerCount: Int? = nil, covers: [String] = [],
         levelRange: LevelRange? = nil, description: String? = nil) {
        self.name = name
        self.pictureUrl = pictureUrl
        self.platform = platform
        self.followerCount = followerCount
        self.covers = covers
        self.levelRange = levelRange
        self.description = description
    }

    private enum CodingKeys: String, CodingKey { case name, pictureUrl, platform, followerCount, covers, levelRange, description }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        name = (try? c.decodeIfPresent(String.self, forKey: .name)) ?? ""
        pictureUrl = try? c.decodeIfPresent(String.self, forKey: .pictureUrl)
        platform = (try? c.decodeIfPresent(String.self, forKey: .platform)) ?? "youtube"
        followerCount = try? c.decodeIfPresent(Int.self, forKey: .followerCount)
        covers = (try? c.decodeIfPresent([String].self, forKey: .covers)) ?? []
        levelRange = try? c.decodeIfPresent(LevelRange.self, forKey: .levelRange)
        description = try? c.decodeIfPresent(String.self, forKey: .description)
    }
}

/// One ordered list of the page ("easy", "latest", "popular"): video ids or article item ids.
nonisolated struct SourceSectionWire: Codable, Hashable, Sendable {
    let id: String
    let ids: [String]
}

/// The incremental listing contract adds pagination without changing the response version.
nonisolated struct SourcePagePaginationWire: Codable, Hashable, Sendable {
    let state: String
    var cursor: String? = nil
}

nonisolated struct SourcePageFollowWire: Codable, Hashable, Sendable {
    let kind: FeedFollowHandle.Kind
    let ref: String
}

/// GET /source — a source's page.
nonisolated struct SourcePageWire: Codable, Hashable, Sendable {
    let v: Int
    let kind: String
    let id: String
    let language: String
    let level: CEFRLevel?
    let profile: SourceProfileWire
    /// shorts | shows | podcast | music | news | articles
    let layout: String
    let episodes: [SourceEpisodeWire]
    let articles: [FeedV2Item]
    let sections: [SourceSectionWire]
    /// fresh | stale | unavailable | none
    let uploads: String
    let more: Bool
    let pagination: SourcePagePaginationWire?
    let followHandle: SourcePageFollowWire?

    init(v: Int = SourcePageWire.version, kind: String, id: String, language: String, level: CEFRLevel?,
         profile: SourceProfileWire, layout: String, episodes: [SourceEpisodeWire] = [], articles: [FeedV2Item] = [],
         sections: [SourceSectionWire] = [], uploads: String = "none", more: Bool = false,
         pagination: SourcePagePaginationWire? = nil, followHandle: SourcePageFollowWire? = nil) {
        self.v = v
        self.kind = kind
        self.id = id
        self.language = language
        self.level = level
        self.profile = profile
        self.layout = layout
        self.episodes = episodes
        self.articles = articles
        self.sections = sections
        self.uploads = uploads
        self.more = more
        self.pagination = pagination
        self.followHandle = followHandle
    }

    /// The contract version this build reads (SOURCE_PAGE_CONFIG.version).
    static let version = 1
    static let incrementalVersion = 2

    private enum CodingKeys: String, CodingKey {
        case v, kind, id, language, level, profile, layout, episodes, articles, sections, uploads, more, pagination, followHandle
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        v = try c.decode(Int.self, forKey: .v)
        kind = try c.decode(String.self, forKey: .kind)
        id = try c.decode(String.self, forKey: .id)
        language = try c.decode(String.self, forKey: .language)
        level = try? c.decodeIfPresent(CEFRLevel.self, forKey: .level)
        profile = try c.decode(SourceProfileWire.self, forKey: .profile)
        layout = (try? c.decodeIfPresent(String.self, forKey: .layout)) ?? "shows"
        episodes = ((try? c.decodeIfPresent([SourceLossy<SourceEpisodeWire>].self, forKey: .episodes)) ?? []).compactMap(\.value)
        articles = ((try? c.decodeIfPresent([SourceLossy<FeedV2Item>].self, forKey: .articles)) ?? []).compactMap(\.value)
        sections = ((try? c.decodeIfPresent([SourceLossy<SourceSectionWire>].self, forKey: .sections)) ?? []).compactMap(\.value)
        uploads = (try? c.decodeIfPresent(String.self, forKey: .uploads)) ?? "none"
        more = (try? c.decodeIfPresent(Bool.self, forKey: .more)) ?? false
        pagination = c.contains(.pagination)
            ? (try? c.decode(SourcePagePaginationWire.self, forKey: .pagination)) ?? SourcePagePaginationWire(state: "unavailable")
            : nil
        followHandle = try? c.decodeIfPresent(SourcePageFollowWire.self, forKey: .followHandle)
    }
}

/// An element that may fail to decode on its own (dropped, never the list).
nonisolated struct SourceLossy<T: Decodable & Sendable>: Decodable, Sendable {
    let value: T?
    init(from decoder: Decoder) throws { value = try? T(from: decoder) }
}
