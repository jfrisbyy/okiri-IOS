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

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var burstCount = 0
    @State private var burstVisible = false

    var body: some View {
        ZStack {
            card
                .videoSpeedScrub(item.kind.isVideo ? controller : nil)   // wave 4: scrub sideways for speed
            scrims
            heartBurst
            if isUserPaused { pausedGlyph }
            chrome
        }
        .clipped()
        .task(id: burstCount) { await runBurst() }
    }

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
            FeedNewsCard(item: item, insets: insets, onDoubleTap: doubleTap,
                         onRead: { actions.readArticle(item) })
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
                FeedSpeakPromptCard(item: item, insets: insets, onDoubleTap: doubleTap,
                                    onSpeak: { actions.speak(item) })
            }
        case .microLesson:
            FeedMicroLessonCard(item: item, model: model, insets: insets, onDoubleTap: doubleTap,
                                onAnswer: { itemIndex, option in actions.answerMicro(item, itemIndex, option) },
                                onAnswerTyped: { itemIndex, text in actions.answerTyped(item, itemIndex, text) })
        case .progress:
            if let ask = model.profilingAsk(for: item) {   // FE-23: a phased ask is its own card
                FeedProfilingAskCard(item: item, ask: ask, model: model, insets: insets)
            } else {
                FeedProgressCard(item: item, insets: insets, onDoubleTap: doubleTap, onOpenPath: actions.openLearn)
            }
        case .talkScene, .textScene:
            if let scene = item.scene, scene.mode == .talk {
                FeedTalkSceneCard(item: item, scene: scene, scenes: model.scenes, insets: insets, onDoubleTap: doubleTap)
            } else if let scene = item.scene {
                FeedTextSceneCard(item: item, scene: scene, scenes: model.scenes, language: model.language, insets: insets,
                                  onDoubleTap: doubleTap)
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
                    allowsSave: FeedChromeRules.allowsSave(item.kind),
                    onLike: { actions.toggleLike(item) },
                    onSave: { actions.toggleSave(item) },
                    onMore: { actions.showDetails(item) }
                )
            }
            if item.kind.isVideo, let controller {
                FeedSubtitleView(item: item, model: model, controller: controller, savedKeys: savedKeys,
                                 onWord: { word, line in actions.lookUpWord(item, word, line) })
            }
            HStack(spacing: Space.md) {
                FeedSourcePill(source: item.source, onTap: { actions.showDetails(item) })
                // FE-8: music videos carry a small "Music" label (owner, 8 December 2026).
                if let type = item.contentType, let label = type.label {
                    FeedContentTypeLabel(label: label, systemImage: type.systemImage)
                }
                // Task #35: an official Okiri account's card is labelled as Okiri's own.
                if let official = item.official {
                    FeedContentTypeLabel(label: FeedOfficialCredit.badge, systemImage: "checkmark.seal.fill")
                        .accessibilityLabel("\(FeedOfficialCredit.badge), \(official.name)")
                }
                Spacer(minLength: 0)
                if item.kind.isVideo, let controller {
                    FeedSayItButton(item: item, model: model, controller: controller,
                                    onSay: { line in actions.sayLine(item, line) })
                }
            }
        }
        .padding(.horizontal, Space.lg)
        .padding(.top, insets.top)
        .padding(.bottom, insets.safeBottom + Space.md)
    }

    // MARK: Events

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
private struct FeedPlayerDriver: ViewModifier {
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
        if let window { controller.hold(within: window) }
        if shouldPlay {
            controller.play()
        } else if controller.isPlaying {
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
        if let window { controller.hold(within: window) }
        onTimeSample(time, controller.isPlaying)
    }
}

// MARK: - Poster fade

/// The instant poster (docs/unavailable-videos.md): a card's web view stays invisible
/// over its thumbnail until the video's first real frame, then cross-fades in; a video
/// the player refused never shows (YouTube's error page is never on screen).
private struct FeedPosterFade: ViewModifier {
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
                    .scaledFont(19, weight: .bold)
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
                player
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

/// A news snap: the story's image, outlet, headline, a two-line summary and
/// "Read the article", which opens the app's reader.
struct FeedNewsCard: View {
    let item: FeedItem
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    let onRead: () -> Void

    private var article: NewsArticle? { item.article }

