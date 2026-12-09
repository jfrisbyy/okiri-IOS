//
//  SourcePage.swift
//  Okiri
//
//  Wave 5, source pages (pass 3 notes, 8 December 2026: "Source pages", "Moments inside episodes",
//  "On demand, not mirrored", "Every source gets a page; only checked content shows"). The pure
//  model of a source's page, built from the `source` function's answer (`SourcePageWire`):
//
//   • the header: name, picture (else a monogram), platform, followers, what it covers, the usual
//     level of its content ("Mostly A2–B1"), and Follow (FE-22's list, by the source's ref);
//   • "You were watching … — Keep watching from here" when the page was opened from a clip: the
//     full episode, from where the clip ended;
//   • sections by the kind of source: Shorts creators → a Shorts grid; long-form shows → best
//     moments, then episodes; podcasts and interviews → episodes with highlights; music artists →
//     songs; news outlets and Okiri's own accounts → articles at the learner's level. "Easy for
//     you" leads everywhere it has anything;
//   • what a tap plays: a pool episode from the start, or (a hard one) from its easiest moment; a
//     moment from its start; an upload never played before goes through the first-play call (the
//     server adds it to the shared pool, so its captions, level and moments are made once).
//
//  View-free and deterministic. Every string here is English UI copy or the server's own names and
//  titles; nothing is target-language text.
//

import Foundation

/// How a page is laid out (the server's `layout`).
nonisolated enum SourcePageLayout: String, Codable, Hashable, Sendable, CaseIterable {
    case shorts, shows, podcast, music, news, articles
}

/// Where a page was opened from (`source_page_open.from`).
nonisolated enum SourcePageOrigin: String, Hashable, Sendable {
    case card, search, follows, library, page
}

/// One full video on the page.
nonisolated struct SourcePageEntry: Identifiable, Hashable, Sendable {
    let videoId: String
    let title: String
    let thumbnailURL: URL?
    let durationSeconds: Int
    let isShort: Bool
    let publishedAt: Date?
    let viewCount: Int?
    let level: CEFRLevel?
    let levelIsEstimate: Bool
    /// Not processed yet: "Level appears after first watch".
    let levelPending: Bool
    /// In the shared pool; false = the first play adds it.
    let inPool: Bool
    /// A native-audio video with target subtitles (shows the "EN → FR" badge).
    let reverse: Bool
    let topic: FeedTopic?
    /// Our moments in it, easiest for the learner first.
    var moments: [SourceMomentWire]
    /// The pool's card (nil for an upload never played).
    let card: FeedItem?

    var id: String { videoId }
}

/// One of our moments, listed on its own ("Best moments", "Highlights").
nonisolated struct SourcePageMoment: Identifiable, Hashable, Sendable {
    let entry: SourcePageEntry
    let moment: SourceMomentWire
    var id: String { "\(entry.videoId)@\(moment.start)-\(moment.end)" }
}

/// One section of the page.
nonisolated struct SourcePageSection: Identifiable, Hashable, Sendable {
    enum Style: String, Hashable, Sendable {
        /// Shorts, three to a row.
        case grid
        /// Full videos, one per row.
        case episodes
        /// Our moments inside episodes.
        case moments
        /// Articles at the learner's level.
        case articles
    }

    let id: String
    let title: String
    let style: Style
    var entries: [SourcePageEntry] = []
    var moments: [SourcePageMoment] = []
    var articles: [FeedItem] = []

    var isEmpty: Bool { entries.isEmpty && moments.isEmpty && articles.isEmpty }
}

/// The header's facts, as text.
nonisolated struct SourcePageHeader: Hashable, Sendable {
    let name: String
    let monogram: String
    let pictureURL: URL?
    let platformLabel: String
    let followersText: String?
    let coversText: String?
    let levelText: String?
    let description: String?
}

/// "You were watching … — Keep watching from here".
nonisolated struct SourcePageResume: Hashable, Sendable {
    let videoId: String
    let title: String
    let channel: String
    let thumbnailURL: URL?
    let durationSeconds: Int
    /// Where the clip ended: the full episode continues from here.
    let startSeconds: Double

    var heading: String { "You were watching \(title)" }
    var action: String { "Keep watching from here" }
}

