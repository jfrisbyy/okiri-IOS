//
//  FeedSheets.swift
//  Okiri
//
//  The For You feed's sheets (docs/redesign-spec.md): the details sheet the
//  source pill and the "more" button open (title, source, level, topic, why
//  you're seeing it, Watch full video / Read the article / Open original,
//  Share, Not interested), and the feed settings sheet (card-type toggles,
//  "At my level" / "Stretch me", "What it learned about you", Reset), which
//  Profile reuses for "Feed preferences". FE-22: the details sheet carries the
//  card's Follow rows and the settings sheet the Following list (FollowViews.swift).
//
//  The "Say it" sheet (pass 2, "Copy the subtitle") records the learner saying
//  a subtitle line with the existing recorder and speech-to-text, then shows
//  `ShadowingScorer`'s per-word comparison (`FeedShadowing` decides each step).
//
//  Every change goes through `FeedModel`; these views only draw and call it.
//

import Foundation
import SwiftUI
import UIKit

private enum Layout {
    static let sheetRadius: CGFloat = 24
    static let barHeight: CGFloat = 10
    static let topicColumn: CGFloat = 112
    static let rowMinHeight: CGFloat = 52
    static let micButton: CGFloat = 84
    static let lineSize: CGFloat = 24
    static let wordSpacing: CGFloat = 6
    static let wordLineSpacing: CGFloat = 6
}

// MARK: - Details

/// What the source pill and the "more" button open.
struct FeedDetailsSheet: View {
    let item: FeedItem
    /// "Watch full video" (video cards), nil when there is none.
    let onWatchFull: (() -> Void)?
    /// "Read the article" (news cards), nil when there is none.
    let onReadArticle: (() -> Void)?
    /// "Open original" with the original's address.
    let onOpenOriginal: (URL) -> Void
    let onNotInterested: () -> Void
    /// The share sheet was opened (FE-2 telemetry: `FeedModel.shared`). ShareLink reports no
    /// completion, so opening the sheet is what is counted.
    var onShare: (() -> Void)? = nil
    /// FE-22: the feed, for the card's Follow rows (nil: no follow rows).
    var model: FeedModel? = nil

    @Environment(\.dismiss) private var dismiss

    private var originalURL: URL? { item.source.url.flatMap { URL(string: $0) } }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.xl) {
                header
                facts
                if let why = item.why { whySection(why) }
                if let model { FeedFollowSection(model: model, item: item) }
                if let model, item.kind.isContent { FeedDifficultyRow(model: model, item: item) }
                actions
            }
            .padding(.horizontal, Space.xl)
            .padding(.top, Space.xl)
            .padding(.bottom, Space.xxl)
        }
        .scrollIndicators(.hidden)
        .background(AuraBackground())
        .presentationDragIndicator(.visible)
    }

    private var header: some View {
        HStack(alignment: .top, spacing: Space.md) {
            VStack(alignment: .leading, spacing: Space.sm) {
                Text(item.title)
                    .scaledFont(22, weight: .bold)
                    .foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
                Label(FeedChromeRules.sourceLine(item.source), systemImage: icon(for: item.source.platform))
                    .scaledFont(15, weight: .semibold)
                    .foregroundStyle(Theme.textSecondary)
            }
            Spacer(minLength: 0)
            GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close", size: 40) { dismiss() }
        }
    }

    private var facts: some View {
        HStack(spacing: Space.sm) {
            if let level = item.level {
                GlassPill { Text(level.rawValue) }
                    .accessibilityLabel("Level \(level.rawValue)")
            }
            GlassPill {
                Image(systemName: "number")
                Text(item.topic.label)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Topic: \(item.topic.label)")
            if let minutes = item.video?.fullMinutes, item.kind == .clip {
                GlassPill { Text("\(minutes) min video") }
            }
        }
    }

    private func whySection(_ why: String) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text("Why you're seeing this")
                .scaledFont(20, weight: .semibold)
                .foregroundStyle(Theme.text)
            Text(why)
                .scaledFont(16)
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var actions: some View {
        VStack(spacing: Space.md) {
            if let onWatchFull {
                Button(action: onWatchFull) {
                    Label("Watch full video", systemImage: "play.rectangle.fill")
                }
                .buttonStyle(.okiriPrimary)
            }
            if let onReadArticle {
                Button(action: onReadArticle) {
                    Label("Read the article", systemImage: "book.fill")
                }
                .buttonStyle(.okiriPrimary)
            }
            if let url = originalURL {
                Button { onOpenOriginal(url) } label: {
                    Label("Open original", systemImage: "arrow.up.right.square")
                }
                .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
                ShareLink(item: url) {
                    Label("Share", systemImage: "square.and.arrow.up")
                }
                .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
                .simultaneousGesture(TapGesture().onEnded { onShare?() })
            }
            Button(action: onNotInterested) {
                Label("Not interested", systemImage: "hand.thumbsdown")
            }
            .buttonStyle(GlassCapsuleButtonStyle(tint: Theme.error.opacity(0.5), fullWidth: true))
            .accessibilityHint("Shows less like this and moves to the next card")
        }
    }

    private func icon(for platform: FeedPlatform) -> String {
        switch platform {
        case .youtube: return "play.rectangle"
        case .news: return "newspaper"
        case .okiri: return "sparkles"
        }
    }
}

