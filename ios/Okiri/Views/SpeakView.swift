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
//  Native kit (design/native-kit/references/interaction/speaking.jpg, "Open
//  speaking prompt" and "Speaking & support"): a prompt-first page of warm
//  paper. The prompt is set large in the editorial serif with its challenge and
//  helpful words below and a full-width dark green start bar at the bottom;
//  while recording, a status row with the elapsed time, the live hint in a pale
//  green note with an amber bar, the waveform, and Pause beside Finish. The
//  round ends on a review: what we heard, the fixes, the tip and the words
//  saved. Which screen is up is `SpeakScreen.stage` (view-free, harness-tested).
//

import Combine
import Foundation
import SwiftUI
import UIKit

struct SpeakView: View {
    /// Closes Speak back to Home (UX-03), drawn in Speak's own header beside the
    /// title: the section's one way out, as in Read and My words.
    let onClose: () -> Void
    private let suppliedPromptIsCustom: Bool
    /// Set only when the feed's speak post hosts Speak in place
    /// (`init(embeddedPrompt:insets:isActive:)`): the page's chrome insets.
    private let embeddedInsets: FeedChromeInsets?
    /// The embedded post is the feed's settled current page and the feed is
    /// active. Always true for the full-screen Speak.
    private let isActive: Bool

    /// `initialPrompt` opens Speak straight into that prompt in Guided mode;
    /// without one Speak opens in Free mode as before.
    init(onClose: @escaping () -> Void, initialPrompt: SpeakingPrompt? = nil) {
        self.init(onClose: onClose, initialPrompt: initialPrompt, embeddedInsets: nil, isActive: true)
    }

    /// The feed's open speaking prompt: the same Guided round on `embeddedPrompt`,
    /// drawn compactly inside the post (`embeddedBody`) with no header, mode
    /// switch, pickers or prompt stepping. Leaving the page keeps what was said.
    init(embeddedPrompt: SpeakingPrompt, insets: FeedChromeInsets, isActive: Bool) {
        self.init(onClose: {}, initialPrompt: embeddedPrompt, embeddedInsets: insets, isActive: isActive)
    }

    private init(onClose: @escaping () -> Void, initialPrompt: SpeakingPrompt?,
                 embeddedInsets: FeedChromeInsets?, isActive: Bool) {
        self.onClose = onClose
        self.embeddedInsets = embeddedInsets
        self.isActive = isActive
        let entry = SpeakScreen.entry(for: initialPrompt)
        _mode = State(initialValue: entry.guided ? Mode.guided : Mode.free)
        _categoryIndex = State(initialValue: entry.categoryIndex)
        _promptIndex = State(initialValue: entry.promptIndex)
        _suppliedPrompt = State(initialValue: entry.suppliedPrompt)
        suppliedPromptIsCustom = entry.customPrompt != nil
    }

    @Environment(AppStore.self) private var store
    @Environment(\.openURL) private var openURL
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// The app leaving the foreground stops microphone capture (no background
    /// audio mode), so the recording has to stop with it (talkmedia-4-3).
    @Environment(\.scenePhase) private var scenePhase
    #if DEBUG
    @Environment(\.speakJournalReplay) private var recognitionReplay
    #endif
    /// The mic and its ring are chrome: they grow with the text size, capped.
    @ScaledMetric(relativeTo: .title) private var chromeScaleRaw: CGFloat = 1
    @State private var mode: Mode
    @State private var selectedDuration = Tuning.speakDefaultDurationMinutes
    @State private var saveAudio = false
    @State private var categoryIndex: Int
    @State private var promptIndex: Int
    @State private var suppliedPrompt: SpeakingPrompt?
    @State private var recorder = VoiceRecorder()
    @State private var deviceJournal = SpeakJournal()
    @State private var startTask: Task<Void, Never>?
    @State private var spokenText = ""
    @State private var micNotice: String? = nil
    @State private var showSettingsAlert = false
    /// The feed post, for a guest: "Start speaking" was tapped, so the sign-in call to action is showing.
    @State private var embeddedSignInAsked = false

    // Feedback (spoken or written)
    @State private var writeText = ""
    @State private var feedback: SpeakFeedback? = nil
    @State private var feedbackOutcome: AppStore.SpeakFeedbackOutcome? = nil
    @State private var feedbackLoading = false
    @State private var feedbackFailure: TalkServiceFailure? = nil
    @State private var lastRequest: (response: String, prompt: String, context: SpeakJournalContext)? = nil
    @State private var feedbackTask: Task<Void, Never>? = nil
    /// The stop → transcribe → feedback hand-off of a finished recording, kept so
    /// leaving the round (another tab, another prompt, leaving Speak) cancels a
    /// transcript still on its way (talkmedia-10-6).
    @State private var transcribeTask: Task<Void, Never>? = nil
    /// Bumped whenever a round is left; a transcript that lands under a newer
    /// round is dropped even if its task handle was lost (talkmedia-10-6).
    @State private var roundToken = 0
    @FocusState private var writeFocused: Bool

    enum Mode { case free, guided, write }

    /// Design values for this screen (not engine constants).
    private enum Layout {
        static let gutter: CGFloat = 24
        static let promptSize: CGFloat = 40
        static let recordingPromptSize: CGFloat = 20
        static let reviewTitleSize: CGFloat = 30
        static let transcriptSize: CGFloat = 22
        static let writeTitleSize: CGFloat = 34
        static let buttonRadius: CGFloat = 11
        static let buttonHeight: CGFloat = 48
        static let noteRadius: CGFloat = 12
        static let notePadding: CGFloat = 16
        static let hintRadius: CGFloat = 8
        static let hintPadding: CGFloat = 14
        static let hintBar: CGFloat = 3
        static let segmentRadius: CGFloat = 12
        static let pausePadding: CGFloat = 22
        static let ringLine: CGFloat = 6
        static let scoreRing: CGFloat = 64
        static let dotSize: CGFloat = 7
        static let tipDot: CGFloat = 5
        // The feed's embedded round.
        static let embeddedPromptSize: CGFloat = 42
        static let embeddedCompactPromptSize: CGFloat = 30
        static let embeddedStopHeight: CGFloat = 64
        static let embeddedScoreRing: CGFloat = 44
        static let embeddedRingLine: CGFloat = 4
        static let embeddedNotePadding: CGFloat = 12
    }

    private var chromeScale: CGFloat { Theme.chromeScale(chromeScaleRaw) }
    private var category: PromptCategory { SpeakingData.categories[categoryIndex] }
    private var customPrompt: SpeakingPrompt? { suppliedPromptIsCustom ? suppliedPrompt : nil }
    private var prompt: SpeakingPrompt {
        suppliedPrompt ?? category.prompts[min(promptIndex, category.prompts.count - 1)]
    }
    private var targetLanguageLabel: String { store.currentTargetLanguage.displayName }
    private var journal: SpeakJournal {
        #if DEBUG
        if let recognitionReplay { return recognitionReplay.journal }
        #endif
        return deviceJournal
    }
    private var journalContext: SpeakJournalContext {
        Self.currentJournalContext(store, usesReplay: usesRecognitionReplay)
    }
    private static func currentJournalContext(_ store: AppStore, usesReplay: Bool) -> SpeakJournalContext {
        let context = store.speakJournalContext
        #if DEBUG
        if usesReplay { return SpeakJournalReplayConfiguration.context(from: context) }
        #endif
        return context
    }
    private var usesRecognitionReplay: Bool {
        #if DEBUG
        return recognitionReplay != nil
        #else
        return false
        #endif
    }
    private var micState: MicAvailability { usesRecognitionReplay ? .ready : recorder.availability }
    private var feedbackAvailable: Bool { SpeakFeedbackService.hasKey }
    private var canShowJournalReview: Bool {
        journal.scope?.context.hasSameAuthorization(as: journalContext) == true
    }
    private var journalRecap: SpeakRecap? { canShowJournalReview ? journal.recap : nil }
    private var archiveSaveFailed: Bool { canShowJournalReview && journal.archiveSaveFailed }
    private var stage: SpeakScreen.Stage {
        SpeakScreen.stage(isRecording: recorder.isRecording, isTranscribing: transcribeTask != nil,
                          feedbackLoading: canShowJournalReview && feedbackLoading,
                          hasSpokenText: canShowJournalReview && !spokenText.isEmpty,
                          hasFeedback: canShowJournalReview && (feedback != nil || journal.recap != nil),
                          hasFailure: canShowJournalReview && (feedbackFailure != nil || journal.archiveSaveFailed))
    }
    private let typedAlternative = "use Write to get feedback on typed text"

