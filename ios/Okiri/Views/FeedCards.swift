//
//  FeedCards.swift
//  Okiri
//
//  The For You feed's pages (docs/redesign-spec.md, "For you"): one full-bleed
//  card per page — a vertical Short, a clip from a long video over its blurred
//  thumbnail, a news snap, a quick check and a speaking prompt, plus the
//  pass-2 micro lesson and progress cards (`FeedPracticeCards.swift`) — with
//  the calm chrome on top: subtitles timed to the player, the right rail (like,
//  save, more — never a count), the source pill that opens the details sheet,
//  and on video cards "Say it" for the subtitle line on screen ("Copy the
//  subtitle", recorded in the sheet `FeedShadowingSheet`).
//
//  Cards only draw and report. What plays, where a player seeks, what a tap
//  looks up and how an answer reads are decided in `FeedPlayback.swift` and
//  `FeedModel`; the feed screen (`FeedView`) turns the reports into calls.
//

import Foundation
import SwiftUI

// MARK: - Actions

/// What a page reports to the feed screen.
struct FeedCardActions {
    var togglePause: () -> Void
    var doubleTapLike: (FeedItem) -> Void
    var toggleLike: (FeedItem) -> Void
    var toggleSave: (FeedItem) -> Void
    var showDetails: (FeedItem) -> Void
    /// (card, tapped headword, the subtitle line it was tapped in)
    var lookUpWord: (FeedItem, String, String) -> Void
    var openFullVideo: (FeedItem) -> Void
    var readArticle: (FeedItem) -> Void
    var speak: (FeedItem) -> Void
    var answer: (FeedItem, Int) -> Void
    /// The card on screen started (true) or stopped (false) playing.
    var playbackChanged: (Bool) -> Void
    /// (card id, playback time, is playing) — every player time sample.
    var timeSample: (String, Double, Bool) -> Void
    /// (micro lesson card, item index, option index)
    var answerMicro: (FeedItem, Int, Int) -> Void
    /// "Say it" on the subtitle line on screen (copy the subtitle).
    var sayLine: (FeedItem, TranscriptSegment) -> Void
    /// "See your path" on a progress card; nil where there is no Learn to open.
    var openLearn: (() -> Void)? = nil
    /// (card, micro-lesson item index — nil for a recall check —, typed text)
    var answerTyped: (FeedItem, Int?, String) -> Void = { _, _, _ in }
    /// The mic on a Say-it card.
    var sayIt: (FeedItem) -> Void = { _ in }
    /// "Show the French" on a Say-it card.
    var revealSayIt: (FeedItem) -> Void = { _ in }
    /// Wave 5 (source pages): the creator, channel or outlet name on a card was tapped. The
    /// source-pages package routes it; while nil, the name opens the details sheet as before.
    var onOpenSource: ((SourceRef) -> Void)? = nil
    var openTalk: (FeedItem) -> Void = { _ in }
    var advanceAfterPractice: (FeedItem) -> Void = { _ in }
}

/// Room the chrome takes on every page, so card content never sits under it.
struct FeedChromeInsets {
    /// From the top of the page to below the top bar.
    let top: CGFloat
    /// From the bottom of the page to above the source pill row.
    let bottom: CGFloat
    /// The safe-area bottom alone (the tab bar), for the chrome itself.
    let safeBottom: CGFloat
}

private enum Layout {
    static let railButton: CGFloat = 48
    static let railSpacing: CGFloat = 14
    /// Trailing room text keeps clear of the rail.
    static let railClearance: CGFloat = 76
    static let chromeSpacing: CGFloat = 14
    static let subtitleSize: CGFloat = 21
    static let subtitleWordSpacing: CGFloat = 5
    static let subtitleLineSpacing: CGFloat = 4
    static let subtitleDim: Double = 0.65
    static let heartSize: CGFloat = 112
    static let burstMilliseconds: Int = 650
    static let pausedGlyph: CGFloat = 76
    static let embedRadius: CGFloat = 22
    static let backdropBlur: CGFloat = 36
    static let backdropDim: Double = 0.55
    static let progressHeight: CGFloat = 3
    static let micSize: CGFloat = 84
    static let optionHeight: CGFloat = 56
    static let scrimHeight: CGFloat = 180
    /// Wave 5: a clip's title above its player.
    static let clipTitleSize: CGFloat = 24
}

// MARK: - Page

/// One page of the feed: the card, its scrims, the heart burst, the paused
/// glyph and the chrome.
struct FeedCardPage: View {
    let item: FeedItem
    let model: FeedModel
    let controller: YouTubePlayerController?
    let shouldPlay: Bool
    let isUserPaused: Bool
    let savedKeys: Set<String>
    let insets: FeedChromeInsets
    let actions: FeedCardActions
    var canProgress = false

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var burstCount = 0
    @State private var burstVisible = false

    var body: some View {
        if presentation.layout == .unobstructed {   // FE-19 store mode: nothing in front of YouTube's player
            StoreModeVideoPage(item: item, model: model, controller: controller, shouldPlay: shouldPlay,
                               savedKeys: savedKeys, insets: insets, actions: actions, presentation: presentation)
        } else {
        ZStack {
            card
                .videoSpeedScrub(item.kind.isVideo ? controller : nil)   // wave 4: scrub sideways for speed
            scrims
            heartBurst
            if isUserPaused { pausedGlyph }
            chrome
        }
        .clipped()
        // Wave 5: every feed card is dark in both appearances (pass 3, light mode).
        .environment(\.colorScheme, .dark)
        .task(id: burstCount) { await runBurst() }
        }
    }

    /// FE-19: how this card's video is presented (store mode, the captions-overlay and speech switches).
    private var presentation: VideoPresentation {
        var config = RemoteConfigStore.shared.current
        if !config.storeMode, controller?.vars.controls == true {
            config.storeMode = true
            return VideoPresentation.make(rights: .thirdPartyYouTube, config: config)
        }
        return VideoPresentation.of(item, config: config)
    }

