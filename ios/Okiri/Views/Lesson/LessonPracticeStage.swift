//
//  LessonPracticeStage.swift
//  Okiri
//
//  One question at a time: the practice bar (story segments, run, XP),
//  the question card with its speak button (C20), the answer area, the
//  per-format feedback (C10), the B11 release note, and Check / Show me /
//  Continue.
//
//  Redesign (docs/redesign-spec.md, "Lessons"): the prompt is anchored high in a
//  big glass card that takes the middle of the screen, the answers sit under it
//  near the thumb, and the action stays at the bottom. The card fills its space
//  with what the lesson already holds — the skill's one-line rule while the
//  question is open, the word in context once it is answered (`LessonCopy.
//  cardFooter`) — so no question floats in an empty screen. The verdict is a
//  glass sheet at the bottom, tinted green or red, with "Continue".
//

import SwiftUI

struct LessonPracticeStage: View {
    let model: LessonViewModel
    let onClose: () -> Void
    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// VoiceOver focus moves to the verdict the moment an answer is checked —
    /// the explanation is the point of the loop.
    @AccessibilityFocusState private var feedbackFocused: Bool

    private enum Layout {
        /// The verdict's text scrolls past this height (large text, long notes),
        /// so "Continue" always stays on screen.
        static let verdictTextMaxHeight: CGFloat = 280
        static let verdictRadius: CGFloat = 30
    }

    var body: some View {
        VStack(spacing: 0) {
            LessonPracticeBar(model: model, onClose: onClose)
            if let question = model.current {
                questionArea(question)
                if model.revealed {
                    verdictSheet
                        .reducedMotionTransition(.move(edge: .bottom).combined(with: .opacity))
                } else {
                    answerBar
                }
            } else {
                Spacer()
                ProgressView().tint(Theme.primary)
                Spacer()
            }
        }
        .onChange(of: model.revealed) { _, isRevealed in
            guard isRevealed else { return }
            feedbackFocused = true
        }
    }

    // MARK: Question

    /// The card takes whatever height the answers leave, so the prompt sits high,
    /// the card holds the middle and the answers land just above the action.
    private func questionArea(_ question: LessonQuestion) -> some View {
        GeometryReader { geo in
            ScrollView {
                LessonFillColumn(minHeight: max(geo.size.height - 2 * Space.lg, 0), spacing: Space.lg) {
                    LessonQuestionCard(model: model, question: question)
                    LessonQuestionBody(model: model, question: question)
                    if !model.revealed, let note = model.releaseNote {
                        LessonReleaseNote(text: note)
                    }
                }
                .padding(.horizontal, LessonLayout.gutter)
                .padding(.vertical, Space.lg)
                .id(question.id) // slide each question in fresh
                .transition(questionTransition)
            }
            .scrollIndicators(.hidden)
            .scrollDismissesKeyboard(.interactively)
        }
    }

    /// Reduce Motion drops the full-width horizontal slide between questions;
    /// the cross-fade stays so the change is still visible.
    private var questionTransition: AnyTransition {
        if reduceMotion { return .opacity }
        return .asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity),
                           removal: .move(edge: .leading).combined(with: .opacity))
    }

    // MARK: Bottom

    /// Before the answer: "Check" (or the match round's note) and "Show me".
    private var answerBar: some View {
        VStack(spacing: Space.xs) {
            LessonPrimaryButton(title: model.primaryButtonTitle, enabled: model.canSubmit) {
                model.check(store: store)
            }
            if model.reviewedAnswerUnavailable {
                Text("This source is currently unavailable for grading.")
                    .scaledFont(15, weight: .regular)
                    .foregroundStyle(Theme.textSecondary)
            }
            if model.canReveal {
                Button {
                    Haptics.select()
                    model.reveal(store: store)
                } label: {
                    Text("Show me · \(model.revealsLeft) left")
                        .scaledFont(15, weight: .semibold)
                        .foregroundStyle(Theme.textSecondary)
                        .frame(maxWidth: .infinity)
                        .frame(minHeight: Theme.minimumHitTarget)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Show me the answer, \(model.revealsLeft) left")
                .accessibilityHint("Counts as a miss")
            }
        }
        .padding(.horizontal, LessonLayout.gutter)
        .padding(.top, Space.sm)
        .padding(.bottom, Space.lg)
    }

    /// After the answer: the verdict as a tinted glass sheet with "Continue".
    private var verdictSheet: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            ViewThatFits(in: .vertical) {
                verdictText
                ScrollView { verdictText }
                    .scrollIndicators(.visible)
            }
            .frame(maxHeight: Layout.verdictTextMaxHeight)
            .accessibilityFocused($feedbackFocused)
            LessonPrimaryButton(title: model.primaryButtonTitle) {
                model.advance(store: store)
            }
        }
        .padding(Space.xl)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.verdictRadius, style: .continuous),
                      tint: LessonVerdictStyle.tint(model.feedback?.tone))
        .padding(.horizontal, Space.md)
        .padding(.bottom, Space.sm)
    }

    private var verdictText: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            if let feedback = model.feedback {
                LessonFeedbackBox(feedback: feedback)
            }
            if let note = model.releaseNote {
                LessonReleaseNote(text: note)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

// MARK: - Fill column

/// Stacks its subviews top to bottom and hands any height left over (up to
/// `minHeight`) to the FIRST one: the question card grows into the middle of the
/// screen instead of leaving it empty, and scrolls with the rest when the
/// content is taller than the screen.
struct LessonFillColumn: Layout {
    var minHeight: CGFloat
    var spacing: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let heights = naturalHeights(width: proposal.width, subviews: subviews)
        let width = proposal.width ?? subviews.map { $0.sizeThatFits(.unspecified).width }.max() ?? 0
        return CGSize(width: width, height: max(total(heights), minHeight))
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var heights = naturalHeights(width: bounds.width, subviews: subviews)
        let used = total(heights)
        if !heights.isEmpty, bounds.height > used {
            heights[0] += bounds.height - used
        }
        var y = bounds.minY
        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.minX, y: y), anchor: .topLeading,
                          proposal: ProposedViewSize(width: bounds.width, height: heights[index]))
            y += heights[index] + spacing
        }
    }

    private func naturalHeights(width: CGFloat?, subviews: Subviews) -> [CGFloat] {
        subviews.map { $0.sizeThatFits(ProposedViewSize(width: width, height: nil)).height }
    }

    private func total(_ heights: [CGFloat]) -> CGFloat {
        heights.reduce(0, +) + spacing * CGFloat(max(heights.count - 1, 0))
    }
}