    var body: some View {
        presentation
        // Wave 4: keep the speak-route table fresh, so the mic tap reads it without waiting.
        .task { if !usesRecognitionReplay { _ = await SpeakRouteClient.shared.table() } }
        .onDisappear {
            if embeddedInsets == nil {
                NaturalVoice.shared.stop()
                clearRound()
            } else {
                leaveEmbeddedRound(reason: .swipe)
            }
        }
        // The feed post scrolled away (or an overlay covered the feed). A scene
        // that is merely `.inactive` (the mic permission prompt, Control Centre)
        // is not leaving: the scene-phase handler below owns backgrounding.
        .onChange(of: isActive) { _, active in
            if !active, embeddedInsets != nil, scenePhase == .active {
                leaveEmbeddedRound(reason: .swipe)
            }
        }
        .onChange(of: recorder.stoppedAtCap) { _, stopped in
            if stopped { finishRecording(reason: .hardCap) }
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
            if phase == .background {
                if embeddedInsets != nil, recorder.isRecording {
                    // The feed post keeps the recording, of any length, as Stop would.
                    leaveEmbeddedRound(reason: .background)
                    return
                }
                if startTask != nil, !recorder.isRecording { clearRound() }
                recorder.noteInterrupted()
            }
        }
        .onChange(of: journalContext) { previous, current in
            guard !previous.hasSameAuthorization(as: current) else { return }
            saveAudio = false
            selectedDuration = Tuning.speakDefaultDurationMinutes
            clearRound()
            // The feed post is bound to its own prompt; only full-screen Speak resets.
            if embeddedInsets == nil,
               previous.ownerID != current.ownerID || previous.targetLanguage != current.targetLanguage {
                NaturalVoice.shared.stop()
                suppliedPrompt = nil
                categoryIndex = 0
                promptIndex = 0
                writeText = ""
                mode = .free
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: UserDefaults.didChangeNotification)
            .receive(on: RunLoop.main)) { _ in
            // PrivacyStore's consent values are persisted rather than observable.
            if (journal.scope.map { !$0.context.hasSameAuthorization(as: journalContext) } ?? false)
                || (lastRequest.map { !$0.context.hasSameAuthorization(as: store.speakJournalContext) } ?? false) {
                clearRound()
            }
        }
        .alert(MicAvailability.permissionDenied.title, isPresented: $showSettingsAlert) {
            Button("Open Settings") { openSettings() }
            Button("Not now", role: .cancel) {}
        } message: {
            Text(MicAvailability.permissionDenied.message(typedAlternative: typedAlternative))
        }
    }

    @ViewBuilder
    private var presentation: some View {
        if let embeddedInsets {
            embeddedBody(embeddedInsets)
        } else {
            fullScreenBody
        }
    }