    /// What the cards read from the learner (headline stage, language names).
    private var context: FeedCardContext { model.cardContext }

    // MARK: Card

    @ViewBuilder
    private var card: some View {
        switch item.kind {
        case .short:
            FeedShortCard(item: item, controller: controller, shouldPlay: shouldPlay,
                          preparation: model.preparationState(for: item),
                          onSingleTap: actions.togglePause, onDoubleTap: doubleTap,
                          onPlaybackChange: actions.playbackChanged, onTimeSample: timeSample)
        case .clip:
            FeedClipCard(item: item, controller: controller, shouldPlay: shouldPlay,
                         preparation: model.preparationState(for: item), insets: insets,
                         onSingleTap: actions.togglePause, onDoubleTap: doubleTap,
                         onOpenFull: { actions.openFullVideo(item) },
                         onPlaybackChange: actions.playbackChanged, onTimeSample: timeSample)
        case .news:
            FeedNewsCard(item: item, context: context, insets: insets, onDoubleTap: doubleTap,
                         onRead: { actions.readArticle(item) }, onCreator: openCreator)
        case .quickCheck:
            if let prompt = item.quickCheck?.recall {
                FeedRecallCheckCard(item: item, prompt: prompt, answer: model.recallCheckAnswer(for: item),
                                    insets: insets, onDoubleTap: doubleTap,
                                    onSubmit: { actions.answerTyped(item, nil, $0) })
            } else {
                FeedQuickCheckCard(item: item, chosen: model.quickCheckChoice(for: item), insets: insets,
                                   onDoubleTap: doubleTap, onAnswer: { actions.answer(item, $0) })
            }
        case .speakPrompt:
            if let sayIt = item.sayIt {
                FeedSayItCard(item: item, sayIt: sayIt, result: model.sayItResult(for: item),
                              isRevealed: model.isSayItRevealed(item),
                              insets: insets, onDoubleTap: doubleTap,
                              onReveal: { actions.revealSayIt(item) }, onSay: { actions.sayIt(item) })
            } else {
                FeedSpeakPromptCard(item: item, targetName: context.targetName, insets: insets, onDoubleTap: doubleTap,
                                    onSpeak: { actions.speak(item) })
            }
        case .microLesson:
            FeedMicroLessonCard(item: item, model: model, insets: insets, onDoubleTap: doubleTap,
                                onAnswer: { itemIndex, option in actions.answerMicro(item, itemIndex, option) },
                                onAnswerTyped: { itemIndex, text in actions.answerTyped(item, itemIndex, text) },
                                canProgress: canProgress, advanceFeed: { actions.advanceAfterPractice(item) })
        case .progress:
            if let ask = model.profilingAsk(for: item) {   // FE-23: a phased ask is its own card
                FeedProfilingAskCard(item: item, ask: ask, model: model, insets: insets)
            } else {
                FeedProgressCard(item: item, insets: insets, onDoubleTap: doubleTap, onOpenPath: actions.openLearn)
            }
        case .talkScene, .textScene:
            if let scene = item.scene, scene.mode == .talk {
                FeedTalkSceneCard(item: item, scene: scene, insets: insets, onDoubleTap: doubleTap,
                                  onPickUp: { actions.openTalk(item) })
            } else if let scene = item.scene {
                FeedTextSceneCard(item: item, scene: scene, scenes: model.scenes, language: model.language, insets: insets,
                                  onDoubleTap: doubleTap, canInteract: canProgress)
            } else {
                AuraBackground()
            }
        case .today:
            // The feed screen draws the Today card itself (`TodayCardPage`); this
            // page is never asked for it.
            AuraBackground()
        }
    }

