//
//  SwipeReviewView.swift
//  Okiri
//
//  Review as a card stack (redesign pass 2): one card at a time, French on the
//  front, the meaning and example on the back (tap to flip). Swipe right for
//  "knew it", left for "again" — or use the two buttons, which do the same and
//  are what VoiceOver and Switch Control reach. Story segments across the top
//  show how far through the stack the learner is.
//
//  The deck, the drag rule and the booking are view-free (`SwipeReviewDeck`,
//  `SwipeReviewRules`, `AppStore.recordSwipeReview` in Services/LibraryModel.swift):
//  every verdict goes through the existing review scheduling. At the end, the
//  cards swiped "again" can be practised in the existing scoped lesson.
//

import SwiftUI

private enum Layout {
    static let gutter: CGFloat = 20
    static let cardRadius: CGFloat = 30
    static let cardPadding: CGFloat = 24
    static let frenchSize: CGFloat = 34
    static let meaningSize: CGFloat = 22
    static let stackOffset: CGFloat = 14
    static let stackScale: CGFloat = 0.94
    /// Degrees of tilt per point of drag.
    static let tiltPerPoint: Double = 0.06
    /// Drag at which the "Knew it" / "Again" stamp is fully shown.
    static let stampFullAt: CGFloat = 120
    static let summaryRing: CGFloat = 132
}

struct SwipeReviewView: View {
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var deck: SwipeReviewDeck
    @State private var flipped = false
    @State private var drag: CGSize = .zero
    @State private var followUp: AssembledLesson? = nil
    @State private var emptyHeadline: String? = nil
    private let queue: SwipeReviewQueue
    private var isDue: Bool { queue.isDue }

    init(queue: SwipeReviewQueue) {
        _deck = State(initialValue: SwipeReviewDeck(gapIds: queue.gapIds))
        self.queue = queue
    }

