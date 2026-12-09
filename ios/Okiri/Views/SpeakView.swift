//
//  SpeakView.swift
//  Okiri
//
//  Free, guided and written speaking practice. Recordings are capped by the
//  session length you pick (E16), transcribed, and sent for feedback; the
//  corrected and the natural phrasing land in your deck and the concepts the
//  feedback names become speaking evidence (E13). The microphone reports
//  exactly why it can't be used (permission / no speech key / no input
//  device) and every AI call has an explicit no-key / offline / error state.
//
//  Redesign (docs/redesign-spec.md, "Speak"): a prompt-first full screen on the
//  aura background. The French prompt is large with its English challenge and
//  helpful words below; a big glass mic sits at the bottom, wrapped in a
//  countdown ring with a waveform while recording, and the round ends on a
//  review screen: what we heard, the fixes, the tip and the words saved. Which
//  screen is up is `SpeakScreen.stage` (view-free, harness-tested).
//

import Foundation
import SwiftUI
import UIKit

struct SpeakView: View {
    /// Closes Speak back to Home (UX-03), drawn in Speak's own header beside the
    /// title: the section's one way out, as in Read and My words.
    let onClose: () -> Void

    /// `initialPrompt` opens Speak straight into that prompt in Guided mode (the
    /// feed's speak card); without one Speak opens in Free mode as before.
    init(onClose: @escaping () -> Void, initialPrompt: SpeakingPrompt? = nil) {
        self.onClose = onClose
        let entry = SpeakScreen.entry(for: initialPrompt)
        _mode = State(initialValue: entry.guided ? Mode.guided : Mode.free)
        _categoryIndex = State(initialValue: entry.categoryIndex)
        _promptIndex = State(initialValue: entry.promptIndex)
        _customPrompt = State(initialValue: entry.customPrompt)
    }

    @Environment(AppStore.self) private var store
    @Environment(\.openURL) private var openURL
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// The app leaving the foreground stops microphone capture (no background
    /// audio mode), so the recording has to stop with it (talkmedia-4-3).
    @Environment(\.scenePhase) private var scenePhase
    /// The mic and its ring are chrome: they grow with the text size, capped.
    @ScaledMetric(relativeTo: .title) private var chromeScaleRaw: CGFloat = 1
    @State private var mode: Mode
    @State private var selectedDuration = Tuning.speakDefaultDurationMinutes
    @State private var categoryIndex: Int
    @State private var promptIndex: Int
    /// A handed-in prompt the catalog does not hold, shown as given until the
    /// learner moves to another prompt.
    @State private var customPrompt: SpeakingPrompt?
    @State private var recorder = VoiceRecorder()
    @State private var spokenText = ""
    @State private var micNotice: String? = nil
    @State private var showSettingsAlert = false

    // Feedback (spoken or written)
    @State private var writeText = ""
    @State private var feedback: SpeakFeedback? = nil
    @State private var feedbackOutcome: AppStore.SpeakFeedbackOutcome? = nil
    @State private var feedbackLoading = false
    @State private var feedbackFailure: TalkServiceFailure? = nil
    @State private var lastRequest: (response: String, prompt: String)? = nil
    @State private var feedbackTask: Task<Void, Never>? = nil
    /// The stop → transcribe → feedback hand-off of a finished recording, kept so
    /// leaving the round (another tab, another prompt, leaving Speak) cancels a
    /// transcript still on its way (talkmedia-10-6).
    @State private var transcribeTask: Task<Void, Never>? = nil
    /// Bumped whenever a round is left; a transcript that lands under a newer
    /// round is dropped even if its task handle was lost (talkmedia-10-6).
    @State private var roundToken = 0
    @State private var captureScope: SpeechCaptureScope?
    @State private var spokenAnswerScope: SpeechCaptureScope?
    @FocusState private var writeFocused: Bool

    enum Mode { case free, guided, write }

    /// Design values for this screen (not engine constants).
    private enum Layout {
        static let gutter: CGFloat = 20
        static let titleSize: CGFloat = 32
        static let promptSize: CGFloat = 30
        static let heroRadius: CGFloat = 28
        static let cardRadius: CGFloat = 22
        static let micSize: CGFloat = 84
        static let ringSize: CGFloat = 108
        static let ringLine: CGFloat = 6
        static let scoreRing: CGFloat = 64
        static let dotSize: CGFloat = 7
    }

    private var chromeScale: CGFloat { Theme.chromeScale(chromeScaleRaw) }
    private var category: PromptCategory { SpeakingData.categories[categoryIndex] }
    private var prompt: SpeakingPrompt {
        customPrompt ?? category.prompts[min(promptIndex, category.prompts.count - 1)]
    }
    private var micState: MicAvailability { recorder.availability }
    private var feedbackAvailable: Bool { SpeakFeedbackService.hasKey }
    private var stage: SpeakScreen.Stage {
        SpeakScreen.stage(isRecording: recorder.isRecording, isTranscribing: recorder.isTranscribing,
                          feedbackLoading: feedbackLoading, hasSpokenText: !spokenText.isEmpty,
                          hasFeedback: feedback != nil, hasFailure: feedbackFailure != nil)
    }
    private static let typedAlternative = "use Write to get feedback on typed French"

