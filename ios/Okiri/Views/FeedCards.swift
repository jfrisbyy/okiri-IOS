//
//  FeedCards.swift
//  Okiri
//
//  The For You feed's pages (docs/redesign-spec.md, "For you"): one full-bleed
//  card per page — a vertical Short, a clip from a long video over its blurred
//  thumbnail, a news snap, a quick check and a speaking prompt, plus the
//  pass-2 micro lesson and progress cards (`FeedPracticeCards.swift`) — with
//  the calm chrome on top: captions timed to the player in the post's own look
//  (`FeedCaptionViews.swift`, chosen by `FeedLooks`), the post's deck (caption,
//  byline with Follow, bookmark and more — never a count), and on video cards
//  "Say it" for the line on screen ("Copy the subtitle", recorded in the sheet
//  `FeedShadowingSheet`). A Talk call and a Speak prompt run inside their page.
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
    /// Native kit: "Transcript" on a video post.
    var showTranscript: (FeedItem) -> Void = { _ in }
    var advanceAfterPractice: (FeedItem) -> Void = { _ in }
    /// Native kit: "Show again later" on a post (the request toggles).
    var showAgain: (FeedItem) -> Void = { _ in }
    /// Whether the post is asked for again; nil where it cannot be asked for (no personal scope).
    var showAgainState: (FeedItem) -> Bool? = { _ in nil }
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
    /// Trailing room a card's own text keeps clear of the post's actions.
    static let railClearance: CGFloat = 52
    static let chromeSpacing: CGFloat = 10
    static let subtitleSize: CGFloat = 21
    static let subtitleWordSpacing: CGFloat = 5
    static let subtitleLineSpacing: CGFloat = 4
    static let subtitleDim: Double = 0.65
    static let heartSize: CGFloat = 112
    static let burstMilliseconds: Int = 650
    static let pausedGlyph: CGFloat = 76
    static let embedRadius: CGFloat = 22
    static let backdropBlur: CGFloat = KitMetrics.wideBlur
    static let backdropDim: Double = 0.55
    /// A wide post: its band under the frame and the expand glyph on the frame.
    static let wideBandTop: CGFloat = 14
    static let wideLinkSize: CGFloat = 13
    static let wideTitleSize: CGFloat = 13
    static let wideExpandGlyph: CGFloat = 19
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
    /// This post is the feed's settled page and the feed is in front, a drag in progress included: what
    /// a call or a recording running inside the post lives by (`canProgress` drops as a drag starts).
    var staysLive = false

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var burstCount = 0
    @State private var burstVisible = false

    var body: some View {
        if presentation.layout == .unobstructed {   // FE-19 store mode: nothing in front of YouTube's player
            StoreModeVideoPage(item: item, model: model, controller: controller, shouldPlay: shouldPlay,
                               savedKeys: savedKeys, insets: insets, actions: actions, presentation: presentation)
        } else {
        ZStack {
            scrubbableCard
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

    /// The card, with the sideways speed scrub on a video (wave 4). The choice is by the post's kind, which never
    /// changes, and not by whether it has its player yet: the card must not be rebuilt when the feed settles on it.
    @ViewBuilder
    private var scrubbableCard: some View {
        if item.kind.isVideo {
            card.videoSpeedScrub(controller)
        } else {
            card
        }
    }

    /// FE-19: how this card's video is presented (store mode, the captions-overlay and speech switches; HQ v1.1 with
    /// their rollouts for the feed's language). The resolved store mode alone picks the layout: a post whose
    /// captions are missing or slow keeps Okiri's player (`captionState`), and no player's own state changes it.
    private var presentation: VideoPresentation {
        VideoPresentation.of(item, config: RemoteConfigStore.shared.resolved(language: model.language.code))
    }

    /// Where this video's timed captions stand (loading, in hand, or none).
    private var captionState: FeedCaptionState { model.captionState(for: item) }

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
            FeedClipCard(item: item, model: model, controller: controller, shouldPlay: shouldPlay,
                         preparation: model.preparationState(for: item), insets: insets,
                         look: look, showsCaptions: showsCaptions, savedKeys: savedKeys,
                         onSingleTap: actions.togglePause, onDoubleTap: doubleTap,
                         onOpenFull: { actions.openFullVideo(item) },
                         onDetails: { actions.showDetails(item) },
                         onWord: lookUpWord, onSay: sayAction, onTranscript: showTranscript,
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
                                    isActive: staysLive)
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
                                  isActive: staysLive)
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

    /// The kit's caption scrim, only where a picture fills the page under the caption (a Short). A wide
    /// post, an article and a practice card bring their own ground; the toolbar draws its own scrim.
    @ViewBuilder
    private var scrims: some View {
        if item.kind == .short {
            Theme.kitCaptionScrim
                .allowsHitTesting(false)
                .accessibilityHidden(true)
        }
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
            // Shorts use the full page. Wide clips draw the line inside their 16:9 frame (`FeedClipCard`).
            if item.kind == .short, showsCaptions, let controller {
                FeedCaptionOverlay(item: item, model: model, controller: controller, look: look, savedKeys: savedKeys,
                                   onWord: lookUpWord, onSay: sayAction, onTranscript: showTranscript)
                    .padding(.leading, KitMetrics.deckLeading)
                    .padding(.trailing, KitMetrics.deckTrailing)
            }
            if item.kind == .short, showsCaptions, captionState != .ready {
                // No timed captions (yet): Okiri's player plays on with no overlay, and the post says why.
                FeedCaptionsNote(state: captionState)
                    .padding(.leading, KitMetrics.deckLeading)
                    .padding(.trailing, KitMetrics.deckTrailing)
            }
            if let label = ReverseVideo.subtitlesLabel(for: item) {   // wave 5: reverse videos
                FeedAISubtitlesLabel(text: label)
                    .padding(.horizontal, Space.lg)
            }
            // "Say it" rides with the captions; it keeps its own row only where the captions are switched off.
            if item.kind.isVideo, presentation.sayIt, !showsCaptions, let controller {   // FE-19: speech switch
                HStack {
                    Spacer(minLength: 0)
                    FeedSayItButton(item: item, model: model, controller: controller,
                                    onSay: { line in actions.sayLine(item, line) })
                }
                .padding(.horizontal, Space.lg)
            }
            if !badgeLabels.isEmpty {
                // FE-8 "Music", task #35 "By Okiri", wave 5 a reverse video's "EN → FR" (FeedCardChrome.badges).
                FeedPostKicker(parts: badgeLabels)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, KitMetrics.deckLeading)
            }
            // The kit's deck: the caption, the creator's byline with Follow, bookmark and Show again.
            FeedPostDeck(item: item, model: model, actions: actions, title: deckTitle)
        }
        .padding(.top, insets.top)
        .padding(.bottom, insets.safeBottom + KitMetrics.deckBottom)
    }

    /// A Short carries its title in the deck until its captions take that place (the cover look prints
    /// the title itself); every other post prints its own headline.
    private var deckTitle: String? {
        guard FeedCardChrome.showsTitleLine(for: item) else { return nil }
        if showsCaptions, look == .cover || hasCaptionLines { return nil }
        return item.title
    }

    /// The look this video post wears (`FeedLooks`): stable for the post, presentation only.
    private var look: FeedVideoLook { FeedLooks.videoLook(for: item) }

    /// Okiri's captions are drawn for this video (FE-19: the captions switch can turn them off).
    private var showsCaptions: Bool {
        item.kind.isVideo && presentation.okiriSubtitles == .overlay
    }

    private var hasCaptionLines: Bool {
        captionState == .ready
    }

    /// "Say it" for the line on screen; nil where speech is switched off (FE-19).
    private var sayAction: ((TranscriptSegment) -> Void)? {
        guard presentation.sayIt else { return nil }
        return { line in actions.sayLine(item, line) }
    }

    private func lookUpWord(_ word: String, _ line: String) {
        actions.lookUpWord(item, word, line)
    }

    private func showTranscript() {
        actions.showTranscript(item)
    }

    private var badgeLabels: [String] {
        FeedCardChrome.badges(for: item, nativeCode: context.nativeCode, targetCode: context.targetCode)
            .map { $0.label }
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

/// Double tap likes; a single tap (video cards) pauses or resumes. Shared by every card file.
struct FeedTapTargets: ViewModifier {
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
            .animation(controller.isPrimed ? nil : .easeOut(duration: Tuning.feedPosterFadeSeconds), value: visible)
    }
}

