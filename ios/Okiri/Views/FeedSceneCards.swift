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
    static let sendSize: CGFloat = 44
    static let bubbleInset: CGFloat = 48
}

// MARK: - Talk

/// An authored practice invitation. Audio is owned by the presented call.
struct FeedTalkSceneCard: View {
    let item: FeedItem
    let scene: FeedScene
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    let onPickUp: () -> Void
    @Environment(AppStore.self) private var store
    @Environment(\.talkCallAudio) private var audio
    @State private var declined = false

    var body: some View {
        ZStack {
            LinearGradient(colors: [Theme.feedForest.opacity(0.88), Color(hex: "102921")],
                           startPoint: .top, endPoint: .bottom)
                .onTapGesture(count: 2, perform: onDoubleTap)
                .accessibilityHidden(true)
            ViewThatFits(in: .vertical) {
                invitation
                    .frame(maxHeight: .infinity, alignment: .center)
                ScrollView { invitation }
                    .scrollIndicators(.hidden)
            }
            .padding(.leading, Space.lg)
            .padding(.trailing, Layout.railClearance)
            .padding(.top, insets.top)
            .padding(.bottom, insets.bottom)
        }
    }

    private var invitation: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            Text(scene.emoji)
                .font(.system(.largeTitle))
                .padding(Space.lg)
                .background(.white.opacity(0.14), in: Circle())
                .accessibilityHidden(true)
            Label(declined ? "Call declined" : "Incoming practice call", systemImage: "phone")
                .scaledFont(13, weight: .semibold)
                .foregroundStyle(Theme.feedPeach)
                .accessibilityIdentifier("feed-talk-invitation")
            Text(scene.title)
                .scaledSerifDisplay(38, weight: .semibold)
                .foregroundStyle(Theme.feedPaper)
                .accessibilityAddTraits(.isHeader)
            Text(scene.situation)
                .scaledFont(17)
                .foregroundStyle(Theme.feedPaper.opacity(0.9))
                .fixedSize(horizontal: false, vertical: true)
            if !declined {
                if let notice = FeedTalkCallView.unavailability(for: item, store: store, audio: audio) {
                    Text(notice)
                        .scaledFont(14)
                        .foregroundStyle(Theme.feedPeach)
                } else {
                    ViewThatFits(in: .horizontal) {
                        HStack(spacing: Space.md) { actions }
                        VStack(alignment: .leading, spacing: Space.md) { actions }
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    @ViewBuilder
    private var actions: some View {
        Button {
            Haptics.tap()
            declined = true
        } label: {
            Label("Decline", systemImage: "phone.down")
                .padding(.horizontal, Space.md)
                .minimumHitTarget()
                .foregroundStyle(Theme.feedPaper)
                .background(.white.opacity(0.13), in: Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("feed-talk-decline")
        Button(action: onPickUp) {
            Label("Pick up", systemImage: "phone.fill")
                .padding(.horizontal, Space.md)
                .minimumHitTarget()
                .foregroundStyle(Theme.feedForest)
                .background(Theme.feedPaper, in: Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("feed-talk-pick-up")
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
    var canInteract = false

    @State private var draft = ""
    @FocusState private var fieldFocused: Bool

    private var state: FeedSceneState? { scenes.state(for: item) }

    var body: some View {
        ZStack(alignment: .top) {
            FeedCardGround(family: .text, variant: FeedCardCover.variant(for: item.id))   // wave 5: the Text ground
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
        .disabled(!canInteract)
        .onChange(of: canInteract) { _, active in
            if !active { fieldFocused = false }
        }
    }

    private var canReply: Bool {
        guard canInteract else { return false }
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
                    guard canReply else { return }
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
            FeedKickerChip(family: scene.mode == .talk ? .talk : .text, label: FeedSceneFlow.modeLabel(scene.mode))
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
                    NaturalVoice.shared.speak(turn.french, surface: .sceneLine)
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
    @Environment(AppStore.self) private var store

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
                // A guest's reply was never sent (no session): say what signing in opens, not "not available".
                Text(failure == .noKey && store.guestAccess(on: .card).asksToSignIn
                     ? GuestAccessCopy.hint(.kiri) : failure.message)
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
