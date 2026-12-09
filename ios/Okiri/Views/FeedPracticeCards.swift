//
//  FeedPracticeCards.swift
//  Okiri
//
//  The pass-2 learning cards of For you (docs/redesign-pass2-spec.md):
//   • the micro lesson: one concept's one-line rule and worked example, then
//     its 3–4 authored items one at a time, with glass options and an inline
//     verdict, ending on a warm sign-off (no score);
//   • the progress card: a concept mastered, the week's words, a level-up —
//     celebratory but calm;
//   • the proving cards (D6): a typed recall item inside a micro lesson and a
//     typed recall check; and the Say-it practice card (a concept line said
//     from the English, unscored). They draw `FeedTypedPrompt` / `FeedSayIt`
//     and report the text typed or the tap; `FeedModel` grades and records.
//
//  Cards only draw and report. Which item shows and what a verdict says come
//  from `FeedMicroLessonFlow` (`FeedCardFlows.swift`); answers are recorded by
//  `FeedModel.answerMicroLesson` (through the feed screen), which also counts
//  the day toward the streak. Every French string is the concept's own content.
//

import Foundation
import SwiftUI

private enum Layout {
    /// Trailing room text keeps clear of the action rail.
    static let railClearance: CGFloat = 76
    static let cardRadius: CGFloat = 24
    static let optionRadius: CGFloat = 22
    static let optionHeight: CGFloat = 52
    static let titleSize: CGFloat = 28
    static let titleTracking: CGFloat = -0.6
    static let ruleSize: CGFloat = 17
    static let exampleSize: CGFloat = 20
    static let statementSize: CGFloat = 24
    static let iconSize: CGFloat = 96
    static let iconGlyph: CGFloat = 40
    static let ringLine: CGFloat = 8
    static let featureSize: CGFloat = 34
    static let appearScale: CGFloat = 0.85
}

// MARK: - Micro lesson