    /// Soft dark gradients so the top bar and the chrome read over any frame.
    private var scrims: some View {
        VStack(spacing: 0) {
            LinearGradient(colors: [Color.black.opacity(0.55), .clear], startPoint: .top, endPoint: .bottom)
                .frame(height: Layout.scrimHeight)
            Spacer(minLength: 0)
            LinearGradient(colors: [.clear, Color.black.opacity(0.6)], startPoint: .top, endPoint: .bottom)
                .frame(height: Layout.scrimHeight + insets.safeBottom)
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    private var heartBurst: some View {
        Image(systemName: "heart.fill")
            .font(.system(size: Layout.heartSize, weight: .bold))
            .foregroundStyle(Theme.primary)
            .shadow(color: Theme.primary.opacity(0.6), radius: 24)
            .scaleEffect(burstVisible ? 1 : 0.4)
            .opacity(burstVisible ? 1 : 0)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }

    private var pausedGlyph: some View {
        Image(systemName: "play.fill")
            .font(.system(size: Layout.pausedGlyph * 0.4, weight: .bold))
            .foregroundStyle(.white)
            .frame(width: Layout.pausedGlyph, height: Layout.pausedGlyph)
            .glassSurface(in: Circle())
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }

    // MARK: Chrome

    private var chrome: some View {
        VStack(spacing: Layout.chromeSpacing) {
            Spacer(minLength: 0)
            HStack {
                Spacer(minLength: 0)
                FeedActionRail(
                    isLiked: model.isLiked(item),
                    isSaved: model.isSaved(item),
                    allowsSave: FeedChromeRules.allowsSave(item.kind) && model.canSaveCurrentMaterial(item),
                    onLike: { actions.toggleLike(item) },
                    onSave: { actions.toggleSave(item) },
                    onMore: { actions.showDetails(item) }
                )
            }
            if item.kind.isVideo, presentation.okiriSubtitles == .overlay, let controller {   // FE-19 kill switch
                FeedSubtitleView(item: item, model: model, controller: controller, savedKeys: savedKeys,
                                 onWord: { word, line in actions.lookUpWord(item, word, line) })
            }
            if let label = ReverseVideo.subtitlesLabel(for: item) {   // wave 5: reverse videos
                FeedAISubtitlesLabel(text: label)
            }
            HStack(spacing: Space.sm) {
                creatorSlot
                // FE-8 "Music", task #35 "By Okiri", wave 5 a reverse video's "EN → FR" (FeedCardChrome.badges).
                ForEach(FeedCardChrome.badges(for: item, nativeCode: context.nativeCode, targetCode: context.targetCode),
                        id: \.self) { badge in
                    FeedBadgeChip(badge: badge, context: context)
                }
                Spacer(minLength: 0)
                if item.kind.isVideo, presentation.sayIt, let controller {   // FE-19: speech switch
                    FeedSayItButton(item: item, model: model, controller: controller,
                                    onSay: { line in actions.sayLine(item, line) })
                }
            }
            if FeedCardChrome.showsTitleLine(for: item) {
                Text(item.title)
                    .scaledFont(15, weight: .semibold)
                    .foregroundStyle(.white.opacity(0.92))
                    .lineLimit(Tuning.feedCardShortTitleLines)
                    .shadow(color: .black.opacity(0.6), radius: 4, y: 1)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.trailing, Layout.railClearance)
                    .accessibilityLabel("Title: \(item.title)")
            }
        }
        .padding(.horizontal, Space.lg)
        .padding(.top, insets.top)
        .padding(.bottom, insets.safeBottom + Space.md)
    }

    /// The creator slot of the chrome row (`FeedCardChrome.creatorSlot`).
    @ViewBuilder
    private var creatorSlot: some View {
        switch FeedCardChrome.creatorSlot(for: item) {
        case .creatorRow:
            FeedCreatorRowView(line: FeedCreatorLine.of(item), family: FeedCardFamily.of(item), onTap: openCreator)
        case .detailsPill:
            FeedSourcePill(source: item.source, onTap: { actions.showDetails(item) })
        case .hidden:
            EmptyView()
        }
    }

    // MARK: Events

    /// The creator's name: its source page when the card has one and the page is routed,
    /// else the details sheet (wave 5, source pages).
    private func openCreator() {
        if let source = SourceRef.of(item), let open = actions.onOpenSource {
            Haptics.tap()
            open(source)
        } else {
            actions.showDetails(item)
        }
    }

    private func doubleTap() {
        actions.doubleTapLike(item)
        burstCount += 1
    }

    private func timeSample(_ time: Double, _ playing: Bool) {
        actions.timeSample(item.id, time, playing)
    }

    private func runBurst() async {
        guard burstCount > 0 else { return }
        withAnimation(Theme.motion(.spring(duration: 0.3, bounce: 0.5), reduceMotion: reduceMotion)) { burstVisible = true }
        try? await Task.sleep(for: .milliseconds(Layout.burstMilliseconds))
        withAnimation(Theme.motion(.easeOut(duration: 0.25), reduceMotion: reduceMotion)) { burstVisible = false }
    }
}

// MARK: - Taps

/// Double tap likes; a single tap (video cards) pauses or resumes.
private struct FeedTapTargets: ViewModifier {
    let onDoubleTap: () -> Void
    var onSingleTap: (() -> Void)? = nil

    func body(content: Content) -> some View {
        content
            .contentShape(Rectangle())
            .onTapGesture(count: 2, perform: onDoubleTap)
            .onTapGesture { onSingleTap?() }
    }
}

// MARK: - Player driver

/// Connects a card's player to the feed: plays only while the card should,
/// keeps playback inside the card's window (clip loop, Short loop), keeps a
/// preloaded player quiet, and reports playback and time samples.
struct FeedPlayerDriver: ViewModifier {   // FE-19: shared with StoreModeVideoPage
    let controller: YouTubePlayerController
    let window: ClipWindow?
    let shouldPlay: Bool
    let onPlaybackChange: (Bool) -> Void
    let onTimeSample: (Double, Bool) -> Void

    func body(content: Content) -> some View {
        content
            .onAppear(perform: sync)
            .onChange(of: shouldPlay) { _, _ in sync() }
            .onChange(of: controller.isReady) { _, _ in sync() }
            .onChange(of: controller.isPlaying) { _, playing in playingChanged(playing) }
            .onChange(of: controller.currentTime) { _, time in timeChanged(time) }
    }

    private func sync() {
        guard controller.isReady else { return }
        if shouldPlay {
            if let window { controller.hold(within: window) }
            controller.play()
        } else {
            controller.pause()
        }
    }

    private func playingChanged(_ playing: Bool) {
        if shouldPlay {
            onPlaybackChange(playing)
        } else if playing {
            controller.pause()
        }
    }

    private func timeChanged(_ time: Double) {
        if shouldPlay, controller.isPlaying, let window { controller.hold(within: window) }
        onTimeSample(time, controller.isPlaying)
    }
}

// MARK: - Poster fade

/// The instant poster (docs/unavailable-videos.md): a card's web view stays invisible
/// over its thumbnail until the video's first real frame, then cross-fades in; a video
/// the player refused never shows (YouTube's error page is never on screen).
struct FeedPosterFade: ViewModifier {   // FE-19: shared with StoreModeVideoPage
    let controller: YouTubePlayerController

    private var visible: Bool {
        FeedPlayerPolicy.showsVideo(hasFrame: controller.hasFrame, failed: controller.failure != nil)
    }

    func body(content: Content) -> some View {
        content
            .opacity(visible ? 1 : 0)
            .animation(.easeOut(duration: Tuning.feedPosterFadeSeconds), value: visible)
    }
}

// MARK: - Remote image

/// A remote image filling its frame, with a gradient while it loads or when
/// there is none.
struct FeedRemoteImage: View {
    let urlString: String?
    var tint: Color = Theme.primary