/// What a tap plays.
nonisolated struct SourcePlayTarget: Hashable, Sendable {
    let video: YTVideo
    let startAt: Double?
    /// The upload is not in the shared pool yet: ask the server to add it before it plays.
    let needsFirstPlay: Bool
    /// The channel to name in the first-play call.
    let channelId: String?
    var moment: ClipWindow? = nil

    var entryCheck: SourcePageEntryCheck { .episode(id: video.videoId, moment: moment) }
}

nonisolated enum SourcePageContinuation: Hashable, Sendable {
    case legacyMore
    case more(String)
    case end
    case unavailable(String?)

    init(wire: SourcePageWire, kind: SourceRef.Kind) {
        guard let pagination = wire.pagination else {
            self = kind == .video && wire.more ? .legacyMore : .end
            return
        }
        switch pagination.state {
        case "more":
            if let cursor = pagination.cursor, !cursor.isEmpty {
                self = .more(cursor)
            } else {
                self = .unavailable(nil)
            }
        case "end": self = .end
        default: self = .unavailable(pagination.cursor.flatMap { $0.isEmpty ? nil : $0 })
        }
    }

    func nextQuery(from query: SourcePageQuery) -> SourcePageQuery? {
        var next = query
        switch self {
        case .legacyMore:
            next.more = true
            next.pageVersion = nil
        case .more(let cursor):
            next.cursor = cursor
        case .unavailable(let cursor):
            next.cursor = cursor
        case .end:
            return nil
        }
        return next
    }
}