    var body: some View {
        NavigationStack {
            ZStack {
                AuraBackground()
                VStack(spacing: 0) {
                    topBar
                    modePicker
                    ScrollView {
                        modeContent
                            .padding(.horizontal, Layout.gutter)
                            .padding(.top, Space.lg)
                            .padding(.bottom, Space.xxl)
                    }
                    .scrollIndicators(.hidden)
                    .scrollDismissesKeyboard(.interactively)
                    if mode != .write { micDock }
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
        // Wave 4: keep the speak-route table fresh, so the mic tap reads it without waiting.
        .task { _ = await SpeakRouteClient.shared.table() }
        .onDisappear {
            NaturalVoice.shared.stop()
            recorder.cancel()
            captureScope = nil
            // An answer still transcribing when the learner left is abandoned,
            // never graded and saved unseen (talkmedia-10-6).
            roundToken &+= 1
            transcribeTask?.cancel()
            transcribeTask = nil
            feedbackTask?.cancel()
            feedbackTask = nil
            feedbackLoading = false
        }
        .onChange(of: recorder.stoppedAtCap) { _, stopped in
            if stopped { finishRecording() }
        }
        .onChange(of: recorder.interruptedSeconds) { _, seconds in
            handleInterruption(seconds)
        }
        // Only a real backgrounding stops capture. `.inactive` also arrives for a
        // Control Centre pull-down, the app switcher preview, and losing focus on
        // iPad — none of which stop the recorder — so treating it as an
        // interruption would truncate a five-minute answer seconds in and grade
        // the fragment (talkmedia-8-2). Calls and Siri are covered by
        // `AVAudioSession.interruptionNotification`, which the recorder observes.
        .onChange(of: scenePhase) { _, phase in
            if phase == .background { recorder.noteInterrupted() }
        }
        .onChange(of: currentCaptureScope) { _, current in
            if let captureScope, current != captureScope { clearRound() }
        }
        .onChange(of: currentSpokenAnswerScope) { _, current in
            if let spokenAnswerScope, current != spokenAnswerScope { clearRound() }
        }
        .onChange(of: mode) { _, _ in
            NaturalVoice.shared.stop()
            clearRound()
        }
        // A new prompt is a new round: feedback on the previous prompt's answer
        // never stays under it, nor lands under it later (talkmedia-10-6).
        .onChange(of: promptIndex) { _, _ in
            customPrompt = nil
            clearRound()
        }
        .onChange(of: categoryIndex) { _, _ in
            customPrompt = nil
            clearRound()
        }
        .alert(MicAvailability.permissionDenied.title, isPresented: $showSettingsAlert) {
            Button("Open Settings") { openSettings() }
            Button("Not now", role: .cancel) {}
        } message: {
            Text(MicAvailability.permissionDenied.message(typedAlternative: Self.typedAlternative))
        }
    }

    private func openSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) { openURL(url) }
    }

    /// A round belongs to the mode it happened in. Switching Free / Guided /
    /// Write drops the transcript, the feedback and outcome cards, any failure,
    /// and the repeat-request guard, so the new tab never shows a fluency score
    /// for something said in another one — nor greys out "Get feedback" because
    /// the text matches a request made elsewhere (talkmedia-5-2). A recording
    /// still transcribing is part of the round and is dropped with it, so its
    /// feedback never lands in the new tab (talkmedia-10-6).
    private func clearRound() {
        if captureScope != nil { recorder.cancel() }
        captureScope = nil
        spokenAnswerScope = nil
        roundToken &+= 1
        transcribeTask?.cancel()
        transcribeTask = nil
        feedbackTask?.cancel()
        feedbackTask = nil
        feedbackLoading = false
        feedback = nil
        feedbackOutcome = nil
        feedbackFailure = nil
        spokenText = ""
        lastRequest = nil
        micNotice = nil
    }

    // MARK: - Top bar (stats bound to the store — E16)

    private var topBar: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            HStack(alignment: .center) {
                Text("Speak")
                    .tracking(-0.5)
                    .scaledFont(Layout.titleSize, weight: .heavy)
                    .foregroundStyle(Theme.text)
                    .accessibilityAddTraits(.isHeader)
                Spacer()
                SectionCloseButton(action: onClose)
            }
            ScrollView(.horizontal) {
                HStack(spacing: Space.sm) {
                    statPill("chart.line.uptrend.xyaxis", "\(store.totalMinutes(.speaking))", "total min")
                    statPill("clock", "\(store.minutesThisWeek(.speaking))", "this week")
                    statPill("text.book.closed", "\(store.speechGaps.count)", "saved")
                }
            }
            .scrollIndicators(.hidden)
        }
        .padding(.horizontal, Layout.gutter)
        .padding(.top, Space.sm)
    }

    private func statPill(_ icon: String, _ value: String, _ label: String) -> some View {
        GlassPill {
            Image(systemName: icon).foregroundStyle(Theme.primaryText).accessibilityHidden(true)
            Text(value)
            Text(label).foregroundStyle(Theme.textSecondary)
        }
        .accessibilityElement(children: .combine)
    }

    private var modePicker: some View {
        HStack(spacing: Space.xs) {
            modeButton("Free", .free, "mic.fill")
            modeButton("Guided", .guided, "lightbulb.fill")
            modeButton("Write", .write, "pencil.line")
        }
        .padding(Space.xs)
        .glassSurface(in: Capsule())
        .padding(.horizontal, Layout.gutter)
        .padding(.top, Space.md)
    }

    private func modeButton(_ title: String, _ m: Mode, _ icon: String) -> some View {
        let active = mode == m
        return Button {
            Haptics.tap()
            withAnimation(Theme.motion(.spring(response: 0.3, dampingFraction: 0.8), reduceMotion: reduceMotion)) { mode = m }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: icon).scaledFont(13, weight: .semibold).accessibilityHidden(true)
                Text(title).scaledFont(15, weight: .semibold)
            }
            .foregroundStyle(active ? Color.white : Theme.textSecondary)
            .frame(maxWidth: .infinity, minHeight: Theme.minimumHitTarget)
            .background(Capsule().fill(active ? Theme.primary : Color.clear))
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(title) mode")
        .accessibilityAddTraits(active ? .isSelected : [])
    }

    @ViewBuilder
    private var modeContent: some View {
        switch mode {
        case .free: speakContent(guided: false)
        case .guided: speakContent(guided: true)
        case .write: writeSection
        }
    }

    // MARK: - Free / Guided (prompt → recording → review)

    @ViewBuilder
    private func speakContent(guided: Bool) -> some View {
        VStack(alignment: .leading, spacing: Space.xl) {
            switch stage {
            case .prompt, .recording:
                if guided { guidedPrompt } else { freeBrief }
                if !feedbackAvailable { unavailableCard }
                micNoticeCard
            case .review:
                promptSummary(guided: guided)
                reviewSection
                if guided { nextPromptButton }
            }
        }
    }

    // MARK: Free

    private var freeBrief: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            VStack(alignment: .leading, spacing: Space.sm) {
                Text("Speak freely")
                    .tracking(-0.4)
                    .scaledFont(Layout.promptSize, weight: .bold)
                    .foregroundStyle(Theme.text)
                Text("Talk about anything in French. Recording stops automatically at the length you pick.")
                    .scaledFont(16)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            durationPicker
            ideasCard
        }
    }

    /// The session length is a hard recording cap (E16): a glass segmented
    /// control over `SpeakingData.freeDurations` (minutes from `Tuning`).
    private var durationPicker: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text("Session length").scaledFont(20, weight: .semibold).foregroundStyle(Theme.text)
            HStack(spacing: Space.xs) {
                ForEach(SpeakingData.freeDurations, id: \.value) { d in
                    durationButton(value: d.value, label: d.label, description: d.description)
                }
            }
            .padding(Space.xs)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        }
    }

    private func durationButton(value: Int, label: String, description: String) -> some View {
        let active = selectedDuration == value
        return Button {
            Haptics.tap(); selectedDuration = value
        } label: {
            VStack(spacing: 2) {
                Text(label).scaledFont(16, weight: .bold)
                    .foregroundStyle(active ? Color.white : Theme.text)
                Text(description).scaledFont(11, weight: .medium)
                    .foregroundStyle(active ? Color.white.opacity(0.85) : Theme.textSecondary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
            }
            .frame(maxWidth: .infinity, minHeight: Theme.minimumHitTarget)
            .padding(.vertical, Space.sm)
            .background(RoundedRectangle(cornerRadius: Layout.cardRadius - Space.xs, style: .continuous)
                .fill(active ? Theme.primary : Color.clear))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(recorder.isRecording)
        .accessibilityLabel("\(label), \(description)")
        .accessibilityAddTraits(active ? .isSelected : [])
    }

    private var ideasCard: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Label("Ideas to get you going", systemImage: "sparkles")
                .scaledFont(15, weight: .semibold)
                .foregroundStyle(Theme.primaryText)
            ForEach(SpeakingData.tips, id: \.self) { tip in
                HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
                    Circle().fill(Theme.primary).frame(width: 6, height: 6).accessibilityHidden(true)
                    Text(tip).scaledFont(16).foregroundStyle(Theme.text)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .padding(Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
    }

    // MARK: Guided

    private var guidedPrompt: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            if !recorder.isRecording { categoryChips }
            promptHero
            if !recorder.isRecording, customPrompt == nil { promptNav }
            guidedCapPill
        }
    }

    private var categoryChips: some View {
        ScrollView(.horizontal) {
            HStack(spacing: Space.sm) {
                ForEach(Array(SpeakingData.categories.enumerated()), id: \.element.id) { idx, cat in
                    categoryChip(idx, cat)
                }
            }
        }
        .scrollIndicators(.hidden)
    }

    private func categoryChip(_ idx: Int, _ cat: PromptCategory) -> some View {
        let active = categoryIndex == idx && customPrompt == nil
        return Button {
            Haptics.tap()
            customPrompt = nil
            categoryIndex = idx; promptIndex = 0
        } label: {
            HStack(spacing: 6) {
                Image(systemName: cat.icon).scaledFont(13, weight: .semibold)
                    .foregroundStyle(active ? Color.white : cat.color)
                    .accessibilityHidden(true)
                Text(cat.name).scaledFont(14, weight: .semibold).foregroundStyle(Color.white)
                Text(cat.cefr + "+").scaledFont(11, weight: .bold)
                    .foregroundStyle(Color.white.opacity(0.8))
            }
            .padding(.horizontal, 14)
            .frame(minHeight: Theme.minimumHitTarget)
            .glassSurface(in: Capsule(), tint: active ? cat.color : nil, interactive: true)
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(active ? .isSelected : [])
    }

    /// The prompt itself, given the middle of the screen: the French large,
    /// the English challenge under it, then the helpful words.
    private var promptHero: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            HStack(spacing: Space.sm) {
                Image(systemName: category.icon).scaledFont(13, weight: .semibold)
                    .foregroundStyle(category.color).accessibilityHidden(true)
                Text(customPrompt == nil ? category.name : "Speaking prompt")
                    .scaledFont(13, weight: .semibold).foregroundStyle(Theme.textSecondary)
                Spacer()
                if customPrompt == nil {
                    Text("\(promptIndex + 1) of \(category.prompts.count)")
                        .scaledFont(13, weight: .semibold).foregroundStyle(Theme.textSecondary)
                }
            }
            Text(prompt.text)
                .tracking(-0.3)
                .scaledFont(Layout.promptSize, weight: .bold)
                .foregroundStyle(Theme.text)
                .lineSpacing(2)
                .fixedSize(horizontal: false, vertical: true)
            if !prompt.challenge.isEmpty {
                HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
                    Image(systemName: "target").scaledFont(14).foregroundStyle(Theme.primaryText)
                        .accessibilityHidden(true)
                    Text(prompt.challenge).scaledFont(17, weight: .medium).foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            if !prompt.vocabularyFocus.isEmpty {
                VStack(alignment: .leading, spacing: Space.sm) {
                    Text("Helpful words").scaledFont(13, weight: .semibold).foregroundStyle(Theme.textSecondary)
                    FlowChips(items: prompt.vocabularyFocus, color: category.color)
                }
            }
        }
        .padding(Space.xl)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(colors: [category.color.opacity(0.28), Color.clear],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .clipShape(RoundedRectangle(cornerRadius: Layout.heroRadius, style: .continuous))
        )
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.heroRadius, style: .continuous))
    }

    private var promptNav: some View {
        HStack {
            GlassCircleButton(systemImage: "chevron.left", accessibilityLabel: "Previous prompt",
                              foreground: promptIndex == 0 ? Theme.textMuted : Color.white) {
                Haptics.tap()
                if promptIndex > 0 { withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { promptIndex -= 1 } }
            }
            .disabled(promptIndex == 0)
            Spacer()
            HStack(spacing: 6) {
                ForEach(0..<category.prompts.count, id: \.self) { i in
                    Circle().fill(i == promptIndex ? category.color : Color.white.opacity(0.22))
                        .frame(width: Layout.dotSize, height: Layout.dotSize)
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Prompt \(promptIndex + 1) of \(category.prompts.count)")
            Spacer()
            GlassCircleButton(systemImage: "chevron.right", accessibilityLabel: "Next prompt",
                              foreground: promptIndex == category.prompts.count - 1 ? Theme.textMuted : Color.white) {
                Haptics.tap()
                if promptIndex < category.prompts.count - 1 { withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { promptIndex += 1 } }
            }
            .disabled(promptIndex == category.prompts.count - 1)
        }
    }

    /// Guided answers have one fixed cap (`Tuning.speakGuidedRecordingSeconds`).
    private var guidedCapPill: some View {
        GlassPill {
            Image(systemName: "timer").accessibilityHidden(true)
            Text("Up to \(SpeakRecordingCap.countdown(secondsLeft: Tuning.speakGuidedRecordingSeconds)) per answer")
        }
        .accessibilityElement(children: .combine)
    }

    // MARK: Review (what we heard, fixes, tip, words saved)

    /// The prompt the answer belongs to, kept small above the review.
    private func promptSummary(guided: Bool) -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            Text(guided ? "You answered" : "Free speech")
                .scaledFont(13, weight: .semibold).foregroundStyle(Theme.textSecondary)
            Text(guided ? prompt.text : "\(selectedDuration) min session")
                .scaledFont(20, weight: .semibold).foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var reviewSection: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            micNoticeCard
            if recorder.isTranscribing { progressRow("Transcribing your speech…") }
            if !spokenText.isEmpty { heardCard }
            if feedbackLoading { progressRow("Getting feedback…") }
            if !feedbackAvailable, feedbackFailure != .noKey { unavailableCard }
            feedbackResults
        }
    }

    /// After a guided answer, the way on to the next prompt in the category.
    @ViewBuilder
    private var nextPromptButton: some View {
        if customPrompt == nil, !recorder.isTranscribing, !feedbackLoading,
           promptIndex < category.prompts.count - 1 {
            Button {
                Haptics.tap()
                withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { promptIndex += 1 }
            } label: {
                Label("Next prompt", systemImage: "arrow.right")
            }
            .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
        }
    }

    private func progressRow(_ text: String) -> some View {
        HStack(spacing: Space.md) {
            ProgressView().tint(Theme.primary).accessibilityHidden(true)
            Text(text).scaledFont(15).foregroundStyle(Theme.textSecondary)
        }
        .padding(.horizontal, Space.lg)
        .frame(minHeight: Theme.minimumHitTarget)
        .glassSurface(in: Capsule())
        .accessibilityElement(children: .combine)
    }

    private var heardCard: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Label("What we heard", systemImage: "ear")
                .scaledFont(13, weight: .semibold).foregroundStyle(Theme.textSecondary)
            Text(spokenText).scaledFont(19, weight: .medium).foregroundStyle(Theme.text)
                .lineSpacing(2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
    }

    // MARK: - Write & get feedback

    private var writeSection: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            VStack(alignment: .leading, spacing: Space.sm) {
                Text("Write it")
                    .tracking(-0.4)
                    .scaledFont(Layout.promptSize, weight: .bold)
                    .foregroundStyle(Theme.text)
                Text("Respond in French and get corrections, a fluency note, and a more natural phrasing.")
                    .scaledFont(16).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            if !feedbackAvailable { unavailableCard }

            writePromptCard
            writeEditor

            Button {
                runFeedback(for: writeText, prompt: prompt.text)
            } label: {
                HStack(spacing: 10) {
                    if feedbackLoading { ProgressView().tint(.white).accessibilityHidden(true) }
                    else { Image(systemName: "sparkles").accessibilityHidden(true) }
                    Text(feedbackLoading ? "Checking your French…" : "Get feedback")
                }
            }
            .buttonStyle(.okiriPrimary)
            .disabled(!canGetFeedback)

            feedbackResults
        }
    }

    private var writePromptCard: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            HStack {
                Text("Respond to this").scaledFont(13, weight: .semibold).foregroundStyle(Theme.textSecondary)
                Spacer()
                Button {
                    Haptics.tap()
                    promptIndex = (promptIndex + 1) % category.prompts.count
                } label: {
                    Label("New prompt", systemImage: "shuffle")
                        .scaledFont(13, weight: .semibold).foregroundStyle(Theme.primaryText)
                        .frame(minHeight: Theme.minimumHitTarget)
                }
                .buttonStyle(.plain)
            }
            Text(prompt.text).scaledFont(22, weight: .semibold).foregroundStyle(Theme.text)
                .lineSpacing(2)
                .fixedSize(horizontal: false, vertical: true)
            if !prompt.challenge.isEmpty {
                Text(prompt.challenge).scaledFont(15).foregroundStyle(Theme.textSecondary)
            }
        }
        .padding(Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(colors: [category.color.opacity(0.24), Color.clear],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .clipShape(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        )
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
    }

    private var writeEditor: some View {
        ZStack(alignment: .topLeading) {
            if writeText.isEmpty {
                Text("Write your answer in French…")
                    .scaledFont(17).foregroundStyle(Theme.textMuted)
                    .padding(.horizontal, 14).padding(.vertical, 14)
                    .accessibilityHidden(true)
            }
            TextEditor(text: $writeText)
                .scaledFont(17)
                .foregroundStyle(Theme.text)
                .scrollContentBackground(.hidden)
                .frame(minHeight: 140)
                .padding(.horizontal, 10).padding(.vertical, 6)
                .focused($writeFocused)
                .autocorrectionDisabled()
                .accessibilityLabel("Your answer in French")
        }
        .background(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous).fill(Theme.backgroundTertiary.opacity(0.85)))
        .overlay(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous).stroke(Theme.border, lineWidth: 1))
    }

    private var canGetFeedback: Bool {
        feedbackAvailable && !writeText.trimmingCharacters(in: .whitespaces).isEmpty
            && !feedbackLoading && !isRepeatRequest
    }

    /// The answer on screen is already graded and unchanged: asking again would
    /// book a second miss on the same card (talkmedia-4-4), so the button greys
    /// out rather than staying lit and doing nothing when tapped.
    private var isRepeatRequest: Bool {
        guard feedback != nil, let lastRequest else { return false }
        return lastRequest.response == writeText.trimmingCharacters(in: .whitespacesAndNewlines)
            && lastRequest.prompt == prompt.text
    }

    // MARK: - Feedback flow (E13 / E26)

    /// Send a response for feedback. Bounded by `Tuning.speakFeedbackTimeout`;
    /// a failure is shown with its reason and a Retry.
    private func runFeedback(for response: String, prompt promptText: String, scope: SpeechCaptureScope? = nil) {
        let text = response.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty, !feedbackLoading, scope == nil || currentSpokenAnswerScope == scope else { return }
        // One attempt, one round: asking again for feedback on text that is
        // already graded on screen would book a second miss on the same card
        // (talkmedia-4-4). A retry after a failure still runs — no feedback is
        // showing then.
        if feedback != nil, let lastRequest, lastRequest.response == text, lastRequest.prompt == promptText { return }
        guard feedbackAvailable else { feedbackFailure = .noKey; return }
        Haptics.select()
        writeFocused = false
        feedbackLoading = true
        feedbackFailure = nil
        feedback = nil
        feedbackOutcome = nil
        lastRequest = (text, promptText)
        let level = store.learnerLevel
        let concepts = store.concepts
        let round = roundToken
        feedbackTask?.cancel()
        feedbackTask = Task {
            let result = await SpeakFeedbackService.evaluate(response: text, prompt: promptText, level: level, concepts: concepts)
            guard !Task.isCancelled, round == roundToken,
                  scope == nil || currentSpokenAnswerScope == scope else { return }
            feedbackLoading = false
            switch result {
            case .success(let fb):
                Haptics.success()
                let outcome = store.recordSpeakFeedback(original: text, feedback: fb, promptText: promptText)
                withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
                    feedback = fb
                    feedbackOutcome = outcome
                }
                // The feedback call just succeeded, so the same service is reachable:
                // fill in any deck cards still waiting for a meaning (this round's
                // if the model gave none, or older offline captures).
                if !store.pendingTranslations.isEmpty {
                    await store.resolvePendingTranslations(using: TranslationService.lookup(term:context:))
                }
            case .failure(let failure):
                feedbackFailure = failure
            }
        }
    }

    private func retryFeedback() {
        guard let lastRequest else { return }
        runFeedback(for: lastRequest.response, prompt: lastRequest.prompt, scope: spokenAnswerScope)
    }

    @ViewBuilder
    private var feedbackResults: some View {
        if let failure = feedbackFailure { failureCard(failure) }
        if let feedback { feedbackCard(feedback) }
        if let outcome = feedbackOutcome { outcomeCard(outcome) }
    }

    private func failureCard(_ failure: TalkServiceFailure) -> some View {
        HStack(alignment: .top, spacing: Space.md) {
            Image(systemName: failure == .offline ? "wifi.slash" : "exclamationmark.triangle.fill")
                .scaledFont(15).foregroundStyle(Theme.errorText).accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 3) {
                Text(failure.title).scaledFont(15, weight: .bold).foregroundStyle(Theme.text)
                Text(failure.message).scaledFont(13).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if failure.isRetryable, lastRequest != nil {
                Button("Retry") { Haptics.tap(); retryFeedback() }
                    .buttonStyle(GlassCapsuleButtonStyle(tint: Theme.error))
            }
        }
        .padding(Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous), tint: Theme.error.opacity(0.35))
    }

    /// The build has no AI key: say so once, plainly, instead of a dead button.
    private var unavailableCard: some View {
        HStack(alignment: .top, spacing: Space.md) {
            Image(systemName: "bolt.slash.fill").scaledFont(15).foregroundStyle(Theme.warningText).accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 3) {
                Text("Feedback isn't available in this build").scaledFont(15, weight: .bold).foregroundStyle(Theme.text)
                Text("AI feedback needs the tutor service, which isn't included here. You can still practice out loud and review your saved phrases.")
                    .scaledFont(13).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous), tint: Theme.warning.opacity(0.3))
    }

    /// What the feedback left behind: saved phrases and concept evidence (E13).
    private func outcomeCard(_ outcome: AppStore.SpeakFeedbackOutcome) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Label("Words saved", systemImage: "tray.and.arrow.down")
                .scaledFont(13, weight: .semibold).foregroundStyle(Theme.textSecondary)
            HStack(alignment: .top, spacing: Space.sm) {
                Image(systemName: outcome.tooLongToSave ? "text.alignleft"
                        : (outcome.savedCount > 0 ? "tray.and.arrow.down.fill" : "checkmark.circle"))
                    .scaledFont(15)
                    .foregroundStyle(outcome.tooLongToSave ? Theme.textSecondary : Theme.successText)
                    .accessibilityHidden(true)
                Text(outcomeHeadline(outcome)).scaledFont(15, weight: .semibold).foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
            }
            // Only concepts with material behind them are named, the strengths
            // as much as the misses (store-6-3, talkmedia-10-7).
            if !outcome.surfacedMissedConceptIds.isEmpty || !outcome.surfacedStrongConceptIds.isEmpty {
                FlowChips(items: outcome.surfacedMissedConceptIds.compactMap { store.concept($0)?.name }.map { "Work on: \($0)" }
                          + outcome.surfacedStrongConceptIds.compactMap { store.concept($0)?.name }.map { "Solid: \($0)" },
                          color: Theme.secondary)
            }
        }
        .padding(Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous), tint: Theme.success.opacity(0.22))
    }

    /// What the round left in the deck, in the learner's terms — including the
    /// two cases the deck's own rule creates: a correction too long to be a card,
    /// and one that was shortened to the part that changed (talkmedia-4-1).
    private func outcomeHeadline(_ outcome: AppStore.SpeakFeedbackOutcome) -> String {
        if outcome.repeatedSubmission { return "Same answer as last time — nothing recorded twice." }
        switch (outcome.savedCount, outcome.duplicateCount) {
        case (0, 0) where outcome.tooLongToSave:
            return "Too long to save as a card — a card holds a word or a short phrase, so read the correction above instead."
        case (0, 0): return "Nothing new to save — your line was already good."
        case (0, _): return "These phrases are already in \(HomeCopy.myWordsTitle)."
        case (1, _) where outcome.shortened: return "Saved the part we corrected as 1 phrase."
        case (1, _): return "Saved 1 phrase to \(HomeCopy.myWordsTitle)."
        default: return "Saved \(outcome.savedCount) phrases to \(HomeCopy.myWordsTitle)."
        }
    }

    private func feedbackCard(_ f: SpeakFeedback) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            scoreHeader(f.score)
            Text("Fixes").scaledFont(20, weight: .semibold).foregroundStyle(Theme.text)
                .accessibilityAddTraits(.isHeader)
            feedbackRow("checkmark.circle.fill", Theme.successText, "Corrected", f.corrected, speakable: true)
            if !f.natural.isEmpty {
                feedbackRow("sparkles", Theme.primaryText, "More natural", f.natural, speakable: true)
            }
            if !f.note.isEmpty {
                feedbackRow("lightbulb.fill", Theme.warningText, "Tip", f.note, speakable: false)
            }
        }
        .reducedMotionTransition(AnyTransition.move(edge: .bottom).combined(with: .opacity))
    }

    private func scoreHeader(_ score: Int) -> some View {
        HStack(spacing: Space.lg) {
            ProgressRing(fraction: Double(score) / 100, lineWidth: Layout.ringLine, color: scoreColor(score)) {
                Text("\(score)").scaledFont(20, weight: .heavy).foregroundStyle(Theme.text)
            }
            .frame(width: Layout.scoreRing * chromeScale, height: Layout.scoreRing * chromeScale)
            VStack(alignment: .leading, spacing: 2) {
                Text("Fluency").scaledFont(17, weight: .semibold).foregroundStyle(Theme.text)
                Text("out of 100").scaledFont(13).foregroundStyle(Theme.textSecondary)
            }
            Spacer(minLength: 0)
        }
        .padding(Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Fluency")
        .accessibilityValue("\(score) out of 100")
    }

    private func feedbackRow(_ icon: String, _ color: Color, _ label: String, _ text: String, speakable: Bool) -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            HStack(spacing: 6) {
                Image(systemName: icon).scaledFont(13).foregroundStyle(color).accessibilityHidden(true)
                Text(label).scaledFont(13, weight: .bold).foregroundStyle(color)
                Spacer()
                if speakable {
                    Button { Haptics.tap(); NaturalVoice.shared.speak(text) } label: {
                        Image(systemName: "speaker.wave.2.fill").scaledFont(13).foregroundStyle(color)
                            .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Hear \(label.lowercased()) phrasing")
                }
            }
            Text(text).scaledFont(18, weight: .medium).foregroundStyle(Theme.text)
                .lineSpacing(2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, Space.lg)
        .padding(.vertical, Space.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
    }

    private func scoreColor(_ score: Int) -> Color {
        if score >= Tuning.speakScoreStrongFloor { return Theme.success }
        if score >= Tuning.speakScoreFairFloor { return Theme.warning }
        return Theme.error
    }

    // MARK: - Microphone (speech-to-text)

    private var currentPromptText: String {
        mode == .guided ? prompt.text : ""
    }

    private func makeCaptureScope(sessionID: String) -> SpeechCaptureScope? {
        let activityID: String
        switch mode {
        case .free: activityID = "free"
        case .guided: activityID = prompt.id
        case .write: return nil
        }
        return store.speechCaptureScope(origin: .speak(activityID), sessionID: sessionID)
    }

    private var currentCaptureScope: SpeechCaptureScope? {
        guard let captureScope else { return nil }
        return makeCaptureScope(sessionID: captureScope.sessionID)
    }

    private var currentSpokenAnswerScope: SpeechCaptureScope? {
        guard let spokenAnswerScope else { return nil }
        return makeCaptureScope(sessionID: spokenAnswerScope.sessionID)
    }

    private func toggleRecording() {
        if recorder.isRecording {
            Haptics.select()
            finishRecording()
            return
        }
        let state = micState
        guard state.isReady || state == .permissionDenied else {
            Haptics.tap()
            micNotice = state.message(typedAlternative: Self.typedAlternative)
            return
        }
        guard captureScope == nil, scenePhase != .background,
              let scope = makeCaptureScope(sessionID: UUID().uuidString) else { return }
        captureScope = scope
        spokenAnswerScope = nil
        lastRequest = nil
        Haptics.tap()
        micNotice = nil
        spokenText = ""
        feedback = nil
        feedbackOutcome = nil
        feedbackFailure = nil
        NaturalVoice.shared.stop()
        let cap = mode == .free ? SpeakRecordingCap.seconds(forMinutes: selectedDuration) : Tuning.speakGuidedRecordingSeconds
        Task {
            // One journal path (wave 4): the routing table picks the recogniser; chunked
            // languages upload while the learner speaks, the rest transcribe on stop.
            let table = await SpeakRouteClient.shared.cachedTable()
            guard captureScope == scope else { return }
            guard currentCaptureScope == scope, scenePhase != .background else {
                captureScope = nil
                return
            }
            let plan = SpeakTranscriptPlan.journal(language: scope.targetLanguage, nativeLanguage: scope.nativeLanguage,
                                                   table: table)
            guard plan.isAvailable else {
                captureScope = nil
                micNotice = SpeakTranscriptCopy.unavailable
                return
            }
            let result = await recorder.start(maxSeconds: cap, scope: scope, route: .transcript(plan, consent: "none"),
                                              currentScope: { currentCaptureScope })
            guard captureScope == scope else { return }
            if case .failure(let failure) = result {
                captureScope = nil
                switch failure {
                case .unavailable(.permissionDenied): showSettingsAlert = true
                case .unavailable(let other): micNotice = other.message(typedAlternative: Self.typedAlternative)
                case .audioSessionFailed: micNotice = "The microphone couldn't start. Try again, or use Write."
                case .alreadyRecording, .invalidScope: break
                }
            }
        }
    }

    /// Stop (or pick up the cap's stop), transcribe, and ask for feedback.
    private func finishRecording() {
        // A clip already on its way to the transcriber is the answer: a second
        // stop (the cap firing as the learner taps) has nothing new to send.
        guard transcribeTask == nil, let scope = captureScope else { return }
        let promptText = currentPromptText
        let round = roundToken
        transcribeTask = Task {
            let result = await recorder.finish(scope: scope)
            guard !Task.isCancelled, round == roundToken, captureScope == scope else { return }
            let stillCurrent = currentCaptureScope == scope
            captureScope = nil
            transcribeTask = nil
            guard stillCurrent, let outcome = result?.outcome else { return }
            switch outcome {
            case .text(let text):
                spokenAnswerScope = scope
                withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) { spokenText = text }
                if feedbackAvailable {
                    runFeedback(for: text, prompt: promptText, scope: scope)
                } else {
                    feedbackFailure = .noKey
                }
            case .nothingHeard, .failed:
                micNotice = outcome.message
            }
        }
    }

    /// Something took the microphone mid-recording (a call, Siri, leaving the
    /// app). Say so, naming how much was captured, and only send that fragment
    /// for feedback when there is enough of it to grade — never silently treat a
    /// few seconds as the whole answer (talkmedia-4-3).
    private func handleInterruption(_ seconds: Int?) {
        guard let seconds else { return }
        micNotice = InterruptedRecording.notice(secondsCaptured: seconds)
        if InterruptedRecording.isWorthTranscribing(secondsCaptured: seconds) {
            finishRecording()
        } else {
            recorder.cancel()
            captureScope = nil
        }
    }

    /// The microphone's state when it is not ready (E14): three distinct
    /// notices, with the Settings link only where Settings is the fix.
    @ViewBuilder
    private var micNoticeCard: some View {
        let state = micState
        if !state.isReady {
            HStack(alignment: .top, spacing: Space.md) {
                Image(systemName: "mic.slash.fill").scaledFont(15).foregroundStyle(Theme.textSecondary).accessibilityHidden(true)
                VStack(alignment: .leading, spacing: Space.xs) {
                    Text(state.title).scaledFont(15, weight: .bold).foregroundStyle(Theme.text)
                    Text(state.message(typedAlternative: Self.typedAlternative))
                        .scaledFont(13).foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                    if state.canOpenSettings {
                        Button { Haptics.tap(); openSettings() } label: {
                            Text("Open Settings").scaledFont(13, weight: .bold).foregroundStyle(Theme.primaryText)
                                .minimumHitTarget()
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(Space.lg)
            .frame(maxWidth: .infinity, alignment: .leading)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        } else if let micNotice {
            HStack(alignment: .top, spacing: Space.md) {
                Image(systemName: "exclamationmark.circle").scaledFont(15).foregroundStyle(Theme.errorText).accessibilityHidden(true)
                Text(micNotice).scaledFont(13).foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(Space.lg)
            .frame(maxWidth: .infinity, alignment: .leading)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous), tint: Theme.error.opacity(0.3))
        }
    }

    // MARK: - Mic dock (real recording state, capped — E15 / E16)

    /// What the mic says right now: the countdown while recording, the work in
    /// flight, why it can't be used, or what tapping it starts.
    private var micTitle: String {
        let state = micState
        let usable = state.isReady || state == .permissionDenied
        if recorder.isRecording {
            return "Listening… \(SpeakRecordingCap.countdown(secondsLeft: recorder.secondsLeft)) left · tap to stop"
        } else if recorder.isTranscribing || feedbackLoading {
            return recorder.isTranscribing ? "Transcribing…" : "Getting feedback…"
        } else if !usable {
            return state.title
        } else if state == .permissionDenied {
            return "Allow microphone access"
        } else if stage == .review {
            return "Record again"
        } else {
            return mode == .free ? "Start Free Speech" : "Start with This Prompt"
        }
    }

    private var micDock: some View {
        let recording = recorder.isRecording
        return VStack(spacing: Space.md) {
            if recording {
                SpeakWaveform(color: Theme.errorText)
                    .padding(.horizontal, Layout.gutter * 2)
            }
            micButton
            Text(micTitle)
                .scaledFont(15, weight: .semibold)
                .foregroundStyle(recording ? Theme.errorText : Theme.textSecondary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
                .padding(.horizontal, Layout.gutter)
                .accessibilityHidden(true)
        }
        .padding(.top, Space.md)
        .padding(.bottom, Space.lg)
        .frame(maxWidth: .infinity)
    }

    private var micButton: some View {
        let state = micState
        let recording = recorder.isRecording
        let busy = (!recording && captureScope != nil) || recorder.isTranscribing || feedbackLoading
        let usable = state.isReady || state == .permissionDenied
        let tint: Color? = recording ? Theme.error : (usable ? Theme.primary : nil)
        return Button {
            toggleRecording()
        } label: {
            ZStack {
                if recording {
                    ProgressRing(fraction: SpeakScreen.remainingFraction(secondsLeft: recorder.secondsLeft,
                                                                         capSeconds: recorder.capSeconds),
                                 lineWidth: Layout.ringLine, color: Theme.error)
                        .frame(width: Layout.ringSize * chromeScale, height: Layout.ringSize * chromeScale)
                }
                Group {
                    if busy {
                        ProgressView().tint(.white)
                    } else {
                        Image(systemName: recording ? "stop.fill" : (usable ? "mic.fill" : "mic.slash.fill"))
                            .font(.system(size: Layout.micSize * chromeScale * 0.36, weight: .semibold))
                            .foregroundStyle(usable ? Color.white : Theme.textMuted)
                    }
                }
                .frame(width: Layout.micSize * chromeScale, height: Layout.micSize * chromeScale)
                .glassSurface(in: Circle(), tint: tint, interactive: true)
            }
            .frame(width: Layout.ringSize * chromeScale, height: Layout.ringSize * chromeScale)
            .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .disabled(!usable || busy)
        .pressable()
        .accessibilityLabel(micTitle)
        .accessibilityHint(usable ? "" : state.message(typedAlternative: Self.typedAlternative))
    }
}

/// The waveform under the recording mic. The recorder exposes no input level,
/// so this is motion that says "listening", not a meter; Reduce Motion holds it
/// still.
private struct SpeakWaveform: View {
    let color: Color
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private enum Layout {
        static let bars = 28
        static let barWidth: CGFloat = 3
        static let spacing: CGFloat = 3
        static let minHeight: CGFloat = 4
        static let maxHeight: CGFloat = 34
        static let speed: Double = 6
        static let barPhase: Double = 0.55
    }

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30.0, paused: reduceMotion)) { context in
            let t = context.date.timeIntervalSinceReferenceDate
            HStack(alignment: .center, spacing: Layout.spacing) {
                ForEach(0..<Layout.bars, id: \.self) { i in
                    Capsule()
                        .fill(color)
                        .frame(width: Layout.barWidth, height: barHeight(i, t))
                }
            }
            .frame(maxWidth: .infinity)
        }
        .frame(height: Layout.maxHeight)
        .accessibilityHidden(true)
    }

    private func barHeight(_ index: Int, _ time: TimeInterval) -> CGFloat {
        let phase = (reduceMotion ? 0 : time * Layout.speed) + Double(index) * Layout.barPhase
        let wave = (sin(phase) + sin(phase * 0.47 + Double(index))) / 2
        return Layout.minHeight + (Layout.maxHeight - Layout.minHeight) * CGFloat((wave + 1) / 2)
    }
}

/// Simple wrapping chips row for vocabulary tags: glass capsules.
struct FlowChips: View {
    let items: [String]
    var color: Color = Theme.primary
    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 96), spacing: 8, alignment: .leading)], alignment: .leading, spacing: 8) {
            ForEach(items, id: \.self) { word in
                Text(word)
                    .scaledFont(14, weight: .semibold)
                    .italic()
                    .foregroundStyle(Theme.readableOnTint(color))
                    .lineLimit(2)
                    .padding(.horizontal, 12).padding(.vertical, 7)
                    .glassSurface(in: Capsule(), tint: color.opacity(0.5))
            }
        }
    }
}