    var body: some View {
        if let url = urlString.flatMap({ URL(string: $0) }) {
            AsyncImage(url: url) { image in
                image.resizable().aspectRatio(contentMode: .fill)
            } placeholder: {
                gradient
            }
        } else {
            gradient
        }
    }

    private var gradient: some View {
        LinearGradient(colors: [tint.opacity(0.85), Theme.background], startPoint: .topLeading, endPoint: .bottomTrailing)
    }
}

/// A remote image filling the page, blurred and dimmed (a clip's backdrop).
private struct FeedBackdrop: View {
    let urlString: String?
    var blur: CGFloat = Layout.backdropBlur
    var dim: Double = Layout.backdropDim

    var body: some View {
        Color.black
            .overlay(FeedRemoteImage(urlString: urlString).blur(radius: blur))
            .overlay(Color.black.opacity(dim))
            .clipped()
            .accessibilityHidden(true)
    }
}

// MARK: - Short

/// A vertical YouTube Short, full-bleed, looping.
struct FeedShortCard: View {
    let item: FeedItem
    let controller: YouTubePlayerController?
    let shouldPlay: Bool
    let preparation: FeedPreparation?
    let onSingleTap: () -> Void
    let onDoubleTap: () -> Void
    let onPlaybackChange: (Bool) -> Void
    let onTimeSample: (Double, Bool) -> Void

    var body: some View {
        ZStack {
            FeedBackdrop(urlString: item.video?.thumbnailUrl, blur: 0, dim: 0.35)
            if let controller {
                YouTubeEmbedView(controller: controller)
                    .allowsHitTesting(false)
                    .modifier(FeedPosterFade(controller: controller))
                    .modifier(FeedPlayerDriver(controller: controller, window: item.playWindow, shouldPlay: shouldPlay,
                                               onPlaybackChange: onPlaybackChange, onTimeSample: onTimeSample))
                    .accessibilityElement()
                    .accessibilityLabel("Video: \(item.title)")
            }
            if preparation == .unavailable {
                FeedUnavailableNotice()
            } else if spinner {
                ProgressView().tint(.white).controlSize(.large)
            }
        }
        .modifier(FeedTapTargets(onDoubleTap: onDoubleTap, onSingleTap: onSingleTap))
        .accessibilityAction(named: Text("Pause or play"), onSingleTap)
    }

    private var spinner: Bool {
        FeedPlayerPolicy.showsSpinner(shouldPlay: shouldPlay, hasFrame: controller?.hasFrame ?? false,
                                      failed: controller?.failure != nil)
    }
}

// MARK: - Clip

/// A window of a long video: 16:9 over its blurred thumbnail, playing only the
/// chosen window, with "Full episode · N min".
struct FeedClipCard: View {
    let item: FeedItem
    let controller: YouTubePlayerController?
    let shouldPlay: Bool
    let preparation: FeedPreparation?
    let insets: FeedChromeInsets
    let onSingleTap: () -> Void
    let onDoubleTap: () -> Void
    let onOpenFull: () -> Void
    let onPlaybackChange: (Bool) -> Void
    let onTimeSample: (Double, Bool) -> Void

    var body: some View {
        ZStack {
            FeedBackdrop(urlString: item.video?.thumbnailUrl)
                .modifier(FeedTapTargets(onDoubleTap: onDoubleTap, onSingleTap: onSingleTap))
            VStack(alignment: .leading, spacing: Space.lg) {
                Text(item.title)
                    .scaledFont(Layout.clipTitleSize, weight: .semibold)
                    .tracking(-0.3)
                    .foregroundStyle(.white)
                    .lineLimit(3)
                    .minimumScaleFactor(0.85)
                    .fixedSize(horizontal: false, vertical: true)
                    .shadow(color: .black.opacity(0.5), radius: 6, y: 2)
                    .accessibilityAddTraits(.isHeader)
                player
                    .overlay {
                        RoundedRectangle(cornerRadius: Layout.embedRadius, style: .continuous)
                            .strokeBorder(.white.opacity(0.16), lineWidth: 1).allowsHitTesting(false)
                    }
                    .shadow(color: .black.opacity(0.24), radius: 12, y: 5)
                fullEpisodeButton
            }
            .padding(.horizontal, Space.lg)
            .padding(.top, insets.top)
            .padding(.bottom, insets.bottom)
        }
    }

    private var player: some View {
        ZStack {
            Color.black.overlay(FeedRemoteImage(urlString: item.video?.thumbnailUrl)).clipped()
            if let controller, let window = item.playWindow {
                YouTubeEmbedView(controller: controller)
                    .allowsHitTesting(false)
                    .modifier(FeedPosterFade(controller: controller))
                    .modifier(FeedPlayerDriver(controller: controller, window: window, shouldPlay: shouldPlay,
                                               onPlaybackChange: onPlaybackChange, onTimeSample: onTimeSample))
                    .accessibilityElement()
                    .accessibilityLabel("Video clip: \(item.title)")
            }
            if preparation == .unavailable {
                FeedUnavailableNotice()
            } else if spinner {
                ProgressView().tint(.white).controlSize(.large)
            }
        }
        .aspectRatio(16.0 / 9.0, contentMode: .fit)
        .frame(maxWidth: .infinity)
        .overlay(alignment: .bottom) {
            if let controller, let window = item.playWindow {
                FeedClipProgress(controller: controller, window: window)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: Layout.embedRadius, style: .continuous))
        .modifier(FeedTapTargets(onDoubleTap: onDoubleTap, onSingleTap: onSingleTap))
        .accessibilityAction(named: Text("Pause or play"), onSingleTap)
    }

