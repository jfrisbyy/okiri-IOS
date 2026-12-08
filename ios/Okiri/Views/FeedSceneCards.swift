//
//  FeedSceneCards.swift
//  Okiri
//
//  The Talk and Text cards of For you (docs/redesign-pass3-notes.md, "Talk and
//  Text cards in For you"):
//   • Talk: a short situation, the character's opening line, and "Answer out
//     loud". The learner's spoken reply is transcribed and sent; the
//     character's lines are spoken.
//   • Text: an incoming message thread. The learner replies with a suggested
//     reply or by typing, and the thread continues.
//
//  Cards only draw `FeedSceneState` and call `FeedSceneController`
//  (`Services/FeedScenes.swift`), which judges every reply, books the evidence
//  and talks to the conversation service. Recording and playback are the
//  view's. Scrolling away ends the scene (`FeedModel.cardDidDisappear`); the
//  card stops the microphone and the voice when it leaves the screen. Every
//  French line is the scenario's own or the conversation service's.
//

import Foundation
import SwiftUI

private enum Layout {
    /// Trailing room text keeps clear of the action rail.
    static let railClearance: CGFloat = 76
    static let bubbleRadius: CGFloat = 18
    static let titleSize: CGFloat = 26
    static let emojiSize: CGFloat = 34
    static let micSize: CGFloat = 84
    static let sendSize: CGFloat = 44
    static let bubbleInset: CGFloat = 48
}

// MARK: - Talk

/// A Talk scene: situation, opening line, "Answer out loud".
struct FeedTalkSceneCard: View {
    let item: FeedItem
    let scene: FeedScene
    let scenes: FeedSceneController
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void

    @State private var recorder = VoiceRecorder()
    @State private var micNotice: String? = nil
    @State private var transcribeTask: Task<Void, Never>? = nil

    private var state: FeedSceneState? { scenes.state(for: item) }

    var body: some View {
        ZStack(alignment: .top) {
            // Talk scenes stay dark in both appearances (pass 3, light mode).
            LinearGradient(colors: [Theme.secondary.opacity(0.55), Theme.indigo.opacity(0.35), Theme.background],
                           startPoint: .topLeading, endPoint: .bottom)
                .contentShape(Rectangle())
                .onTapGesture(count: 2, perform: onDoubleTap)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: Space.md) {
                FeedSceneHeader(scene: scene, why: item.why, systemImage: "waveform")
                Spacer(minLength: Space.sm)
                FeedSceneThread(state: state, opening: scene, conceptName: scene.conceptName, speakable: true)
                FeedSceneStatusLine(state: state, onRetry: { _ = scenes.retry(item) })
                if let micNotice {
                    Text(micNotice)
                        .scaledFont(14, weight: .semibold)
                        .foregroundStyle(Theme.warningText)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: Space.sm)
                if state?.status.isOver != true { micRow }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .padding(.leading, Space.lg)
            .padding(.trailing, Layout.railClearance)
            .padding(.top, insets.top)
            .padding(.bottom, insets.bottom)
        }
        .environment(\.colorScheme, .dark)
        .onChange(of: state?.turns.count) { _, _ in speakLatestTutorLine() }
        .onDisappear {
            transcribeTask?.cancel()
            transcribeTask = nil
            recorder.cancel()
            NaturalVoice.shared.stop()
        }
    }

    private var canAnswer: Bool {
        guard let state else { return true }
        switch state.status {
        case .waiting, .failed: return true
        case .replying, .finished, .left: return false
        }
    }

    private var micRow: some View {
        HStack(spacing: Space.lg) {
            GlassCircleButton(systemImage: recorder.isTranscribing ? "hourglass" : (recorder.isRecording ? "stop.fill" : "mic.fill"),
                              accessibilityLabel: recorder.isRecording ? "Stop recording" : FeedSceneFlow.talkAction,
                              size: Layout.micSize, tint: Theme.primary, action: toggleMic)
                .disabled(!canAnswer || recorder.isTranscribing)
            Text(recorder.isRecording ? "Listening… tap to stop" : FeedSceneFlow.talkAction)
                .scaledFont(16, weight: .semibold)
                .foregroundStyle(.white.opacity(0.85))
                .accessibilityHidden(true)
        }
    }

    /// The character's newest reply is spoken once it arrives (the opening has its own
    /// replay button, so the microphone never records it).
    private func speakLatestTutorLine() {
        guard let state, !state.status.isOver, state.turns.count > 1, !recorder.isRecording,
              let last = state.turns.last, last.role == .tutor else { return }
        NaturalVoice.shared.speak(last.french)
    }

