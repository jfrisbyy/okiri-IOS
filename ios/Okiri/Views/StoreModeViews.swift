//
//  StoreModeViews.swift
//  Okiri
//
//  FE-19 (wave 5; owner, 8 December 2026: "YouTube compliance stance"; docs/youtube-quota-application.md §6.2):
//  what store mode draws. Thin views over `VideoPresentation`, `StoreModeLayout` and `WatchOnYouTube`
//  (Services/StoreMode.swift):
//   • `StoreModeVideoPage`: a feed page for a YouTube video. The player is a plain rectangle (no rounded clip, no
//     scrim, rail, subtitle, heart or pause glyph over it), at least 200 pt on each side, and touches reach YouTube's
//     own controls, logo and links. Below it: the creator row, the title, Okiri's tappable subtitles for Okiri's own
//     videos only (labelled "Okiri subtitles") or the note that captions are YouTube's, like / save / more, "Full
//     episode" on a clip and "Watch on YouTube".
//   • `StoreModeWatchView`: the full Watch player in store mode: YouTube's controls and captions, nothing over the
//     video, "Watch on YouTube", no Okiri transcript (no Supadata or stored captions for YouTube videos).
//   • `RemoteFeatureOffView`: a screen whose kill switch is off.
//

import Foundation
import SwiftUI

private enum StoreLayout {
    static let titleSize: CGFloat = 17
    static let noteSize: CGFloat = 13
    static let panelSpacing: CGFloat = 10
    /// The kit's band under the player: its top margin, its spacing and its text links.
    static let bandTop: CGFloat = 14
    static let bandSpacing: CGFloat = 6
    static let linkSize: CGFloat = 13
}

// MARK: - Watch on YouTube

/// "Watch on YouTube": opens the video on YouTube (the app when installed), at the Branding Guidelines' text form.
struct WatchOnYouTubeButton: View {
    let videoId: String
    let isShort: Bool
    /// The kit's quiet text link under a feed post's player, instead of the glass button.
    var asLink = false

    @Environment(\.openURL) private var openURL

    var body: some View {
        if let url = WatchOnYouTube.url(videoId: videoId, isShort: isShort) {
            if asLink {
                Button {
                    Haptics.tap()
                    openURL(url)
                } label: {
                    StoreModeLinkLabel(text: Tuning.storeModeWatchOnYouTubeLabel, systemImage: "play.rectangle.fill")
                }
                .buttonStyle(.plain)
                .accessibilityHint("Opens this video on YouTube")
            } else {
                Button {
                    Haptics.tap()
                    openURL(url)
                } label: {
                    Label(Tuning.storeModeWatchOnYouTubeLabel, systemImage: "play.rectangle.fill")
                }
                .buttonStyle(.okiriGlass)
                .accessibilityHint("Opens this video on YouTube")
            }
        }
    }
}

/// A text link in the band under a store-mode player: a small glyph and a label, 44 pt tall.
private struct StoreModeLinkLabel: View {
    let text: String
    let systemImage: String

    var body: some View {
        HStack(spacing: 5) {
            Image(systemName: systemImage)
                .font(.system(size: 12, weight: .semibold))
                .accessibilityHidden(true)
            Text(text)
                .kitSans(StoreLayout.linkSize, weight: .semibold)
                .lineLimit(1)
        }
        .foregroundStyle(.white)
        .shadow(color: FeedPostTone.picture.shadow, radius: 4, y: 1)
        .frame(minHeight: Theme.minimumHitTarget)
        .contentShape(Rectangle())
    }
}

// MARK: - Feed page

/// One feed page for a YouTube video in store mode: the unobstructed player, then Okiri's panel below it.
struct StoreModeVideoPage: View {
    let item: FeedItem
    let model: FeedModel
    let controller: YouTubePlayerController?
    let shouldPlay: Bool
    let savedKeys: Set<String>
    let insets: FeedChromeInsets
    let actions: FeedCardActions
    let presentation: VideoPresentation

    var body: some View {
        GeometryReader { geo in
            content(in: geo.size)
        }
        .background { backdrop }
        .clipped()
        .environment(\.colorScheme, .dark)
    }

    /// The kit's wide-post ground: a soft extension of the video's own thumbnail, behind the page.
    /// Nothing here is in front of YouTube's player.
    private var backdrop: some View {
        Color.black
            .overlay(FeedRemoteImage(urlString: item.video?.thumbnailUrl).blur(radius: KitMetrics.wideBlur))
            .overlay(Theme.kitWideWash)
            .overlay(Color.black.opacity(0.2))
            .clipped()
            .accessibilityHidden(true)
    }

