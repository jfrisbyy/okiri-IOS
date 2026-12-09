//
//  ListenView.swift
//  Okiri
//
//  Audio comprehension practice. Browse French dialogues & stories ordered for
//  the learner's level, then play them with natural voices (or the built-in
//  voice, labelled as such), subtitles, speed control, and a hold-to-capture
//  tool that saves each selected line to the deck as its own card (E8).
//

import AVFoundation
import Foundation
import SwiftUI

/// Drawing values for Listen (design tokens, not engine constants).
private enum ListenLayout {
    static let cardRadius: CGFloat = 22
    static let coverSize: CGFloat = 64
    static let coverRadius: CGFloat = 18
    static let artworkSize: CGFloat = 168
    static let artworkRadius: CGFloat = 40
    static let lineRadius: CGFloat = 18
    static let playSize: CGFloat = 70
    static let skipSize: CGFloat = 52
    static let panelRadius: CGFloat = 30
}

struct ListenView: View {
    /// Closes Listen back to Home (UX-03), drawn in Listen's own header beside the
    /// title: the section's one way out, as in Read and My words.
    let onClose: () -> Void

    init(onClose: @escaping () -> Void) {
        self.onClose = onClose
    }

    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var typeFilter: TypeFilter = .all
    @State private var levelFilter: LevelFilter = .forYou
    @State private var selected: ListeningItem? = nil

    private enum TypeFilter: String, CaseIterable { case all = "All", dialogues = "Dialogues", stories = "Stories" }
    private enum LevelFilter: String, CaseIterable {
        case forYou = "For you", beginner = "Beginner", intermediate = "Intermediate", advanced = "Advanced"

        var difficulty: ListeningDifficulty? {
            switch self {
            case .forYou: return nil
            case .beginner: return .beginner
            case .intermediate: return .intermediate
            case .advanced: return .advanced
            }
        }
    }