/// A one-minute lesson in the feed: rule, example, then the items one by one.
struct FeedMicroLessonCard: View {
    let item: FeedItem
    let model: FeedModel
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    /// (item index, option index)
    let onAnswer: (Int, Int) -> Void
    /// (item index, typed text) for a typed recall item.
    var onAnswerTyped: (Int, String) -> Void = { _, _ in }
    var canProgress = false
    var advanceFeed: () -> Void = {}

    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.accessibilityVoiceOverEnabled) private var voiceOver
    @AppStorage("okiri.feed.microAutoAdvance") private var savedPreferences = Data()
    @State private var progression = FeedMicroProgression()
    @State private var revealedReading: FeedReadingReveal?

    private var preferenceOwner: String {
        store.lastSignedInUserId.map { "account:\($0)" } ?? "guest:\(store.guestRecordId)"
    }

    private var autoAdvance: Binding<Bool> {
        Binding {
            preferences[preferenceOwner] ?? true
        } set: { enabled in
            var updated = preferences
            updated[preferenceOwner] = enabled
            savedPreferences = (try? JSONEncoder().encode(updated)) ?? Data()
        }
    }

    private var preferences: [String: Bool] {
        (try? JSONDecoder().decode([String: Bool].self, from: savedPreferences)) ?? [:]
    }

    private var canAutoAdvance: Bool { canProgress && autoAdvance.wrappedValue && !reduceMotion && !voiceOver }

    private var lesson: FeedMicroLesson? { (model.item(id: item.id) ?? item).microLesson }

    var body: some View {
        ZStack(alignment: .top) {
            backdrop
            if let lesson {
                ViewThatFits(in: .vertical) {
                    padded(lesson)
                        .frame(maxHeight: .infinity, alignment: .top)
                    ScrollView(.vertical) { padded(lesson) }
                        .scrollIndicators(.hidden)
                }
            }
        }
        .onChange(of: lesson?.exampleReadingAid) { _, _ in revealedReading = nil }
        .onChange(of: canAutoAdvance) { _, allowed in
            if !allowed { progression.hold() }
        }
        .onChange(of: preferenceOwner) { _, _ in
            progression = FeedMicroProgression()
        }
        .task(id: progression.ticket) {
            guard let ticket = progression.ticket, let lesson, canAutoAdvance else { return }
            do {
                try await Task.sleep(for: .milliseconds(1800))
            } catch {
                return
            }
            guard !Task.isCancelled else { return }
            finishAnswer(ticket.index, lesson: lesson, automatic: ticket)
        }
    }

    private var backdrop: some View {
        // Wave 5: the family's ground (mini lesson, word pack or review each have their own).
        FeedCardGround(family: FeedCardFamily.of(item), variant: FeedCardCover.variant(for: item.id))
            .contentShape(Rectangle())
            .onTapGesture(count: 2, perform: onDoubleTap)
            .accessibilityHidden(true)
    }

    private func padded(_ lesson: FeedMicroLesson) -> some View {
        content(lesson)
            .padding(.leading, Space.lg)
            .padding(.trailing, Layout.railClearance)
            .padding(.top, insets.top)
            .padding(.bottom, insets.bottom)
    }

    private func content(_ lesson: FeedMicroLesson) -> some View {
        let phase = currentPhase(lesson)
        return VStack(alignment: .leading, spacing: Space.lg) {
            header(lesson)
            FeedMicroRuleCard(lesson: lesson, revealedReading: $revealedReading)
            if lesson.items.count > 1 {
                StorySegmentsBar(count: lesson.items.count, current: phase.itemIndex ?? lesson.items.count,
                                 progress: phaseIsAnswered(phase) ? 1 : 0.35)
            }
            Spacer(minLength: 0)
            stage(phase, lesson: lesson)
            if !voiceOver && !reduceMotion {
                Toggle("Auto-advance", isOn: autoAdvance)
                    .font(.footnote)
                    .foregroundStyle(.white)
                    .tint(Theme.feedForest)
                    .accessibilityHint("Continue after showing each answer")
            }
        }
        .disabled(!canProgress)
    }

    private func header(_ lesson: FeedMicroLesson) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            FeedKickerChip(item: item, trailing: item.level?.rawValue)
            Text(lesson.conceptName)
                .scaledFont(Layout.titleSize, weight: .heavy)
                .tracking(Layout.titleTracking)
                .foregroundStyle(.white)
                .lineLimit(2)
                .minimumScaleFactor(0.75)
                .accessibilityAddTraits(.isHeader)
        }
    }

    @ViewBuilder
    private func stage(_ phase: FeedMicroLessonPhase, lesson: FeedMicroLesson) -> some View {
        switch phase {
        case .asking(let index):
            if lesson.items.indices.contains(index) {
                if let prompt = lesson.items[index].typed {
                    FeedTypedRecallView(prompt: prompt, answer: nil,
                                        onSubmit: { text in
                                            commitAnswer(index) { onAnswerTyped(index, text) }
                                        })
                } else {
                    FeedMicroQuestionView(question: lesson.items[index], chosen: nil,
                                          onAnswer: { option in
                                              commitAnswer(index) { onAnswer(index, option) }
                                          })
                }
            }
        case .answered(let index):
            if lesson.items.indices.contains(index) {
                answered(index, lesson: lesson)
            }
        case .finished:
            FeedMicroSummaryView(summary: FeedMicroLessonFlow.summary(model.microLessonScore(for: item),
                                                                      conceptName: lesson.conceptName))
            Button("Continue", action: advanceFeed)
                .buttonStyle(PrimaryCapsuleButtonStyle(fullWidth: false))
        }
    }

    private func answered(_ index: Int, lesson: FeedMicroLesson) -> some View {
        let question = lesson.items[index]
        let chosen = model.microLessonChoice(for: item, itemIndex: index)
        return VStack(alignment: .leading, spacing: Space.md) {
            if let prompt = question.typed {
                FeedTypedRecallView(prompt: prompt, answer: model.microLessonTypedAnswer(for: item, itemIndex: index),
                                    onSubmit: { _ in })
            } else {
                FeedMicroQuestionView(question: question, chosen: chosen, onAnswer: { _ in })
                if let chosen {
                    FeedMicroVerdictView(verdict: FeedMicroLessonFlow.verdict(for: question, chosen: chosen))
                }
            }
            HStack {
                Spacer(minLength: 0)
                Button(FeedMicroLessonFlow.continueLabel(after: index, itemCount: lesson.items.count)) {
                    finishAnswer(index, lesson: lesson)
                }
                .buttonStyle(PrimaryCapsuleButtonStyle(fullWidth: false))
            }
        }
    }

    private func commitAnswer(_ index: Int, record: () -> Void) {
        guard canProgress, let lesson, currentPhase(lesson) == .asking(index) else { return }
        record()
        if canAutoAdvance {
            progression.schedule(index: index, phase: currentPhase(lesson))
        }
    }

    private func finishAnswer(_ index: Int, lesson: FeedMicroLesson, automatic: FeedMicroProgression.Ticket? = nil) {
        guard canProgress, automatic == nil || canAutoAdvance else { return }
        let phase = currentPhase(lesson)
        guard progression.continueAnswer(index: index, phase: phase, automatic: automatic) else { return }
        if automatic == nil { Haptics.tap() }
        if automatic != nil && currentPhase(lesson) == .finished {
            advanceFeed()
        }
    }

    // MARK: Phase

    private func currentPhase(_ lesson: FeedMicroLesson) -> FeedMicroLessonPhase {
        let answered = Set(lesson.items.indices.filter { model.isMicroLessonItemAnswered(item, itemIndex: $0) })
        return FeedMicroLessonFlow.phase(itemCount: lesson.items.count, answered: answered, advanced: progression.advanced)
    }

    private func phaseIsAnswered(_ phase: FeedMicroLessonPhase) -> Bool {
        if case .answered = phase { return true }
        return false
    }
}