// MARK: - Question card

/// The prompt, anchored high in a big glass card that takes the middle of the
/// screen: the pills, the prompt with its speak button, the reason, the
/// statement, and — at the foot of the card — the rule or the word in context.
struct LessonQuestionCard: View {
    let model: LessonViewModel
    let question: LessonQuestion
    @Environment(AppStore.self) private var store

    var body: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            pills
            prompt
            // Not when the status pill already says it (UX re-review 3).
            if let reason = LessonCopy.questionReasonLine(model.reasons[question.gap.id],
                                                          pill: LessonCopy.statusPill(for: question)) {
                LessonReasonLine(text: reason)
            }
            if question.kind == .trueFalse || question.kind == .translation {
                statement
            }
            Spacer(minLength: 0)
            if let footer = LessonCopy.cardFooter(for: question, revealed: model.revealed,
                                                  blocks: model.conceptBlocks,
                                                  explanations: model.conceptExplanations) {
                LessonCardFooterView(footer: footer, gap: question.gap)
            }
        }
        .padding(Space.xl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .glassSurface(in: RoundedRectangle(cornerRadius: LessonLayout.cardRadius, style: .continuous))
    }

    private var pills: some View {
        HStack(spacing: 8) {
            Pill(text: question.gap.category.label, color: question.gap.category.color)
            // At most one status pill, worded for the learner (UX-13).
            if let pill = LessonCopy.statusPill(for: question) {
                Pill(text: pill.text, color: pillColor(pill), filled: pill == .capstone)
            }
            Spacer(minLength: 0)
        }
    }

    private var prompt: some View {
        HStack(alignment: .top, spacing: Space.md) {
            Text(question.prompt(for: store.currentTargetLanguage))
                .scaledFont(LessonLayout.prompt, weight: .bold)
                .tracking(-0.3)
                .foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            Spacer(minLength: 0)
            if let spoken = LessonSpeech.spokenPrompt(for: question) {
                SpeakButton(text: spoken, size: 36)
            }
        }
    }

    /// The statement: French inside a true/false claim (speakable above), or the
    /// English to translate — never read in a French voice (C20).
    private var statement: some View {
        Text(question.statement)
            .scaledFont(22, weight: .semibold)
            .foregroundStyle(Theme.text)
            .fixedSize(horizontal: false, vertical: true)
            .lessonPanel()
    }

    private func pillColor(_ pill: LessonPill) -> Color {
        switch pill {
        case .tryAgain: return Theme.warning
        case .quickCheck, .capstone: return Theme.secondary
        }
    }
}

/// The foot of the question card: the skill's rule, or the item in context.
struct LessonCardFooterView: View {
    let footer: LessonCardFooter
    let gap: GapItem

    var body: some View {
        switch footer {
        case .rule(let skill, let rule):
            VStack(alignment: .leading, spacing: 4) {
                LessonSectionLabel(text: "\(LessonCopy.ruleFooterLabel) · \(skill)", color: Theme.primaryText)
                Text(rule)
                    .scaledFont(16)
                    .foregroundStyle(Theme.text.opacity(0.88))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .lessonPanel()
            .accessibilityElement(children: .combine)
        case .context(let sentence, let translation):
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: Space.sm) {
                    LessonSectionLabel(text: LessonCopy.contextFooterLabel, color: Theme.secondary)
                    Spacer(minLength: 0)
                    SpeakButton(text: sentence, size: 30)
                }
                LessonHighlightedText(sentence: sentence, gap: gap, size: 19)
                if !translation.isEmpty {
                    Text(translation)
                        .scaledFont(15)
                        .foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .lessonPanel(fill: Theme.secondary.opacity(0.16))
            .transition(.opacity)
        }
    }
}

// MARK: - Practice bar

struct LessonPracticeBar: View {
    let model: LessonViewModel
    let onClose: () -> Void

