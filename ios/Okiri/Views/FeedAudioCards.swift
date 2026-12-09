//
//  FeedAudioCards.swift
//  Okiri
//
//  The feed's audio-only post (design mockups Music and Podcast): a song over its blurred
//  artwork with the square sleeve, the line being sung and its English; or a spoken episode
//  with its artwork full-bleed under a dark scrim, a round play control with a waveform and the
//  line being spoken. Both carry their own byline row (creator, Follow, a link, bookmark, more).
//
//  The page only draws and reports. It is driven by plain values (`FeedAudioPost`, the time and
//  whether the audio plays) and closures (`FeedAudioPostActions`), so whichever source owns the
//  audio decides what plays, where it seeks and what a tapped word opens. There is no audio-only
//  source yet (songs and podcasts arrive as YouTube videos, drawn elsewhere); nothing here holds
//  sample content outside the DEBUG previews.
//

import Foundation
import SwiftUI

// MARK: - Model

/// An audio-only post: a song or a spoken episode. Plain values, so any source can fill it.
nonisolated struct FeedAudioPost: Identifiable, Hashable, Sendable {
    nonisolated enum Kind: String, Hashable, Sendable { case song, podcast }
    let id: String
    let kind: Kind
    let title: String
    /// The artist or the show.
    let creator: String
    /// e.g. an episode label; shown in the kicker when present.
    var detail: String? = nil
    var level: CEFRLevel? = nil
    var artworkURL: String? = nil
    let durationSeconds: Double
    /// The lyrics or the transcript, timed.
    var lines: [TranscriptSegment] = []
}

/// What the page reports; the owner of the audio decides what happens.
struct FeedAudioPostActions {
    var togglePlay: () -> Void = {}
    var seek: (Double) -> Void = { _ in }
    /// (headword, the line it was tapped in)
    var lookUpWord: (String, String) -> Void = { _, _ in }
    /// "Lyrics" on a song; "N min episode" on a podcast.
    var openLyrics: () -> Void = {}
    var openCreator: () -> Void = {}
    var toggleFollow: () -> Void = {}
    var toggleSave: () -> Void = {}
    var showMore: () -> Void = {}
    var doubleTap: () -> Void = {}
}

// MARK: - Layout

private enum Layout {
    static let sideMargin: CGFloat = 24
    static let topGap: CGFloat = 12
    static let deckGap: CGFloat = 20
    /// The trailing actions stack overlaps by this much, as in the kit's post deck.
    static let actionOverlap: CGFloat = 11
    static let actionOffset: CGFloat = 11
    static let actionGlyph: CGFloat = 21
    static let bylineGap: CGFloat = 7
    static let bylineSize: CGFloat = 14
    static let followSize: CGFloat = 12
    static let followRadius: CGFloat = 8
    static let linkSize: CGFloat = 13

    // Song
    static let sleeveSide: CGFloat = 262
    static let sleeveShadow: CGFloat = 17
    static let sleeveShadowY: CGFloat = 16
    static let groundBlur: CGFloat = KitMetrics.wideBlur
    static let groundDim: Double = 0.55
    static let songKickerGap: CGFloat = 26
    static let songTitleSize: CGFloat = 40
    static let songArtistSize: CGFloat = 17
    static let songTimeSize: CGFloat = 13
    static let songLyricGap: CGFloat = 8
    static let lyricLarge: CGFloat = 27
    static let lyricSmall: CGFloat = 22
    static let lyricLargeMaxCharacters = 40
    static let nextLineSize: CGFloat = 19
    static let nextLineGap: CGFloat = 14
    static let progressHeight: CGFloat = 2

    // Podcast
    static let podcastArtShare: CGFloat = 0.557
    static let podcastTitleSize: CGFloat = 60
    static let podcastTitleGap: CGFloat = 8
    static let podcastBlockGap: CGFloat = 20
    static let podcastDeckGap: CGFloat = 36
    static let spokenLarge: CGFloat = 23
    static let spokenSmall: CGFloat = 19
    static let spokenLargeMaxCharacters = 60
    static let elapsedSize: CGFloat = 12

