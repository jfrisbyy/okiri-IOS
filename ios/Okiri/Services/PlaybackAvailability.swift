//
//  PlaybackAvailability.swift
//  Okiri
//
//  The owner's rule: Okiri never displays an unavailable video (docs/unavailable-videos.md).
//  View-free so the Linux harness compiles and tests it:
//
//  - what a YouTube IFrame API `onError` code means (2 bad id, 5 HTML5 player error,
//    100 removed or private, 101/150 embedding not allowed — region blocks included —,
//    153 player configuration). Every one of them means "this video will not play here":
//    a feed card is skipped and dropped, Watch shows Okiri's own unavailable state;
//  - the device's country for the `playback_unavailable` report;
//  - the feed's player pool plan: which cards hold one of the few reusable players
//    (the card on screen, the next one, the previous one, then further ahead), and
//    which player each card gets, keeping a card's player when it stays wanted so a
//    swipe only calls play on an already-cued video;
//  - the swipe-to-first-frame clock behind the `playback_first_frame` event.
//
//  `YouTubeEmbedView.swift` (the players and their pool) and `FeedView` act on these.
//

import Foundation

/// Where a video failed to play.
nonisolated enum PlaybackSurface: String, Hashable, Sendable {
    case feed, watch
}

/// One refusal from the YouTube player, for the video it was asked to play.
nonisolated struct PlaybackFailure: Hashable, Sendable {
    let videoId: String
    /// The IFrame API `onError` code (or the direct embed's equivalent).
    let code: Int

    /// What the code says, for logs (never shown: the app shows its own copy).
    var reason: String { PlaybackAvailability.reason(for: code) }
}

nonisolated enum PlaybackAvailability {
    /// IFrame API `onError` codes (developers.google.com/youtube/iframe_api_reference).
    static let badParameter = 2
    static let html5Error = 5
    static let notFound = 100
    static let notEmbeddable = 101
    static let notEmbeddableAlias = 150
    static let playerConfiguration = 153

    /// Every code the player is documented to report. The app treats ANY error as "skip
    /// this video", a code it does not know included (YouTube adds codes; 153 is recent).
    static let knownCodes: Set<Int> = [badParameter, html5Error, notFound, notEmbeddable, notEmbeddableAlias, playerConfiguration]

    /// A short reason for logs.
    static func reason(for code: Int) -> String {
        switch code {
        case badParameter: return "bad video id"
        case html5Error: return "HTML5 player error"
        case notFound: return "removed or private"
        case notEmbeddable, notEmbeddableAlias: return "embedding not allowed (or blocked in this region)"
        case playerConfiguration: return "player configuration"
        default: return "player error \(code)"
        }
    }

    /// An ISO 3166-1 alpha-2 code, upper-cased; nil for anything else ("XX" and "T1"
    /// are Cloudflare's unknowns, never a learner's region).
    static func countryCode(_ raw: String?) -> String? {
        guard let raw else { return nil }
        let code = raw.trimmingCharacters(in: .whitespaces).uppercased()
        guard code.count == 2, code.unicodeScalars.allSatisfy({ ("A"..."Z").contains($0) }),
              code != "XX" else { return nil }
        return code
    }

    /// The device's region: the same value the feed request already sends as
    /// `news.countryCode`, which the server uses for region availability.
    static func deviceCountry(_ locale: Locale = .current) -> String? {
        countryCode(locale.region?.identifier)
    }

    /// A YouTube video id (11 of `A-Za-z0-9_-`).
    static func isVideoId(_ id: String) -> Bool {
        id.utf8.count == 11 && id.unicodeScalars.allSatisfy { s in
            ("A"..."Z").contains(s) || ("a"..."z").contains(s) || ("0"..."9").contains(s) || s == "_" || s == "-"
        }
    }
}

// MARK: - Player pool plan