/// The page, ready to draw.
nonisolated struct SourcePageModel: Hashable, Sendable {
    let ref: SourceRef
    let header: SourcePageHeader
    let layout: SourcePageLayout
    let sections: [SourcePageSection]
    let resume: SourcePageResume?
    /// A short note under the header (an outage of the on-demand list); nil when there is nothing to say.
    let notice: String?
    let continuation: SourcePageContinuation
    let usesIncrementalContract: Bool
    /// The explicit handle shown by the incremental listing.
    let eligibleFollowHandle: FeedFollowHandle?
    /// Keeps the existing FeedModel Follow adapter compatible with legacy listings.
    var followHandle: FeedFollowHandle { eligibleFollowHandle ?? Self.followHandle(for: ref, name: header.name) }

    var canLoadMore: Bool { continuation != .end }
    var isEmpty: Bool { sections.allSatisfy(\.isEmpty) && resume == nil }

    /// Every entry on the page, once (for "more" merges and lookups).
    var allEntries: [SourcePageEntry] {
        var seen = Set<String>()
        return sections.flatMap { $0.entries + $0.moments.map(\.entry) }.filter { seen.insert($0.videoId).inserted }
    }

    // MARK: Build

    /// The page for `wire`, or nil when the answer is for another version, language or source.
    static func build(ref: SourceRef, wire: SourcePageWire, language: FeedLanguage, learnerLevel: CEFRLevel,
                      opening: FeedItem? = nil, tree: FeedTopicTree = .bundled,
                      allowsReverse: Bool = true, scope: SourcePageScope = .personal) -> SourcePageModel? {
        let matchesID = ref.kind == .video && wire.pagination != nil
            ? wire.id == ref.id
            : wire.id.lowercased() == ref.id.lowercased()
        guard wire.v == SourcePageWire.version, wire.language == language.code,
              wire.kind == ref.kind.rawValue, matchesID else { return nil }
        let layout = SourcePageLayout(rawValue: wire.layout) ?? (ref.kind == .news ? .news : .shows)
        // Wave 5 integration: reverse videos are off under the `reverse_videos` kill switch and in store mode (their
        // subtitles come from YouTube captions), so the page lists none then, as the feed composes none.
        let entries = uniqueEntries(wire.episodes.compactMap {
            entry(from: $0, language: language, learnerLevel: learnerLevel, tree: tree)
        }.filter { allowsReverse || !$0.reverse })
        let byId = Dictionary(entries.map { ($0.videoId, $0) }, uniquingKeysWith: { a, _ in a })
        let articles = uniqueArticles(wire.articles.compactMap {
            PoolFeedDecoding.item(from: $0, language: language, tree: tree)
        }.filter { $0.article != nil })
        let articleById = Dictionary(articles.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })
        let ordered: [String: [String]] = Dictionary(wire.sections.map { ($0.id, $0.ids) }, uniquingKeysWith: { a, _ in a })
        let sectionsByID = ordered.mapValues { ids in
            var seen = Set<String>()
            return ids.filter { seen.insert($0).inserted }
        }
        func list(_ id: String) -> [SourcePageEntry] { (sectionsByID[id] ?? []).compactMap { byId[$0] } }
        let easy = list("easy")
        let latest = list("latest").isEmpty ? entries : list("latest")
        let popular = list("popular")
        let pieces = (sectionsByID["latest"] ?? []).compactMap { articleById[$0] }
        let pageArticles = pieces.isEmpty ? articles : pieces

        var sections: [SourcePageSection] = []
        func add(_ s: SourcePageSection) { if !s.isEmpty { sections.append(s) } }
        let best = bestMoments(entries, learnerLevel: learnerLevel,
                               limit: wire.pagination == nil ? Tuning.sourcePageBestMomentsMax : nil)
        switch layout {
        case .shorts:
            add(SourcePageSection(id: "easy", title: "Easy for you", style: .grid, entries: easy))
            add(SourcePageSection(id: "latest", title: "Latest", style: .grid, entries: latest))
            add(SourcePageSection(id: "popular", title: "Popular", style: .grid, entries: popular))
        case .shows:
            add(SourcePageSection(id: "easy", title: "Easy for you", style: .episodes, entries: easy))
            add(SourcePageSection(id: "moments", title: "Best moments", style: .moments, moments: best))
            add(SourcePageSection(id: "latest", title: "Episodes", style: .episodes, entries: latest))
            add(SourcePageSection(id: "popular", title: "Popular", style: .episodes, entries: popular))
        case .podcast:
            add(SourcePageSection(id: "easy", title: "Easy for you", style: .episodes, entries: easy))
            add(SourcePageSection(id: "moments", title: "Highlights", style: .moments, moments: best))
            add(SourcePageSection(id: "latest", title: "Episodes", style: .episodes, entries: latest))
            add(SourcePageSection(id: "popular", title: "Popular", style: .episodes, entries: popular))
        case .music:
            add(SourcePageSection(id: "easy", title: "Easy for you", style: .episodes, entries: easy))
            add(SourcePageSection(id: "latest", title: "Latest songs", style: .episodes, entries: latest))
            add(SourcePageSection(id: "popular", title: "Popular songs", style: .episodes, entries: popular))
        case .news, .articles:
            add(SourcePageSection(id: "articles", title: "At your level", style: .articles, articles: pageArticles))
            add(SourcePageSection(id: "easy", title: "Easy for you", style: .episodes, entries: easy))
            add(SourcePageSection(id: "latest", title: "Videos", style: entries.allSatisfy(\.isShort) ? .grid : .episodes,
                                  entries: latest))
        }

        let profile = wire.profile
        let name = profile.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? ref.name : profile.name
        let header = SourcePageHeader(
            name: name,
            monogram: SourcePageText.monogram(name),
            pictureURL: profile.pictureUrl.flatMap { $0.hasPrefix("https://") ? URL(string: $0) : nil },
            platformLabel: SourcePageText.platformLabel(profile.platform),
            followersText: profile.followerCount.flatMap { SourcePageText.followers($0, platform: profile.platform) },
            coversText: SourcePageText.covers(profile.covers.compactMap { FeedTopic(rawValue: $0) }),
            levelText: SourcePageText.levelRange(profile.levelRange, isArticles: layout == .news,
                                                 learnerLevel: learnerLevel),
            description: profile.description.flatMap { $0.isEmpty ? nil : $0 })
        let notice: String? = wire.pagination == nil && ref.kind == .video && wire.uploads == "unavailable"
            ? "Showing the videos already in Okiri. The channel uploads are unavailable right now." : nil
        let eligibleFollowHandle = wire.followHandle.flatMap { handle -> FeedFollowHandle? in
            guard scope == .personal, (handle.kind == .channel || handle.kind == .outlet),
                  FollowList.isValid(kind: handle.kind, ref: handle.ref)
            else { return nil }
            return FeedFollowHandle(kind: handle.kind, ref: handle.ref, label: name)
        }
        return SourcePageModel(ref: ref, header: header, layout: layout, sections: sections,
                               resume: resume(from: opening, ref: ref, allowsReverse: allowsReverse), notice: notice,
                               continuation: SourcePageContinuation(wire: wire, kind: ref.kind),
                               usesIncrementalContract: wire.pagination != nil, eligibleFollowHandle: eligibleFollowHandle)
    }

    /// An episode as the page shows it, or nil when it cannot play (no valid id or length).
    static func entry(from wire: SourceEpisodeWire, language: FeedLanguage, learnerLevel: CEFRLevel,
                      tree: FeedTopicTree = .bundled) -> SourcePageEntry? {
        guard YouTubeVideoID.isValid(wire.videoId), wire.durationSeconds > 0 else { return nil }
        let title = wire.title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty else { return nil }
        let moments = wire.moments
            .filter { $0.start.isFinite && $0.end.isFinite && $0.start >= 0
                && $0.start < Double(wire.durationSeconds) && $0.end > $0.start }
            .sorted { a, b in
                let da = ease(a.level, learnerLevel), db = ease(b.level, learnerLevel)
                return da != db ? da < db : a.start < b.start
            }
        let thumb = wire.thumbnailUrl.hasPrefix("https://") ? URL(string: wire.thumbnailUrl)
            : URL(string: "https://img.youtube.com/vi/\(wire.videoId)/mqdefault.jpg")
        return SourcePageEntry(
            videoId: wire.videoId, title: title, thumbnailURL: thumb, durationSeconds: wire.durationSeconds,
            isShort: wire.isShort, publishedAt: wire.publishedAt.flatMap(SourcePageText.date), viewCount: wire.viewCount,
            level: wire.reverse ? nil : wire.level, levelIsEstimate: wire.levelIsEstimate,
            levelPending: wire.levelPending && !wire.reverse, inPool: wire.inPool, reverse: wire.reverse,
            topic: wire.topic.flatMap { FeedTopic(rawValue: $0) }, moments: uniqueMoments(moments),
            card: wire.item.flatMap { PoolFeedDecoding.item(from: $0, language: language, tree: tree) })
    }

    /// How far a level is from the learner's for "easy" ordering: one band below = 1, one above = 1.5.
    static func ease(_ level: CEFRLevel?, _ learner: CEFRLevel) -> Double {
        guard let level else { return 100 }
        let d = SourcePageText.rank(level) - SourcePageText.rank(learner)
        return d > 0 ? Double(d) * 1.5 : Double(-d)
    }

    /// Easiest moments first (unlevelled last). Legacy pages capped this section.
    static func bestMoments(_ entries: [SourcePageEntry], learnerLevel: CEFRLevel, limit: Int?) -> [SourcePageMoment] {
        let all = entries.filter { !$0.isShort }.flatMap { e in e.moments.map { SourcePageMoment(entry: e, moment: $0) } }
        let sorted = all.enumerated().sorted { a, b in
            let da = ease(a.element.moment.level, learnerLevel), db = ease(b.element.moment.level, learnerLevel)
            return da != db ? da < db : a.offset < b.offset
        }.map(\.element)
        return Array(sorted.prefix(max(0, limit ?? sorted.count)))
    }

    /// "Keep watching from here": the opening card was a clip of this source with enough left after it.
    static func resume(from item: FeedItem?, ref: SourceRef, allowsReverse: Bool = true) -> SourcePageResume? {
        guard let item, let source = SourceRef.of(item), source.key == ref.key, item.kind == .clip,
              allowsReverse || !ReverseVideo.isReverse(item), let video = item.video,
              let end = video.clipEnd, end.isFinite, end >= 0,
              Double(video.durationSeconds) - end >= Tuning.sourcePageResumeMinRemaining else { return nil }
        return SourcePageResume(videoId: video.videoId, title: item.title, channel: item.source.creator,
                                thumbnailURL: URL(string: video.thumbnailUrl),
                                durationSeconds: video.durationSeconds, startSeconds: end)
    }

    /// The handle Follow uses: a channel by its id, an outlet or Okiri account by its domain ref.
    static func followHandle(for ref: SourceRef, name: String) -> FeedFollowHandle {
        switch ref.kind {
        case .video: return FeedFollowHandle(kind: .channel, ref: ref.id, label: name)
        case .news, .story, .official: return FeedFollowHandle(kind: .outlet, ref: ref.id.lowercased(), label: name)
        }
    }

    // MARK: Play

    /// What tapping an episode plays: from the start, or — an episode above the learner's level with
    /// moments — from its easiest moment ("a hard full episode opens on its easiest moments").
    func playTarget(for entry: SourcePageEntry, learnerLevel: CEFRLevel) -> SourcePlayTarget {
        var start: Double? = nil
        if let level = entry.level, !entry.isShort, let easiest = entry.moments.first,
           SourcePageText.rank(level) - SourcePageText.rank(learnerLevel) >= Tuning.sourcePageHardAboveBands {
            start = easiest.start
        }
        return target(entry, startAt: start)
    }

    /// The Originals tab always opens the whole item from the beginning.
    func originalTarget(for entry: SourcePageEntry) -> SourcePlayTarget {
        target(entry, startAt: nil)
    }

    /// A moment plays only the requested excerpt.
    func playTarget(for moment: SourcePageMoment) -> SourcePlayTarget {
        var target = target(moment.entry, startAt: moment.moment.start)
        target.moment = ClipWindow(start: moment.moment.start, end: moment.moment.end)
        return target
    }

    /// "Keep watching from here".
    func playTarget(for resume: SourcePageResume) -> SourcePlayTarget {
        let pageEntry = allEntries.first { $0.videoId == resume.videoId }
        let video = YTVideo(videoId: resume.videoId, title: resume.title, channel: resume.channel,
                            thumbnailUrl: resume.thumbnailURL?.absoluteString ?? "", durationSeconds: resume.durationSeconds, views: 0)
        return SourcePlayTarget(video: video, startAt: resume.startSeconds, needsFirstPlay: pageEntry.map { !$0.inPool } ?? false,
                                channelId: ref.kind == .video ? ref.id : nil)
    }

    private func target(_ entry: SourcePageEntry, startAt: Double?) -> SourcePlayTarget {
        let video = YTVideo(videoId: entry.videoId, title: entry.title, channel: header.name,
                            thumbnailUrl: entry.thumbnailURL?.absoluteString ?? "", durationSeconds: entry.durationSeconds,
                            views: entry.viewCount ?? 0)
        return SourcePlayTarget(video: video, startAt: startAt, needsFirstPlay: !entry.inPool,
                                channelId: ref.kind == .video ? ref.id : nil)
    }

    // MARK: More

    /// Appends an incremental answer in section order, retaining the header and opening clip.
    func appending(_ next: SourcePageModel) -> SourcePageModel {
        guard ref.key == next.ref.key else { return self }
        var updated = sections
        if continuation == .legacyMore {
            // The old answer repeats its entire inventory and can reorder its curated sections.
            let known = Set(allEntries.map(\.videoId))
            let fresh = next.allEntries.filter { !known.contains($0.videoId) }
            if let index = updated.lastIndex(where: { $0.id == "latest" }) {
                updated[index].entries.append(contentsOf: fresh)
            } else if let latest = next.sections.first(where: { $0.id == "latest" }), !fresh.isEmpty {
                updated.append(SourcePageSection(id: latest.id, title: latest.title, style: latest.style, entries: fresh))
            }
        } else {
            let entries = Self.uniqueEntries(allEntries + next.allEntries)
            let entriesByID = Dictionary(uniqueKeysWithValues: entries.map { ($0.id, $0) })
            for incoming in next.sections {
                if let index = updated.firstIndex(where: { $0.id == incoming.id }) {
                    updated[index].entries = Self.uniqueEntries(updated[index].entries + incoming.entries)
                    var momentIDs = Set(updated[index].moments.map(\.id))
                    updated[index].moments.append(contentsOf: incoming.moments.filter { momentIDs.insert($0.id).inserted })
                    updated[index].articles = Self.uniqueArticles(updated[index].articles + incoming.articles)
                } else {
                    updated.append(incoming)
                }
            }
            for index in updated.indices {
                updated[index].entries = updated[index].entries.map { entriesByID[$0.id] ?? $0 }
                updated[index].moments = updated[index].moments.map {
                    SourcePageMoment(entry: entriesByID[$0.entry.id] ?? $0.entry, moment: $0.moment)
                }
            }
        }
        return SourcePageModel(ref: ref, header: header, layout: layout, sections: updated, resume: resume,
                               notice: next.notice, continuation: next.continuation,
                               usesIncrementalContract: usesIncrementalContract || next.usesIncrementalContract,
                               eligibleFollowHandle: next.eligibleFollowHandle)
    }

    private static func uniqueEntries(_ entries: [SourcePageEntry]) -> [SourcePageEntry] {
        var positions: [String: Int] = [:]
        var unique: [SourcePageEntry] = []
        for entry in entries {
            if let index = positions[entry.id] {
                unique[index].moments = uniqueMoments(unique[index].moments + entry.moments)
            } else {
                positions[entry.id] = unique.count
                unique.append(entry)
            }
        }
        return unique
    }

    private static func uniqueMoments(_ moments: [SourceMomentWire]) -> [SourceMomentWire] {
        var windows = Set<ClipWindow>()
        return moments.filter { windows.insert(ClipWindow(start: $0.start, end: $0.end)).inserted }
    }

    private static func uniqueArticles(_ articles: [FeedItem]) -> [FeedItem] {
        var ids = Set<String>()
        return articles.filter { ids.insert($0.id).inserted }
    }
}