    var body: some View {
        VStack(spacing: 0) {
            topBar
            if deck.isFinished {
                summary
            } else {
                stack
                verdictButtons
            }
        }
        .background(AuraBackground())
        .onChange(of: store.libraryReviewScope) { _, _ in dismiss() }
        .fullScreenCover(item: $followUp) { lesson in
            LessonView(gaps: lesson.gaps, assembled: lesson)
        }
        .alert("Nothing to practice", isPresented: Binding(
            get: { emptyHeadline != nil },
            set: { if !$0 { emptyHeadline = nil } }
        )) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(emptyHeadline ?? "")
        }
    }

    // MARK: Top bar

    private var topBar: some View {
        VStack(spacing: Space.md) {
            if deck.count > 0 {
                StorySegmentsBar(count: deck.count, current: deck.segmentCurrent, progress: deck.segmentFill)
                    .accessibilityLabel("Review progress")
                    .accessibilityValue("\(deck.position) of \(deck.count) done")
            }
            HStack(spacing: Space.sm) {
                GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close") {
                    Haptics.tap()
                    dismiss()
                }
                .accessibilityHint("Ends the review. Cards you already swiped are saved.")
                Spacer(minLength: Space.sm)
                GlassPill {
                    Image(systemName: isDue ? "clock.fill" : "forward.fill")
                        .accessibilityHidden(true)
                    Text(isDue ? "Due now" : "Review ahead")
                }
                .accessibilityElement(children: .combine)
            }
        }
        .padding(.horizontal, Layout.gutter)
        .padding(.top, Space.sm)
    }

    // MARK: Card stack

    private func gap(_ id: String?) -> GapItem? {
        guard let id else { return nil }
        return store.swipeReviewCard(id, in: queue)
    }

    private var stack: some View {
        ZStack {
            if let next = gap(deck.nextId) {
                SwipeCardFace(gap: next, flipped: false)
                    .scaleEffect(Layout.stackScale)
                    .offset(y: Layout.stackOffset)
                    .opacity(0.55)
                    .accessibilityHidden(true)
            }
            if let id = deck.currentId {
                topCard(id)
                    .id(id)
                    .transition(.opacity.combined(with: .scale(scale: 0.92)))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, Layout.gutter)
        .padding(.vertical, Space.lg)
    }

    @ViewBuilder
    private func topCard(_ id: String) -> some View {
        if let current = gap(id) {
            SwipeCardFace(gap: current, flipped: flipped)
                .overlay(alignment: .top) { stamp }
                .offset(x: drag.width, y: drag.height * 0.2)
                .rotationEffect(.degrees(reduceMotion ? 0 : Double(drag.width) * Layout.tiltPerPoint))
                .gesture(dragGesture)
                .onTapGesture { flip() }
                .accessibilityElement(children: .combine)
                .accessibilityAddTraits(.isButton)
                .accessibilityHint(flipped ? LibraryCopy.swipeHint : LibraryCopy.flipHint)
                .accessibilityAction(named: "Show the meaning") { flip() }
                .accessibilityAction(named: SwipeVerdict.knewIt.title) { commit(.knewIt) }
                .accessibilityAction(named: SwipeVerdict.again.title) { commit(.again) }
        } else {
            // The card left the store mid-review (a sign-out, a reset): nothing to
            // judge, so step past it without booking anything.
            Color.clear.onAppear { skipMissing() }
        }
    }

    /// "Knew it" or "Again" stamped on the card as it is dragged that way.
    @ViewBuilder
    private var stamp: some View {
        let reach = min(1, abs(drag.width) / Layout.stampFullAt)
        if reach > 0 {
            let verdict: SwipeVerdict = drag.width > 0 ? .knewIt : .again
            Text(verdict.title)
                .scaledFont(20, weight: .heavy)
                .foregroundStyle(.white)
                .padding(.horizontal, Space.lg)
                .padding(.vertical, Space.sm)
                .background(Capsule().fill(verdict == .knewIt ? Theme.success : Theme.error))
                .opacity(reach)
                .padding(.top, Space.xl)
                .accessibilityHidden(true)
        }
    }

    private var dragGesture: some Gesture {
        DragGesture()
            .onChanged { value in
                drag = value.translation
            }
            .onEnded { value in
                if let verdict = SwipeReviewRules.verdict(dragWidth: Double(value.translation.width),
                                                          predictedEndWidth: Double(value.predictedEndTranslation.width)) {
                    commit(verdict)
                } else {
                    withAnimation(Theme.motion(.spring(response: 0.35, dampingFraction: 0.75), reduceMotion: reduceMotion)) {
                        drag = .zero
                    }
                }
            }
    }

    // MARK: Buttons

    private var verdictButtons: some View {
        VStack(spacing: Space.sm) {
            Text(flipped ? LibraryCopy.swipeHint : LibraryCopy.flipHint)
                .scaledFont(13, weight: .medium)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .accessibilityHidden(true)
            HStack(spacing: Space.md) {
                Button {
                    commit(.again)
                } label: {
                    Label(SwipeVerdict.again.title, systemImage: "arrow.uturn.left")
                }
                .buttonStyle(GlassCapsuleButtonStyle(tint: Theme.error.opacity(0.5), fullWidth: true))
                .accessibilityHint("This card comes back sooner")
                Button {
                    commit(.knewIt)
                } label: {
                    Label(SwipeVerdict.knewIt.title, systemImage: "checkmark")
                }
                .buttonStyle(PrimaryCapsuleButtonStyle(fill: Theme.secondary))
                .accessibilityHint("This card comes back later")
            }
        }
        .padding(.horizontal, Layout.gutter)
        .padding(.bottom, Space.lg)
    }

    // MARK: Intents

    private func flip() {
        Haptics.tap()
        withAnimation(Theme.motion(.spring(response: 0.35, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
            flipped.toggle()
        }
    }

    /// Book the verdict through the existing schedule, then bring the next card up.
    private func commit(_ verdict: SwipeVerdict) {
        guard let id = deck.currentId else { return }
        guard store.recordSwipeReview(gapId: id, in: queue, verdict: verdict) else {
            skipMissing()
            return
        }
        if verdict == .knewIt { Haptics.success() } else { Haptics.select() }
        withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
            deck.record(verdict)
            drag = .zero
            flipped = false
        }
    }

    /// A card no longer in the store is stepped past without booking anything.
    private func skipMissing() {
        guard deck.currentId != nil else { return }
        deck.record(nil)
        flipped = false
        drag = .zero
    }

    private func practiceMisses() {
        let ids = deck.againIds.filter { gap($0) != nil }
        guard !ids.isEmpty else { return }
        Haptics.select()
        switch LessonPipeline(store: store).outcome(for: .gapIds(ids, name: "Missed items")) {
        case .lesson(let lesson): followUp = lesson
        case .empty(let headline): emptyHeadline = headline
        }
    }

    // MARK: Summary

    private var summary: some View {
        VStack(spacing: 0) {
            Spacer(minLength: Space.lg)
            summaryCard
                .padding(.horizontal, Layout.gutter)
            Spacer(minLength: Space.lg)
            VStack(spacing: Space.sm) {
                if deck.againIds.contains(where: { gap($0) != nil }) {
                    Button(action: practiceMisses) {
                        Label("Practice the misses", systemImage: "play.fill")
                    }
                    .buttonStyle(.okiriPrimary)
                    .accessibilityHint("Starts a short lesson on the cards you swiped again")
                    Button("Done") { dismiss() }
                        .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
                } else {
                    Button("Done") { dismiss() }
                        .buttonStyle(.okiriPrimary)
                }
            }
            .padding(.horizontal, Layout.gutter)
            .padding(.bottom, Space.lg)
        }
    }

    private var summaryCard: some View {
        let total = deck.knewCount + deck.againCount
        let knew = deck.knewCount
        return VStack(spacing: Space.lg) {
            ProgressRing(fraction: total > 0 ? Double(knew) / Double(total) : 0, lineWidth: 10,
                         color: Theme.secondary) {
                VStack(spacing: 0) {
                    Text("\(knew)")
                        .scaledFont(36, weight: .heavy)
                        .foregroundStyle(.white)
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)
                    Text("of \(total)")
                        .scaledFont(14, weight: .semibold)
                        .foregroundStyle(.white.opacity(0.8))
                }
            }
            .frame(width: Layout.summaryRing, height: Layout.summaryRing)
            .accessibilityHidden(true)
            Text(total > 0 ? "Review done" : LibraryCopy.reviewTitle(SwipeReviewQueue(gapIds: [], isDue: false)))
                .scaledFont(28, weight: .bold)
                .foregroundStyle(Theme.text)
                .accessibilityAddTraits(.isHeader)
            Text(LibraryCopy.reviewSummary(knew: knew, total: total))
                .scaledFont(16)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(Layout.cardPadding)
        .frame(maxWidth: .infinity)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Card face

/// One review card: the French large with its audio on the front; flipped, the
/// meaning and the example sentence with its translation.
private struct SwipeCardFace: View {
    let gap: GapItem
    let flipped: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            HStack {
                Pill(text: gap.category.label, color: .white.opacity(0.9))
                Spacer(minLength: 0)
                if gap.contextualSelection == nil {
                    SpeakButton(text: gap.frenchWord, size: 40)
                }
            }
            Spacer(minLength: Space.md)
            Text(gap.frenchWord)
                .tracking(-0.5)
                .scaledFont(Layout.frenchSize, weight: .bold)
                .foregroundStyle(.white)
                .fixedSize(horizontal: false, vertical: true)
                .minimumScaleFactor(0.6)
            if flipped {
                back
                    .transition(.opacity)
            } else {
                Text(LibraryCopy.flipHint)
                    .scaledFont(15, weight: .medium)
                    .foregroundStyle(.white.opacity(0.7))
                    .accessibilityHidden(true)
            }
            Spacer(minLength: Space.md)
            Label(HomeCopy.wordSource(gap.sourceType.label), systemImage: gap.sourceType.systemImage)
                .scaledFont(13, weight: .medium)
                .foregroundStyle(.white.opacity(0.75))
        }
        .padding(Layout.cardPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(cover)
        .clipShape(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous)
            .stroke(Color.white.opacity(0.14), lineWidth: 1))
    }

    private var back: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text(gap.englishTranslation)
                .scaledFont(Layout.meaningSize, weight: .semibold)
                .foregroundStyle(.white.opacity(0.92))
                .fixedSize(horizontal: false, vertical: true)
            if !gap.exampleSentence.isEmpty {
                VStack(alignment: .leading, spacing: Space.xs) {
                    Text(gap.exampleSentence)
                        .scaledFont(16).italic()
                        .foregroundStyle(.white)
                        .fixedSize(horizontal: false, vertical: true)
                    if !gap.exampleTranslation.isEmpty {
                        Text(gap.exampleTranslation)
                            .scaledFont(14)
                            .foregroundStyle(.white.opacity(0.75))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                .padding(Space.md)
                .frame(maxWidth: .infinity, alignment: .leading)
                .glassSurface(in: RoundedRectangle(cornerRadius: Radius.card, style: .continuous))
            }
        }
    }

    private var cover: some View {
        ZStack {
            LinearGradient(colors: [gap.category.color.opacity(0.95), gap.category.color.opacity(0.45), Theme.card],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            LinearGradient(colors: [.clear, .black.opacity(0.4)], startPoint: .center, endPoint: .bottom)
        }
    }
}
