//
//  FeedPlayback.swift
//  Okiri
//
//  The For You screen's decisions, view-free so the Linux harness compiles and
//  tests them: which cards keep a live player (the one on screen and its
//  neighbours, so the next one preloads), whether the card on screen plays,
//  where a player must seek to stay inside its window (clip loop, Short loop),
//  how much of a card was really watched, how much of a subtitle line has been
//  spoken, which word a subtitle tap looks up, what screen state the feed is in,
//  and how a quick-check option reads once answered.
//
//  `FeedView` and its cards only report what happened and draw what these say.
//  No French is authored here.
//

import Foundation

/// The player asset and prepared window of a catalogue item.
nonisolated struct FeedReturnPlaybackTarget: Hashable, Sendable {
    let assetID: String
    let clipWindow: ClipWindow?

    init(assetID: String, clipWindow: ClipWindow?) {
        self.assetID = assetID
        self.clipWindow = clipWindow
    }

    init?(item: FeedItem) {
        guard item.kind.isVideo, let video = item.video,
              item.kind != .clip || video.clipWindow != nil else { return nil }
        self.init(assetID: video.videoId, clipWindow: video.clipWindow)
    }
}

/// A producer can stage a return to a canonical catalogue item for this feed activation.
nonisolated struct FeedScopedReturn: Hashable, Sendable {
    let id: UUID
    let scope: FeedTasteScope
    let itemID: String
    var expectedPlayback: FeedReturnPlaybackTarget? = nil

    func matches(_ item: FeedItem) -> Bool {
        guard item.id == itemID, item.kind.isContent else { return false }
        return expectedPlayback == nil || FeedReturnPlaybackTarget(item: item) == expectedPlayback
    }
}

/// What qualified on screen. `playback` comes from the presented card, independently of the requested asset.
nonisolated struct FeedQualifiedReturn: Hashable, Sendable {
    let request: FeedScopedReturn
    let itemID: String
    let playback: FeedReturnPlaybackTarget?
    let presentedAt: Date
}

/// One catalogue item that met the feed's visibility and dwell rules.
nonisolated struct FeedQualifiedImpression: Hashable, Sendable {
    let scope: FeedTasteScope
    let itemID: String
}

// MARK: - Players