    var body: some View {
        VStack(spacing: Space.md) {
            LessonTopBar(steps: steps,
                         stepsAccessibilityLabel: "Lesson progress",
                         stepsAccessibilityValue: "\(Int((min(1, max(0, model.session.progress)) * 100).rounded())) percent",
                         onClose: onClose) {
                EmptyView()
            }
            HStack(spacing: Space.sm) {
                LessonStatChip(icon: LessonCopy.runSymbol, color: Theme.primaryText, value: "\(model.session.combo)",
                               label: LessonCopy.runChipLabel, pop: model.comboPop)
                LessonStatChip(icon: "star.fill", color: Theme.warningText, value: "\(model.session.xp)", label: "XP")
                Spacer(minLength: 0)
                Text(trailingLabel)
                    .scaledFont(13, weight: .semibold)
                    .foregroundStyle(Theme.textSecondary)
                    .accessibilityLabel(trailingAccessibilityLabel)
            }
            .padding(.horizontal, LessonLayout.gutter)
        }
    }

    /// One segment per scheduled question; the current one fills once answered.
    private var steps: LessonSteps {
        let session = model.session
        let count = session.schedule.count
        return LessonSteps(count: count, current: min(session.position, max(count - 1, 0)),
                           fill: session.currentAnswered ? 1 : 0)
    }

    /// The denominator is what the live schedule can still deliver (check-ins and
    /// released concepts are asked once, so they were never masterable) — never
    /// the lesson's whole item list, which a flawless lesson could not reach.
    private var masterable: Int { model.session.masterableCount }

    private var trailingLabel: String {
        let total = model.session.schedule.count
        if model.isCapstone {
            return "\(min(total, model.session.position + 1)) of \(total)"
        }
        return LessonCopy.solidProgress(solid: model.session.masteredGapIds.count, of: masterable)
    }

    /// "3/8 solid" would be read out as "three slash eight"; spell it out.
    private var trailingAccessibilityLabel: String {
        let total = model.session.schedule.count
        if model.isCapstone {
            return "Question \(min(total, model.session.position + 1)) of \(total)"
        }
        return LessonCopy.solidProgressSpoken(solid: model.session.masteredGapIds.count, of: masterable)
    }
}

// MARK: - Feedback (C10)

/// The verdict sheet's tint per feedback tone.
enum LessonVerdictStyle {
    static func tint(_ tone: LessonFeedbackTone?) -> Color? {
        switch tone {
        case .correct?: return Theme.success.opacity(0.6)
        case .close?: return Theme.warning.opacity(0.6)
        case .incorrect?, .revealed?: return Theme.error.opacity(0.6)
        case nil: return nil
        }
    }
}

struct LessonFeedbackBox: View {
    let feedback: LessonFeedback

    private var color: Color {
        switch feedback.tone {
        case .correct: return Theme.success
        case .close: return Theme.warning
        case .incorrect, .revealed: return Theme.error
        }
    }

    private var icon: String {
        switch feedback.tone {
        case .correct: return "checkmark"
        case .close: return "exclamationmark"
        case .incorrect: return "xmark"
        case .revealed: return "eye.fill"
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            HStack(alignment: .center, spacing: Space.md) {
                Image(systemName: icon)
                    .scaledFont(16, weight: .heavy)
                    .foregroundStyle(.white)
                    .frame(minWidth: 18, minHeight: 18)
                    .padding(8)
                    .background(color, in: Circle())
                    .accessibilityHidden(true)
                // White on the tinted glass: the sheet's tint already says which
                // way it went, and white keeps the title readable on any tint.
                Text(feedback.title)
                    .scaledFont(20, weight: .bold)
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
                if let speech = feedback.speech {
                    SpeakButton(text: speech, size: 32)
                }
            }
            if let detail = feedback.detail, !detail.isEmpty {
                Text(detail)
                    .scaledFont(16)
                    .italic()
                    .foregroundStyle(.white.opacity(0.88))
                    .fixedSize(horizontal: false, vertical: true)
            }
            if !feedback.alternatives.isEmpty {
                Text("Also accepted: \(feedback.alternatives.joined(separator: ", "))")
                    .scaledFont(13)
                    .foregroundStyle(.white.opacity(0.8))
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

/// B11: "Nice — you've got <concept>, moving on."
struct LessonReleaseNote: View {
    let text: String

    var body: some View {
        HStack(spacing: Space.sm) {
            Image(systemName: "arrow.right.circle.fill")
                .scaledFont(17)
                .foregroundStyle(Theme.secondary)
                .accessibilityHidden(true)
            Text(text)
                .scaledFont(15, weight: .semibold)
                .foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .lessonPanel(fill: Theme.secondary.opacity(0.18), padding: Space.md)
        .reducedMotionTransition(.move(edge: .bottom).combined(with: .opacity))
    }
}
