//
//  FeedPracticeCards.swift
//  Okiri
//
//  The pass-2 learning cards of For you (docs/redesign-pass2-spec.md):
//   • the micro lesson: one concept's one-line rule and worked example, then
//     its 3–4 authored items one at a time, with tappable options and an inline
//     verdict, ending on a warm sign-off (no score);
//   • the progress card: a concept mastered, the week's words, a level-up —
//     celebratory but calm;
//   • the proving cards (D6): a typed recall item inside a micro lesson and a
//     typed recall check; and the Say-it practice card (a concept line said
//     from the English, unscored). They draw `FeedTypedPrompt` / `FeedSayIt`
//     and report the text typed or the tap; `FeedModel` grades and records.
//
//  Native kit ("Micro lessons" board, design/native-kit/references/formats/lessons-scenarios.jpg):
//  every card here is a sheet of sand paper on the feed's dark ground, with a progress rule and a
//  "Kind · topic" head row, serif display type for the word or sentence, boxed or ruled options,
//  and the kit's mint feedback block.
//
//  Cards only draw and report. Which item shows and what a verdict says come
//  from `FeedMicroLessonFlow` (`FeedCardFlows.swift`); answers are recorded by
//  `FeedModel.answerMicroLesson` (through the feed screen), which also counts
//  the day toward the streak. Every French string is the concept's own content.
//

import Foundation
import SwiftUI

private enum Layout {
    /// The sheet's side margins and the room under its content.
    static let sideMargin: CGFloat = 24
    static let sheetBottom: CGFloat = 20
    /// The head row: progress rule thickness, its gap to the label row, the dot between kind and topic.
    static let progressRule: CGFloat = 2
    static let headSpacing: CGFloat = 12
    static let headDot: CGFloat = 3
    /// Display sizes for a word or cloze, a sentence, and a longer line (by character count).
    static let displayLarge: CGFloat = 44
    static let displayMedium: CGFloat = 32
    static let displaySmall: CGFloat = 24
    static let shortDisplayCharacters = 24
    static let mediumDisplayCharacters = 60
    /// A heading on the sheet (a summary, a progress moment) and a worked example.
    static let titleSize: CGFloat = 34
    static let exampleSize: CGFloat = 22
    /// Boxed options (a short-option row) and ruled option rows.
    static let boxMaxCount = 3
    static let boxMaxCharacters = 8
    static let boxHeight: CGFloat = 72
    static let boxRadius: CGFloat = 4
    static let boxLetterInset: CGFloat = 8
    static let boxOptionSize: CGFloat = 26
    static let boxMarkSize: CGFloat = 14
    static let rowMinHeight: CGFloat = 52
    static let rowLetterWidth: CGFloat = 22
    static let radioSize: CGFloat = 18
    static let fadedOpacity: Double = 0.45
    static let strokeOpacity: Double = 0.35
    static let openFillOpacity: Double = 0.4
    /// A typed answer's paper field.
    static let fieldMinHeight: CGFloat = 47
    static let fieldRadius: CGFloat = 10
    static let fieldInset: CGFloat = 13
    /// The feedback block.
    static let feedbackRadius: CGFloat = 12
    static let feedbackPadding: CGFloat = 18
    static let feedbackSpacing: CGFloat = 6
    static let feedbackAnswerSize: CGFloat = 28
    /// The Say-it mic, a progress emblem's ring and glyph.
    static let micSize: CGFloat = 64
    static let micGlyph: CGFloat = 26
    static let ringSize: CGFloat = 96
    static let ringLine: CGFloat = 6
    static let glyphSize: CGFloat = 26
    static let appearScale: CGFloat = 0.85
    /// The listen look: the play button and its glyph, the waveform's bars, the revealed line, the note.
    static let playSize: CGFloat = 52
    static let playGlyph: CGFloat = 18
    static let waveBar: CGFloat = 3
    static let waveSpacing: CGFloat = 5
    static let waveHeight: CGFloat = 34
    static let waveBars: [CGFloat] = [8, 18, 12, 26, 14, 22, 10, 18, 28, 12, 20, 10, 16, 24, 12, 18, 8]
    static let listenLineSize: CGFloat = 22
    static let noteRadius: CGFloat = 12
    static let noteHorizontal: CGFloat = 16
    static let noteVertical: CGFloat = 13
    /// The match look: its title and the two columns of tiles.
    static let matchTitleSize: CGFloat = 40
    static let tileHeight: CGFloat = 62
    static let tileRadius: CGFloat = 14
    static let tileInset: CGFloat = 16
    static let tileWordSize: CGFloat = 22
    static let tileMeaningSize: CGFloat = 17
    static let tileSelectedLine: CGFloat = 2
    static let tileRowSpacing: CGFloat = 10
    static let tileColumnSpacing: CGFloat = 12
    static let tileMarkSize: CGFloat = 15