    private var spinner: Bool {
        FeedPlayerPolicy.showsSpinner(shouldPlay: shouldPlay, hasFrame: controller?.hasFrame ?? false,
                                      failed: controller?.failure != nil)
    }

    @ViewBuilder
    private var fullEpisodeButton: some View {
        if let video = item.video {
            Button(action: onOpenFull) {
                Label("Full episode · \(video.fullMinutes) min", systemImage: "play.rectangle.fill")
            }
            .buttonStyle(.okiriGlass)
            .accessibilityHint("Opens the whole video where this clip ends")
        }
    }
}

/// The thin line under a clip showing how far through its window it is.
private struct FeedClipProgress: View {
    let controller: YouTubePlayerController
    let window: ClipWindow

    var body: some View {
        GeometryReader { geo in
            Capsule()
                .fill(Color.white)
                .frame(width: geo.size.width * CGFloat(FeedPlayerPolicy.progress(in: window, time: controller.currentTime)))
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(height: Layout.progressHeight)
        .background(Color.white.opacity(0.25))
        .accessibilityHidden(true)
    }
}

/// A video that turned out to have no subtitles in the feed language.
private struct FeedUnavailableNotice: View {
    var body: some View {
        VStack(spacing: Space.sm) {
            Image(systemName: "captions.bubble")
                .font(.system(size: 26, weight: .semibold))
            Text("No French subtitles for this one")
                .scaledFont(15, weight: .bold)
            Text("Swipe up for the next card.")
                .scaledFont(13)
                .foregroundStyle(.white.opacity(0.75))
        }
        .foregroundStyle(.white)
        .multilineTextAlignment(.center)
        .padding(Space.lg)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.embedRadius, style: .continuous))
        .accessibilityElement(children: .combine)
    }
}

// MARK: - News

/// A news, story or discover card (wave 5 overhaul): image-led, full-bleed. The story's
/// photo (or the designed typographic cover when it has none), the kicker with the level,
/// the headline sandwich (native headline, short target line, "Read it in <language>",
/// flipping with the learner's level), the opening line once past the beginner stage, and
/// the creator row, whose name opens the outlet's (or Okiri's) page.
struct FeedNewsCard: View {
    let item: FeedItem
    let context: FeedCardContext
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    let onRead: () -> Void
    /// The creator row's name (the source page, else the details sheet).
    let onCreator: () -> Void

    @State private var displayedPhotoURL: String?
    private var article: NewsArticle? { item.article }
    private var family: FeedCardFamily { FeedCardFamily.of(item) }
    private var cover: FeedCardCover { FeedCardCover.of(item) }
    private var sandwich: HeadlineSandwich {
        HeadlineSandwich.make(for: item, stage: context.stage, languageName: context.targetName)
    }

    var body: some View {
        if let article, family == .story || family == .discover {
            feature(article)
        } else {
            photoLed
        }
    }

    private var photoLed: some View {
        ZStack(alignment: .bottomLeading) {
            Color.black
                .overlay(FeedArticleCover(cover: cover, displayedPhotoURL: $displayedPhotoURL))
                .overlay(
                    LinearGradient(stops: [.init(color: .clear, location: 0.2),
                                           .init(color: Color.black.opacity(0.7), location: 0.55),
                                           .init(color: Color.black.opacity(0.94), location: 1)],
                                   startPoint: .top, endPoint: .bottom)
                )
                .clipped()
                .accessibilityHidden(true)
                .modifier(FeedTapTargets(onDoubleTap: onDoubleTap))
            content
                .padding(.leading, Space.lg)
                .padding(.trailing, Layout.railClearance)
                .padding(.bottom, insets.bottom)
        }
        .overlay(alignment: .topLeading) {
            FeedKickerChip(item: item, trailing: levelLabel)
                .padding(.top, insets.top)
                .padding(.leading, Space.lg)
        }
        .overlay(alignment: .topTrailing) {
            // FE-8: the lead image's credit ("Image: <outlet>"), under the top bar.
            if let credit = imageCredit {
                Text(credit)
                    .scaledFont(11, weight: .semibold)
                    .foregroundStyle(.white.opacity(0.85))
                    .lineLimit(1)
                    .padding(.horizontal, Space.sm)
                    .padding(.vertical, Space.xs)
                    .glassSurface(in: Capsule())
                    .padding(.top, insets.top)
                    .padding(.trailing, Space.lg)
            }
        }
    }

    private func feature(_ article: NewsArticle) -> some View {
        ZStack {
            Theme.feedForest
                .modifier(FeedTapTargets(onDoubleTap: onDoubleTap))
                .accessibilityHidden(true)
            ViewThatFits(in: .vertical) {
                featureContent(article)
                    .frame(maxHeight: .infinity, alignment: .center)
                ScrollView { featureContent(article) }
                    .scrollIndicators(.hidden)
            }
            .padding(.leading, Space.lg)
            .padding(.trailing, Layout.railClearance)
            .padding(.top, insets.top)
            .padding(.bottom, insets.bottom)
        }
    }