    // Shared
    static let translationSize: CGFloat = 15
    static let translationGap: CGFloat = 6
    static let ruleGap: CGFloat = 16
    static let wordSpacing: CGFloat = 5
    static let wordLineSpacing: CGFloat = 2
    static let outlinedButton: CGFloat = 34
    static let outlinedGlyph: CGFloat = 12
    static let filledButton: CGFloat = 46
    static let filledGlyph: CGFloat = 15
    /// VoiceOver's adjustable nudge on the progress line.
    static let seekStep: Double = 5

    // Waveform: the mockup's bar heights (a drawn shape, not data).
    static let waveBars: [CGFloat] = [8, 18, 12, 26, 14, 22, 10, 18, 28, 12, 20, 10, 16,
                                      24, 12, 18, 8, 22, 14, 10, 18, 12, 6, 14, 8, 4]
    static let waveHeight: CGFloat = 34
    static let waveBarWidth: CGFloat = 3
    static let waveSpacing: CGFloat = 5
    static let waveFrame: Double = 1.0 / 30.0
    static let waveSpeed: Double = 5
    static let wavePhase: Double = 0.6

    // Colours the mockups use that the theme does not have yet (candidates to promote).
    /// #cfcbe8: secondary text on the music card's night ground.
    static let nightSoft = Color(red: 0.812, green: 0.796, blue: 0.910)
    /// #fbf2df: the podcast title and play disc on espresso.
    static let espressoCream = Color(red: 0.984, green: 0.949, blue: 0.875)
    /// #e6dccb: secondary text on espresso.
    static let espressoSoft = Color(red: 0.902, green: 0.863, blue: 0.796)
}

// MARK: - Timeline

/// Pure helpers: which line is on screen, the line after it, and clock text.
private enum FeedAudioTimeline {
    /// The last line that has started by `time`, while it lasts.
    static func currentIndex(in lines: [TranscriptSegment], at time: Double) -> Int? {
        guard let index = lines.lastIndex(where: { $0.start <= time }) else { return nil }
        let line = lines[index]
        return time < line.start + line.duration ? index : nil
    }

    /// The first line still to start after `time`.
    static func nextLine(in lines: [TranscriptSegment], at time: Double) -> TranscriptSegment? {
        lines.first { $0.start > time }
    }

    static func progress(time: Double, duration: Double) -> Double {
        guard duration > 0 else { return 0 }
        return min(1, max(0, time / duration))
    }

    /// "1:04", or "1:02:09" past an hour.
    static func clock(_ seconds: Double) -> String {
        guard seconds.isFinite else { return "0:00" }
        let total = max(0, Int(seconds.rounded(.down)))
        let hours = total / 3600
        let minutes = (total % 3600) / 60
        let secs = total % 60
        if hours > 0 {
            return "\(hours):" + String(format: "%02d:%02d", minutes, secs)
        }
        return "\(minutes):" + String(format: "%02d", secs)
    }

    /// Whole minutes of an episode, at least one.
    static func minutes(_ seconds: Double) -> Int {
        guard seconds.isFinite else { return 1 }
        return max(1, Int((seconds / 60).rounded()))
    }
}

// MARK: - Page

/// One audio post, full page, on a dark picture ground.
struct FeedAudioPostCard: View {
    let post: FeedAudioPost
    /// Seconds into the audio, and whether it is playing (owned by the caller).
    let time: Double
    let isPlaying: Bool
    var isFollowing: Bool = false
    var isSaved: Bool = false
    /// English for a line id, when the caller has one.
    var translation: (String) -> String? = { _ in nil }
    let insets: FeedChromeInsets
    var actions = FeedAudioPostActions()

    var body: some View {
        layout
            .clipped()
            .environment(\.colorScheme, .dark)
    }

    @ViewBuilder
    private var layout: some View {
        switch post.kind {
        case .song:
            FeedAudioSongLayout(card: self)
        case .podcast:
            FeedAudioPodcastLayout(card: self)
        }
    }

    // What both layouts read.

    var progress: Double { FeedAudioTimeline.progress(time: time, duration: post.durationSeconds) }

    var currentLine: TranscriptSegment? {
        FeedAudioTimeline.currentIndex(in: post.lines, at: time).map { post.lines[$0] }
    }

    var nextLine: TranscriptSegment? { FeedAudioTimeline.nextLine(in: post.lines, at: time) }

    func english(for line: TranscriptSegment) -> String? {
        guard let text = translation(line.id)?.trimmingCharacters(in: .whitespacesAndNewlines),
              !text.isEmpty else { return nil }
        return text
    }

