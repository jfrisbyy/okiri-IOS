//
//  FeedSceneCards.swift
//  Okiri
//
//  The Talk and Text cards of For you (docs/redesign-pass3-notes.md, "Talk and
//  Text cards in For you"):
//   • Talk: an incoming call. Picked up, the call runs inside the post
//     (`FeedInlineTalkCall`, ConverseView.swift); scrolling away ends it the
//     way the full-screen call's leave does, and the post shows what it saved.
//   • Text: an incoming message thread. The learner replies with a suggested
//     reply or by typing, and the thread continues. Some posts open on a
//     scenario quote card (`FeedTextSceneOpening`) until the scene starts.
//
//  Cards only draw `FeedSceneState` and call `FeedSceneController`
//  (`Services/FeedScenes.swift`), which judges every reply, books the evidence
//  and talks to the conversation service. Recording and playback are the
//  view's. Scrolling away ends the scene (`FeedModel.cardDidDisappear`); the
//  card stops the microphone and the voice when it leaves the screen. Every
//  French line is the scenario's own or the conversation service's.
//
//  Looks: the native kit's "Speaking in the feed" board (incoming call, open
//  speaking prompt) and the in-feed scenario of "Micro lessons & scenarios".
//

import Foundation
import SwiftUI

private enum Layout {
    /// Side margins of a scene or prompt page.
    static let margin: CGFloat = 24
    /// The call ground's soft highlight.
    static let glowRadius: CGFloat = 320
    /// The caller's name and "is calling." lines.
    static let callerSize: CGFloat = 54
    static let declinedSize: CGFloat = 34
    /// The round call controls and the room between them.
    static let declineSize: CGFloat = 52
    static let pickUpSize: CGFloat = 56
    static let pickUpRing: CGFloat = 4
    static let controlGap: CGFloat = 64
    static let controlWidth: CGFloat = 64
    static let controlHeight: CGFloat = 76
    /// Text scenario: bubbles, reply rows, the field and the send button.
    static let bubbleRadius: CGFloat = 14
    static let bubbleVertical: CGFloat = 14
    static let bubbleHorizontal: CGFloat = 18
    static let bubbleInset: CGFloat = 48
    static let partnerLineSize: CGFloat = 24
    static let choiceHeight: CGFloat = 52
    static let choiceRing: CGFloat = 18
    static let fieldRadius: CGFloat = 22
    static let sendSize: CGFloat = 44
    /// Talk: the saved page's "Call again".
    static let actionHeight: CGFloat = 48
    /// Text, opening look (the scenario quote card): the scrims over the artwork, the card and its line.
    static let pageMargin: CGFloat = 19
    static let topScrimHeight: CGFloat = 170
    static let bottomScrimHeight: CGFloat = 470
    static let topScrimOpacity: Double = 0.62
    static let bottomScrimOpacity: Double = 0.82
    static let quoteCardPadding: CGFloat = 20
    static let quoteCardRadius: CGFloat = 20
    static let quoteCardNotch: CGFloat = 4
    static let quoteLineSize: CGFloat = 36
    static let tryReplyHeight: CGFloat = 46
    static let chipRadius: CGFloat = 18
    static let chipFillOpacity: Double = 0.16
    static let chipStrokeOpacity: Double = 0.38
    static let openingChips = 2
    /// The scrim's warm near-black (the mockup's rgb(30, 22, 16)); a candidate for the shared theme.
    static let scrim = Color(red: 30 / 255, green: 22 / 255, blue: 16 / 255)
}

// MARK: - Talk

/// An authored practice call. Picked up, the call happens in the post itself
/// (`FeedInlineTalkCall`, which owns the audio); scrolling away ends it and keeps what it saved.
struct FeedTalkSceneCard: View {
    let item: FeedItem
    let scene: FeedScene
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    /// The post is the feed's settled current page and the feed is active.
    let isActive: Bool
    @Environment(AppStore.self) private var store
    @Environment(\.talkCallAudio) private var audio
    @State private var phase: TalkCardPhase = .invitation
    /// A guest picked up: the sign-in call to action stands in for the call's controls.
    @State private var signInAsked = false

    /// A guest sees the call like anyone; picking up asks to sign in instead of opening it (the tutor needs a session).
    private var signInFeature: PaidFeature? { FeedTalkCallView.signInFeature(for: item, store: store, audio: audio) }