    private func featureContent(_ article: NewsArticle) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            FeedKickerChip(item: item, trailing: levelLabel)
            FeedEditorialImages(article: article, cover: cover)
                .frame(height: 152)
                .clipShape(RoundedRectangle(cornerRadius: 20))
            FeedPaperPanel {
                VStack(alignment: .leading, spacing: Space.sm) {
                    FeedHeadlineSandwichView(sandwich: sandwich, context: context, onRead: onRead,
                                              paper: true, readLabel: family == .story ? "Read the story" : "Explore the story")
                    if sandwich.showsSummary, let summary = article.contextSummary, !summary.isEmpty {
                        Text(summary)
                            .scaledFont(15)
                            .foregroundStyle(Theme.feedInk.opacity(0.85))
                            .lineLimit(2)
                    }
                }
            }
            FeedCreatorRowView(line: FeedCreatorLine.of(item), family: family, onTap: onCreator)
        }
    }

    /// "A2", or "≈ A2" for an estimate; nil when the card has no level.
    private var levelLabel: String? {
        guard let level = item.level else { return nil }
        return item.levelIsEstimate ? "≈ \(level.rawValue)" : level.rawValue
    }

    /// The image credit, only while a photo is the cover: a summary's ("Image: <outlet>"),
    /// else the article's own.
    private var imageCredit: String? {
        guard case .image(let url) = cover, displayedPhotoURL == url else { return nil }
        return item.newsCredit?.imageCreditLine ?? article?.imageCredit
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            if article != nil {
                FeedHeadlineSandwichView(sandwich: sandwich, context: context, onRead: onRead)
            } else {
                Text(item.title)
                    .scaledFont(CGFloat(FeedCardHeadline.size(for: item.title)), weight: .heavy)
                    .foregroundStyle(.white)
                    .lineLimit(Tuning.feedCardHeadlineMaxLines)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityAddTraits(.isHeader)
            }
            if sandwich.showsSummary, let summary = article?.summary, !summary.isEmpty, summary != item.title {
                Text(summary)
                    .scaledFont(15)
                    .foregroundStyle(.white.opacity(0.82))
                    .lineLimit(2)
            }
            // FE-8: "Okiri summary · <outlet> · <date>" is read out with the row; the outlet's
            // name opens its page (wave 5, source pages).
            FeedCreatorRowView(line: FeedCreatorLine.of(item), family: family, onTap: onCreator)
        }
    }
}

/// Uses the article's credited images, including a swipeable spread where available.
private struct FeedEditorialImages: View {
    let article: NewsArticle
    let cover: FeedCardCover
    @State private var displayedPhotoURL: String?

    private var photos: [ArticleImage] {
        var seen = Set<String>()
        return article.allImages.filter { $0.isLoadable && seen.insert($0.url).inserted }.prefix(5).map { $0 }
    }

    var body: some View {
        if photos.count > 1 {
            TabView {
                ForEach(photos) { photo in
                    image(photo)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .automatic))
            .accessibilityLabel("Article photos")
        } else if let photo = photos.first {
            image(photo)
        } else {
            Color.clear
                .overlay { FeedArticleCover(cover: cover, displayedPhotoURL: $displayedPhotoURL) }
                .overlay(alignment: .topLeading) {
                    if case .image(let originalURL) = cover, displayedPhotoURL == originalURL,
                       let credit = article.imageCredit {
                        creditLabel(credit)
                    }
                }
                .clipped()
        }
    }

    private func image(_ photo: ArticleImage) -> some View {
        FeedEditorialPhoto(photo: photo)
    }

    private func creditLabel(_ credit: String) -> some View {
        Text(credit)
            .scaledFont(11, weight: .semibold)
            .foregroundStyle(.white)
            .padding(Space.sm)
            .background(.black.opacity(0.66), in: Capsule())
            .padding(Space.sm)
    }
}

private struct FeedEditorialPhoto: View {
    let photo: ArticleImage
    @State private var displayed = false

    var body: some View {
        Color.clear.overlay {
            ArticlePhoto(image: photo, onDisplay: { displayed = $0 != nil })
                .accessibilityLabel(photo.alt ?? "Article photo")
        }
        .clipped()
        .overlay(alignment: .topLeading) {
            if displayed && !photo.credit.isEmpty {
                Text(photo.credit)
                    .scaledFont(11, weight: .semibold)
                    .foregroundStyle(.white)
                    .padding(Space.sm)
                    .background(.black.opacity(0.66), in: Capsule())
                    .padding(Space.sm)
            }
        }
    }
}

// MARK: - Quick check

/// A word the learner saved or met, with three meanings to choose from.
struct FeedQuickCheckCard: View {
    let item: FeedItem
    let chosen: Int?
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    let onAnswer: (Int) -> Void

    var body: some View {
        ZStack {
            FeedCardGround(family: FeedCardFamily.of(item), variant: FeedCardCover.variant(for: item.id))
                .modifier(FeedTapTargets(onDoubleTap: onDoubleTap))
                .accessibilityHidden(true)
            if let check = item.quickCheck {
                content(check)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                    .padding(.leading, Space.lg)
                    .padding(.trailing, Layout.railClearance)
                    .padding(.top, insets.top)
                    .padding(.bottom, insets.bottom)
            }
        }
    }

