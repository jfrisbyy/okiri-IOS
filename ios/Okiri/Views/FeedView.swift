//
//  FeedView.swift
//  Okiri
//
//  For you (docs/redesign-spec.md, pass 2): a vertical paging feed of YouTube
//  Shorts, clips from long videos, news snaps, quick checks, speaking prompts,
//  micro lessons and progress cards, one full-bleed card per page. Pass 2 makes
//  it the whole home screen (`AppHomeView`): the Today card is the first page
//  (`TodayCard.swift`), and the top bar holds the level ring (opens Learn),
//  "For you" and the avatar (opens Profile). On its own (`FeedView()`) the top
//  bar keeps feed settings and the language pill. Each page carries its own
//  calm chrome (`FeedCards.swift`).
//
//  This screen owns the players: only the card on screen plays, the next one
//  is preloaded, and players further away are torn down (`FeedPlayerPolicy`).
//  It reports what happens — a card came or went, playback started or
//  stopped, a like, a save, a lookup — to `FeedModel`, which decides and
//  records everything. Watching time is credited when the feed goes away or
//  the app leaves the foreground.
//

import Foundation
import SwiftUI

/// What the feed-first home (`AppHomeView`) hands the feed: the two top buttons,
/// the Today card's starts, and whether one of its own covers is up. The feed
/// only reports taps; the home decides and presents.
struct FeedHomeActions {
    /// Bumped by the home when something the Today card shows may have changed
    /// (a lesson or Learn closed), so the card re-reads the store.
    var refreshToken: Int = 0
    /// One of the home's covers (Learn, Profile, a lesson) is over the feed.
    var isCovered: Bool = false
    /// Top-left level ring.
    var openLearn: () -> Void
    /// Top-right avatar: "Open profile" in its language drop-down (task #36).
    var openProfile: () -> Void
    /// The avatar drop-down's "Learn a new language" (task #36).
    var addLanguage: () -> Void = {}
    /// A Today card start: continue the lesson, mix it up, review.
    var start: (LearnStart) -> Void
    /// The feed's own sheets and covers came or went (for `AppStore.setHomePresenting`).
    var overlayChanged: (Bool) -> Void = { _ in }
}

/// The For You feed. Reads the store from the environment. As the whole home
/// screen (`AppHomeView`) it carries the level ring and avatar buttons and the
/// Today card's actions; on its own (`init()`) it keeps its original chrome.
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
    /// The level ring button (top left) and its stroke.
    static let ringButton: CGFloat = 46
    static let ringButtonLine: CGFloat = 4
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
}

/// What the details sheet asked for, run once it has closed.
private enum FeedPendingAction {
    case watchFull(FeedItem)
    case readArticle(FeedItem)
}

// MARK: - Player cache

/// The live players, keyed by card id, and how much of each card was watched.
/// Which players live is `FeedPlayerPolicy`'s call; this only holds them.
@MainActor
private final class FeedPlayerCache {
    private var controllers: [String: YouTubePlayerController] = [:]
    private var meters: [String: FeedWatchMeter] = [:]

    /// The card's player, created (paused, at its window's start) when the
    /// card may have one.
    func controller(for item: FeedItem) -> YouTubePlayerController? {
        if let existing = controllers[item.id] { return existing }
        guard FeedPlayerPolicy.canCreatePlayer(for: item), let video = item.video else { return nil }
        let controller = YouTubePlayerController(videoId: video.videoId, autoplay: false,
                                                 startAt: FeedPlayerPolicy.playerStart(for: item))
        controllers[item.id] = controller
        return controller
    }

    /// Tear down every player not in `ids`.
    func keepOnly(_ ids: Set<String>) {
        for (id, controller) in controllers where !ids.contains(id) {
            controller.tearDown()
            controllers[id] = nil
        }
    }