    private static let violetGradient = LinearGradient(
        colors: [Color(hex: "8B5CF6"), Color(hex: "6D28D9")],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
    private static let violet = Color(hex: "7C3AED")

    /// The engine's one notion of level, not a local rule.
    private var learnerLevel: CEFRLevel { store.learnerLevel }

    /// Type filter, then level filter; "For you" keeps every band but orders the
    /// learner's own band first (E20-style honesty: the shelf really is level-aware).
    private var shelf: [ListeningItem] {
        let byType = ListeningData.items.filter { item in
            switch typeFilter {
            case .all: return true
            case .dialogues: return item.type == .dialogue
            case .stories: return item.type == .story
            }
        }
        if let difficulty = levelFilter.difficulty {
            return byType.filter { $0.difficulty == difficulty }
        }
        return ListeningShelf.ordered(byType, learnerLevel: learnerLevel)
    }

    private var levelCopy: String {
        store.hasCompletedAssessment
            ? "Ordered for your level (\(learnerLevel.rawValue))"
            : "Easiest first until you're placed"
    }

    var body: some View {
        VStack(spacing: 0) {
            header
            ScrollView {
                VStack(spacing: 16) {
                    filterBar
                    if levelFilter == .forYou {
                        HStack(spacing: 6) {
                            Image(systemName: "line.3.horizontal.decrease.circle").font(.caption).accessibilityHidden(true)
                            Text(levelCopy).font(.caption)
                        }
                        .foregroundStyle(Theme.textSecondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    if shelf.isEmpty {
                        emptyShelf
                    } else {
                        LazyVStack(spacing: 12) {
                            ForEach(shelf) { item in
                                scenarioCard(item)
                            }
                        }
                    }
                }
                .padding(.horizontal, 18).padding(.top, 4).padding(.bottom, 48)
            }
            .scrollIndicators(.hidden)
        }
        .background { AuraBackground() }
        .fullScreenCover(item: $selected) { item in
            ListenPlayerView(item: item, accent: Self.violet, gradient: Self.violetGradient)
                .environment(store)
        }
    }

    /// A glass header on the screen's aura, washed in Listen's violet: the close
    /// circle is the section's one way out (UX-03).
    private var header: some View {
        GlassHeader(
            title: "Listen",
            subtitle: "Train your ear with French dialogues and stories",
            glow: Self.violetGradient,
            leadingSymbol: "xmark",
            leadingLabel: "Close",
            leadingHint: "Returns to Home",
            onLeading: onClose
        )
    }

    private var filterBar: some View {
        VStack(spacing: 10) {
            segmented(TypeFilter.allCases, selection: typeFilter) { typeFilter = $0 } label: { $0.rawValue }
            segmented(LevelFilter.allCases, selection: levelFilter) { levelFilter = $0 } label: { $0.rawValue }
        }
    }

    private func segmented<T: Hashable>(_ options: [T], selection: T, onSelect: @escaping (T) -> Void, label: @escaping (T) -> String) -> some View {
        HStack(spacing: 4) {
            ForEach(options, id: \.self) { option in
                let active = option == selection
                Button {
                    Haptics.tap()
                    withAnimation(Theme.motion(.spring(response: 0.3, dampingFraction: 0.85), reduceMotion: reduceMotion)) { onSelect(option) }
                } label: {
                    Text(label(option)).font(.footnote.weight(.semibold))
                        .foregroundStyle(active ? .white : Theme.textSecondary)
                        .frame(maxWidth: .infinity).frame(minHeight: Theme.minimumHitTarget)
                        .background(active ? Self.violet : .clear, in: Capsule())
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(active ? [.isSelected] : [])
            }
        }
        .padding(4)
        .glassSurface(in: Capsule())
    }

    private var emptyShelf: some View {
        VStack(spacing: 8) {
            Image(systemName: "waveform.slash").font(.title2).foregroundStyle(Theme.textMuted).accessibilityHidden(true)
            Text("Nothing here yet").font(.subheadline.weight(.semibold)).foregroundStyle(Theme.text)
            Text("No \(levelFilter.rawValue.lowercased()) \(typeFilter == .stories ? "stories" : "dialogues") in this set — try another filter.")
                .font(.footnote).foregroundStyle(Theme.textSecondary).multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity).padding(.vertical, 32)
    }

    private func scenarioCard(_ item: ListeningItem) -> some View {
        let fit = ListeningShelf.fit(item.difficulty, learnerLevel: learnerLevel)
        return Button {
            Haptics.select()
            selected = item
        } label: {
            HStack(spacing: 14) {
                Text(item.emoji).scaledFont(32).minimumScaleFactor(0.6)
                    .frame(width: ListenLayout.coverSize, height: ListenLayout.coverSize)
                    .background(Self.violetGradient)
                    .clipShape(.rect(cornerRadius: ListenLayout.coverRadius, style: .continuous))
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.title).scaledFont(17, weight: .bold).foregroundStyle(Theme.text)
                        .multilineTextAlignment(.leading)
                    Text(item.titleEnglish).font(.footnote).foregroundStyle(Theme.textSecondary)
                        .multilineTextAlignment(.leading)
                    HStack(spacing: 6) {
                        Pill(text: item.difficulty.label, color: difficultyColor(item.difficulty))
                        if levelFilter == .forYou {
                            Pill(text: fit.rawValue, color: fitColor(fit), filled: fit == .atLevel)
                        }
                        Pill(text: item.type.label, color: Self.violet)
                        Label("\(item.durationSeconds)s", systemImage: "clock")
                            .font(.caption2.weight(.medium)).foregroundStyle(Theme.textSecondary)
                    }
                    .padding(.top, 2)
                }
                Spacer(minLength: 0)
                Image(systemName: "play.fill").scaledFont(15, weight: .bold).foregroundStyle(.white)
                    .frame(width: 40, height: 40)
                    .glassSurface(in: Circle(), tint: Self.violet)
                    .accessibilityHidden(true)
            }
            .padding(12)
            .background(Theme.card)
            .clipShape(.rect(cornerRadius: ListenLayout.cardRadius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: ListenLayout.cardRadius, style: .continuous).stroke(Theme.border, lineWidth: 0.5))
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityLabel("\(item.title), \(item.titleEnglish). \(item.difficulty.label) \(item.type.label.lowercased()), \(fit.rawValue), \(item.durationSeconds) seconds")
        .accessibilityHint("Opens the player")
    }

    private func difficultyColor(_ d: ListeningDifficulty) -> Color {
        switch d {
        case .beginner: return Theme.success
        case .intermediate: return Theme.warning
        case .advanced: return Theme.error
        }
    }

    private func fitColor(_ fit: ListeningFit) -> Color {
        switch fit {
        case .atLevel: return Self.violet
        case .easy: return Theme.secondary
        case .stretch: return Theme.warning
        }
    }
}

// MARK: - Player

private struct ListenPlayerView: View {
    let item: ListeningItem
    let accent: Color
    let gradient: LinearGradient

    @Environment(\.dismiss) private var dismiss
    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// The hold-to-capture bar wraps its own label, so it grows with the text size.
    @ScaledMetric(relativeTo: .subheadline) private var captureBarHeight: CGFloat = 48
    @State private var player = DialoguePlayer()
    @State private var showSubtitles = true
    @State private var speedIndex = Tuning.listenDefaultSpeedIndex
    @State private var capturing = false
    @State private var captureStart = 0
    @State private var captured: CapturedSelection? = nil
    /// The dialogue was playing when the capture sheet opened: resume it on dismiss (EM-5).
    @State private var resumeAfterCapture = false

    private let speeds: [(label: String, rate: Float)] = Tuning.listenPlaybackSpeeds

    /// The lines a hold-to-capture gesture selected, one per turn (E8).
    private struct CapturedSelection: Identifiable {
        let id = UUID()
        let specs: [ListeningCaptureSpec]
    }

    var body: some View {
        VStack(spacing: 0) {
            header
            ScrollView {
                VStack(spacing: 20) {
                    artwork
                    if showSubtitles { transcript }
                    Spacer(minLength: 8)
                }
                .padding(.horizontal, 20).padding(.top, 18).padding(.bottom, 24)
            }
            .scrollIndicators(.hidden)
            controls
        }
        .background { AuraBackground() }
        .onAppear { player.load(item) }
        // The dialogue AND anything the capture sheet spoke through the natural
        // voice — two independent players, both have to stop when the surface
        // closes (talkmedia-3-4).
        .onDisappear {
            player.stop()
            NaturalVoice.shared.stop()
        }
        .sheet(item: $captured, onDismiss: {
            if resumeAfterCapture {
                resumeAfterCapture = false
                player.play()
            }
        }) { selection in
            ListeningCaptureSheet(item: item, specs: selection.specs, accent: accent)
                .environment(store)
                .presentationDetents([.medium, .large])
        }
    }

    private var header: some View {
        GlassHeader(
            title: item.title,
            subtitle: item.titleEnglish,
            glow: gradient,
            leadingSymbol: "chevron.down",
            leadingLabel: "Close player",
            leadingHint: "Returns to the list",
            titleSize: 26,
            onLeading: { dismiss() }
        )
    }

    private var artwork: some View {
        VStack(spacing: 14) {
            Text(item.emoji).scaledFont(76).minimumScaleFactor(0.5)
                .frame(width: ListenLayout.artworkSize, height: ListenLayout.artworkSize)
                .background(gradient)
                .clipShape(.rect(cornerRadius: ListenLayout.artworkRadius, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: ListenLayout.artworkRadius, style: .continuous).stroke(.white.opacity(0.18), lineWidth: 1))
                .shadow(color: accent.opacity(0.45), radius: 30, y: 12)
                .scaleEffect(player.isPlaying ? 1.04 : 1)
                .reducedMotionAnimation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true), value: player.isPlaying)
                .accessibilityHidden(true)
            Text(item.description).font(.subheadline).foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(.top, 6)
    }

    private var transcript: some View {
        VStack(spacing: 8) {
            ForEach(Array(item.turns.enumerated()), id: \.element.id) { idx, turn in
                let isCurrent = idx == player.currentIndex
                HStack(alignment: .top, spacing: 10) {
                    if turn.speaker != "narrator" {
                        Text(turn.speaker)
                            .font(.caption.weight(.bold)).foregroundStyle(.white)
                            .minimumScaleFactor(0.6)
                            .frame(width: 24, height: 24)
                            .background(turn.speaker == "B" ? Theme.secondary : accent).clipShape(.circle)
                    } else {
                        Image(systemName: "text.quote").font(.caption).foregroundStyle(.white)
                            .frame(width: 24, height: 24).background(accent.opacity(0.45)).clipShape(.circle)
                    }
                    VStack(alignment: .leading, spacing: 4) {
                        Text(turn.french).scaledFont(17, weight: isCurrent ? .semibold : .regular)
                            .foregroundStyle(isCurrent ? Theme.text : Theme.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)
                        Text(turn.english).scaledFont(14).foregroundStyle(Theme.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    Spacer(minLength: 0)
                }
                .padding(14)
                .background(isCurrent ? accent.opacity(0.18) : Color.white.opacity(0.04))
                .clipShape(.rect(cornerRadius: ListenLayout.lineRadius, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: ListenLayout.lineRadius, style: .continuous).stroke(isCurrent ? accent.opacity(0.5) : .clear, lineWidth: 1))
                .contentShape(Rectangle())
                .onTapGesture { player.jumpAndPlay(to: idx) }
                .accessibilityElement(children: .combine)
                .accessibilityLabel("Line \(idx + 1)\(turn.speaker == "narrator" ? "" : ", speaker \(turn.speaker)"): \(turn.french). \(turn.english)")
                .accessibilityAddTraits(isCurrent ? [.isButton, .isSelected] : [.isButton])
                .accessibilityHint("Plays from this line")
            }
        }
    }

    private var controls: some View {
        VStack(spacing: 14) {
            // Progress
            VStack(spacing: 6) {
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(Color.white.opacity(0.16)).frame(height: 5)
                        Capsule().fill(accent).frame(width: geo.size.width * player.progress, height: 5)
                            .reducedMotionAnimation(.linear(duration: 0.2), value: player.progress)
                    }
                }
                .frame(height: 5)
                .accessibilityElement()
                .accessibilityLabel("Progress")
                .accessibilityValue("Line \(min(player.currentIndex + 1, item.turns.count)) of \(item.turns.count)")
                HStack {
                    Text("Line \(min(player.currentIndex + 1, item.turns.count)) of \(item.turns.count)")
                        .font(.caption2).foregroundStyle(Theme.textSecondary)
                    Spacer()
                    if player.didFinish {
                        Text("Finished").font(.caption2.weight(.semibold)).foregroundStyle(Theme.successText)
                    }
                }
            }

            // Transport
            HStack(spacing: 28) {
                GlassCircleButton(systemImage: "backward.fill", accessibilityLabel: "Previous line",
                                  size: ListenLayout.skipSize) {
                    Haptics.tap(); player.skipBackward()
                }
                Button {
                    Haptics.select(); player.togglePlay()
                } label: {
                    ZStack {
                        Circle().fill(accent).frame(width: ListenLayout.playSize, height: ListenLayout.playSize)
                        if player.isBuffering {
                            ProgressView().tint(.white).accessibilityHidden(true)
                        } else {
                            Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                                .font(.title).foregroundStyle(.white)
                        }
                    }
                    .softLift(radius: 12, y: 5, strength: 0.8)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(player.isBuffering ? "Loading voice, tap to pause" : (player.isPlaying ? "Pause" : "Play"))
                GlassCircleButton(systemImage: "forward.fill", accessibilityLabel: "Next line",
                                  size: ListenLayout.skipSize) {
                    Haptics.tap(); player.skipForward()
                }
            }

            voiceStatus

            // Options
            HStack(spacing: 10) {
                Button {
                    Haptics.tap()
                    speedIndex = (speedIndex + 1) % speeds.count
                    player.rate = speeds[speedIndex].rate
                    if player.isPlaying { player.replayCurrent() }
                } label: {
                    Label(speeds[speedIndex].label, systemImage: "speedometer")
                }
                .buttonStyle(.okiriGlass)
                .accessibilityLabel("Playback speed \(speeds[speedIndex].label)")
                .accessibilityHint("Cycles to the next speed")
                Button {
                    Haptics.tap()
                    withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { showSubtitles.toggle() }
                } label: {
                    Label("Subtitles", systemImage: showSubtitles ? "captions.bubble.fill" : "captions.bubble")
                }
                .buttonStyle(GlassCapsuleButtonStyle(tint: showSubtitles ? accent : nil))
                .accessibilityLabel(showSubtitles ? "Hide subtitles" : "Show subtitles")
            }

            captureButton
        }
        .padding(.horizontal, 20).padding(.top, 18).padding(.bottom, 18)
        .glassSurface(in: RoundedRectangle(cornerRadius: ListenLayout.panelRadius, style: .continuous))
        .padding(.horizontal, 10).padding(.bottom, 6)
    }

    /// Which voice is speaking, and — while a natural clip buffers — a way out
    /// of the wait (E17 / E26). The wait itself is bounded by `Tuning.ttsFetchTimeout`.
    @ViewBuilder
    private var voiceStatus: some View {
        if player.isBuffering {
            HStack(spacing: 10) {
                Text("Loading the natural voice…").font(.footnote).foregroundStyle(Theme.textSecondary)
                Spacer(minLength: 0)
                Button { Haptics.tap(); player.skipBuffering() } label: {
                    Text("Skip the wait")
                }
                .buttonStyle(GlassCapsuleButtonStyle(tint: accent))
                .accessibilityHint("Plays this dialogue with the built-in voice instead")
            }
        } else if let notice = player.voiceSource.notice {
            HStack(spacing: 8) {
                Image(systemName: "speaker.wave.1").font(.caption).foregroundStyle(Theme.textMuted).accessibilityHidden(true)
                Text(player.voiceSource == .system(.noKey) && store.guestAccess().asksToSignIn
                     ? SystemVoiceReason.signedOutNotice : notice).font(.caption).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
            }
            .accessibilityElement(children: .combine)
        } else {
            HStack(spacing: 6) {
                Image(systemName: "waveform").font(.caption).foregroundStyle(Theme.textMuted).accessibilityHidden(true)
                Text(player.voiceSource.label).font(.caption).foregroundStyle(Theme.textSecondary)
                Spacer(minLength: 0)
            }
            .accessibilityElement(children: .combine)
        }
    }

    private var captureButton: some View {
        ZStack {
            Capsule()
                .fill(capturing ? accent : accent.opacity(0.22))
            Capsule()
                .stroke(accent.opacity(capturing ? 0 : 0.5), lineWidth: 1)
            HStack(spacing: 8) {
                Image(systemName: capturing ? "waveform" : "hand.tap.fill").font(.subheadline)
                Text(capturing ? "Release to capture…" : "Hold to capture lines")
                    .font(.subheadline.weight(.semibold))
            }
            .foregroundStyle(capturing ? .white : Theme.readableOnTint(accent))
        }
        .frame(maxWidth: .infinity).frame(height: captureBarHeight)
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    if !capturing {
                        capturing = true
                        captureStart = player.currentIndex
                        Haptics.select()
                    }
                }
                .onEnded { _ in
                    capturing = false
                    finishCapture()
                }
        )
        .accessibilityElement()
        .accessibilityLabel("Capture the current line")
        .accessibilityHint("Hold while lines play to select several; each short line becomes its own card")
        .accessibilityAddTraits(.isButton)
        .accessibilityAction {
            captureStart = player.currentIndex
            finishCapture()
        }
    }

    /// One card per selected turn — never a joined passage (E8). The dialogue
    /// pauses first so the sheet's own replay never speaks over it, and resumes
    /// when the sheet closes if it was playing (EM-5).
    private func finishCapture() {
        let specs = ListeningCapture.specs(for: item, from: captureStart, to: player.currentIndex)
        guard !specs.isEmpty else { return }
        resumeAfterCapture = player.isPlaying
        if resumeAfterCapture { player.pause() }
        Haptics.success()
        captured = CapturedSelection(specs: specs)
    }
}

// MARK: - Capture sheet (one card per line)

private struct ListeningCaptureSheet: View {
    let item: ListeningItem
    let specs: [ListeningCaptureSpec]
    let accent: Color

    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    /// Lines saved from this sheet (the store's own outcome, keyed by turn index).
    @State private var outcomes: [Int: CaptureOutcome] = [:]