    /// What the post shows: the incoming call, the declined note, the live call, or what a call saved.
    private enum TalkCardPhase {
        case invitation
        case declined
        case live
        case saved(FeedTalkCallSummary)
    }

    var body: some View {
        ZStack {
            FeedCallGround()
                .modifier(FeedTapTargets(onDoubleTap: onDoubleTap))
                .accessibilityHidden(true)
            phaseContent
        }
    }

    /// The live call fits the page on its own and never scrolls (a swipe pages the feed); the
    /// quieter pages fall back to scrolling only when the text is too large to fit.
    @ViewBuilder
    private var phaseContent: some View {
        switch phase {
        case .live:
            FeedInlineTalkCall(item: item, insets: insets, isActive: isActive) { outcome in
                callEnded(outcome)
            }
        case .invitation, .declined, .saved:
            ViewThatFits(in: .vertical) {
                page
                    .frame(maxHeight: .infinity, alignment: .bottom)
                ScrollView { page }
                    .scrollIndicators(.hidden)
            }
            .padding(.horizontal, Layout.margin)
            .padding(.top, insets.top)
            .padding(.bottom, insets.bottom)
        }
    }

    @ViewBuilder
    private var page: some View {
        switch phase {
        case .invitation, .live:
            invitation
        case .declined:
            declinedPage
        case .saved(let summary):
            savedPage(summary)
        }
    }

    /// The scenario's own title: where the call happens.
    private var place: String { scene.title }

    /// The app's conversation partner (the Talk feature's own name, as in "Talk with Kiri").
    private var caller: String { "Kiri" }

