//
//  FeedView.swift
//  Okiri
//
//  Vertical feed, with one settled page owning playback and learning evidence.

import Foundation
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
    /// A Today card start: continue the lesson, mix it up, review.
    var start: (LearnStart) -> Void
    /// The feed's own sheets and covers came or went (for `AppStore.setHomePresenting`).
    var overlayChanged: (Bool) -> Void = { _ in }
}

/// The Personal feed. Home owns navigation when it mounts the feed.
struct FeedView: View {
    @Environment(AppStore.self) private var store
    private let home: FeedHomeActions?

    init() { home = nil }

    init(home: FeedHomeActions) { self.home = home }

    var body: some View {
        FeedScreen(store: store, home: home)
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

/// The Watch player opened from a card.
private struct FeedWatchRequest: Identifiable {
    let id = UUID()
    let video: YTVideo
    let startAt: Double?
    /// The card it was opened from ("Next video" moves past it if the video will not play).
    var cardId: String? = nil
}

/// What the details sheet asked for, run once it has closed.
private struct FeedDragStart {
    let itemID: String
    let offset: CGFloat
}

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
    let pool = YouTubePlayerPool.shared
    private var meters: [String: FeedWatchMeter] = [:]

    /// The card's player, when the pool gave it one (read in the view body: the pool is
    /// observed, so a card re-renders when it gains or loses its player).
    func controller(for item: FeedItem) -> YouTubePlayerController? {
        pool.controller(for: item.id)
    }

    /// Hand the pool's players to the cards around `currentIndex`.
    func sync(_ model: FeedModel, currentIndex: Int) {
        let wants = FeedPlayerPoolPlan.wanted(in: model.items, currentIndex: currentIndex)
        let nativeCaptions = Set(wants.compactMap { want -> String? in
            guard let item = model.item(id: want.id), model.needsPlayerCaptions(item) else { return nil }
            return item.id
        })
        pool.sync(wants, items: model.items, nativeCaptions: nativeCaptions, language: model.language.code)
    }

    func removeAll() {
        pool.releaseAll()
        meters = [:]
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

private struct FeedScreen: View {
    @Environment(AppStore.self) private var store
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.dynamicTypeSize) private var typeSize
    @Environment(\.openURL) private var openURL

    @State private var model: FeedModel
    @State private var players = FeedPlayerCache()
    /// Swipe to first frame, for `playback_first_frame` (docs/unavailable-videos.md).
    @State private var firstFrame = FeedFirstFrameClock()
    /// The page the scroll view is on.
    @State private var currentId: String?
    @State private var scrollId: String?
    @State private var scrollIsIdle = true
    @State private var dragStart: FeedDragStart?
    @State private var dragReturnID: String?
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
    @State private var articleToRead: NewsArticle?
    /// FE-8: opens a summary as the shared level version, or a paid learner's own.
    @State private var rewrites = NewsRewriteClient()
    @State private var speakPrompt: SpeakingPrompt?
    @State private var talkItem: FeedItem?
    /// The subtitle line handed to "Say it" (copy the subtitle).
    @State private var shadowingRequest: FeedShadowingRequest?
    /// The Today card as last re-read from the store (the feed builds it once per
    /// load; a finished lesson or review changes what it should say).
    @State private var liveToday: FeedToday?
    /// Smart search is open over the feed (SmartSearchLauncher.swift).
    @State private var searchOpen = false
    /// Wave 5 (source pages): the page a card's creator, channel or outlet name opened.
    @State private var sourcePage: SourcePageRequest?

    private let home: FeedHomeActions?
    private let activation: LearnerActivation

    private static let footerId = "feed.footer"

    init(store: AppStore, home: FeedHomeActions? = nil) {
        let homeEpoch = home?.activation?.epoch
        let model = FeedModel(store: store, selection: home?.selection ?? .init(), scope: home?.scope,
                              scopeIsCurrent: { home?.activation?.epoch == homeEpoch })
        model.microPacks = MicroPackService.live(store: store).source()   // FE-13: the core-words track's packs
        _model = State(initialValue: model)
        self.home = home
        activation = store.learnerActivation
    }

    private var screenState: FeedScreenState {
        FeedScreenState.resolve(isOpen: model.isOpen, hasLoaded: model.hasLoaded, isLoading: model.isLoading,
                                itemCount: model.items.count, videoFailure: model.videoFailure,
                                newsFailure: model.newsFailure)
    }

    private var isOverlayPresented: Bool {
        detailsItem != nil || showSettings || wordSelection != nil || watchRequest != nil
            || articleToRead != nil || speakPrompt != nil || shadowingRequest != nil || searchOpen
            || sourcePage != nil || talkItem != nil
    }

    /// The card on screen may play: the feed is visible, the app is active and
    /// no home cover (Learn, Profile, a lesson) is over it.
    private var screenActive: Bool {
        isVisible && model.acceptsResults && scenePhase == .active
            && !(home?.isCovered ?? false)
    }

    private var cardIsActive: Bool { screenActive && !isOverlayPresented && scrollIsIdle }

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .top) {
                content(safe: geo.safeAreaInsets)
                topChrome
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .background(Theme.background.ignoresSafeArea())
        .task { await initialLoad() }
        .onAppear { isVisible = true }
        .onDisappear {
            isVisible = false
            positionTask?.cancel()
            refreshTask?.cancel()
            articleTask?.cancel()
            stopWatching()
            if store.isCurrentActivation(activation) { savePosition() }
            home?.overlayChanged(false)
        }
        .onChange(of: currentId) { old, new in pageChanged(from: old, to: new) }
        .onChange(of: cardIsActive) { _, active in
            guard let item = shownItem, store.isCurrentActivation(activation) else { return }
            if active {
                if dwell == nil {
                    model.cardDidAppear(item)
                    dwell = ActivitySession(modality: .watching, startedAt: Date())
                } else {
                    dwell?.resume(at: Date())
                }
            } else {
                dwell?.pause(at: Date())
                stopWatching()
                savePosition()
            }
            model.cardVisibilityChanged(item, visibleShare: active ? 1 : 0)
        }
        .onChange(of: visiblePlayerReady) { _, _ in resumePlayerPosition() }
        .onChange(of: Set(model.followList.active.map(\.key))) { _, _ in
            if model.selection.stream == .following { refresh() }
        }
        .task(id: ImpressionActivation(cardID: currentId, isActive: cardIsActive)) {
            guard cardIsActive, let id = currentId else { return }
            try? await Task.sleep(for: .milliseconds(Int(Tuning.feedImpressionMinMs) + 1))
            guard !Task.isCancelled, cardIsActive, currentId == id, let item = model.item(id: id) else { return }
            model.cardVisibilityChanged(item, visibleShare: 1)
        }
        .onChange(of: currentId.flatMap { model.item(id: $0) }.map { model.needsPlayerCaptions($0) }) { _, _ in
            preloadRetained()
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
        .fullScreenCover(item: $talkItem) { item in
            FeedTalkCallView(item: item, onClose: { talkItem = nil })
                .environment(store)
        }
        .modifier(sheets)
        .modifier(SourcePagePresentation(request: $sourcePage, model: model, store: store))   // wave 5: source pages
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
            FeedStatusView(systemImage: "rectangle.stack", title: "Nothing to show right now",
                           message: emptyMessage,
                           primary: model.canContinueFilteredLoad ? ("Look for more", { continueFilteredLoad() })
                               : ("Try again", { refresh() }),
                           secondary: emptySecondaryAction)
        case .locked:
            FeedStatusView(systemImage: "lock.fill", title: "Your feed opens soon",
                           message: "Keep going with your lessons and it unlocks.")
        }
    }

    private func pager(safe: EdgeInsets) -> some View {
        let insets = FeedChromeInsets(top: safe.top + Layout.topBar,
                                      bottom: safe.bottom + Layout.pillRow,
                                      safeBottom: safe.bottom)
        let keys = savedKeys
        return ScrollView(.vertical) {
            LazyVStack(spacing: 0) {
                ForEach(model.items) { item in
                    page(item, insets: insets, savedKeys: keys)
                        .containerRelativeFrame(.horizontal)
                        .containerRelativeFrame(.vertical) { height, _ in
                            height * (item.kind == .clip && !typeSize.isAccessibilitySize ? 0.9 : 1)
                        }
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
        .scrollTargetBehavior(.viewAligned(limitBehavior: .alwaysByOne))
        .scrollPosition(id: $scrollId, anchor: .top)
        .onChange(of: scrollId) { _, id in
            if scrollIsIdle, dragReturnID == nil { currentId = id }
        }
        .onScrollPhaseChange { oldPhase, phase, context in
            updateScrollPhase(from: oldPhase, to: phase, geometry: context.geometry)
        }
        .scrollIndicators(.hidden)
        .ignoresSafeArea()
    }

    private func updateScrollPhase(from oldPhase: ScrollPhase, to phase: ScrollPhase, geometry: ScrollGeometry) {
        if phase == .tracking || (phase == .interacting && dragStart == nil) {
            dragStart = currentId.map { FeedDragStart(itemID: $0, offset: geometry.contentOffset.y) }
            dragReturnID = nil
        }
        if oldPhase == .interacting, let start = dragStart {
            let distance = abs(geometry.contentOffset.y - start.offset)
            if distance < geometry.containerSize.height * 0.12 {
                dragReturnID = start.itemID
            }
        }
        scrollIsIdle = phase == .idle
        guard scrollIsIdle else { return }
        if let returnID = dragReturnID, model.item(id: returnID) != nil {
            currentId = returnID
            if scrollId != returnID {
                withAnimation(Theme.motion(.snappy, reduceMotion: reduceMotion)) { scrollId = returnID }
            }
        } else {
            currentId = scrollId
        }
        dragStart = nil
        dragReturnID = nil
    }

    /// One page: the Today card (pinned first, drawn here as the home's card), or
    /// any other card through `FeedCardPage`.
    @ViewBuilder
    private func page(_ item: FeedItem, insets: FeedChromeInsets, savedKeys: Set<String>) -> some View {
        if item.kind == .today, let today = liveToday ?? item.today {
            TodayCardPage(today: today, ring: store.levelRingBadge, showsDueCount: store.showsDueCount,
                          insets: insets, actions: todayActions)
        } else {
            cardPage(item, insets: insets, savedKeys: savedKeys)
        }
    }

    private func cardPage(_ item: FeedItem, insets: FeedChromeInsets, savedKeys: Set<String>) -> some View {
        let isCurrent = item.id == currentId && scrollIsIdle
        return FeedCardPage(
            item: item,
            model: model,
            controller: isCurrent && model.canMountPlayer(for: item) ? players.controller(for: item) : nil,
            shouldPlay: FeedPlayerPolicy.shouldPlay(isCurrent: isCurrent, screenVisible: screenActive,
                                                    overlayPresented: isOverlayPresented, userPaused: userPaused),
            isUserPaused: isCurrent && userPaused && item.kind.isVideo,
            savedKeys: savedKeys,
            insets: insets,
            actions: cardActions(for: item),
            canProgress: isCurrent && cardIsActive
        )
    }

    private var footer: some View {
        ZStack {
            AuraBackground()
            if model.isLoading {
                FeedStatusView(systemImage: "sparkles", title: "Finding more for you",
                               message: "New videos and stories are on their way.", isLoading: true)
            } else {
                FeedStatusView(systemImage: "checkmark.seal", title: "You're all caught up",
                               message: "Refresh for a new batch, or change what the feed shows.",
                               primary: model.canContinueFilteredLoad ? ("Look for more", { continueFilteredLoad() })
                                   : ("Refresh", { refresh() }),
                               secondary: feedSettingsAction)
            }
        }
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
        model.emptyInventoryMessage ?? "Choose All formats or refresh to check for more posts."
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
            speakPrompt: $speakPrompt,
            shadowingRequest: $shadowingRequest,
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

    private func cardActions(for page: FeedItem) -> FeedCardActions {
        FeedCardActions(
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
            speak: { item in
                guard isActionable(item), let prompt = item.speakPrompt else { return }
                Haptics.tap()
                speakPrompt = prompt
            },
            answer: { item, index in
                guard isActionable(item), let correct = model.answerQuickCheck(item, optionIndex: index) else { return }
                if correct { Haptics.success() } else { Haptics.error() }
            },
            playbackChanged: { playing in
                guard currentId == page.id else { return }
                if playing, cardIsActive, !userPaused {
                    model.playbackDidStart()
                    firstFrameShown()
                } else {
                    model.playbackDidStop()
                }
            },
            timeSample: { id, time, playing in
                guard currentId == id, cardIsActive else { return }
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
            openTalk: { item in
                guard isActionable(item), FeedTalkCallView.scenario(for: item) != nil else { return }
                stopWatching()
                talkItem = item
            },
            advanceAfterPractice: { item in advanceAfterPractice(item) }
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

    private func initialLoad() async {
        players.pool.onFailure = { cardId, failure, preloaded in
            videoUnavailable(cardId: cardId, failure: failure, preloaded: preloaded)
        }
        await model.load()
        guard !Task.isCancelled, store.isCurrentActivation(activation) else { return }
        let position = home.flatMap { $0.scope?.loadPosition(for: $0.selection) }
        if let position {
            await model.restorePosition(itemID: position.itemID)
        }
        guard !Task.isCancelled, model.acceptsResults else { return }
        if let position, model.item(id: position.itemID) != nil {
            restoredPosition = position
            setPage(position.itemID)
        } else {
            setPage(model.items.first?.id)
        }
        await model.prepareAhead(currentIndex: currentIndex)
        guard !Task.isCancelled, isVisible, store.isCurrentActivation(activation) else { return }
        preloadRetained()
    }

    private func setPage(_ id: String?) {
        scrollId = id
        if scrollIsIdle { currentId = id }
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
        guard store.isCurrentActivation(activation) else { return }
        model.playbackDidStop()
        userPaused = restoredPosition?.itemID == new ? restoredPosition?.userPaused ?? false : false
        pendingSeek = restoredPosition?.itemID == new ? restoredPosition?.playback : nil
        restoredPosition = nil
        articleTask?.cancel()
        if let old {
            players.pool.controller(for: old)?.pause()
            if let leaving = shownItem, leaving.id == old {
                model.cardDidDisappear(leaving, watchedSeconds: players.takeWatched(id: old),
                                       visibleSeconds: dwell?.activeSeconds(at: Date()))
            }
        }
        shownItem = nil
        dwell = nil
        firstFrame.cancel()
        guard let new, let item = model.item(id: new), isVisible else {
            preloadRetained()
            return
        }
        shownItem = item
        if item.kind.isVideo {
            firstFrame.cardShown(item.id, at: Date(), preloaded: players.pool.isPrimed(item.id))
        }
        if cardIsActive {
            model.cardDidAppear(item)
            dwell = ActivitySession(modality: .watching, startedAt: Date())
        }
        preloadRetained()
        resumePlayerPosition()
        savePosition()
        let index = currentIndex
        positionTask?.cancel()
        positionTask = Task {
            await model.loadMoreIfNeeded(currentIndex: index)
            guard !Task.isCancelled, currentId == new else { return }
            await model.prepareAhead(currentIndex: index)
            guard !Task.isCancelled, currentId == new else { return }
            preloadRetained()
        }
    }

    private func preloadRetained() {
        guard isVisible, model.acceptsResults else { return }
        players.sync(model, currentIndex: currentIndex)
    }

    /// The card on screen started playing: how long the swipe waited for video.
    private func firstFrameShown() {
        guard let id = currentId, let item = model.item(id: id),
              let measured = firstFrame.playing(id, at: Date()) else { return }
        model.playbackFirstFrame(item, milliseconds: measured.milliseconds, preloaded: measured.preloaded)
    }

    /// A player refused its video (docs/unavailable-videos.md). The owner's rule: never
    /// display an unavailable video. On screen, the feed moves to the next card at once
    /// (the failed card leaves, so the next one is already in its place, and YouTube's
    /// error page was never visible: the embed only shows from its first real frame);
    /// ahead, the card is dropped before the learner reaches it.
    private func videoUnavailable(cardId: String, failure: PlaybackFailure, preloaded: Bool) {
        guard isVisible, model.acceptsResults, let item = model.item(id: cardId) else { return }
        players.forget(id: cardId)
        if cardId == currentId {
            firstFrame.cancel()
            shownItem = nil   // no exit report for a card that never played
            let next = FeedPlayerPolicy.nextId(after: cardId, in: model.items)
            model.playbackUnavailable(item, code: failure.code, preloaded: false)
            setPage(next)
            if next == nil {
                let index = max(0, model.items.count - 1)
                Task { await model.loadMoreIfNeeded(currentIndex: index) }
            }
        } else {
            model.playbackUnavailable(item, code: failure.code, preloaded: preloaded)
        }
        preloadRetained()
    }

    private func togglePause() {
        guard cardIsActive, let id = currentId, let item = model.item(id: id), item.kind.isVideo else { return }
        Haptics.tap()
        userPaused.toggle()
        savePosition()
        if userPaused { model.playbackDidStop() }
    }

    /// Feed hidden or app backgrounded: stop the clock and credit the time.
    private func stopWatching() {
        if let currentId { players.pool.controller(for: currentId)?.pause() }
        model.playbackDidStop()
        if store.isCurrentActivation(activation) { model.flushWatchCredit() }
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
            players.removeAll()
            await model.refresh()
            if let position { await model.restorePosition(itemID: position.itemID) }
            guard !Task.isCancelled, model.acceptsResults else { return }
            if let position, model.item(id: position.itemID) != nil {
                restoredPosition = position
                setPage(position.itemID)
            } else {
                setPage(model.items.first?.id)
            }
            await model.prepareAhead(currentIndex: currentIndex)
            guard !Task.isCancelled, model.acceptsResults else { return }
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

    private func openFullVideo(_ item: FeedItem) {
        guard model.acceptsResults, currentId == item.id,
              let current = model.item(id: item.id), let video = current.fullVideo else { return }
        Haptics.tap()
        model.openedFull(current)
        watchRequest = FeedWatchRequest(video: video, startAt: FeedPlayerPolicy.fullVideoStart(for: current),
                                        cardId: current.id)
    }

    private func readArticle(_ item: FeedItem) {
        guard item.article != nil else { return }
        Haptics.tap()
        model.openedFull(item)
        // FE-8: a paid learner's personal version when the server gives one in time;
        // otherwise (and for everyone else) the shared level version on the card.
        articleTask?.cancel()
        articleTask = Task {
            let article = await rewrites.readableArticle(for: item, store: store, language: model.language)
            guard !Task.isCancelled, isActionable(item) else { return }
            articleToRead = article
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
    @Binding var articleToRead: NewsArticle?
    @Binding var speakPrompt: SpeakingPrompt?
    @Binding var shadowingRequest: FeedShadowingRequest?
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
            .fullScreenCover(item: $articleToRead) { article in
                NavigationStack {
                    ArticleReaderView(article: article, feedModel: model)
                }
                .environment(store)
            }
            .fullScreenCover(item: $speakPrompt) { prompt in
                SpeakView(onClose: { speakPrompt = nil }, initialPrompt: prompt)
                    .environment(store)
            }
            .sheet(item: $shadowingRequest) { request in
                FeedShadowingSheet(request: request)
                    .environment(store)
                    .presentationDetents([.medium, .large])
            }
            .modifier(FeedUnfollowAskModifier(model: model))   // FE-22: "Unfollow?" before "Not interested"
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

/// Loading, offline, empty and end-of-feed states, in the feed's look.
private struct FeedStatusView: View {
    let systemImage: String
    let title: String
    let message: String
    var isLoading: Bool = false
    var primary: (String, () -> Void)? = nil
    var secondary: (String, () -> Void)? = nil

    var body: some View {
        ZStack {
            AuraBackground()
            VStack(spacing: Space.lg) {
                icon
                VStack(spacing: Space.sm) {
                    Text(title)
                        .scaledFont(24, weight: .bold)
                        .foregroundStyle(Theme.text)
                        .accessibilityAddTraits(.isHeader)
                    Text(message)
                        .scaledFont(16)
                        .foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .multilineTextAlignment(.center)
                buttons
            }
            .padding(.horizontal, Space.xxl)
        }
    }

    @ViewBuilder
    private var icon: some View {
        if isLoading {
            ProgressView()
                .tint(.white)
                .controlSize(.large)
                .frame(width: Layout.statusIcon, height: Layout.statusIcon)
                .glassSurface(in: Circle())
        } else {
            Image(systemName: systemImage)
                .font(.system(size: Layout.statusIcon * 0.4, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: Layout.statusIcon, height: Layout.statusIcon)
                .glassSurface(in: Circle())
                .accessibilityHidden(true)
        }
    }

    @ViewBuilder
    private var buttons: some View {
        if primary != nil || secondary != nil {
            VStack(spacing: Space.md) {
                if let primary {
                    Button(primary.0, action: primary.1)
                        .buttonStyle(PrimaryCapsuleButtonStyle(fullWidth: false))
                }
                if let secondary {
                    Button(secondary.0, action: secondary.1)
                        .buttonStyle(.okiriGlass)
                }
            }
            .padding(.top, Space.sm)
        }
    }
}