    private func isDone(_ spec: ListeningCaptureSpec) -> Bool {
        if outcomes[spec.turnIndex] != nil { return true }
        return store.hasGap(forWord: spec.french)
    }

    private func status(_ spec: ListeningCaptureSpec) -> String {
        switch outcomes[spec.turnIndex] {
        case .saved?: return "Saved"
        case .duplicate?: return HomeCopy.alreadyInMyWords
        case .rejected?: return "Couldn't save"
        case nil: return store.hasGap(forWord: spec.french) ? HomeCopy.alreadyInMyWords : "Save"
        }
    }

    /// Lines the deck can actually hold — a whole utterance of at most
    /// `Tuning.maxCardWords` words. A turn longer than that is text, not a card
    /// (talkmedia-5-1 / talkmedia-6-1).
    private var savable: [ListeningCaptureSpec] { specs.filter(\.isCardSized) }

    private var pending: [ListeningCaptureSpec] { savable.filter { !isDone($0) } }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Label(specs.count == 1 ? "Captured line" : "Captured \(specs.count) lines", systemImage: "scissors")
                    .font(.callout.weight(.bold)).foregroundStyle(Theme.text)
                Spacer()
                GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close") { dismiss() }
            }
            .padding(.top, 8)
            Text(savable.count == specs.count
                 ? "Each line becomes its own card, with its own translation."
                 : "Each line that fits becomes its own card, with its own translation. Longer lines are text, not cards.")
                .font(.footnote).foregroundStyle(Theme.textSecondary)