    /// The serif display size for a word, cloze or sentence of this length.
    static func displaySize(for text: String) -> CGFloat {
        if text.count <= shortDisplayCharacters { return displayLarge }
        if text.count <= mediumDisplayCharacters { return displayMedium }
        return displaySmall
    }

    /// The letter beside an option ("A", "B", "C" …).
    static func letter(_ index: Int) -> String {
        let letters = ["A", "B", "C", "D", "E", "F"]
        return letters.indices.contains(index) ? letters[index] : String(index + 1)
    }
}

// MARK: - Paper sheet

/// A practice card's page: a sand sheet from the top of the page down to the post's bottom strip,
/// which stays dark for the page's "more" button. Content starts below the toolbar and scrolls
/// rather than clips at large text sizes.
private struct FeedPaperSheet<Content: View>: View {
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    /// The sheet's paper: sand for every practice card, the kit's paper for the match look.
    var paper: Color = Theme.kitSand
    @ViewBuilder var content: () -> Content

    var body: some View {
        ZStack(alignment: .top) {
            ground
            ViewThatFits(in: .vertical) {
                padded
                    .frame(maxHeight: .infinity, alignment: .top)
                ScrollView(.vertical) { padded }
                    .scrollIndicators(.hidden)
            }
            .padding(.bottom, insets.bottom)
            .environment(\.colorScheme, .light)
        }
    }

    private var ground: some View {
        VStack(spacing: 0) {
            paper
            Theme.kitForest
                .frame(height: insets.bottom)
        }
        .modifier(FeedTapTargets(onDoubleTap: onDoubleTap))
        .accessibilityHidden(true)
    }

    private var padded: some View {
        content()
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, Layout.sideMargin)
            .padding(.top, insets.top)
            .padding(.bottom, Layout.sheetBottom)
    }
}

/// The sheet's head: a progress rule, then "Kind · topic" and, for a card with steps, "01 / 02".
private struct FeedPracticeHead: View {
    let kind: String
    var topic: String? = nil
    /// The step on display (from 1); nil for a card without steps.
    var step: Int? = nil
    var stepCount = 0
    /// How much of the rule is filled (answered steps over all steps; 1 for a card without steps).
    var fraction: Double = 1
    /// A counter in words in place of "01 / 02" ("2 of 4 matched"), for the match look.
    var trailing: String? = nil

    private var shownTopic: String? {
        guard let topic else { return nil }
        let trimmed = topic.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }

    private var clampedFraction: CGFloat { CGFloat(min(max(fraction, 0), 1)) }

    var body: some View {
        VStack(alignment: .leading, spacing: Layout.headSpacing) {
            progressRule
            HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
                title
                Spacer(minLength: Space.sm)
                counter
            }
        }
    }

    private var progressRule: some View {
        Rectangle()
            .fill(Theme.kitRule)
            .frame(height: Layout.progressRule)
            .overlay(alignment: .leading) {
                Rectangle()
                    .fill(Theme.kitAmber)
                    .scaleEffect(x: clampedFraction, y: 1, anchor: .leading)
            }
            .accessibilityHidden(true)
    }

    private var title: some View {
        HStack(spacing: Space.sm) {
            Text(kind)
                .lineLimit(1)
                .layoutPriority(1)
            if let shownTopic {
                Circle()
                    .frame(width: Layout.headDot, height: Layout.headDot)
                    .accessibilityHidden(true)
                Text(shownTopic)
                    .lineLimit(2)
            }
        }
        .kitSans(12, weight: .semibold)
        .foregroundStyle(Theme.kitAmberText)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(shownTopic.map { "\(kind), \($0)" } ?? kind)
        .accessibilityAddTraits(.isHeader)
    }

    @ViewBuilder
    private var counter: some View {
        if let trailing {
            Text(trailing)
                .kitSans(12, weight: .semibold)
                .monospacedDigit()
                .foregroundStyle(Theme.kitSoft)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        } else if let step, stepCount > 1 {
            Text(String(format: "%02d / %02d", step, stepCount))
                .kitSans(11, weight: .semibold)
                .monospacedDigit()
                .foregroundStyle(Theme.kitSoft)
                .accessibilityLabel("Step \(step) of \(stepCount)")
        }
    }
}