// MARK: - Text

/// The page's English UI text and formatting (pure).
nonisolated enum SourcePageText {
    static func rank(_ level: CEFRLevel) -> Int { (CEFRLevel.allCases.firstIndex(of: level) ?? 0) + 1 }

    static func platformLabel(_ platform: String) -> String {
        switch platform {
        case "youtube": return "YouTube"
        case "news": return "News outlet"
        default: return "By Okiri"
        }
    }

    /// "12.3K followers on YouTube"; nil for a count below zero.
    static func followers(_ count: Int, platform: String) -> String? {
        guard count >= 0 else { return nil }
        let n = compact(count)
        let noun = count == 1 ? "follower" : "followers"
        return platform == "youtube" ? "\(n) \(noun) on YouTube" : "\(n) \(noun)"
    }

    /// 980, 12.3K, 1.2M, 3B (no trailing ".0").
    static func compact(_ n: Int) -> String {
        func fmt(_ v: Double, _ suffix: String) -> String {
            let rounded = (v * 10).rounded(.down) / 10
            let text = rounded == rounded.rounded() ? String(Int(rounded)) : String(format: "%.1f", rounded)
            return text + suffix
        }
        switch n {
        case ..<1_000: return String(max(0, n))
        case ..<1_000_000: return fmt(Double(n) / 1_000, "K")
        case ..<1_000_000_000: return fmt(Double(n) / 1_000_000, "M")
        default: return fmt(Double(n) / 1_000_000_000, "B")
        }
    }

    /// "Covers Music, Sports and Film"; nil with none.
    static func covers(_ topics: [FeedTopic]) -> String? {
        let labels = topics.map(\.label)
        switch labels.count {
        case 0: return nil
        case 1: return "Covers \(labels[0])"
        default: return "Covers \(labels.dropLast().joined(separator: ", ")) and \(labels.last!)"
        }
    }

    /// "Mostly A2–B1" (videos), or "Rewritten at your level (B1)" for an outlet's articles.
    static func levelRange(_ range: SourceProfileWire.LevelRange?, isArticles: Bool, learnerLevel: CEFRLevel) -> String? {
        if isArticles { return "Rewritten at your level (\(learnerLevel.rawValue))" }
        guard let range else { return nil }
        return range.low == range.high ? "Mostly \(range.low.rawValue)" : "Mostly \(range.low.rawValue)–\(range.high.rawValue)"
    }

    /// An entry's level line: "≈ A2", "A2", "Level appears after first watch", or nil (reverse videos show their badge).
    static func level(of entry: SourcePageEntry) -> String? {
        if let level = entry.level { return entry.levelIsEstimate ? "≈ \(level.rawValue)" : level.rawValue }
        if entry.levelPending || !entry.inPool { return "Level appears after first watch" }
        return nil
    }

    /// "3 moments", "1 moment", nil with none.
    static func moments(_ count: Int) -> String? {
        count <= 0 ? nil : count == 1 ? "1 moment" : "\(count) moments"
    }

    /// "4:05", "1:02:03".
    static func duration(_ seconds: Int) -> String {
        let s = max(0, seconds)
        let h = s / 3600, m = (s % 3600) / 60, sec = s % 60
        return h > 0 ? String(format: "%d:%02d:%02d", h, m, sec) : String(format: "%d:%02d", m, sec)
    }

    /// A moment's start, as a timestamp ("12:40").
    static func at(_ seconds: Double) -> String { duration(Int(seconds.isFinite ? seconds : 0)) }

    /// "EN → FR" for a reverse video.
    static func reverseBadge(native: String, target: String) -> String { "\(native.uppercased()) → \(target.uppercased())" }

    /// The initials a page without a picture shows (at most two letters).
    static func monogram(_ name: String) -> String {
        let words = name.split { !$0.isLetter && !$0.isNumber }.prefix(2)
        let letters = words.compactMap(\.first).map { String($0).uppercased() }.joined()
        return letters.isEmpty ? "?" : letters
    }

    static func date(_ iso: String) -> Date? {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        if let d = f.date(from: iso) { return d }
        f.formatOptions = [.withInternetDateTime]
        return f.date(from: iso)
    }
}