private struct FeedReadingReveal: Equatable {
    let aid: ScriptReadingAid
    let accountID: String?
    let guestID: String?
    let activation: LearnerActivation
    let targetLanguage: String
}

/// The concept's rule and its one worked example, in a glass card.
private struct FeedMicroRuleCard: View {
    let lesson: FeedMicroLesson
    @Binding var revealedReading: FeedReadingReveal?
    @Environment(AppStore.self) private var store

    private var currentReveal: FeedReadingReveal? {
        guard let aid = lesson.exampleReadingAid else { return nil }
        let accountID = store.lastSignedInUserId
        return FeedReadingReveal(aid: aid, accountID: accountID, guestID: accountID == nil ? store.guestRecordId : nil,
                                 activation: store.learnerActivation,
                                 targetLanguage: store.activeLanguageCode)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Label {
                Text(lesson.rule)
                    .scaledFont(Layout.ruleSize, weight: .semibold)
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: false, vertical: true)
            } icon: {
                Image(systemName: "lightbulb.fill")
                    .foregroundStyle(Theme.warningText)
            }
            if let source = lesson.exampleFrench, !source.isEmpty {
                let presentation = lesson.readingPresentation(in: store)
                VStack(alignment: .leading, spacing: Space.xs) {
                    Text(source)
                        .scaledSerifDisplay(Layout.exampleSize, weight: .semibold)
                        .foregroundStyle(Theme.primaryText)
                        .fixedSize(horizontal: false, vertical: true)
                    if presentation != .unavailable, let reveal = currentReveal {
                        let isRevealed = revealedReading == reveal
                        FeedExampleReadingAid(presentation: presentation, revealed: isRevealed) {
                            revealedReading = isRevealed ? nil : reveal
                        }
                    }
                    if let english = lesson.exampleEnglish, !english.isEmpty {
                        Text(english)
                            .scaledFont(14)
                            .foregroundStyle(.white.opacity(0.7))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                .accessibilityElement(children: presentation == .unavailable ? .combine : .contain)
                .onChange(of: presentation) { _, _ in revealedReading = nil }
            }
        }
        .padding(Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        .onChange(of: currentReveal) { _, _ in revealedReading = nil }
    }
}

/// The reveal belongs to this cue's view. Mastery changes only through graded answers.
private struct FeedExampleReadingAid: View {
    let presentation: ScriptReadingAidPresentation
    let revealed: Bool
    let onToggle: () -> Void

    var body: some View {
        if let reading = presentation.visibleReading(revealed: revealed) {
            Text(reading)
                .scaledFont(14)
                .foregroundStyle(.white.opacity(0.8))
                .fixedSize(horizontal: false, vertical: true)
        }
        if case .faded = presentation {
            Button(revealed ? "Hide reading" : "Show reading", action: onToggle)
                .buttonStyle(.plain)
                .scaledFont(14, weight: .semibold)
                .foregroundStyle(Theme.primaryText)
        }
    }
}

/// One item: the question line, the true/false statement, and the options.
private struct FeedMicroQuestionView: View {
    let question: FeedMicroItem
    /// The learner's pick, nil while unanswered.
    let chosen: Int?
    let onAnswer: (Int) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text(question.prompt)
                .scaledFont(16, weight: .semibold)
                .foregroundStyle(.white.opacity(0.8))
                .fixedSize(horizontal: false, vertical: true)
            if !question.statement.isEmpty {
                Text(question.statement)
                    .scaledFont(Layout.statementSize, weight: .bold)
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: false, vertical: true)
            }
            options
        }
    }

    @ViewBuilder
    private var options: some View {
        if question.kind == .trueFalse {
            HStack(spacing: Space.md) { optionButtons }
        } else {
            VStack(spacing: Space.sm) { optionButtons }
        }
    }

    private var optionButtons: some View {
        ForEach(Array(question.options.enumerated()), id: \.offset) { index, option in
            FeedMicroOptionButton(
                text: option,
                state: FeedQuickCheckOptionState.state(option: index, chosen: chosen, correctIndex: question.correctIndex),
                isOpen: chosen == nil,
                action: { onAnswer(index) }
            )
        }
    }
}