    private func toggleMic() {
        if recorder.isRecording {
            Haptics.select()
            finishListening()
            return
        }
        Haptics.tap()
        micNotice = nil
        NaturalVoice.shared.stop()
        scenes.start(item)
        Task {
            let result = await recorder.start(maxSeconds: Tuning.feedSceneRecordingSeconds)
            if case .failure(let failure) = result {
                switch failure {
                case .unavailable(let state): micNotice = state.message(typedAlternative: "scroll on")
                case .audioSessionFailed: micNotice = "The microphone couldn't start. Try again."
                case .alreadyRecording: break
                }
            }
        }
    }

    private func finishListening() {
        transcribeTask = Task {
            let outcome = await recorder.stopAndTranscribe(language: "fra")
            guard !Task.isCancelled else { return }
            switch outcome {
            case .text(let text):
                scenes.send(item, reply: text, source: .spoken)
            case .nothingHeard, .failed:
                micNotice = outcome.message
            }
        }
    }
}

// MARK: - Text

/// A Text scene: an incoming thread, suggested replies and a field to type in.
struct FeedTextSceneCard: View {
    let item: FeedItem
    let scene: FeedScene
    let scenes: FeedSceneController
    /// The feed's target language (FE-21): the field's placeholder names it.
    let language: FeedLanguage
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void

    @State private var draft = ""
    @FocusState private var fieldFocused: Bool

    private var state: FeedSceneState? { scenes.state(for: item) }

    var body: some View {
        ZStack(alignment: .top) {
            LinearGradient(colors: [Theme.primary.opacity(0.35), Theme.secondary.opacity(0.25), Theme.background],
                           startPoint: .topTrailing, endPoint: .bottom)
                .contentShape(Rectangle())
                .onTapGesture(count: 2, perform: onDoubleTap)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: Space.md) {
                FeedSceneHeader(scene: scene, why: item.why, systemImage: "message.fill")
                Spacer(minLength: Space.sm)
                FeedSceneThread(state: state, opening: scene, conceptName: scene.conceptName, speakable: false)
                FeedSceneStatusLine(state: state, onRetry: { _ = scenes.retry(item) })
                Spacer(minLength: Space.sm)
                if state?.status.isOver != true { replyArea }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .padding(.leading, Space.lg)
            .padding(.trailing, Layout.railClearance)
            .padding(.top, insets.top)
            .padding(.bottom, insets.bottom)
        }
    }

    private var canReply: Bool {
        guard let state else { return true }
        switch state.status {
        case .waiting, .failed: return true
        case .replying, .finished, .left: return false
        }
    }

    private var suggestions: [String] { state?.suggestions ?? [scene.starter] }

    private var replyArea: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            ForEach(suggestions, id: \.self) { suggestion in
                Button {
                    Haptics.tap()
                    scenes.start(item)
                    scenes.send(item, reply: suggestion, source: .suggestion)
                } label: {
                    Text(suggestion)
                        .multilineTextAlignment(.leading)
                }
                .buttonStyle(.okiriGlass)
                .disabled(!canReply)
                .accessibilityHint("Sends this suggested reply")
            }
            HStack(spacing: Space.sm) {
                TextField(FeedSceneFlow.typePlaceholder(language), text: $draft)
                    .textInputAutocapitalization(.sentences)
                    .autocorrectionDisabled()
                    .focused($fieldFocused)
                    .submitLabel(.send)
                    .onSubmit(sendDraft)
                    .padding(.horizontal, Space.md)
                    .frame(minHeight: Theme.minimumHitTarget)
                    .glassSurface(in: Capsule())
                GlassCircleButton(systemImage: "arrow.up", accessibilityLabel: FeedSceneFlow.textAction,
                                  size: Layout.sendSize, tint: Theme.primary, action: sendDraft)
                    .disabled(!canReply || draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
    }

    private func sendDraft() {
        let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard canReply, !text.isEmpty else { return }
        Haptics.tap()
        scenes.start(item)
        if scenes.send(item, reply: text, source: .typed) != nil {
            draft = ""
            fieldFocused = false
        }
    }
}

// MARK: - Shared pieces

/// The pill, the situation and what the scene gives a chance to practise.
private struct FeedSceneHeader: View {
    let scene: FeedScene
    let why: String?
    let systemImage: String

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            GlassPill(tint: Theme.secondary) {
                Image(systemName: systemImage)
                Text(FeedSceneFlow.modeLabel(scene.mode))
            }
            .accessibilityElement(children: .combine)
            HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
                Text(scene.emoji)
                    .font(.system(size: Layout.emojiSize))
                    .accessibilityHidden(true)
                Text(scene.title)
                    .scaledFont(Layout.titleSize, weight: .heavy)
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .minimumScaleFactor(0.75)
                    .accessibilityAddTraits(.isHeader)
            }
            Text(scene.situation)
                .scaledFont(15)
                .foregroundStyle(.white.opacity(0.8))
                .fixedSize(horizontal: false, vertical: true)
            Text(FeedSceneFlow.practiceLine(scene))
                .scaledFont(13, weight: .semibold)
                .foregroundStyle(Theme.primaryText)
            if let why {
                Text(why)
                    .scaledFont(13)
                    .foregroundStyle(.white.opacity(0.6))
            }
        }
    }
}