    private func content(_ check: FeedQuickCheck) -> some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            FeedKickerChip(item: item)
            Spacer(minLength: Space.md)
            VStack(alignment: .leading, spacing: Space.sm) {
                Text("What does this mean?")
                    .scaledFont(17, weight: .semibold)
                    .foregroundStyle(.white.opacity(0.75))
                Text(check.french)
                    .scaledFont(44, weight: .heavy)
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .minimumScaleFactor(0.6)
                if let why = item.why {
                    Text(why)
                        .scaledFont(14)
                        .foregroundStyle(.white.opacity(0.6))
                }
            }
            Spacer(minLength: Space.md)
            VStack(spacing: Space.md) {
                ForEach(Array(check.options.enumerated()), id: \.offset) { index, option in
                    optionButton(option, index: index, check: check)
                }
            }
            result(check)
        }
    }

    private func optionButton(_ option: String, index: Int, check: FeedQuickCheck) -> some View {
        let state = FeedQuickCheckOptionState.state(option: index, chosen: chosen, correctIndex: check.correctIndex)
        return Button { onAnswer(index) } label: {
            HStack(spacing: Space.md) {
                Text(option)
                    .scaledFont(17, weight: .semibold)
                    .multilineTextAlignment(.leading)
                Spacer(minLength: 0)
                if let symbol = symbol(for: state) {
                    Image(systemName: symbol).font(.system(size: 20, weight: .bold))
                }
            }
            .foregroundStyle(.white)
            .padding(.horizontal, Space.xl)
            .frame(minHeight: Layout.optionHeight)
            .glassSurface(in: Capsule(), tint: tint(for: state), interactive: chosen == nil)
            .contentShape(Capsule())
            .opacity(state == .faded ? 0.5 : 1)
        }
        .buttonStyle(.plain)
        .disabled(chosen != nil)
        .accessibilityLabel(option)
        .accessibilityValue(accessibilityValue(for: state))
    }

    @ViewBuilder
    private func result(_ check: FeedQuickCheck) -> some View {
        if let chosen, check.options.indices.contains(check.correctIndex) {
            if check.isCorrect(chosen) {
                Label("That's it. Nicely remembered.", systemImage: "sparkles")
                    .scaledFont(15, weight: .bold)
                    .foregroundStyle(Theme.successText)
            } else {
                Label("It means “\(check.options[check.correctIndex])”.", systemImage: "arrow.uturn.backward")
                    .scaledFont(15, weight: .bold)
                    .foregroundStyle(Theme.errorText)
            }
        }
    }

    private func tint(for state: FeedQuickCheckOptionState) -> Color? {
        switch state {
        case .correct: return Theme.success
        case .wrong: return Theme.error
        case .open, .faded: return nil
        }
    }

    private func symbol(for state: FeedQuickCheckOptionState) -> String? {
        switch state {
        case .correct: return "checkmark.circle.fill"
        case .wrong: return "xmark.circle.fill"
        case .open, .faded: return nil
        }
    }

    private func accessibilityValue(for state: FeedQuickCheckOptionState) -> String {
        switch state {
        case .correct: return "Correct answer"
        case .wrong: return "Your answer, not right"
        case .open, .faded: return ""
        }
    }
}

// MARK: - Speak prompt

/// A bundled speaking prompt: the French large, the challenge in English, the
/// words to use, and a mic that opens Speak with it.
struct FeedSpeakPromptCard: View {
    let item: FeedItem
    let targetName: String
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    let onSpeak: () -> Void

    var body: some View {
        ZStack {
            LinearGradient(colors: [Theme.feedForest, Theme.feedInk], startPoint: .top, endPoint: .bottom)
                .modifier(FeedTapTargets(onDoubleTap: onDoubleTap))
                .accessibilityHidden(true)
            if let prompt = item.speakPrompt {
                ViewThatFits(in: .vertical) {
                    content(prompt)
                        .frame(maxHeight: .infinity, alignment: .center)
                    ScrollView { content(prompt) }
                        .scrollIndicators(.hidden)
                }
                .padding(.leading, Space.lg)
                .padding(.trailing, Layout.railClearance)
                .padding(.top, insets.top)
                .padding(.bottom, insets.bottom)
            }
        }
    }

    private func content(_ prompt: SpeakingPrompt) -> some View {
        FeedPaperPanel {
            VStack(alignment: .leading, spacing: Space.lg) {
                Label("Private Speak", systemImage: "waveform")
                    .scaledFont(13, weight: .semibold)
                    .foregroundStyle(Theme.feedForest)
                Text(prompt.text)
                    .scaledSerifDisplay(32, weight: .semibold)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityAddTraits(.isHeader)
                if !prompt.challenge.isEmpty {
                    Text(prompt.challenge)
                        .scaledFont(16)
                        .foregroundStyle(Theme.feedInk.opacity(0.8))
                }
                if !prompt.vocabularyFocus.isEmpty {
                    Text(prompt.vocabularyFocus.joined(separator: " · "))
                        .scaledFont(15, weight: .medium)
                        .accessibilityLabel("Suggested words: \(prompt.vocabularyFocus.joined(separator: ", "))")
                }
                Button(action: onSpeak) {
                    Label("Open Speak", systemImage: "mic")
                        .padding(.horizontal, Space.lg)
                        .minimumHitTarget()
                        .foregroundStyle(Theme.feedPaper)
                        .background(Theme.feedForest, in: Capsule())
                }
                .buttonStyle(.plain)
                .accessibilityHint("Opens this \(targetName) prompt in your private journal")
                .accessibilityIdentifier("feed-open-speak")
            }
        }
    }
}

// MARK: - Rail

/// Like, save and more — private signals, never a count.
struct FeedActionRail: View {
    let isLiked: Bool
    let isSaved: Bool
    let allowsSave: Bool
    let onLike: () -> Void
    let onSave: () -> Void
    let onMore: () -> Void

    var body: some View {
        VStack(spacing: Layout.railSpacing) {
            GlassCircleButton(systemImage: isLiked ? "heart.fill" : "heart",
                              accessibilityLabel: isLiked ? "Unlike" : "Like",
                              size: Layout.railButton,
                              foreground: isLiked ? Theme.primary : .white,
                              action: onLike)
                .accessibilityAddTraits(isLiked ? .isSelected : [])
            if allowsSave {
                GlassCircleButton(systemImage: isSaved ? "bookmark.fill" : "bookmark",
                                  accessibilityLabel: isSaved ? "Remove from saved" : "Save",
                                  size: Layout.railButton,
                                  foreground: isSaved ? Theme.accent : .white,
                                  action: onSave)
                    .accessibilityAddTraits(isSaved ? .isSelected : [])
            }
            GlassCircleButton(systemImage: "ellipsis", accessibilityLabel: "More about this card",
                              size: Layout.railButton, action: onMore)
        }
    }
}

// MARK: - Source pill

/// "creator · platform ⌃": opens the details sheet.
struct FeedSourcePill: View {
    let source: FeedSource
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            GlassPill {
                Text(FeedChromeRules.sourceLine(source))
                    .lineLimit(1)
                Image(systemName: "chevron.up")
                    .imageScale(.small)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(FeedChromeRules.sourceLine(source))
        .accessibilityHint("Shows details about this card")
    }
}