    func kickerParts(_ kind: String) -> [String] {
        [kind, post.detail, post.level?.rawValue].compactMap { $0 }
    }
}

// MARK: - Song

/// A song: blurred artwork ground, the square sleeve, the title and artist, a thin progress line,
/// the line being sung large in serif with its English, and the next line dim.
private struct FeedAudioSongLayout: View {
    let card: FeedAudioPostCard

    private var post: FeedAudioPost { card.post }

    var body: some View {
        ZStack {
            ground
            VStack(alignment: .leading, spacing: 0) {
                Spacer(minLength: card.insets.top + Layout.topGap)
                sleeve
                details
                    .padding(.top, Layout.songKickerGap)
                    .padding(.horizontal, Layout.sideMargin)
                    .layoutPriority(1)
                lyrics
                    .padding(.horizontal, Layout.sideMargin)
                    .layoutPriority(1)
                Spacer(minLength: Layout.deckGap)
                FeedAudioByline(card: card, link: lyricsLink)
            }
            .padding(.bottom, card.insets.safeBottom + KitMetrics.deckBottom)
        }
    }

    private var ground: some View {
        Theme.kitNight
            .overlay(FeedRemoteImage(urlString: post.artworkURL).blur(radius: Layout.groundBlur))
            .overlay(Theme.kitNight.opacity(Layout.groundDim))
            .clipped()
            .modifier(FeedTapTargets(onDoubleTap: card.actions.doubleTap))
            .accessibilityHidden(true)
    }

    private var sleeve: some View {
        Color.clear
            .overlay(FeedRemoteImage(urlString: post.artworkURL))
            .clipped()
            .aspectRatio(1, contentMode: .fit)
            .shadow(color: Color.black.opacity(0.55), radius: Layout.sleeveShadow, y: Layout.sleeveShadowY)
            .frame(maxWidth: Layout.sleeveSide, maxHeight: Layout.sleeveSide)
            .frame(maxWidth: .infinity)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }

    private var details: some View {
        VStack(alignment: .leading, spacing: 0) {
            FeedPostKicker(parts: card.kickerParts("Song"))
            Text(post.title)
                .kitDisplay(Layout.songTitleSize, weight: .bold)
                .foregroundStyle(Color.white)
                .lineLimit(2)
                .minimumScaleFactor(0.6)
                .padding(.top, 6)
                .accessibilityAddTraits(.isHeader)
            artistRow
                .padding(.top, 4)
            FeedAudioProgressLine(progress: card.progress)
                .modifier(FeedAudioSeekArea(time: card.time, duration: post.durationSeconds,
                                            seek: card.actions.seek))
        }
    }

    private var artistRow: some View {
        HStack(spacing: 4) {
            Text(post.creator)
                .kitSans(Layout.songArtistSize)
                .foregroundStyle(Layout.nightSoft)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            Spacer(minLength: 8)
            FeedAudioPlayButton(isPlaying: card.isPlaying, style: .outlined, action: card.actions.togglePlay)
            Text(timeText)
                .kitSans(Layout.songTimeSize, weight: .semibold)
                .monospacedDigit()
                .foregroundStyle(Color.white)
                .lineLimit(1)
                .fixedSize()
                .accessibilityLabel(timeLabel)
        }
    }

    private var timeText: String {
        FeedAudioTimeline.clock(card.time) + " / " + FeedAudioTimeline.clock(post.durationSeconds)
    }

    private var timeLabel: String {
        FeedAudioTimeline.clock(card.time) + " of " + FeedAudioTimeline.clock(post.durationSeconds)
    }

    @ViewBuilder
    private var lyrics: some View {
        if !post.lines.isEmpty {
            VStack(alignment: .leading, spacing: 0) {
                KitRule(color: Color.white.opacity(0.22))
                    .padding(.bottom, Layout.ruleGap)
                if let line = card.currentLine {
                    FeedAudioLineWords(line: line, size: lyricSize(line), voice: .serif,
                                       onWord: card.actions.lookUpWord)
                    translationText(line)
                }
                nextLineText
            }
        }
    }

    @ViewBuilder
    private func translationText(_ line: TranscriptSegment) -> some View {
        if let english = card.english(for: line) {
            Text(english)
                .kitSans(Layout.translationSize)
                .foregroundStyle(Layout.nightSoft)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
                .padding(.top, Layout.songLyricGap)
                .allowsHitTesting(false)
        }
    }