// MARK: - Remote image

/// A remote image filling its frame, with a gradient while it loads or when
/// there is none.
struct FeedRemoteImage: View {
    let urlString: String?
    var tint: Color = Theme.kitMoss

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
        LinearGradient(colors: [tint.opacity(0.85), Theme.kitFeedGround], startPoint: .topLeading, endPoint: .bottomTrailing)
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
                    .accessibilityIdentifier(FeedPlayerPolicy.playerIdentifier(isShown: controller.isShown))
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

/// A window of a long video, as the kit's wide post: the whole 16:9 frame edge to edge over a soft
/// extension of its own artwork, the title and "Full episode" in a band under it, playing only the
/// chosen window. The spoken line sits directly over the picture.
struct FeedClipCard: View {
    let item: FeedItem
    let model: FeedModel
    let controller: YouTubePlayerController?
    let shouldPlay: Bool
    let preparation: FeedPreparation?
    let insets: FeedChromeInsets
    /// The caption look, and whether Okiri's captions are drawn at all (FE-19).
    let look: FeedVideoLook
    let showsCaptions: Bool
    let savedKeys: Set<String>
    let onSingleTap: () -> Void
    let onDoubleTap: () -> Void
    let onOpenFull: () -> Void
    var onDetails: () -> Void = {}
    /// (headword, the line it was tapped in)
    let onWord: (String, String) -> Void
    var onSay: ((TranscriptSegment) -> Void)? = nil
    var onTranscript: (() -> Void)? = nil
    let onPlaybackChange: (Bool) -> Void
    let onTimeSample: (Double, Bool) -> Void