// MARK: - Difficulty

/// "Too hard" and "Too easy" for a video or a news post. The answer moves the
/// learner's difficulty tolerance and tells the flow controller the card was a hard
/// moment (`FeedModel.difficultyAnswered`); it never changes taste.
private struct FeedDifficultyRow: View {
    let model: FeedModel
    let item: FeedItem

    @State private var answered = false

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text("How was the level?")
                .scaledFont(20, weight: .semibold)
                .foregroundStyle(Theme.text)
            HStack(spacing: Space.sm) {
                Button(action: tooHard) {
                    Label("Too hard", systemImage: "tortoise")
                }
                .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
                .accessibilityHint("Shows easier posts next")
                Button(action: tooEasy) {
                    Label("Too easy", systemImage: "hare")
                }
                .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
                .accessibilityHint("Shows harder posts next")
            }
            if answered {
                Text("Thanks. Okiri will adjust what comes next.")
                    .scaledFont(15)
                    .foregroundStyle(Theme.textSecondary)
            }
        }
    }

    private func tooHard() { answer(.tooHard) }

    private func tooEasy() { answer(.tooEasy) }

    private func answer(_ value: FeedDifficultyAnswer) {
        Haptics.select()
        answered = true
        model.difficultyAnswered(item, value)
    }
}

// MARK: - Settings

/// Feed preferences: which cards to show, the level, and what the feed has
/// learned. Shared with Profile ("Feed preferences"), which builds its own
/// `FeedModel(store:)` to pass in.
struct FeedSettingsSheet: View {
    let model: FeedModel

    @Environment(\.dismiss) private var dismiss
    @State private var confirmReset = false
    @State private var futureTargetInterests: Set<FeedTopic>