    @ViewBuilder
    private var nextLineText: some View {
        if let next = card.nextLine {
            Text(next.text)
                .kitDisplay(Layout.nextLineSize, italic: true)
                .foregroundStyle(Color.white.opacity(0.5))
                .lineLimit(2)
                .minimumScaleFactor(0.8)
                .padding(.top, Layout.nextLineGap)
                .allowsHitTesting(false)
                .accessibilityLabel("Next line: \(next.text)")
        }
    }

    private func lyricSize(_ line: TranscriptSegment) -> CGFloat {
        line.text.count <= Layout.lyricLargeMaxCharacters ? Layout.lyricLarge : Layout.lyricSmall
    }

    private var lyricsLink: FeedAudioBylineLink? {
        guard !post.lines.isEmpty else { return nil }
        return FeedAudioBylineLink(title: "Lyrics", label: "Lyrics", hint: "Shows the whole song's words",
                                   action: card.actions.openLyrics)
    }
}

/// The song's thin progress line.
private struct FeedAudioProgressLine: View {
    let progress: Double

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(Color.white.opacity(0.22))
                Capsule().fill(Color.white).frame(width: geo.size.width * CGFloat(progress))
            }
        }
        .frame(height: Layout.progressHeight)
    }
}

// MARK: - Podcast

/// A spoken episode: the artwork full-bleed under a dark scrim, the title very large, the play
/// control with a waveform and the elapsed time, and the line being spoken with its English.
private struct FeedAudioPodcastLayout: View {
    let card: FeedAudioPostCard

    private var post: FeedAudioPost { card.post }

    var body: some View {
        ZStack {
            ground
            VStack(alignment: .leading, spacing: 0) {
                Spacer(minLength: card.insets.top + Layout.topGap)
                header
                    .padding(.horizontal, Layout.sideMargin)
                controls
                    .padding(.top, Layout.podcastBlockGap)
                    .padding(.horizontal, Layout.sideMargin)
                spokenLine
                    .padding(.horizontal, Layout.sideMargin)
                Spacer(minLength: Layout.deckGap)
                    .frame(maxHeight: Layout.podcastDeckGap)
                FeedAudioByline(card: card, link: episodeLink)
            }
            .padding(.bottom, card.insets.safeBottom + KitMetrics.deckBottom)
        }
    }

    private var ground: some View {
        GeometryReader { geo in
            ZStack(alignment: .top) {
                Theme.kitEspresso
                FeedRemoteImage(urlString: post.artworkURL)
                    .frame(width: geo.size.width, height: geo.size.height * Layout.podcastArtShare)
                    .clipped()
                scrim
            }
        }
        .modifier(FeedTapTargets(onDoubleTap: card.actions.doubleTap))
        .accessibilityHidden(true)
    }