/// The instruction over a question ("Type the missing word", "True or false?").
private struct FeedPracticeInstruction: View {
    let text: String

    var body: some View {
        Text(text)
            .kitSans(15)
            .foregroundStyle(Theme.kitSoft)
            .fixedSize(horizontal: false, vertical: true)
    }
}

/// The word, cloze or sentence asked, in the serif display sized by its length.
private struct FeedPracticeDisplay: View {
    let text: String

    var body: some View {
        Text(text)
            .kitDisplay(Layout.displaySize(for: text))
            .foregroundStyle(Theme.kitInk)
            .fixedSize(horizontal: false, vertical: true)
    }
}

/// The kit's feedback block: the verdict line, the right answer in display type, the note.
private struct FeedPracticeFeedback: View {
    let label: String
    let isCorrect: Bool
    var answer: String? = nil
    var detail: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: Layout.feedbackSpacing) {
            Text(label)
                .kitSans(12, weight: .semibold)
                .foregroundStyle(isCorrect ? Theme.kitSoft : Theme.kitAmberText)
                .fixedSize(horizontal: false, vertical: true)
            if let answer, !answer.isEmpty {
                Text(answer)
                    .kitDisplay(Layout.feedbackAnswerSize)
                    .foregroundStyle(Theme.kitForest)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if let detail, !detail.isEmpty {
                Text(detail)
                    .kitSans(15)
                    .foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(Layout.feedbackPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.kitMint, in: RoundedRectangle(cornerRadius: Layout.feedbackRadius, style: .continuous))
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Options

/// A question's options: a row of boxes when every option is short, else ruled rows.
private struct FeedPracticeOptions: View {
    let options: [String]
    /// The learner's pick, nil while unanswered.
    let chosen: Int?
    let correctIndex: Int
    let onAnswer: (Int) -> Void
    /// Always ruled rows under a hairline (the listen look), whatever the options' length.
    var rowsOnly = false

    private var usesBoxes: Bool {
        !rowsOnly && options.count <= Layout.boxMaxCount && options.allSatisfy { $0.count <= Layout.boxMaxCharacters }
    }

    var body: some View {
        if usesBoxes {
            HStack(spacing: Space.sm) { buttons(boxed: true) }
        } else {
            VStack(spacing: 0) {
                if rowsOnly {
                    KitRule()
                }
                buttons(boxed: false)
            }
        }
    }

    private func buttons(boxed: Bool) -> some View {
        ForEach(Array(options.enumerated()), id: \.offset) { index, option in
            FeedPracticeOptionButton(
                letter: Layout.letter(index),
                text: option,
                boxed: boxed,
                state: FeedQuickCheckOptionState.state(option: index, chosen: chosen, correctIndex: correctIndex),
                isOpen: chosen == nil,
                action: { onAnswer(index) }
            )
        }
    }
}

/// One option on paper; once answered the right one turns green, a wrong pick blush, the rest fade.
private struct FeedPracticeOptionButton: View {
    let letter: String
    let text: String
    let boxed: Bool
    let state: FeedQuickCheckOptionState
    let isOpen: Bool
    let action: () -> Void

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: Layout.boxRadius, style: .continuous)
    }

    var body: some View {
        Button(action: action) { label }
            .buttonStyle(.plain)
            .disabled(!isOpen)
            .accessibilityLabel(text)
            .accessibilityValue(accessibilityValue)
    }

    @ViewBuilder
    private var label: some View {
        if boxed {
            box
        } else {
            row
        }
    }

    private var box: some View {
        ZStack(alignment: .topLeading) {
            Text(text)
                .kitDisplay(Layout.boxOptionSize)
                .foregroundStyle(textColor)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .padding(.horizontal, Space.sm)
                .frame(maxWidth: .infinity, minHeight: Layout.boxHeight)
            Text(letter)
                .kitSans(9, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
                .padding(Layout.boxLetterInset)
        }
        .overlay(alignment: .topTrailing) {
            boxMark
        }
        .background(boxFill, in: shape)
        .overlay(shape.strokeBorder(boxStroke, lineWidth: 1))
        .contentShape(shape)
        .opacity(state == .faded ? Layout.fadedOpacity : 1)
    }

    @ViewBuilder
    private var boxMark: some View {
        if let symbol {
            Image(systemName: symbol)
                .font(.system(size: Layout.boxMarkSize, weight: .semibold))
                .foregroundStyle(textColor)
                .padding(Layout.boxLetterInset)
        }
    }

    private var row: some View {
        HStack(spacing: Space.sm) {
            Text(letter)
                .kitSans(11, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
                .frame(width: Layout.rowLetterWidth, alignment: .leading)
            Text(text)
                .kitSans(17)
                .foregroundStyle(textColor)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: Space.sm)
            rowMark
        }
        .padding(.horizontal, Space.sm)
        .padding(.vertical, Space.sm)
        .frame(maxWidth: .infinity, minHeight: Layout.rowMinHeight)
        .background(rowFill, in: shape)
        .kitRuleBelow()
        .contentShape(Rectangle())
        .opacity(state == .faded ? Layout.fadedOpacity : 1)
    }

    @ViewBuilder
    private var rowMark: some View {
        if let symbol {
            Image(systemName: symbol)
                .font(.system(size: Layout.radioSize, weight: .semibold))
                .foregroundStyle(textColor)
        } else {
            Circle()
                .strokeBorder(Theme.kitSoft, lineWidth: 1)
                .frame(width: Layout.radioSize, height: Layout.radioSize)
        }
    }

    private var textColor: Color {
        switch state {
        case .correct: return Theme.kitTeal
        case .wrong: return Theme.kitAmberText
        case .open, .faded: return Theme.kitInk
        }
    }

    private var boxFill: Color {
        switch state {
        case .correct: return Theme.kitSelectedFill
        case .wrong: return Theme.kitBlush
        case .open, .faded: return Theme.kitMenuPaper.opacity(Layout.openFillOpacity)
        }
    }

    private var rowFill: Color {
        switch state {
        case .correct: return Theme.kitSelectedFill
        case .wrong: return Theme.kitBlush
        case .open, .faded: return Color.clear
        }
    }

    private var boxStroke: Color {
        switch state {
        case .correct: return Theme.kitSelectedStroke
        case .wrong: return Theme.kitAmberText.opacity(Layout.strokeOpacity)
        case .open, .faded: return Theme.kitInk.opacity(Layout.strokeOpacity)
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
    /// The listen look: this card's own utterances, and the items whose French the learner showed.
    @State private var listenOwner = UUID()
    @State private var listenRevealed: Set<String> = []
    /// The match look: the word or meaning tile waiting for its partner.
    @State private var matchPick = FeedMatchPick()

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
        sheet
        .onChange(of: lesson?.exampleReadingAid) { _, _ in revealedReading = nil }
        .onChange(of: canAutoAdvance) { _, allowed in
            if !allowed { progression.hold() }
        }
        .onChange(of: canProgress) { _, current in
            if !current { leavePage() }
        }
        .onChange(of: preferenceOwner) { _, _ in
            progression = FeedMicroProgression()
        }
        .onDisappear(perform: leavePage)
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

    /// The match look when this lesson can wear it honestly, else the lesson as it always was.
    @ViewBuilder
    private var sheet: some View {
        if let lesson, let board = matchBoard(lesson) {
            FeedPaperSheet(insets: insets, onDoubleTap: onDoubleTap, paper: Theme.kitPaper) {
                matchContent(lesson, board: board)
            }
        } else {
            FeedPaperSheet(insets: insets, onDoubleTap: onDoubleTap) {
                if let lesson {
                    content(lesson)
                }
            }
        }
    }

    /// The page stopped being current: silence this card's French and drop a half-made pair.
    private func leavePage() {
        matchPick = FeedMatchPick()
        if NaturalVoice.shared.owner == listenOwner {
            NaturalVoice.shared.stop()
        }
    }

    private func content(_ lesson: FeedMicroLesson) -> some View {
        let phase = currentPhase(lesson)
        return VStack(alignment: .leading, spacing: Space.lg) {
            head(lesson, phase: phase)
            FeedMicroRuleCard(lesson: lesson, revealedReading: $revealedReading)
            Spacer(minLength: 0)
            stage(phase, lesson: lesson)
            if !voiceOver && !reduceMotion {
                Toggle("Auto-advance", isOn: autoAdvance)
                    .toggleStyle(FeedAutoAdvanceToggleStyle())
                    .accessibilityHint("Continue after showing each answer")
            }
        }
        .disabled(!canProgress)
    }

    private func head(_ lesson: FeedMicroLesson, phase: FeedMicroLessonPhase) -> some View {
        let count = lesson.items.count
        let answered = model.microLessonScore(for: item).answered
        let step: Int? = count > 1 ? (phase.itemIndex.map { $0 + 1 } ?? count) : nil
        let fraction = count > 0 ? Double(answered) / Double(count) : 1
        let listens = listenLine(at: phase.itemIndex, in: lesson) != nil
        let kind = listens ? FeedPracticeLooks.listenKicker : FeedCardFamily.kicker(for: item)
        return FeedPracticeHead(kind: kind, topic: lesson.conceptName,
                                step: step, stepCount: count, fraction: fraction)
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
                } else if let line = listenLine(at: index, in: lesson) {
                    listenQuestion(lesson.items[index], line: line, chosen: nil,
                                   onAnswer: { option in
                                       commitAnswer(index) { onAnswer(index, option) }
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
                .buttonStyle(KitFilledButtonStyle(fullWidth: true))
        }
    }

    private func answered(_ index: Int, lesson: FeedMicroLesson) -> some View {
        let question = lesson.items[index]
        let chosen = model.microLessonChoice(for: item, itemIndex: index)
        return VStack(alignment: .leading, spacing: Space.lg) {
            if let prompt = question.typed {
                FeedTypedRecallView(prompt: prompt, answer: model.microLessonTypedAnswer(for: item, itemIndex: index),
                                    onSubmit: { _ in })
            } else if let line = listenLine(at: index, in: lesson) {
                listenQuestion(question, line: line, chosen: chosen, onAnswer: { _ in })
                if let chosen {
                    listenNote(question, line: line, chosen: chosen)
                }
            } else {
                FeedMicroQuestionView(question: question, chosen: chosen, onAnswer: { _ in })
                if let chosen {
                    FeedMicroVerdictView(verdict: FeedMicroLessonFlow.verdict(for: question, chosen: chosen),
                                         answer: rightOption(of: question))
                }
            }
            Button(FeedMicroLessonFlow.continueLabel(after: index, itemCount: lesson.items.count)) {
                finishAnswer(index, lesson: lesson)
            }
            .buttonStyle(KitFilledButtonStyle(fullWidth: true))
        }
    }

    private func rightOption(of question: FeedMicroItem) -> String? {
        question.options.indices.contains(question.correctIndex) ? question.options[question.correctIndex] : nil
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
}

/// The learner's auto-advance preference as a quiet "Auto on" / "Auto off" mark at the foot of the sheet.
private struct FeedAutoAdvanceToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            Label(configuration.isOn ? "Auto on" : "Auto off", systemImage: "equal")
                .kitSans(11)
                .foregroundStyle(Theme.kitSoft)
                .frame(minHeight: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Auto-advance")
        .accessibilityValue(configuration.isOn ? "On" : "Off")
    }
}

private struct FeedReadingReveal: Equatable {
    let aid: ScriptReadingAid
    let accountID: String?
    let guestID: String?
    let activation: LearnerActivation
    let targetLanguage: String
}

/// The concept's rule and its one worked example, on the sheet above a hairline.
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
            rule
            if let source = lesson.exampleFrench, !source.isEmpty {
                example(source)
            }
        }
        .padding(.bottom, Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .kitRuleBelow()
        .onChange(of: currentReveal) { _, _ in revealedReading = nil }
    }

    private var rule: some View {
        Label {
            Text(lesson.rule)
                .kitSans(17, weight: .medium)
                .foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
        } icon: {
            Image(systemName: "lightbulb")
                .foregroundStyle(Theme.kitMoss)
        }
    }

    private func example(_ source: String) -> some View {
        let presentation = lesson.readingPresentation(in: store)
        return VStack(alignment: .leading, spacing: Space.xs) {
            Text(source)
                .kitDisplay(Layout.exampleSize)
                .foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
            if presentation != .unavailable, let reveal = currentReveal {
                readingAid(presentation, reveal: reveal)
            }
            if let english = lesson.exampleEnglish, !english.isEmpty {
                Text(english)
                    .kitSans(15)
                    .foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .accessibilityElement(children: presentation == .unavailable ? .combine : .contain)
        .onChange(of: presentation) { _, _ in revealedReading = nil }
    }

    private func readingAid(_ presentation: ScriptReadingAidPresentation, reveal: FeedReadingReveal) -> some View {
        let isRevealed = revealedReading == reveal
        return FeedExampleReadingAid(presentation: presentation, revealed: isRevealed) {
            revealedReading = isRevealed ? nil : reveal
        }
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
                .kitSans(14)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
        }
        if case .faded = presentation {
            Button(revealed ? "Hide reading" : "Show reading", action: onToggle)
                .buttonStyle(.plain)
                .kitSans(14, weight: .semibold)
                .foregroundStyle(Theme.kitTeal)
                .frame(minHeight: Theme.minimumHitTarget)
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
        VStack(alignment: .leading, spacing: Space.lg) {
            if question.statement.isEmpty {
                FeedPracticeDisplay(text: question.prompt)
            } else {
                FeedPracticeInstruction(text: question.prompt)
                FeedPracticeDisplay(text: question.statement)
            }
            FeedPracticeOptions(options: question.options, chosen: chosen,
                                correctIndex: question.correctIndex, onAnswer: onAnswer)
        }
    }
}

/// The inline verdict under an answered item, in the kit's feedback block.
private struct FeedMicroVerdictView: View {
    let verdict: FeedMicroVerdict
    /// The right answer, shown large under the verdict line.
    var answer: String? = nil

    var body: some View {
        FeedPracticeFeedback(label: verdict.title, isCorrect: verdict.isCorrect, answer: answer, detail: verdict.detail)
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
        VStack(alignment: .leading, spacing: Space.lg) {
            FeedPracticeInstruction(text: FeedMicroLessonFlow.typedInstruction(for: prompt))
            FeedPracticeDisplay(text: prompt.kind == .translation ? prompt.statement : prompt.prompt)
            if prompt.kind == .fillBlank, let hint = prompt.hint, !hint.isEmpty {
                Text(hint)
                    .kitSans(15)
                    .foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if let answer {
                graded(answer)
            } else {
                entry
            }
        }
    }

    private func graded(_ answer: FeedTypedAnswer) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text("You typed “\(answer.text)”")
                .kitSans(15, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
            FeedMicroVerdictView(verdict: FeedMicroLessonFlow.verdict(typed: answer, prompt: prompt),
                                 answer: prompt.answer.trimmingCharacters(in: .whitespacesAndNewlines))
        }
    }

    private var entry: some View {
        HStack(spacing: Space.sm) {
            TextField("Type in French", text: $text)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.done)
                .focused($focused)
                .onSubmit(submit)
                .kitSans(18)
                .foregroundStyle(Theme.kitInk)
                .padding(.horizontal, Layout.fieldInset)
                .frame(minHeight: Layout.fieldMinHeight)
                .background(Theme.kitMenuPaper,
                            in: RoundedRectangle(cornerRadius: Layout.fieldRadius, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: Layout.fieldRadius, style: .continuous)
                    .strokeBorder(Theme.kitBorder, lineWidth: 1))
                .accessibilityLabel(FeedMicroLessonFlow.typedInstruction(for: prompt))
            Button("Check", action: submit)
                .buttonStyle(KitFilledButtonStyle())
                .disabled(trimmed.isEmpty)
                .opacity(trimmed.isEmpty ? 0.5 : 1)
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
        FeedPaperSheet(insets: insets, onDoubleTap: onDoubleTap) {
            VStack(alignment: .leading, spacing: Space.lg) {
                FeedPracticeHead(kind: FeedCardFamily.check.kicker, topic: item.title)
                if let why = item.why {
                    Text(why)
                        .kitSans(14)
                        .foregroundStyle(Theme.kitSoft)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: Space.md)
                FeedTypedRecallView(prompt: prompt, answer: answer, onSubmit: onSubmit)
            }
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
        FeedPaperSheet(insets: insets, onDoubleTap: onDoubleTap) {
            VStack(alignment: .leading, spacing: Space.lg) {
                FeedPracticeHead(kind: FeedCardFamily.sayIt.kicker, topic: sayIt.conceptName)
                Spacer(minLength: Space.md)
                FeedPracticeDisplay(text: sayIt.english)
                line
                resultLine
                Spacer(minLength: Space.md)
                micRow
            }
        }
    }

    @ViewBuilder
    private var line: some View {
        if isRevealed {
            Text(sayIt.line)
                .kitDisplay(Layout.exampleSize)
                .foregroundStyle(Theme.kitTeal)
                .fixedSize(horizontal: false, vertical: true)
        } else {
            Button(FeedSayItFlow.revealLabel) {
                Haptics.tap()
                onReveal()
            }
            .buttonStyle(KitOutlineButtonStyle())
        }
    }

    @ViewBuilder
    private var resultLine: some View {
        if let result {
            Text(FeedSayItFlow.resultLine(result))
                .kitSans(15, weight: .semibold)
                .foregroundStyle(result.isMatch ? Theme.kitTeal : Theme.kitAmberText)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var micRow: some View {
        HStack(spacing: Space.lg) {
            Button(action: onSay) {
                Image(systemName: "mic.fill")
                    .font(.system(size: Layout.micGlyph, weight: .semibold))
                    .foregroundStyle(Color.white)
                    .frame(width: Layout.micSize, height: Layout.micSize)
                    .background(Theme.kitTeal, in: Circle())
                    .contentShape(Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(FeedSayItFlow.instruction)
            Text(FeedSayItFlow.instruction)
                .kitSans(15, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
                .accessibilityHidden(true)
        }
    }
}

/// The sign-off once every item is answered.
private struct FeedMicroSummaryView: View {
    let summary: FeedMicroSummary

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Image(systemName: summary.systemImage)
                .font(.system(size: Layout.glyphSize, weight: .semibold))
                .foregroundStyle(Theme.kitMoss)
                .accessibilityHidden(true)
            Text(summary.title)
                .kitDisplay(Layout.titleSize)
                .foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
            Text(summary.detail)
                .kitSans(17)
                .foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
            Text("Swipe up to keep going.")
                .kitSans(13, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
                .padding(.top, Space.xs)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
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
        FeedPaperSheet(insets: insets, onDoubleTap: onDoubleTap) {
            if let progress = item.progress {
                content(progress)
            }
        }
        .onAppear {
            withAnimation(Theme.motion(.spring(duration: 0.6, bounce: 0.25), reduceMotion: reduceMotion)) {
                appeared = true
            }
        }
    }

    private func content(_ progress: FeedProgress) -> some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            FeedPracticeHead(kind: FeedCardFamily.progress.kicker, topic: progress.headline)
            Spacer(minLength: Space.md)
            emblem(progress)
                .scaleEffect(appeared ? 1 : Layout.appearScale)
                .opacity(appeared ? 1 : 0)
            VStack(alignment: .leading, spacing: Space.sm) {
                Text(progress.featureLine)
                    .kitDisplay(Layout.titleSize)
                    .foregroundStyle(Theme.kitInk)
                    .lineLimit(3)
                    .minimumScaleFactor(0.7)
                    .accessibilityAddTraits(.isHeader)
                Text(progress.detail)
                    .kitSans(17)
                    .foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if progress.offersPath, let onOpenPath {
                pathButton(onOpenPath)
            }
            Spacer(minLength: Space.md)
        }
    }

    private func pathButton(_ onOpenPath: @escaping () -> Void) -> some View {
        Button {
            Haptics.tap()
            onOpenPath()
        } label: {
            Label("See your path", systemImage: "map")
        }
        .buttonStyle(KitOutlineButtonStyle())
        .accessibilityHint("Opens Learn")
    }

    private func reachedLevel(_ progress: FeedProgress) -> CEFRLevel? {
        if case .levelUp(let level) = progress.moment { return level }
        return nil
    }

    @ViewBuilder
    private func emblem(_ progress: FeedProgress) -> some View {
        if let level = reachedLevel(progress) {
            FeedPaperRing(fraction: 1) {
                Text(level.rawValue)
                    .kitDisplay(26)
                    .foregroundStyle(Theme.kitInk)
            }
            .frame(width: Layout.ringSize, height: Layout.ringSize)
            .accessibilityHidden(true)
        } else {
            Image(systemName: progress.systemImage)
                .font(.system(size: Layout.glyphSize, weight: .semibold))
                .foregroundStyle(Theme.kitMoss)
                .accessibilityHidden(true)
        }
    }
}

/// A ring on paper that fills clockwise from the top: moss on the hairline colour.
private struct FeedPaperRing<Label: View>: View {
    let fraction: Double
    @ViewBuilder var label: () -> Label

    var body: some View {
        ZStack {
            Circle()
                .stroke(Theme.kitRule, lineWidth: Layout.ringLine)
            Circle()
                .trim(from: 0, to: CGFloat(min(max(fraction, 0), 1)))
                .stroke(Theme.kitMoss, style: StrokeStyle(lineWidth: Layout.ringLine, lineCap: .round))
                .rotationEffect(.degrees(-90))
            label()
        }
        .padding(Layout.ringLine / 2)
    }
}

// MARK: - Quick check

/// A word the learner saved or met, with three meanings to choose from.
struct FeedQuickCheckCard: View {
    let item: FeedItem
    let chosen: Int?
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    let onAnswer: (Int) -> Void

    var body: some View {
        FeedPaperSheet(insets: insets, onDoubleTap: onDoubleTap) {
            if let check = item.quickCheck {
                content(check)
            }
        }
    }

    private func content(_ check: FeedQuickCheck) -> some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            FeedPracticeHead(kind: FeedCardFamily.kicker(for: item))
            Spacer(minLength: Space.md)
            prompt(check)
            Spacer(minLength: Space.md)
            FeedPracticeOptions(options: check.options, chosen: chosen,
                                correctIndex: check.correctIndex, onAnswer: onAnswer)
            result(check)
        }
    }

    private func prompt(_ check: FeedQuickCheck) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            FeedPracticeInstruction(text: "What does this mean?")
            Text(check.french)
                .kitDisplay(Layout.displaySize(for: check.french))
                .foregroundStyle(Theme.kitInk)
                .lineLimit(2)
                .minimumScaleFactor(0.6)
            if let why = item.why {
                Text(why)
                    .kitSans(14)
                    .foregroundStyle(Theme.kitSoft)
            }
        }
    }

    @ViewBuilder
    private func result(_ check: FeedQuickCheck) -> some View {
        if let chosen, check.options.indices.contains(check.correctIndex) {
            if check.isCorrect(chosen) {
                FeedPracticeFeedback(label: "That's it. Nicely remembered.", isCorrect: true,
                                     answer: check.options[check.correctIndex])
            } else {
                FeedPracticeFeedback(label: "It means", isCorrect: false,
                                     answer: check.options[check.correctIndex])
            }
        }
    }
}