    init(model: FeedModel) {
        self.model = model
        _futureTargetInterests = State(initialValue: model.futureTargetInterests)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.xxl) {
                header
                cardTypes
                levelSection
                futureTargetInterestSection
                FollowingSection(model: model)
                NewsPreferencesSection()   // FE-14
                LearnerProfileSection(model: model)   // FE-17/FE-23: every answer editable, Kiri's memory
                FeedContextSection()   // context signals (wave 4)
                learnedSection
            }
            .padding(.horizontal, Space.xl)
            .padding(.top, Space.xl)
            .padding(.bottom, Space.xxl)
        }
        .scrollIndicators(.hidden)
        .background(AuraBackground())
        .presentationDragIndicator(.visible)
        .confirmationDialog("Reset what the feed learned?", isPresented: $confirmReset, titleVisibility: .visible) {
            Button("Reset", role: .destructive) {
                Haptics.tap()
                model.resetTaste()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Your likes, skips and topics are forgotten. Your card and level choices stay.")
        }
    }

    private var header: some View {
        HStack(alignment: .center) {
            Text("Feed settings")
                .scaledFont(30, weight: .bold)
                .tracking(-0.5)
                .foregroundStyle(Theme.text)
            Spacer(minLength: 0)
            GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close", size: 40) { dismiss() }
        }
    }

    // MARK: Card types

    private var cardTypes: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            sectionTitle("What to show")
            VStack(spacing: 0) {
                // The Today card is the feed's front door and can't be turned off.
                ForEach(FeedKind.hideableCases) { kind in
                    Toggle(isOn: shownBinding(kind)) {
                        Label(kind.label, systemImage: kind.systemImage)
                            .scaledFont(16, weight: .semibold)
                            .foregroundStyle(Theme.text)
                    }
                    .tint(Theme.primary)
                    .frame(minHeight: Layout.rowMinHeight)
                    .padding(.horizontal, Space.lg)
                    if kind != FeedKind.hideableCases.last {
                        Divider().overlay(Theme.border).padding(.leading, Space.lg)
                    }
                }
            }
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.sheetRadius, style: .continuous))
        }
    }

    private func shownBinding(_ kind: FeedKind) -> Binding<Bool> {
        Binding(
            get: { !model.isHidden(kind) },
            set: { shown in
                Haptics.select()
                model.setHidden(kind, !shown)
            }
        )
    }

    // MARK: Level

    private var levelSection: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            sectionTitle("Level")
            HStack(spacing: Space.sm) {
                levelOption("At my level", systemImage: "scope", selected: !model.stretch) { model.setStretch(false) }
                levelOption("Stretch me", systemImage: "arrow.up.right", selected: model.stretch) { model.setStretch(true) }
            }
            Text("Applies to the next cards the feed finds.")
                .scaledFont(14)
                .foregroundStyle(Theme.textMuted)
        }
    }

    private func levelOption(_ title: String, systemImage: String, selected: Bool,
                             action: @escaping () -> Void) -> some View {
        Button {
            Haptics.select()
            action()
        } label: {
            Label(title, systemImage: systemImage)
        }
        .buttonStyle(GlassCapsuleButtonStyle(tint: selected ? Theme.primary : nil, fullWidth: true))
        .accessibilityAddTraits(selected ? .isSelected : [])
    }

    @ViewBuilder
    private var futureTargetInterestSection: some View {
        let options = model.futureTargetInterestOptions
        if !options.isEmpty {
            VStack(alignment: .leading, spacing: Space.md) {
                sectionTitle("Interests for new languages")
                Text("Choose topics to help pick your first cards when you start another language.")
                    .scaledFont(14)
                    .foregroundStyle(Theme.textMuted)
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 128), spacing: Space.sm)], spacing: Space.sm) {
                    ForEach(options) { topic in
                        let selected = futureTargetInterests.contains(topic)
                        Button {
                            Haptics.select()
                            var topics = futureTargetInterests
                            if selected { topics.remove(topic) } else { topics.insert(topic) }
                            model.setFutureTargetInterests(topics)
                            futureTargetInterests = model.futureTargetInterests
                        } label: {
                            Label(topic.label, systemImage: selected ? "checkmark.circle.fill" : "circle")
                                .scaledFont(14, weight: .semibold)
                        }
                        .buttonStyle(GlassCapsuleButtonStyle(tint: selected ? Theme.primary : nil, fullWidth: true))
                        .accessibilityAddTraits(selected ? .isSelected : [])
                    }
                }
            }
        }
    }

    // MARK: Learned

    private var learnedSection: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            sectionTitle("What it learned about you")
            let topics = model.learnedTopics
            if topics.isEmpty {
                Text("Nothing yet. Like, save and watch, and the feed learns what you enjoy.")
                    .scaledFont(15)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            } else {
                VStack(spacing: Space.md) {
                    ForEach(topics) { topic in
                        topicBar(topic)
                    }
                }
                .padding(Space.lg)
                .glassSurface(in: RoundedRectangle(cornerRadius: Layout.sheetRadius, style: .continuous))
            }
            Button {
                confirmReset = true
            } label: {
                Label("Reset what it learned", systemImage: "arrow.counterclockwise")
            }
            .buttonStyle(.okiriGlass)
            .disabled(topics.isEmpty)
        }
    }

    private func topicBar(_ topic: FeedTopicAffinity) -> some View {
        HStack(spacing: Space.md) {
            Text(topic.topic.label)
                .scaledFont(15, weight: .semibold)
                .foregroundStyle(Theme.text)
                .lineLimit(1)
                .frame(width: Layout.topicColumn, alignment: .leading)
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.white.opacity(0.12))
                    Capsule()
                        .fill(topic.affinity > 0 ? Theme.primary : Theme.textMuted)
                        .frame(width: geo.size.width * CGFloat(topic.barFraction))
                }
            }
            .frame(height: Layout.barHeight)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(topic.topic.label)
        .accessibilityValue("\(Int((topic.barFraction * 100).rounded())) percent")
    }

    private func sectionTitle(_ text: String) -> some View {
        Text(text)
            .scaledFont(20, weight: .semibold)
            .foregroundStyle(Theme.text)
    }
}

// MARK: - Copy the subtitle ("Say it")