    private func content(in size: CGSize) -> some View {
        let isShort = item.video?.isShort ?? (item.kind == .short)
        let maxHeight = isShort
            ? StoreModeLayout.shortMaxHeight(pageHeight: Double(size.height), topInset: Double(insets.top),
                                             bottomInset: Double(insets.safeBottom))
            : Double(size.height) * 0.5
        let player = StoreModeLayout.playerSize(isShort: isShort, width: Double(size.width), maxHeight: maxHeight)
        return VStack(alignment: .leading, spacing: 0) {
            Color.clear.frame(height: insets.top)
                .accessibilityHidden(true)
            playerRect
                .frame(width: CGFloat(player.width), height: CGFloat(player.height))
                .frame(maxWidth: .infinity)
            band
            Spacer(minLength: 0)
            // The kit's deck under the player: the creator's byline with Follow, bookmark and Show again.
            FeedPostDeck(item: item, model: model, actions: actions)
                .padding(.bottom, insets.safeBottom + KitMetrics.deckBottom)
        }
        .frame(width: size.width, height: size.height, alignment: .top)
    }

    // MARK: Player

    /// The player's rectangle: the poster beneath, YouTube's player on top, nothing in front of it.
    private var playerRect: some View {
        ZStack {
            Color.black.overlay(FeedRemoteImage(urlString: item.video?.thumbnailUrl)).clipped()
                .accessibilityHidden(true)
            if let controller {
                YouTubeEmbedView(controller: controller)
                    .modifier(FeedPosterFade(controller: controller))
                    .modifier(FeedPlayerDriver(controller: controller, window: item.playWindow, shouldPlay: shouldPlay,
                                               onPlaybackChange: actions.playbackChanged,
                                               onTimeSample: { time, playing in actions.timeSample(item.id, time, playing) }))
                    .accessibilityLabel("Video: \(item.title)")
                if !controller.hasFrame && controller.failure == nil && shouldPlay {
                    // Only while the player is still invisible (before its first frame): never over the video.
                    ProgressView().tint(.white).controlSize(.large).allowsHitTesting(false)
                }
            }
        }
    }

    // MARK: Band

    /// Under the player: what the post is, its title, the caption note or Okiri's own subtitles, and the links.
    private var band: some View {
        VStack(alignment: .leading, spacing: StoreLayout.bandSpacing) {
            FeedPostKicker(parts: badgeLabels)
            FeedPostCaption(title: item.title, onTap: { actions.showDetails(item) })
            captions
            links
        }
        .padding(.leading, KitMetrics.deckLeading)
        .padding(.trailing, KitMetrics.deckTrailing)
        .padding(.top, StoreLayout.bandTop)
    }

    private var badgeLabels: [String] {
        FeedCardChrome.badges(for: item, nativeCode: model.cardContext.nativeCode,
                              targetCode: model.cardContext.targetCode).map { $0.label }
    }

    @ViewBuilder
    private var captions: some View {
        if presentation.okiriSubtitles == .belowPlayer, let controller {
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(Tuning.storeModeOkiriSubtitlesLabel)
                    .scaledFont(StoreLayout.noteSize, weight: .semibold)
                    .foregroundStyle(.white.opacity(0.7))
                FeedSubtitleView(item: item, model: model, controller: controller, savedKeys: savedKeys,
                                 onWord: { word, line in actions.lookUpWord(item, word, line) })
                if presentation.sayIt {
                    StoreModeSayItButton(item: item, model: model, controller: controller,
                                         onSay: { line in actions.sayLine(item, line) })
                }
            }
        } else if presentation.showsYouTubeCaptionsNote {
            Label(Tuning.storeModeYouTubeCaptionsNote, systemImage: "captions.bubble")
                .scaledFont(StoreLayout.noteSize, weight: .medium)
                .foregroundStyle(.white.opacity(0.75))
        }
    }

    private var links: some View {
        HStack(spacing: Space.lg) {
            if item.kind == .clip, let video = item.video {
                Button { actions.openFullVideo(item) } label: {
                    StoreModeLinkLabel(text: "Full episode · \(video.fullMinutes) min",
                                       systemImage: "arrow.up.left.and.arrow.down.right")
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Full episode, \(video.fullMinutes) minutes")
            }
            if presentation.showsWatchOnYouTube, let video = item.video {
                WatchOnYouTubeButton(videoId: video.videoId, isShort: video.isShort, asLink: true)
            }
            Spacer(minLength: 0)
        }
    }
}