    private var tint: Color {
        article?.category.map { Color(hex: $0.hex) } ?? Theme.primary
    }

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Color.black
                .overlay(FeedRemoteImage(urlString: article?.imageUrl, tint: tint))
                .overlay(
                    LinearGradient(stops: [.init(color: .clear, location: 0.15),
                                           .init(color: Color.black.opacity(0.75), location: 0.55),
                                           .init(color: Color.black.opacity(0.95), location: 1)],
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

    /// The image credit: a summary's ("Image: <outlet>"), else the article's own.
    private var imageCredit: String? {
        guard article?.imageUrl != nil else { return nil }
        return item.newsCredit?.imageCreditLine ?? article?.imageCredit
    }

    /// "Okiri summary · <outlet> · <date>" for a summary; "<source> · <date>" otherwise.
    /// No date when the source gave none (wave 2).
    private var creditLine: String {
        if let line = item.newsCreditLine() { return line }
        if let article { return article.creditLine() }
        return PublishedDate.creditLine([item.source.creator, PublishedDate.label(item.publishedAt)])
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            HStack(spacing: Space.sm) {
                Image(systemName: "newspaper.fill")
                // FE-8: "Okiri summary · <outlet> · <date>" for a summary; the source and its
                // own publication date otherwise; no date when it has none (wave 2).
                Text(creditLine)
                if let level = item.level {
                    Text("·")
                    Text(item.levelIsEstimate ? "≈ \(level.rawValue)" : level.rawValue)
                }
            }
            .scaledFont(14, weight: .bold)
            .foregroundStyle(Theme.primaryText)
            .lineLimit(1)
            .accessibilityElement(children: .combine)
            Text(item.title)
                .scaledFont(26, weight: .heavy)
                .foregroundStyle(.white)
                .lineLimit(4)
                .fixedSize(horizontal: false, vertical: true)
            if let summary = article?.summary, !summary.isEmpty {
                Text(summary)
                    .scaledFont(15)
                    .foregroundStyle(.white.opacity(0.8))
                    .lineLimit(2)
            }
            if article != nil {
                Button(action: onRead) {
                    Label("Read the article", systemImage: "book.fill")
                }
                .buttonStyle(PrimaryCapsuleButtonStyle(fullWidth: false))
                .padding(.top, Space.xs)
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
            LinearGradient(colors: [Theme.secondary.opacity(0.55), Theme.background],
                           startPoint: .topLeading, endPoint: .bottom)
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
            GlassPill(tint: Theme.secondary) {
                Image(systemName: "checkmark.circle.fill")
                Text("Quick check")
            }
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
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    let onSpeak: () -> Void

    var body: some View {
        ZStack {
            LinearGradient(colors: [Theme.purple.opacity(0.6), Theme.indigo.opacity(0.35), Theme.background],
                           startPoint: .topTrailing, endPoint: .bottom)
                .modifier(FeedTapTargets(onDoubleTap: onDoubleTap))
                .accessibilityHidden(true)
            if let prompt = item.speakPrompt {
                content(prompt)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                    .padding(.leading, Space.lg)
                    .padding(.trailing, Layout.railClearance)
                    .padding(.top, insets.top)
                    .padding(.bottom, insets.bottom)
            }
        }
    }

    private func content(_ prompt: SpeakingPrompt) -> some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            GlassPill(tint: Theme.purple) {
                Image(systemName: "mic.fill")
                Text("Say it out loud")
            }
            Spacer(minLength: Space.md)
            Text(prompt.text)
                .scaledSerifDisplay(30, weight: .bold)
                .foregroundStyle(.white)
                .fixedSize(horizontal: false, vertical: true)
            Text(prompt.challenge)
                .scaledFont(17, weight: .medium)
                .foregroundStyle(.white.opacity(0.75))
            if !prompt.vocabularyFocus.isEmpty {
                FlowLayout(spacing: Space.sm, lineSpacing: Space.sm) {
                    ForEach(Array(prompt.vocabularyFocus.enumerated()), id: \.offset) { _, word in
                        GlassPill { Text(word) }
                    }
                }
                .accessibilityElement(children: .combine)
                .accessibilityLabel("Words to use: \(prompt.vocabularyFocus.joined(separator: ", "))")
            }
            Spacer(minLength: Space.md)
            HStack(spacing: Space.lg) {
                GlassCircleButton(systemImage: "mic.fill", accessibilityLabel: "Answer this prompt out loud",
                                  size: Layout.micSize, tint: Theme.primary, action: onSpeak)
                Text("Tap to answer in French")
                    .scaledFont(15, weight: .semibold)
                    .foregroundStyle(.white.opacity(0.8))
                    .accessibilityHidden(true)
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