    /// A phone on its side: the frame takes the page and the captions sit on the picture.
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    /// Where this clip's timed captions stand (loading, in hand, or none).
    private var captionState: FeedCaptionState { model.captionState(for: item) }

    var body: some View {
        if verticalSizeClass == .compact {
            sideways
        } else {
            upright
        }
    }

    private var upright: some View {
        ZStack {
            FeedBackdrop(urlString: item.video?.thumbnailUrl, dim: 0)
                .overlay(Theme.kitWideWash)
                .modifier(FeedTapTargets(onDoubleTap: onDoubleTap, onSingleTap: onSingleTap))
            GeometryReader { geometry in
                // Keep the frame still as translations, lyrics and actions change height below it.
                let spare = max(0, geometry.size.height - insets.top - insets.bottom - geometry.size.width * 9 / 16)
                VStack(alignment: .leading, spacing: 0) {
                    player
                        .overlay(alignment: .bottom) {
                            if showsCaptions, captionState == .ready, let controller {
                                FeedCaptionBand(item: item, model: model, controller: controller, look: look,
                                                savedKeys: savedKeys, onWord: onWord, onPicture: true)
                                    .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
                            }
                        }
                    band
                }
                .padding(.top, insets.top + spare * 0.25)
                .padding(.bottom, insets.bottom)
            }
        }
    }

    /// Landscape: the whole frame on black, the caption over its lower part, above the byline.
    private var sideways: some View {
        ZStack {
            Color.black
                .modifier(FeedTapTargets(onDoubleTap: onDoubleTap, onSingleTap: onSingleTap))
            player
            Theme.kitCaptionScrim
                .allowsHitTesting(false)
                .accessibilityHidden(true)
            if showsCaptions, let controller {
                VStack(spacing: 0) {
                    Spacer(minLength: insets.top)
                    FeedCaptionOverlay(item: item, model: model, controller: controller, look: .caption,
                                       savedKeys: savedKeys, onWord: onWord, onSay: onSay, onTranscript: onTranscript)
                        .padding(.leading, KitMetrics.deckLeading)
                        .padding(.trailing, KitMetrics.deckTrailing)
                        .padding(.bottom, insets.bottom)
                }
            }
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
                    .accessibilityIdentifier(FeedPlayerPolicy.playerIdentifier(isShown: controller.isShown))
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
        .clipped()
        .modifier(FeedTapTargets(onDoubleTap: onDoubleTap, onSingleTap: onSingleTap))
        .accessibilityAction(named: Text("Pause or play"), onSingleTap)
    }

    private var spinner: Bool {
        FeedPlayerPolicy.showsSpinner(shouldPlay: shouldPlay, hasFrame: controller?.hasFrame ?? false,
                                      failed: controller?.failure != nil)
    }

    /// Keep translation, learning controls and the link to the whole episode under the picture.
    private var band: some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            if showsCaptions, captionState == .ready, let controller {
                bandTitle
                FeedCaptionBand(item: item, model: model, controller: controller, look: look, savedKeys: savedKeys,
                                onWord: onWord, onSay: onSay, onTranscript: onTranscript)
            } else {
                FeedPostCaption(title: item.title, onTap: onDetails)
                if showsCaptions {
                    // No timed captions (yet): the title keeps the caption's place and the post says why.
                    FeedCaptionsNote(state: captionState)
                }
            }
            fullEpisodeLink
        }
        .padding(.leading, KitMetrics.deckLeading)
        .padding(.trailing, KitMetrics.deckTrailing)
        .padding(.top, Layout.wideBandTop)
    }

    /// The clip's own title, small above its captions; it opens the details like the caption did.
    private var bandTitle: some View {
        Button(action: onDetails) {
            Text(item.title)
                .kitSans(Layout.wideTitleSize, weight: .semibold)
                .foregroundStyle(.white.opacity(0.85))
                .lineLimit(1)
                .shadow(color: FeedPostTone.picture.shadow, radius: 4, y: 1)
                .frame(maxWidth: .infinity, alignment: .leading)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(.isHeader)
        .accessibilityHint("Shows details about this post")
    }

    @ViewBuilder
    private var fullEpisodeLink: some View {
        if let video = item.video {
            Button(action: onOpenFull) {
                HStack(spacing: 5) {
                    Text("Full episode · \(video.fullMinutes) min")
                        .kitSans(Layout.wideLinkSize, weight: .semibold)
                    Image(systemName: "arrow.up.left.and.arrow.down.right")
                        .font(.system(size: 11, weight: .semibold))
                        .accessibilityHidden(true)
                }
                .foregroundStyle(.white)
                .shadow(color: FeedPostTone.picture.shadow, radius: 4, y: 1)
                .frame(minHeight: Theme.minimumHitTarget)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Full episode, \(video.fullMinutes) minutes")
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
        model.replayedLine(on: item)   // engine v3: a line the learner went back to is a signal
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