            ScrollView {
                VStack(spacing: 10) {
                    ForEach(specs) { spec in lineCard(spec) }
                }
            }
            .scrollIndicators(.hidden)

            if pending.count > 1 {
                Button {
                    let outcome = store.captureListeningTurns(pending, from: item)
                    for gap in outcome.savedGaps {
                        if let spec = specs.first(where: { $0.french.caseInsensitiveCompare(gap.frenchWord) == .orderedSame }) {
                            outcomes[spec.turnIndex] = .saved(gap)
                        }
                    }
                    for spec in pending where outcomes[spec.turnIndex] == nil {
                        if let existing = store.existingGap(forWord: spec.french) {
                            outcomes[spec.turnIndex] = .duplicate(existing)
                        }
                    }
                    if outcome.savedCount > 0 { Haptics.success() } else { Haptics.tap() }
                } label: {
                    Label("Save all \(pending.count) lines", systemImage: "plus.circle.fill")
                }
                .buttonStyle(PrimaryCapsuleButtonStyle(fill: accent))
            }
        }
        .padding(.horizontal, 20).padding(.bottom, 16)
        .background(Theme.background)
        // A "Replay" started here keeps talking over the dialogue once the sheet
        // is gone unless it is stopped explicitly (talkmedia-3-4).
        .onDisappear { NaturalVoice.shared.stop() }
    }

    private func lineCard(_ spec: ListeningCaptureSpec) -> some View {
        let done = isDone(spec)
        return VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top, spacing: 10) {
                if spec.speaker != "narrator" {
                    Text(spec.speaker).font(.caption.weight(.bold)).foregroundStyle(.white)
                        .minimumScaleFactor(0.6)
                        .frame(width: 24, height: 24)
                        .background(spec.speaker == "B" ? Theme.secondary : accent).clipShape(.circle)
                        .accessibilityHidden(true)
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text(spec.french).font(.callout.weight(.semibold)).foregroundStyle(Theme.text)
                        .fixedSize(horizontal: false, vertical: true)
                    if !spec.english.isEmpty {
                        Text(spec.english).font(.footnote).foregroundStyle(Theme.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                Spacer(minLength: 0)
            }
            HStack(spacing: 10) {
                Button { Haptics.tap(); NaturalVoice.shared.speak(spec.french, voice: NaturalVoiceID.forSpeaker(spec.speaker), surface: .dialogueLine) } label: {
                    Label("Replay", systemImage: "speaker.wave.2.fill").font(.footnote.weight(.semibold))
                        .foregroundStyle(.white).padding(.horizontal, 12).frame(minHeight: 44)
                        .glassSurface(in: Capsule(), tint: accent, interactive: true)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Replay this line")
                Spacer(minLength: 0)
                if spec.isCardSized {
                    Button {
                        let result = store.captureListeningTurn(spec, from: item)
                        outcomes[spec.turnIndex] = result
                        if case .saved = result { Haptics.success() } else { Haptics.tap() }
                    } label: {
                        Label(status(spec), systemImage: done ? "checkmark.circle.fill" : "plus.circle.fill")
                            .font(.footnote.weight(.semibold)).foregroundStyle(.white)
                            .padding(.horizontal, 14).frame(minHeight: 44)
                            .background(done ? Theme.success : accent).clipShape(.capsule)
                    }
                    .buttonStyle(.plain)
                    .disabled(done)
                    .accessibilityLabel(done ? status(spec) : HomeCopy.saveItemToMyWords("this line"))
                } else {
                    // The deck refuses a turn longer than a card, so the sheet
                    // says why rather than offering a save that does nothing. A
                    // line it DOES take is never asked as a typed question — the
                    // scheduler caps a long card at recall (talkmedia-6-1).
                    Label("Too long to save as a card", systemImage: "exclamationmark.circle.fill")
                        .font(.footnote.weight(.semibold)).foregroundStyle(Theme.textSecondary)
                        .padding(.horizontal, 14).frame(minHeight: 44)
                        .background(Theme.backgroundSecondary).clipShape(.capsule)
                        .accessibilityLabel("Too long to save as a card — a card holds up to \(Tuning.maxCardWords) words and never stops in the middle of a sentence")
                }
            }
        }
        .padding(14)
        .background(Theme.card)
        .clipShape(.rect(cornerRadius: ListenLayout.cardRadius, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: ListenLayout.cardRadius, style: .continuous).stroke(accent.opacity(0.3), lineWidth: 1))
    }
}