nonisolated enum FeedPlayerPolicy {
    /// Ids of the video cards that keep a live player while `currentIndex` is
    /// on screen: the card itself and up to `Tuning.feedPlayerKeepDistance`
    /// either side (so the next card is already loaded). Every other player is
    /// torn down.
    static func retainedIds(in items: [FeedItem], currentIndex: Int) -> Set<String> {
        guard !items.isEmpty else { return [] }
        let distance = max(0, Tuning.feedPlayerKeepDistance)
        let center = min(max(0, currentIndex), items.count - 1)
        let lower = max(0, center - distance)
        let upper = min(items.count - 1, center + distance)
        return Set(items[lower...upper].filter { $0.kind.isVideo }.map { $0.id })
    }

    /// Whether a card's player may be created yet: a Short at once, a clip once
    /// its window is chosen (so it starts at the clip, never at 0:00).
    static func canCreatePlayer(for item: FeedItem) -> Bool {
        item.kind.isVideo && item.playWindow != nil
    }

    /// Where a card's player opens: a clip at its window's start, a Short at 0
    /// (nil = the embed's own start).
    static func playerStart(for item: FeedItem) -> Double? {
        guard item.kind == .clip else { return nil }
        return item.video?.clipWindow?.start
    }

    /// Only the card on screen plays, and only while the feed is visible, no
    /// sheet or full-screen view covers it, and the learner has not paused it.
    static func shouldPlay(isCurrent: Bool, screenVisible: Bool, overlayPresented: Bool, userPaused: Bool) -> Bool {
        isCurrent && screenVisible && !overlayPresented && !userPaused
    }

    /// Where the player must seek to stay inside `window` at `time`, nil while
    /// it is inside. The window's end is pulled in to just before the player's
    /// own end (`Tuning.feedLoopEndMarginSeconds`) so a Short whose stated length
    /// rounds past the real one still loops instead of stopping on the end screen.
    static func seekTarget(window: ClipWindow, time: Double, playerDuration: Double) -> Double? {
        guard time.isFinite else { return window.start }
        var end = window.end
        if playerDuration.isFinite, playerDuration > 0 {
            end = min(end, playerDuration - Tuning.feedLoopEndMarginSeconds)
        }
        guard end > window.start else { return nil }
        return ClipWindow(start: window.start, end: end).seekTarget(at: time)
    }

    /// How far through its window the player is, 0…1 (the clip progress line).
    static func progress(in window: ClipWindow, time: Double) -> Double {
        guard window.duration > 0, time.isFinite else { return 0 }
        return min(1, max(0, (time - window.start) / window.duration))
    }

    /// The seconds a "Full episode" opens the whole video at: the end of the
    /// clip (the learner just watched up to there), nil for a Short or a clip
    /// with no window yet.
    static func fullVideoStart(for item: FeedItem) -> Double? {
        guard item.kind == .clip, let window = item.video?.clipWindow else { return nil }
        return window.end
    }

    /// Whether a card shows its player's web view: only from the video's first real
    /// frame, and never once the player refused it. Until then the card's thumbnail (the
    /// poster) is what shows, so YouTube's loading screen and its "video unavailable"
    /// page are never on screen (docs/unavailable-videos.md).
    static func showsVideo(hasFrame: Bool, failed: Bool) -> Bool {
        hasFrame && !failed
    }

    /// Whether the card on screen shows a spinner over its poster: it should play, and
    /// no frame has come yet (a refused video is skipped, never spun on).
    static func showsSpinner(shouldPlay: Bool, hasFrame: Bool, failed: Bool) -> Bool {
        shouldPlay && !hasFrame && !failed
    }

    /// The accessibility identifier of the feed's one mounted player (never spoken): it says whether the player's
    /// own view sits in the card, which is what the UI tests check after every swipe.
    static func playerIdentifier(isShown: Bool) -> String {
        isShown ? "feed-video-player" : "feed-video-player-detached"
    }

    /// The card after `id` in the feed (where "Not interested" moves on to).
    static func nextId(after id: String?, in items: [FeedItem]) -> String? {
        guard let id, let index = items.firstIndex(where: { $0.id == id }) else { return nil }
        let next = index + 1
        return items.indices.contains(next) ? items[next].id : nil
    }

    /// Neighbor after a refusal, skipping every card of the same failed video.
    static func recoveryId(after item: FeedItem, in items: [FeedItem]) -> String? {
        guard let index = items.firstIndex(where: { $0.id == item.id }), let video = item.video else { return nil }
        return items.dropFirst(index + 1).first { $0.video?.videoId != video.videoId }?.id
    }
}

// MARK: - Pager