    private var scrim: LinearGradient {
        LinearGradient(
            stops: [.init(color: Theme.kitEspresso.opacity(0.45), location: 0),
                    .init(color: Theme.kitEspresso.opacity(0), location: 0.16),
                    .init(color: Theme.kitEspresso.opacity(0), location: 0.34),
                    .init(color: Theme.kitEspresso, location: 0.55)],
            startPoint: .top, endPoint: .bottom)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 0) {
            FeedPostKicker(parts: card.kickerParts("Podcast"))
            Text(post.title)
                .kitDisplay(Layout.podcastTitleSize)
                .foregroundStyle(Layout.espressoCream)
                .lineLimit(3)
                .minimumScaleFactor(0.45)
                .padding(.top, Layout.podcastTitleGap)
                .accessibilityAddTraits(.isHeader)
        }
        .allowsHitTesting(false)
    }

    private var controls: some View {
        HStack(spacing: 12) {
            FeedAudioPlayButton(isPlaying: card.isPlaying, style: .filled, action: card.actions.togglePlay)
            FeedAudioWaveform(progress: card.progress, isPlaying: card.isPlaying)
                .modifier(FeedAudioSeekArea(time: card.time, duration: post.durationSeconds,
                                            seek: card.actions.seek))
            Text(FeedAudioTimeline.clock(card.time))
                .kitSans(Layout.elapsedSize, weight: .semibold)
                .monospacedDigit()
                .foregroundStyle(Layout.espressoSoft)
                .lineLimit(1)
                .fixedSize()
                .accessibilityLabel("Elapsed \(FeedAudioTimeline.clock(card.time))")
        }
    }

    @ViewBuilder
    private var spokenLine: some View {
        if let line = card.currentLine {
            VStack(alignment: .leading, spacing: 0) {
                KitRule(color: Color.white.opacity(0.2))
                    .padding(.bottom, Layout.ruleGap)
                FeedAudioLineWords(line: line, size: spokenSize(line), voice: .sans, onWord: card.actions.lookUpWord)
                if let english = card.english(for: line) {
                    Text(english)
                        .kitSans(Layout.translationSize)
                        .foregroundStyle(Layout.espressoSoft)
                        .lineLimit(2)
                        .minimumScaleFactor(0.8)
                        .padding(.top, Layout.translationGap)
                        .allowsHitTesting(false)
                }
            }
            .padding(.top, Layout.podcastBlockGap)
        }
    }

    private func spokenSize(_ line: TranscriptSegment) -> CGFloat {
        line.text.count <= Layout.spokenLargeMaxCharacters ? Layout.spokenLarge : Layout.spokenSmall
    }

    private var episodeLink: FeedAudioBylineLink? {
        guard post.durationSeconds > 0 else { return nil }
        let minutes = FeedAudioTimeline.minutes(post.durationSeconds)
        return FeedAudioBylineLink(title: "\(minutes) min episode", label: "\(minutes) minute episode",
                                   hint: nil, action: card.actions.openLyrics)
    }
}

/// The episode's waveform: played bars warm, the rest faint. It moves only while playing and
/// never under Reduce Motion.
private struct FeedAudioWaveform: View {
    let progress: Double
    let isPlaying: Bool

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var moving: Bool { isPlaying && !reduceMotion }

    var body: some View {
        TimelineView(.animation(minimumInterval: Layout.waveFrame, paused: !moving)) { context in
            bars(at: context.date.timeIntervalSinceReferenceDate)
        }
        .frame(height: Layout.waveHeight)
    }

    private func bars(at time: TimeInterval) -> some View {
        let played = Int((progress * Double(Layout.waveBars.count)).rounded(.down))
        return HStack(alignment: .center, spacing: Layout.waveSpacing) {
            ForEach(Layout.waveBars.indices, id: \.self) { index in
                Capsule()
                    .fill(barColor(index < played))
                    .frame(width: Layout.waveBarWidth, height: barHeight(index, time))
            }
        }
    }

    private func barColor(_ played: Bool) -> Color {
        played ? Theme.kitApricot : Color.white.opacity(0.3)
    }

    private func barHeight(_ index: Int, _ time: TimeInterval) -> CGFloat {
        let base = Layout.waveBars[index]
        guard moving else { return base }
        let wobble = 0.78 + 0.22 * sin(time * Layout.waveSpeed + Double(index) * Layout.wavePhase)
        return base * CGFloat(wobble)
    }
}

// MARK: - Shared pieces

/// The line on screen, one tap target per word when it is in the target language.
private struct FeedAudioLineWords: View {
    enum Voice { case serif, sans }

    let line: TranscriptSegment
    let size: CGFloat
    let voice: Voice
    let onWord: (String, String) -> Void

    private var quoted: Bool { voice == .serif }

    var body: some View {
        if line.allowsWordLookup {
            FlowLayout(spacing: Layout.wordSpacing, lineSpacing: Layout.wordLineSpacing) {
                if quoted { mark("«") }
                ForEach(Array(TranscriptCapture.tokens(of: line.text).enumerated()), id: \.offset) { index, token in
                    word(token, index: index)
                }
                if quoted { mark("»") }
            }
        } else {
            styled(Text(plainText))
                .lineLimit(3)
                .minimumScaleFactor(0.7)
                .allowsHitTesting(false)
        }
    }

    private var plainText: String {
        quoted ? "« \(line.text) »" : line.text
    }

    @ViewBuilder
    private func styled(_ text: Text) -> some View {
        switch voice {
        case .serif:
            text
                .kitDisplay(size, italic: true)
                .foregroundStyle(Color.white)
        case .sans:
            text
                .kitSans(size, weight: .semibold, tight: true)
                .foregroundStyle(Color.white)
        }
    }

