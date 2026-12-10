import AVFoundation
import Combine
import Foundation
import SwiftUI
import UIKit

private enum PlayerLayout {
    /// The upright layout's side margin and the source mark in the header.
    static let margin: CGFloat = 22
    static let mark: CGFloat = 34
    /// The scrim under the caption and the transport when the picture fills the screen.
    static let immersiveScrim: CGFloat = 220
}

/// A direct-media surface. The host supplies the current permission decision,
/// and can drop it while the player is on screen.
struct NativeClipPlayer: View {
    let title: String
    let sourceName: String
    let clearance: NativePlaybackClearance
    let portrait: Bool
    let currentTarget: String
    let stillAuthorized: Bool
    var displayTrack: ReviewedWatchDisplayTrack? = nil
    var selectionSource: ContextualCaptureSource? = nil
    var translations: [String: String] = [:]
    var onSelection: ((ContextualCaptureSelection) -> Void)? = nil

    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.dynamicTypeSize) private var typeSize
    @State private var player = AVPlayer()
    @State private var time: Double = 0
    @State private var duration: Double = 0
    @State private var playing = false
    @State private var seeking = false
    @State private var muted = false
    @State private var speed: Float = 1
    @State private var translationVisible = true
    @State private var transcriptOpen = false
    @State private var didFail = false
    @State private var itemReady = false

    private var config: RemoteConfig { RemoteConfigStore.shared.current }
    private var assetURL: URL? {
        clearance.playbackURL(config: config, currentTarget: currentTarget, stillAuthorized: stillAuthorized)
    }

    private struct LoadKey: Hashable {
        let clearance: NativePlaybackClearance
        let url: URL?
    }

    private var loadKey: LoadKey { LoadKey(clearance: clearance, url: assetURL) }

    private var track: [TranscriptSegment] {
        guard assetURL != nil, config.isOn(.captionsOverlay), let displayTrack,
              displayTrack.itemRevision.utf8.elementsEqual(clearance.revision.utf8),
              case .segments(let segments, _, _) =
                TranscriptCapture.approvedDisplayTranscript(displayTrack, itemID: clearance.target.itemID,
                                                           targetLanguageCode: currentTarget) else { return [] }
        return segments.filter { segment in
            clearance.target.clipWindow.map { segment.start + segment.duration > $0.start && segment.start < $0.end } ?? true
        }
    }

    private var activeCue: TranscriptSegment? {
        track.last(where: { $0.start <= time && time < $0.start + $0.duration })
    }

    private var start: Double { clearance.target.clipWindow?.start ?? 0 }
    private var end: Double { clearance.target.clipWindow?.end ?? duration }
    private var sliderEnd: Double { max(start + 0.01, end) }

    var body: some View {
        GeometryReader { geometry in
            let widescreen = geometry.size.width > geometry.size.height && !typeSize.isAccessibilitySize
            if assetURL == nil || didFail {
                unavailable
            } else if widescreen || (portrait && !typeSize.isAccessibilitySize) {
                immersive(widescreen: widescreen)
            } else {
                upright
            }
        }
        .foregroundStyle(.white)
        .background(ground.ignoresSafeArea())
        .task(id: loadKey) { [loadKey] in await runPlayback(loadKey) }
        .onChange(of: scenePhase) { _, phase in
            if phase != .active { pause() }
        }
        .onReceive(NotificationCenter.default.publisher(for: AVAudioSession.interruptionNotification)) { notification in
            if notification.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt == AVAudioSession.InterruptionType.began.rawValue {
                pause()
            }
        }
        .onDisappear {
            pause()
            player.replaceCurrentItem(with: nil)
        }
        .accessibilityHidden(transcriptOpen)
        .sheet(isPresented: $transcriptOpen) { transcript }
    }

    // MARK: Layouts (native kit, references/interaction/player.jpg)

    /// The kit's deep green ground under the frame and the captions.
    private var ground: some View {
        LinearGradient(colors: [Theme.kitForest, Theme.kitPine], startPoint: .top, endPoint: .bottom)
    }

    private var unavailable: some View {
        VStack(spacing: Space.lg) {
            header
            Spacer()
            ContentUnavailableView("Video unavailable", systemImage: "play.slash",
                                   description: Text("This video can’t play here right now."))
            Spacer()
        }
    }

    /// The picture fills the screen (landscape, or a portrait clip): captions and transport sit on it.
    private func immersive(widescreen: Bool) -> some View {
        ZStack {
            NativeVideoLayer(player: player, fillsFrame: portrait && !widescreen)
                .ignoresSafeArea()
            VStack(spacing: 0) {
                Spacer(minLength: 0)
                LinearGradient(colors: [.clear, Color.black.opacity(0.62)], startPoint: .top, endPoint: .bottom)
                    .frame(height: PlayerLayout.immersiveScrim)
            }
            .ignoresSafeArea()
            .allowsHitTesting(false)
            .accessibilityHidden(true)
            VStack(spacing: Space.sm) {
                header
                Spacer(minLength: 0)
                if let activeCue { caption(activeCue, onPicture: true, centered: widescreen) }
                transport(showsTranscript: true)
            }
            .padding(.horizontal, Space.md)
            .padding(.bottom, Space.xs)
        }
    }

    /// Upright with a horizontal film: the whole frame, then the caption and the transcript below it.
    private var upright: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                header
                    .padding(.bottom, Space.xs)
                NativeVideoLayer(player: player, fillsFrame: false)
                    .aspectRatio(portrait ? 9.0 / 16.0 : 16.0 / 9.0, contentMode: .fit)
                    .accessibilityLabel("Video")
                transport(showsTranscript: false)
                    .padding(.horizontal, Space.sm)
                VStack(alignment: .leading, spacing: Space.lg) {
                    if let activeCue { caption(activeCue, onPicture: false, centered: false) }
                    if !track.isEmpty { transcriptButton }
                    KitRule(color: Color.white.opacity(0.18))
                }
                .padding(.horizontal, PlayerLayout.margin)
                .padding(.top, PlayerLayout.margin)
            }
        }
        .scrollBounceBehavior(.basedOnSize)
    }

    private var header: some View {
        HStack(spacing: Space.sm) {
            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 15, weight: .semibold))
                    .frame(minWidth: 44, minHeight: 44)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Close player")
            .accessibilityIdentifier("native-clip-close")
            .keyboardShortcut(.cancelAction)
            FeedCreatorMark(monogram: String(sourceName.prefix(1)), size: PlayerLayout.mark)
            VStack(alignment: .leading, spacing: 1) {
                Text(sourceName)
                    .kitSans(11, weight: .medium)
                    .foregroundStyle(Color.white.opacity(0.82))
                    .lineLimit(1)
                Text(title)
                    .kitSans(17, weight: .medium, tight: true)
                    .lineLimit(1)
            }
            Spacer(minLength: 0)
        }
        .shadow(color: Color.black.opacity(0.45), radius: 4, y: 1)
        .padding(.horizontal, Space.sm)
        .padding(.vertical, Space.xs)
    }

    private func caption(_ cue: TranscriptSegment, onPicture: Bool, centered: Bool) -> some View {
        let cueFont: Font = onPicture ? Font.title2.weight(.semibold) : Font.title.weight(.semibold)
        return VStack(alignment: centered ? .center : .leading, spacing: Space.xs) {
            if let source = selectionSource,
               source.itemID.utf8.elementsEqual(clearance.target.itemID.utf8),
               source.targetLanguageCode.utf8.elementsEqual(currentTarget.utf8),
               let reviewed = source.cues.first(where: { $0.id.utf8.elementsEqual(cue.id.utf8) }),
               reviewed.revision.utf8.elementsEqual(clearance.revision.utf8), reviewed.timestamp == cue.start,
               reviewed.text.utf8.elementsEqual(cue.text.utf8),
               let onSelection,
               let singleCue = ContextualCaptureSource(scope: source.scope, targetLanguageCode: currentTarget,
                                                        itemID: source.itemID, attributionID: source.attributionID,
                                                        cues: [reviewed], allowsCrossCueSelection: false,
                                                        sourcePageRef: source.sourcePageRef) {
                ContextualCaptureText(source: singleCue, font: cueFont, foreground: .white,
                                      onHold: pause, includesInstructions: false,
                                      onSelection: { selection in
                    guard assetURL != nil, source.validates(selection) else { return }
                    pause()
                    onSelection(selection)
                })
            } else {
                Text(cue.text).font(cueFont)
            }
            if translationVisible, let translation = translations[cue.id] {
                Text(translation)
                    .kitSans(16)
                    .foregroundStyle(Color.white.opacity(0.86))
            }
        }
        .multilineTextAlignment(centered ? .center : .leading)
        .shadow(color: Color.black.opacity(onPicture ? 0.6 : 0), radius: 5, y: 1)
        .frame(maxWidth: .infinity, alignment: centered ? .center : .leading)
        .accessibilityIdentifier("native-clip-caption")
    }

    /// "Transcript": the kit's outlined control under the caption (upright only; on the picture the
    /// transport carries the same action as a glyph).
    private var transcriptButton: some View {
        Button {
            pause()
            transcriptOpen = true
        } label: {
            HStack(spacing: Space.sm) {
                Image(systemName: "text.alignleft")
                    .font(.system(size: 13, weight: .semibold))
                    .accessibilityHidden(true)
                Text("Transcript")
                    .kitSans(13, weight: .semibold)
            }
            .padding(.horizontal, Space.lg)
            .frame(minHeight: Theme.minimumHitTarget)
            .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(Color.white.opacity(0.32), lineWidth: 1))
            .contentShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Transcript")
        .disabled(!itemReady)
    }

    /// Play, the position, the scrubber and the options, on one line where they fit.
    private func transport(showsTranscript: Bool) -> some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: Space.sm) {
                playButton
                Text(positionText).font(.caption.monospacedDigit())
                scrubber
                optionButtons(showsTranscript: showsTranscript)
            }
            VStack(alignment: .leading, spacing: 0) {
                scrubber
                HStack {
                    playButton
                    Text(positionText).font(.caption.monospacedDigit())
                    Spacer(minLength: Space.sm)
                    optionButtons(showsTranscript: showsTranscript)
                }
            }
        }
        .shadow(color: Color.black.opacity(0.4), radius: 3, y: 1)
    }

    private var scrubber: some View {
        Slider(value: $time, in: start...sliderEnd) { editing in
            seeking = editing
            if !editing { seek(time) }
        }
        .tint(.white)
        .frame(minWidth: 96)
        .accessibilityLabel("Playback position")
        .disabled(!itemReady || end <= start)
    }

    private var playButton: some View {
        Button {
            if playing {
                pause()
            } else {
                guard assetURL != nil, itemReady else { return }
                if end > start, time >= end - 0.12 { seek(start) }
                player.playImmediately(atRate: speed)
                playing = true
            }
        } label: {
            Image(systemName: playing ? "pause.fill" : "play.fill")
                .frame(minWidth: 44, minHeight: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(playing ? "Pause" : "Play")
        .accessibilityIdentifier("native-clip-play")
        .disabled(!itemReady)
    }

    @ViewBuilder
    private func optionButtons(showsTranscript: Bool) -> some View {
        if showsTranscript, !track.isEmpty {
            Button {
                pause()
                transcriptOpen = true
            } label: {
                Image(systemName: "text.alignleft").frame(minWidth: 44, minHeight: 44)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Transcript")
            .disabled(!itemReady)
        }
        Menu {
            Button(muted ? "Unmute" : "Mute") {
                muted.toggle()
                player.isMuted = muted
            }
            if !translations.isEmpty {
                Button(translationVisible ? "Hide translation" : "Show translation") {
                    translationVisible.toggle()
                }
            }
            Menu("Playback speed") {
                ForEach([Float(0.75), 1, 1.25, 1.5], id: \.self) { value in
                    Button(value.formatted() + "×") {
                        speed = value
                        if playing { player.rate = speed }
                    }
                }
            }
        } label: {
            Image(systemName: "captions.bubble").frame(minWidth: 44, minHeight: 44)
                .contentShape(Rectangle())
        }
        .accessibilityLabel("Playback options")
    }

    /// The transcript on paper: each cue with its time; the cue being spoken is marked.
    private var transcript: some View {
        NavigationStack {
            List(track) { cue in
                Button {
                    seek(cue.start)
                    transcriptOpen = false
                } label: {
                    transcriptRow(cue)
                }
                .buttonStyle(.plain)
                .listRowBackground(Color.clear)
                .listRowSeparatorTint(Theme.kitRule)
                .accessibilityIdentifier("native-transcript-" + cue.id)
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .background(Theme.kitMenuPaper)
            .navigationTitle("Transcript")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Theme.kitMenuPaper, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { transcriptOpen = false }
                        .tint(Theme.kitInk)
                        .accessibilityLabel("Close transcript")
                        .accessibilityIdentifier("native-transcript-close")
                        .keyboardShortcut(.cancelAction)
                }
            }
        }
        .environment(\.colorScheme, .light)
        .presentationDetents([.medium, .large])
    }

    private func transcriptRow(_ cue: TranscriptSegment) -> some View {
        let active = activeCue?.id == cue.id
        return HStack(alignment: .firstTextBaseline, spacing: Space.lg) {
            Text(Duration.seconds(max(0, cue.start - start)).formatted(.time(pattern: .minuteSecond)))
                .font(.caption.monospacedDigit().weight(.semibold))
                .foregroundStyle(active ? Theme.kitAmberText : Theme.kitSoft)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(cue.text)
                    .kitSans(17, weight: active ? .semibold : .regular)
                    .foregroundStyle(Theme.kitInk)
                if translationVisible, let translation = translations[cue.id] {
                    Text(translation)
                        .kitSans(14)
                        .foregroundStyle(Theme.kitSoft)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(.vertical, Space.sm)
        .contentShape(Rectangle())
    }

    private var positionText: String {
        let elapsed = Duration.seconds(max(0, time - start)).formatted(.time(pattern: .minuteSecond))
        let length = Duration.seconds(max(0, end - start)).formatted(.time(pattern: .minuteSecond))
        return elapsed + " / " + length
    }

    private func pause() {
        player.pause()
        playing = false
    }

    private func seek(_ value: Double) {
        guard assetURL != nil, value.isFinite else { return }
        time = min(max(value, start), sliderEnd)
        player.seek(to: CMTime(seconds: time, preferredTimescale: 600), toleranceBefore: .zero, toleranceAfter: .zero)
    }

    private func runPlayback(_ key: LoadKey) async {
        guard key == loadKey else { return }
        pause()
        itemReady = false
        player.replaceCurrentItem(with: nil)
        guard let assetURL = key.url else { return }
        didFail = false
        duration = 0
        time = start
        let item = AVPlayerItem(url: assetURL)
        if let window = clearance.target.clipWindow {
            item.forwardPlaybackEndTime = CMTime(seconds: window.end, preferredTimescale: 600)
        }
        player.replaceCurrentItem(with: item)
        player.isMuted = muted
        while !Task.isCancelled, player.currentItem === item, loadKey == key {
            if item.status == .failed {
                didFail = true
                pause()
                player.replaceCurrentItem(with: nil)
                return
            }
            let length = item.duration.seconds
            if length.isFinite, length > 0 { duration = length }
            if item.status == .readyToPlay, !itemReady {
                if let window = clearance.target.clipWindow, duration > 0 && window.end > duration + 0.05 {
                    didFail = true
                    player.replaceCurrentItem(with: nil)
                    return
                }
                let position = CMTime(seconds: start, preferredTimescale: 600)
                let prepared = await player.seek(to: position, toleranceBefore: .zero, toleranceAfter: .zero)
                guard !Task.isCancelled, player.currentItem === item, loadKey == key else { return }
                itemReady = prepared
            }
            let current = player.currentTime().seconds
            if itemReady, current.isFinite && !seeking { time = max(start, current) }
            if playing, end > start, time >= end - 0.04 { pause() }
            do { try await Task.sleep(for: .milliseconds(100)) } catch { return }
        }
    }
}

private struct NativeVideoLayer: UIViewRepresentable {
    let player: AVPlayer
    let fillsFrame: Bool

    func makeUIView(context: Context) -> Surface { Surface() }

    func updateUIView(_ view: Surface, context: Context) {
        view.playerLayer.player = player
        view.playerLayer.videoGravity = fillsFrame ? .resizeAspectFill : .resizeAspect
    }

    final class Surface: UIView {
        override class var layerClass: AnyClass { AVPlayerLayer.self }
        var playerLayer: AVPlayerLayer { layer as! AVPlayerLayer }
    }
}

#if DEBUG
/// Original, silent test footage generated for this development fixture.
enum NativePlaybackFixture: String, CaseIterable, Identifiable {
    case landscape = "NativeLandscapeFixture"
    case portrait = "NativePortraitFixture"

    var id: String { rawValue }
    var title: String { self == .portrait ? "Portrait test clip" : "Landscape test clip" }

    static var isEnabled: Bool {
        ProcessInfo.processInfo.arguments.contains("-okiri-native-media-fixture")
            && !RemoteConfigStore.shared.storeMode
    }

    var assetURL: URL? { Bundle.main.url(forResource: rawValue, withExtension: "mp4") }
}

struct NativePlaybackFixtureView: View {
    let fixture: NativePlaybackFixture
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var gloss: FixtureGloss?
    @State private var openingAccess: LibraryAccess?

    private let revision = "development-original-1"
    private struct FixtureGloss: Identifiable {
        let id = UUID()
        let selection: ContextualCaptureSelection
        let meaning: String?
    }

    private var segments: [TranscriptSegment] {
        [
            TranscriptSegment(id: "sail", text: "Le bateau avance.", start: 1, duration: 3, language: .target(code: "fr")),
            TranscriptSegment(id: "water", text: "L’eau est calme.", start: 4, duration: 3, language: .target(code: "fr")),
        ]
    }

    private var source: ContextualCaptureSource? {
        let boundaries = [[0..<2, 3..<9, 10..<16], [0..<5, 6..<9, 10..<15]]
        let reviewed = zip(segments, boundaries).map { segment, ranges in
            let reference = SourceTextReference(targetLanguage: "fr", itemId: fixture.id, cueId: segment.id,
                                                textRevision: revision, sourceLanguage: "fr")
            let cue = SourceTextCue(reference: reference, text: segment.text)
            return ContextualCaptureSource.ReviewedCue(source: cue, timestamp: segment.start,
                tokenSpans: ranges.map { SourceTextSpan(reference: reference, start: $0.lowerBound, end: $0.upperBound) })
        }
        return ContextualCaptureSource(scope: .synthetic, targetLanguageCode: "fr", itemID: fixture.id,
                                       attributionID: "okiri-development-fixture", reviewedCues: reviewed,
                                       allowsCrossCueSelection: false)
    }

    var body: some View {
        Group {
            if let url = fixture.assetURL {
                let language = store.currentTargetLanguage.code
                let showsFixtureCaptions = language == "fr"
                let target = MediaReturnTarget(itemID: fixture.id, assetID: fixture.id,
                                               clipWindow: ClipWindow(start: 1, end: 7))
                let clearance = NativePlaybackClearance(target: target, revision: revision, targetLanguage: language,
                                                         assetURL: url, allowsOfflinePlayback: true)
                NativeClipPlayer(title: fixture.title, sourceName: "Local playback fixture",
                                 clearance: clearance, portrait: fixture == .portrait, currentTarget: language,
                                 stillAuthorized: NativePlaybackFixture.isEnabled && openingAccess == store.personalLibraryAccess,
                                 displayTrack: showsFixtureCaptions ? ReviewedWatchDisplayTrack(
                                    scope: .personal, itemID: fixture.id, itemRevision: revision,
                                    targetLanguageCode: "fr", segments: segments
                                 ) : nil,
                                 selectionSource: showsFixtureCaptions ? source : nil,
                                 translations: showsFixtureCaptions ? ["sail": "The boat moves forward.", "water": "The water is calm."] : [:],
                                 onSelection: openSelection)
                    .accessibilityHidden(gloss != nil)
            } else {
                VStack(spacing: Space.md) {
                    ContentUnavailableView("Test clip unavailable", systemImage: "film")
                    Button("Close") { dismiss() }
                }
            }
        }
        .onAppear { openingAccess = store.personalLibraryAccess }
        .onChange(of: store.personalLibraryAccess) { _, access in
            if access != openingAccess { dismiss() }
        }
        .sheet(item: $gloss) { entry in
            NavigationStack {
                VStack(alignment: .leading, spacing: Space.md) {
                    Text(entry.selection.surfaceForm).font(.title2.weight(.semibold))
                    Text(entry.meaning ?? "This selection has no reviewed meaning in the fixture.")
                    Text(entry.selection.spans.map(\.sourceText).joined(separator: " "))
                        .foregroundStyle(.secondary)
                    Spacer()
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .navigationTitle("Fixture caption")
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Close") { gloss = nil }
                            .accessibilityLabel("Close caption")
                            .accessibilityIdentifier("native-caption-close")
                            .keyboardShortcut(.cancelAction)
                    }
                }
            }
            .presentationDetents([.medium, .large])
        }
    }

    private func openSelection(_ selection: ContextualCaptureSelection) {
        guard openingAccess == store.personalLibraryAccess, source?.validates(selection) == true else { return }
        let meanings = [
            "bateau": "Boat",
            "Le bateau": "The boat",
            "bateau avance": "Boat moves forward",
            "Le bateau avance": "The boat moves forward",
            "L’eau": "The water",
            "calme": "Calm or still",
            "est calme": "Is calm",
            "L’eau est calme": "The water is calm",
        ]
        gloss = FixtureGloss(selection: selection, meaning: meanings[selection.surfaceForm])
    }
}
#endif