/// Which post the feed is on. The feed bugs of 11 December ("audio plays but the picture is frozen", "it just
/// auto scrolls back up") came from a current post that could differ from the post on screen: it followed the
/// scroll position while a drag was only beginning, and a drag judged "short" by its length at lift was pulled
/// back afterwards although its speed had carried it to the next post. The rules here:
///   • the current post changes only when the scroll view has SETTLED on another post, or when the feed itself
///     asks for a post while it is settled (`setPage`);
///   • a drag that ends where it began leaves the current post alone, whatever the position reported on the way;
///   • a finger resting on the feed moves nothing and unsettles nothing;
///   • content can move with no phase reported at all (opening on a saved position does: the scroll view jumps
///     there silently), so content that moves off its resting place unsettles the feed whether or not a phase
///     said so, and content that then lies still settles it again. The same watch is the safeguard should an
///     "idle" report ever go missing: content lying still where it last rested, or where the lifted finger sent
///     it, is settled whatever was last reported. (No missing report has been observed.)
/// Where a gesture comes to rest is decided once, when the finger lifts (`FeedPagerPlan`); nothing scrolls the
/// feed back afterwards.
nonisolated struct FeedPagerState: Equatable, Sendable {
    /// SwiftUI's `ScrollPhase`, view-free.
    enum Phase: Equatable, Sendable {
        case idle, tracking, interacting, decelerating, animating
    }

    /// The post that owns playback, the player's view and the learning evidence.
    private(set) var currentID: String?
    /// The scroll view rests on a post (a touch that has moved nothing leaves it so).
    private(set) var isSettled = true
    /// Where the content rested when the current post was last confirmed (nil: not known yet).
    private(set) var restOffset: Double?
    /// The last phase the scroll view reported.
    private(set) var lastPhase: Phase = .idle

    init() {}

    /// The scroll view changed phase at content offset `offset`, in a container `container` high, with its
    /// position reporting `positionID`. Returns whether the current post changed.
    @discardableResult
    mutating func phaseChanged(to phase: Phase, offset: Double, container: Double, positionID: String?) -> Bool {
        lastPhase = phase
        switch phase {
        case .tracking:
            // A finger on a resting feed: nothing has moved. On a moving feed it stays unsettled.
            if isSettled, restOffset == nil { restOffset = offset }
            return false
        case .interacting, .decelerating, .animating:
            if isSettled, restOffset == nil { restOffset = offset }
            isSettled = false
            return false
        case .idle:
            isSettled = true
            let before = currentID
            if let rest = restOffset, currentID != nil,
               abs(offset - rest) < max(1, container * Tuning.feedPagerSamePostShare) {
                // Back on the post it left: a short drag, or a touch.
                restOffset = offset
                return false
            }
            restOffset = offset
            if let positionID { currentID = positionID }
            return currentID != before
        }
    }

    /// The scroll position has reported `positionID` for `Tuning.feedPagerHoldMilliseconds` with the feed at rest:
    /// cards came or went under a resting feed, or the report arrived after the scroll had settled.
    @discardableResult
    mutating func positionHeld(_ positionID: String?, offset: Double?) -> Bool {
        guard isSettled, let positionID, positionID != currentID else { return false }
        currentID = positionID
        if let offset { restOffset = offset }
        return true
    }

    /// Whether content at `offset` has left its resting place while the pager still reads the feed as settled.
    func hasLeftRest(at offset: Double) -> Bool {
        guard isSettled, let rest = restOffset else { return false }
        return abs(offset - rest) > Tuning.feedPagerRestTolerance
    }

    /// The content moved to `offset`. Off its resting place the feed is not settled, whether or not the scroll
    /// view reported a phase for it. Returns whether that changed.
    @discardableResult
    mutating func contentMoved(to offset: Double) -> Bool {
        guard hasLeftRest(at: offset) else { return false }
        isSettled = false
        return true
    }

    /// The content has lain still at `offset` for `Tuning.feedPagerQuietMilliseconds` while the feed was not
    /// settled. It is settled when it lies where it last rested (the post has not changed), where the lifted
    /// finger sent it (`target`), or anywhere when no gesture was reported at all (the page's size changed under
    /// it). A finger holding the feed between two posts settles nothing. Returns whether the feed settled.
    @discardableResult
    mutating func contentQuiet(at offset: Double, target: Double?, positionID: String?) -> Bool {
        guard !isSettled else { return false }
        if let rest = restOffset, abs(offset - rest) <= Tuning.feedPagerRestTolerance, currentID != nil {
            isSettled = true
            return true
        }
        let reached = target.map { abs(offset - $0) <= Tuning.feedPagerRestTolerance } ?? false
        guard reached || lastPhase == .idle || lastPhase == .tracking else { return false }
        isSettled = true
        restOffset = offset
        if let positionID { currentID = positionID }
        return true
    }

    /// The feed asks for a post (the first page, a restored position, "next" after a practice card). At rest it
    /// is current at once; during a scroll the settle decides.
    @discardableResult
    mutating func setPage(_ id: String?) -> Bool {
        restOffset = nil
        guard isSettled, id != currentID else { return false }
        currentID = id
        return true
    }
}

