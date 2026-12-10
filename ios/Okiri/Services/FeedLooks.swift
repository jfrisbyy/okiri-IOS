//
//  FeedLooks.swift
//  Okiri
//
//  Native kit: which of a post's looks it wears. The feed draws the same kind of
//  content several ways (a caption on the picture, a pull quote, a cover, the
//  words to catch, a song, a spoken episode) so that two posts in a row do not
//  look alike. The choice is a pure function of the post, stable across launches
//  and devices, and never changes what the post is, what it plays or what the
//  learner's answers book: views read it, the ranker never does.
//

import Foundation

/// How a video post presents its caption and title.
nonisolated enum FeedVideoLook: String, CaseIterable, Sendable {
    /// The line being spoken, large on the picture (the default).
    case caption
    /// The line as a pull quote.
    case quote
    /// The post's title as a cover line, the spoken line small under it.
    case cover
    /// The spoken line with the words to catch in it.
    case words
    /// A song: the line as a lyric, the next line waiting under it.
    case lyrics
    /// A spoken-word episode.
    case podcast
}

nonisolated enum FeedLooks {
    /// The looks a full-height video rotates through, and a wide one.
    static let tallRotation: [FeedVideoLook] = [.caption, .quote, .cover, .words]
    static let wideRotation: [FeedVideoLook] = [.caption, .words]

    /// A video post's look. Music is always a song; a post that names itself a podcast is an
    /// episode; everything else takes its place in the rotation by its id.
    static func videoLook(for item: FeedItem) -> FeedVideoLook {
        guard item.kind.isVideo else { return .caption }
        if item.isMusicTagged || item.topic == .music { return .lyrics }
        if isPodcast(item) { return .podcast }
        let rotation = item.kind == .short ? tallRotation : wideRotation
        return rotation[stableIndex(item.id, count: rotation.count)]
    }

    /// Whether the post's own title or channel calls it a podcast.
    static func isPodcast(_ item: FeedItem) -> Bool {
        let text = "\(item.title) \(item.source.creator)".lowercased()
        return podcastMarkers.contains { text.contains($0) }
    }

    private static let podcastMarkers = ["podcast", "balado"]

    /// A stable index in `0..<count` for a key (FNV-1a, so it is the same on every launch and
    /// device — `Hasher` is seeded per process). `salt` gives one post independent choices.
    static func stableIndex(_ key: String, count: Int, salt: String = "") -> Int {
        guard count > 1 else { return 0 }
        var hash: UInt64 = 0xcbf29ce484222325
        for byte in (salt + key).utf8 {
            hash ^= UInt64(byte)
            hash = hash &* 0x100000001b3
        }
        return Int(hash % UInt64(count))
    }
}