// MARK: - Content type label

/// FE-8: a small label for a card's content type ("Music").
struct FeedContentTypeLabel: View {
    let label: String
    let systemImage: String

    var body: some View {
        GlassPill {
            Image(systemName: systemImage)
                .imageScale(.small)
            Text(label)
                .lineLimit(1)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel(label)
    }
}

// MARK: - Say it

/// "Say it": shown while a subtitle line that can be said is on screen; it
/// hands that line to the feed screen, which pauses the video and opens the
/// recording sheet.
private struct FeedSayItButton: View {
    let item: FeedItem
    let model: FeedModel
    let controller: YouTubePlayerController
    let onSay: (TranscriptSegment) -> Void

    var body: some View {
        if let line = model.subtitle(for: item, at: controller.currentTime), FeedShadowing.canSay(line) {
            Button { onSay(line) } label: {
                GlassPill(tint: Theme.primary.opacity(0.6)) {
                    Image(systemName: "mic.fill")
                    Text("Say it")
                }
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Say it")
            .accessibilityHint("Record yourself saying the subtitle line on screen")
        }
    }
}

// MARK: - Subtitles

/// The subtitle line on screen at the player's time, centred, with the words
/// already spoken white and the rest dimmer. French words open the word sheet.
struct FeedSubtitleView: View {
    let item: FeedItem
    let model: FeedModel
    let controller: YouTubePlayerController
    let savedKeys: Set<String>
    let onWord: (String, String) -> Void

    var body: some View {
        let time = controller.currentTime
        if let line = model.subtitle(for: item, at: time) {
            FeedSubtitleLine(line: line, time: time, savedKeys: savedKeys, onWord: onWord, onReplay: replay)
                .id(line.id)
                .reducedMotionTransition(.opacity)
        }
    }

    /// Wave 4: tapping a caption word or line goes back to that line, on every video.
    private func replay(_ line: TranscriptSegment) {
        Haptics.tap()
        controller.seek(to: VideoCaptionReplay.seekTarget(lineStart: line.start, window: item.playWindow))
    }
}

private struct FeedSubtitleLine: View {
    let line: TranscriptSegment
    let time: Double
    let savedKeys: Set<String>
    let onWord: (String, String) -> Void
    var onReplay: (TranscriptSegment) -> Void = { _ in }

    private var tokens: [String] { TranscriptCapture.tokens(of: line.text) }

    var body: some View {
        let words = tokens
        let spoken = FeedSubtitleProgress.spokenWordCount(wordCount: words.count, segment: line, at: time)
        FeedCenteredFlow(spacing: Layout.subtitleWordSpacing, lineSpacing: Layout.subtitleLineSpacing) {
            ForEach(Array(words.enumerated()), id: \.offset) { index, token in
                word(token, index: index, spoken: index < spoken)
            }
        }
        .frame(maxWidth: .infinity)
        .contentShape(Rectangle())
        .onTapGesture { onReplay(line) }
        .accessibilityAction(named: Text("Replay this line")) { onReplay(line) }
    }

    private func word(_ token: String, index: Int, spoken: Bool) -> some View {
        let headword = TranscriptCapture.headword(tokenAt: index, in: line.text)
        let lookupable = line.allowsWordLookup && TranscriptCapture.isLookupable(headword)
        let saved = lookupable && TranscriptCapture.isHighlighted(headword, savedKeys: savedKeys)
        return Text(token)
            .scaledFont(Layout.subtitleSize, weight: .bold)
            .foregroundStyle(saved ? Theme.primaryText : (spoken ? Color.white : Color.white.opacity(Layout.subtitleDim)))
            .shadow(color: .black.opacity(0.85), radius: 6, y: 1)
            .contentShape(Rectangle())
            .onTapGesture {
                onReplay(line)
                if lookupable { onWord(headword, line.text) }
            }
            .accessibilityAddTraits(lookupable ? .isButton : [])
            .accessibilityHint(lookupable ? (saved ? HomeCopy.savedToMyWords : "Look up this word") : "")
    }
}

/// A wrapping layout whose rows are centred (subtitles).
private struct FeedCenteredFlow: SwiftUI.Layout {
    var spacing: CGFloat
    var lineSpacing: CGFloat

    private struct Row {
        var indices: [Int] = []
        var width: CGFloat = 0
        var height: CGFloat = 0
    }

    private func rows(maxWidth: CGFloat, subviews: Subviews) -> [Row] {
        var rows: [Row] = []
        var current = Row()
        for index in subviews.indices {
            let size = subviews[index].sizeThatFits(.unspecified)
            let added = current.indices.isEmpty ? size.width : current.width + spacing + size.width
            if !current.indices.isEmpty && added > maxWidth {
                rows.append(current)
                current = Row()
                current.width = size.width
            } else {
                current.width = added
            }
            current.indices.append(index)
            current.height = max(current.height, size.height)
        }
        if !current.indices.isEmpty { rows.append(current) }
        return rows
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        let laid = rows(maxWidth: maxWidth, subviews: subviews)
        let height = laid.reduce(0) { $0 + $1.height } + lineSpacing * CGFloat(max(0, laid.count - 1))
        let widest = laid.map { $0.width }.max() ?? 0
        return CGSize(width: proposal.width ?? widest, height: height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var y = bounds.minY
        for row in rows(maxWidth: bounds.width, subviews: subviews) {
            var x = bounds.minX + max(0, (bounds.width - row.width) / 2)
            for index in row.indices {
                let size = subviews[index].sizeThatFits(.unspecified)
                subviews[index].place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
                x += size.width + spacing
            }
            y += row.height + lineSpacing
        }
    }
}
