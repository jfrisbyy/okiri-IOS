//
//  LessonQuestionViews.swift
//  Okiri
//
//  The answer areas per format: option rows (multiple choice / true-false /
//  probes), the typed field with keyboard focus and submit (C22), the
//  arrange-the-words bank, and the match round keyed by gap id (C4).
//
//  Redesign: every answer is glass — rounded glass rows for options and match
//  pairs, glass capsules for the arrange chips, a glass field for typing — and
//  each state reads at a glance: orange for picked, green for right, red for
//  wrong, teal for the answer a stepped-down retry shows first.
//

import Foundation
import SwiftUI
import UIKit

struct LessonQuestionBody: View {
    let model: LessonViewModel
    let question: LessonQuestion

    var body: some View {
        switch question.kind {
        case .multipleChoice:
            VStack(spacing: Space.md) {
                ForEach(Array(question.options.enumerated()), id: \.offset) { _, option in
                    LessonOptionRow(option: option, state: state(for: option), speaksFrench: question.isReversed) {
                        model.select(option)
                    }
                }
            }
        case .trueFalse:
            HStack(spacing: Space.md) {
                LessonOptionRow(option: "True", state: state(for: "True"), centered: true) { model.select("True") }
                LessonOptionRow(option: "False", state: state(for: "False"), centered: true) { model.select("False") }
            }
        case .fillBlank, .translation:
            LessonTypedAnswer(model: model, question: question)
        case .arrange:
            LessonArrangeArea(model: model, question: question)
        case .match:
            LessonMatchArea(model: model, question: question)
        }
    }

    private func state(for option: String) -> LessonOptionState {
        // The same tag-preserving comparison the session grades with, so exactly one
        // row is marked correct even when two options share a gloss ("the (…)").
        let isCorrect = AnswerGrader.optionMatches(option, question.correctAnswer)
        let isSelected = model.selectedOption == option
        if model.revealed {
            if isCorrect { return .correct }
            return isSelected ? .wrong : .idle
        }
        if isSelected { return .selected }
        // A stepped-down remedial shows the answer once before the pick (C6).
        return (question.showsAnswer && isCorrect) ? .hinted : .idle
    }
}

// MARK: - Answer states

enum LessonOptionState { case idle, selected, hinted, correct, wrong }

/// How an answer surface is drawn in each state: the glass tint and the edge.
enum LessonAnswerStyle {
    /// Glass tint per state; nil is plain glass.
    static func tint(_ state: LessonOptionState) -> Color? {
        switch state {
        case .idle: return nil
        case .selected: return Theme.primary.opacity(0.55)
        case .hinted: return Theme.secondary.opacity(0.55)
        case .correct: return Theme.success.opacity(0.55)
        case .wrong: return Theme.error.opacity(0.55)
        }
    }

    /// The edge per state, so the state never rests on the tint alone.
    static func stroke(_ state: LessonOptionState) -> Color {
        switch state {
        case .idle: return Color.clear
        case .selected: return Theme.primary
        case .hinted: return Theme.secondary
        case .correct: return Theme.success
        case .wrong: return Theme.error
        }
    }

    static var rowShape: RoundedRectangle {
        RoundedRectangle(cornerRadius: LessonLayout.rowRadius, style: .continuous)
    }
}

// MARK: - Option rows

struct LessonOptionRow: View {
    let option: String
    let state: LessonOptionState
    /// Reversed multiple choice: the options are French, so each row can be heard.
    var speaksFrench: Bool = false
    /// True / false sit side by side, their labels centred.
    var centered: Bool = false
    let action: () -> Void

    private enum Layout {
        static let minHeight: CGFloat = 60
    }

    var body: some View {
        HStack(spacing: Space.sm) {
            Button(action: action) {
                label
            }
            .buttonStyle(.plain)
            .disabled(state == .correct || state == .wrong)
            .accessibilityLabel(option)
            .accessibilityValue(accessibilityValue)
            .accessibilityAddTraits(state == .selected ? .isSelected : [])
            if speaksFrench {
                SpeakButton(text: option, size: 30)
            }
        }
    }

    private var label: some View {
        HStack(spacing: Space.sm) {
            Text(option)
                .scaledFont(18, weight: .semibold)
                .foregroundStyle(Theme.text)
                .multilineTextAlignment(centered ? .center : .leading)
                .frame(maxWidth: .infinity, alignment: centered ? .center : .leading)
            badge
        }
        .padding(.horizontal, Space.lg)
        .padding(.vertical, Space.md)
        .frame(maxWidth: .infinity, minHeight: Layout.minHeight)
        .glassSurface(in: LessonAnswerStyle.rowShape, tint: LessonAnswerStyle.tint(state), interactive: true)
        .overlay(LessonAnswerStyle.rowShape.strokeBorder(LessonAnswerStyle.stroke(state), lineWidth: 2))
        .contentShape(LessonAnswerStyle.rowShape)
    }

