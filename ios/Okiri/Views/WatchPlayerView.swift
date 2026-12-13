//
//  WatchPlayerView.swift
//  Okiri
//
//  Custom in-app YouTube viewer with a live, interactive French transcript.
//  In portrait the video plays at the top with native transport controls and a
//  scrolling transcript below. A fullscreen button rotates into a cinematic
//  landscape canvas where the current transcript line floats as a subtitle over
//  the footage and the app's own auto-hiding controls drive playback. Both modes
//  share one underlying player, so position, speed, and saved words carry over.
//
//  The transcript panel has four explicit states (E26): loading (bounded by
//  `Tuning.transcriptTotalTimeout`), lines, "no captions", or the reason it
//  could not load (no key / offline / service error) with a retry when one
//  could help. Lines carry their coverage: English captions are shown at once
//  and translated in place, with a footnote for anything not fully French and
//  word lookup limited to French lines (EM-1 / EM-2). Word captures go through
//  the store's capture factory (E7).
//

import Foundation
import SwiftUI
import UIKit

/// Drawing values for the player (design tokens, not engine constants).
private enum PlayerLayout {
    static let panelRadius: CGFloat = 28
    static let rowRadius: CGFloat = 16
    static let noteRadius: CGFloat = 14
    static let portraitPlaySize: CGFloat = 60
    static let fullscreenPlaySize: CGFloat = 44
    /// The player's side margin under the frame (kit mockup PlayerWide: 20).
    static let margin: CGFloat = 20
    /// A kit control's corner (the outlined Transcript button, the word sheet's squares).
    static let controlRadius: CGFloat = 14
    /// The speed pill's corner and visible height.
    static let pillRadius: CGFloat = 10
    static let pillHeight: CGFloat = 32
    /// The spoken line, large, in portrait and in landscape.
    static let spokenLineSize: CGFloat = 28
    static let landscapeLineSize: CGFloat = 30
    /// The landscape subtitle's distance from the bottom with and without the controls.
    static let landscapeLineLift: CGFloat = 96
    static let landscapeLineRest: CGFloat = 28
    /// Landscape chrome's side margin inside the safe area.
    static let landscapeMargin: CGFloat = 28
    /// The word sheet's note corner and its square secondary buttons.
    static let sheetNoteRadius: CGFloat = 12
    static let sheetSquare: CGFloat = 46
}

/// The player's own colours on its dark forest ground (white on translucent, as the kit mockups draw them).
/// Candidates for NativeKitTheme if another player needs them.
private enum PlayerPalette {
    /// The near-black green of the landscape scrim (kit mockup rgba(12,20,18)).
    static let scrim = Color(red: 12 / 255, green: 20 / 255, blue: 18 / 255)
    /// A quiet note's wash and an active transcript row on the dark ground.
    static let noteFill = Color.white.opacity(0.08)
    /// The hairline between the controls and the transcript.
    static let hairline = Color.white.opacity(0.2)
    /// The border of an outlined control on the dark ground.
    static let outline = Color.white.opacity(0.32)
    /// Upcoming lines and secondary text on the dark ground.
    static let dimText = Color.white.opacity(0.72)
}

/// A quiet note on the player's dark ground: white text on a translucent wash (the dark
/// counterpart of the kit's sand and mint notes on paper).
private extension View {
    func playerNote() -> some View {
        self.padding(.horizontal, 12).padding(.vertical, 8)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(PlayerPalette.noteFill,
                        in: RoundedRectangle(cornerRadius: PlayerLayout.noteRadius, style: .continuous))
    }
}

struct WatchPlayerView: View {
    let video: YTVideo
    private var contextualSource: ContextualCaptureSource? = nil
    private var contextualItemID: String? = nil
    private var reviewedTranscript: [TranscriptSegment]? = nil
    private var reviewedDisplayTrack: ReviewedWatchDisplayTrack? = nil
    private var contextualGloss: ((ContextualCaptureSelection) -> ReviewedCaptureGloss?)? = nil
    /// "Next video" on the unavailable state (docs/unavailable-videos.md): the caller moves
    /// on (the feed closes Watch and goes to the next card). Nil: the button closes Watch.
    var onNextVideo: (() -> Void)? = nil

    @Environment(\.dismiss) private var dismiss
    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.scenePhase) private var scenePhase
#if DEBUG
    private var sourcePageFixtureWatch = false
#endif
    /// The timestamp column holds text, so it widens with the learner's text size.
    @ScaledMetric(relativeTo: .caption) private var timeColumnWidth: CGFloat = 42

    @State private var controller: YouTubePlayerController
    @State private var transcript: TranscriptState = .loading
    @State private var activeIndex = -1
    /// Headwords saved from this video, under `AppStore.captureKey`.
    @State private var savedWords: Set<String> = []
    @State private var selectedWord: SelectedWord? = nil
    @State private var reviewedSelectionTask: Task<Void, Never>? = nil
    @State private var speedIndex = Tuning.watchDefaultSpeedIndex
    @State private var userScrolling = false
    @State private var showFollowPill = false
    @State private var scrollResumeWork: DispatchWorkItem? = nil
    @State private var isFullscreen = false
    @State private var transcriptExpanded = false
    @State private var attempt = 0
    /// Bumped by the coverage footnote's "Try again": translates the lines still
    /// in English without refetching the transcript (talkmedia-2-3).
    @State private var translationAttempt = 0
    /// The `translationAttempt` a pass has already run for. `.task(id:)` re-runs
    /// on every re-appearance, not just on id changes, so without this marker
    /// leaving the player and coming back would re-translate settled lines.
    @State private var translationRunFor = 0
    /// A loaded request stays on screen when returning from fullscreen.
    @State private var loadRunFor: WatchTranscriptLoadKey? = nil

    private let speeds: [Double] = Tuning.watchPlaybackSpeeds

    /// `startAt`: seconds into the video it opens at (the For You feed's "Full
    /// episode" opens where the clip ended); nil starts at the beginning.
    /// A trusted host binds the canonical item to its playback asset. Multiple
    /// feed items can share a single YouTube video ID.
    init(video: YTVideo, startAt: Double? = nil, window: ClipWindow? = nil,
         contextualSource: ContextualCaptureSource? = nil,
         contextualItemID: String? = nil, reviewedTranscript: [TranscriptSegment]? = nil,
         reviewedDisplayTrack: ReviewedWatchDisplayTrack? = nil,
         contextualGloss: ((ContextualCaptureSelection) -> ReviewedCaptureGloss?)? = nil,
         onNextVideo: (() -> Void)? = nil) {
        self.video = video
        self.contextualSource = contextualSource
        self.contextualItemID = contextualItemID
        self.reviewedTranscript = reviewedTranscript
        self.reviewedDisplayTrack = reviewedDisplayTrack
        self.contextualGloss = contextualGloss
        self.onNextVideo = onNextVideo
        _controller = State(initialValue: YouTubePlayerController(videoId: video.videoId, startAt: startAt, watchWindow: window))
    }

#if DEBUG
    init(sourcePageFixtureVideo video: YTVideo, startAt: Double?) {
        self.video = video
        self.sourcePageFixtureWatch = true
        _controller = State(initialValue: YouTubePlayerController(dormantVideoId: video.videoId, startAt: startAt))
    }