/// A glass option; tinted once answered (the right one green, a wrong pick red).
private struct FeedMicroOptionButton: View {
    let text: String
    let state: FeedQuickCheckOptionState
    let isOpen: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Space.sm) {
                Text(text)
                    .scaledFont(16, weight: .semibold)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
                if let symbol {
                    Image(systemName: symbol).font(.system(size: 18, weight: .bold))
                }
            }
            .foregroundStyle(.white)
            .padding(.horizontal, Space.lg)
            .padding(.vertical, Space.sm)
            .frame(maxWidth: .infinity, minHeight: Layout.optionHeight)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.optionRadius, style: .continuous),
                          tint: tint, interactive: isOpen)
            .contentShape(RoundedRectangle(cornerRadius: Layout.optionRadius, style: .continuous))
            .opacity(state == .faded ? 0.5 : 1)
        }
        .buttonStyle(.plain)
        .disabled(!isOpen)
        .accessibilityLabel(text)
        .accessibilityValue(accessibilityValue)
    }

    private var tint: Color? {
        switch state {
        case .correct: return Theme.success
        case .wrong: return Theme.error
        case .open, .faded: return nil
        }
    }

    private var symbol: String? {
        switch state {
        case .correct: return "checkmark.circle.fill"
        case .wrong: return "xmark.circle.fill"
        case .open, .faded: return nil
        }
    }

    private var accessibilityValue: String {
        switch state {
        case .correct: return "Correct answer"
        case .wrong: return "Your answer, not right"
        case .open, .faded: return ""
        }
    }
}

/// The inline verdict under an answered item.
private struct FeedMicroVerdictView: View {
    let verdict: FeedMicroVerdict

    var body: some View {
        HStack(alignment: .top, spacing: Space.md) {
            Image(systemName: verdict.isCorrect ? "sparkles" : "arrow.uturn.backward.circle.fill")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(verdict.isCorrect ? Theme.successText : Theme.errorText)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(verdict.title)
                    .scaledFont(16, weight: .bold)
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: false, vertical: true)
                if let detail = verdict.detail {
                    Text(detail)
                        .scaledFont(14)
                        .foregroundStyle(.white.opacity(0.8))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(Space.lg)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous),
                      tint: (verdict.isCorrect ? Theme.success : Theme.error).opacity(0.35))
        .accessibilityElement(children: .combine)
    }
}

/// A typed recall question (D6): the blanked sentence or the English to put into
/// French, a field, and once answered what was typed with the lesson's verdict.
/// Grading happens in `FeedModel`; this only reports the text.
struct FeedTypedRecallView: View {
    let prompt: FeedTypedPrompt
    /// The graded answer, nil while unanswered.
    let answer: FeedTypedAnswer?
    let onSubmit: (String) -> Void

    @State private var text = ""
    @FocusState private var focused: Bool

    private var trimmed: String { text.trimmingCharacters(in: .whitespacesAndNewlines) }

    var body: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text(FeedMicroLessonFlow.typedInstruction(for: prompt))
                .scaledFont(16, weight: .semibold)
                .foregroundStyle(.white.opacity(0.8))
            Text(prompt.kind == .translation ? prompt.statement : prompt.prompt)
                .scaledFont(Layout.statementSize, weight: .bold)
                .foregroundStyle(.white)
                .fixedSize(horizontal: false, vertical: true)
            if prompt.kind == .fillBlank, let hint = prompt.hint, !hint.isEmpty {
                Text(hint)
                    .scaledFont(14)
                    .foregroundStyle(.white.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }
            if let answer {
                Text("You typed “\(answer.text)”")
                    .scaledFont(15, weight: .semibold)
                    .foregroundStyle(.white.opacity(0.85))
                FeedMicroVerdictView(verdict: FeedMicroLessonFlow.verdict(typed: answer, prompt: prompt))
            } else {
                HStack(spacing: Space.sm) {
                    TextField("Type in French", text: $text)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .submitLabel(.done)
                        .focused($focused)
                        .onSubmit(submit)
                        .scaledFont(17, weight: .semibold)
                        .foregroundStyle(.white)
                        .padding(.horizontal, Space.lg)
                        .frame(minHeight: Layout.optionHeight)
                        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.optionRadius, style: .continuous),
                                      interactive: true)
                        .accessibilityLabel(FeedMicroLessonFlow.typedInstruction(for: prompt))
                    Button("Check", action: submit)
                        .buttonStyle(PrimaryCapsuleButtonStyle(fullWidth: false))
                        .disabled(trimmed.isEmpty)
                }
            }
        }
    }

    private func submit() {
        guard !trimmed.isEmpty else { return }
        focused = false
        onSubmit(trimmed)
    }
}