    private var invitation: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Label("Incoming practice call", systemImage: "phone")
                .kitSans(12, weight: .semibold)
                .foregroundStyle(.white.opacity(0.9))
                .accessibilityIdentifier("feed-talk-invitation")
            callerLines
            Text(scene.situation)
                .kitSans(16)
                .foregroundStyle(.white.opacity(0.92))
                .lineLimit(4)
                .fixedSize(horizontal: false, vertical: true)
            placeLine
            KitRule(color: .white.opacity(0.25))
                .padding(.top, Space.xs)
            controlsOrNotice
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var callerLines: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(caller)
                .kitDisplay(Layout.callerSize)
                .foregroundStyle(.white)
            Text("is calling.")
                .kitDisplay(Layout.callerSize, italic: true)
                .foregroundStyle(Theme.kitCream)
        }
        .lineLimit(2)
        .minimumScaleFactor(0.6)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(caller) is calling")
        .accessibilityAddTraits(.isHeader)
    }

    private var placeLine: some View {
        HStack(spacing: Space.xs) {
            Image(systemName: "leaf")
                .accessibilityHidden(true)
            Text("\(place) · \(store.currentTargetLanguage.displayName)")
        }
        .kitSans(13)
        .foregroundStyle(.white.opacity(0.8))
    }

    @ViewBuilder
    private var controlsOrNotice: some View {
        if let feature = signInFeature {
            if signInAsked {
                GuestSignInCard(feature: feature, surface: .card)
            } else {
                callControls
            }
        } else if let notice = FeedTalkCallView.unavailability(for: item, store: store, audio: audio) {
            Text(notice)
                .kitSans(14)
                .foregroundStyle(Theme.kitPeach)
                .fixedSize(horizontal: false, vertical: true)
        } else {
            callControls
        }
    }

    private var callControls: some View {
        VStack(spacing: Space.md) {
            HStack(alignment: .top, spacing: Layout.controlGap) {
                declineButton
                pickUpButton
            }
            .frame(maxWidth: .infinity)
            Text("Your microphone stays off until you pick up.")
                .kitSans(11)
                .foregroundStyle(.white.opacity(0.75))
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
        }
    }

    private var declineButton: some View {
        Button {
            Haptics.tap()
            phase = .declined
        } label: {
            FeedCallControl(title: "Decline", systemImage: "phone.down.fill", glyphSize: 18,
                            diameter: Layout.declineSize, fill: .white.opacity(0.16), glyph: .white,
                            stroke: Color.white.opacity(0.35), ring: nil)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Decline")
        .accessibilityIdentifier("feed-talk-decline")
    }

    private var pickUpButton: some View {
        Button(action: pickUp) {
            FeedCallControl(title: "Pick up", systemImage: "phone.fill", glyphSize: 20,
                            diameter: Layout.pickUpSize, fill: Theme.kitLime, glyph: Theme.kitForest,
                            stroke: nil, ring: Theme.kitLime.opacity(0.35))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Pick up")
        .accessibilityIdentifier("feed-talk-pick-up")
    }

    private var declinedPage: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text("Call declined")
                .kitDisplay(Layout.declinedSize)
                .foregroundStyle(Theme.kitCream)
                .accessibilityAddTraits(.isHeader)
                .accessibilityIdentifier("feed-talk-invitation")
            Text(scene.title)
                .kitSans(16, weight: .semibold)
                .foregroundStyle(.white.opacity(0.92))
            Text(scene.situation)
                .kitSans(16)
                .foregroundStyle(.white.opacity(0.85))
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// After a call with at least one reply: what it saved, and the way to call again.
    private func savedPage(_ summary: FeedTalkCallSummary) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text("Call saved")
                .kitDisplay(Layout.declinedSize)
                .foregroundStyle(Theme.kitCream)
                .accessibilityAddTraits(.isHeader)
                .accessibilityIdentifier("feed-talk-saved")
            VStack(alignment: .leading, spacing: Space.xs) {
                ForEach(Self.savedLines(summary), id: \.self) { line in
                    Text(line)
                        .kitSans(16)
                        .foregroundStyle(.white.opacity(0.92))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Text(scene.title)
                .kitSans(14, weight: .semibold)
                .foregroundStyle(.white.opacity(0.75))
            KitRule(color: .white.opacity(0.25))
                .padding(.top, Space.xs)
            callAgainButton
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var callAgainButton: some View {
        Button(action: callAgain) {
            Label("Call again", systemImage: "phone.fill")
                .kitSans(15, weight: .semibold)
                .foregroundStyle(Theme.kitForest)
                .frame(maxWidth: .infinity, minHeight: Layout.actionHeight)
                .background(Theme.kitLime, in: Capsule())
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Call again")
        .accessibilityHint("Shows \(caller)'s call again")
    }

    /// The learner's replies, then what the call's recap put in My words (the call's own counts).
    private static func savedLines(_ summary: FeedTalkCallSummary) -> [String] {
        let replies = summary.replies == 1 ? "You replied once." : "You replied \(summary.replies) times."
        let words = HomeCopy.myWordsTitle
        if summary.correctionsSaved > 0 {
            let noun = summary.correctionsSaved == 1 ? "correction" : "corrections"
            return [replies, "\(summary.correctionsSaved) \(noun) saved to \(words)."]
        }
        if summary.correctionsAlreadySaved > 0 {
            let noun = summary.correctionsAlreadySaved == 1 ? "correction was" : "corrections were"
            return [replies, "\(summary.correctionsAlreadySaved) \(noun) already in \(words)."]
        }
        return [replies, "Nothing new to save to \(words)."]
    }

    private func pickUp() {
        guard isActive else { return }
        if signInFeature != nil {
            // A guest: the call needs a session. Ask to sign in; the call is never opened.
            Haptics.tap()
            signInAsked = true
            return
        }
        guard FeedTalkCallView.unavailability(for: item, store: store, audio: audio) == nil else { return }
        Haptics.select()
        phase = .live
    }

    /// The call ended: a call with replies shows what it saved; one with none rings again.
    private func callEnded(_ outcome: ConverseInlineOutcome) {
        switch outcome {
        case .closed:
            phase = .invitation
        case .saved(let summary):
            phase = .saved(summary)
        }
    }

    private func callAgain() {
        guard isActive else { return }
        Haptics.tap()
        phase = .invitation
    }
}

/// The incoming call's deep green ground with a soft lime glow at the top trailing corner.
private struct FeedCallGround: View {
    var body: some View {
        ZStack {
            LinearGradient(stops: [.init(color: Theme.kitMoss, location: 0),
                                   .init(color: Theme.kitForest, location: 0.55),
                                   .init(color: Theme.kitPine, location: 1)],
                           startPoint: .top, endPoint: .bottom)
            RadialGradient(colors: [Theme.kitLime.opacity(0.14), .clear], center: .topTrailing,
                           startRadius: 0, endRadius: Layout.glowRadius)
        }
    }
}

/// A round call control with its caption under it (the label of one button).
private struct FeedCallControl: View {
    let title: String
    let systemImage: String
    let glyphSize: CGFloat
    let diameter: CGFloat
    let fill: Color
    let glyph: Color
    let stroke: Color?
    let ring: Color?

    var body: some View {
        VStack(spacing: Space.sm) {
            circle
                .accessibilityHidden(true)
            Text(title)
                .kitSans(13, weight: .semibold)
                .foregroundStyle(.white)
        }
        .frame(minWidth: Layout.controlWidth, minHeight: Layout.controlHeight)
        .contentShape(Rectangle())
    }

    private var circle: some View {
        ZStack {
            if let ring {
                Circle()
                    .stroke(ring, lineWidth: Layout.pickUpRing)
                    .frame(width: diameter + Layout.pickUpRing * 2, height: diameter + Layout.pickUpRing * 2)
            }
            Circle()
                .fill(fill)
                .frame(width: diameter, height: diameter)
            if let stroke {
                Circle()
                    .stroke(stroke, lineWidth: 1)
                    .frame(width: diameter, height: diameter)
            }
            Image(systemName: systemImage)
                .font(.system(size: glyphSize, weight: .semibold))
                .foregroundStyle(glyph)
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
    var canInteract = false

    @Environment(AppStore.self) private var store
    @State private var draft = ""
    @FocusState private var fieldFocused: Bool
    /// "Try a reply" on the opening look: carry on in the thread.
    @State private var continuedToThread = false
    /// A guest tried a reply: the sign-in call to action stands in for the reply area.
    @State private var signInAsked = false

    private var state: FeedSceneState? { scenes.state(for: item) }

    /// A guest sees the scene like anyone; a reply asks to sign in instead of being sent (the tutor needs a session).
    private var signInFeature: PaidFeature? {
        GuestCardGate.signInFeature(for: item, access: store.guestAccess(on: .card))
    }

    var body: some View {
        content
            .disabled(!canInteract)
            .onChange(of: canInteract) { _, active in
                if !active { fieldFocused = false }
            }
    }

    /// The scenario quote card while the scene is still at its opening (for the posts that wear
    /// that look); the thread as soon as anything has happened.
    @ViewBuilder
    private var content: some View {
        if showsOpeningLook {
            FeedTextSceneOpening(scene: scene, suggestions: Array(suggestions.prefix(Layout.openingChips)),
                                 canReply: canReply, insets: insets, onDoubleTap: onDoubleTap,
                                 onTryReply: tryReply, onSuggestion: { suggestion in send(suggestion) })
        } else {
            threadPage
        }
    }

    private var showsOpeningLook: Bool {
        guard !continuedToThread,
              FeedLooks.stableIndex(item.id, count: 2, salt: "scene") == 1 else { return false }
        guard let state else { return true }
        return state.learnerTurns == 0 && state.turns.count <= 1 && state.status == .waiting
    }

    private var threadPage: some View {
        ZStack(alignment: .top) {
            Theme.kitPine
                .modifier(FeedTapTargets(onDoubleTap: onDoubleTap))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: Space.md) {
                FeedSceneHeader(scene: scene, why: item.why, learnerTurns: state?.learnerTurns ?? 0)
                Spacer(minLength: Space.sm)
                FeedSceneThread(state: state, opening: scene, conceptName: scene.conceptName, speakable: false)
                FeedSceneStatusLine(state: state, onRetry: { _ = scenes.retry(item) })
                Spacer(minLength: Space.sm)
                if signInAsked, let feature = signInFeature {
                    GuestSignInCard(feature: feature, surface: .card)
                } else if state?.status.isOver != true {
                    replyArea
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .padding(.horizontal, Layout.margin)
            .padding(.top, insets.top)
            .padding(.bottom, insets.bottom)
        }
    }

    /// "Try a reply": open the scene and carry on in the thread (its suggestions and field).
    private func tryReply() {
        guard canReply, !askToSignIn() else { return }
        Haptics.tap()
        scenes.start(item)
        continuedToThread = true
    }

    /// A guest's reply is never sent and the scene never started (the tutor needs a session): the thread opens
    /// on the sign-in call to action. True when it did; false for a learner with a session.
    private func askToSignIn() -> Bool {
        guard signInFeature != nil else { return false }
        Haptics.tap()
        fieldFocused = false
        signInAsked = true
        continuedToThread = true
        return true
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

    private var canSendDraft: Bool {
        canReply && !draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private var replyArea: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            VStack(spacing: 0) {
                ForEach(Array(suggestions.enumerated()), id: \.offset) { index, suggestion in
                    if index > 0 { KitRule(color: .white.opacity(0.2)) }
                    suggestionRow(suggestion, index: index)
                }
            }
            replyField
        }
    }

    private func suggestionRow(_ suggestion: String, index: Int) -> some View {
        Button {
            send(suggestion)
        } label: {
            FeedSceneChoiceRow(letter: Self.letter(index), text: suggestion)
        }
        .buttonStyle(.plain)
        .disabled(!canReply)
        .opacity(canReply ? 1 : 0.5)
        .accessibilityLabel(suggestion)
        .accessibilityHint("Sends this suggested reply")
    }

    /// "A", "B", "C"… for a reply row.
    private static func letter(_ index: Int) -> String {
        let letters = Array("ABCDEFGHIJ")
        return index < letters.count ? String(letters[index]) : String(index + 1)
    }

    private var replyField: some View {
        HStack(spacing: Space.sm) {
            TextField(FeedSceneFlow.typePlaceholder(language), text: $draft)
                .textInputAutocapitalization(.sentences)
                .autocorrectionDisabled()
                .focused($fieldFocused)
                .submitLabel(.send)
                .onSubmit(sendDraft)
                .kitSans(16)
                .foregroundStyle(Theme.kitInk)
                .padding(.horizontal, Space.md)
                .frame(minHeight: Layout.sendSize)
                .background(Theme.kitCream, in: RoundedRectangle(cornerRadius: Layout.fieldRadius, style: .continuous))
                .environment(\.colorScheme, .light)
            Button(action: sendDraft) {
                Image(systemName: "arrow.up")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(Theme.kitForest)
                    .frame(width: Layout.sendSize, height: Layout.sendSize)
                    .background(Theme.kitLime, in: Circle())
            }
            .buttonStyle(.plain)
            .disabled(!canSendDraft)
            .opacity(canSendDraft ? 1 : 0.5)
            .accessibilityLabel(FeedSceneFlow.textAction)
        }
    }

    private func send(_ suggestion: String) {
        guard canReply, !askToSignIn() else { return }
        Haptics.tap()
        scenes.start(item)
        scenes.send(item, reply: suggestion, source: .suggestion)
    }

    private func sendDraft() {
        let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard canReply, !text.isEmpty, !askToSignIn() else { return }
        Haptics.tap()
        scenes.start(item)
        if scenes.send(item, reply: text, source: .typed) != nil {
            draft = ""
            fieldFocused = false
        }
    }
}

/// One suggested reply: its letter, the line and an empty ring.
private struct FeedSceneChoiceRow: View {
    let letter: String
    let text: String

    var body: some View {
        HStack(spacing: Space.md) {
            Text(letter)
                .kitSans(11, weight: .semibold)
                .foregroundStyle(.white.opacity(0.65))
                .accessibilityHidden(true)
            Text(text)
                .kitSans(17)
                .foregroundStyle(.white)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: Space.sm)
            Circle()
                .stroke(.white.opacity(0.5), lineWidth: 1)
                .frame(width: Layout.choiceRing, height: Layout.choiceRing)
                .accessibilityHidden(true)
        }
        .frame(minHeight: Layout.choiceHeight)
        .contentShape(Rectangle())
    }
}

/// The Text scene's opening as a scenario quote card: the bundled artwork under a dark scrim
/// (scenes have no photos), "Scenario · title", the character's opening line on a paper card
/// with "Try a reply", and the first suggested replies as chips. Text scenes are silent, so
/// there is no speaker.
private struct FeedTextSceneOpening: View {
    let scene: FeedScene
    let suggestions: [String]
    let canReply: Bool
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    let onTryReply: () -> Void
    let onSuggestion: (String) -> Void

    var body: some View {
        ZStack(alignment: .bottom) {
            artwork
            VStack(alignment: .leading, spacing: Space.md) {
                Spacer(minLength: 0)
                Text("Scenario · \(scene.title)")
                    .kitSans(12, weight: .semibold)
                    .foregroundStyle(Theme.kitPeach)
                    .lineLimit(2)
                    .accessibilityAddTraits(.isHeader)
                quoteCard
                chips
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
            .padding(.horizontal, Layout.pageMargin)
            .padding(.top, insets.top)
            .padding(.bottom, insets.bottom)
        }
    }

    private var artwork: some View {
        ZStack {
            Theme.kitPine
            EditorialCoverArt()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .clipped()
            VStack(spacing: 0) {
                LinearGradient(colors: [Layout.scrim.opacity(Layout.topScrimOpacity), .clear],
                               startPoint: .top, endPoint: .bottom)
                    .frame(height: Layout.topScrimHeight)
                Spacer(minLength: 0)
                LinearGradient(stops: [.init(color: Layout.scrim.opacity(Layout.bottomScrimOpacity), location: 0.12),
                                       .init(color: .clear, location: 1)],
                               startPoint: .bottom, endPoint: .top)
                    .frame(height: Layout.bottomScrimHeight)
            }
        }
        .modifier(FeedTapTargets(onDoubleTap: onDoubleTap))
        .accessibilityHidden(true)
    }

    private var quoteCard: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(scene.opening)
                .kitDisplay(Layout.quoteLineSize)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(4)
                .minimumScaleFactor(0.6)
            if !scene.openingEnglish.isEmpty {
                Text(scene.openingEnglish)
                    .kitSans(14)
                    .foregroundStyle(Theme.kitSoft)
                    .lineLimit(3)
            }
            tryReplyButton
                .padding(.top, Space.sm)
        }
        .padding(Layout.quoteCardPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.kitMenuPaper, in: quoteCardShape)
        .environment(\.colorScheme, .light)
    }

    private var quoteCardShape: UnevenRoundedRectangle {
        UnevenRoundedRectangle(topLeadingRadius: Layout.quoteCardNotch, bottomLeadingRadius: Layout.quoteCardRadius,
                               bottomTrailingRadius: Layout.quoteCardRadius, topTrailingRadius: Layout.quoteCardRadius,
                               style: .continuous)
    }

    private var tryReplyButton: some View {
        Button(action: onTryReply) {
            Label("Try a reply", systemImage: "keyboard")
                .kitSans(15, weight: .semibold)
                .foregroundStyle(Theme.kitMenuPaper)
                .frame(maxWidth: .infinity, minHeight: Layout.tryReplyHeight)
                .background(Theme.kitTeal, in: Capsule())
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .disabled(!canReply)
        .opacity(canReply ? 1 : 0.5)
        .accessibilityLabel("Try a reply")
        .accessibilityHint("Opens the conversation with suggested replies and a field to type in")
    }

    /// The first suggested replies; side by side when they fit, stacked when they do not.
    private var chips: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: Space.sm) { chipButtons }
            VStack(alignment: .leading, spacing: Space.sm) { chipButtons }
        }
    }

    private var chipButtons: some View {
        ForEach(Array(suggestions.enumerated()), id: \.offset) { _, suggestion in
            chip(suggestion)
        }
    }

    private func chip(_ suggestion: String) -> some View {
        Button {
            onSuggestion(suggestion)
        } label: {
            Text(suggestion)
                .kitSans(14)
                .foregroundStyle(.white)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .padding(.horizontal, 14)
                .frame(minHeight: Theme.minimumHitTarget)
                .background(Color.white.opacity(Layout.chipFillOpacity),
                            in: RoundedRectangle(cornerRadius: Layout.chipRadius, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: Layout.chipRadius, style: .continuous)
                    .strokeBorder(Color.white.opacity(Layout.chipStrokeOpacity), lineWidth: 1))
                .contentShape(RoundedRectangle(cornerRadius: Layout.chipRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(!canReply)
        .opacity(canReply ? 1 : 0.5)
        .accessibilityLabel(suggestion)
        .accessibilityHint("Sends this suggested reply")
    }
}

// MARK: - Shared pieces

/// "Scenario · title" with the reply count, the situation, what the scene gives a
/// chance to practise, and why it is in the feed.
private struct FeedSceneHeader: View {
    let scene: FeedScene
    let why: String?
    let learnerTurns: Int

    private var maxTurns: Int { max(1, Tuning.feedSceneMaxLearnerTurns) }
    private var shownTurns: Int { min(learnerTurns, maxTurns) }

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            headRow
            Text(scene.situation)
                .kitSans(15)
                .foregroundStyle(.white.opacity(0.9))
                .fixedSize(horizontal: false, vertical: true)
            Text(FeedSceneFlow.practiceLine(scene))
                .kitSans(13, weight: .semibold)
                .foregroundStyle(Theme.kitLime)
            if let why {
                Text(why)
                    .kitSans(13)
                    .foregroundStyle(.white.opacity(0.6))
            }
        }
    }

    private var headRow: some View {
        HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
            Text("Scenario  ·  \(scene.title)")
                .kitSans(12, weight: .semibold)
                .foregroundStyle(Theme.kitApricot)
                .lineLimit(2)
                .accessibilityAddTraits(.isHeader)
            Spacer(minLength: Space.sm)
            Text("\(shownTurns) / \(maxTurns)")
                .kitSans(11)
                .monospacedDigit()
                .foregroundStyle(.white.opacity(0.7))
                .accessibilityLabel("\(shownTurns) of \(maxTurns) replies")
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
        VStack(alignment: .leading, spacing: Space.xs) {
            Text(opening.title)
                .kitSans(11)
                .foregroundStyle(.white.opacity(0.75))
                .accessibilityHidden(true)
            HStack(alignment: .top, spacing: Space.sm) {
                tutorLine(turn)
                if speakable {
                    GlassCircleButton(systemImage: "speaker.wave.2.fill", accessibilityLabel: "Hear it again") {
                        NaturalVoice.shared.speak(turn.french, surface: .sceneLine)
                    }
                }
                Spacer(minLength: Layout.bubbleInset)
            }
        }
    }

    private func tutorLine(_ turn: ChatTurn) -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            Text(turn.french)
                .kitDisplay(Layout.partnerLineSize)
                .foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
            if !turn.english.isEmpty {
                Text(turn.english)
                    .kitSans(13)
                    .foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.vertical, Layout.bubbleVertical)
        .padding(.horizontal, Layout.bubbleHorizontal)
        .background(Theme.kitCream, in: RoundedRectangle(cornerRadius: Layout.bubbleRadius, style: .continuous))
        .accessibilityElement(children: .combine)
        .contextMenu { AIReportMenuItem { reportReply = turn } }   // AS-2: "Report this reply"
    }

    private func learnerBubble(_ turn: ChatTurn) -> some View {
        VStack(alignment: .trailing, spacing: Space.xs) {
            HStack {
                Spacer(minLength: Layout.bubbleInset)
                Text(turn.french)
                    .kitSans(16)
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.vertical, Layout.bubbleVertical)
                    .padding(.horizontal, Layout.bubbleHorizontal)
                    .background(Theme.kitMoss,
                                in: RoundedRectangle(cornerRadius: Layout.bubbleRadius, style: .continuous))
            }
            if let judgement = state?.judgements[turn.id],
               let line = FeedSceneFlow.judgementLine(judgement, conceptName: conceptName) {
                Text(line)
                    .kitSans(13, weight: .bold)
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
                    .kitSans(13, weight: .semibold)
                    .foregroundStyle(.white.opacity(0.75))
            }
        case .failed(let failure)?:
            VStack(alignment: .leading, spacing: Space.sm) {
                // A guest's reply was never sent (no session): say what signing in opens, not "not available".
                Text(failure == .noKey && store.guestAccess(on: .card).asksToSignIn
                     ? GuestAccessCopy.hint(.kiri) : failure.message)
                    .kitSans(13, weight: .semibold)
                    .foregroundStyle(Theme.warningText)
                    .fixedSize(horizontal: false, vertical: true)
                if failure.isRetryable {
                    Button(action: onRetry) {
                        Text("Try again")
                            .kitSans(13, weight: .semibold)
                            .foregroundStyle(.white)
                            .padding(.horizontal, Space.md)
                            .minimumHitTarget()
                            .overlay(Capsule().stroke(.white.opacity(0.6), lineWidth: 1))
                    }
                    .buttonStyle(.plain)
                }
            }
        case .finished?, .left?:
            Text(FeedSceneFlow.overLine)
                .kitSans(13, weight: .semibold)
                .foregroundStyle(.white.opacity(0.75))
        case .waiting?, nil:
            EmptyView()
        }
    }
}