#endif

    struct SelectedWord: Identifiable {
        let id = UUID()
        let word: String
        let context: String
        /// Where the line the word was tapped in came from. The capture sheet
        /// needs it: a card may only quote the video's OWN French as the
        /// sentence the word was met in (talkmedia-7-1).
        let origin: TranscriptOrigin
        var selection: ContextualCaptureSelection? = nil
        var captureAccess: LibraryAccess? = nil
    }

    /// The transcript panel's explicit states.
    enum TranscriptState: Equatable {
        case loading
        case loaded([TranscriptSegment], coverage: TranscriptCoverage, origin: TranscriptOrigin)
        case noCaptions
        case unavailable(MediaServiceFailure)

        var segments: [TranscriptSegment] {
            if case .loaded(let s, _, _) = self { return s }
            return []
        }

        var coverage: TranscriptCoverage {
            if case .loaded(_, let c, _) = self { return c }
            return .french
        }

        /// Where the French on screen came from — kept on the state so the
        /// provenance note stays after the translation pass finishes.
        var origin: TranscriptOrigin {
            if case .loaded(_, _, let o) = self { return o }
            return .nativeFrench
        }
    }

    private var scriptRoute: ReviewedScriptRoute? {
        contextualItemID.map { .watch(itemID: $0, assetID: video.videoId) }
    }

    private var scriptSurface: ReviewedScriptSurface? {
        guard let scriptRoute, let current = store.reviewedScriptSurface(for: scriptRoute),
              current.locator == video.reviewedScriptLocator else { return nil }
        return current
    }

    private var managesReviewTrack: Bool {
        guard let scriptRoute else { return false }
        if scriptSurface != nil { return true }
        return store.reviewedScriptSurface(for: scriptRoute) == nil && store.managesReviewedScriptRoute(scriptRoute)
    }

    private var transcriptLoadKey: WatchTranscriptLoadKey {
        WatchTranscriptLoadKey(attempt: attempt, language: store.currentTargetLanguage.code,
                               itemID: contextualItemID, reviewedSource: contextualSource,
                               reviewedTranscript: reviewedTranscript,
                               reviewedDisplayTrack: managesReviewTrack ? scriptSurface?.captionTrack : reviewedDisplayTrack,
                               reviewedOnly: managesReviewTrack)
    }

    private var allowsLegacyTranscriptLookup: Bool {
        store.currentTargetLanguage.code == "fr" && video.reviewedScriptLocator == nil && !managesReviewTrack &&
            contextualSource == nil && reviewedTranscript == nil && reviewedDisplayTrack == nil
    }

    private var segments: [TranscriptSegment] {
        if managesReviewTrack && loadRunFor != transcriptLoadKey { return [] }
        return transcript.segments
    }

    private var selectableTranscript: ContextualCaptureSource? {
        guard let contextualItemID, controller.isReady, controller.failure == nil else { return nil }
        let source = managesReviewTrack ? store.reviewedScriptPackVersion.flatMap {
            scriptSurface?.selectionSource(activeTarget: store.currentTargetLanguage.code, activePack: $0)
        } : (reviewedDisplayTrack == nil ? contextualSource : nil)
        guard let source, source.scope == .personal else { return nil }
        return TranscriptCapture.matchingSource(source, itemID: contextualItemID,
                                               targetLanguageCode: store.currentTargetLanguage.code,
                                               segments: segments, origin: transcript.origin)
    }

    private var activeSegment: TranscriptSegment? {
        guard activeIndex >= 0, activeIndex < segments.count else { return nil }
        let segment = segments[activeIndex]
        guard segment.start <= controller.currentTime,
              controller.currentTime < segment.start + segment.duration else { return nil }
        return segment
    }

    private var storeMode: Bool { RemoteConfigStore.shared.storeMode }
    private var showsCaptions: Bool { RemoteConfigStore.shared.current.isOn(.captionsOverlay) }

    /// What the transcript highlights as saved: the deck's headwords as well as
    /// this session's, so a word saved before is marked the first time it is met
    /// (talkmedia-11-1). Read once per render, never once per word (read-6-3).
    private var savedKeys: Set<String> {
        savedWords.union(store.savedHeadwordKeys())
    }

    var body: some View {
#if DEBUG
        if sourcePageFixtureWatch {
            VStack(spacing: 0) {
                topBar
                Text("Start at \(SourcePageText.at(controller.startAt ?? 0))")
                    .accessibilityIdentifier("discovery-source-watch-offset")
                Spacer()
            }
            .background { Theme.background.ignoresSafeArea() }
        } else {
            watchContent
        }
#else
        watchContent
#endif
    }

    private var watchContent: some View {
        ZStack {
            if storeMode {
                if controller.vars.controls {
                    StoreModeWatchView(video: video, controller: controller, onNextVideo: onNextVideo)
                } else {
                    ProgressView("Preparing YouTube player")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            } else if !controller.vars.controls {
                immersiveWatch
            } else {
                // Store mode is off and this player was built for it: `refreshPlayerPolicy` is replacing it. The
                // store layout is never shown outside store mode, not even for that moment.
                ProgressView("Preparing player")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .onAppear { refreshPlayerPolicy() }
        .onChange(of: storeMode) { _, _ in refreshPlayerPolicy() }
        .onChange(of: scenePhase) { _, phase in
            if phase != .active { controller.pause() }
        }
        .onChange(of: store.learnerActivation) { _, _ in
            controller.pause()
            selectedWord = nil
            if isFullscreen { exitFullscreen() }
            dismiss()
        }
        .onDisappear {
            if !isFullscreen {
                controller.tearDown()
                scrollResumeWork?.cancel()
                NaturalVoice.shared.stop()
            }
        }
    }

    private func refreshPlayerPolicy() {
        guard controller.vars.controls != storeMode else { return }
        let time = controller.currentTime
        let window = controller.watchWindow
        controller.tearDown()
        selectedWord = nil
        if isFullscreen { exitFullscreen() }
        let vars = YouTubePlayerVars.make(config: RemoteConfigStore.shared.current,
                                           bundleIdentifier: Bundle.main.bundleIdentifier,
                                           captionLanguage: store.currentTargetLanguage.code)
        controller = YouTubePlayerController(videoId: video.videoId, autoplay: false, startAt: time,
                                             watchWindow: window, vars: vars)
    }

    private var immersiveWatch: some View {
        VStack(spacing: 0) {
            topBar
            videoArea
            if transcriptExpanded {
                transcriptArea
            } else {
                Spacer(minLength: 0)
            }
        }
        .background { playerGround }
        .ignoresSafeArea(edges: .bottom)
        .task(id: transcriptLoadKey) { await loadTranscript() }
        .task(id: scriptSurface?.id) {
            if scriptSurface != nil, let scriptRoute {
                await store.loadReviewedScriptSurface(for: scriptRoute)
            }
        }
        .onDisappear { reviewedSelectionTask?.cancel() }
        .onChange(of: transcriptLoadKey) { _, _ in
            reviewedSelectionTask?.cancel()
            if selectedWord?.selection != nil { selectedWord = nil }
        }
        .onChange(of: selectableTranscript) { _, current in
            if let selection = selectedWord?.selection, current?.validates(selection) != true {
                selectedWord = nil
            }
        }
        .task(id: translationAttempt) { await translateRemainingLines() }
        .onChange(of: controller.currentTime) { _, newValue in
            if let window = controller.watchWindow, newValue >= window.end {
                controller.pause()
                controller.seek(to: window.start)
            }
            updateActiveIndex(for: newValue)
        }
        .onChange(of: controller.failure) { _, failure in
            if let failure { videoUnavailable(failure) }
        }
        .fullScreenCover(isPresented: $isFullscreen) {
            FullscreenPlayerView(
                controller: controller,
                title: video.title,
                channel: video.channel,
                activeSegment: showsCaptions ? activeSegment : nil,
                lookupEnabled: allowsLegacyTranscriptLookup,
                origin: transcript.origin,
                savedKeys: savedKeys,
                speedIndex: $speedIndex,
                speeds: speeds,
                onSaved: { outcome in noteSaved(outcome) },
                onExit: { exitFullscreen() }
            )
            .environment(store)
        }
        .sheet(item: $selectedWord) { sel in
            WordCaptureSheet(
                word: sel.word,
                context: sel.context,
                origin: sel.origin,
                accent: Theme.primary,
                onSaved: { outcome in noteSaved(outcome) },
                selection: sel.selection,
                captureAccess: sel.captureAccess,
                reviewedGloss: sel.selection.flatMap { contextualGloss?($0) }
            )
            .environment(store)
            .presentationDetents([.medium, .large])
        }
    }

    // MARK: - Top bar

    /// The player's dark forest ground (kit mockup PlayerWide), under the status bar too.
    private var playerGround: some View {
        LinearGradient(colors: [Theme.kitForest, Theme.kitPine], startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
    }

    private var topBar: some View {
        HStack(spacing: 12) {
            GlassCircleButton(systemImage: "chevron.left", accessibilityLabel: "Back") {
                Haptics.tap(); dismiss()
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(video.title).kitSans(15, weight: .semibold).foregroundStyle(.white).lineLimit(2)
                Text(video.channel).kitSans(13).foregroundStyle(Theme.kitMenuPaper.opacity(0.85)).lineLimit(1)
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16).padding(.top, 8).padding(.bottom, 10)
    }

    // MARK: - Video + controls

    /// Edge to edge 16:9 frame, the time and fullscreen bar under it, the spoken line large,
    /// the transport, and the Transcript toggle (kit mockup PlayerWide).
    private var videoArea: some View {
        VStack(spacing: 0) {
            videoFrame
            frameBar
            spokenLine
            transportControls
            transcriptToggle
        }
    }

    private var videoFrame: some View {
        ZStack(alignment: .bottom) {
            YouTubeEmbedView(controller: controller, attachmentToken: isFullscreen)
                .opacity(controller.failure == nil ? 1 : 0)
                .aspectRatio(16.0 / 9.0, contentMode: .fit)
                .frame(maxWidth: .infinity)
                .background(Color.black)
                // Wave 4: scrub sideways for speed (the embed's own chrome is hidden, so the layer takes nothing from it).
                .overlay(Color.clear.contentShape(Rectangle()).videoSpeedScrub(controller))
                .accessibilityElement()
                .accessibilityLabel("Video: \(video.title)")
                .overlay {
                    if controller.failure != nil {
                        PlaybackUnavailableView(hasNext: onNextVideo != nil, onNext: nextVideo)
                    }
                }
        }
    }

    /// Under the frame: elapsed / total, the hairline scrubber, and the expand control.
    private var frameBar: some View {
        HStack(spacing: 10) {
            Text(verbatim: "\(timeLabel(controller.currentTime)) / \(timeLabel(controller.duration))")
                .monospacedDigit()
                .kitSans(12, weight: .semibold)
                .foregroundStyle(.white)
                .lineLimit(1)
                .accessibilityLabel("\(timeLabel(controller.currentTime)) of \(timeLabel(controller.duration))")
            PlayerScrubber(controller: controller, tint: .white)
            Button { enterFullscreen() } label: {
                Image(systemName: "arrow.up.left.and.arrow.down.right")
                    .scaledFont(17, weight: .medium)
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Enter fullscreen")
        }
        .padding(.leading, 14).padding(.trailing, 4)
    }

    /// The line being spoken, large, with tappable words.
    @ViewBuilder
    private var spokenLine: some View {
        if showsCaptions, let segment = activeSegment {
            captionLine(segment)
                .padding(.horizontal, PlayerLayout.margin)
                .padding(.top, Space.md)
        }
    }

    @ViewBuilder
    private func captionLine(_ segment: TranscriptSegment) -> some View {
        if let source = selectableTranscript, let cue = source.cues.first(where: { $0.id == segment.id }),
           let line = ContextualCaptureSource(scope: source.scope, targetLanguageCode: source.targetLanguageCode,
                                             itemID: source.itemID, attributionID: source.attributionID,
                                             cues: [cue], allowsCrossCueSelection: false,
                                             sourcePageRef: source.sourcePageRef) {
            ContextualCaptureText(source: line, font: .title.weight(.semibold), foreground: .white,
                                  onHold: { controller.pause() }, includesInstructions: false, onSelection: openSelection)
        } else if allowsLegacyTranscriptLookup && segment.allowsWordLookup {
            FlowWords(text: segment.text, isActive: true, savedKeys: savedKeys,
                      fontSize: PlayerLayout.spokenLineSize, baseColor: .white, activeColor: .white,
                      onWordTap: { word in openWord(word, context: segment.text) })
        } else {
            Text(segment.text)
                .kitSans(PlayerLayout.spokenLineSize, weight: .semibold, tight: true)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var transportControls: some View {
        PlayerButtons(controller: controller, speedIndex: $speedIndex, speeds: speeds, tint: Theme.kitMenuPaper,
                      playSize: PlayerLayout.portraitPlaySize)
            .padding(.horizontal, PlayerLayout.margin).padding(.top, Space.lg)
    }

    /// The kit's outlined Transcript control on the dark ground.
    private var transcriptToggle: some View {
        Button {
            transcriptExpanded.toggle()
        } label: {
            Label(transcriptExpanded ? "Hide transcript" : "Transcript",
                  systemImage: transcriptExpanded ? "chevron.up" : "text.alignleft")
                .kitSans(13, weight: .semibold)
                .foregroundStyle(.white)
                .padding(.horizontal, 16)
                .frame(minHeight: 44)
                .overlay(RoundedRectangle(cornerRadius: PlayerLayout.controlRadius, style: .continuous)
                    .strokeBorder(PlayerPalette.outline, lineWidth: 1))
                .contentShape(RoundedRectangle(cornerRadius: PlayerLayout.controlRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, PlayerLayout.margin)
        .padding(.top, Space.md).padding(.bottom, Space.md)
        .accessibilityIdentifier("watch-transcript-toggle")
    }

    // MARK: - Transcript

    // The retry action for a failure, or nil when retrying cannot help. Built here
    // rather than as `cond ? method : nil` inside the view body, which crashes the
    // type checker in Xcode's Swift ("failed to produce diagnostic for expression").
    private func transcriptRetry(for failure: MediaServiceFailure) -> (() -> Void)? {
        guard failure.isRetryable else { return nil }
        return { retryTranscript() }
    }

    private var transcriptArea: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch transcript {
                case .loading:
                    transcriptLoading
                case .loaded(let lines, _, _):
                    if lines.isEmpty {
                        transcriptNotice(title: TranscriptCopy.noCaptionsTitle, message: TranscriptCopy.noCaptionsMessage,
                                         icon: "captions.bubble", retry: nil)
                    } else {
                        transcriptList
                    }
                case .noCaptions:
                    transcriptNotice(title: TranscriptCopy.noCaptionsTitle, message: TranscriptCopy.noCaptionsMessage,
                                     icon: "captions.bubble", retry: nil)
                case .unavailable(let failure):
                    if failure == .noKey, store.guestAccess(on: .video).asksToSignIn {
                        // A guest: the quiet sign-in line, with no button and nothing presented over the video.
                        transcriptNotice(title: TranscriptCopy.signedOutTitle, message: TranscriptCopy.signedOutMessage,
                                         icon: "person.crop.circle.badge.plus", retry: nil)
                    } else {
                        transcriptNotice(title: TranscriptCopy.title(failure), message: TranscriptCopy.message(failure),
                                         icon: icon(for: failure), retry: transcriptRetry(for: failure))
                    }
                }
            }
            if showFollowPill {
                followPill
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        // The hairline between the controls and the lines (kit mockup PlayerWide).
        .overlay(alignment: .top) {
            KitRule(color: PlayerPalette.hairline).padding(.horizontal, PlayerLayout.margin)
        }
    }

    /// Back to the spoken line: a paper pill on the dark ground.
    private var followPill: some View {
        Button { followAlong() } label: {
            Label("Follow along", systemImage: "arrow.down.to.line")
                .kitSans(13, weight: .semibold).foregroundStyle(Theme.kitForest)
                .padding(.horizontal, 16).frame(minHeight: 44)
                .background(Theme.kitMenuPaper, in: Capsule())
                .contentShape(Capsule())
                .shadow(color: PlayerPalette.scrim.opacity(0.3), radius: 8, y: 3)
        }
        .buttonStyle(.plain)
        .padding(.bottom, 20)
        .transition(reduceMotion
                    ? AnyTransition.opacity
                    : AnyTransition.move(edge: .bottom).combined(with: .opacity))
    }

    private var transcriptList: some View {
        let keys = savedKeys
        return ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 2) {
                    transcriptHeader
                    if let source = selectableTranscript {
                        ContextualCaptureText(
                            source: source,
                            font: .body,
                            foreground: .white,
                            activeCueID: activeSegment?.id,
                            onSeek: { cue in
                                if let index = segments.firstIndex(where: { $0.id == cue.id }) {
                                    jumpTo(segments[index], index: index)
                                }
                            },
                            onHold: { if controller.isPlaying { controller.pause() } },
                            onSelection: openSelection
                        )
                    } else {
                        ForEach(Array(segments.enumerated()), id: \.element.id) { idx, seg in
                            if controller.watchWindow.map({ seg.start + seg.duration > $0.start && seg.start < $0.end }) ?? true {
                                segmentRow(seg, index: idx, savedKeys: keys)
                                    .id(idx)
                            }
                        }
                    }
                }
                .padding(.horizontal, PlayerLayout.margin - 12).padding(.top, 14).padding(.bottom, 60)
            }
            .scrollIndicators(.hidden)
            .simultaneousGesture(
                DragGesture().onChanged { _ in beginUserScroll() }
            )
            .onChange(of: activeIndex) { _, newIndex in
                guard !userScrolling, newIndex >= 0 else { return }
                withAnimation(Theme.motion(.easeInOut(duration: 0.35), reduceMotion: reduceMotion)) {
                    scrollToCue(newIndex, with: proxy)
                }
            }
            .onChange(of: showFollowPill) { _, show in
                if !show, activeIndex >= 0 {
                    withAnimation(Theme.motion(.easeInOut(duration: 0.35), reduceMotion: reduceMotion)) { scrollToCue(activeIndex, with: proxy) }
                }
            }
        }
    }

    private func scrollToCue(_ index: Int, with proxy: ScrollViewProxy) {
        if selectableTranscript != nil, segments.indices.contains(index) {
            proxy.scrollTo(segments[index].id, anchor: .center)
        } else {
            proxy.scrollTo(index, anchor: .center)
        }
    }

    /// The kit's small label row ("Transcript" and the tap hint), then the quiet notes.
    private var transcriptHeader: some View {
        let coverage = transcript.coverage
        return VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 9) {
                Text("Transcript").kitSans(12, weight: .semibold).foregroundStyle(Theme.kitMenuPaper.opacity(0.9))
                    .accessibilityAddTraits(.isHeader)
                Spacer()
                if allowsLegacyTranscriptLookup {
                    HStack(spacing: 4) {
                        Image(systemName: "hand.tap.fill").accessibilityHidden(true)
                        Text(coverage.isFrench ? TranscriptCopy.tapHint : TranscriptCopy.frenchOnlyTapHint)
                    }
                    .kitSans(12, weight: .medium)
                    .foregroundStyle(PlayerPalette.dimText)
                }
            }
            if let footnote = TranscriptCopy.coverageFootnote(coverage, signedOut: store.guestAccess(on: .video).asksToSignIn) {
                coverageFootnote(footnote, coverage: coverage)
            }
            if let provenance = TranscriptCopy.originFootnote(transcript.origin) {
                originFootnote(provenance)
            }
        }
        .padding(.horizontal, 12)
        .padding(.bottom, 6)
    }

    /// The transcript is not (yet) fully French: say so, and offer a retry only
    /// when one could translate more lines (EM-2).
    private func coverageFootnote(_ text: String, coverage: TranscriptCoverage) -> some View {
        HStack(alignment: .top, spacing: 8) {
            if coverage.isTranslating {
                ProgressView().controlSize(.small).tint(Theme.kitPeach).accessibilityHidden(true)
            } else {
                Image(systemName: "character.bubble").kitSans(13).foregroundStyle(Theme.kitPeach).accessibilityHidden(true)
            }
            Text(text).kitSans(13).foregroundStyle(PlayerPalette.dimText)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
            if coverage.isRetryable {
                Button { retryTranslation() } label: {
                    // Peach on purpose: this row sits on the player's dark forest ground,
                    // where the kit's peach reads well above 4.5:1.
                    Text(TranscriptCopy.retryTranslation).kitSans(13, weight: .semibold).foregroundStyle(Theme.kitPeach)
                        .padding(.horizontal, 8).frame(minWidth: 44, minHeight: 44)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Try translating again")
            }
        }
        .playerNote()
    }

    /// Where the French came from, for anything but the video's own French
    /// captions. Stays on screen for the whole session — a machine translation
    /// of English speech must never read as the French spoken in the video
    /// (talkmedia-3-2).
    private func originFootnote(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "info.circle").kitSans(13).foregroundStyle(PlayerPalette.dimText).accessibilityHidden(true)
            Text(text).kitSans(13).foregroundStyle(PlayerPalette.dimText)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .playerNote()
        .accessibilityElement(children: .combine)
    }

    /// A "next lines" row (kit mockup PlayerWide): the time, then the line; the spoken one is
    /// bright with a peach rule, the others dimmed. Tapping a row plays from it.
    private func segmentRow(_ seg: TranscriptSegment, index: Int, savedKeys: Set<String>) -> some View {
        let isActive = index == activeIndex
        return HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(timeLabel(seg.start))
                    .monospacedDigit()
                    .kitSans(12, weight: .semibold)
                    .foregroundStyle(isActive ? Theme.kitPeach : PlayerPalette.dimText)
                if isActive {
                    Image(systemName: "speaker.wave.2.fill").kitSans(11).foregroundStyle(Theme.kitPeach)
                        .accessibilityHidden(true)
                }
            }
            .frame(width: timeColumnWidth, alignment: .leading)
            .padding(.top, 3)

            FlowWords(
                text: seg.text,
                isActive: isActive,
                savedKeys: savedKeys,
                fontSize: 17,
                lookupEnabled: allowsLegacyTranscriptLookup && seg.allowsWordLookup,
                onWordTap: { word in openWord(word, context: seg.text) }
            )
        }
        .padding(.vertical, 10).padding(.horizontal, 12)
        .background(isActive ? PlayerPalette.noteFill : Color.clear)
        .overlay(alignment: .leading) {
            if isActive {
                Capsule().fill(Theme.kitPeach).frame(width: 3).padding(.vertical, 8)
            }
        }
        .clipShape(.rect(cornerRadius: PlayerLayout.rowRadius, style: .continuous))
        .contentShape(Rectangle())
        .onTapGesture { jumpTo(seg, index: index) }
        .reducedMotionAnimation(.easeInOut(duration: 0.25), value: isActive)
        .accessibilityHint("Plays from \(timeLabel(seg.start))")
        .accessibilityAction(named: Text("Play from here")) { jumpTo(seg, index: index) }
    }

    private var transcriptLoading: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 8) {
                ProgressView().controlSize(.small).tint(Theme.kitPeach).accessibilityHidden(true)
                Text("Loading the transcript…")
                    .kitSans(13, weight: .medium).foregroundStyle(PlayerPalette.dimText)
                Spacer()
            }
            .padding(.bottom, 2)
            ForEach(0..<7, id: \.self) { i in
                HStack(alignment: .top, spacing: 12) {
                    SkeletonBlock(width: 34, height: 11, cornerRadius: 4, dark: true)
                        .padding(.top, 3)
                    VStack(alignment: .leading, spacing: 7) {
                        SkeletonBlock(height: 12, cornerRadius: 6, dark: true)
                        SkeletonBlock(width: lineWidth(for: i), height: 12, cornerRadius: 6, dark: true)
                    }
                }
            }
            .accessibilityHidden(true)
            Spacer()
        }
        .padding(.horizontal, PlayerLayout.margin).padding(.top, 16)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    private func lineWidth(for index: Int) -> CGFloat {
        let fractions: [CGFloat] = [0.62, 0.78, 0.5, 0.7, 0.45, 0.66, 0.55]
        return 240 * fractions[index % fractions.count]
    }

    /// One explicit, learner-facing transcript state: what happened, what to do,
    /// and a retry only when a retry could help.
    private func transcriptNotice(title: String, message: String, icon: String, retry: (() -> Void)?) -> some View {
        VStack(spacing: 14) {
            Image(systemName: icon).scaledFont(26, weight: .medium).foregroundStyle(Theme.kitPeach)
                .frame(width: 68, height: 68)
                .background(PlayerPalette.noteFill, in: Circle())
                .accessibilityHidden(true)
            VStack(spacing: 6) {
                Text(title).kitDisplay(22).foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                Text(message)
                    .kitSans(14).foregroundStyle(PlayerPalette.dimText)
                    .multilineTextAlignment(.center).lineSpacing(2).padding(.horizontal, 44)
            }
            if let retry {
                Button {
                    Haptics.tap()
                    retry()
                } label: {
                    Label("Try again", systemImage: "arrow.clockwise")
                }
                .buttonStyle(KitFilledButtonStyle(fill: Theme.kitMenuPaper, text: Theme.kitForest))
                .padding(.top, 4)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func icon(for failure: MediaServiceFailure) -> String {
        switch failure {
        case .noKey: return "key.slash"
        case .offline: return "wifi.slash"
        case .serviceError: return "exclamationmark.triangle"
        }
    }

    // MARK: - Fullscreen

    /// The player refused the video: Okiri's own unavailable state replaces YouTube's
    /// page (never shown), the video is remembered as unplayable and reported once.
    private func videoUnavailable(_ failure: PlaybackFailure) {
        isFullscreen = false
        controller.pause()
        store.recordUnplayable(itemId: "yt:\(failure.videoId)", videoId: failure.videoId, code: failure.code,
                               surface: .watch, preloaded: nil, language: store.currentTargetLanguage.code)
    }

    /// "Next video": the caller's next one, or back to where Watch was opened from.
    private func nextVideo() {
        Haptics.tap()
        if let onNextVideo {
            onNextVideo()
        } else {
            dismiss()
        }
    }

    private func enterFullscreen() {
        Haptics.select()
        OrientationLock.lockLandscape()
        withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { isFullscreen = true }
    }

    private func exitFullscreen() {
        Haptics.tap()
        OrientationLock.lockPortrait()
        withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { isFullscreen = false }
    }

    // MARK: - Logic

    /// The caption fetch is bounded by `Tuning.transcriptTotalTimeout` inside the
    /// service. English captions are shown as soon as they arrive and translated
    /// in place under their own budget (`Tuning.transcriptTranslationTimeout`);
    /// leaving the screen cancels the `.task`, which stops the pass. A retry is
    /// a new `attempt`, which re-runs the `.task`. Coming back from fullscreen is
    /// NOT a new attempt: `loadRunFor` keeps the transcript that is already here
    /// (talkmedia-4-2), and only the line highlight is re-synced to the player.
    private func loadTranscript() async {
        let request = transcriptLoadKey
        guard loadRunFor != request else {
            updateActiveIndex(for: controller.currentTime)
            // A translation pass the learner interrupted (by going fullscreen)
            // left lines in English; pick it up where it stopped rather than
            // leaving the panel on "translating" for good.
            if transcript.coverage.isTranslating { await runTranslationPass() }
            return
        }
        transcript = .loading
        activeIndex = -1
        let result: TranscriptResult
        if let track = request.reviewedDisplayTrack {
            result = TranscriptCapture.approvedDisplayTranscript(track, itemID: contextualItemID,
                                                                 targetLanguageCode: request.language)
        } else if request.reviewedOnly {
            result = .noCaptions
        } else if let reviewedTranscript {
            result = TranscriptCapture.approvedWatchTranscript(reviewedTranscript, source: contextualSource,
                                                               itemID: contextualItemID,
                                                               targetLanguageCode: request.language)
        } else {
            result = await TranscriptService.fetch(videoId: video.videoId, language: store.currentTargetLanguage)
        }
        // A canceled fetch or a superseded selection source cannot replace current captions.
        guard !Task.isCancelled, request == transcriptLoadKey else { return }
        loadRunFor = request
        switch result {
        case .segments(let lines, let language, let origin):
            guard !lines.isEmpty else { transcript = .noCaptions; return }
            if scriptSurface == nil, let contextualItemID, let locator = video.reviewedScriptLocator,
               let surface = locator.watchSurface(itemID: contextualItemID, asset: video.videoId, segments: lines,
                                                  origin: origin, access: store.personalLibraryAccess) {
                store.setReviewedScriptSurface(surface, for: surface.route)
                loadRunFor = transcriptLoadKey
            }
            switch language {
            case .target:
                transcript = .loaded(lines, coverage: .french, origin: origin)
            case .english:
                transcript = .loaded(lines, coverage: .translating(done: 0, total: lines.count), origin: origin)
                updateActiveIndex(for: controller.currentTime)
                await runTranslationPass()
            }
        case .noCaptions: transcript = .noCaptions
        case .unavailable(let failure): transcript = .unavailable(failure)
        }
        updateActiveIndex(for: controller.currentTime)
    }

    /// The "couldn't load" notice: nothing was fetched, so fetch it all again.
    private func retryTranscript() {
        attempt += 1
    }

    /// The coverage footnote's "Try again": the captions are already here and
    /// some lines are already French, so only the lines still in English are
    /// translated. Refetching would throw the transcript (and the learner's
    /// place in it) away to redo work that succeeded (talkmedia-2-3).
    private func retryTranslation() {
        translationAttempt += 1
    }

    private func translateRemainingLines() async {
        guard translationAttempt > 0, translationAttempt != translationRunFor else { return }
        translationRunFor = translationAttempt
        await runTranslationPass()
    }

    /// Translate the lines still in English, streaming each batch into the panel.
    /// Shared by the first pass, the footnote's "Try again" and the resume after
    /// an interrupted pass, so all three stream the same way and none of them
    /// refetches captions that already arrived.
    private func runTranslationPass() async {
        let request = transcriptLoadKey
        let lines = segments
        guard lines.contains(where: { $0.language == .english }) else { return }
        let origin = transcript.origin
        transcript = .loaded(lines, coverage: .of(lines, finished: false, stop: nil), origin: origin)
        for await progress in TranscriptService.translateToTarget(lines, language: store.currentTargetLanguage) {
            guard !Task.isCancelled, request == transcriptLoadKey else { return }
            transcript = .loaded(progress.segments, coverage: progress.coverage, origin: origin)
        }
    }

    private func updateActiveIndex(for time: Double) {
        guard !segments.isEmpty else { return }
        let newIndex = TranscriptText.activeIndex(in: segments, at: time)
        if newIndex != activeIndex { activeIndex = newIndex }
    }

    private func jumpTo(_ seg: TranscriptSegment, index: Int) {
        Haptics.tap()
        controller.seek(to: seg.start)
        activeIndex = index
        cancelFollowPill()
    }

    private func openSelection(_ selection: ContextualCaptureSelection) {
        reviewedSelectionTask?.cancel()
        if let route = selection.reviewedRoute, let cue = selection.spans.first?.reviewedReference,
           store.reviewedScriptSurface(for: route)?.locator != nil {
            reviewedSelectionTask = Task { @MainActor in
                let current = await store.loadReviewedScriptSurface(for: route, onlyCue: cue)
                guard current, !Task.isCancelled else { return }
                showSelection(selection)
            }
        } else {
            showSelection(selection)
        }
    }

    private func showSelection(_ selection: ContextualCaptureSelection) {
        guard selectableTranscript?.validates(selection) == true else { return }
        if controller.isPlaying { controller.pause() }
        Haptics.select()
        selectedWord = SelectedWord(word: selection.surfaceForm,
                                    context: selection.spans.map(\.sourceText).joined(separator: " "),
                                    origin: transcript.origin, selection: selection,
                                    captureAccess: store.libraryAccess(in: selection.scope))
    }

    private func openWord(_ raw: String, context: String) {
        let clean = raw.trimmingCharacters(in: CharacterSet(charactersIn: ".,;:!?\"'()«»…-"))
            .trimmingCharacters(in: .whitespaces)
        // A number is text, not a word: no lookup, no pause (talkmedia-11-6).
        guard clean.count >= 2, TranscriptCapture.isLookupable(clean) else { return }
        if controller.isPlaying { controller.pause() }
        Haptics.select()
        selectedWord = SelectedWord(word: clean, context: context, origin: transcript.origin)
    }

    /// The store did the saving (factory + dedupe); the view only remembers the
    /// headword so the transcript can highlight it.
    private func noteSaved(_ outcome: CaptureOutcome) {
        switch outcome {
        case .saved(let gap), .duplicate(let gap):
            savedWords.insert(AppStore.captureKey(gap.frenchWord))
        case .rejected:
            break
        }
    }

    // MARK: - Follow-along

    private func beginUserScroll() {
        userScrolling = true
        if !showFollowPill { withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { showFollowPill = true } }
        scrollResumeWork?.cancel()
        let reduce = reduceMotion
        let work = DispatchWorkItem {
            userScrolling = false
            withAnimation(Theme.motion(.default, reduceMotion: reduce)) { showFollowPill = false }
        }
        scrollResumeWork = work
        DispatchQueue.main.asyncAfter(deadline: .now() + Tuning.watchFollowAlongResumeSeconds, execute: work)
    }

    private func followAlong() {
        Haptics.tap()
        cancelFollowPill()
    }

    private func cancelFollowPill() {
        scrollResumeWork?.cancel()
        userScrolling = false
        withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { showFollowPill = false }
    }

    // MARK: - Helpers

    private func timeLabel(_ seconds: Double) -> String {
        guard seconds.isFinite, seconds >= 0 else { return "0:00" }
        let total = Int(seconds)
        return String(format: "%d:%02d", total / 60, total % 60)
    }
}

// MARK: - Fullscreen cinema view

/// Edge-to-edge landscape canvas. The same player fills the frame; the current
/// transcript line floats as a subtitle; the app's own controls auto-hide.
private struct FullscreenPlayerView: View {
    let controller: YouTubePlayerController
    let title: String
    /// The video's channel, shown before the title in the slim top row.
    let channel: String
    let activeSegmentValue: TranscriptSegment?
    let lookupEnabled: Bool
    /// Provenance of the transcript on screen, carried into every capture made
    /// from the floating subtitle (talkmedia-7-1).
    let origin: TranscriptOrigin
    let savedKeys: Set<String>
    @Binding var speedIndex: Int
    let speeds: [Double]
    let onSaved: (CaptureOutcome) -> Void
    let onExit: () -> Void

    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var controlsVisible = true
    @State private var hideWork: DispatchWorkItem? = nil
    @State private var selectedWord: WatchPlayerView.SelectedWord? = nil

    init(
        controller: YouTubePlayerController,
        title: String,
        channel: String,
        activeSegment: TranscriptSegment?,
        lookupEnabled: Bool,
        origin: TranscriptOrigin,
        savedKeys: Set<String>,
        speedIndex: Binding<Int>,
        speeds: [Double],
        onSaved: @escaping (CaptureOutcome) -> Void,
        onExit: @escaping () -> Void
    ) {
        self.controller = controller
        self.title = title
        self.channel = channel
        self.activeSegmentValue = activeSegment
        self.lookupEnabled = lookupEnabled
        self.origin = origin
        self.savedKeys = savedKeys
        self._speedIndex = speedIndex
        self.speeds = speeds
        self.onSaved = onSaved
        self.onExit = onExit
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            YouTubeEmbedView(controller: controller, attachmentToken: "fullscreen")
                .aspectRatio(16.0 / 9.0, contentMode: .fit)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .ignoresSafeArea()
                .accessibilityElement()
                .accessibilityLabel("Video: \(title)")

            // Tap layer to toggle controls — kept BELOW the subtitle so word
            // taps reach the subtitle; empty regions still toggle controls.
            Color.clear
                .contentShape(Rectangle())
                .onTapGesture { toggleControls() }
                .videoSpeedScrub(controller)   // wave 4: scrub sideways for speed
                .accessibilityLabel(controlsVisible ? "Hide controls" : "Show controls")
                .accessibilityAddTraits(.isButton)

            // Subtitle sits above the tap layer so its words stay interactive.
            subtitleLayer

            if controlsVisible {
                controlsOverlay
                    .transition(.opacity)
            } else {
                hiddenProgressLine
            }
        }
        .statusBarHidden(true)
        .onAppear { scheduleHide() }
        .onDisappear { hideWork?.cancel() }
        .sheet(item: $selectedWord) { sel in
            WordCaptureSheet(
                word: sel.word,
                context: sel.context,
                origin: sel.origin,
                accent: Theme.primary,
                onSaved: onSaved
            )
            .presentationDetents([.medium, .large])
            .environment(store)
        }
    }

    private func openWord(_ raw: String, context: String) {
        let clean = raw.trimmingCharacters(in: CharacterSet(charactersIn: ".,;:!?\"'()«»…-"))
            .trimmingCharacters(in: .whitespaces)
        // A number is text, not a word: no lookup, no pause (talkmedia-11-6).
        guard clean.count >= 2, TranscriptCapture.isLookupable(clean) else { return }
        if controller.isPlaying { controller.pause() }
        Haptics.select()
        selectedWord = WatchPlayerView.SelectedWord(word: clean, context: context, origin: origin)
    }

    /// The spoken line, large, over the lower part of the picture; it rises above the controls.
    private var subtitleLayer: some View {
        VStack {
            Spacer()
            if let seg = activeSegmentValue {
                FloatingSubtitle(
                    text: seg.text,
                    savedKeys: savedKeys,
                    fontSize: PlayerLayout.landscapeLineSize,
                    lookupEnabled: lookupEnabled && seg.allowsWordLookup,
                    onWordTap: { word in openWord(word, context: seg.text) }
                )
                .padding(.horizontal, 80)
                .padding(.bottom, controlsVisible ? PlayerLayout.landscapeLineLift : PlayerLayout.landscapeLineRest)
                .reducedMotionAnimation(.easeInOut(duration: 0.25), value: controlsVisible)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    /// Slim progress line pinned to the bottom while the controls are hidden.
    private var hiddenProgressLine: some View {
        VStack {
            Spacer()
            GeometryReader { geo in
                let ratio = controller.duration > 0 ? controller.currentTime / controller.duration : 0
                ZStack(alignment: .leading) {
                    Rectangle().fill(Color.white.opacity(0.18)).frame(height: 3)
                    Rectangle().fill(Color.white).frame(width: geo.size.width * min(1, max(0, ratio)), height: 3)
                }
            }
            .frame(height: 3)
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
        .accessibilityHidden(true)
        .transition(.opacity)
    }

    /// The kit's landscape scrim: dark at the top for the slim row, clear across the middle,
    /// deep at the bottom for the line and the controls (kit mockup PlayerLandscape).
    private var controlsScrim: some View {
        LinearGradient(
            stops: [.init(color: PlayerPalette.scrim.opacity(0.45), location: 0),
                    .init(color: PlayerPalette.scrim.opacity(0), location: 0.24),
                    .init(color: PlayerPalette.scrim.opacity(0), location: 0.48),
                    .init(color: PlayerPalette.scrim.opacity(0.78), location: 1)],
            startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }

    private var controlsOverlay: some View {
        VStack(spacing: 0) {
            topRow
            Spacer()
            bottomControls
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background { controlsScrim }
        .onTapGesture { scheduleHide() }
    }

    /// Back (leaves fullscreen), the channel, and the title.
    private var topRow: some View {
        HStack(spacing: 10) {
            Button { onExit() } label: {
                Image(systemName: "chevron.left")
                    .scaledFont(18, weight: .semibold)
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Exit fullscreen")
            if !channel.isEmpty {
                Text(channel).kitSans(14, weight: .semibold).foregroundStyle(.white).lineLimit(1)
            }
            Text(title).kitSans(13).foregroundStyle(Theme.kitMenuPaper.opacity(0.85)).lineLimit(1)
                .accessibilityAddTraits(.isHeader)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, PlayerLayout.landscapeMargin).padding(.top, 10)
    }

    /// The hairline scrubber, then play, time and speed in one row.
    private var bottomControls: some View {
        VStack(spacing: 4) {
            PlayerScrubber(controller: controller, tint: .white)
            PlayerButtons(controller: controller, speedIndex: $speedIndex, speeds: speeds, tint: Theme.kitMenuPaper,
                          playSize: PlayerLayout.fullscreenPlaySize, showsTime: true)
        }
        .padding(.horizontal, PlayerLayout.landscapeMargin).padding(.bottom, 8)
    }

    private func toggleControls() {
        withAnimation(Theme.motion(.easeInOut(duration: 0.25), reduceMotion: reduceMotion)) { controlsVisible.toggle() }
        if controlsVisible { scheduleHide() }
    }

    private func scheduleHide() {
        hideWork?.cancel()
        let reduce = reduceMotion
        let work = DispatchWorkItem {
            withAnimation(Theme.motion(.easeInOut(duration: 0.3), reduceMotion: reduce)) { controlsVisible = false }
        }
        hideWork = work
        DispatchQueue.main.asyncAfter(deadline: .now() + Tuning.watchControlsAutoHideSeconds, execute: work)
    }

    private func timeLabel(_ seconds: Double) -> String {
        guard seconds.isFinite, seconds >= 0 else { return "0:00" }
        let total = Int(seconds)
        return String(format: "%d:%02d", total / 60, total % 60)
    }
}

// MARK: - Orientation control

enum OrientationLock {
    static func lockLandscape() { request(.landscapeRight) }
    static func lockPortrait() { request(.portrait) }

    private static func request(_ orientation: UIInterfaceOrientationMask) {
        guard let scene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first(where: { $0.activationState == .foregroundActive }) else { return }
        let prefs = UIWindowScene.GeometryPreferences.iOS(interfaceOrientations: orientation)
        scene.requestGeometryUpdate(prefs) { _ in }
        scene.keyWindow?.rootViewController?.setNeedsUpdateOfSupportedInterfaceOrientations()
    }
}

// MARK: - Shared native controls

/// Draggable progress bar that scrubs the shared player.
private struct PlayerScrubber: View {
    let controller: YouTubePlayerController
    let tint: Color

    private var start: Double { controller.watchWindow?.start ?? 0 }
    private var length: Double { controller.watchWindow?.duration ?? controller.duration }
    private var fraction: Double { length > 0 ? min(1, max(0, (controller.currentTime - start) / length)) : 0 }

    var body: some View {
        GeometryReader { geo in
            let ratio = fraction
            // The kit's hairline progress: a light fill on a translucent track, with a small thumb.
            ZStack(alignment: .leading) {
                Capsule().fill(Color.white.opacity(0.36)).frame(height: 3)
                Capsule().fill(tint).frame(width: geo.size.width * min(1, max(0, ratio)), height: 3)
                Circle().fill(tint).frame(width: 11, height: 11)
                    .offset(x: geo.size.width * min(1, max(0, ratio)) - 5.5)
                    .shadow(color: PlayerPalette.scrim.opacity(0.35), radius: 2.5, y: 1)
            }
            .frame(height: 14)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        guard length > 0, geo.size.width > 0 else { return }
                        let r = max(0, min(1, value.location.x / geo.size.width))
                        controller.currentTime = start + r * length
                    }
                    .onEnded { value in
                        guard length > 0, geo.size.width > 0 else { return }
                        let r = max(0, min(1, value.location.x / geo.size.width))
                        controller.seek(to: start + r * length)
                        Haptics.tap()
                    }
            )
        }
        .frame(height: 14)
        .accessibilityElement()
        .accessibilityLabel("Playback position")
        .accessibilityValue("\(Int(fraction * 100)) percent")
        .accessibilityAdjustableAction { direction in
            let step = Tuning.watchSeekStepSeconds
            switch direction {
            case .increment: controller.seek(to: controller.currentTime + step)
            case .decrement: controller.seek(to: max(0, controller.currentTime - step))
            @unknown default: break
            }
        }
    }
}

/// Skip-back / play-pause / skip-forward with a playback-speed pill, in the kit's look on the
/// dark ground: bare white glyphs, a paper play disc, an outlined speed pill. Portrait spreads
/// them across the row; the landscape bar (`showsTime`) packs them left with the time beside
/// them and the speed at the trailing end (kit mockup PlayerLandscape).
private struct PlayerButtons: View {
    @Environment(AppStore.self) private var store
    let controller: YouTubePlayerController
    @Binding var speedIndex: Int
    let speeds: [Double]
    /// The play disc's fill.
    let tint: Color
    var playSize: CGFloat = 60
    /// The landscape bar: the elapsed and total time sit beside the transport buttons.
    var showsTime: Bool = false
    /// The play circle is chrome around a glyph that scales with Dynamic Type,
    /// so the circle grows with it and the glyph never spills out.
    @ScaledMetric(relativeTo: .title2) private var controlScale: CGFloat = 1

    private var scaledPlaySize: CGFloat { playSize * controlScale }
    private var step: Double { Tuning.watchSeekStepSeconds }
    private var stepLabel: String { "\(Int(step)) seconds" }

    var body: some View {
        if showsTime {
            barRow
        } else {
            spreadRow
        }
    }

    private var spreadRow: some View {
        HStack(spacing: 4) {
            backButton.frame(maxWidth: .infinity)
            playButton.frame(maxWidth: .infinity)
            forwardButton.frame(maxWidth: .infinity)
            speedButton
        }
    }

    private var barRow: some View {
        HStack(spacing: 4) {
            backButton
            playButton
            forwardButton
            timeText.padding(.leading, 8)
            Spacer(minLength: 8)
            speedButton
        }
    }

    private var backButton: some View {
        Button { Haptics.tap(); controller.seek(to: max(0, controller.currentTime - step)) } label: {
            Image(systemName: "gobackward.\(Int(step))").font(.title2).foregroundStyle(.white)
                .frame(minWidth: 44, minHeight: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Back \(stepLabel)")
    }

    private var playButton: some View {
        Button { Haptics.select(); controller.togglePlay() } label: {
            Image(systemName: controller.isPlaying ? "pause.fill" : "play.fill")
                .scaledFont(playSize * 0.4).foregroundStyle(Theme.kitForest)
                .frame(width: scaledPlaySize, height: scaledPlaySize)
                .background(tint, in: Circle())
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(controller.isPlaying ? "Pause" : "Play")
    }

    private var forwardButton: some View {
        Button { Haptics.tap(); controller.seek(to: controller.currentTime + step) } label: {
            Image(systemName: "goforward.\(Int(step))").font(.title2).foregroundStyle(.white)
                .frame(minWidth: 44, minHeight: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Forward \(stepLabel)")
    }

    private var speedButton: some View {
        Button { cycleSpeed() } label: {
            Text(speedLabel).kitSans(13, weight: .semibold).foregroundStyle(.white)
                .minimumScaleFactor(0.7)
                .padding(.horizontal, 10)
                .frame(minWidth: 44, minHeight: PlayerLayout.pillHeight)
                .overlay(RoundedRectangle(cornerRadius: PlayerLayout.pillRadius, style: .continuous)
                    .strokeBorder(PlayerPalette.outline, lineWidth: 1))
                .frame(minWidth: 44, minHeight: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Playback speed \(speedLabel)")
        .accessibilityHint("Cycles to the next speed")
    }

    private var timeText: some View {
        Text(verbatim: "\(timeLabel(controller.currentTime)) / \(timeLabel(controller.duration))")
            .monospacedDigit()
            .kitSans(12, weight: .semibold)
            .foregroundStyle(.white)
            .lineLimit(1)
            .accessibilityLabel("\(timeLabel(controller.currentTime)) of \(timeLabel(controller.duration))")
    }

    private func timeLabel(_ seconds: Double) -> String {
        guard seconds.isFinite, seconds >= 0 else { return "0:00" }
        let total = Int(seconds)
        return String(format: "%d:%02d", total / 60, total % 60)
    }

    private func cycleSpeed() {
        Haptics.tap()
        // Wave 4: the pill follows the player's real rate (a sideways scrub may have set one off the list).
        let next = VideoSpeedScrub.next(after: controller.playbackRate, in: speeds)
        speedIndex = speeds.firstIndex(of: next) ?? speedIndex
        controller.setRate(next)
        VideoSpeedStore.shared.remember(next, language: store.currentTargetLanguage, level: store.learnerLevel)
    }

    private var speedLabel: String { VideoSpeedScrub.label(controller.playbackRate) }
}

// MARK: - Floating subtitle

/// The spoken line set large over the lower part of the picture (kit mockup PlayerLandscape):
/// white words with a soft shadow, no panel. Words stay tappable for lookup (French lines
/// only — an English line is shown but not looked up).
private struct FloatingSubtitle: View {
    let text: String
    let savedKeys: Set<String>
    var fontSize: CGFloat = 30
    var lookupEnabled: Bool = true
    let onWordTap: (String) -> Void

    var body: some View {
        FlowWords(
            text: text,
            isActive: true,
            savedKeys: savedKeys,
            fontSize: fontSize,
            baseColor: .white,
            activeColor: .white,
            alignment: .center,
            lookupEnabled: lookupEnabled,
            onWordTap: onWordTap
        )
        .shadow(color: PlayerPalette.scrim.opacity(0.7), radius: 6, y: 1)
        .frame(maxWidth: 660)
    }
}

// MARK: - Flowing tappable words

/// Lays out a transcript line as individually tappable words that wrap onto
/// multiple lines. Active line is brighter; saved words get an accent pill.
/// With `lookupEnabled` false (an English line) the words are plain text: no
/// tap, no button trait, so an English word never opens a French lookup.
private struct FlowWords: View {
    let text: String
    let isActive: Bool
    /// `AppStore.captureKey` spellings to highlight as saved (talkmedia-11-1).
    let savedKeys: Set<String>
    var fontSize: CGFloat = 16
    var baseColor: Color = .white.opacity(0.72)
    var activeColor: Color = .white
    var alignment: HorizontalAlignment = .leading
    var lookupEnabled: Bool = true
    /// Called with the tapped word's headword (`TranscriptCapture.headword`).
    let onWordTap: (String) -> Void

    private var tokens: [String] {
        TranscriptCapture.tokens(of: text)
    }

    var body: some View {
        FlowLayout(spacing: 4, lineSpacing: 6) {
            ForEach(Array(tokens.enumerated()), id: \.offset) { index, token in
                // The word as the deck keeps it — elision and a sentence-opening
                // capital off, the reader's rule — so a tap saves "école", never
                // "l'école", and the highlight finds it either way (talkmedia-10-4).
                let headword = TranscriptCapture.headword(tokenAt: index, in: text)
                // A number ("2024") is shown but never offered: it has no letter
                // to look up, and the save button could only refuse it (talkmedia-11-6).
                let lookupable = lookupEnabled && TranscriptCapture.isLookupable(headword)
                let saved = lookupable && TranscriptCapture.isHighlighted(headword, savedKeys: savedKeys)
                // A saved word carries the kit's peach underline (mockups PlayerWide / PlayerLandscape).
                Text(token)
                    .underline(saved, color: Theme.kitPeach)
                    .kitSans(fontSize, weight: isActive ? .semibold : .regular, tight: fontSize >= 24)
                    .foregroundStyle(isActive ? activeColor : baseColor)
                    .contentShape(Rectangle())
                    .onTapGesture { if lookupable { onWordTap(headword) } }
                    .accessibilityAddTraits(lookupable ? .isButton : [])
                    .accessibilityHint(lookupable ? (saved ? HomeCopy.savedToMyWords : "Look up this word") : "")
            }
        }
        .frame(maxWidth: .infinity, alignment: alignment == .center ? .center : .leading)
    }
}

// MARK: - Word capture sheet

/// A word tapped in the transcript: its gloss (loading is bounded, failures are
/// explicit) and the shared Save-to-deck button, which asks the store to build
/// and dedupe the gap (E7 / E26). Related words push further cards. Shared
/// with the For You feed's subtitles.
struct WordCaptureSheet: View {
    let word: String
    let context: String
    /// Where the transcript line came from — only the video's own French may be
    /// quoted on the card as the sentence the word was met in (talkmedia-7-1).
    let origin: TranscriptOrigin
    let accent: Color
    let onSaved: (CaptureOutcome) -> Void
    var selection: ContextualCaptureSelection? = nil
    var captureAccess: LibraryAccess? = nil
    var reviewedGloss: ReviewedCaptureGloss? = nil

    @Environment(AppStore.self) private var store
    @State private var reportedLookup = false
    @State private var legacyLookup: LookupState = .loading

    private struct SavedPractice: Identifiable {
        let id = UUID()
        let item: FeedItem
        let model: FeedModel
    }
    @State private var practiceAccess: LibraryAccess?
    @State private var practice: SavedPractice?

    private var currentReviewedGloss: ReviewedCaptureGloss? {
        guard let selection else { return nil }
        return store.reviewedContextualGloss(for: selection, access: captureAccess, reviewed: reviewedGloss)
    }

    private var lookup: LookupState {
        guard selection != nil else { return legacyLookup }
        return currentReviewedGloss.map { .loaded($0.gloss) } ?? .failed(.notConfigured)
    }
    @State private var attempt = 0
    @State private var path: [WordRoute] = []
    /// Term links push a word page only for a plain lookup, never for a reviewed
    /// selection (no closure ternary in the view: it crashes Xcode's type checker).
    private var termTapAction: ((String) -> Void)? {
        guard selection == nil else { return nil }
        return { term in path.append(WordRoute(term: term, context: "")) }
    }

    /// Saved under the word's own key, or under an article form the deck holds
    /// with the same meaning: "eau" is the deck's "l'eau" — the read-10-5 rule,
    /// which Watch never applied (talkmedia-11-1, read-11-5).
    private var alreadySaved: Bool {
        if selection != nil { return draft.map { store.isCaptureSaved($0) } ?? false }
        return store.hasGap(forWord: word)
            || TranscriptCapture.isAlreadySaved(word, gloss: lookup.gloss,
                                                savedMeanings: store.savedHeadwordMeanings())
    }

    private var draft: CaptureDraft? {
        if let selection {
            guard let captureAccess, store.canSaveContextualSelection(selection, access: captureAccess) else { return nil }
            switch lookup {
            case .loading: return nil
            case .loaded(let gloss):
                return CaptureBuilder.contextualDraft(selection: selection, access: captureAccess,
                    sourceType: .listening, sourceTab: TranscriptCapture.sourceTab,
                    lookup: .gloss(gloss), reviewed: currentReviewedGloss)
            case .failed(let failure):
                return CaptureBuilder.contextualDraft(selection: selection, access: captureAccess,
                    sourceType: .listening, sourceTab: TranscriptCapture.sourceTab, lookup: .unavailable(failure))
            }
        }
        switch lookup {
        case .loading:
            return nil
        case .loaded(let g):
            return TranscriptCapture.draft(gloss: g, context: context, origin: origin)
        case .failed:
            return TranscriptCapture.draft(word: word, context: context, origin: origin)
        }
    }

    private var displayedWord: String { selection?.surfaceForm ?? word }
    private var displayedContext: String { selection?.spans.map(\.sourceText).joined(separator: "\n") ?? context }

    var body: some View {
        NavigationStack(path: $path) {
            rootCard
                .navigationDestination(for: WordRoute.self) { route in
                    TranslationCardView(
                        route: route,
                        accent: accent,
                        sourceType: .listening,
                        sourceTab: "watch",
                        onPush: { path.append($0) }
                    )
                }
        }
        .onAppear {
            if practiceAccess == nil { practiceAccess = captureAccess ?? store.personalLibraryAccess }
        }
        // A tap can fail or show a sign-in prompt. Count only a displayed meaning, once per sheet.
        .onChange(of: lookup.gloss != nil, initial: true) { _, shown in
            guard shown, !reportedLookup else { return }
            reportedLookup = true
            store.telemetry.record(TelemetryRecord(name: .lookupShown, properties: [:]))
        }
        .sheet(item: $practice) { drill in
            NavigationStack {
                Group {
                    if drill.model.isCurrentActivation {
                        FeedMicroLessonCard(item: drill.item, model: drill.model,
                                            insets: .init(top: 16, bottom: 0, safeBottom: 0),
                                            onDoubleTap: {}, onAnswer: { index, option in
                            _ = drill.model.answerMicroLesson(drill.item, itemIndex: index, optionIndex: option)
                        }, canProgress: true, advanceFeed: { practice = nil })
                    } else {
                        Text("This practice is no longer available.")
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) { Button("Close") { practice = nil } }
                }
            }
            .environment(store)
        }
    }

    @ViewBuilder private var practiceButton: some View {
        if let draft, let access = practiceAccess,
           let item = store.savedPracticeCard(for: draft, access: access) {
            Button {
                guard access == store.personalLibraryAccess else { return }
                NaturalVoice.shared.stop()
                practice = SavedPractice(item: item, model: FeedModel(store: store))
            } label: {
                Label("Practice now", systemImage: "rectangle.stack")
            }
            .buttonStyle(KitOutlineButtonStyle(tint: Theme.kitForest))
            .accessibilityHint("Opens three questions starting with this card.")
        }
    }

    /// The kit word card (mockup PlayerWord): on menu paper in the light scheme, the grammar line,
    /// the headword in serif with its speaker, "Here it means", "Also", an example, then Save.
    /// Pushed word pages (`TranslationCardView`) keep their own look.
    private var rootCard: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                sheetHeader
                lookupSection
                contextNote
                actionRow
                practiceButton
            }
            .padding(.horizontal, KitMetrics.pageMargin).padding(.top, 22).padding(.bottom, 28)
        }
        .background(Theme.kitMenuPaper)
        .environment(\.colorScheme, .light)
        .toolbar(.hidden, for: .navigationBar)
        // Closing the sheet silences whatever it was speaking (talkmedia-3-4).
        .onDisappear { NaturalVoice.shared.stop() }
        .task(id: attempt) {
            guard selection == nil else { return }
            legacyLookup = .loading
            let result = await TranslationService.lookup(term: word, context: context, interactive: true)
            legacyLookup = LookupState(result)
            // The service is reachable: resolve captures saved offline while here (EM-4).
            if result.gloss != nil {
                await store.resolvePendingTranslations(using: TranslationService.lookup(term:context:))
            }
        }
    }

    // MARK: Header

    /// Part of speech, gender, article and register from the gloss, when it has any.
    private var grammarLine: String? {
        guard let g = lookup.gloss else { return nil }
        let parts = [g.partOfSpeech, g.gender, g.article, g.register].filter { !$0.isEmpty }
        if parts.isEmpty { return nil }
        return parts.joined(separator: " · ")
    }

    private var sheetHeader: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                if let grammarLine {
                    Text(grammarLine).kitSans(12, weight: .semibold).foregroundStyle(Theme.kitAmberText)
                }
                Text(displayedWord).kitDisplay(40).foregroundStyle(Theme.kitForest)
                    .fixedSize(horizontal: false, vertical: true)
                if let pronunciation = lookup.gloss?.pronunciation, !pronunciation.isEmpty {
                    Text(pronunciation).kitSans(14).foregroundStyle(Theme.kitSoft)
                        .fixedSize(horizontal: false, vertical: true)
                        .accessibilityLabel("Pronounced \(pronunciation)")
                }
                if let selection, let reading = store.reviewedScriptReading(for: selection) {
                    Text(reading).kitSans(15).foregroundStyle(Theme.kitSoft)
                }
            }
            Spacer(minLength: 0)
            if selection == nil {
                listenButton
            }
        }
    }

    private var listenButton: some View {
        Button { Haptics.tap(); NaturalVoice.shared.speak(word, surface: .wordTap) } label: {
            squareIcon("speaker.wave.2.fill")
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Listen")
    }

    private var slowListenButton: some View {
        Button { Haptics.tap(); NaturalVoice.shared.speak(word, rate: Tuning.slowVoiceRate, surface: .wordTap) } label: {
            squareIcon("tortoise.fill")
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Listen slowly")
    }

    /// A kit secondary control on paper: a hairline square with an ink glyph.
    private func squareIcon(_ systemImage: String) -> some View {
        Image(systemName: systemImage)
            .scaledFont(18, weight: .semibold)
            .foregroundStyle(Theme.kitForest)
            .frame(width: PlayerLayout.sheetSquare, height: PlayerLayout.sheetSquare)
            .overlay(RoundedRectangle(cornerRadius: PlayerLayout.controlRadius, style: .continuous)
                .strokeBorder(Theme.kitBorder, lineWidth: 1))
            .contentShape(RoundedRectangle(cornerRadius: PlayerLayout.controlRadius, style: .continuous))
    }

    // MARK: Lookup states

    @ViewBuilder
    private var lookupSection: some View {
        switch lookup {
        case .loading:
            lookupLoading
        case .loaded(let g):
            glossDetail(g)
        case .failed(let failure):
            if selection != nil {
                Text("A reviewed meaning is unavailable.").kitSans(13).foregroundStyle(Theme.kitSoft)
            } else if failure == .notConfigured, store.guestAccess(on: .video).asksToSignIn {
                // Opened from a video: a guest gets the quiet sign-in line (the YouTube rule).
                guestSignInNote
            } else {
                lookupFailure(failure)
            }
        }
    }

    /// A guest's lookup was never sent (no session): the sign-in line in the sheet's paper, with no
    /// button and nothing presented over the video (`GuestSignInCard` on a video surface).
    private var guestSignInNote: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: "person.crop.circle.badge.plus").kitSans(14, weight: .semibold)
                    .foregroundStyle(Theme.kitTeal)
                    .accessibilityHidden(true)
                Text(GuestAccessCopy.title(.tapToLearn)).kitSans(15, weight: .semibold).foregroundStyle(Theme.kitInk)
            }
            Text(GuestAccessCopy.hint(.tapToLearn)).kitSans(13).foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.kitSand, in: RoundedRectangle(cornerRadius: PlayerLayout.sheetNoteRadius, style: .continuous))
    }

    /// Bounded by `Tuning.glossTimeoutSeconds` in the service, so this never runs forever.
    private var lookupLoading: some View {
        VStack(alignment: .leading, spacing: 10) {
            RoundedRectangle(cornerRadius: PlayerLayout.sheetNoteRadius, style: .continuous)
                .fill(Theme.kitMint)
                .frame(height: 58)
                .accessibilityHidden(true)
            HStack(spacing: 8) {
                ProgressView().controlSize(.small).tint(Theme.kitTeal)
                Text("Looking it up…").kitSans(13).foregroundStyle(Theme.kitSoft)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Looking it up")
    }

    /// What went wrong, what to do, and a retry when a retry could help (a missing key never gets one).
    private func lookupFailure(_ failure: TranslationFailure) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: failureIcon(failure)).kitSans(14, weight: .semibold)
                    .foregroundStyle(Theme.kitAmberText)
                    .accessibilityHidden(true)
                Text(failure.title).kitSans(15, weight: .semibold).foregroundStyle(Theme.kitInk)
            }
            Text(failure.message).kitSans(13).foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
            if failure.isRetryable {
                Button { Haptics.tap(); attempt += 1 } label: {
                    Label("Try again", systemImage: "arrow.clockwise")
                        .kitSans(14, weight: .semibold).foregroundStyle(Theme.kitTeal)
                        .minimumHitTarget()
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Try again")
                .accessibilityHint("Looks the word up again")
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.kitSand, in: RoundedRectangle(cornerRadius: PlayerLayout.sheetNoteRadius, style: .continuous))
    }

    private func failureIcon(_ failure: TranslationFailure) -> String {
        switch failure {
        case .notConfigured: return "key.slash"
        case .offline: return "wifi.slash"
        case .serviceError: return "exclamationmark.triangle.fill"
        }
    }

    // MARK: Gloss

    private func glossDetail(_ g: WordGloss) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            if !g.translation.isEmpty {
                meaningNote(g.translation)
            }
            if !g.explanation.isEmpty {
                Text(g.explanation).kitSans(14).foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if !g.otherMeanings.isEmpty {
                Text("Also: \(g.otherMeanings.joined(separator: ", "))").kitSans(13).foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if !g.baseForm.isEmpty {
                baseFormLine(g)
            }
            termSection(g)
            examples(g)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// "Here it means": the gloss looked up with the line the word was met in.
    private func meaningNote(_ translation: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("Here it means").kitSans(11, weight: .semibold).foregroundStyle(Theme.kitSoft)
            Text(translation).kitSans(19, weight: .semibold).foregroundStyle(Theme.kitForest)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, 14).padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.kitMint, in: RoundedRectangle(cornerRadius: PlayerLayout.sheetNoteRadius, style: .continuous))
        .accessibilityElement(children: .combine)
    }

    private func baseFormLine(_ g: WordGloss) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 5) {
            Text("Base form:").kitSans(13, weight: .semibold).foregroundStyle(Theme.kitSoft)
            Text(g.baseForm).kitSans(13, weight: .bold).foregroundStyle(Theme.kitInk)
            if !g.baseFormNote.isEmpty {
                Text("· \(g.baseFormNote)").kitSans(13).foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private func termSection(_ g: WordGloss) -> some View {
        if !g.similarPhrases.isEmpty {
            termGroup("Phrases with similar meaning", terms: g.similarPhrases)
        } else if !g.relatedWords.isEmpty {
            termGroup("Related words", terms: g.relatedWords)
        }
    }

    private func termGroup(_ label: String, terms: [String]) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label).kitSans(11, weight: .semibold).foregroundStyle(Theme.kitSoft)
                .accessibilityAddTraits(.isHeader)
            FlowLayout(spacing: 6, lineSpacing: 6) {
                ForEach(terms, id: \.self) { term in
                    termChip(term)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// A related word opens its own card only for a plain lookup (`termTapAction`).
    @ViewBuilder
    private func termChip(_ term: String) -> some View {
        if let onTermTap = termTapAction {
            Button { Haptics.tap(); onTermTap(term) } label: {
                chipLabel(term, tappable: true)
                    .minimumHitTarget()
            }
            .buttonStyle(.plain)
            .accessibilityLabel(term)
            .accessibilityHint("Opens a card for this word")
        } else {
            chipLabel(term, tappable: false)
        }
    }

    private func chipLabel(_ term: String, tappable: Bool) -> some View {
        HStack(spacing: 4) {
            Text(term).kitSans(13, weight: .medium).foregroundStyle(Theme.kitTeal)
            if tappable {
                Image(systemName: "arrow.up.right").scaledFont(9, weight: .bold)
                    .foregroundStyle(Theme.kitTeal)
                    .accessibilityHidden(true)
            }
        }
        .padding(.horizontal, 10).padding(.vertical, 5)
        .background(Theme.kitMint, in: Capsule())
    }

    @ViewBuilder
    private func examples(_ g: WordGloss) -> some View {
        if let reviewedGloss = currentReviewedGloss {
            if !reviewedGloss.sense.examples.isEmpty {
                DisclosureGroup("Reviewed examples") {
                    ForEach(reviewedGloss.sense.examples, id: \.id) { example in
                        exampleBlock(example.text, translation: example.translation)
                    }
                }
                .tint(Theme.kitTeal)
            }
        } else if selection == nil, !g.example.isEmpty {
            exampleBlock(g.example, translation: g.exampleTranslation)
        }
    }

    private func exampleBlock(_ text: String, translation: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            KitRule(color: Theme.kitBorder)
            if selection == nil {
                exampleListenRow(text)
            }
            Text(text).kitDisplay(18).foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
            if !translation.isEmpty {
                Text(translation).kitSans(13).foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func exampleListenRow(_ text: String) -> some View {
        HStack(spacing: 0) {
            Text("Example").kitSans(11, weight: .semibold).foregroundStyle(Theme.kitSoft)
            Spacer(minLength: 0)
            Button { Haptics.tap(); NaturalVoice.shared.speak(text, surface: .learningCard) } label: {
                Image(systemName: "speaker.wave.2").scaledFont(15).foregroundStyle(Theme.kitTeal)
                    .frame(minWidth: 44, minHeight: 44)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Listen to the example")
            Button { Haptics.tap(); NaturalVoice.shared.speak(text, rate: Tuning.slowVoiceRate, surface: .learningCard) } label: {
                Image(systemName: "tortoise.fill").scaledFont(13).foregroundStyle(Theme.kitTeal)
                    .frame(minWidth: 44, minHeight: 44)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Listen to the example slowly")
        }
    }

    // MARK: Context and actions

    /// The line the word was met in, and — for machine-translated French — where it came from,
    /// because the card will not quote it (talkmedia-7-1).
    @ViewBuilder
    private var contextNote: some View {
        if !displayedContext.isEmpty {
            VStack(alignment: .leading, spacing: 4) {
                Text(displayedContext).kitSans(13).foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityLabel("In the transcript: \(displayedContext)")
                if let provenance = TranscriptCopy.originFootnote(origin) {
                    Text(provenance).kitSans(11).foregroundStyle(Theme.kitSoft)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding(.top, 2)
        }
    }

    private var actionRow: some View {
        HStack(spacing: 8) {
            SaveToDeckButton(draft: draft, accent: Theme.kitTeal, alreadySaved: alreadySaved,
                             isBusy: lookup == .loading, onSaved: onSaved)
            if selection == nil {
                slowListenButton
            }
        }
        .padding(.top, 2)
    }
}

// MARK: - Unavailable

/// Okiri's own "this video won't play" state (docs/unavailable-videos.md): shown in place
/// of the player when YouTube refuses the video, so its error page never is.
private struct PlaybackUnavailableView: View {
    let hasNext: Bool
    let onNext: () -> Void

    var body: some View {
        ZStack {
            Theme.kitPine
            VStack(spacing: 10) {
                Image(systemName: "play.slash.fill")
                    .scaledFont(26, weight: .semibold)
                    .foregroundStyle(Theme.kitPeach)
                    .accessibilityHidden(true)
                Text("This video can't play here")
                    .kitDisplay(20)
                    .foregroundStyle(.white)
                Text("It may be blocked in your country, or it was removed.")
                    .kitSans(13)
                    .foregroundStyle(PlayerPalette.dimText)
                    .multilineTextAlignment(.center)
                Button(action: onNext) {
                    Label(hasNext ? "Next video" : "Choose another video", systemImage: "forward.fill")
                }
                .buttonStyle(KitOutlineButtonStyle(tint: .white))
                .padding(.top, 4)
            }
            .padding(16)
        }
        .accessibilityElement(children: .contain)
    }
}