// MARK: - Requests (pure)

nonisolated enum SourcePageScope: Hashable, Sendable {
    case personal
    case classroom(String)
}

/// What a page request names.
nonisolated struct SourcePageQuery: Hashable, Sendable {
    let ref: SourceRef
    let languageCode: String
    let level: CEFRLevel
    let nativeCode: String?
    let countryCode: String?
    var more: Bool = false
    var pageVersion: Int? = nil
    var cursor: String? = nil
    var scope: SourcePageScope = .personal
}

nonisolated enum SourcePageEntryCheck: Hashable, Sendable {
    case episode(id: String, moment: ClipWindow?)
    case article(id: String)
}

nonisolated enum SourcePageRequests {
    /// GET `source?kind=&id=&lang=&level=&native=&country=&more=1`.
    static func queryItems(_ q: SourcePageQuery) -> [URLQueryItem] {
        var items = [
            URLQueryItem(name: "kind", value: q.ref.kind.rawValue),
            URLQueryItem(name: "id", value: q.ref.id),
            URLQueryItem(name: "lang", value: q.languageCode),
            URLQueryItem(name: "level", value: q.level.rawValue),
        ]
        if let native = q.nativeCode, !native.isEmpty, native != q.languageCode { items.append(URLQueryItem(name: "native", value: native)) }
        if let country = q.countryCode?.uppercased(), country.count == 2, country.allSatisfy({ $0.isASCII && $0.isLetter }) {
            items.append(URLQueryItem(name: "country", value: country))
        }
        if let version = q.pageVersion {
            items.append(URLQueryItem(name: "pageVersion", value: String(version)))
            if let cursor = q.cursor { items.append(URLQueryItem(name: "cursor", value: cursor)) }
        } else if q.more {
            items.append(URLQueryItem(name: "more", value: "1"))
        }
        return items
    }

    /// GET an exact entry from the current catalogue without loading or changing a listing.
    static func entryQueryItems(_ query: SourcePageQuery, entry: SourcePageEntryCheck) -> [URLQueryItem] {
        var query = query
        query.pageVersion = SourcePageWire.incrementalVersion
        query.cursor = nil
        var items = queryItems(query)
        switch entry {
        case .episode(let id, let moment):
            items.append(URLQueryItem(name: "entryId", value: "episode:\(id)"))
            if let moment {
                items.append(URLQueryItem(name: "start", value: String(moment.start)))
                items.append(URLQueryItem(name: "end", value: String(moment.end)))
            }
        case .article(let id):
            items.append(URLQueryItem(name: "entryId", value: "article:\(id)"))
        }
        return items
    }

    /// POST `source` {action: "play", videoId, channelId, language}: the first play of a page video.
    static func playBody(videoId: String, channelId: String, languageCode: String) -> [String: Any] {
        ["action": "play", "videoId": videoId, "channelId": channelId, "language": languageCode]
    }
}