/// Which feed cards hold one of the reusable players, and which player each one gets.
nonisolated enum FeedPlayerPoolPlan {
    /// Why a card holds a player.
    enum Role: Hashable, Sendable {
        /// On screen: loads (or is already loaded) and plays when the feed lets it.
        case current
        /// The next video card: primed (loaded muted, paused on its first frame), so a
        /// swipe only calls play, and an unavailable video is caught before it is reached.
        case next
        /// The video card just left: kept as it was, for a swipe back.
        case previous
        /// Further ahead: cued only (thumbnail and metadata), primed once it is next.
        case ahead
    }

    struct Want: Hashable, Sendable {
        let id: String
        let role: Role
        /// Load muted and pause on the first frame (current and next).
        var primes: Bool { role == .current || role == .next }
    }

    /// Prepare the visible video and the next actual videos, even across news or practice cards.
    /// A clip without a window needs captions first, so it must be included before it is mountable.
    static func preparationTargets(in items: [FeedItem], currentIndex: Int,
                                   missing: Set<String> = []) -> [FeedItem] {
        guard !items.isEmpty else { return [] }
        let center = min(max(0, currentIndex), items.count - 1)
        let ahead = max(0, Tuning.feedPrepareAhead)
        var targets = items[center].kind.isVideo ? [items[center]] : []
        // Look a little farther past known misses, with a fixed cap even on a completely silent feed.
        var remaining = ahead
        for item in items[(center + 1)...].lazy.filter({ $0.kind.isVideo }).prefix(2 * ahead) {
            guard remaining > 0 else { break }
            if missing.contains(item.id) { continue }
            targets.append(item)
            remaining -= 1
        }
        return targets
    }

    /// The cards that hold a player while `currentIndex` is on screen, most important
    /// first, at most `capacity`: the card on screen, the next video card, the previous
    /// video card, then up to `Tuning.feedPlayerPreloadAhead` video cards ahead in all.
    /// Only cards that may have a player (`FeedPlayerPolicy.canCreatePlayer`) count.
    static func wanted(in items: [FeedItem], currentIndex: Int,
                       capacity: Int = Tuning.feedPlayerPoolSize,
                       ahead: Int = Tuning.feedPlayerPreloadAhead,
                       canMount: (FeedItem) -> Bool = { _ in true }) -> [Want] {
        guard !items.isEmpty, capacity > 0 else { return [] }
        let center = min(max(0, currentIndex), items.count - 1)
        func playable(_ item: FeedItem) -> Bool {
            FeedPlayerPolicy.canCreatePlayer(for: item) && canMount(item)
        }
        var out: [Want] = []
        if playable(items[center]) { out.append(Want(id: items[center].id, role: .current)) }
        var forward: [String] = []
        for item in items[(center + 1)...] {
            if forward.count >= ahead { break }
            if playable(item) { forward.append(item.id) }
        }
        let previous = center > 0 ? items[..<center].last(where: playable)?.id : nil
        if let first = forward.first { out.append(Want(id: first, role: .next)) }
        if let previous { out.append(Want(id: previous, role: .previous)) }
        for id in forward.dropFirst() { out.append(Want(id: id, role: .ahead)) }
        return Array(out.prefix(capacity))
    }

    /// The pool's slots after a move: a slot whose card is still wanted keeps it (no
    /// reload); every other slot is free for the wanted cards without one, in priority
    /// order. Slots are added up to `capacity` when more cards are wanted than slots exist;
    /// a slot left without a card is nil (its player stays warm, paused).
    static func assign(wanted: [String], slots: [String?], capacity: Int = Tuning.feedPlayerPoolSize) -> [String?] {
        let wantedSet = Set(wanted)
        var out: [String?] = slots.map { id in id.flatMap { wantedSet.contains($0) ? $0 : nil } }
        let target = min(max(0, capacity), wanted.count)
        if out.count < target { out += Array(repeating: nil, count: target - out.count) }
        let held = Set(out.compactMap { $0 })
        var missing = wanted.filter { !held.contains($0) }[...]
        for index in out.indices where out[index] == nil {
            guard let id = missing.popFirst() else { break }
            out[index] = id
        }
        return out
    }
}

// MARK: - Swipe to first frame

/// Times a swipe: from a video card coming on screen to its player PLAYING, once per
/// appearance. A card that leaves first, or a wait longer than
/// `Tuning.feedFirstFrameMaxMilliseconds` (the learner paused, the app went away),
/// reports nothing.
nonisolated struct FeedFirstFrameClock: Hashable, Sendable {
    private var pendingId: String?
    private var startedAt: Date = .distantPast
    private var preloaded = false

    /// A card came on screen; `preloaded` = its player was primed before.
    mutating func cardShown(_ id: String, at now: Date, preloaded: Bool) {
        pendingId = id
        startedAt = now
        self.preloaded = preloaded
    }

    /// The card on screen stopped being timed (it left, or failed).
    mutating func cancel() { pendingId = nil }

    /// The player of `id` started playing: the measurement, once.
    mutating func playing(_ id: String, at now: Date) -> (milliseconds: Int, preloaded: Bool)? {
        guard pendingId == id else { return nil }
        pendingId = nil
        let ms = Int((now.timeIntervalSince(startedAt) * 1000).rounded())
        guard ms >= 0, ms <= Tuning.feedFirstFrameMaxMilliseconds else { return nil }
        return (ms, preloaded)
    }
}

// MARK: - The store's record

extension AppStore {
    /// The player refused `videoId` (feed card or Watch): it is never shown again on this
    /// device (`FeedTaste.unplayableVideoIds`, also sent to the server as an exclusion),
    /// and the first refusal per video is reported as `playback_unavailable`, which the
    /// server turns into feed exclusions once enough installs report it. No taste signal:
    /// the learner did nothing. Returns true the first time the video is recorded.
    @discardableResult
    func recordUnplayable(itemId: String, videoId: String, code: Int, surface: PlaybackSurface, preloaded: Bool?,
                          language: String, now: Date = Date()) -> Bool {
        let first = !feedTaste.isUnplayable(videoId: videoId)
        var taste = feedTaste
        taste.markUnplayable(videoId: videoId)
        feedTaste = taste
        save(pushToCloud: false)
        if first {
            telemetry.record(TelemetryEvents.playbackUnavailable(itemId: itemId, videoId: videoId, code: code, surface: surface,
                                                                 country: PlaybackAvailability.deviceCountry(),
                                                                 preloaded: preloaded),
                             language: language, now: now)
        }
        return first
    }
}