/// A subtitle line on its way to the "Say it" sheet.
struct FeedShadowingRequest: Identifiable {
    let id = UUID()
    /// The line exactly as the subtitle showed it (the video's own French), or a
    /// Say-it card's authored line.
    let line: String
    /// The card's title, for context.
    let title: String
    /// A Say-it card (D6): the English shown INSTEAD of the line until the attempt
    /// or "Show the French", so saying it is producing, not reading. Nil shows the line.
    var englishPrompt: String? = nil
    /// The learner asked to see the French (a Say-it card).
    var onReveal: (() -> Void)? = nil
    /// What was heard, for the feed model to grade and record (a Say-it card).
    var onHeard: ((String) -> Void)? = nil
}

/// "Say it": the line the learner chose, a mic, and how their attempt compares
/// with the line, word by word. Microphone states are handled as Speak handles
/// them (a denied permission offers Settings; no key or no input says why).
struct FeedShadowingSheet: View {
    let request: FeedShadowingRequest

    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.openURL) private var openURL
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var recorder = VoiceRecorder()
    @State private var stage: FeedShadowingStage = .ready
    @State private var showSettingsAlert = false
    @State private var transcribeTask: Task<Void, Never>?
    /// A Say-it card's French was shown in this sheet.
    @State private var revealed = false
    /// A guest tapped the mic: the sign-in call to action is showing (nothing was recorded).
    @State private var signInAsked = false

    /// A guest's attempt could not be heard (speech recognition needs a session): the mic asks to sign in instead.
    private var asksToSignIn: Bool { store.guestAccess(on: .card).asksToSignIn }

    /// The English stands in for the line until an attempt or a reveal (Say-it cards).
    private var hidesLine: Bool {
        request.englishPrompt != nil && !revealed && result(of: shown) == nil
    }

    /// What the sheet shows now: the recorder's live state, else the last step.
    private var shown: FeedShadowingStage {
        FeedShadowing.displayed(stage: stage, isRecording: recorder.isRecording,
                                isTranscribing: recorder.isTranscribing)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.xl) {
                header
                FeedShadowingLineCard(line: hidesLine ? (request.englishPrompt ?? request.line) : request.line,
                                      result: result(of: shown),
                                      canListen: !recorder.isRecording && !hidesLine)
                if hidesLine {
                    Button(FeedSayItFlow.revealLabel) {
                        Haptics.tap()
                        revealed = true
                        request.onReveal?()
                    }
                    .buttonStyle(.okiriGlass)
                }
                micAvailabilityCard
                if signInAsked, asksToSignIn {
                    GuestSignInCard(feature: .speaking, surface: .card)
                } else {
                    stageContent
                }
                micRow
            }
            .padding(.horizontal, Space.xl)
            .padding(.top, Space.xl)
            .padding(.bottom, Space.xxl)
        }
        .scrollIndicators(.hidden)
        .background(AuraBackground())
        .presentationDragIndicator(.visible)
        .onDisappear { tearDown() }
        .onChange(of: recorder.stoppedAtCap) { _, stopped in
            if stopped { finishRecording() }
        }
        .onChange(of: recorder.interruptedSeconds) { _, seconds in
            handleInterruption(seconds)
        }
        // Only a real backgrounding stops capture (Speak's rule, talkmedia-8-2).
        .onChange(of: scenePhase) { _, phase in
            if phase == .background { recorder.noteInterrupted() }
        }
        .alert(MicAvailability.permissionDenied.title, isPresented: $showSettingsAlert) {
            Button("Open Settings") { openSettings() }
            Button("Not now", role: .cancel) {}
        } message: {
            Text(MicAvailability.permissionDenied.message(typedAlternative: FeedShadowing.typedAlternative))
        }
    }

    // MARK: Parts

    private var header: some View {
        HStack(alignment: .top, spacing: Space.md) {
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(FeedShadowing.headline(for: shown))
                    .scaledFont(26, weight: .bold)
                    .tracking(-0.5)
                    .foregroundStyle(headlineColor)
                    .accessibilityAddTraits(.isHeader)
                Text(request.title)
                    .scaledFont(14, weight: .semibold)
                    .foregroundStyle(Theme.textSecondary)
                    .lineLimit(1)
            }
            Spacer(minLength: 0)
            GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close", size: 40) { dismiss() }
        }
    }

    private var headlineColor: Color {
        guard case .result(_, let result) = shown else { return Theme.text }
        switch result.band {
        case .match: return Theme.successText
        case .close: return Theme.warningText
        case .tryAgain: return Theme.errorText
        }
    }

    /// Settings, only where Settings is the fix (no closure-valued ternary in a view).
    private var micSettingsAction: (() -> Void)? {
        guard recorder.availability.canOpenSettings else { return nil }
        return { openSettings() }
    }

    /// The microphone's state when it is not ready: why, with Settings only
    /// where Settings is the fix.
    @ViewBuilder
    private var micAvailabilityCard: some View {
        let state = recorder.availability
        if !state.isReady {
            FeedShadowingNoticeCard(
                title: state.title,
                message: state.message(typedAlternative: FeedShadowing.typedAlternative),
                onOpenSettings: micSettingsAction
            )
        }
    }

    @ViewBuilder
    private var stageContent: some View {
        switch shown {
        case .ready:
            Text(hidesLine ? FeedSayItFlow.readyHint : "Listen to the line in your head, then tap the mic and say it.")
                .scaledFont(15)
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        case .recording:
            Text("Listening… \(SpeakRecordingCap.countdown(secondsLeft: recorder.secondsLeft)) left · tap to stop")
                .scaledFont(15, weight: .semibold)
                .foregroundStyle(Theme.text)
        case .transcribing:
            HStack(spacing: Space.sm) {
                ProgressView().tint(.white)
                Text("Checking what you said…")
                    .scaledFont(15, weight: .semibold)
                    .foregroundStyle(Theme.text)
            }
        case .result(let attempt, _):
            VStack(alignment: .leading, spacing: Space.xs) {
                Text("We heard")
                    .scaledFont(13, weight: .bold)
                    .foregroundStyle(Theme.textMuted)
                Text("“\(attempt)”")
                    .scaledFont(16)
                    .foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
                Text("Green words you said. Red ones to try again.")
                    .scaledFont(13)
                    .foregroundStyle(Theme.textSecondary)
                    .padding(.top, Space.xs)
            }
            .accessibilityElement(children: .combine)
        case .notice(let text):
            // A guest's recording was never transcribed (no session): say what signing in opens.
            FeedShadowingNoticeCard(title: nil,
                                    message: text == TalkServiceFailure.noKey.message && store.guestAccess(on: .card).asksToSignIn
                                        ? GuestAccessCopy.hint(.speaking) : text,
                                    onOpenSettings: nil)
        }
    }

    private var micRow: some View {
        let recording = recorder.isRecording
        return HStack(spacing: Space.lg) {
            ZStack {
                if recording {
                    ProgressRing(fraction: SpeakScreen.remainingFraction(secondsLeft: recorder.secondsLeft,
                                                                         capSeconds: recorder.capSeconds),
                                 lineWidth: 4, color: Theme.error)
                        .frame(width: Layout.micButton + Space.md, height: Layout.micButton + Space.md)
                        .accessibilityHidden(true)
                }
                GlassCircleButton(systemImage: recording ? "stop.fill" : "mic.fill",
                                  accessibilityLabel: FeedShadowing.micLabel(for: shown),
                                  size: Layout.micButton,
                                  tint: recording ? Theme.error : Theme.primary,
                                  action: toggleRecording)
                    .disabled(recorder.isTranscribing)
            }
            Text(FeedShadowing.micLabel(for: shown))
                .scaledFont(17, weight: .semibold)
                .foregroundStyle(Theme.text)
                .accessibilityHidden(true)
            Spacer(minLength: 0)
        }
    }

    private func result(of stage: FeedShadowingStage) -> ShadowingResult? {
        if case .result(_, let result) = stage { return result }
        return nil
    }

    // MARK: Recording

    private func toggleRecording() {
        if recorder.isRecording {
            Haptics.select()
            finishRecording()
            return
        }
        // A guest: ask to sign in; the microphone never starts and nothing is sent.
        if asksToSignIn {
            Haptics.tap()
            signInAsked = true
            return
        }
        if let notice = FeedShadowing.micNotice(for: recorder.availability) {
            Haptics.tap()
            stage = .notice(notice)
            return
        }
        Haptics.tap()
        NaturalVoice.shared.stop()
        stage = .ready
        Task {
            let started = await recorder.start(maxSeconds: FeedShadowing.recordingSeconds)
            if case .failure(let failure) = started {
                switch failure {
                case .unavailable(.permissionDenied): showSettingsAlert = true
                case .unavailable(let other): stage = .notice(FeedShadowing.micNotice(for: other) ?? FeedShadowing.micFailedNotice)
                case .audioSessionFailed: stage = .notice(FeedShadowing.micFailedNotice)
                case .alreadyRecording, .invalidScope: break
                }
            }
        }
    }

    /// Stop (or pick up the cap's stop), transcribe, compare with the line, and
    /// count a heard attempt toward the streak.
    private func finishRecording() {
        // A clip already on its way to the transcriber is the attempt.
        if !recorder.isRecording && recorder.isTranscribing { return }
        let line = request.line
        transcribeTask = Task {
            let outcome = await recorder.stopAndTranscribe(language: "fra")
            guard !Task.isCancelled else { return }
            transcribeTask = nil
            if let heard = outcome.text, let onHeard = request.onHeard {
                onHeard(heard)
            } else if FeedShadowing.countsAsLearning(outcome) {
                store.recordLearningActivity()
            }
            let next = FeedShadowing.stage(after: outcome, line: line)
            withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
                stage = next
            }
            Haptics.select()
        }
    }

    /// Something took the microphone mid-recording: compare what was captured
    /// when there is enough of it, otherwise say so (Speak's rule, talkmedia-4-3).
    private func handleInterruption(_ seconds: Int?) {
        guard let seconds else { return }
        if InterruptedRecording.isWorthTranscribing(secondsCaptured: seconds) {
            finishRecording()
        } else {
            recorder.cancel()
            stage = .notice(InterruptedRecording.notice(secondsCaptured: seconds))
        }
    }

    private func tearDown() {
        NaturalVoice.shared.stop()
        recorder.cancel()
        transcribeTask?.cancel()
        transcribeTask = nil
    }

    private func openSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) { openURL(url) }
    }
}