/// A typed recall check in the feed: one of a concept's authored items to type.
struct FeedRecallCheckCard: View {
    let item: FeedItem
    let prompt: FeedTypedPrompt
    let answer: FeedTypedAnswer?
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    let onSubmit: (String) -> Void

    var body: some View {
        ZStack(alignment: .top) {
            FeedCardGround(family: .check, variant: FeedCardCover.variant(for: item.id))
                .contentShape(Rectangle())
                .onTapGesture(count: 2, perform: onDoubleTap)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: Space.lg) {
                FeedKickerChip(family: .check)
                Text(item.title)
                    .scaledFont(Layout.titleSize, weight: .heavy)
                    .tracking(Layout.titleTracking)
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .minimumScaleFactor(0.75)
                    .accessibilityAddTraits(.isHeader)
                if let why = item.why {
                    Text(why)
                        .scaledFont(14)
                        .foregroundStyle(.white.opacity(0.6))
                }
                Spacer(minLength: Space.md)
                FeedTypedRecallView(prompt: prompt, answer: answer, onSubmit: onSubmit)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .padding(.leading, Space.lg)
            .padding(.trailing, Layout.railClearance)
            .padding(.top, insets.top)
            .padding(.bottom, insets.bottom)
        }
    }
}

/// A Say-it card: one of a concept's authored sentences in English, to say in
/// French, as practice (pass 3: nothing is scored toward mastery or level). The
/// French stays hidden until the learner asks for it or tries; the mic opens the
/// "Say it" sheet, which compares the attempt with the line for light feedback.
struct FeedSayItCard: View {
    let item: FeedItem
    let sayIt: FeedSayIt
    let result: FeedSayItResult?
    let isRevealed: Bool
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    let onReveal: () -> Void
    let onSay: () -> Void

    var body: some View {
        ZStack(alignment: .top) {
            FeedCardGround(family: .sayIt, variant: FeedCardCover.variant(for: item.id))
                .contentShape(Rectangle())
                .onTapGesture(count: 2, perform: onDoubleTap)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: Space.lg) {
                FeedKickerChip(family: .sayIt)
                Text(sayIt.conceptName)
                    .scaledFont(17, weight: .semibold)
                    .foregroundStyle(.white.opacity(0.75))
                Spacer(minLength: Space.md)
                Text(sayIt.english)
                    .scaledFont(Layout.featureSize, weight: .heavy)
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: false, vertical: true)
                if isRevealed {
                    Text(sayIt.line)
                        .scaledSerifDisplay(Layout.exampleSize, weight: .semibold)
                        .foregroundStyle(Theme.primaryText)
                        .fixedSize(horizontal: false, vertical: true)
                } else {
                    Button(FeedSayItFlow.revealLabel) {
                        Haptics.tap()
                        onReveal()
                    }
                    .buttonStyle(.okiriGlass)
                }
                if let result {
                    Text(FeedSayItFlow.resultLine(result))
                        .scaledFont(15, weight: .bold)
                        .foregroundStyle(result.isMatch ? Theme.successText : Theme.warningText)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: Space.md)
                HStack(spacing: Space.lg) {
                    GlassCircleButton(systemImage: "mic.fill", accessibilityLabel: FeedSayItFlow.instruction,
                                      size: Layout.iconSize, tint: Theme.primary, action: onSay)
                    Text(FeedSayItFlow.instruction)
                        .scaledFont(15, weight: .semibold)
                        .foregroundStyle(.white.opacity(0.8))
                        .accessibilityHidden(true)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .padding(.leading, Space.lg)
            .padding(.trailing, Layout.railClearance)
            .padding(.top, insets.top)
            .padding(.bottom, insets.bottom)
        }
    }
}