    @ViewBuilder
    private var badge: some View {
        switch state {
        case .correct:
            Image(systemName: "checkmark.circle.fill")
                .scaledFont(20, weight: .bold)
                .foregroundStyle(Theme.successText)
                .accessibilityHidden(true)
        case .wrong:
            Image(systemName: "xmark.circle.fill")
                .scaledFont(20, weight: .bold)
                .foregroundStyle(Theme.errorText)
                .accessibilityHidden(true)
        case .hinted:
            Text("This one")
                .scaledFont(13, weight: .bold)
                .foregroundStyle(.white)
        case .idle, .selected:
            EmptyView()
        }
    }

    private var accessibilityValue: String {
        switch state {
        case .idle: return ""
        case .selected: return "selected"
        case .hinted: return "shown as the answer"
        case .correct: return "correct answer"
        case .wrong: return "your answer, wrong"
        }
    }
}

// MARK: - Typed answers (C22)

struct LessonTypedAnswer: View {
    let model: LessonViewModel
    let question: LessonQuestion
    @Environment(AppStore.self) private var store
    @State private var typing = false

    private var target: TargetLanguageConfig { store.currentTargetLanguage }
    private var rules: GraderLanguageRules { .rules(for: target) }
    private var isActiveTarget: Bool { GraderLanguageRules.targetCode(forGap: question.gap) == target.code }

    /// The field's state: plain while typing, green or red once checked.
    private var fieldState: LessonOptionState {
        guard model.revealed else { return typing ? .selected : .idle }
        return (model.feedback?.isCorrect ?? false) ? .correct : .wrong
    }

    private var placeholder: String {
        question.kind == .fillBlank ? "The missing word" : "Type it in \(target.displayName)"
    }

    private var accessibilityLabel: String {
        question.kind == .fillBlank ? "Missing word" : "\(target.displayName) translation"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            field
            if !model.revealed && isActiveTarget {
                inputKeys
                if !model.hasMarkedAnswerText,
                   let native = GraderLanguageRules.transliteratedAnswer(model.textAnswer, for: question, target: target) {
                    Text(native)
                        .foregroundStyle(Theme.text)
                    if question.conceptId?.hasPrefix("script-") == true {
                        Text("Enter the answer in \(target.displayName) script to check spelling.")
                            .foregroundStyle(Theme.textSecondary)
                    }
                }
            }
            if let hint = question.hint, !hint.isEmpty, !model.revealed {
                LessonTipChip(text: hint)
            }
        }
    }

    private var field: some View {
        LessonIMEField(model: model, questionID: question.id, placeholder: placeholder,
                       label: accessibilityLabel, enabled: !model.revealed && isActiveTarget,
                       onFocus: { typing = $0 }, onSubmit: { model.check(store: store) })
            .padding(.horizontal, Space.lg)
            .padding(.vertical, Space.lg)
            .glassSurface(in: LessonAnswerStyle.rowShape,
                          tint: model.revealed ? LessonAnswerStyle.tint(fieldState) : nil)
            .overlay(LessonAnswerStyle.rowShape.strokeBorder(LessonAnswerStyle.stroke(fieldState), lineWidth: 2))
    }

    @ViewBuilder
    private var inputKeys: some View {
        switch GraderLanguageRules.scriptExercise(for: question, target: target)?.tiles {
        case .some(.letters(let letters)):
            keyRow(letters, label: "Letter tiles")
        case .some(.morphemes(let morphemes)):
            keyRow(morphemes, label: "Word part tiles")
        case nil:
            if rules.scriptComparison == .legacy && !rules.supplementalKeys.isEmpty {
                keyRow(rules.supplementalKeys, label: "Accented letters")
            } else if !rules.supplementalKeys.isEmpty {
                DisclosureGroup("\(target.displayName) letters") {
                    keyRow(rules.supplementalKeys, label: "Letters")
                }
            }
        }
    }

    private func keyRow(_ keys: [String], label: String) -> some View {
        FlowLayout(spacing: 6, lineSpacing: 6) {
            ForEach(Array(keys.enumerated()), id: \.offset) { _, key in
                Button {
                    model.insertAnswerText(key, for: question.id)
                } label: {
                    Text(key)
                        .scaledFont(20, weight: .medium)
                        .foregroundStyle(Theme.text)
                        .padding(.horizontal, Space.sm)
                        .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
                        .background(LessonLayout.panelFill, in: Capsule())
                        .overlay(Capsule().strokeBorder(Theme.border, lineWidth: 1))
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(key)
                .accessibilityHint("Inserts this at the cursor")
            }
        }
        .disabled(model.hasMarkedAnswerText)
        .accessibilityElement(children: .contain)
        .accessibilityLabel(label)
    }
}