/// A drag witnessed by the outer feed while its scroll view was stationary. Native
/// interaction cancels the probe, so a regular lift can never also turn a second page.
nonisolated struct FeedSwipeProbe {
    private var origin: String?

    mutating func observe(on id: String?) { origin = id }
    mutating func cancel() { origin = nil }

    func destination(current: String?, index: Int, count: Int, dx: Double, dy: Double, height: Double) -> Int? {
        guard let origin, origin == current, height > 0, dy.isFinite,
              abs(dy) > abs(dx) * 1.5, abs(dy) >= height * Tuning.feedPagerDragShare else { return nil }
        let next = index + (dy < 0 ? 1 : -1)
        return (0..<count).contains(next) ? next : nil
    }
}

/// Where a finger lifting off the feed lets it come to rest.
nonisolated enum FeedPagerPlan {
    /// Every post, including a wide clip or the footer, fills exactly one viewport.
    static func page(at offset: Double, count: Int, container: Double) -> (index: Int, distance: Double)? {
        guard offset.isFinite, container.isFinite, container > 0, count > 0 else { return nil }
        let index = Int(max(0, min(Double(count - 1), (offset / container).rounded())))
        return (index, abs(offset - Double(index) * container))
    }

    /// A decisive drag works without momentum, and a short flick can still turn the page
    /// on momentum alone. The destination is always at most one page from the gesture's start.
    static func snap(start: Double, projected: Double, released: Double? = nil,
                     velocity: Double? = nil, container: Double, content: Double) -> Double? {
        guard start.isFinite, projected.isFinite, container.isFinite, container > 0,
              content.isFinite, content > 0 else { return nil }
        let projection = projected - start
        var drag = (released ?? start) - start
        // Geometry can lag the finger by a frame or more. UIKit's normal deceleration retains
        // 0.998 of the velocity each millisecond, so the projected coast is v * r / (1 - r).
        // Only use the inferred release if it lies between the start and the projected stop.
        if let velocity, velocity.isFinite {
            let rate = 0.998
            let inferred = projection - velocity * rate / (1 - rate)
            if inferred.sign == projection.sign, abs(inferred) <= abs(projection), abs(inferred) > abs(drag) {
                drag = inferred
            }
        }
        let step: Double
        if abs(projection) >= container * Tuning.feedPagerStayShare {
            step = projection < 0 ? -1 : 1
        } else if drag.isFinite && abs(drag) >= container * Tuning.feedPagerDragShare {
            step = drag < 0 ? -1 : 1
        } else {
            step = 0
        }
        let last = max(0, (content / container).rounded() - 1)
        let origin = min(last, max(0, (start / container).rounded()))
        return min(last, max(0, origin + step)) * container
    }
}

// MARK: - Watching

/// Seconds of a card really watched: forward playback steps only. A seek, a
/// loop back to the window's start or a stall longer than
/// `Tuning.feedWatchMaxStepSeconds` adds nothing, so a skipped-through card
/// never reads as watched.
nonisolated struct FeedWatchMeter: Hashable, Sendable {
    private(set) var watchedSeconds: Double = 0
    private var lastTime: Double? = nil

    init() {}

    /// One playback time sample from the player.
    mutating func observe(time: Double, isPlaying: Bool) {
        guard time.isFinite else { return }
        defer { lastTime = time }
        guard isPlaying, let last = lastTime else { return }
        let step = time - last
        if step > 0 && step <= Tuning.feedWatchMaxStepSeconds { watchedSeconds += step }
    }

    /// Playback paused or jumped: the next sample starts a new run.
    mutating func breakRun() { lastTime = nil }
}

// MARK: - Subtitles

nonisolated enum FeedSubtitleProgress {
    /// How many of a line's `wordCount` words have been spoken at `time`: the
    /// words are paced evenly over the line's duration, the word being spoken
    /// counts, and a line with no duration is shown whole.
    static func spokenWordCount(wordCount: Int, segment: TranscriptSegment, at time: Double) -> Int {
        guard wordCount > 0 else { return 0 }
        guard segment.duration > 0, time.isFinite else { return wordCount }
        if time < segment.start { return 0 }
        let fraction = (time - segment.start) / segment.duration
        return min(wordCount, max(1, Int((fraction * Double(wordCount)).rounded(.up))))
    }
}

