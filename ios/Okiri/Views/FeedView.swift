//
//  FeedView.swift
//  Okiri
//
//  Vertical feed, with one settled page owning playback and learning evidence.

import Foundation
import Observation
import SwiftUI

/// In-flight results belong to the Home selection that started them.
final class FeedHomeActivation {
    var epoch = UUID()
}

struct FeedHomeActions {
    /// Bumped by the home when something the Today card shows may have changed
    /// (a lesson or Learn closed), so the card re-reads the store.
    var refreshToken: Int = 0
    /// One of the home's covers (Learn, Profile, a lesson) is over the feed.
    var isCovered: Bool = false
    var openLearn: () -> Void
    var selection = FeedSelection()
    var scope: FeedSelectionScope? = nil
    var activation: FeedHomeActivation? = nil
    var openPicker: () -> Void = {}
    var resetFormats: () -> Void = {}
    /// Native kit: leave an empty Following for For you.
    var showForYou: () -> Void = {}
    /// A Today card start: continue the lesson, mix it up, review.
    var start: (LearnStart) -> Void
    /// The feed's own sheets and covers came or went (for `AppStore.setHomePresenting`).
    var overlayChanged: (Bool) -> Void = { _ in }
    var scopedReturn: FeedScopedReturn? = nil
    var onQualifiedImpression: (FeedQualifiedImpression) -> Void = { _ in }
    var onQualifiedReturn: (FeedQualifiedReturn) -> Bool = { _ in false }
}

/// The Personal feed. Home owns navigation when it mounts the feed.
struct FeedView: View {
    @Environment(AppStore.self) private var store
    private let home: FeedHomeActions?
    private let adaptiveMaterial: AdaptiveMaterialProvider

    init(home: FeedHomeActions? = nil, adaptiveMaterial: AdaptiveMaterialProvider = .unavailable) {
        self.home = home
        self.adaptiveMaterial = adaptiveMaterial
    }

    var body: some View {
        FeedScreen(store: store, home: home, adaptiveMaterial: adaptiveMaterial)
            .id(store.feedActivationID)
    }
}

private enum Layout {
    /// Height the top bar takes below the status bar.
    static let topBar: CGFloat = 60
    /// Height of the source pill row the cards keep clear of.
    static let pillRow: CGFloat = 58
    static let statusIcon: CGFloat = 72
    static let noticeRadius: CGFloat = 18
}

// MARK: - Presentation values

/// A subtitle word on its way to the capture sheet.
private struct FeedWordSelection: Identifiable {
    let id = UUID()
    let word: String
    let context: String
    let origin: TranscriptOrigin
    /// FE-8: the card the word was tapped on (its lexical profile stamps a saved gap).
    var itemId: String? = nil
}

/// A word tapped in a post's transcript, waiting for the transcript sheet to close.
private struct FeedTranscriptWord {
    let item: FeedItem
    let word: String
    let line: String
}

/// The Watch player opened from a card.
private struct FeedWatchRequest: Identifiable {
    let id = UUID()
    let video: YTVideo
    let startAt: Double?
    /// The card it was opened from ("Next video" moves past it if the video will not play).
    var cardId: String? = nil
}

/// Only gestures get a new destination. Programmatic jumps keep their requested post.
private nonisolated struct FeedPagerBehavior: ScrollTargetBehavior {
    /// Where the last lifted finger sent the feed: the pager reads it when the content has come to lie still.
    let sentTo: FeedPagerNumber
    /// Live content position, sampled without adding a competing drag recognizer to the cards.
    let offset: FeedPagerNumber
    /// Set (to 1) while a finger is dragging the feed. Only a gesture is placed by this rule: a scroll the feed
    /// itself asks for (opening on a saved position, "next" after a practice card) is left as SwiftUI computes it
    /// and checked afterwards (`FeedScreen.confirmAskedPage`). Snapping one to the nearest laid-out post sent a
    /// feed that opened on its second post to its first (simulator, 11 December: asked for 96, the lazy stack's
    /// estimate, and aligned to 0), with the second post still the one that played.
    let finger: FeedPagerNumber
    #if DEBUG
    /// `-okiri-pager-native`: SwiftUI's own paging alone, to compare against in the UI tests.
    var native = false
    /// What each lift was given and where it was sent, for the debug trail.
    var lifts: FeedPagerLifts? = nil
    #endif

    func updateTarget(_ target: inout ScrollTarget, context: TargetContext) {
        // A finger's lift, or a scroll the feed asked for? The scroll view does not always report "interacting"
        // before a quick flick (seen on the simulator), but a flick has speed and a scroll the feed asks for
        // has none.
        let byFinger = finger.get() != nil || context.velocity.dy != 0
        #if DEBUG
        let proposed = Double(target.rect.minY)
        if native {
            ViewAlignedScrollTargetBehavior(limitBehavior: .alwaysByOne).updateTarget(&target, context: context)
        } else if byFinger {
            place(&target, context: context)
        }
        lifts?.add("\(byFinger ? "lift" : "asked") start \(Int(context.originalTarget.rect.minY)) y \(Int(offset.get() ?? proposed)) proposed \(Int(proposed)) v \(Int(context.velocity.dy * 1_000)) -> \(Int(target.rect.minY))")
        #else
        if byFinger { place(&target, context: context) }
        #endif
        sentTo.set(Double(target.rect.minY))
    }

    private func place(_ target: inout ScrollTarget, context: TargetContext) {
        let start = Double(context.originalTarget.rect.minY)
        // Without velocity the proposed stop is the actual release point, even if the final
        // scroll geometry update has not reached the view yet.
        let projected = Double(target.rect.minY)
        let released = context.velocity.dy == 0 ? projected : offset.get()
        guard let edge = FeedPagerPlan.snap(start: start, projected: projected, released: released,
                                           container: Double(context.containerSize.height),
                                           content: Double(context.contentSize.height)) else { return }
        target.rect.origin.y = CGFloat(edge)
        target.rect.size.height = context.containerSize.height
        target.anchor = .top
    }
}

/// A number the scroll view's callbacks leave for the pager (the content's offset, the offset a lifted finger
/// sent it to). A reference, so writing it on every scroll frame redraws nothing.
private nonisolated final class FeedPagerNumber: @unchecked Sendable {
    private let lock = NSLock()
    private var value: Double?

    func set(_ next: Double?) {
        lock.lock(); defer { lock.unlock() }
        value = next
    }

    func get() -> Double? {
        lock.lock(); defer { lock.unlock() }
        return value
    }
}

#if DEBUG
/// What the pager's behaviour saw at each lift, left for the debug trail (the behaviour runs off the main actor's
/// isolation and cannot write the trail itself).
private nonisolated final class FeedPagerLifts: @unchecked Sendable {
    private let lock = NSLock()
    private var notes: [String] = []

    func add(_ note: String) {
        lock.lock(); defer { lock.unlock() }
        notes.append(note)
        if notes.count > 12 { notes.removeFirst(notes.count - 12) }
    }

    func drain() -> [String] {
        lock.lock(); defer { lock.unlock() }
        let drained = notes
        notes = []
        return drained
    }
}
#endif

/// A post the feed asked the scroll view for and has yet to see on screen (`FeedScreen.confirmAskedPage`).
private struct FeedPagerAsk: Equatable {
    let id: String
    var attempt = 0
    var token = UUID()
}

/// A scroll asked of the scroll view itself, to a post by id (each request is new).
private struct FeedPagerJump: Equatable {
    let id: String
    let token = UUID()
}

/// The scroll position's report and whether the feed rests: a report that holds while it rests is adopted.
private struct FeedPagerHold: Equatable {
    let positionID: String?
    let settled: Bool
}

#if DEBUG
/// `-okiri-feed-debug`: the pager's last few state changes, drawn over the feed so a UI test's screen
/// recording shows which path moved it. Never on without the launch argument; compiled out of release.
@Observable
@MainActor
final class FeedDebugTrail {
    static let shared = FeedDebugTrail()
    static let isOn = ProcessInfo.processInfo.arguments.contains("-okiri-feed-debug")
    private(set) var lines: [String] = []
    /// The last 80 lines, for the UI tests (the readout's accessibility label; the screen shows 16).
    private(set) var history: [String] = []
    @ObservationIgnored private var count = 0

    func note(_ text: String) {
        guard Self.isOn else { return }
        count += 1
        lines.append("\(count) \(text)")
        if lines.count > 16 { lines.removeFirst(lines.count - 16) }
        history.append("\(count) \(text)")
        if history.count > 80 { history.removeFirst(history.count - 80) }
    }

    static func short(_ id: String?) -> String { id.map { String($0.suffix(7)) } ?? "nil" }
}

private struct FeedDebugReadout: View {
    let current: String?
    let scroll: String?
    let idle: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 1) {
            Text("cur \(FeedDebugTrail.short(current)) scr \(FeedDebugTrail.short(scroll)) idle \(idle ? 1 : 0)")
            ForEach(Array(FeedDebugTrail.shared.lines.enumerated()), id: \.offset) { _, line in
                Text(line)
            }
        }
        .font(.system(size: 9, design: .monospaced))
        .foregroundStyle(.white)
        .padding(4)
        .background(Color.black.opacity(0.75))
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 150)
        .accessibilityHidden(true)
        // What the UI tests read: whether the pager holds the feed to be settled on its post.
        .overlay(alignment: .topLeading) {
            Color.clear
                .frame(width: 1, height: 1)
                .accessibilityElement()
                .accessibilityIdentifier("feed-debug-pager")
                .accessibilityLabel(FeedDebugTrail.shared.history.joined(separator: " / "))
                .accessibilityValue(pagerValue)
        }
        .allowsHitTesting(false)
    }

    private var pagerValue: String {
        if idle { return "settled" }
        return "moving"
    }
}
#endif