/// The sign-off once every item is answered.
private struct FeedMicroSummaryView: View {
    let summary: FeedMicroSummary

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Label(summary.title, systemImage: summary.systemImage)
                .scaledFont(22, weight: .heavy)
                .foregroundStyle(.white)
            Text(summary.detail)
                .scaledFont(15)
                .foregroundStyle(.white.opacity(0.8))
                .fixedSize(horizontal: false, vertical: true)
            Text("Swipe up to keep going.")
                .scaledFont(13, weight: .semibold)
                .foregroundStyle(.white.opacity(0.6))
                .padding(.top, Space.xs)
        }
        .padding(Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous),
                      tint: Theme.secondary.opacity(0.35))
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Progress

/// A progress moment: a concept mastered, the week's words, a level-up.
struct FeedProgressCard: View {
    let item: FeedItem
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    /// "See your path" (Learn), nil where there is no Learn to open.
    let onOpenPath: (() -> Void)?

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var appeared = false

    var body: some View {
        ZStack {
            backdrop
            if let progress = item.progress {
                content(progress)
                    .padding(.leading, Space.lg)
                    .padding(.trailing, Layout.railClearance)
                    .padding(.top, insets.top)
                    .padding(.bottom, insets.bottom)
            }
        }
        .onAppear {
            withAnimation(Theme.motion(.spring(duration: 0.6, bounce: 0.25), reduceMotion: reduceMotion)) {
                appeared = true
            }
        }
    }

    private var tint: Color {
        guard let moment = item.progress?.moment else { return Theme.indigo }
        switch moment {
        case .levelUp: return Theme.primary
        case .conceptMastered: return Theme.secondary
        case .conceptSlipping: return Theme.warning
        case .week: return Theme.indigo
        }
    }

    private var backdrop: some View {
        ZStack {
            FeedCardGround(family: .progress, variant: FeedCardCover.variant(for: item.id), showsSymbol: false)
            RadialGradient(colors: [tint.opacity(0.55), .clear], center: .center, startRadius: 0, endRadius: 420)
        }
        .contentShape(Rectangle())
        .onTapGesture(count: 2, perform: onDoubleTap)
        .accessibilityHidden(true)
    }

    private func content(_ progress: FeedProgress) -> some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            Spacer(minLength: 0)
            emblem(progress)
                .scaleEffect(appeared ? 1 : Layout.appearScale)
                .opacity(appeared ? 1 : 0)
            VStack(alignment: .leading, spacing: Space.sm) {
                GlassPill(tint: tint) {
                    Image(systemName: progress.systemImage)
                    Text(progress.headline)
                }
                .accessibilityElement(children: .combine)
                Text(progress.featureLine)
                    .scaledFont(Layout.featureSize, weight: .heavy)
                    .tracking(Layout.titleTracking)
                    .foregroundStyle(.white)
                    .lineLimit(3)
                    .minimumScaleFactor(0.7)
                    .accessibilityAddTraits(.isHeader)
                Text(progress.detail)
                    .scaledFont(17, weight: .medium)
                    .foregroundStyle(.white.opacity(0.8))
                    .fixedSize(horizontal: false, vertical: true)
            }
            if progress.offersPath, let onOpenPath {
                Button {
                    Haptics.tap()
                    onOpenPath()
                } label: {
                    Label("See your path", systemImage: "map.fill")
                }
                .buttonStyle(.okiriGlass)
                .accessibilityHint("Opens Learn")
            }
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func reachedLevel(_ progress: FeedProgress) -> CEFRLevel? {
        if case .levelUp(let level) = progress.moment { return level }
        return nil
    }

    @ViewBuilder
    private func emblem(_ progress: FeedProgress) -> some View {
        if let level = reachedLevel(progress) {
            ProgressRing(fraction: 1, lineWidth: Layout.ringLine, color: tint) {
                Text(level.rawValue)
                    .scaledFont(26, weight: .heavy)
                    .foregroundStyle(.white)
            }
            .padding(Layout.ringLine)
            .frame(width: Layout.iconSize, height: Layout.iconSize)
            .glassSurface(in: Circle(), tint: tint.opacity(0.3))
            .accessibilityHidden(true)
        } else {
            Image(systemName: progress.systemImage)
                .font(.system(size: Layout.iconGlyph, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: Layout.iconSize, height: Layout.iconSize)
                .glassSurface(in: Circle(), tint: tint.opacity(0.3))
                .accessibilityHidden(true)
        }
    }
}