// MARK: - Word lookup

nonisolated enum FeedWordLookup {
    /// The word a subtitle tap looks up, nil when there is nothing to look up:
    /// surrounding punctuation off, at least two characters and a letter
    /// (the Watch player's rule, talkmedia-11-6).
    static func word(from raw: String) -> String? {
        let clean = raw.trimmingCharacters(in: CharacterSet(charactersIn: ".,;:!?\"'()«»…-"))
            .trimmingCharacters(in: .whitespaces)
        guard clean.count >= 2, TranscriptCapture.isLookupable(clean) else { return nil }
        return clean
    }

    /// Where a feed subtitle's French came from, for the capture sheet. The feed
    /// keeps feed-language lines only; a video whose own audio is in the feed
    /// language has its own captions fetched first (`TranscriptService`), while
    /// a video admitted only for its captions can only have had them translated
    /// by the platform. The card quotes a line only when it is the video's own.
    static func origin(for video: FeedVideo?) -> TranscriptOrigin {
        guard let video, video.isTargetLanguageAudio, !video.requiresTargetTranscript else { return .providerTranslated }
        return .nativeFrench
    }
}

// MARK: - Screen state

/// What the For You screen shows as a whole.
nonisolated enum FeedScreenState: Hashable, Sendable {
    /// The feed is closed (never today: `FeedGate`).
    case locked
    /// The first page is on its way.
    case loading
    /// Cards to page through.
    case feed
    /// Nothing loaded and a source said the device is offline.
    case offline
    /// Nothing to show (every kind hidden, or the sources came back empty).
    case empty

    static func resolve(isOpen: Bool, hasLoaded: Bool, isLoading: Bool, itemCount: Int,
                        videoFailure: MediaServiceFailure?, newsFailure: NewsFailure?) -> FeedScreenState {
        guard isOpen else { return .locked }
        if itemCount > 0 { return .feed }
        if !hasLoaded || isLoading { return .loading }
        if videoFailure == .offline || newsFailure == .offline { return .offline }
        return .empty
    }
}

// MARK: - Card chrome

nonisolated enum FeedChromeRules {
    /// Content cards can be saved to the Profile grid; practice cards (quick
    /// checks, speaking prompts) cannot: they are not clips to come back to.
    static func allowsSave(_ kind: FeedKind) -> Bool { kind.isContent }

    /// A double tap likes a card and never unlikes it (the heart does that).
    static func doubleTapLikes(isLiked: Bool) -> Bool { !isLiked }

    /// The source pill: "creator · platform".
    static func sourceLine(_ source: FeedSource) -> String {
        let creator = source.creator.trimmingCharacters(in: .whitespacesAndNewlines)
        // FE-8: an Okiri summary's creator is Okiri itself: "Okiri", not "Okiri · Okiri".
        if creator.isEmpty || creator.caseInsensitiveCompare(source.platform.label) == .orderedSame {
            return source.platform.label
        }
        return "\(creator) · \(source.platform.label)"
    }
}

// MARK: - Quick checks

/// How one option of an answered quick check reads.
nonisolated enum FeedQuickCheckOptionState: Hashable, Sendable {
    /// Not answered yet.
    case open
    /// The right meaning (shown once answered, whichever was picked).
    case correct
    /// The learner's wrong pick.
    case wrong
    /// Another wrong meaning, faded once answered.
    case faded

    static func state(option: Int, chosen: Int?, correctIndex: Int) -> FeedQuickCheckOptionState {
        guard let chosen else { return .open }
        if option == correctIndex { return .correct }
        if option == chosen { return .wrong }
        return .faded
    }
}

// MARK: - Full video

extension FeedItem {
    /// The whole YouTube video behind a Short or clip card, for the Watch player.
    nonisolated var fullVideo: YTVideo? {
        guard let video else { return nil }
        return YTVideo(
            videoId: video.videoId,
            title: title,
            channel: source.creator,
            thumbnailUrl: video.thumbnailUrl,
            durationSeconds: video.durationSeconds,
            views: 0, reviewedScriptLocator: video.reviewedScriptLocator
        )
    }
}