private struct ImpressionActivation: Equatable {
    var cardID: String?
    var isActive: Bool
}

private enum FeedPendingAction {
    case watchFull(String)
    case readArticle(String)

    var itemID: String {
        switch self {
        case .watchFull(let id), .readArticle(let id): return id
        }
    }
}

// MARK: - Player cache

/// The cards' players and how much of each card was watched. The players come from
/// the shared pool of reusable web views (`YouTubePlayerPool`, docs/unavailable-videos.md):
/// which cards hold one is `FeedPlayerPoolPlan`'s call (the card on screen, the next
/// one primed, the previous one), and a swipe only plays an already-loaded video.
@MainActor
private final class FeedPlayerCache {
    private static weak var owner: FeedPlayerCache?
    private static var poolGeneration: UUID?
    private let pool = YouTubePlayerPool.shared
    private var meters: [String: FeedWatchMeter] = [:]

    var ownsPool: Bool { Self.owner === self }

    func claim(generation: UUID, onFailure: @escaping (String, PlaybackFailure, Bool) -> Void) {
        if let previous = Self.poolGeneration, previous != generation { pool.resetFeedControllers() }
        Self.poolGeneration = generation
        Self.owner = self
        pool.onFailure = { [weak self] itemID, failure, preloaded in
            guard self?.ownsPool == true, Self.poolGeneration == generation else { return }
            onFailure(itemID, failure, preloaded)
        }
    }

    /// The card's player, when the pool gave it one (read in the view body: the pool is
    /// observed, so a card re-renders when it gains or loses its player).
    func controller(for item: FeedItem) -> YouTubePlayerController? {
        ownsPool ? pool.controller(for: item.id) : nil
    }

    /// Hand the pool's players to the cards around `currentIndex`.
    func sync(_ model: FeedModel, currentIndex: Int) {
        guard ownsPool, Self.poolGeneration == model.playbackGeneration, model.isCurrentActivation else { return }
        let wants = FeedPlayerPoolPlan.wanted(in: model.items, currentIndex: currentIndex) {
            model.canMountPlayer(for: $0)
        }
        pool.sync(wants, items: model.items)
    }

    func relinquish() {
        meters = [:]
        guard ownsPool else { return }
        pool.onFailure = nil
        pool.releaseAll()
        Self.owner = nil
    }

    func isPrimed(_ item: FeedItem) -> Bool { controller(for: item)?.isPrimed == true }

    func pause(_ item: FeedItem) { controller(for: item)?.pause() }

    func breakRun(_ id: String) { meters[id]?.breakRun() }

    func resetAfterReconnect() {
        guard ownsPool else { return }
        pool.resetFeedControllers()
    }

    func forget(id: String) {
        meters[id] = nil
    }

    func observe(id: String, time: Double, isPlaying: Bool) {
        var meter = meters[id] ?? FeedWatchMeter()
        meter.observe(time: time, isPlaying: isPlaying)
        meters[id] = meter
    }

    /// Seconds watched on a card since it last came on screen (nil when it never played).
    func takeWatched(id: String) -> Double? {
        meters.removeValue(forKey: id)?.watchedSeconds
    }
}

// MARK: - Screen

private struct FeedReadingRequest: Identifiable {
    let id: UUID
    let article: NewsArticle
    let prepared: Bool
}