    func removeAll() {
        keepOnly([])
        meters = [:]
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
    @Environment(\.openURL) private var openURL

    @State private var model: FeedModel
    @State private var players = FeedPlayerCache()
    /// The page the scroll view is on.
    @State private var currentId: String?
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
    /// The subtitle line handed to "Say it" (copy the subtitle).
    @State private var shadowingRequest: FeedShadowingRequest?
    /// The Today card as last re-read from the store (the feed builds it once per
    /// load; a finished lesson or review changes what it should say).
    @State private var liveToday: FeedToday?

    private let home: FeedHomeActions?

    private static let footerId = "feed.footer"

    init(store: AppStore, home: FeedHomeActions? = nil) {
        let model = FeedModel(store: store)
        model.microPacks = MicroPackService.live(store: store).source()   // FE-13: the core-words track's packs
        _model = State(initialValue: model)
        self.home = home
    }

    private var screenState: FeedScreenState {
        FeedScreenState.resolve(isOpen: model.isOpen, hasLoaded: model.hasLoaded, isLoading: model.isLoading,
                                itemCount: model.items.count, videoFailure: model.videoFailure,
                                newsFailure: model.newsFailure)
    }

    private var isOverlayPresented: Bool {
        detailsItem != nil || showSettings || wordSelection != nil || watchRequest != nil
            || articleToRead != nil || speakPrompt != nil || shadowingRequest != nil
    }

    /// The card on screen may play: the feed is visible, the app is active and
    /// no home cover (Learn, Profile, a lesson) is over it.
    private var screenActive: Bool { isVisible && scenePhase == .active && !(home?.isCovered ?? false) }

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
            stopWatching()
        }
        .onChange(of: currentId) { old, new in pageChanged(from: old, to: new) }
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
        .modifier(sheets)
    }

    // MARK: Content

    @ViewBuilder
    private func content(safe: EdgeInsets) -> some View {
        switch screenState {
        case .feed:
            pager(safe: safe)
        case .loading:
            FeedStatusView(systemImage: "sparkles", title: "Finding French for you",
                           message: "Shorts, clips and news, picked for your level.", isLoading: true)
        case .offline:
            FeedStatusView(systemImage: "wifi.slash", title: VideoFeedCopy.title(.offline),
                           message: VideoFeedCopy.message(.offline),
                           primary: ("Try again", { refresh() }))
        case .empty:
            FeedStatusView(systemImage: "rectangle.stack", title: "Nothing to show right now",
                           message: "Turn more card types on in feed settings, or try again in a moment.",
                           primary: ("Try again", { refresh() }),
                           secondary: ("Feed settings", { showSettings = true }))
        case .locked:
            FeedStatusView(systemImage: "lock.fill", title: "Your feed opens soon",
                           message: "Keep going with your lessons and it unlocks.")
        }
    }

    private func pager(safe: EdgeInsets) -> some View {
        let insets = FeedChromeInsets(top: safe.top + Layout.topBar,
                                      bottom: safe.bottom + Layout.pillRow,
                                      safeBottom: safe.bottom)
        let retained = retainedIds
        let keys = savedKeys
        return ScrollView(.vertical) {
            LazyVStack(spacing: 0) {
                ForEach(model.items) { item in
                    page(item, insets: insets, retained: retained, savedKeys: keys)
                        .containerRelativeFrame([.horizontal, .vertical])
                        .id(item.id)
                }
                if model.isLoading || model.isExhausted {
                    footer
                        .containerRelativeFrame([.horizontal, .vertical])
                        .id(Self.footerId)
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.paging)
        .scrollPosition(id: $currentId)
        .scrollIndicators(.hidden)
        .ignoresSafeArea()
    }

    /// One page: the Today card (pinned first, drawn here as the home's card), or
    /// any other card through `FeedCardPage`.
    @ViewBuilder
    private func page(_ item: FeedItem, insets: FeedChromeInsets, retained: Set<String>,
                      savedKeys: Set<String>) -> some View {
        if item.kind == .today, let today = liveToday ?? item.today {
            TodayCardPage(today: today, ring: store.levelRingBadge, showsDueCount: store.showsDueCount,
                          insets: insets, actions: todayActions)
        } else {
            cardPage(item, insets: insets, retained: retained, savedKeys: savedKeys)
        }
    }

    private func cardPage(_ item: FeedItem, insets: FeedChromeInsets, retained: Set<String>,
                          savedKeys: Set<String>) -> some View {
        let isCurrent = item.id == currentId
        return FeedCardPage(
            item: item,
            model: model,
            controller: retained.contains(item.id) ? players.controller(for: item) : nil,
            shouldPlay: FeedPlayerPolicy.shouldPlay(isCurrent: isCurrent, screenVisible: screenActive,
                                                    overlayPresented: isOverlayPresented, userPaused: userPaused),
            isUserPaused: isCurrent && userPaused && item.kind.isVideo,
            savedKeys: savedKeys,
            insets: insets,
            actions: cardActions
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
                               primary: ("Refresh", { refresh() }),
                               secondary: ("Feed settings", { showSettings = true }))
            }
        }
    }

    private var currentIndex: Int {
        guard let currentId else { return 0 }
        return model.items.firstIndex { $0.id == currentId } ?? 0
    }

    private var retainedIds: Set<String> {
        FeedPlayerPolicy.retainedIds(in: model.items, currentIndex: currentIndex)
    }

    /// What subtitles highlight as saved: the deck's headwords and this session's.
    private var savedKeys: Set<String> {
        savedWords.union(store.savedHeadwordKeys())
    }

    // MARK: Top chrome

    private var topChrome: some View {
        VStack(spacing: Space.sm) {
            ZStack {
                Text("For you")
                    .scaledFont(18, weight: .bold)
                    .foregroundStyle(.white)
                    .shadow(color: .black.opacity(0.5), radius: 6)
                    .accessibilityAddTraits(.isHeader)
                if let home {
                    homeButtons(home)
                } else {
                    feedButtons
                }
            }
            if let notice = model.fallbackNotice, !noticeDismissed, screenState == .feed {
                fallbackNotice(notice)
            }
        }
        .padding(.horizontal, Space.lg)
        .padding(.top, Space.xs)
    }

    /// The feed on its own: feed settings (left) and the language pill (right).
    private var feedButtons: some View {
        HStack {
            GlassCircleButton(systemImage: "slider.horizontal.3", accessibilityLabel: "Feed settings") {
                Haptics.tap()
                showSettings = true
            }
            Spacer(minLength: 0)
            GlassPill {
                Image(systemName: "globe")
                Text(model.language.displayName)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Language: \(model.language.displayName)")
        }
    }

    /// The feed as the home screen: the level ring (left) opens Learn, the avatar
    /// (right) opens Profile. Feed settings live in Profile and in the feed's
    /// own empty and end states.
    private func homeButtons(_ home: FeedHomeActions) -> some View {
        HStack {
            levelRingButton(home)
            Spacer(minLength: 0)
            // Task #36: the avatar opens the language switcher (languages, "Learn a new
            // language", "Open profile"); a switch rebuilds this screen (`AppHomeView`).
            LanguageSwitcherButton(store: store, size: Layout.ringButton,
                                   onLearnNewLanguage: home.addLanguage, onOpenProfile: home.openProfile)
        }
    }

    private func levelRingButton(_ home: FeedHomeActions) -> some View {
        let ring = store.levelRingBadge
        return Button {
            Haptics.tap()
            home.openLearn()
        } label: {
            ProgressRing(fraction: ring.fraction, lineWidth: Layout.ringButtonLine, color: Theme.primary) {
                Text(ring.badge)
                    .scaledFont(13, weight: .heavy)
                    .foregroundStyle(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
            }
            .padding(Layout.ringButtonLine)
            .frame(width: Layout.ringButton, height: Layout.ringButton)
            .glassSurface(in: Circle(), interactive: true)
            .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Learn")
        .accessibilityValue(ring.spoken)
        .accessibilityHint("Opens your path, full lessons and practice")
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
                pendingAction = .watchFull(item)
                detailsItem = nil
            },
            onReadArticle: { item in
                pendingAction = .readArticle(item)
                detailsItem = nil
            },
            onOpenOriginal: { item, url in
                model.openedFull(item)
                openURL(url)
            },
            onNotInterested: { item in notInterested(item) },
            onWordSaved: { outcome in noteSaved(outcome) }
        )
    }

    // MARK: Card actions

    private var cardActions: FeedCardActions {
        FeedCardActions(
            togglePause: { togglePause() },
            doubleTapLike: { item in
                if FeedChromeRules.doubleTapLikes(isLiked: model.isLiked(item)) {
                    Haptics.select()
                    model.toggleLike(item)
                }
            },
            toggleLike: { item in
                Haptics.select()
                model.toggleLike(item)
            },
            toggleSave: { item in
                Haptics.select()
                model.toggleSave(item)
            },
            showDetails: { item in
                Haptics.tap()
                detailsItem = model.item(id: item.id) ?? item
            },
            lookUpWord: { item, raw, line in lookUp(raw, line: line, on: item) },
            openFullVideo: { item in openFullVideo(item) },
            readArticle: { item in readArticle(item) },
            speak: { item in
                guard let prompt = item.speakPrompt else { return }
                Haptics.tap()
                speakPrompt = prompt
            },
            answer: { item, index in
                guard let correct = model.answerQuickCheck(item, optionIndex: index) else { return }
                if correct { Haptics.success() } else { Haptics.error() }
            },
            playbackChanged: { playing in
                if playing { model.playbackDidStart() } else { model.playbackDidStop() }
            },
            timeSample: { id, time, playing in
                players.observe(id: id, time: time, isPlaying: playing)
            },
            answerMicro: { item, itemIndex, option in
                guard let correct = model.answerMicroLesson(item, itemIndex: itemIndex, optionIndex: option) else { return }
                if correct { Haptics.success() } else { Haptics.error() }
            },
            sayLine: { item, line in
                guard FeedShadowing.canSay(line) else { return }
                Haptics.tap()
                shadowingRequest = FeedShadowingRequest(line: line.text, title: item.title)
            },
            openLearn: openLearnAction,
            answerTyped: { item, itemIndex, text in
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
                guard let sayIt = item.sayIt else { return }
                Haptics.tap()
                let hidden = !model.isSayItRevealed(item)
                shadowingRequest = FeedShadowingRequest(
                    line: sayIt.line, title: sayIt.conceptName,
                    englishPrompt: hidden ? sayIt.english : nil,
                    onReveal: { model.revealSayIt(item) },
                    onHeard: { transcript in model.recordSayItAttempt(item, transcript: transcript) })
            },
            revealSayIt: { item in model.revealSayIt(item) }
        )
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
        await model.load()
        if currentId == nil, let first = model.items.first {
            currentId = first.id
        }
        await model.prepareAhead(currentIndex: currentIndex)
        preloadRetained()
    }

    /// The learner paged: the card that left reports its dwell and watched
    /// time, the new one counts as seen, far players go, and the model fetches
    /// and prepares ahead.
    private func pageChanged(from old: String?, to new: String?) {
        model.playbackDidStop()
        userPaused = false
        if let old {
            let leaving = model.item(id: old) ?? (shownItem?.id == old ? shownItem : nil)
            if let leaving {
                model.cardDidDisappear(leaving, watchedSeconds: players.takeWatched(id: old))
            }
        }
        shownItem = nil
        guard let new, let item = model.item(id: new) else {
            players.keepOnly(retainedIds)
            return
        }
        shownItem = item
        model.cardDidAppear(item)
        players.keepOnly(retainedIds)
        preloadRetained()
        let index = currentIndex
        Task {
            await model.loadMoreIfNeeded(currentIndex: index)
            await model.prepareAhead(currentIndex: index)
            preloadRetained()
        }
    }

    /// Start loading the players the policy keeps (the next card's included),
    /// before the lazy stack draws their pages.
    private func preloadRetained() {
        for id in retainedIds {
            if let item = model.item(id: id) { _ = players.controller(for: item) }
        }
    }

    private func togglePause() {
        guard let id = currentId, let item = model.item(id: id), item.kind.isVideo else { return }
        Haptics.tap()
        userPaused.toggle()
        if userPaused { model.playbackDidStop() }
    }

    /// Feed hidden or app backgrounded: stop the clock and credit the time.
    private func stopWatching() {
        model.playbackDidStop()
        model.flushWatchCredit()
    }

    private func refresh() {
        Haptics.tap()
        Task {
            stopWatching()
            currentId = nil
            liveToday = nil
            players.removeAll()
            await model.refresh()
            currentId = model.items.first?.id
            await model.prepareAhead(currentIndex: 0)
            preloadRetained()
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
        let current = model.item(id: item.id) ?? item
        guard let video = current.fullVideo else { return }
        Haptics.tap()
        model.openedFull(current)
        watchRequest = FeedWatchRequest(video: video, startAt: FeedPlayerPolicy.fullVideoStart(for: current))
    }

    private func readArticle(_ item: FeedItem) {
        guard item.article != nil else { return }
        Haptics.tap()
        model.openedFull(item)
        // FE-8: a paid learner's personal version when the server gives one in time;
        // otherwise (and for everyone else) the shared level version on the card.
        Task {
            articleToRead = await rewrites.readableArticle(for: item, store: store, language: model.language)
        }
    }

    private func runPendingAction() {
        guard let action = pendingAction else { return }
        pendingAction = nil
        switch action {
        case .watchFull(let item): openFullVideo(item)
        case .readArticle(let item): readArticle(item)
        }
    }

    /// "Not interested": the model turns the creator and topic down; the feed
    /// moves on to the next card.
    private func notInterested(_ item: FeedItem) {
        Haptics.tap()
        detailsItem = nil
        model.notInterested(item)
        if let next = FeedPlayerPolicy.nextId(after: item.id, in: model.items) {
            withAnimation(Theme.motion(.snappy, reduceMotion: reduceMotion)) { currentId = next }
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
                WatchPlayerView(video: request.video, startAt: request.startAt)
                    .environment(store)
            }
            .fullScreenCover(item: $articleToRead) { article in
                NavigationStack {
                    ArticleReaderView(article: article)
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