/// The subtitle line: plain before an attempt, word by word after it (said
/// words green, missed words red), with "Hear it".
private struct FeedShadowingLineCard: View {
    let line: String
    let result: ShadowingResult?
    let canListen: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            if let result {
                FlowLayout(spacing: Layout.wordSpacing, lineSpacing: Layout.wordLineSpacing) {
                    ForEach(result.words) { word in
                        wordView(word)
                    }
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(line)
                .accessibilityValue(spokenSummary(result))
            } else {
                Text(line)
                    .scaledSerifDisplay(Layout.lineSize, weight: .semibold)
                    .foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Button {
                Haptics.tap()
                NaturalVoice.shared.speak(line)
            } label: {
                Label("Hear it", systemImage: "speaker.wave.2.fill")
            }
            .buttonStyle(.okiriGlass)
            .disabled(!canListen)
            .accessibilityHint("Plays the line read aloud")
        }
        .padding(Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.sheetRadius, style: .continuous))
    }

    private func wordView(_ word: ShadowingWord) -> some View {
        Text(word.text)
            .underline(word.isScored && !word.matched, color: Theme.errorText.opacity(0.7))
            .scaledSerifDisplay(Layout.lineSize, weight: .semibold)
            .foregroundStyle(color(for: word))
    }

    private func color(for word: ShadowingWord) -> Color {
        guard word.isScored else { return Theme.textSecondary }
        return word.matched ? Theme.successText : Theme.errorText
    }

    private func spokenSummary(_ result: ShadowingResult) -> String {
        let missed = result.missedWords
        if missed.isEmpty { return "Every word said" }
        return "Missed: \(missed.joined(separator: ", "))"
    }
}

/// A notice in the "Say it" sheet: the mic's state or the last attempt's outcome.
private struct FeedShadowingNoticeCard: View {
    let title: String?
    let message: String
    let onOpenSettings: (() -> Void)?

    var body: some View {
        HStack(alignment: .top, spacing: Space.md) {
            Image(systemName: "mic.slash.fill")
                .scaledFont(15)
                .foregroundStyle(Theme.textSecondary)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: Space.xs) {
                if let title {
                    Text(title).scaledFont(15, weight: .bold).foregroundStyle(Theme.text)
                }
                Text(message)
                    .scaledFont(13)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                if let onOpenSettings {
                    Button {
                        Haptics.tap()
                        onOpenSettings()
                    } label: {
                        Text("Open Settings")
                            .scaledFont(13, weight: .bold)
                            .foregroundStyle(Theme.primaryText)
                            .minimumHitTarget()
                    }
                    .buttonStyle(.plain)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.sheetRadius, style: .continuous))
        .accessibilityElement(children: .contain)
    }
}