    private var fullScreenBody: some View {
        NavigationStack {
            ZStack {
                Theme.kitCream.ignoresSafeArea()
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
                .foregroundStyle(Theme.kitInk)
            }
            // The page is paper: text fields and system controls render for a light ground.
            .environment(\.colorScheme, .light)
            .toolbar(.hidden, for: .navigationBar)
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
        roundToken &+= 1
        cancelVoiceRound()
        feedbackTask?.cancel()
        feedbackTask = nil
        feedbackLoading = false
        feedback = nil
        feedbackOutcome = nil
        feedbackFailure = nil
        spokenText = ""
        lastRequest = nil
        micNotice = nil
        showSettingsAlert = false
    }

    private func cancelVoiceRound() {
        if journal.scope != nil || recorder.isRecording {
            journal.cancel()
            recorder.cancel()
        }
        startTask?.cancel()
        startTask = nil
        transcribeTask?.cancel()
        transcribeTask = nil
    }

    // MARK: - Top bar (stats bound to the store — E16)

    private var topBar: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            HStack(alignment: .center, spacing: Space.sm) {
                Image(systemName: "waveform")
                    .kitSans(15, weight: .semibold)
                    .foregroundStyle(Theme.kitForest)
                    .accessibilityHidden(true)
                Text("Speak")
                    .kitSans(15, weight: .semibold)
                    .foregroundStyle(Theme.kitForest)
                    .accessibilityAddTraits(.isHeader)
                Spacer(minLength: Space.sm)
                // The screen's own privacy statement ("Journals are saved on this device"), shortened.
                Text("Saved on this device")
                    .kitSans(11)
                    .foregroundStyle(Theme.kitSoft)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                closeControl
            }
            if !recorder.isRecording { statsRow }
            KitRule()
        }
        .padding(.horizontal, Layout.gutter)
        .padding(.top, Space.xs)
    }

    /// The section's one way out: a plain glyph on paper, or Cancel while recording.
    @ViewBuilder
    private var closeControl: some View {
        if recorder.isRecording {
            Button { closeSpeak() } label: {
                Text("Cancel")
                    .kitSans(15, weight: .semibold)
                    .foregroundStyle(Theme.kitAmberText)
                    .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Cancel recording and close Speak")
        } else {
            Button { Haptics.tap(); closeSpeak() } label: {
                Image(systemName: "xmark")
                    .kitSans(17, weight: .semibold)
                    .foregroundStyle(Theme.kitInk)
                    .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Close")
            .accessibilityHint("Closes this screen")
        }
    }

    private var statsRow: some View {
        ScrollView(.horizontal) {
            HStack(spacing: Space.lg) {
                statItem("chart.line.uptrend.xyaxis", "\(store.totalMinutes(.speaking))", "total min")
                statItem("clock", "\(store.minutesThisWeek(.speaking))", "this week")
                statItem("text.book.closed", "\(store.speechGaps.count)", "saved")
            }
            .padding(.bottom, Space.xs)
        }
        .scrollIndicators(.hidden)
    }

    private func closeSpeak() {
        clearRound()
        onClose()
    }

    private func statItem(_ icon: String, _ value: String, _ label: String) -> some View {
        HStack(spacing: 5) {
            Image(systemName: icon).kitSans(12, weight: .semibold).foregroundStyle(Theme.kitMoss).accessibilityHidden(true)
            Text(value).kitSans(12, weight: .semibold).foregroundStyle(Theme.kitInk).monospacedDigit()
            Text(label).kitSans(12).foregroundStyle(Theme.kitSoft)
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
        .background(Theme.kitSegment, in: Capsule())
        .padding(.horizontal, Layout.gutter)
        .padding(.top, Space.md)
    }

    private func modeButton(_ title: String, _ m: Mode, _ icon: String) -> some View {
        let active = mode == m
        return Button {
            guard mode != m else { return }
            if !recorder.isRecording { Haptics.tap() }
            clearRound()
            NaturalVoice.shared.stop()
            withAnimation(Theme.motion(.spring(response: 0.3, dampingFraction: 0.8), reduceMotion: reduceMotion)) { mode = m }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: icon).kitSans(13, weight: .semibold).accessibilityHidden(true)
                Text(title).kitSans(15, weight: .semibold)
            }
            .foregroundStyle(active ? Theme.kitCream : Theme.kitSoft)
            .frame(maxWidth: .infinity, minHeight: Theme.minimumHitTarget)
            .background(Capsule().fill(active ? Theme.kitForest : Color.clear))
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
            case .prompt:
                if guided { guidedPrompt } else { freeBrief }
                if store.activeLanguageHasAuthoredContent, !feedbackAvailable { unavailableCard }
                micNoticeCard
            case .recording:
                recordingHeader
            case .review:
                promptSummary(guided: guided)
                reviewSection
                if guided { nextPromptButton }
            }
        }
    }

    // MARK: Recording (status, elapsed time)

    /// While recording: the prompt small, then a status row with the elapsed time.
    private var recordingHeader: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            Text(journal.scope?.prompt?.text ?? "Speak freely")
                .kitDisplay(Layout.recordingPromptSize)
                .foregroundStyle(Theme.kitInk.opacity(0.8))
                .fixedSize(horizontal: false, vertical: true)
            recordingStatusRow
            if recorder.capSeconds > Tuning.speakJournalReminderSeconds {
                longRecordingTimer
            }
        }
    }

    /// No audio cue while the microphone is open. The ring fills once,
    /// then stays visible while the regular countdown continues to Finish.
    private var longRecordingTimer: some View {
        let elapsed = recorder.capSeconds - recorder.secondsLeft
        let reminder = SpeakRecordingCap.showsReminder(capSeconds: recorder.capSeconds, secondsLeft: recorder.secondsLeft)
        return HStack(spacing: Space.md) {
            PaperScoreRing(fraction: Double(elapsed) / Double(Tuning.speakJournalReminderSeconds),
                           lineWidth: Layout.embeddedRingLine, color: Theme.kitMoss) {
                Image(systemName: reminder ? "checkmark" : "timer")
                    .foregroundStyle(Theme.kitForest)
            }
            .frame(width: Layout.embeddedScoreRing * chromeScale, height: Layout.embeddedScoreRing * chromeScale)
            .accessibilityHidden(true)
            Text(reminder ? "Five minutes recorded. You can finish now or keep going."
                          : "A quiet reminder at 5 minutes. Recording stops at 10 minutes.")
                .kitSans(15, weight: .medium)
                .foregroundStyle(Theme.kitForest)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityIdentifier("speak-journal-long-timer")
        }
    }

    private var recordingStatusRow: some View {
        let elapsed = max(0, recorder.capSeconds - recorder.secondsLeft)
        return HStack(spacing: Space.sm) {
            Circle()
                .fill(recorder.isPaused ? Theme.kitAmber : Theme.kitMoss)
                .frame(width: Layout.dotSize, height: Layout.dotSize)
                .accessibilityHidden(true)
            Text(recorder.isPaused ? "Recording paused" : "Listening…")
                .kitSans(12, weight: .semibold)
                .foregroundStyle(Theme.kitForest)
            Spacer(minLength: Space.sm)
            Text(SpeakRecordingCap.countdown(secondsLeft: elapsed))
                .kitSans(12, weight: .semibold)
                .monospacedDigit()
                .foregroundStyle(Theme.kitForest)
        }
        .accessibilityElement(children: .combine)
    }

    // MARK: Free

    private var freeBrief: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            VStack(alignment: .leading, spacing: Space.md) {
                modeRow("Speak · Free")
                Text("Speak freely")
                    .kitDisplay(Layout.promptSize)
                    .foregroundStyle(Theme.kitForest)
                    .minimumScaleFactor(0.6)
                Text("Talk about anything in \(targetLanguageLabel). Recording stops automatically at the length you pick.")
                    .kitSans(15)
                    .foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
            durationPicker
            ideasCard
        }
    }

    /// The small "waveform + mode" row above a prompt.
    private func modeRow(_ title: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: "waveform").kitSans(12, weight: .semibold).accessibilityHidden(true)
            Text(title).kitSans(12, weight: .semibold)
        }
        .foregroundStyle(Theme.kitMoss)
    }

    /// The session length is a hard recording cap (E16): a segmented control on
    /// paper over `SpeakingData.freeDurations` (minutes from `Tuning`).
    private var durationPicker: some View {
        let durations = SpeakingData.freeDurations(language: journalContext.targetLanguage,
                                                   nativeLanguage: journalContext.nativeLanguage)
        return VStack(alignment: .leading, spacing: Space.sm) {
            Text("Session length").kitSans(12, weight: .semibold).foregroundStyle(Theme.kitSoft)
            HStack(spacing: Space.xs) {
                ForEach(durations.filter { $0.value != Tuning.speakJournalLongMinutes }, id: \.value) { d in
                    durationButton(value: d.value, label: d.label, description: d.description)
                }
            }
            .padding(Space.xs)
            .background(Theme.kitSegment, in: RoundedRectangle(cornerRadius: Layout.segmentRadius, style: .continuous))
            if let extended = durations.first(where: { $0.value == Tuning.speakJournalLongMinutes }) {
                durationButton(value: extended.value, label: extended.label, description: extended.description)
                    .background(Theme.kitSegment, in: RoundedRectangle(cornerRadius: Layout.segmentRadius, style: .continuous))
            }
        }
    }

    private func durationButton(value: Int, label: String, description: String) -> some View {
        let active = selectedDuration == value
        return Button {
            Haptics.tap(); selectedDuration = value
        } label: {
            VStack(spacing: 2) {
                Text(label).kitSans(15, weight: .semibold)
                    .foregroundStyle(active ? Theme.kitCream : Theme.kitInk)
                Text(description).kitSans(11, weight: .medium)
                    .foregroundStyle(active ? Theme.kitCream.opacity(0.85) : Theme.kitSoft)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
            }
            .frame(maxWidth: .infinity, minHeight: Theme.minimumHitTarget)
            .padding(.vertical, Space.sm)
            .background(RoundedRectangle(cornerRadius: Layout.segmentRadius - Space.xs, style: .continuous)
                .fill(active ? Theme.kitForest : Color.clear))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(startTask != nil)
        .accessibilityLabel("\(label), \(description)")
        .accessibilityIdentifier("speak-duration-\(value)")
        .accessibilityAddTraits(active ? .isSelected : [])
    }

    private var ideasCard: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            KitRule()
            Label("Ideas to get you going", systemImage: "sparkles")
                .kitSans(12, weight: .semibold)
                .foregroundStyle(Theme.kitMoss)
            ForEach(SpeakingData.tips, id: \.self) { tip in
                HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
                    Circle().fill(Theme.kitMoss).frame(width: Layout.tipDot, height: Layout.tipDot).accessibilityHidden(true)
                    Text(tip).kitSans(15).foregroundStyle(Theme.kitInk)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: Guided

    private var guidedPrompt: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            categoryChips
            promptHero
            if customPrompt == nil { promptNav }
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
            selectPrompt(category: idx, index: 0)
        } label: {
            HStack(spacing: 6) {
                Image(systemName: cat.icon).kitSans(13, weight: .semibold)
                    .foregroundStyle(active ? Theme.kitCream : Theme.kitMoss)
                    .accessibilityHidden(true)
                Text(cat.name).kitSans(14, weight: .semibold)
                    .foregroundStyle(active ? Theme.kitCream : Theme.kitInk)
                Text(cat.cefr + "+").kitSans(11, weight: .bold)
                    .foregroundStyle(active ? Theme.kitCream.opacity(0.8) : Theme.kitSoft)
            }
            .padding(.horizontal, 14)
            .frame(minHeight: Theme.minimumHitTarget)
            .background(Capsule().fill(active ? Theme.kitForest : Theme.kitMenuPaper))
            .overlay(Capsule().strokeBorder(active ? Color.clear : Theme.kitBorder, lineWidth: 1))
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(active ? .isSelected : [])
    }

    /// The prompt itself, given the middle of the screen: the prompt large in
    /// the serif, the challenge under it, then the helpful words.
    private var promptHero: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            HStack(spacing: Space.sm) {
                modeRow(customPrompt == nil ? category.name : "Speaking prompt")
                Spacer()
                if customPrompt == nil {
                    Text("\(promptIndex + 1) of \(category.prompts.count)")
                        .kitSans(12, weight: .semibold).foregroundStyle(Theme.kitSoft)
                }
            }
            Text(prompt.text)
                .kitDisplay(Layout.promptSize)
                .foregroundStyle(Theme.kitForest)
                .minimumScaleFactor(0.6)
                .fixedSize(horizontal: false, vertical: true)
            if !prompt.challenge.isEmpty {
                Text(prompt.challenge).kitSans(15).foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if !prompt.vocabularyFocus.isEmpty {
                helpfulWords(prompt.vocabularyFocus)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func helpfulWords(_ words: [String]) -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            Text("Helpful words").kitSans(12, weight: .semibold).foregroundStyle(Theme.kitSoft)
            Text(words.joined(separator: " · "))
                .kitSans(14)
                .italic()
                .foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityLabel(words.joined(separator: ", "))
        }
        .padding(.top, Space.xs)
    }

    private var promptNav: some View {
        HStack {
            promptStepButton("chevron.left", label: "Previous prompt", enabled: promptIndex > 0) {
                Haptics.tap()
                if promptIndex > 0 {
                    withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) {
                        selectPrompt(category: categoryIndex, index: promptIndex - 1)
                    }
                }
            }
            Spacer()
            HStack(spacing: 6) {
                ForEach(0..<category.prompts.count, id: \.self) { i in
                    Circle().fill(i == promptIndex ? Theme.kitForest : Theme.kitRule)
                        .frame(width: Layout.dotSize, height: Layout.dotSize)
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Prompt \(promptIndex + 1) of \(category.prompts.count)")
            Spacer()
            promptStepButton("chevron.right", label: "Next prompt",
                             enabled: promptIndex < category.prompts.count - 1) {
                Haptics.tap()
                if promptIndex < category.prompts.count - 1 {
                    withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) {
                        selectPrompt(category: categoryIndex, index: promptIndex + 1)
                    }
                }
            }
        }
    }

    /// A previous / next prompt control: a plain glyph on paper with a 44 pt target.
    private func promptStepButton(_ icon: String, label: String, enabled: Bool,
                                  action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .kitSans(17, weight: .semibold)
                .foregroundStyle(enabled ? Theme.kitInk : Theme.kitRule)
                .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                .overlay(Circle().strokeBorder(Theme.kitBorder, lineWidth: 1))
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .disabled(!enabled)
        .accessibilityLabel(label)
    }

    private func selectPrompt(category: Int, index: Int) {
        guard categoryIndex != category || promptIndex != index || suppliedPrompt != nil else { return }
        clearRound()
        suppliedPrompt = nil
        categoryIndex = category
        promptIndex = index
    }

    /// Guided answers have one fixed cap (`Tuning.speakGuidedRecordingSeconds`).
    private var guidedCapPill: some View {
        HStack(spacing: 6) {
            Image(systemName: "timer").accessibilityHidden(true)
            Text("Up to \(SpeakRecordingCap.countdown(secondsLeft: Tuning.speakGuidedRecordingSeconds)) per answer")
        }
        .kitSans(12, weight: .semibold)
        .foregroundStyle(Theme.kitSoft)
        .accessibilityElement(children: .combine)
    }

    // MARK: Review (what we heard, fixes, tip, words saved)

    /// The prompt the answer belongs to, set as the review's title.
    private func promptSummary(guided: Bool) -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            modeRow(guided ? "You answered" : "Free speech")
            Text(guided ? prompt.text : "\(selectedDuration) min session")
                .kitDisplay(Layout.reviewTitleSize)
                .foregroundStyle(Theme.kitForest)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var reviewSection: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            micNoticeCard
            if transcribeTask != nil { progressRow("Transcribing your speech…") }
            if archiveSaveFailed {
                Text("This journal couldn’t be saved.").kitSans(15, weight: .semibold).foregroundStyle(Theme.kitAmberText)
            }
            if canShowJournalReview, !spokenText.isEmpty { heardCard }
            if let recap = journalRecap {
                recapCard(recap)
            } else if canShowJournalReview {
                if feedbackLoading { progressRow("Getting feedback…") }
                if store.activeLanguageHasAuthoredContent, !feedbackAvailable, feedbackFailure != .noKey { unavailableCard }
                feedbackResults
            }
        }
    }

    private func recapCard(_ recap: SpeakRecap) -> some View {
        let selected = recap.items.filter { $0.said != nil || $0.better != nil }
        let additional = recap.everything.filter { item in
            (item.said != nil || item.better != nil) && !selected.contains(item)
        }
        return VStack(alignment: .leading, spacing: Space.md) {
            KitRule()
            Text("Journal recap")
                .kitDisplay(Layout.transcriptSize)
                .foregroundStyle(Theme.kitInk)
                .accessibilityAddTraits(.isHeader)
            switch recap.state {
            case .shell:
                Label("Analyzing your journal…", systemImage: "clock")
                    .kitSans(15)
                    .foregroundStyle(Theme.kitSoft)
            case .analysisFailed:
                Text("Analysis is incomplete.").kitSans(15).foregroundStyle(Theme.kitSoft)
            case .lowQuality:
                Text("Some of this recording was hard to hear.").kitSans(15).foregroundStyle(Theme.kitSoft)
            case .full:
                EmptyView()
            }
            if recap.stats.targetWords > 0 {
                Text("Words spoken in \(targetLanguageLabel) · \(recap.stats.targetWords)")
                    .kitSans(15, weight: .medium)
                    .foregroundStyle(Theme.kitSoft)
            }
            ForEach(Array(selected.enumerated()), id: \.offset) { _, item in
                recapItem(item)
            }
            if !additional.isEmpty {
                DisclosureGroup("Everything from this session") {
                    VStack(alignment: .leading, spacing: Space.md) {
                        ForEach(Array(additional.enumerated()), id: \.offset) { _, item in
                            recapItem(item)
                        }
                    }
                    .padding(.top, Space.sm)
                }
                .kitSans(15, weight: .semibold)
                .foregroundStyle(Theme.kitForest)
                .tint(Theme.kitForest)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func recapItem(_ item: SpeakRecapItem) -> some View {
        let title: String
        switch item.kind {
        case .wentWell: title = "Went well"
        case .error: title = "Correction"
        case .switch: title = "In \(targetLanguageLabel)"
        case .betterPhrasing: title = "Another way to say it"
        case .bridge: title = "Helpful phrase"
        }
        return VStack(alignment: .leading, spacing: Space.xs) {
            Text(title).kitSans(12, weight: .semibold).foregroundStyle(Theme.kitSoft)
            if let said = item.said, said != item.better {
                Text(said).kitSans(15).foregroundStyle(item.better == nil ? Theme.kitInk : Theme.kitSoft)
            }
            if let better = item.better {
                Text(better).kitSans(18, weight: .bold).foregroundStyle(Theme.kitForest)
            }
            if let meaning = item.meaning {
                Text(meaning).kitSans(15).foregroundStyle(Theme.kitSoft)
            }
        }
        .fixedSize(horizontal: false, vertical: true)
        .mintNote(radius: Layout.noteRadius, padding: Layout.notePadding)
        .accessibilityElement(children: .combine)
    }

    /// After a guided answer, the way on to the next prompt in the category.
    @ViewBuilder
    private var nextPromptButton: some View {
        if customPrompt == nil, transcribeTask == nil, !feedbackLoading,
           promptIndex < category.prompts.count - 1 {
            Button {
                Haptics.tap()
                withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) {
                    selectPrompt(category: categoryIndex, index: promptIndex + 1)
                }
            } label: {
                Label("Next prompt", systemImage: "arrow.right")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(KitOutlineButtonStyle())
        }
    }

    private func progressRow(_ text: String) -> some View {
        HStack(spacing: Space.md) {
            ProgressView().tint(Theme.kitForest).accessibilityHidden(true)
            Text(text).kitSans(15).foregroundStyle(Theme.kitSoft)
        }
        .frame(minHeight: Theme.minimumHitTarget)
        .accessibilityElement(children: .combine)
    }

    private var heardCard: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            KitRule()
            Label("What we heard", systemImage: "ear")
                .kitSans(12, weight: .semibold).foregroundStyle(Theme.kitSoft)
            Text(spokenText).kitDisplay(Layout.transcriptSize).foregroundStyle(Theme.kitInk)
                .lineSpacing(2)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityIdentifier("speak-journal-transcript")
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Write & get feedback

    private var writeSection: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            VStack(alignment: .leading, spacing: Space.sm) {
                modeRow("Speak · Write")
                Text("Write it")
                    .kitDisplay(Layout.writeTitleSize)
                    .foregroundStyle(Theme.kitForest)
                Text("Respond in French and get corrections, a fluency note, and a more natural phrasing.")
                    .kitSans(15).foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }

            if !feedbackAvailable { unavailableCard }

            writePromptCard
            writeEditor

            Button {
                runFeedback(for: writeText, prompt: prompt.text)
            } label: {
                HStack(spacing: 10) {
                    if feedbackLoading { ProgressView().tint(Theme.kitCream).accessibilityHidden(true) }
                    else { Image(systemName: "sparkles").accessibilityHidden(true) }
                    Text(feedbackLoading ? "Checking your French…" : "Get feedback")
                }
            }
            .buttonStyle(KitFilledButtonStyle(fill: Theme.kitForest, text: Theme.kitCream, fullWidth: true,
                                              radius: Layout.buttonRadius))
            .disabled(!canGetFeedback)
            .opacity(canGetFeedback || feedbackLoading ? 1 : 0.45)

            feedbackResults
        }
    }

    private var writePromptCard: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            KitRule()
            HStack {
                Text("Respond to this").kitSans(12, weight: .semibold).foregroundStyle(Theme.kitSoft)
                Spacer()
                Button {
                    Haptics.tap()
                    selectPrompt(category: categoryIndex, index: (promptIndex + 1) % category.prompts.count)
                } label: {
                    Label("New prompt", systemImage: "arrow.left.arrow.right")
                        .kitSans(15, weight: .semibold).foregroundStyle(Theme.kitInk)
                        .frame(minHeight: Theme.minimumHitTarget)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
            Text(prompt.text).kitDisplay(24).foregroundStyle(Theme.kitForest)
                .fixedSize(horizontal: false, vertical: true)
            if !prompt.challenge.isEmpty {
                Text(prompt.challenge).kitSans(15).foregroundStyle(Theme.kitSoft)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var writeEditor: some View {
        ZStack(alignment: .topLeading) {
            if writeText.isEmpty {
                Text("Write your answer in French…")
                    .kitSans(17).foregroundStyle(Theme.kitSoft)
                    .padding(.horizontal, 14).padding(.vertical, 14)
                    .accessibilityHidden(true)
            }
            TextEditor(text: $writeText)
                .kitSans(17)
                .foregroundStyle(Theme.kitInk)
                .scrollContentBackground(.hidden)
                .frame(minHeight: 140)
                .padding(.horizontal, 10).padding(.vertical, 6)
                .focused($writeFocused)
                .autocorrectionDisabled()
                .accessibilityLabel("Your answer in French")
        }
        .background(RoundedRectangle(cornerRadius: Layout.buttonRadius, style: .continuous).fill(Theme.kitMenuPaper))
        .overlay(RoundedRectangle(cornerRadius: Layout.buttonRadius, style: .continuous).stroke(Theme.kitBorder, lineWidth: 1))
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
    private func runFeedback(for response: String, prompt promptText: String, context pinnedContext: SpeakJournalContext? = nil) {
        let current = store.speakJournalContext
        let context = pinnedContext ?? current
        let text = response.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty, !feedbackLoading, context.hasSameAuthorization(as: current) else { return }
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
        lastRequest = (text, promptText, context)
        let round = roundToken
        let shouldBookWrittenFeedback = mode == .write
        let concepts = store.concepts
        feedbackTask?.cancel()
        feedbackTask = Task {
            guard !Task.isCancelled, round == roundToken else { return }
            guard context.hasSameAuthorization(as: store.speakJournalContext) else {
                clearRound()
                return
            }
            let result = await SpeakFeedbackService.evaluate(response: text, prompt: promptText, level: context.level, concepts: concepts)
            guard !Task.isCancelled, round == roundToken else { return }
            guard context.hasSameAuthorization(as: store.speakJournalContext) else {
                clearRound()
                return
            }
            feedbackLoading = false
            feedbackTask = nil
            switch result {
            case .success(let fb):
                Haptics.success()
                let outcome = shouldBookWrittenFeedback
                    ? store.recordSpeakFeedback(original: text, feedback: fb, promptText: promptText)
                    : nil
                withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
                    feedback = fb
                    feedbackOutcome = outcome
                }
                // The feedback call just succeeded, so the same service is reachable:
                // fill in any deck cards still waiting for a meaning (this round's
                // if the model gave none, or older offline captures).
                if shouldBookWrittenFeedback, !store.pendingTranslations.isEmpty {
                    await store.resolvePendingTranslations(using: TranslationService.lookup(term:context:))
                }
            case .failure(let failure):
                feedbackFailure = failure
            }
        }
    }

    private func retryFeedback() {
        guard let lastRequest else { return }
        runFeedback(for: lastRequest.response, prompt: lastRequest.prompt, context: lastRequest.context)
    }

    /// A guest's speech and feedback requests are never sent (no session); a replay needs neither.
    private var guestAccess: GuestAccess { usesRecognitionReplay ? .open : store.guestAccess() }

    @ViewBuilder
    private var feedbackResults: some View {
        if let failure = feedbackFailure {
            if failure == .noKey, guestAccess.asksToSignIn {
                GuestSignInCard(feature: .speaking)
            } else {
                failureCard(failure)
            }
        }
        if let feedback { feedbackCard(feedback) }
        if let outcome = feedbackOutcome { outcomeCard(outcome) }
    }

    private func failureCard(_ failure: TalkServiceFailure) -> some View {
        HStack(alignment: .top, spacing: Space.md) {
            Image(systemName: failure == .offline ? "wifi.slash" : "exclamationmark.triangle.fill")
                .kitSans(15).foregroundStyle(Theme.kitAmberText).accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 3) {
                Text(failure.title).kitSans(15, weight: .bold).foregroundStyle(Theme.kitInk)
                Text(failure.message).kitSans(14).foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if failure.isRetryable, lastRequest != nil {
                Button("Retry") { Haptics.tap(); retryFeedback() }
                    .buttonStyle(KitOutlineButtonStyle())
            }
        }
        .sandNote(radius: Layout.noteRadius, padding: Layout.notePadding)
    }

    /// The build has no AI key: say so once, plainly, instead of a dead button.
    private var unavailableCard: some View {
        HStack(alignment: .top, spacing: Space.md) {
            Image(systemName: "bolt.slash.fill").kitSans(15).foregroundStyle(Theme.kitAmberText).accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 3) {
                Text("Feedback isn't available in this build").kitSans(15, weight: .bold).foregroundStyle(Theme.kitInk)
                Text("AI feedback needs the tutor service, which isn't included here. You can still practice out loud and review your saved phrases.")
                    .kitSans(14).foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .sandNote(radius: Layout.noteRadius, padding: Layout.notePadding)
    }

    /// What the feedback left behind: saved phrases and concept evidence (E13).
    private func outcomeCard(_ outcome: AppStore.SpeakFeedbackOutcome) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Label("Words saved", systemImage: "tray.and.arrow.down")
                .kitSans(12, weight: .semibold).foregroundStyle(Theme.kitSoft)
            HStack(alignment: .top, spacing: Space.sm) {
                Image(systemName: outcome.tooLongToSave ? "text.alignleft"
                        : (outcome.savedCount > 0 ? "tray.and.arrow.down.fill" : "checkmark.circle"))
                    .kitSans(15)
                    .foregroundStyle(outcome.tooLongToSave ? Theme.kitSoft : Theme.kitForest)
                    .accessibilityHidden(true)
                Text(outcomeHeadline(outcome)).kitSans(15, weight: .semibold).foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
            // Only concepts with material behind them are named, the strengths
            // as much as the misses (store-6-3, talkmedia-10-7).
            if !outcome.surfacedMissedConceptIds.isEmpty || !outcome.surfacedStrongConceptIds.isEmpty {
                FlowChips(items: outcome.surfacedMissedConceptIds.compactMap { store.concept($0)?.name }.map { "Work on: \($0)" }
                          + outcome.surfacedStrongConceptIds.compactMap { store.concept($0)?.name }.map { "Solid: \($0)" },
                          color: Theme.kitMoss)
            }
        }
        .mintNote(radius: Layout.noteRadius, padding: Layout.notePadding)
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
            KitRule()
            Text("Fixes").kitDisplay(Layout.transcriptSize).foregroundStyle(Theme.kitInk)
                .accessibilityAddTraits(.isHeader)
            feedbackRow("checkmark.circle.fill", Theme.kitForest, "Corrected", f.corrected, speakable: true)
            if !f.natural.isEmpty {
                feedbackRow("sparkles", Theme.kitMoss, "More natural", f.natural, speakable: true)
            }
            if !f.note.isEmpty {
                feedbackRow("lightbulb.fill", Theme.kitAmberText, "Tip", f.note, speakable: false)
            }
        }
        .reducedMotionTransition(AnyTransition.move(edge: .bottom).combined(with: .opacity))
    }

    private func scoreHeader(_ score: Int) -> some View {
        HStack(spacing: Space.lg) {
            PaperScoreRing(fraction: Double(score) / 100, lineWidth: Layout.ringLine, color: scoreColor(score)) {
                Text("\(score)").kitDisplay(22).foregroundStyle(Theme.kitInk)
            }
            .frame(width: Layout.scoreRing * chromeScale, height: Layout.scoreRing * chromeScale)
            VStack(alignment: .leading, spacing: 2) {
                Text("Fluency").kitSans(17, weight: .semibold).foregroundStyle(Theme.kitInk)
                Text("out of 100").kitSans(12).foregroundStyle(Theme.kitSoft)
            }
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Fluency")
        .accessibilityValue("\(score) out of 100")
    }

    private func feedbackRow(_ icon: String, _ color: Color, _ label: String, _ text: String, speakable: Bool) -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            HStack(spacing: 6) {
                Image(systemName: icon).kitSans(12).foregroundStyle(color).accessibilityHidden(true)
                Text(label).kitSans(12, weight: .semibold).foregroundStyle(Theme.kitSoft)
                Spacer()
                if speakable {
                    Button { Haptics.tap(); NaturalVoice.shared.speak(text) } label: {
                        Image(systemName: "speaker.wave.2.fill").kitSans(13).foregroundStyle(Theme.kitForest)
                            .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Hear \(label.lowercased()) phrasing")
                }
            }
            Text(text).kitSans(18, weight: .bold).foregroundStyle(Theme.kitForest)
                .lineSpacing(2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .mintNote(radius: Layout.noteRadius, padding: Layout.notePadding)
    }

    private func scoreColor(_ score: Int) -> Color {
        if score >= Tuning.speakScoreStrongFloor { return Theme.kitMoss }
        if score >= Tuning.speakScoreFairFloor { return Theme.kitHoney }
        return Theme.kitAmber
    }

    // MARK: - Microphone (speech-to-text)

    private func toggleRecording() {
        if recorder.isRecording {
            finishRecording(reason: .swipe)
            return
        }
        if recorder.stoppedAtCap {
            finishRecording(reason: .hardCap)
            return
        }
        if journal.scope != nil, let seconds = recorder.interruptedSeconds {
            handleInterruption(seconds)
            return
        }
        guard startTask == nil, transcribeTask == nil else { return }
        let state = micState
        guard state.isReady || state == .permissionDenied else {
            Haptics.tap()
            micNotice = state.message(typedAlternative: typedAlternative)
            return
        }
        Haptics.tap()
        clearRound()
        NaturalVoice.shared.stop()
        let context = journalContext
        guard context.processingConsent != nil else {
            AIConsentCenter.shared.consentNeeded(accountID: context.accountID)
            return
        }
        guard let scope = journal.begin(context: context, prompt: mode == .guided ? prompt : nil,
                                        saveAudio: saveAudio) else { return }
        saveAudio = false
        let round = roundToken
        let cap = mode == .free
            ? SpeakRecordingCap.seconds(forMinutes: selectedDuration, language: context.targetLanguage,
                                        nativeLanguage: context.nativeLanguage)
            : Tuning.speakGuidedRecordingSeconds
        startTask = Task {
            defer { if round == roundToken { startTask = nil } }
            let table = await recordingTable()
            guard !Task.isCancelled, journal.isCurrent(scope, context: journalContext) else { return }
            let plan = SpeakTranscriptPlan.journal(language: context.targetLanguage, nativeLanguage: context.nativeLanguage,
                                                   table: table, liveStreaming: usesRecognitionReplay || Tuning.speakLiveStreamingAvailable)
            guard plan.isAvailable else {
                journal.cancel()
                micNotice = SpeakTranscriptCopy.unavailable
                return
            }
            if cap > Tuning.speakJournalReminderSeconds, plan.source != .afterSession, !usesRecognitionReplay {
                journal.cancel()
                micNotice = "A ten-minute recording isn’t available here. Choose a shorter session or use Write."
                return
            }
            // Resolve the permission prompt before handing scope to the recorder.
            // A pending permission response can outlive the view that requested it.
            let permitted = usesRecognitionReplay ? true : await recorder.requestPermission()
            guard !Task.isCancelled, journal.isCurrent(scope, context: journalContext) else { return }
            guard permitted else {
                journal.cancel()
                showSettingsAlert = true
                return
            }
            let store = store
            let usesReplay = usesRecognitionReplay
            journal.configure(scope, plan: plan, table: table, vocabulary: store.vocabularySnapshot(), isAuthorized: {
                context.hasSameAuthorization(as: Self.currentJournalContext(store, usesReplay: usesReplay))
            })
            // The worker's consent field controls retention for training.
            recorder.prepareTranscript(plan, sessionId: scope.sessionID, consent: "none") { [weak journal = journal] packet in
                journal?.receive(packet, from: scope)
            }
            let result = await startCapture(scope, maxSeconds: cap)
            guard !Task.isCancelled, journal.isCurrent(scope, context: journalContext) else { return }
            if case .failure(let failure) = result {
                journal.cancel()
                recorder.prepareTranscript(nil)
                switch failure {
                case .unavailable(.permissionDenied): showSettingsAlert = true
                case .unavailable(let other): micNotice = other.message(typedAlternative: typedAlternative)
                case .audioSessionFailed: micNotice = "The microphone couldn't start. Try again, or use Write."
                case .alreadyRecording, .invalidScope: break
                }
            }
        }
    }

    private func recordingTable() async -> SpeakRoutingTable {
        #if DEBUG
        if usesRecognitionReplay { return SpeakJournalReplay.table }
        #endif
        return await SpeakRouteClient.shared.cachedTable()
    }

    private func startCapture(_ scope: SpeakJournalScope, maxSeconds: Int) async -> Result<Void, VoiceRecorder.StartFailure> {
        #if DEBUG
        if usesRecognitionReplay {
            return recorder.startRecognitionReplay(maxSeconds: maxSeconds, packets: SpeakJournalReplay.packets(for: scope))
        }
        #endif
        return await recorder.start(maxSeconds: maxSeconds) { journal.isCurrent(scope, context: journalContext) }
    }

    /// Pick up the manual, cap or interruption stop and settle the same journal once.
    private func finishRecording(reason: SpeakEndReason) {
        guard let scope = journal.scope else { return }
        guard journal.isCurrent(scope, context: journalContext) else {
            clearRound()
            return
        }
        guard journal.beginFinish(scope) else { return }
        let round = roundToken
        transcribeTask = Task {
            let outcome = await journal.transcribe(scope) {
                await recorder.stopAndTranscribe(language: SpeakRouting.normalised(scope.context.targetLanguage),
                                                 useCapturedTranscript: journal.hasSettledRecognition(scope))
            }
            guard !Task.isCancelled, round == roundToken else { return }
            let finished = await journal.finish(scope, outcome: outcome, reason: reason, currentContext: { journalContext },
                                                store: store, capturedSeconds: recorder.capturedSeconds)
            guard !Task.isCancelled, round == roundToken else { return }
            transcribeTask = nil
            guard finished, scope.context.hasSameAuthorization(as: journalContext) else { return }
            let fallbackText: String?
            if case .text(let text) = outcome { fallbackText = text } else { fallbackText = nil }
            if let text = journal.finalizedText ?? fallbackText {
                withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) { spokenText = text }
                if !usesRecognitionReplay, journalRecap == nil, store.activeLanguageHasAuthoredContent {
                    runFeedback(for: text, prompt: scope.prompt?.text ?? "", context: scope.context)
                }
            } else if case .failed(.noKey) = outcome, guestAccess.asksToSignIn {
                micNotice = GuestAccessCopy.hint(.speaking)
            } else {
                micNotice = outcome.message
            }
        }
    }

    /// Something took the microphone mid-recording (a call, Siri, leaving the
    /// app). Say so, naming how much was captured, and only send that fragment
    /// for feedback when there is enough of it to grade — never silently treat a
    /// few seconds as the whole answer (talkmedia-4-3).
    private func handleInterruption(_ seconds: Int?) {
        guard journal.scope != nil, let seconds else { return }
        micNotice = InterruptedRecording.notice(secondsCaptured: seconds)
        if InterruptedRecording.isWorthTranscribing(secondsCaptured: seconds) {
            finishRecording(reason: scenePhase == .background ? .background : .interruption)
        } else {
            cancelVoiceRound()
        }
    }

    /// The microphone's state when it is not ready (E14): three distinct
    /// notices, with the Settings link only where Settings is the fix.
    @ViewBuilder
    private var micNoticeCard: some View {
        let state = micState
        if !state.isReady {
            HStack(alignment: .top, spacing: Space.md) {
                Image(systemName: "mic.slash.fill").kitSans(15).foregroundStyle(Theme.kitSoft).accessibilityHidden(true)
                VStack(alignment: .leading, spacing: Space.xs) {
                    Text(state.title).kitSans(15, weight: .bold).foregroundStyle(Theme.kitInk)
                    Text(state.message(typedAlternative: typedAlternative))
                        .kitSans(14).foregroundStyle(Theme.kitInk)
                        .fixedSize(horizontal: false, vertical: true)
                    if state.canOpenSettings {
                        Button { Haptics.tap(); openSettings() } label: {
                            Text("Open Settings").kitSans(15, weight: .semibold).foregroundStyle(Theme.kitForest)
                                .minimumHitTarget()
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .sandNote(radius: Layout.noteRadius, padding: Layout.notePadding)
        } else if let micNotice {
            HStack(alignment: .top, spacing: Space.md) {
                Image(systemName: "exclamationmark.circle").kitSans(15).foregroundStyle(Theme.kitAmberText).accessibilityHidden(true)
                Text(micNotice).kitSans(14).foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .sandNote(radius: Layout.noteRadius, padding: Layout.notePadding)
        }
    }

    // MARK: - Mic dock (real recording state, capped — E15 / E16)

    /// What the mic says right now: the countdown while recording, the work in
    /// flight, why it can't be used, or what tapping it starts.
    private var micTitle: String {
        let state = micState
        let usable = state.isReady || state == .permissionDenied
        if recorder.isRecording {
            if recorder.isPaused { return "Recording paused · tap to finish" }
            return "Listening… \(SpeakRecordingCap.countdown(secondsLeft: recorder.secondsLeft)) left · tap to finish"
        } else if startTask != nil {
            return "Preparing microphone…"
        } else if transcribeTask != nil || feedbackLoading {
            return transcribeTask != nil ? "Transcribing…" : "Getting feedback…"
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

    private var recordingChoice: some View {
        Toggle("Save this recording on this device", isOn: $saveAudio)
            .kitSans(13, weight: .medium)
            .foregroundStyle(Theme.kitInk)
            .tint(Theme.kitMoss)
            .disabled(startTask != nil || transcribeTask != nil)
            .accessibilityIdentifier("speak-journal-save-audio")
    }

    private var micDock: some View {
        let recording = recorder.isRecording
        return VStack(spacing: Space.md) {
            if recording {
                if let scope = journal.scope, let hint = journal.liveHint,
                   scope.context.hasSameAuthorization(as: journalContext) {
                    hintNote(hint, scope: scope)
                }
                if !recorder.isPaused {
                    SpeakWaveform(color: Theme.kitMoss)
                        .padding(.horizontal, Layout.gutter * 2)
                }
                HStack(spacing: Space.sm) {
                    if !usesRecognitionReplay { pauseButton }
                    micButton
                }
                Text(micTitle)
                    .kitSans(11)
                    .foregroundStyle(Theme.kitSoft)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
                    .accessibilityHidden(true)
            } else {
                micButton
            }
            if stage == .prompt, !recording, micState.isReady {
                recordingChoice
                Text("Audio may be sent for speech recognition. Your transcript may be sent for hints and a recap. Journal text is saved on this device.")
                    .kitSans(11)
                    .foregroundStyle(Theme.kitSoft)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityIdentifier("speak-journal-disclosure")
            }
        }
        .padding(.horizontal, Layout.gutter)
        .padding(.top, Space.md)
        .padding(.bottom, Space.lg)
        .frame(maxWidth: .infinity)
    }

    /// The live hint: a pale green note with an amber bar on its leading edge,
    /// "In <language>" above the suggested phrase.
    private func hintNote(_ hint: SpeakJournalHint, scope: SpeakJournalScope) -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            Text("In \(targetLanguageLabel)")
                .kitSans(11)
                .foregroundStyle(Theme.kitSoft)
            Text(hint.text)
                .kitSans(19, weight: .bold)
                .foregroundStyle(Theme.kitForest)
                .lineLimit(2)
                .accessibilityIdentifier("speak-journal-hint")
        }
        .padding(Layout.hintPadding)
        .padding(.leading, Layout.hintBar)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.kitMint)
        .overlay(alignment: .leading) {
            Rectangle().fill(Theme.kitHoney).frame(width: Layout.hintBar).accessibilityHidden(true)
        }
        .clipShape(RoundedRectangle(cornerRadius: Layout.hintRadius, style: .continuous))
        .id(hint.id)
        .onAppear {
            if recorder.isRecording, journal.isCurrent(scope, context: journalContext) {
                journal.markHintDisplayed(hint)
            }
        }
    }

    /// Pause / Resume while recording: the outline button beside Finish.
    private var pauseButton: some View {
        Button {
            guard let scope = journal.scope, journal.isCurrent(scope, context: journalContext) else {
                clearRound()
                return
            }
            let changed = recorder.isPaused ? recorder.resume() : recorder.pause()
            if !changed { micNotice = "Couldn’t change the recording. You can finish and keep what was captured." }
        } label: {
            Label(recorder.isPaused ? "Resume" : "Pause",
                  systemImage: recorder.isPaused ? "play.fill" : "pause.fill")
                .kitSans(15, weight: .semibold)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(1)
                .padding(.horizontal, Layout.pausePadding)
                .frame(minHeight: Layout.buttonHeight)
                .background(Theme.kitMenuPaper,
                            in: RoundedRectangle(cornerRadius: Layout.buttonRadius, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: Layout.buttonRadius, style: .continuous)
                    .strokeBorder(Theme.kitBorder, lineWidth: 1))
                .contentShape(RoundedRectangle(cornerRadius: Layout.buttonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .fixedSize(horizontal: true, vertical: false)
        .accessibilityIdentifier("speak-journal-pause")
    }

    /// The start bar before recording (its title is `micTitle`) and Finish while
    /// recording: one control, one action, one label for assistive tech.
    private var micButton: some View {
        let state = micState
        let recording = recorder.isRecording
        let busy = startTask != nil || transcribeTask != nil || feedbackLoading
        // A lost input device must never disable Finish.
        let usable = recording || state.isReady || state == .permissionDenied
        return Button {
            toggleRecording()
        } label: {
            micButtonLabel(recording: recording, busy: busy, usable: usable)
                .kitSans(15, weight: .semibold)
                .foregroundStyle(Theme.kitCream)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
                .padding(.horizontal, Space.lg)
                .frame(maxWidth: .infinity, minHeight: Layout.buttonHeight)
                .background(Theme.kitForest.opacity(usable ? 1 : 0.45),
                            in: RoundedRectangle(cornerRadius: Layout.buttonRadius, style: .continuous))
                .contentShape(RoundedRectangle(cornerRadius: Layout.buttonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(!usable || busy)
        .pressable()
        .accessibilityLabel(micTitle)
        .accessibilityIdentifier("speak-journal-mic")
        .accessibilityHint(usable ? "" : state.message(typedAlternative: typedAlternative))
    }

    @ViewBuilder
    private func micButtonLabel(recording: Bool, busy: Bool, usable: Bool) -> some View {
        HStack(spacing: Space.sm) {
            if busy {
                ProgressView().tint(Theme.kitCream)
            } else {
                Image(systemName: recording ? "stop.fill" : (usable ? "mic" : "mic.slash"))
                    .accessibilityHidden(true)
            }
            Text(recording ? "Finish" : micTitle)
        }
    }
}

// MARK: - Embedded in the feed (prompt → recording → working → result)

/// The feed's speak post runs the same round as Guided mode, from the same
/// state and functions, in one paper page with no inner scroll: every state
/// fits by line limits and scale factors, so a vertical swipe always pages the
/// feed.
extension SpeakView {
    private enum EmbeddedStage: Equatable { case prompt, recording, working, result }

    /// One compact feedback line (Corrected, More natural, Tip).
    private struct EmbeddedFeedbackLine {
        let label: String
        let icon: String
        let color: Color
        let text: String
        let speakable: Bool
    }

    private var embeddedStage: EmbeddedStage {
        switch stage {
        case .prompt: return .prompt
        case .recording: return .recording
        case .review:
            if transcribeTask != nil { return .working }
            if canShowJournalReview, spokenText.isEmpty, feedbackLoading { return .working }
            return .result
        }
    }

    /// The post left the screen: it scrolled away, disappeared, or the app went
    /// to the background. A running recording is finished exactly as Stop
    /// finishes it (`finishRecording`), so it is transcribed and written to the
    /// journal. A transcript or feedback already on its way is left to land —
    /// the journal entry is written only when the transcript lands
    /// (`SpeakJournal.finish`), so cancelling it would lose what was said. Only
    /// a microphone that is still starting is dropped: nothing was said yet.
    private func leaveEmbeddedRound(reason: SpeakEndReason) {
        NaturalVoice.shared.stop()
        if recorder.isRecording {
            finishRecording(reason: reason)
            // No journal round owns the recorder: never leave it running off screen.
            if recorder.isRecording, journal.scope == nil { recorder.cancel() }
            let announcement: String = "Recording stopped and kept in your private journal"
            AccessibilityNotification.Announcement(announcement).post()
        } else if startTask != nil {
            clearRound()
        }
    }

    /// Start (or restart) the round on this post's prompt, only while it is the
    /// feed's settled page.
    private func startEmbeddedRound() {
        guard isActive, !recorder.isRecording else { return }
        // A guest's recording could not be heard or answered (no session): ask to sign in; the mic never starts.
        if guestAccess.asksToSignIn {
            Haptics.tap()
            embeddedSignInAsked = true
            return
        }
        toggleRecording()
    }

    private func tryAgain() {
        guard isActive else { return }
        // Settles the finished round (its journal entry is already written) so
        // the new one starts clean; `toggleRecording` gives the haptic.
        clearRound()
        startEmbeddedRound()
    }

    private func embeddedBody(_ insets: FeedChromeInsets) -> some View {
        embeddedStageContent
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .padding(.horizontal, Layout.gutter)
            .padding(.top, insets.top)
            .padding(.bottom, insets.bottom + Space.lg)
            .foregroundStyle(Theme.kitInk)
            .animation(Theme.motion(.easeInOut(duration: 0.25), reduceMotion: reduceMotion), value: embeddedStage)
    }

    @ViewBuilder
    private var embeddedStageContent: some View {
        switch embeddedStage {
        case .prompt: embeddedPromptPage
        case .recording: embeddedRecordingPage
        case .working: embeddedWorkingPage
        case .result: embeddedResultPage
        }
    }

    // MARK: Prompt

    private var embeddedPromptPage: some View {
        ViewThatFits(in: .vertical) {
            embeddedPromptLayout(compact: false)
                .frame(maxHeight: .infinity, alignment: .top)
            embeddedPromptLayout(compact: true)
                .frame(maxHeight: .infinity, alignment: .top)
        }
    }

    private func embeddedPromptLayout(compact: Bool) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            embeddedKicker
            embeddedPromptText(compact: compact)
            if !prompt.challenge.isEmpty {
                Text(prompt.challenge)
                    .kitSans(15)
                    .foregroundStyle(Theme.kitSoft)
                    .lineLimit(compact ? 2 : 6)
                    .minimumScaleFactor(0.85)
            }
            if !prompt.vocabularyFocus.isEmpty {
                Text(prompt.vocabularyFocus.joined(separator: " · "))
                    .kitSans(14)
                    .foregroundStyle(Theme.kitInk)
                    .lineLimit(compact ? 1 : 3)
                    .minimumScaleFactor(0.8)
                    .accessibilityLabel("Suggested words: \(prompt.vocabularyFocus.joined(separator: ", "))")
            }
            micNoticeCard
            Spacer(minLength: Space.lg)
            if embeddedSignInAsked, guestAccess.asksToSignIn {
                GuestSignInCard(feature: .speaking, surface: .card)
            } else {
                embeddedStartButton
                if !guestAccess.asksToSignIn { recordingChoice }
                // The same disclosure the full Speak screen shows before a recording: it must not be shortened.
                Text("The microphone starts only when you tap. Audio may be sent for speech recognition. Your transcript may be sent for hints and a recap. Journal text is saved on this device.")
                    .kitSans(11)
                    .foregroundStyle(Theme.kitSoft)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity)
                    .accessibilityIdentifier("speak-journal-disclosure")
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func embeddedPromptText(compact: Bool) -> some View {
        Text(prompt.text)
            .kitDisplay(compact ? Layout.embeddedCompactPromptSize : Layout.embeddedPromptSize)
            .foregroundStyle(Theme.kitForest)
            .lineLimit(compact ? 4 : 8)
            .minimumScaleFactor(0.6)
            .accessibilityAddTraits(.isHeader)
    }

    private var embeddedKicker: some View {
        Label("Speak · Free expression", systemImage: "waveform")
            .kitSans(12, weight: .semibold)
            .foregroundStyle(Theme.kitMoss)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Private Speak, free expression")
    }

    /// Starts the recording right here (the post's old "open Speak" control).
    private var embeddedStartButton: some View {
        let state = micState
        let usable = state.isReady || state == .permissionDenied
        let busy = startTask != nil
        return Button {
            startEmbeddedRound()
        } label: {
            embeddedStartLabel(busy: busy, usable: usable)
                .kitSans(15, weight: .semibold)
                .foregroundStyle(Theme.kitCream)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
                .padding(.horizontal, Space.lg)
                .frame(maxWidth: .infinity, minHeight: Layout.buttonHeight)
                .background(Theme.kitForest.opacity(usable ? 1 : 0.45),
                            in: RoundedRectangle(cornerRadius: Layout.buttonRadius, style: .continuous))
                .contentShape(RoundedRectangle(cornerRadius: Layout.buttonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(!usable || busy)
        .pressable()
        .accessibilityLabel("Start speaking")
        .accessibilityHint(embeddedStartHint(state: state, usable: usable))
        .accessibilityIdentifier("feed-open-speak")
    }

    @ViewBuilder
    private func embeddedStartLabel(busy: Bool, usable: Bool) -> some View {
        HStack(spacing: Space.sm) {
            if busy {
                ProgressView().tint(Theme.kitCream)
            } else {
                Image(systemName: usable ? "mic" : "mic.slash")
                    .accessibilityHidden(true)
            }
            Text(busy ? "Preparing microphone…" : "Start speaking")
        }
    }

    /// The microphone can be asked for (ready, or denied with the Settings way out).
    private var embeddedMicUsable: Bool {
        let state = micState
        return state.isReady || state == .permissionDenied
    }

    private func embeddedStartHint(state: MicAvailability, usable: Bool) -> String {
        if usable { return "Records your answer here and keeps the recording in your private journal" }
        return state.message(typedAlternative: typedAlternative)
    }

    // MARK: Recording

    private var embeddedRecordingPage: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            embeddedPromptLine
            embeddedTimerRow
            if let scope = journal.scope, let hint = journal.liveHint,
               scope.context.hasSameAuthorization(as: journalContext) {
                hintNote(hint, scope: scope)
            }
            Spacer(minLength: Space.md)
            SpeakWaveform(color: Theme.kitMoss)
            Spacer(minLength: Space.md)
            embeddedStopButton
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// The prompt as a small line at the top of the recording, working and result states.
    private var embeddedPromptLine: some View {
        Text(journal.scope?.prompt?.text ?? prompt.text)
            .kitDisplay(Layout.recordingPromptSize)
            .foregroundStyle(Theme.kitInk.opacity(0.8))
            .lineLimit(2)
            .minimumScaleFactor(0.7)
    }

    /// The elapsed time, and the time the round still has.
    private var embeddedTimerRow: some View {
        let elapsed = SpeakRecordingCap.countdown(secondsLeft: max(0, recorder.capSeconds - recorder.secondsLeft))
        let left = SpeakRecordingCap.countdown(secondsLeft: recorder.secondsLeft)
        return HStack(spacing: Space.sm) {
            Circle()
                .fill(Theme.kitMoss)
                .frame(width: Layout.dotSize, height: Layout.dotSize)
                .accessibilityHidden(true)
            Text(elapsed)
                .kitSans(15, weight: .semibold)
                .monospacedDigit()
                .foregroundStyle(Theme.kitForest)
                .accessibilityLabel("Listening, \(elapsed) recorded")
                .accessibilityIdentifier("feed-speak-recording")
            Spacer(minLength: Space.sm)
            Text("\(left) left")
                .kitSans(12, weight: .semibold)
                .monospacedDigit()
                .foregroundStyle(Theme.kitSoft)
                .lineLimit(1)
        }
    }

    private var embeddedStopButton: some View {
        Button {
            toggleRecording()
        } label: {
            HStack(spacing: Space.sm) {
                Image(systemName: "stop.fill")
                    .accessibilityHidden(true)
                Text("Stop")
            }
            .kitSans(17, weight: .semibold)
            .foregroundStyle(Theme.kitCream)
            .frame(maxWidth: .infinity, minHeight: Layout.embeddedStopHeight)
            .background(Theme.kitForest,
                        in: RoundedRectangle(cornerRadius: Layout.buttonRadius, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: Layout.buttonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityLabel("Stop recording")
        .accessibilityHint("Keeps what you said in your private journal")
        .accessibilityIdentifier("feed-speak-stop")
    }

    // MARK: Working

    private var embeddedWorkingPage: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            embeddedPromptLine
            if transcribeTask != nil { progressRow("Transcribing your speech…") }
            if feedbackLoading { progressRow("Getting feedback…") }
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: Result

    private var embeddedResultPage: some View {
        ViewThatFits(in: .vertical) {
            embeddedResult(rows: 2, transcriptLines: 4)
            embeddedResult(rows: 1, transcriptLines: 3)
            embeddedResult(rows: 0, transcriptLines: 2)
        }
    }

    private func embeddedResult(rows: Int, transcriptLines: Int) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            embeddedPromptLine
            micNoticeCard
            if archiveSaveFailed {
                Text("This journal couldn’t be saved.")
                    .kitSans(15, weight: .semibold)
                    .foregroundStyle(Theme.kitAmberText)
            }
            if canShowJournalReview, !spokenText.isEmpty {
                embeddedHeard(lines: transcriptLines)
            }
            embeddedFeedback(rows: rows)
            Spacer(minLength: 0)
            embeddedTryAgain
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    private func embeddedHeard(lines: Int) -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            Label("What we heard", systemImage: "ear")
                .kitSans(12, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
            Text(spokenText)
                .kitDisplay(Layout.transcriptSize)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(lines)
                .minimumScaleFactor(0.7)
                .accessibilityIdentifier("feed-speak-result")
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    @ViewBuilder
    private func embeddedFeedback(rows: Int) -> some View {
        if let recap = journalRecap {
            embeddedRecap(recap, rows: rows)
        } else if canShowJournalReview {
            if feedbackLoading { progressRow("Getting feedback…") }
            if let failure = feedbackFailure {
                // A guest's feedback request was never sent (no session): the sign-in line, without a button in a post.
                if failure == .noKey, guestAccess.asksToSignIn {
                    GuestSignInCard(feature: .speaking, surface: .card)
                } else {
                    failureCard(failure)
                }
            }
            if let feedback { embeddedFeedbackSummary(feedback, rows: rows) }
        }
    }

    private func embeddedRecap(_ recap: SpeakRecap, rows: Int) -> some View {
        let selected = recap.items.filter { $0.said != nil || $0.better != nil }
        return VStack(alignment: .leading, spacing: Space.sm) {
            Text(embeddedRecapLine(recap.state))
                .kitSans(13, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
                .lineLimit(1)
            ForEach(Array(selected.prefix(rows).enumerated()), id: \.offset) { _, item in
                recapItem(item)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func embeddedRecapLine(_ state: SpeakRecapState) -> String {
        switch state {
        case .shell: return "Analyzing your journal…"
        case .analysisFailed: return "Analysis is incomplete."
        case .lowQuality: return "Some of this recording was hard to hear."
        case .full: return "Journal recap"
        }
    }

    private func embeddedFeedbackSummary(_ f: SpeakFeedback, rows: Int) -> some View {
        let lines = Array(embeddedFeedbackLines(f).prefix(rows))
        return VStack(alignment: .leading, spacing: Space.sm) {
            embeddedScoreLine(f.score)
            ForEach(lines, id: \.label) { line in
                embeddedFeedbackRow(line)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func embeddedFeedbackLines(_ f: SpeakFeedback) -> [EmbeddedFeedbackLine] {
        var lines = [EmbeddedFeedbackLine(label: "Corrected", icon: "checkmark.circle.fill", color: Theme.kitForest,
                                          text: f.corrected, speakable: true)]
        if !f.natural.isEmpty {
            lines.append(EmbeddedFeedbackLine(label: "More natural", icon: "sparkles", color: Theme.kitMoss,
                                              text: f.natural, speakable: true))
        }
        if !f.note.isEmpty {
            lines.append(EmbeddedFeedbackLine(label: "Tip", icon: "lightbulb.fill", color: Theme.kitAmberText,
                                              text: f.note, speakable: false))
        }
        return lines
    }

    /// The score ring beside the round's headline: what it saved, or the fluency.
    private func embeddedScoreLine(_ score: Int) -> some View {
        HStack(spacing: Space.md) {
            PaperScoreRing(fraction: Double(score) / 100, lineWidth: Layout.embeddedRingLine, color: scoreColor(score)) {
                Text("\(score)").kitDisplay(17).foregroundStyle(Theme.kitInk)
            }
            .frame(width: Layout.embeddedScoreRing * chromeScale, height: Layout.embeddedScoreRing * chromeScale)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Fluency")
            .accessibilityValue("\(score) out of 100")
            Text(embeddedHeadline)
                .kitSans(15, weight: .semibold)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
            Spacer(minLength: 0)
        }
    }

    private var embeddedHeadline: String {
        if let outcome = feedbackOutcome { return outcomeHeadline(outcome) }
        return "Fluency, out of 100"
    }

    private func embeddedFeedbackRow(_ line: EmbeddedFeedbackLine) -> some View {
        HStack(alignment: .center, spacing: Space.sm) {
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 6) {
                    Image(systemName: line.icon).kitSans(12).foregroundStyle(line.color).accessibilityHidden(true)
                    Text(line.label).kitSans(12, weight: .semibold).foregroundStyle(Theme.kitSoft)
                }
                Text(line.text)
                    .kitSans(16, weight: .bold)
                    .foregroundStyle(Theme.kitForest)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityElement(children: .combine)
            if line.speakable { embeddedHearButton(line) }
        }
        .mintNote(radius: Layout.noteRadius, padding: Layout.embeddedNotePadding)
    }

    private func embeddedHearButton(_ line: EmbeddedFeedbackLine) -> some View {
        Button {
            Haptics.tap()
            NaturalVoice.shared.speak(line.text)
        } label: {
            Image(systemName: "speaker.wave.2.fill")
                .kitSans(13)
                .foregroundStyle(Theme.kitForest)
                .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Hear \(line.label.lowercased()) phrasing")
    }

    /// A new round on the same prompt, once nothing is still on its way.
    @ViewBuilder
    private var embeddedTryAgain: some View {
        if transcribeTask == nil, !feedbackLoading {
            Button {
                tryAgain()
            } label: {
                Label("Try again", systemImage: "arrow.counterclockwise")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(KitOutlineButtonStyle())
            .disabled(startTask != nil || !embeddedMicUsable)
            .accessibilityHint("Records a new answer to the same prompt")
            .accessibilityIdentifier("feed-speak-try-again")
        }
    }
}

/// A fluency ring drawn for paper: a hairline track and the score's arc.
private struct PaperScoreRing<Label: View>: View {
    let fraction: Double
    var lineWidth: CGFloat
    var color: Color
    @ViewBuilder var label: () -> Label

    var body: some View {
        ZStack {
            Circle().stroke(Theme.kitRule, lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: CGFloat(min(max(fraction, 0), 1)))
                .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
            label()
        }
    }
}

/// The two note grounds of this screen: a pale green note (feedback, recap)
/// and a sand note (permission, availability and error notices).
private extension View {
    func mintNote(radius: CGFloat, padding: CGFloat) -> some View {
        self.padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.kitMint, in: RoundedRectangle(cornerRadius: radius, style: .continuous))
    }

    func sandNote(radius: CGFloat, padding: CGFloat) -> some View {
        self.padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.kitSand, in: RoundedRectangle(cornerRadius: radius, style: .continuous))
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

/// Simple wrapping chips row for tags on paper: hairline capsules with a
/// small key dot in `color`. (Used only by Speak.)
struct FlowChips: View {
    let items: [String]
    var color: Color = Theme.kitMoss
    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 96), spacing: 8, alignment: .leading)], alignment: .leading, spacing: 8) {
            ForEach(items, id: \.self) { word in
                HStack(spacing: 6) {
                    Circle().fill(color).frame(width: 5, height: 5).accessibilityHidden(true)
                    Text(word)
                        .kitSans(14, weight: .semibold)
                        .foregroundStyle(Theme.kitInk)
                        .lineLimit(2)
                }
                .padding(.horizontal, 12).padding(.vertical, 7)
                .background(Theme.kitMenuPaper, in: Capsule())
                .overlay(Capsule().strokeBorder(Theme.kitBorder, lineWidth: 1))
            }
        }
    }
}