/// Uses the system field's live marked-text range, which SwiftUI's text
/// binding does not expose. Only committed text is copied out to the lesson.
private struct LessonIMEField: UIViewRepresentable {
    let model: LessonViewModel
    let questionID: UUID
    let placeholder: String
    let label: String
    let enabled: Bool
    let onFocus: (Bool) -> Void
    let onSubmit: () -> Void

    func makeUIView(context: Context) -> AutoFocusField {
        let field = AutoFocusField()
        field.delegate = context.coordinator
        field.addTarget(context.coordinator, action: #selector(Coordinator.textChanged(_:)), for: .editingChanged)
        field.font = UIFontMetrics(forTextStyle: .body).scaledFont(for: .systemFont(ofSize: 20, weight: .semibold))
        field.adjustsFontForContentSizeCategory = true
        field.autocorrectionType = .no
        field.autocapitalizationType = .none
        field.returnKeyType = .done
        field.isEnabled = enabled
        if model.current?.id == questionID { model.answerTextField = field }
        return field
    }

    func updateUIView(_ field: AutoFocusField, context: Context) {
        context.coordinator.parent = self
        field.placeholder = placeholder
        field.accessibilityLabel = label
        field.textColor = UIColor(Theme.text)
        field.tintColor = UIColor(Theme.primary)
        field.isEnabled = enabled
        if !enabled && field.isFirstResponder {
            Task { @MainActor in
                if !field.isEnabled { field.resignFirstResponder() }
            }
        }
    }

    func sizeThatFits(_ proposal: ProposedViewSize, uiView: AutoFocusField, context: Context) -> CGSize? {
        guard let width = proposal.width else { return nil }
        return CGSize(width: width, height: max(24, uiView.intrinsicContentSize.height))
    }

    func makeCoordinator() -> Coordinator { Coordinator(parent: self) }

    final class AutoFocusField: UITextField {
        private var attemptedInitialFocus = false

        override func didMoveToWindow() {
            super.didMoveToWindow()
            guard window != nil, !attemptedInitialFocus else { return }
            attemptedInitialFocus = true
            Task { @MainActor in
                if self.window != nil && self.isEnabled { self.becomeFirstResponder() }
            }
        }
    }

    final class Coordinator: NSObject, UITextFieldDelegate {
        var parent: LessonIMEField

        init(parent: LessonIMEField) { self.parent = parent }

        @objc func textChanged(_ field: UITextField) {
            parent.model.readAnswerField(field, for: parent.questionID)
        }

        func textFieldDidChangeSelection(_ textField: UITextField) { textChanged(textField) }

        func textFieldDidBeginEditing(_ textField: UITextField) { parent.onFocus(true) }

        func textFieldDidEndEditing(_ textField: UITextField) {
            textChanged(textField)
            Task { @MainActor in
                if !textField.isFirstResponder { self.parent.onFocus(false) }
            }
        }

        func textFieldShouldReturn(_ textField: UITextField) -> Bool {
            guard parent.model.answerTextField === textField,
                  textField.markedTextRange == nil, parent.model.current?.id == parent.questionID else { return false }
            parent.onSubmit()
            return false
        }
    }
}

// MARK: - Arrange the words

struct LessonArrangeArea: View {
    let model: LessonViewModel
    let question: LessonQuestion

    private enum Layout {
        static let trayMinHeight: CGFloat = 72
    }

    /// The tray's state once checked.
    private var trayState: LessonOptionState {
        guard model.revealed else { return .idle }
        return (model.feedback?.isCorrect ?? false) ? .correct : .wrong
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            tray
            bank
            if let hint = question.hint, !hint.isEmpty, !model.revealed {
                LessonTipChip(text: hint)
            }
        }
    }

    private var tray: some View {
        FlowLayout(spacing: 8, lineSpacing: 8) {
            ForEach(Array(model.arranged.enumerated()), id: \.offset) { index, word in
                Button {
                    model.removeArranged(at: index)
                } label: {
                    LessonWordChip(word: word, filled: true)
                }
                .buttonStyle(.plain)
                .disabled(model.revealed)
                .accessibilityLabel(word)
                .accessibilityHint("Removes the word from your sentence")
            }
        }
        .frame(maxWidth: .infinity, minHeight: Layout.trayMinHeight, alignment: .topLeading)
        .padding(Space.md)
        .glassSurface(in: LessonAnswerStyle.rowShape, tint: LessonAnswerStyle.tint(trayState))
        .overlay(LessonAnswerStyle.rowShape.strokeBorder(LessonAnswerStyle.stroke(trayState), lineWidth: 2))
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Your sentence")
        .accessibilityValue(model.arranged.isEmpty ? "empty" : model.arranged.joined(separator: " "))
    }