    private func mark(_ glyph: String) -> some View {
        styled(Text(glyph))
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }

    private func word(_ token: String, index: Int) -> some View {
        let headword = TranscriptCapture.headword(tokenAt: index, in: line.text)
        let lookupable = TranscriptCapture.isLookupable(headword)
        return styled(Text(token))
            .contentShape(Rectangle())
            .onTapGesture { lookUp(headword, lookupable: lookupable) }
            .accessibilityAddTraits(lookupable ? .isButton : [])
            .accessibilityHint(lookupable ? "Look up this word" : "")
    }

    private func lookUp(_ headword: String, lookupable: Bool) {
        guard lookupable else { return }
        Haptics.tap()
        onWord(headword, line.text)
    }
}

/// Play or pause: a small outlined ring (song) or a filled cream disc (podcast).
private struct FeedAudioPlayButton: View {
    enum Style { case outlined, filled }

    let isPlaying: Bool
    let style: Style
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            disc
                .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(isPlaying ? "Pause" : "Play")
    }

    private var glyph: Image {
        Image(systemName: isPlaying ? "pause.fill" : "play.fill")
    }

    @ViewBuilder
    private var disc: some View {
        switch style {
        case .outlined:
            glyph
                .font(.system(size: Layout.outlinedGlyph, weight: .bold))
                .foregroundStyle(Color.white)
                .frame(width: Layout.outlinedButton, height: Layout.outlinedButton)
                .overlay(Circle().strokeBorder(Color.white, lineWidth: 1))
        case .filled:
            glyph
                .font(.system(size: Layout.filledGlyph, weight: .bold))
                .foregroundStyle(Theme.kitEspresso)
                .frame(width: Layout.filledButton, height: Layout.filledButton)
                .background(Layout.espressoCream, in: Circle())
        }
    }
}

/// Makes a progress view a 44 pt seek target: a tap seeks proportionally, and VoiceOver's
/// adjustable action nudges by a few seconds.
private struct FeedAudioSeekArea: ViewModifier {
    let time: Double
    let duration: Double
    let seek: (Double) -> Void

    func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity, minHeight: Theme.minimumHitTarget)
            .contentShape(Rectangle())
            .overlay {
                GeometryReader { geo in
                    tapLayer(width: geo.size.width)
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Playback position")
            .accessibilityValue(FeedAudioTimeline.clock(time) + " of " + FeedAudioTimeline.clock(duration))
            .accessibilityAdjustableAction { direction in nudge(direction) }
    }

    private func clamp(_ seconds: Double) -> Double {
        min(max(0, seconds), max(0, duration))
    }

    private func tapLayer(width: CGFloat) -> some View {
        Color.clear
            .contentShape(Rectangle())
            .gesture(SpatialTapGesture().onEnded { value in seekTo(x: value.location.x, width: width) })
    }

    private func seekTo(x: CGFloat, width: CGFloat) {
        guard width > 0, duration > 0 else { return }
        let fraction = min(1, max(0, Double(x / width)))
        Haptics.tap()
        seek(clamp(fraction * duration))
    }

    private func nudge(_ direction: AccessibilityAdjustmentDirection) {
        switch direction {
        case .increment: seek(clamp(time + Layout.seekStep))
        case .decrement: seek(clamp(time - Layout.seekStep))
        @unknown default: break
        }
    }
}

/// The link the byline row carries ("Lyrics", "18 min episode").
private struct FeedAudioBylineLink {
    let title: String
    let label: String
    let hint: String?
    let action: () -> Void
}

/// The byline row drawn from plain values, with the kit deck's metrics: the creator's mark and
/// name, Follow, the post's link, and bookmark and more at the trailing edge.
private struct FeedAudioByline: View {
    let card: FeedAudioPostCard
    let link: FeedAudioBylineLink?