/// "Say it" under Okiri's own subtitle line (store mode, Okiri's own videos).
private struct StoreModeSayItButton: View {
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
            .accessibilityHint("Record yourself saying the subtitle line")
        }
    }
}

// MARK: - Watch

/// The Watch player in store mode: YouTube's own controls and captions, nothing over the video.
struct StoreModeWatchView: View {
    let video: YTVideo
    let controller: YouTubePlayerController
    var onNextVideo: (() -> Void)? = nil

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        GeometryReader { geo in
            VStack(alignment: .leading, spacing: 0) {
                topBar
                player(width: Double(geo.size.width), height: Double(geo.size.height))
                    .frame(maxWidth: .infinity)
                panel
                Spacer(minLength: 0)
            }
        }
        .background {
            LinearGradient(colors: [Theme.kitForest, Theme.kitPine], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
        }
        .environment(\.colorScheme, .dark)
    }

    /// The kit's player header: back, the source's mark and name, the title. Nothing here is over the video.
    private var topBar: some View {
        HStack(spacing: Space.sm) {
            Button {
                Haptics.tap(); dismiss()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Back")
            FeedCreatorMark(monogram: String(video.channel.prefix(1)), size: 34)
            VStack(alignment: .leading, spacing: 1) {
                Text(video.channel)
                    .kitSans(11, weight: .medium)
                    .foregroundStyle(Color.white.opacity(0.82))
                    .lineLimit(1)
                Text(video.title)
                    .kitSans(17, weight: .medium, tight: true)
                    .foregroundStyle(.white)
                    .lineLimit(2)
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, Space.sm)
        .padding(.vertical, Space.sm)
    }

    private func player(width: Double, height: Double) -> some View {
        let size = StoreModeLayout.playerSize(isShort: false, width: width, maxHeight: height * 0.6)
        return ZStack {
            Color.black
            if let failure = controller.failure {
                unavailable(failure)
            } else {
                YouTubeEmbedView(controller: controller)
                    .accessibilityLabel("Video: \(video.title)")
            }
        }
        .frame(width: CGFloat(size.width), height: CGFloat(size.height))
    }

    private func unavailable(_: PlaybackFailure) -> some View {
        VStack(spacing: 10) {
            Image(systemName: "play.slash.fill")
                .font(.system(size: 28, weight: .semibold))
                .foregroundStyle(.white.opacity(0.85))
                .accessibilityHidden(true)
            Text("This video can't play here")
                .scaledFont(16, weight: .bold)
                .foregroundStyle(.white)
            Button(action: next) {
                Label(onNextVideo != nil ? "Next video" : "Choose another video", systemImage: "forward.fill")
            }
            .buttonStyle(.okiriGlass)
        }
        .padding(16)
        .accessibilityElement(children: .contain)
    }

    /// Under the player: the note that captions are YouTube's, and the way out to YouTube.
    private var panel: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Label(Tuning.storeModeYouTubeCaptionsNote, systemImage: "captions.bubble")
                .scaledFont(StoreLayout.noteSize, weight: .medium)
                .foregroundStyle(.white.opacity(0.78))
            WatchOnYouTubeButton(videoId: video.videoId, isShort: false, asLink: true)
            KitRule(color: Color.white.opacity(0.18))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 22)
        .padding(.top, Space.xl)
    }

    private func next() {
        Haptics.tap()
        if let onNextVideo { onNextVideo() } else { dismiss() }
    }
}

// MARK: - A switched-off feature

/// Shown in place of a screen whose kill switch is off (FE-19): calm, with a way back.
struct RemoteFeatureOffView: View {
    let title: String
    let onClose: () -> Void

    var body: some View {
        VStack(spacing: Space.lg) {
            Spacer()
            Image(systemName: "pause.circle")
                .font(.system(size: 44, weight: .semibold))
                .foregroundStyle(Theme.textSecondary)
                .accessibilityHidden(true)
            Text("\(title) is resting for now")
                .scaledFont(20, weight: .bold)
                .foregroundStyle(Theme.text)
                .multilineTextAlignment(.center)
            Text("We switched it off for a moment while we fix something. Everything else works as usual.")
                .scaledFont(15)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
            Button(action: onClose) { Text("Back") }
                .buttonStyle(.okiriGlass)
            Spacer()
        }
        .padding(Space.xl)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background { Theme.background.ignoresSafeArea() }
    }
}