    private var bank: some View {
        FlowLayout(spacing: 8, lineSpacing: 8) {
            ForEach(Array(question.tokens.enumerated()), id: \.offset) { _, word in
                let used = model.isTokenUsed(word)
                Button {
                    model.appendToken(word)
                } label: {
                    LessonWordChip(word: word, filled: false).opacity(used ? 0.3 : 1)
                }
                .buttonStyle(.plain)
                .disabled(used || model.revealed)
                .accessibilityLabel(word)
                .accessibilityHint("Adds the word to your sentence")
            }
        }
    }
}

/// A word in the arrange round: a glass capsule, orange-tinted once placed.
struct LessonWordChip: View {
    let word: String
    let filled: Bool

    var body: some View {
        Text(word)
            .scaledFont(18, weight: .semibold)
            .foregroundStyle(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .frame(minHeight: Theme.minimumHitTarget)
            .glassSurface(in: Capsule(), tint: filled ? Theme.primary.opacity(0.7) : nil, interactive: true)
            .contentShape(Capsule())
    }
}

// MARK: - Match the pairs (C4)

struct LessonMatchArea: View {
    let model: LessonViewModel
    let question: LessonQuestion
    @Environment(AppStore.self) private var store

    private enum Layout {
        static let rowMinHeight: CGFloat = 56
    }

    /// The left column comes first. Until a French word is picked the meanings are
    /// dimmed, and tapping one flashes the words rather than doing nothing at all.
    private var awaitsLeft: Bool { model.matchAwaitsLeft }

    var body: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            HStack(alignment: .top, spacing: Space.md) {
                leftColumn
                rightColumn
            }
            if model.matchNeedsLeft {
                Text("Pick a French word on the left first.")
                    .scaledFont(14, weight: .semibold)
                    .foregroundStyle(Theme.primaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private var leftColumn: some View {
        VStack(spacing: Space.md) {
            ForEach(question.matchGaps) { gap in
                leftButton(gap)
            }
        }
    }

    private func leftButton(_ gap: GapItem) -> some View {
        let done = model.isMatched(gap.id)
        let selected = model.matchSelectedLeft == gap.id
        // The whole column asks for a pick when a meaning was tapped too early.
        let asking = model.matchNeedsLeft && !done
        let state: LessonOptionState = done ? .correct : (selected || asking ? .selected : .idle)
        return Button {
            model.selectMatchLeft(gap.id)
        } label: {
            matchLabel(gap.frenchWord, weight: .bold, state: state)
        }
        .buttonStyle(.plain)
        .disabled(done || model.revealed)
        .accessibilityLabel(gap.frenchWord)
        .accessibilityValue(done ? "matched" : (selected ? "selected" : ""))
        .accessibilityAddTraits(selected ? .isSelected : [])
        .accessibilityHint("Pick a French word, then its meaning on the right")
    }

    private var rightColumn: some View {
        VStack(spacing: Space.md) {
            ForEach(model.matchRights) { gap in
                rightButton(gap)
            }
        }
    }

    private func rightButton(_ gap: GapItem) -> some View {
        let done = model.isMatched(gap.id)
        let wrong = model.matchWrongRight == gap.id
        let state: LessonOptionState = done ? .correct : (wrong ? .wrong : .idle)
        return Button {
            model.selectMatchRight(gap.id, store: store)
        } label: {
            matchLabel(gap.englishTranslation, weight: .medium, state: state)
        }
        .buttonStyle(.plain)
        // Dimmed, not disabled: the tap still needs to say why nothing happened.
        .opacity(done || !awaitsLeft ? 1 : 0.45)
        .disabled(done || model.revealed)
        .accessibilityLabel(gap.englishTranslation)
        .accessibilityValue(done ? "matched" : (wrong ? "wrong pair" : (awaitsLeft ? "pick a French word first" : "")))
        .accessibilityHint("Pairs this meaning with the French word you picked")
    }

    private func matchLabel(_ text: String, weight: Font.Weight, state: LessonOptionState) -> some View {
        Text(text)
            .scaledFont(16, weight: weight)
            .foregroundStyle(Theme.text)
            .multilineTextAlignment(.center)
            .padding(.horizontal, Space.sm)
            .padding(.vertical, Space.sm)
            .frame(maxWidth: .infinity, minHeight: Layout.rowMinHeight)
            .glassSurface(in: LessonAnswerStyle.rowShape, tint: LessonAnswerStyle.tint(state), interactive: true)
            .overlay(LessonAnswerStyle.rowShape.strokeBorder(LessonAnswerStyle.stroke(state), lineWidth: 2))
            .contentShape(LessonAnswerStyle.rowShape)
    }
}