    private var creator: String { card.post.creator }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            row
                .padding(.trailing, KitMetrics.actionClearance)
            trailing
                .offset(x: Layout.actionOffset)
        }
        .padding(.leading, KitMetrics.deckLeading)
        .padding(.trailing, KitMetrics.deckTrailing)
    }

    private var row: some View {
        HStack(spacing: 6) {
            creatorButton
                .layoutPriority(1)
            followButton
            if let link {
                linkButton(link)
            }
            Spacer(minLength: 0)
        }
    }

    private var creatorButton: some View {
        Button(action: card.actions.openCreator) {
            HStack(spacing: Layout.bylineGap) {
                FeedCreatorMark(monogram: FeedCreatorLine.monogram(for: creator))
                Text(creator)
                    .kitSans(Layout.bylineSize, weight: .semibold)
                    .foregroundStyle(Color.white)
                    .lineLimit(1)
            }
            .frame(minHeight: Theme.minimumHitTarget)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(creator)
        .accessibilityHint("Opens this creator's page")
        .accessibilityAddTraits(.isButton)
    }

    private var followButton: some View {
        Button(action: card.actions.toggleFollow) {
            Text(card.isFollowing ? "Following" : "Follow")
                .kitSans(Layout.followSize, weight: .medium)
                .foregroundStyle(Color.white)
                .lineLimit(1)
                .fixedSize()
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(followFill, in: RoundedRectangle(cornerRadius: Layout.followRadius, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: Layout.followRadius, style: .continuous)
                    .strokeBorder(FeedPostTone.picture.hairline, lineWidth: 1))
                .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(card.isFollowing ? "Unfollow \(creator)" : "Follow \(creator)")
        .accessibilityAddTraits(card.isFollowing ? .isSelected : [])
    }

    private var followFill: Color {
        card.isFollowing ? Color.white.opacity(0.18) : Color.clear
    }

    private func linkButton(_ link: FeedAudioBylineLink) -> some View {
        Button(action: link.action) {
            Text(link.title)
                .underline()
                .kitSans(Layout.linkSize, weight: .semibold)
                .foregroundStyle(Color.white)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
                .frame(minHeight: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .padding(.leading, 2)
        .accessibilityLabel(link.label)
        .accessibilityHint(link.hint ?? "")
    }

    private var trailing: some View {
        VStack(spacing: -Layout.actionOverlap) {
            glyph(card.isSaved ? "bookmark.fill" : "bookmark", action: card.actions.toggleSave)
                .accessibilityLabel(card.isSaved ? "Remove from saved" : "Save")
                .accessibilityAddTraits(card.isSaved ? .isSelected : [])
            glyph("ellipsis", action: card.actions.showMore)
                .accessibilityLabel("More about this post")
        }
    }

    private func glyph(_ systemImage: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.system(size: Layout.actionGlyph, weight: .regular))
                .foregroundStyle(Color.white)
                .shadow(color: FeedPostTone.picture.shadow, radius: 4, y: 1)
                .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Previews

#if DEBUG
/// Fictional sample values for the design previews only; nothing outside DEBUG reaches them.
private nonisolated enum FeedAudioPreviewSamples {
    static let song = FeedAudioPost(
        id: "preview-song", kind: .song, title: "Petite lumière", creator: "Les Exemples",
        level: .B1, durationSeconds: 194,
        lines: [
            TranscriptSegment(id: "s1", text: "Le matin se lève doucement.", start: 0, duration: 6),
            TranscriptSegment(id: "s2", text: "Et je chante pour toi.", start: 6, duration: 5),
        ])

    static let podcast = FeedAudioPost(
        id: "preview-podcast", kind: .podcast, title: "Un café, une idée", creator: "Studio Exemple",
        detail: "Ép. 1", level: .A2, durationSeconds: 1_080,
        lines: [
            TranscriptSegment(id: "p1", text: "Aujourd'hui, on parle du marché.", start: 0, duration: 7),
            TranscriptSegment(id: "p2", text: "Il y a beaucoup de monde.", start: 7, duration: 5),
        ])

    static func english(_ id: String) -> String? {
        switch id {
        case "s1": return "Morning rises gently."
        case "p1": return "Today we talk about the market."
        default: return nil
        }
    }
}

#Preview("Audio post · song") {
    FeedAudioPostCard(post: FeedAudioPreviewSamples.song, time: 2, isPlaying: true,
                      translation: FeedAudioPreviewSamples.english, insets: FeedChromeInsets(top: 104, bottom: 120, safeBottom: 34))
}

#Preview("Audio post · podcast") {
    FeedAudioPostCard(post: FeedAudioPreviewSamples.podcast, time: 3, isPlaying: false, isFollowing: true,
                      translation: FeedAudioPreviewSamples.english, insets: FeedChromeInsets(top: 104, bottom: 120, safeBottom: 34))
}
#endif