private struct FeedScreen: View {
    @Environment(AppStore.self) private var store
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.openURL) private var openURL
    @Environment(\.dynamicTypeSize) private var typeSize
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    @State private var model: FeedModel
    @State private var players = FeedPlayerCache()
    /// Swipe to first frame, for `playback_first_frame` (docs/unavailable-videos.md).
    @State private var firstFrame = FeedFirstFrameClock()
    @State private var usefulPlaybackID: String?
    @State private var soughtReturnID: UUID?
    /// Which post the feed is on (`FeedPagerState`): it changes only when the scroll view settles on another
    /// post, never while a drag is under way, so the post that plays is always the post on screen.
    @State private var pager = FeedPagerState()
    @State private var swipeProbe = FeedSwipeProbe()
    /// The content's offset as last reported, and the offset the last lifted finger sent it to.
    @State private var pagerOffset = FeedPagerNumber()
    @State private var pagerSentTo = FeedPagerNumber()
    /// Set while a finger drags the feed (`FeedPagerBehavior.finger`).
    @State private var pagerFinger = FeedPagerNumber()
    /// The scroll view's height as last reported.
    @State private var pagerContainer = FeedPagerNumber()
    /// The post the feed asked for and has not yet confirmed on screen, and a scroll asked of the scroll view.
    @State private var pagerAsk: FeedPagerAsk?
    @State private var pagerJump: FeedPagerJump?
    #if DEBUG
    @State private var pagerLifts = FeedPagerLifts()
    #endif
    /// The scroll view's own report of the post at its top edge (it moves during a drag; the pager reads it
    /// once the feed rests).
    @State private var scrollId: String?
    @State private var restoredPosition: FeedSelectionPosition?
    @State private var pendingSeek: FeedResumePlayback?
    @State private var refreshTask: Task<Void, Never>?
    @State private var dwell: ActivitySession?
    @State private var positionTask: Task<Void, Never>?
    @State private var articleTask: Task<Void, Never>?
    /// The card last reported as on screen (kept even if the feed drops it).
    @State private var shownItem: FeedItem?
    @State private var isVisible = false
    @State private var userPaused = false
    /// Headwords saved from feed subtitles this session (highlighting).
    @State private var savedWords: Set<String> = []
    @State private var noticeDismissed = false

    @State private var detailsItem: FeedItem?
    @State private var pendingAction: FeedPendingAction?
    @State private var showSettings = false
    @State private var wordSelection: FeedWordSelection?
    @State private var watchRequest: FeedWatchRequest?
    @State private var articleToRead: FeedReadingRequest?
    @State private var latestReadingRequest: UUID?
    /// FE-8: opens a summary as the shared level version, or a paid learner's own.
    @State private var rewrites = NewsRewriteClient()
    /// Native kit: the post whose transcript is open, and a word tapped in it (looked up once it has closed).
    @State private var transcriptItem: FeedItem?
    @State private var transcriptWord: FeedTranscriptWord?
    /// The subtitle line handed to "Say it" (copy the subtitle).
    @State private var shadowingRequest: FeedShadowingRequest?
    /// The Today card as last re-read from the store (the feed builds it once per
    /// load; a finished lesson or review changes what it should say).
    @State private var liveToday: FeedToday?
    /// Smart search is open over the feed (SmartSearchLauncher.swift).
    @State private var searchOpen = false
    /// Wave 5 (source pages): the page a card's creator, channel or outlet name opened.
    @State private var sourcePage: SourcePageRequest?
    /// Native kit: posts asked for again ("Show again later"), and those asked before this feed opened
    /// (only a later showing answers a request, never the one it was made on).
    @State private var showAgainIDs: Set<String> = []
    @State private var showAgainBeforeOpen: Set<String> = []

    private let home: FeedHomeActions?
    private let activation: LearnerActivation

    private static let footerId = "feed.footer"

    init(store: AppStore, home: FeedHomeActions? = nil, adaptiveMaterial: AdaptiveMaterialProvider = .unavailable) {
        let homeEpoch = home?.activation?.epoch
        var sources = FeedSources.live
        var seed: UInt64? = nil
#if DEBUG
        // The native kit's screenshot run: bundled candidates and a fixed seed (NativeKitFixture.swift).
        if NativeKitFixture.isOn {
            sources = NativeKitFixture.sources
            seed = NativeKitFixture.seed
        }
#endif
        let model = FeedModel(store: store, sources: sources, seed: seed, selection: home?.selection ?? .init(),
                              scope: home?.scope, scopeIsCurrent: { home?.activation?.epoch == homeEpoch },
                              adaptiveMaterial: adaptiveMaterial)
        model.microPacks = MicroPackService.live(store: store).source()   // FE-13: the core-words track's packs
        // Native kit: under the home the feed opens on a post; "next practice" lives in My learning and the account menu.
        model.pinsTodayCard = home == nil
        _model = State(initialValue: model)
        self.home = home
        activation = store.learnerActivation
    }

    /// The post the feed has settled on.
    private var currentId: String? { pager.currentID }

    /// The feed rests on a post (a finger that has moved nothing leaves it so).
    private var scrollIsIdle: Bool { pager.isSettled }

    private var screenState: FeedScreenState {
        FeedScreenState.resolve(isOpen: model.isOpen, hasLoaded: model.hasLoaded, isLoading: model.isLoading,
                                itemCount: model.items.count, videoFailure: model.videoFailure,
                                newsFailure: model.newsFailure)
    }

    private var isOverlayPresented: Bool {
        detailsItem != nil || showSettings || wordSelection != nil || watchRequest != nil
            || articleToRead != nil || transcriptItem != nil || shadowingRequest != nil || searchOpen
            || sourcePage != nil
    }

    /// The card on screen may play: the feed is visible, the app is active and
    /// no home cover (Learn, Profile, a lesson) is over it.
    private var screenActive: Bool {
        isVisible && model.acceptsResults && scenePhase == .active
            && !(home?.isCovered ?? false)
    }

    private var cardIsActive: Bool { screenActive && !isOverlayPresented && feedIsOnItsPost }

    /// The feed rests on the current post and, when the feed itself asked for that post (opening on a saved
    /// position), it has been seen on screen: nothing plays for a post the learner cannot see yet.
    private var feedIsOnItsPost: Bool { scrollIsIdle && pagerAsk == nil }

    private var connectivity: FeedConnectivity { FeedConnectivityMonitor.shared.connectivity }

    /// The settled card may play: active, not paused by the learner, and online.
    private var canPlayCurrent: Bool {
        cardIsActive && !userPaused && connectivity != .offline
    }

    /// A video card that should be playing but has not shown a useful frame yet.
    private var playbackDeadline: String? {
        guard canPlayCurrent, let currentId, usefulPlaybackID != currentId,
              model.item(id: currentId)?.kind.isVideo == true else { return nil }
        return currentId
    }

    private struct PlaybackTaskKey: Equatable {
        let generation: UUID
        let itemID: String?
        var returnID: UUID? = nil
    }

    /// The card whose impression is being measured: settled and active, and for a video
    /// only once it has shown a useful frame (s02: no impression behind a black player).
    private var visibleItemID: String? {
        guard cardIsActive, let currentId,
              let item = model.item(id: currentId),
              !item.kind.isVideo || (connectivity != .offline && usefulPlaybackID == currentId) else { return nil }
        return currentId
    }

    // The modifier chain is split into four views: as one expression the Xcode type checker gave up on it
    // ("unable to type-check this expression in reasonable time", macOS build gate, 9 Dec).
    var body: some View {
        observingHome
            .modifier(sheets)
            .modifier(SourcePagePresentation(request: $sourcePage, model: model, store: store))   // wave 5: source pages
    }

    /// The pager and its chrome, with the feed's own tasks and its appear and disappear work.
    private var framed: some View {
        GeometryReader { geo in
            ZStack(alignment: .top) {
                content(safe: geo.safeAreaInsets)
                topChrome
                #if DEBUG
                if FeedDebugTrail.isOn {
                    FeedDebugReadout(current: currentId, scroll: scrollId,
                                     idle: feedIsOnItsPost && isAtCurrentEdge)
                }
                #endif
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .background(Theme.kitFeedGround.ignoresSafeArea())
        .task { await initialLoad() }
        .task(id: PlaybackTaskKey(generation: model.playbackGeneration, itemID: playbackDeadline)) {
            await recoverMissingFrame()
        }
        .task(id: PlaybackTaskKey(generation: model.playbackGeneration, itemID: visibleItemID, returnID: soughtReturnID)) {
            await measureImpression()
        }
        .onAppear {
            isVisible = true
            model.onQualifiedImpression = home?.onQualifiedImpression
            model.onQualifiedReturn = home?.onQualifiedReturn
            claimPlayers()
            preloadRetained()
            loadShowAgain()
        }
        .onDisappear {
            isVisible = false
            model.pauseVideoPreparation()
            positionTask?.cancel()
            refreshTask?.cancel()
            articleTask?.cancel()
            stopWatching()
            if store.isCurrentActivation(activation) { savePosition() }
            home?.overlayChanged(false)
            players.relinquish()
        }
    }

    /// Reactions to the current card, the follow list and what the model has prepared.
    private var observingCards: some View {
        framed
        .onChange(of: currentId) { old, new in pageChanged(from: old, to: new) }
        .onChange(of: cardIsActive) { _, active in
            guard let item = shownItem, store.isCurrentActivation(activation) else { return }
            if active {
                if dwell == nil {
                    model.cardDidAppear(item, awaitingFrame: item.kind.isVideo && usefulPlaybackID != item.id)
                    dwell = ActivitySession(modality: .watching, startedAt: Date())
                } else if !item.kind.isVideo || connectivity != .offline {
                    dwell?.resume(at: Date())
                }
            } else {
                dwell?.pause(at: Date())
                stopWatching()
                savePosition()
                model.cardVisibilityChanged(item, visibleShare: 0)
            }
        }
        .onChange(of: feedIsOnItsPost) { _, settled in
            // A track can finish during a drag or while restoring a saved post.
            if settled { preloadRetained() }
        }
        .onChange(of: visiblePlayerReady) { _, _ in resumePlayerPosition() }
        .onChange(of: Set(model.followList.active.map(\.key))) { _, _ in
            if model.selection.stream == .following { refresh() }
        }
        .onChange(of: home?.scopedReturn, initial: true) { _, _ in seekScopedReturn() }
        .onChange(of: model.items.map(\.id)) { _, ids in
            #if DEBUG
            FeedDebugTrail.shared.note("items \(ids.count) cur at \(ids.firstIndex { $0 == currentId }.map(String.init) ?? "-")")
            #endif
            seekScopedReturn()
            preloadRetained()
        }
        .onChange(of: model.preparation) { _, _ in
            preloadRetained()
            seekScopedReturn()
            if let currentId, let item = model.item(id: currentId), model.preparationState(for: item) == .unavailable {
                videoUnavailable(item: item, code: nil, preloaded: false)
            }
        }
    }

    /// Reactions to playback, the connection, the scene and the home screen around the feed.
    private var observingHome: some View {
        observingCards
        .onChange(of: visibleItemID) { old, _ in
            if let old, let item = model.item(id: old) {
                model.cardVisibilityChanged(item, visibleShare: 0)
            }
        }
        .onChange(of: canPlayCurrent) { _, canPlay in
            if !canPlay { pausePlayback() }
        }
        .onChange(of: connectivity) { old, new in
            if new == .offline {
                model.pauseVideoPreparation()
                if let currentId, let item = model.item(id: currentId), item.kind.isVideo {
                    pausePlayback()
                    dwell?.pause(at: Date())
                    model.cardPlaybackNeedsAnotherFrame(item)
                    usefulPlaybackID = nil
                }
            } else if old == .offline, new != .unknown {
                reconnect()
            }
        }
        .onChange(of: scenePhase) { _, phase in
            if phase != .active { stopWatching() }
        }
        .onChange(of: isOverlayPresented) { _, covered in
            if covered { model.playbackDidStop() }
            home?.overlayChanged(covered)
        }
        // A home cover went up: stop the clock and credit the time, as when the
        // feed itself goes away. When it comes down, the Today card re-reads.
        .onChange(of: home?.isCovered ?? false) { _, covered in
            if covered { stopWatching() }
        }
        .onChange(of: home?.refreshToken ?? 0) { _, _ in refreshToday() }
    }

    // MARK: Content

    @ViewBuilder
    private func content(safe: EdgeInsets) -> some View {
        switch screenState {
        case .feed:
            pager(safe: safe)
        case .loading:
            FeedStatusView(systemImage: "sparkles", title: "Finding material in \(model.language.displayName)",
                           message: "Checking what’s available for this feed.", isLoading: true)
        case .offline:
            FeedStatusView(systemImage: "wifi.slash", title: VideoFeedCopy.title(.offline),
                           message: VideoFeedCopy.message(.offline),
                           primary: ("Try again", { refresh() }))
        case .empty:
            emptyState
        case .locked:
            FeedStatusView(systemImage: "lock.fill", title: "Your feed opens soon",
                           message: "Keep going with your lessons and it unlocks.")
        }
    }

    /// An empty feed. Following with nobody followed yet says how to fill it and leads back to For you;
    /// anything else says what was looked for and offers another try.
    @ViewBuilder
    private var emptyState: some View {
        if model.selection.stream == .following, model.followList.isEmpty {
            FeedStatusView(systemImage: "person.crop.circle.badge.plus", title: "Follow the voices you like",
                           message: "Tap Follow on any post in For you. New posts from the creators and outlets you follow gather here.",
                           primary: home.map { ("Browse For you", $0.showForYou) },
                           showsArt: true)
        } else {
            FeedStatusView(systemImage: "rectangle.stack", title: "Nothing to show right now",
                           message: emptyMessage,
                           primary: model.canContinueFilteredLoad ? ("Look for more", { continueFilteredLoad() })
                               : ("Try again", { refresh() }),
                           secondary: emptySecondaryAction)
        }
    }

    private func pager(safe: EdgeInsets) -> some View {
        let insets = FeedChromeInsets(top: safe.top + Layout.topBar,
                                      bottom: safe.bottom + Layout.pillRow,
                                      safeBottom: safe.bottom)
        return ScrollViewReader { proxy in
            pagerScroll(insets: insets, savedKeys: savedKeys)
                .onChange(of: pagerJump) { _, jump in
                    guard let jump else { return }
                    #if DEBUG
                    FeedDebugTrail.shared.note("jump to \(FeedDebugTrail.short(jump.id))")
                    #endif
                    proxy.scrollTo(jump.id, anchor: .top)
                }
        }
        // A post the feed asked for is checked against the page geometry once the scroll has had time to land.
        .task(id: pagerAsk) { await confirmAskedPage() }
    }

    private func pagerScroll(insets: FeedChromeInsets, savedKeys keys: Set<String>) -> some View {
        ScrollView(.vertical) {
            LazyVStack(spacing: 0) {
                ForEach(model.items) { item in
                    page(item, insets: insets, savedKeys: keys)
                        .containerRelativeFrame([.horizontal, .vertical])
                        .accessibilityHidden(item.id != currentId)
                        .id(item.id)
                }
                if model.isLoading || model.isExhausted || model.canContinueFilteredLoad {
                    footer
                        .containerRelativeFrame([.horizontal, .vertical])
                        .id(Self.footerId)
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(pagerBehavior)
        .simultaneousGesture(swipeProbeGesture)
        .scrollPosition(id: $scrollId, anchor: .top)
        #if DEBUG
        .onChange(of: scrollId) { _, id in
            FeedDebugTrail.shared.note("scrollId \(FeedDebugTrail.short(id)) idle \(scrollIsIdle ? 1 : 0)")
        }
        #endif
        .onScrollPhaseChange { _, phase, context in
            updateScrollPhase(to: phase, geometry: context.geometry)
        }
        .onScrollGeometryChange(for: Double.self) { geometry in
            Double(geometry.contentOffset.y)
        } action: { _, offset in
            contentMoved(to: offset)
        }
        .onScrollGeometryChange(for: Double.self) { geometry in
            Double(geometry.containerSize.height)
        } action: { _, height in
            pagerContainer.set(height)
        }
        // A report that changed without a scroll (cards came or went under a resting feed) is adopted once it
        // has held; one that changes because a drag is beginning never is (the feed is no longer at rest).
        .task(id: FeedPagerHold(positionID: scrollId, settled: scrollIsIdle)) { await adoptHeldPosition() }
        // Content can move with no phase reported (opening on a saved position): content lying still settles the feed too.
        .task(id: scrollIsIdle) { await watchForQuietContent() }
        .scrollIndicators(.hidden)
        .ignoresSafeArea()
    }

    /// Sometimes a vertical swipe over a card never reaches the scroll view. Observe the
    /// finger independently, but yield to native scrolling, speed scrubbing and larger-text
    /// cards whose content needs its own vertical scroll.
    private var swipeProbeGesture: some Gesture {
        DragGesture(minimumDistance: 16, coordinateSpace: .global)
            .onChanged { _ in
                guard cardIsActive, !typeSize.isAccessibilitySize, verticalSizeClass != .compact,
                      pager.lastPhase == .idle || pager.lastPhase == .tracking else { return }
                swipeProbe.observe(on: currentId)
            }
            .onEnded { value in
                defer { swipeProbe.cancel() }
                guard cardIsActive, isAtCurrentEdge, let height = pagerContainer.get(),
                      let index = swipeProbe.destination(
                        current: currentId, index: currentId == Self.footerId ? model.items.count : currentIndex,
                        count: pageCount, dx: Double(value.translation.width), dy: Double(value.translation.height),
                        height: height) else { return }
                let id = index < model.items.count ? model.items[index].id : Self.footerId
                #if DEBUG
                FeedDebugTrail.shared.note("unclaimed swipe to \(FeedDebugTrail.short(id))")
                #endif
                withAnimation(Theme.motion(.snappy, reduceMotion: reduceMotion)) { setPage(id) }
            }
    }

    private var pagerBehavior: FeedPagerBehavior {
        #if DEBUG
        var behavior = FeedPagerBehavior(sentTo: pagerSentTo, offset: pagerOffset, finger: pagerFinger)
        if FeedDebugTrail.isOn {
            behavior.lifts = pagerLifts
            behavior.native = ProcessInfo.processInfo.arguments.contains("-okiri-pager-native")
        }
        return behavior
        #else
        return FeedPagerBehavior(sentTo: pagerSentTo, offset: pagerOffset, finger: pagerFinger)
        #endif
    }

    #if DEBUG
    /// The lifts the behaviour saw since the last look, into the debug trail.
    private func notePagerLifts() {
        guard FeedDebugTrail.isOn else { return }
        for note in pagerLifts.drain() { FeedDebugTrail.shared.note(note) }
    }
    #endif

    /// The pager's one rule (`FeedPagerState`): the current post changes when the scroll view settles on another
    /// post. A drag that ends where it began, and a finger that only rests on the feed, change nothing.
    private func updateScrollPhase(to phase: ScrollPhase, geometry: ScrollGeometry) {
        pagerOffset.set(Double(geometry.contentOffset.y))
        // A finger is on the feed from its first movement until the scroll it started has come to rest (the
        // lift is placed in between); a scroll the feed asks for never sets it.
        pagerContainer.set(Double(geometry.containerSize.height))
        let lifted = phase == .idle && pagerFinger.get() != nil
        if phase == .interacting || phase == .tracking || phase == .decelerating {
            pagerFinger.set(1)
        } else if phase == .idle || phase == .animating {
            pagerFinger.set(nil)
        }
        // The learner has taken the feed in hand: whatever post the feed had asked for no longer stands.
        if phase == .interacting || phase == .decelerating {
            swipeProbe.cancel()
            if pagerAsk != nil { pagerAsk = nil }
        }
        #if DEBUG
        notePagerLifts()
        FeedDebugTrail.shared.note("phase \(String(describing: phase)) y \(Int(geometry.contentOffset.y)) scr \(FeedDebugTrail.short(scrollId))")
        #endif
        let landing = lifted && pagerAsk == nil ? pageOnScreen() : nil
        pager.phaseChanged(to: Self.pagerPhase(phase), offset: Double(geometry.contentOffset.y),
                           container: Double(geometry.containerSize.height), positionID: landing?.id ?? reportedPostID)
        // A layout change or an interrupted deceleration can end off the grid. Correct it once
        // after the finger is up. Never redirect a requested jump or an active drag.
        if let landing, landing.distance > Tuning.feedPagerEdgeTolerance {
            pagerJump = FeedPagerJump(id: landing.id)
        }
    }

    /// A saved-position jump owns its destination until confirmed. On a settled swipe the
    /// visible edge is authoritative, even if SwiftUI's position binding is one frame behind.
    private var reportedPostID: String? {
        if let ask = pagerAsk { return ask.id }
        if let page = pageOnScreen(), page.distance <= Tuning.feedPagerEdgeTolerance { return page.id }
        return scrollId
    }

    private var pageCount: Int {
        let hasFooter = model.isLoading || model.isExhausted || model.canContinueFilteredLoad
        return model.items.count + (hasFooter ? 1 : 0)
    }

    private var isAtCurrentEdge: Bool {
        guard let page = pageOnScreen() else { return false }
        return page.id == currentId && page.distance <= Tuning.feedPagerEdgeTolerance
    }

    /// The post on screen by the page geometry (`FeedPagerPlan.page`), and how far the content lies from its top.
    private func pageOnScreen() -> (id: String, distance: Double)? {
        guard let offset = pagerOffset.get() ?? pager.restOffset, let container = pagerContainer.get(),
              let page = FeedPagerPlan.page(at: offset, count: pageCount, container: container) else { return nil }
        let id = page.index < model.items.count ? model.items[page.index].id : Self.footerId
        return (id, page.distance)
    }

    /// The feed asked for a post (`setPage`): once the scroll has had time to land, the post on screen must be
    /// that post, on its edge. A lazy stack scrolls to a post it has not laid out yet by estimate, so the first
    /// try can rest elsewhere; the scroll view is asked again (it has laid out more by then), a few times. If the
    /// post still cannot be reached, the post that IS on screen becomes the current one: what plays is always
    /// what shows.
    private func confirmAskedPage() async {
        guard let ask = pagerAsk else { return }
        try? await Task.sleep(for: .milliseconds(Tuning.feedPagerAskCheckMilliseconds))
        while !Task.isCancelled, !scrollIsIdle {
            try? await Task.sleep(for: .milliseconds(Tuning.feedPagerQuietPollMilliseconds))
        }
        guard !Task.isCancelled, pagerAsk == ask else { return }
        guard model.item(id: ask.id) != nil || ask.id == Self.footerId, let onScreen = pageOnScreen() else {
            pagerAsk = nil
            return
        }
        if onScreen.id == ask.id, onScreen.distance <= Tuning.feedPagerEdgeTolerance {
            pagerAsk = nil
            return
        }
        #if DEBUG
        FeedDebugTrail.shared.note("asked \(FeedDebugTrail.short(ask.id)) but on \(FeedDebugTrail.short(onScreen.id)) off by \(Int(onScreen.distance)), try \(ask.attempt + 1)")
        #endif
        if ask.attempt < Tuning.feedPagerAskAttempts {
            pagerAsk = FeedPagerAsk(id: ask.id, attempt: ask.attempt + 1)
            pagerJump = FeedPagerJump(id: ask.id)
        } else {
            pagerAsk = nil
            scrollId = onScreen.id
            pager.setPage(onScreen.id)
            pagerJump = FeedPagerJump(id: onScreen.id)
        }
    }

    private static func pagerPhase(_ phase: ScrollPhase) -> FeedPagerState.Phase {
        if phase == .idle { return .idle }
        if phase == .tracking { return .tracking }
        if phase == .decelerating { return .decelerating }
        if phase == .animating { return .animating }
        return .interacting
    }

    /// Every scroll frame: the offset is kept for the quiet watch (no redraw), and content that has left its
    /// resting place unsettles the feed even when no phase was reported for it.
    private func contentMoved(to offset: Double) {
        pagerOffset.set(offset)
        guard pager.hasLeftRest(at: offset) else { return }
        swipeProbe.cancel()
        #if DEBUG
        FeedDebugTrail.shared.note("moved y \(Int(offset)) with no phase")
        #endif
        pager.contentMoved(to: offset)
    }

    /// While the feed is not settled: once the content has lain still for `Tuning.feedPagerQuietMilliseconds`,
    /// the pager reads where it lies (`FeedPagerState.contentQuiet`). A normal settle ends the watch first.
    private func watchForQuietContent() async {
        guard !scrollIsIdle else { return }
        // The offset is only reported when it changes: before its first change the content lies where it rested.
        var last = pagerOffset.get() ?? pager.restOffset
        var quiet = 0
        while !Task.isCancelled {
            try? await Task.sleep(for: .milliseconds(Tuning.feedPagerQuietPollMilliseconds))
            guard !Task.isCancelled, !scrollIsIdle else { return }
            #if DEBUG
            notePagerLifts()
            #endif
            let offset = pagerOffset.get() ?? pager.restOffset
            if offset != last {
                last = offset
                quiet = 0
                continue
            }
            quiet += Tuning.feedPagerQuietPollMilliseconds
            guard quiet >= Tuning.feedPagerQuietMilliseconds, let offset else { continue }
            if pager.contentQuiet(at: offset, target: pagerSentTo.get(), positionID: reportedPostID) {
                #if DEBUG
                FeedDebugTrail.shared.note("quiet y \(Int(offset)) settles cur \(FeedDebugTrail.short(currentId))")
                #endif
                return
            }
        }
    }

    private func adoptHeldPosition() async {
        guard scrollIsIdle, pagerAsk == nil, scrollId != nil, scrollId != currentId else { return }
        try? await Task.sleep(for: .milliseconds(Tuning.feedPagerHoldMilliseconds))
        guard !Task.isCancelled, pagerAsk == nil else { return }
        pager.positionHeld(reportedPostID, offset: nil)
    }

    /// One page: the Today card (pinned first, drawn here as the home's card), or
    /// any other card through `FeedCardPage`.
    @ViewBuilder
    private func page(_ item: FeedItem, insets: FeedChromeInsets, savedKeys: Set<String>) -> some View {
        if item.kind == .today, let today = liveToday ?? item.today {
            TodayCardPage(today: today, ring: store.levelRingBadge, showsDueCount: store.showsDueCount,
                          insets: insets, actions: todayActions)
        } else if item.kind.isVideo && connectivity == .offline {
            FeedStatusView(systemImage: "wifi.slash", title: "You’re offline",
                           message: "Videos need a connection. Swipe to keep exploring or practise saved words in your Library.")
        } else if !model.canShowComprehensionCheck(item) {
            FeedStatusView(systemImage: "rectangle.stack", title: "Check unavailable",
                           message: "You can swipe to keep going.")
        } else {
            cardPage(item, insets: insets, savedKeys: savedKeys)
        }
    }

    private func cardPage(_ item: FeedItem, insets: FeedChromeInsets, savedKeys: Set<String>) -> some View {
        let isCurrent = item.id == currentId && feedIsOnItsPost
        // The settled post alone shows the player, and it keeps it through a drag (paused, its own frame under
        // the finger): the picture and the sound always belong to the same post.
        let ownsPlayer = item.id == currentId && model.canMountPlayer(for: item)
        return FeedCardPage(
            item: item,
            model: model,
            controller: ownsPlayer ? players.controller(for: item) : nil,
            shouldPlay: FeedPlayerPolicy.shouldPlay(isCurrent: isCurrent, screenVisible: screenActive,
                                                    overlayPresented: isOverlayPresented,
                                                    userPaused: userPaused || connectivity == .offline),
            isUserPaused: isCurrent && userPaused && item.kind.isVideo,
            savedKeys: savedKeys,
            insets: insets,
            actions: cardActions(for: item, controller: players.controller(for: item)),
            canProgress: isCurrent && cardIsActive,
            // A call or a recording in the post survives a drag that snaps back: it ends only when
            // another post settles, the feed is covered, or the app leaves the foreground.
            staysLive: item.id == currentId && screenActive && !isOverlayPresented
        )
    }

    private var footer: some View {
        ZStack {
            if model.isLoading {
                FeedStatusView(systemImage: "sparkles", title: "Finding more for you",
                               message: "New videos and stories are on their way.", isLoading: true)
            } else if let message = model.emptyInventoryMessage {
                emptyFeedStatus(message: message)
            } else {
                FeedStatusView(systemImage: "checkmark.seal", title: "You're all caught up",
                               message: "Refresh for a new batch, or change what the feed shows.",
                               primary: model.canContinueFilteredLoad ? ("Look for more", { continueFilteredLoad() })
                                   : ("Refresh", { refresh() }),
                               secondary: feedSettingsAction)
            }
        }
    }

    private func emptyFeedStatus(message: String) -> some View {
        FeedStatusView(systemImage: "rectangle.stack", title: "Nothing to show right now", message: message,
                       primary: ("Try again", { refresh() }),
                       secondary: feedSettingsAction)
    }

    private var currentIndex: Int {
        guard let currentId else { return 0 }
        return model.items.firstIndex { $0.id == currentId } ?? 0
    }

    /// What subtitles highlight as saved: the deck's headwords and this session's.
    private var savedKeys: Set<String> {
        savedWords.union(store.savedHeadwordKeys())
    }

    // MARK: Top chrome

    private var emptyMessage: String {
        if let message = model.emptyInventoryMessage { return message }
        return model.selection.isDefault
            ? "Turn more card types on in feed settings, or try again in a moment."
            : "Choose All formats or refresh to check for more posts."
    }

    private var feedSettingsAction: (String, () -> Void) {
        if let home { return ("Change feed", home.openPicker) }
        return ("Feed settings", { showSettings = true })
    }

    private var emptySecondaryAction: (String, () -> Void) {
        if let home, !home.selection.formats.isEmpty { return ("All formats", home.resetFormats) }
        return feedSettingsAction
    }

    private var visiblePlayerReady: Bool {
        guard let id = currentId, let item = model.item(id: id) else { return false }
        return players.controller(for: item)?.isReady == true
    }

    private func resumePlayerPosition() {
        guard let pendingSeek, let id = currentId, let item = model.item(id: id),
              pendingSeek.matches(item), let player = players.controller(for: item), player.isReady else { return }
        player.seek(to: pendingSeek.seconds)
        self.pendingSeek = nil
        if userPaused { player.pause() }
    }

    private var topChrome: some View {
        VStack(spacing: Space.sm) {
            if home == nil {
                HStack {
                    GlassCircleButton(systemImage: "slider.horizontal.3", accessibilityLabel: "Feed settings") {
                        Haptics.tap()
                        showSettings = true
                    }
                    Spacer(minLength: 0)
                    if RemoteConfigStore.shared.isOn(.smartSearch) {
                        SmartSearchTopButton(isOpen: $searchOpen)
                    }
                }
            } else {
                Color.clear.frame(height: Layout.topBar - Space.xs)
                    .allowsHitTesting(false)
            }
            if let notice = model.fallbackNotice, !noticeDismissed, screenState == .feed {
                fallbackNotice(notice)
            }
        }
        .padding(.horizontal, Space.lg)
        .padding(.top, Space.xs)
    }

    private func fallbackNotice(_ text: String) -> some View {
        Button {
            withAnimation(Theme.motion(.easeOut(duration: 0.2), reduceMotion: reduceMotion)) { noticeDismissed = true }
        } label: {
            HStack(spacing: Space.sm) {
                Image(systemName: "info.circle.fill")
                Text(text)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                Spacer(minLength: 0)
                Image(systemName: "xmark")
                    .imageScale(.small)
            }
            .scaledFont(13, weight: .semibold)
            .foregroundStyle(.white)
            .padding(.horizontal, Space.md)
            .padding(.vertical, Space.sm)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.noticeRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(text)
        .accessibilityHint("Dismisses this notice")
    }

    // MARK: Sheets

    private var sheets: FeedSheetsModifier {
        FeedSheetsModifier(
            store: store,
            model: model,
            detailsItem: $detailsItem,
            showSettings: $showSettings,
            wordSelection: $wordSelection,
            watchRequest: $watchRequest,
            articleToRead: $articleToRead,
            transcriptItem: $transcriptItem,
            shadowingRequest: $shadowingRequest,
            savedKeys: savedKeys,
            transcriptController: { item in players.controller(for: item) },
            onTranscriptWord: { item, word, line in
                transcriptWord = FeedTranscriptWord(item: item, word: word, line: line)
                transcriptItem = nil
            },
            onTranscriptDismissed: lookUpTranscriptWord,
            onDetailsDismissed: runPendingAction,
            onWatchFull: { item in
                pendingAction = .watchFull(item.id)
                detailsItem = nil
            },
            onReadArticle: { item in
                pendingAction = .readArticle(item.id)
                detailsItem = nil
            },
            onOpenOriginal: { item, url in
                model.openedFull(item)
                openURL(url)
            },
            onNotInterested: { item in notInterested(item) },
            onWordSaved: { outcome in noteSaved(outcome) },
            onWatchNext: { cardId in watchNext(after: cardId) }
        )
    }

    // MARK: Card actions

    private func cardActions(for card: FeedItem, controller: YouTubePlayerController?) -> FeedCardActions {
        let generation = model.playbackGeneration
        return FeedCardActions(
            togglePause: { togglePause() },
            doubleTapLike: { item in
                guard isActionable(item) else { return }
                if FeedChromeRules.doubleTapLikes(isLiked: model.isLiked(item)) {
                    Haptics.select()
                    model.toggleLike(item)
                }
            },
            toggleLike: { item in
                guard isActionable(item) else { return }
                Haptics.select()
                model.toggleLike(item)
            },
            toggleSave: { item in
                guard isActionable(item) else { return }
                Haptics.select()
                model.toggleSave(item)
            },
            showDetails: { item in
                guard isActionable(item) else { return }
                Haptics.tap()
                detailsItem = model.item(id: item.id) ?? item
            },
            lookUpWord: { item, raw, line in
                if isActionable(item) { lookUp(raw, line: line, on: item) }
            },
            openFullVideo: { item in
                if isActionable(item) { openFullVideo(item) }
            },
            readArticle: { item in
                if isActionable(item) { readArticle(item) }
            },
            answer: { item, index in
                guard isActionable(item), let correct = model.answerQuickCheck(item, optionIndex: index) else { return }
                if correct { Haptics.success() } else { Haptics.error() }
            },
            playbackChanged: { playing in
                guard currentId == card.id,
                      acceptsPlayback(card, controller: controller, generation: generation) else { return }
                if playing, canPlayCurrent, controller?.isPlaying == true, controller?.hasFrame == true {
                    model.playbackDidStart()
                    if usefulPlaybackID != card.id {
                        usefulPlaybackID = card.id
                        model.cardPlaybackBecameUseful(card)
                    }
                    firstFrameShown(card)
                } else {
                    model.playbackDidStop()
                    players.breakRun(card.id)
                }
            },
            timeSample: { id, time, playing in
                guard canPlayCurrent, currentId == id, usefulPlaybackID == id,
                      acceptsPlayback(card, controller: controller, generation: generation) else { return }
                players.observe(id: id, time: time, isPlaying: playing && !userPaused)
            },
            answerMicro: { item, itemIndex, option in
                guard isActionable(item), let correct = model.answerMicroLesson(item, itemIndex: itemIndex, optionIndex: option) else { return }
                if correct { Haptics.success() } else { Haptics.error() }
            },
            sayLine: { item, line in
                guard isActionable(item), FeedShadowing.canSay(line) else { return }
                Haptics.tap()
                shadowingRequest = FeedShadowingRequest(line: line.text, title: item.title)
            },
            openLearn: openLearnAction,
            answerTyped: { item, itemIndex, text in
                guard isActionable(item) else { return }
                let verdict: AnswerVerdict?
                if let itemIndex {
                    verdict = model.answerMicroLessonTyped(item, itemIndex: itemIndex, typed: text)
                } else {
                    verdict = model.answerRecallCheck(item, typed: text)
                }
                guard let verdict else { return }
                if verdict.countsAsCorrect { Haptics.success() } else { Haptics.error() }
            },
            sayIt: { item in
                guard isActionable(item), let sayIt = item.sayIt else { return }
                Haptics.tap()
                let hidden = !model.isSayItRevealed(item)
                shadowingRequest = FeedShadowingRequest(
                    line: sayIt.line, title: sayIt.conceptName,
                    englishPrompt: hidden ? sayIt.english : nil,
                    onReveal: {
                        if store.isCurrentActivation(activation) { model.revealSayIt(item) }
                    },
                    onHeard: { transcript in
                        if store.isCurrentActivation(activation) { model.recordSayItAttempt(item, transcript: transcript) }
                    })
            },
            revealSayIt: { item in
                if isActionable(item) { model.revealSayIt(item) }
            },
            onOpenSource: { ref in openSource(ref) },
            showTranscript: { item in
                guard isActionable(item) else { return }
                Haptics.tap()
                transcriptItem = model.item(id: item.id) ?? item
            },
            advanceAfterPractice: { item in advanceAfterPractice(item) },
            showAgain: { item in
                if isActionable(item) { toggleShowAgain(item) }
            },
            showAgainState: { item in showAgainState(item) }
        )
    }

    /// Wave 5 (source pages): a card's creator, channel or outlet name opens its page; the card on
    /// screen is the one tapped (its clip offers "Keep watching from here").
    private func openSource(_ ref: SourceRef) {
        guard cardIsActive else { return }
        let current = currentId.flatMap { model.item(id: $0) }
        let opening = current.flatMap { SourceRef.of($0)?.key == ref.key ? $0 : nil }
        sourcePage = SourcePageRequest(ref: ref, opening: opening, origin: .card)
    }

    /// "See your path" on a progress card: Learn, when the feed is the home.
    private var openLearnAction: (() -> Void)? {
        guard let home else { return nil }
        return { home.openLearn() }
    }

    // MARK: Show again later (native kit)

    /// Requests live with the learner's feed preferences (`FeedSelectionScope`); a feed with no
    /// personal scope offers none.
    private func loadShowAgain() {
        guard let scope = home?.scope else { return }
        let ids = Set(scope.showAgainRequests().map(\.itemID))
        showAgainIDs = ids
        showAgainBeforeOpen = ids
    }

    private func showAgainState(_ item: FeedItem) -> Bool? {
        guard home?.scope != nil, item.kind.isContent else { return nil }
        return showAgainIDs.contains(item.id)
    }

    private func toggleShowAgain(_ item: FeedItem) {
        guard let scope = home?.scope, model.acceptsResults, store.isCurrentActivation(activation) else { return }
        Haptics.select()
        let requested = scope.toggleShowAgain(FeedShowAgainRequest(item: item))
        if requested {
            showAgainIDs.insert(item.id)
        } else {
            showAgainIDs.remove(item.id)
        }
        showAgainBeforeOpen.remove(item.id)
        let spoken: String = requested ? "This post will be shown again later" : "Show again later cancelled"
        AccessibilityNotification.Announcement(spoken).post()
    }

    /// A qualified showing of a post asked for before this feed opened answers its request once.
    private func acknowledgeShowAgain(_ id: String) {
        guard showAgainBeforeOpen.contains(id), let scope = home?.scope,
              store.isCurrentActivation(activation) else { return }
        showAgainBeforeOpen.remove(id)
        if scope.acknowledgeShowAgain(itemID: id) { showAgainIDs.remove(id) }
    }

    // MARK: Today

    /// The Today card's taps go to the home, which starts the existing lesson,
    /// mixed session or review; on its own the feed has no home to ask.
    private var todayActions: TodayCardActions {
        TodayCardActions(
            continueLesson: { home?.start(.continueLesson) },
            mixItUp: { home?.start(.mixItUp) },
            review: { home?.start(.review) },
            openLearn: { home?.openLearn() }
        )
    }

    /// Re-read the Today card from the store (same builder the feed model uses).
    private func refreshToday() {
        liveToday = FeedPractice.todayItem(store.feedPracticeSnapshot(), language: model.language).today
    }

    // MARK: Events

    private func seekScopedReturn() {
        let request = home?.scopedReturn
        guard let itemID = model.stageReturn(request), soughtReturnID != request?.id else { return }
        soughtReturnID = request?.id
        setPage(itemID)
    }

    private func claimPlayers() {
        guard isVisible, model.isCurrentActivation else { return }
        let generation = model.playbackGeneration
        players.claim(generation: generation) { cardID, failure, preloaded in
            guard model.acceptsPlayback(generation), isVisible, connectivity != .offline,
                  let item = model.item(id: cardID), item.video?.videoId == failure.videoId else { return }
            videoUnavailable(item: item, code: failure.code, preloaded: preloaded)
        }
    }

    private func initialLoad() async {
        let generation = model.playbackGeneration
        await model.load()
        guard !Task.isCancelled, model.acceptsPlayback(generation) else { return }
        let position = savedPosition()
        if let position {
            await model.restorePosition(itemID: position.itemID)
        }
        guard !Task.isCancelled, model.acceptsPlayback(generation) else { return }
        if currentId == nil {
            if let position, model.item(id: position.itemID) != nil {
                restoredPosition = position
                setPage(position.itemID)
            } else {
                setPage(model.items.first?.id)
            }
        }
        preloadRetained()
    }

    /// Where this feed was left, to open there again.
    private func savedPosition() -> FeedSelectionPosition? {
        #if DEBUG
        // `-okiri-feed-top`: a UI test that counts posts from the first one opens the feed at its top.
        if ProcessInfo.processInfo.arguments.contains("-okiri-feed-top") { return nil }
        #endif
        return home.flatMap { $0.scope?.loadPosition(for: $0.selection) }
    }

    private func setPage(_ id: String?, caller: String = #function) {
        #if DEBUG
        FeedDebugTrail.shared.note("setPage \(FeedDebugTrail.short(id)) by \(caller) idle \(scrollIsIdle ? 1 : 0)")
        #endif
        scrollId = id
        pager.setPage(id)
        pagerAsk = id.map { FeedPagerAsk(id: $0) }
    }

    private func currentPosition() -> FeedSelectionPosition? {
        guard model.acceptsResults, let item = shownItem, currentId == item.id else { return nil }
        let playback: FeedResumePlayback?
        if let pendingSeek, pendingSeek.matches(item) {
            playback = pendingSeek
        } else if let asset = item.video?.videoId, let window = item.playWindow,
                  let player = players.controller(for: item), player.isReady {
            let saved = FeedResumePlayback(assetID: asset, window: window, seconds: player.currentTime)
            playback = saved.matches(item) ? saved : nil
        } else {
            playback = nil
        }
        return FeedSelectionPosition(itemID: item.id, userPaused: userPaused, playback: playback)
    }

    private func savePosition() {
        guard let home, let scope = home.scope, let position = currentPosition() else { return }
        scope.savePosition(position, for: home.selection)
    }

    private func isActionable(_ item: FeedItem) -> Bool {
        cardIsActive && currentId == item.id && model.item(id: item.id) != nil
    }

    private func advanceAfterPractice(_ item: FeedItem) {
        guard isActionable(item),
              let next = FeedPlayerPolicy.nextId(after: item.id, in: model.items) else { return }
        withAnimation(Theme.motion(.snappy, reduceMotion: reduceMotion)) { setPage(next) }
    }

    /// Only a settled page owns playback, card lifecycle and the return position.
    private func pageChanged(from old: String?, to new: String?) {
        #if DEBUG
        FeedDebugTrail.shared.note("page \(FeedDebugTrail.short(old)) -> \(FeedDebugTrail.short(new)) items \(model.items.count)")
        #endif
        guard store.isCurrentActivation(activation) else { return }
        // The model learns which post is on screen before the one that left is accounted for: what that sets
        // off (the tail's recompose, a comprehension check) must never move or take the post now in view.
        if let new { model.pageSettled(on: new) }
        model.playbackDidStop()
        userPaused = restoredPosition?.itemID == new ? restoredPosition?.userPaused ?? false : false
        pendingSeek = restoredPosition?.itemID == new ? restoredPosition?.playback : nil
        restoredPosition = nil
        articleTask?.cancel()
        if let old {
            if let leaving = shownItem, leaving.id == old {
                players.pause(leaving)
                model.cardDidDisappear(leaving, watchedSeconds: players.takeWatched(id: old),
                                       visibleSeconds: dwell?.activeSeconds(at: Date()))
            } else if let leaving = model.item(id: old) {
                players.pause(leaving)
            }
        }
        shownItem = nil
        dwell = nil
        usefulPlaybackID = nil
        firstFrame.cancel()
        guard let new, let item = model.item(id: new), isVisible else {
            preloadRetained()
            return
        }
        shownItem = item
        if item.kind.isVideo && connectivity != .offline {
            firstFrame.cardShown(item.id, at: Date(), preloaded: players.isPrimed(item))
        }
        if cardIsActive {
            // A video's impression waits for its first useful frame (s02).
            model.cardDidAppear(item, awaitingFrame: item.kind.isVideo)
            dwell = ActivitySession(modality: .watching, startedAt: Date())
            if item.kind.isVideo && connectivity == .offline { dwell?.pause(at: Date()) }
        }
        preloadRetained()
        resumePlayerPosition()
        savePosition()
        let generation = model.playbackGeneration
        let index = currentIndex
        positionTask?.cancel()
        positionTask = Task {
            guard model.acceptsPlayback(generation) else { return }
            await model.loadMoreIfNeeded(currentIndex: index)
            guard !Task.isCancelled, model.acceptsPlayback(generation), currentId == new else { return }
            preloadRetained()
        }
    }

    private func preloadRetained() {
        guard isVisible, model.acceptsResults, connectivity != .offline else { return }
        if let currentId, feedIsOnItsPost, pager.lastPhase == .idle,
           RemoteConfigStore.shared.resolved(language: model.language.code).isOn(.captionsOverlay) {
            model.preferCaptionedVideos(after: currentId)
        }
        model.prepareVisibleVideos(currentIndex: currentIndex)
        players.sync(model, currentIndex: currentIndex)
    }

    private func acceptsPlayback(_ item: FeedItem, controller: YouTubePlayerController?, generation: UUID) -> Bool {
        model.acceptsPlayback(generation) && currentId == item.id && controller != nil
            && controller?.videoId == item.video?.videoId && players.controller(for: item) === controller
    }

    /// The card on screen started playing: how long the swipe waited for video.
    private func firstFrameShown(_ item: FeedItem) {
        guard let measured = firstFrame.playing(item.id, at: Date()) else { return }
        model.playbackFirstFrame(item, milliseconds: measured.milliseconds, preloaded: measured.preloaded)
    }

    private func measureImpression() async {
        let generation = model.playbackGeneration
        guard let id = visibleItemID, let item = model.item(id: id) else { return }
        model.cardVisibilityChanged(item, visibleShare: 1)
        try? await Task.sleep(for: .milliseconds(Int(Tuning.feedImpressionMinMs)))
        guard !Task.isCancelled, model.acceptsPlayback(generation), visibleItemID == id else { return }
        model.cardVisibilityChanged(item, visibleShare: 1)
        acknowledgeShowAgain(id)
    }

    private func recoverMissingFrame() async {
        let generation = model.playbackGeneration
        guard let id = playbackDeadline else { return }
        try? await Task.sleep(for: .milliseconds(Tuning.feedFirstFrameMaxMilliseconds))
        guard !Task.isCancelled, model.acceptsPlayback(generation), playbackDeadline == id,
              let item = model.item(id: id) else { return }
        videoUnavailable(item: item, code: nil, preloaded: false)
    }

    private func reconnect() {
        guard isVisible, model.isCurrentActivation else { return }
        if (model.videoFailure == .offline || model.newsFailure == .offline),
           !model.items.contains(where: { $0.kind.isContent }) {
            refresh()
            return
        }
        if let currentId, let item = model.item(id: currentId), item.kind.isVideo {
            model.cardPlaybackNeedsAnotherFrame(item)
            usefulPlaybackID = nil
            if cardIsActive { dwell?.resume(at: Date()) }
            if canPlayCurrent { firstFrame.cardShown(item.id, at: Date(), preloaded: false) }
        }
        players.resetAfterReconnect()
        preloadRetained()
    }

    /// A player refused its video (docs/unavailable-videos.md). The owner's rule: never
    /// display an unavailable video. On screen, the feed moves to the next card at once
    /// (the failed card leaves, so the next one is already in its place, and YouTube's
    /// error page was never visible: the embed only shows from its first real frame);
    /// ahead, the card is dropped before the learner reaches it.
    private func videoUnavailable(item: FeedItem, code: Int?, preloaded: Bool) {
        #if DEBUG
        // The screenshot fixture keeps its stand-in videos whether or not the simulator can play them.
        if NativeKitFixture.isOn { return }
        #endif
        guard isVisible, connectivity != .offline, model.acceptsResults, model.item(id: item.id) != nil else { return }
        let failedCurrent = currentId.flatMap { model.item(id: $0) }.flatMap { current in
            current.video?.videoId == item.video?.videoId ? current : nil
        }
        let next = failedCurrent.flatMap { FeedPlayerPolicy.recoveryId(after: $0, in: model.items) }
        model.playbackUnavailable(item, code: code, preloaded: preloaded && failedCurrent == nil)
        players.forget(id: item.id)
        if failedCurrent != nil {
            firstFrame.cancel()
            shownItem = nil   // no exit report for a card that never played
            dwell = nil
            usefulPlaybackID = nil
            let target = next.flatMap { model.item(id: $0)?.id } ?? model.items.dropFirst(model.currentIndex).first?.id
            setPage(target)
            if target == nil {
                let generation = model.playbackGeneration
                Task {
                    let oldIDs = Set(model.items.map(\.id))
                    await model.loadMoreIfNeeded(currentIndex: max(0, model.items.count - 1))
                    guard model.acceptsPlayback(generation), scrollId == nil else { return }
                    setPage(model.items.first(where: { !oldIDs.contains($0.id) })?.id ?? model.items.last?.id)
                }
            }
        }
        preloadRetained()
    }

    private func togglePause() {
        guard cardIsActive, let id = currentId, let item = model.item(id: id), item.kind.isVideo else { return }
        Haptics.tap()
        userPaused.toggle()
        savePosition()
        if userPaused { pausePlayback() }
    }

    private func pausePlayback() {
        if let currentId, let item = model.item(id: currentId) {
            players.pause(item)
            players.breakRun(currentId)
        }
        firstFrame.cancel()
        model.playbackDidStop()
    }

    /// Feed hidden or app backgrounded: stop the clock and credit the time.
    private func stopWatching() {
        pausePlayback()
        if store.isCurrentActivation(activation) {
            model.flushWatchCredit()
            model.persistCache()
        }
    }

    private func refresh() {
        refreshTask?.cancel()
        refreshTask = Task {
            while model.isLoading && !Task.isCancelled { try? await Task.sleep(for: .milliseconds(100)) }
            guard !Task.isCancelled, model.acceptsResults else { return }
            let position = currentPosition()
            stopWatching()
            setPage(nil)
            liveToday = nil
            usefulPlaybackID = nil
            players.relinquish()
            await model.refresh()
            if let position { await model.restorePosition(itemID: position.itemID) }
            guard !Task.isCancelled, model.acceptsResults else { return }
            claimPlayers()
            if let position, model.item(id: position.itemID) != nil {
                restoredPosition = position
                setPage(position.itemID)
            } else {
                setPage(model.items.first?.id)
            }
            preloadRetained()
        }
    }

    private func continueFilteredLoad() {
        refreshTask?.cancel()
        refreshTask = Task {
            await model.continueFilteredLoad()
            guard !Task.isCancelled, model.acceptsResults else { return }
            if currentId == nil || currentId == Self.footerId {
                setPage(model.items.first?.id)
            }
        }
    }

    private func lookUp(_ raw: String, line: String, on item: FeedItem) {
        guard let word = FeedWordLookup.word(from: raw) else { return }
        Haptics.select()
        let current = model.item(id: item.id) ?? item
        // FE-8: the tap resolves its lemma from the card's own form map (FE-6); a card
        // without a profile keeps only the taste signal.
        model.lookedUpWord(form: word, on: current, lex: current.lex,
                           atSeconds: players.controller(for: current)?.currentTime ?? 0)
        wordSelection = FeedWordSelection(word: word, context: line,
                                          origin: FeedWordLookup.origin(for: current.video), itemId: current.id)
    }

    /// The transcript sheet has closed: look up the word that closed it, if one did.
    private func lookUpTranscriptWord() {
        guard let request = transcriptWord else { return }
        transcriptWord = nil
        lookUp(request.word, line: request.line, on: request.item)
    }

    private func openFullVideo(_ item: FeedItem) {
        guard model.acceptsResults, currentId == item.id,
              let current = model.item(id: item.id), let video = current.fullVideo else { return }
        Haptics.tap()
        model.openedFull(current)
        watchRequest = FeedWatchRequest(video: video, startAt: FeedPlayerPolicy.fullVideoStart(for: current),
                                        cardId: current.id)
    }

    private func readArticle(_ item: FeedItem) {
        guard model.isCurrentActivation, item.article != nil else { return }
        Haptics.tap()
        model.openedFull(item)
        let request = UUID()
        latestReadingRequest = request
        articleTask?.cancel()
        // An editorially prepared rendition of this admitted story opens at once (adaptive material).
        if let prepared = model.prepareArticle(for: item) {
            articleToRead = FeedReadingRequest(id: request, article: prepared, prepared: true)
            return
        }
        // FE-8: a paid learner's personal version when the server gives one in time;
        // otherwise (and for everyone else) the shared level version on the card.
        articleTask = Task {
            let article = await rewrites.readableArticle(for: item, store: store, language: model.language)
            guard !Task.isCancelled, isActionable(item), latestReadingRequest == request, let article else { return }
            articleToRead = FeedReadingRequest(id: request, article: article, prepared: false)
        }
    }

    private func runPendingAction() {
        guard let action = pendingAction else { return }
        pendingAction = nil
        guard model.acceptsResults, currentId == action.itemID,
              let item = model.item(id: action.itemID) else { return }
        switch action {
        case .watchFull: openFullVideo(item)
        case .readArticle: readArticle(item)
        }
    }

    /// "Not interested": the model turns the creator and topic down; the feed
    /// moves on to the next card.
    private func notInterested(_ item: FeedItem) {
        Haptics.tap()
        detailsItem = nil
        model.notInterested(item)
        if let next = FeedPlayerPolicy.nextId(after: item.id, in: model.items) {
            withAnimation(Theme.motion(.snappy, reduceMotion: reduceMotion)) { setPage(next) }
        }
    }

    /// Watch's "Next video" (the full video would not play): close it and move to the
    /// card after the one it was opened from.
    private func watchNext(after cardId: String?) {
        watchRequest = nil
        if let next = FeedPlayerPolicy.nextId(after: cardId ?? currentId, in: model.items) {
            withAnimation(Theme.motion(.snappy, reduceMotion: reduceMotion)) { setPage(next) }
        }
    }

    /// The store did the saving; the screen only remembers the headword so
    /// subtitles highlight it.
    private func noteSaved(_ outcome: CaptureOutcome) {
        // FE-8: stamp the saved gap with the tapped word's lemma (FE-6 word evidence).
        if let selection = wordSelection, let itemId = selection.itemId {
            model.capturedWord(outcome, form: selection.word, onItemId: itemId)
        }
        switch outcome {
        case .saved(let gap), .duplicate(let gap):
            savedWords.insert(AppStore.captureKey(gap.frenchWord))
        case .rejected:
            break
        }
    }
}

// MARK: - Sheets modifier

/// Every sheet and full-screen view the feed opens, kept out of the screen's
/// body so the compiler checks them on their own.
private struct FeedSheetsModifier: ViewModifier {
    let store: AppStore
    let model: FeedModel
    @Binding var detailsItem: FeedItem?
    @Binding var showSettings: Bool
    @Binding var wordSelection: FeedWordSelection?
    @Binding var watchRequest: FeedWatchRequest?
    @Binding var articleToRead: FeedReadingRequest?
    @Binding var transcriptItem: FeedItem?
    @Binding var shadowingRequest: FeedShadowingRequest?
    let savedKeys: Set<String>
    let transcriptController: (FeedItem) -> YouTubePlayerController?
    /// (post, headword, the line it was tapped in)
    let onTranscriptWord: (FeedItem, String, String) -> Void
    let onTranscriptDismissed: () -> Void
    let onDetailsDismissed: () -> Void
    let onWatchFull: (FeedItem) -> Void
    let onReadArticle: (FeedItem) -> Void
    let onOpenOriginal: (FeedItem, URL) -> Void
    let onNotInterested: (FeedItem) -> Void
    let onWordSaved: (CaptureOutcome) -> Void
    /// "Next video" on Watch's unavailable state: close Watch, move past the card it came from.
    let onWatchNext: (String?) -> Void

    func body(content: Content) -> some View {
        content
            .sheet(item: $detailsItem, onDismiss: onDetailsDismissed) { item in
                details(item)
            }
            .sheet(isPresented: $showSettings) {
                FeedSettingsSheet(model: model)
                    .environment(store)
            }
            .sheet(item: $wordSelection) { selection in
                WordCaptureSheet(word: selection.word, context: selection.context, origin: selection.origin,
                                 accent: Theme.primary, onSaved: onWordSaved)
                    .environment(store)
                    .presentationDetents([.medium, .large])
            }
            .fullScreenCover(item: $watchRequest) { request in
                WatchPlayerView(video: request.video, startAt: request.startAt, contextualItemID: request.cardId,
                                onNextVideo: { onWatchNext(request.cardId) })
                    .environment(store)
            }
            .fullScreenCover(item: $articleToRead) { request in
                NavigationStack {
                    ArticleReaderView(article: request.article, feedModel: model, startsPrepared: request.prepared)
                }
                .environment(store)
            }
            .sheet(item: $transcriptItem, onDismiss: onTranscriptDismissed) { item in
                transcript(item)
            }
            .sheet(item: $shadowingRequest) { request in
                FeedShadowingSheet(request: request)
                    .environment(store)
                    .presentationDetents([.medium, .large])
            }
            .modifier(FeedUnfollowAskModifier(model: model))   // FE-22: "Unfollow?" before "Not interested"
    }

    /// The post's whole transcript; a word tapped in it closes the sheet and opens the word sheet.
    @ViewBuilder
    private func transcript(_ item: FeedItem) -> some View {
        if let controller = transcriptController(item) {
            FeedTranscriptSheet(item: item, model: model, controller: controller, savedKeys: savedKeys,
                                onWord: { word, line in onTranscriptWord(item, word, line) })
                .environment(store)
                .presentationDetents([.medium, .large])
        }
    }

    private func details(_ item: FeedItem) -> some View {
        FeedDetailsSheet(
            item: item,
            onWatchFull: item.fullVideo == nil ? nil : { onWatchFull(item) },
            onReadArticle: item.article == nil ? nil : { onReadArticle(item) },
            onOpenOriginal: { url in onOpenOriginal(item, url) },
            onNotInterested: { onNotInterested(item) },
            onShare: { model.shared(item) },
            model: model
        )
        .presentationDetents([.medium, .large])
        .environment(store)
    }
}

// MARK: - Status

/// Loading, offline, empty and end-of-feed states, in the kit's look: the feed's deep green ground
/// (over the bundled editorial artwork where a picture helps), a serif line, and one clear action.
private struct FeedStatusView: View {
    let systemImage: String
    let title: String
    let message: String
    var isLoading: Bool = false
    var primary: (String, () -> Void)? = nil
    var secondary: (String, () -> Void)? = nil
    /// The bundled editorial artwork, dimmed, behind the message.
    var showsArt = false

    var body: some View {
        ZStack {
            ground
            VStack(alignment: .leading, spacing: Space.md) {
                icon
                Text(title)
                    .kitDisplay(34)
                    .foregroundStyle(Theme.kitCream)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityAddTraits(.isHeader)
                Text(message)
                    .kitSans(16)
                    .foregroundStyle(Color.white.opacity(0.84))
                    .fixedSize(horizontal: false, vertical: true)
                buttons
            }
            .multilineTextAlignment(.leading)
            .frame(maxWidth: 420, alignment: .leading)
            .padding(.horizontal, Space.xxl)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    @ViewBuilder
    private var ground: some View {
        if showsArt {
            Theme.kitFeedGround
                .overlay(EditorialCoverArt().accessibilityHidden(true))
                .overlay(Theme.kitFeedGround.opacity(0.7))
                .clipped()
                .ignoresSafeArea()
        } else {
            Theme.kitFeedGround.ignoresSafeArea()
        }
    }

    @ViewBuilder
    private var icon: some View {
        if isLoading {
            ProgressView()
                .tint(Theme.kitCream)
                .controlSize(.large)
                .frame(height: Layout.statusIcon * 0.5, alignment: .leading)
        } else {
            Image(systemName: systemImage)
                .font(.system(size: Layout.statusIcon * 0.42, weight: .regular))
                .foregroundStyle(Theme.kitCream.opacity(0.85))
                .accessibilityHidden(true)
        }
    }

    @ViewBuilder
    private var buttons: some View {
        if primary != nil || secondary != nil {
            VStack(alignment: .leading, spacing: Space.sm) {
                if let primary {
                    Button(primary.0, action: primary.1)
                        .buttonStyle(KitFilledButtonStyle(fill: Theme.kitCream, text: Theme.kitForest))
                }
                if let secondary {
                    Button(secondary.0, action: secondary.1)
                        .buttonStyle(KitOutlineButtonStyle(tint: Theme.kitCream))
                }
            }
            .padding(.top, Space.sm)
        }
    }
}