/// The newest turns of the thread, the character on the left and the learner on
/// the right, with light feedback under the learner's judged replies.
private struct FeedSceneThread: View {
    let state: FeedSceneState?
    let opening: FeedScene
    let conceptName: String
    /// Character lines can be replayed (Talk).
    let speakable: Bool
    @Environment(AppStore.self) private var store
    /// AS-2: the character line the learner long-pressed to report.
    @State private var reportReply: ChatTurn? = nil

    private var turns: [ChatTurn] {
        state?.visibleTurns() ?? [ChatTurn(role: .tutor, french: opening.opening, english: opening.openingEnglish,
                                           correction: nil)]
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            ForEach(turns) { turn in
                if turn.role == .tutor {
                    tutorBubble(turn)
                } else {
                    learnerBubble(turn)
                }
            }
        }
        .sheet(item: $reportReply) { turn in
            AIReportSheet(language: store.activeLanguageCode, surface: .inCharacter, reply: turn.french)
        }
    }

    private func tutorBubble(_ turn: ChatTurn) -> some View {
        HStack(alignment: .top, spacing: Space.sm) {
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(turn.french)
                    .scaledFont(17, weight: .semibold)
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: false, vertical: true)
                if !turn.english.isEmpty {
                    Text(turn.english)
                        .scaledFont(13)
                        .foregroundStyle(.white.opacity(0.6))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding(Space.md)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.bubbleRadius, style: .continuous))
            .accessibilityElement(children: .combine)
            .contextMenu { AIReportMenuItem { reportReply = turn } }   // AS-2: "Report this reply"
            if speakable {
                GlassCircleButton(systemImage: "speaker.wave.2.fill", accessibilityLabel: "Hear it again") {
                    NaturalVoice.shared.speak(turn.french)
                }
            }
            Spacer(minLength: Layout.bubbleInset)
        }
    }

    private func learnerBubble(_ turn: ChatTurn) -> some View {
        VStack(alignment: .trailing, spacing: Space.xs) {
            HStack {
                Spacer(minLength: Layout.bubbleInset)
                Text(turn.french)
                    .scaledFont(16, weight: .semibold)
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(Space.md)
                    .glassSurface(in: RoundedRectangle(cornerRadius: Layout.bubbleRadius, style: .continuous),
                                  tint: Theme.primary.opacity(0.45))
            }
            if let judgement = state?.judgements[turn.id],
               let line = FeedSceneFlow.judgementLine(judgement, conceptName: conceptName) {
                Text(line)
                    .scaledFont(13, weight: .bold)
                    .foregroundStyle(isCorrect(judgement) ? Theme.successText : Theme.warningText)
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }
        }
    }

    private func isCorrect(_ judgement: SceneJudgement) -> Bool {
        if case .correctUse = judgement { return true }
        return false
    }
}

/// Replying, a failure with "Try again", or the scene's end.
private struct FeedSceneStatusLine: View {
    let state: FeedSceneState?
    let onRetry: () -> Void

    var body: some View {
        switch state?.status {
        case .replying?:
            HStack(spacing: Space.sm) {
                ProgressView().tint(.white)
                Text(FeedSceneFlow.replyingLine)
                    .scaledFont(14, weight: .semibold)
                    .foregroundStyle(.white.opacity(0.75))
            }
        case .failed(let failure)?:
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(failure.message)
                    .scaledFont(14, weight: .semibold)
                    .foregroundStyle(Theme.warningText)
                    .fixedSize(horizontal: false, vertical: true)
                if failure.isRetryable {
                    Button("Try again", action: onRetry)
                        .buttonStyle(.okiriGlass)
                }
            }
        case .finished?, .left?:
            Text(FeedSceneFlow.overLine)
                .scaledFont(14, weight: .semibold)
                .foregroundStyle(.white.opacity(0.75))
        case .waiting?, nil:
            EmptyView()
        }
    }
}
