//
//  LessonTeachingStage.swift
//  FluentFrenchIOS
//
//  "Learn before you practice": content v2 skill cards (rule, examples with
//  notes, contrast pairs, common mistake — C17 / B15) followed by word cards.
//  The AI question prefetch starts as soon as this stage appears (C9).
//
//  Story style since the redesign: one big glass card at a time, segments
//  across the top for the cards, "Next" and "Start practice" at the bottom.
//  The French is the headline of each card, the English sits under it, and the
//  rest of the card is filled with what the content already holds (the example
//  in context, the rule, a tip), so no card is a word floating in emptiness.
//

import Foundation
import SwiftUI

struct LessonTeachingStage: View {
    let model: LessonViewModel
    let onClose: () -> Void
    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// The card on screen: skill cards first, then word cards.
    @State private var page = 0

    private var blockCount: Int { model.conceptBlocks.count }
    private var cardCount: Int { blockCount + model.teachingGaps.count }
    private var isLastCard: Bool { page >= cardCount - 1 }

    var body: some View {
        VStack(spacing: 0) {
            LessonTopBar(steps: LessonSteps(count: cardCount, current: min(page, max(cardCount - 1, 0)), fill: 1),
                         onClose: onClose) {
                GlassPill {
                    Image(systemName: "book.fill").foregroundStyle(Theme.primaryText).accessibilityHidden(true)
                    Text("Learn")
                }
            }
            Text("Learn before you practice")
                .scaledFont(15, weight: .semibold)
                .foregroundStyle(Theme.textSecondary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, LessonLayout.gutter)
                .padding(.top, Space.md)
                .accessibilityAddTraits(.isHeader)
            cards
            bottomBar
        }
        .task {
            model.startPrefetch(store: store)
            model.loadConceptExplanations()
        }
    }

    private var cards: some View {
        TabView(selection: $page) {
            ForEach(Array(model.conceptBlocks.enumerated()), id: \.element.id) { index, block in
                LessonSkillCard(block: block, fallbackExplanation: model.conceptExplanations[block.id])
                    .tag(index)
            }
            ForEach(Array(model.teachingGaps.enumerated()), id: \.element.id) { index, gap in
                LessonWordCard(gap: gap)
                    .tag(blockCount + index)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
    }

    private var bottomBar: some View {
        HStack(spacing: Space.md) {
            if !isLastCard {
                Button {
                    Haptics.tap()
                    withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
                        page = min(page + 1, cardCount - 1)
                    }
                } label: {
                    HStack(spacing: 6) {
                        Text("Next")
                        Image(systemName: "chevron.right").accessibilityHidden(true)
                    }
                }
                .buttonStyle(.okiriGlass)
                .accessibilityHint("Shows the next card")
            }
            LessonPrimaryButton(title: "Start practice") {
                Haptics.select()
                model.startPractice(store: store)
            }
        }
        .padding(.horizontal, LessonLayout.gutter)
        .padding(.top, Space.sm)
        .padding(.bottom, Space.lg)
    }
}

// MARK: - Card page

/// One teaching page: the glass card fills the page it is on (so a short card
/// is still a full story card, not a small box in an empty screen) and scrolls
/// when its content is taller than the page.
struct LessonCardPage<Card: View>: View {
    @ViewBuilder var card: (_ minHeight: CGFloat) -> Card

    var body: some View {
        GeometryReader { geo in
            ScrollView {
                card(max(geo.size.height, 0))
            }
            .scrollIndicators(.hidden)
        }
        .padding(.horizontal, LessonLayout.gutter)
        .padding(.vertical, Space.md)
    }
}

// MARK: - Skill card (C17 / B15)

struct LessonSkillCard: View {
    let block: ConceptBlock
    /// An AI summary, used only when the content has no `teaching` block.
    var fallbackExplanation: String? = nil

    var body: some View {
        LessonCardPage { minHeight in
            content.lessonCard(minHeight: minHeight)
        }
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            tags
            if block.isStalled {
                HStack(spacing: 6) {
                    Image(systemName: "arrow.counterclockwise")
                        .scaledFont(14, weight: .bold)
                        .accessibilityHidden(true)
                    Text("Let's look at this again").scaledFont(15, weight: .semibold)
                }
                .foregroundStyle(Theme.warningText)
            }
            Text(block.concept.name)
                .scaledFont(28, weight: .bold)
                .tracking(-0.4)
                .foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)

            if let teaching = block.teaching {
                teachingContent(teaching)
            } else {
                Text(fallbackExplanation ?? block.explanation)
                    .scaledFont(18)
                    .foregroundStyle(Theme.text.opacity(0.9))
                    .fixedSize(horizontal: false, vertical: true)
            }

            if let example = block.example {
                workedExample(example)
            }
            if let reason = block.reason {
                LessonReasonLine(text: reason)
            }
        }
    }

    private var tags: some View {
        HStack(spacing: 8) {
            Pill(text: "Skill", color: Theme.secondary, filled: true)
            Pill(text: block.concept.category.label, color: block.concept.category.color)
            Pill(text: block.concept.cefrLevel.rawValue, color: Theme.textSecondary)
            Spacer(minLength: 0)
        }
    }

    @ViewBuilder
    private func teachingContent(_ teaching: FoundationTeachingContent) -> some View {
        Text(teaching.rule)
            .scaledFont(18)
            .foregroundStyle(Theme.text.opacity(0.9))
            .fixedSize(horizontal: false, vertical: true)
        if !teaching.examples.isEmpty {
            examples("Examples", teaching.examples, fill: Theme.secondary.opacity(0.16))
        }
        if !teaching.contrast.isEmpty {
            examples("Compare", teaching.contrast, fill: Theme.primary.opacity(0.14))
        }
        if let mistake = teaching.commonMistake?.trimmingCharacters(in: .whitespacesAndNewlines), !mistake.isEmpty {
            LessonTipChip(systemImage: "exclamationmark.triangle.fill", title: "Common mistake", text: mistake)
        }
    }

    private func examples(_ title: String, _ items: [FoundationExampleContent], fill: Color) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            LessonSectionLabel(text: title)
            ForEach(Array(items.enumerated()), id: \.offset) { _, item in
                exampleLine(item)
            }
        }
        .lessonPanel(fill: fill)
    }

    private func exampleLine(_ item: FoundationExampleContent) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text(item.fr)
                    .scaledFont(LessonLayout.frenchLine, weight: .bold)
                    .foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
                SpeakButton(text: item.fr, size: 28)
            }
            Text(item.en)
                .scaledFont(15)
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
            if let note = item.note?.trimmingCharacters(in: .whitespacesAndNewlines), !note.isEmpty {
                Text(note)
                    .scaledFont(13)
                    .italic()
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    /// The concept's own worked example from the learner's gaps, key part emphasised.
    private func workedExample(_ example: GapItem) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 8) {
                LessonSectionLabel(text: "From your items", color: Theme.secondary)
                Spacer(minLength: 0)
                SpeakButton(text: example.exampleSentence.isEmpty ? example.frenchWord : example.exampleSentence, size: 30)
            }
            if example.exampleSentence.isEmpty {
                Text(example.frenchWord)
                    .scaledFont(22, weight: .bold)
                    .foregroundStyle(Theme.primaryText)
                Text(example.englishTranslation)
                    .scaledFont(15)
                    .foregroundStyle(Theme.textSecondary)
            } else {
                LessonHighlightedText(sentence: example.exampleSentence, gap: example, size: 19)
                if !example.exampleTranslation.isEmpty {
                    Text(example.exampleTranslation)
                        .scaledFont(15)
                        .foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .lessonPanel()
    }
}

// MARK: - Word card

struct LessonWordCard: View {
    let gap: GapItem

    private var grammarTags: [String] {
        [gap.partOfSpeech, gap.gender, gap.article, gap.register].compactMap { $0 }.filter { !$0.isEmpty }
    }

    var body: some View {
        LessonCardPage { minHeight in
            content.lessonCard(minHeight: minHeight)
        }
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            tags
            headword
            meaning
            if !gap.explanation.isEmpty {
                LessonTipChip(text: gap.explanation)
            }
            if !gap.exampleSentence.isEmpty {
                exampleInContext
            }
            relatedWords
        }
    }

    private var tags: some View {
        HStack(spacing: 8) {
            Pill(text: gap.category.label, color: gap.category.color, filled: true)
            if let level = gap.cefrLevel { Pill(text: level.rawValue, color: Theme.textSecondary) }
            if gap.isNew { Pill(text: "New", color: Theme.secondary) }
            Spacer(minLength: 0)
        }
    }

    /// The French, big, with how it sounds and the "Hear it" capsule under it.
    private var headword: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(gap.frenchWord)
                .scaledFont(LessonLayout.frenchHero, weight: .bold)
                .tracking(-0.5)
                .foregroundStyle(Theme.primaryText)
                .fixedSize(horizontal: false, vertical: true)
            if let pronunciation = gap.pronunciation, !pronunciation.isEmpty {
                Text(pronunciation)
                    .scaledFont(15)
                    .italic()
                    .foregroundStyle(Theme.textSecondary)
            }
            if !grammarTags.isEmpty {
                FlowLayout(spacing: 6, lineSpacing: 6) {
                    ForEach(grammarTags, id: \.self) { tag in
                        GrammarChip(text: tag, accent: Theme.primaryText)
                    }
                }
            }
            if let base = gap.baseForm, !base.isEmpty {
                HStack(spacing: 5) {
                    Text("Base form:").scaledFont(14, weight: .semibold).foregroundStyle(Theme.textSecondary)
                    Text(base).scaledFont(14, weight: .bold).foregroundStyle(Theme.text)
                }
                .accessibilityElement(children: .combine)
            }
            HStack {
                LessonHearItButton(text: gap.frenchWord)
                Spacer(minLength: 0)
            }
        }
    }

    private var meaning: some View {
        Text(gap.englishTranslation)
            .scaledFont(22, weight: .semibold)
            .foregroundStyle(Theme.text)
            .fixedSize(horizontal: false, vertical: true)
    }

    /// The word in context: the example sentence, the word emphasised, and its translation.
    private var exampleInContext: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 8) {
                LessonSectionLabel(text: "In context", color: Theme.secondary)
                Spacer(minLength: 0)
                SpeakButton(text: gap.exampleSentence, size: 30)
            }
            LessonHighlightedText(sentence: gap.exampleSentence, gap: gap, size: 19)
            if !gap.exampleTranslation.isEmpty {
                Text(gap.exampleTranslation)
                    .scaledFont(15)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .lessonPanel(fill: Theme.secondary.opacity(0.16))
    }

    @ViewBuilder
    private var relatedWords: some View {
        if let related = gap.relatedWords, !related.isEmpty {
            VStack(alignment: .leading, spacing: 6) {
                LessonSectionLabel(text: "Related words")
                FlowLayout(spacing: 6, lineSpacing: 6) {
                    ForEach(related, id: \.self) { word in
                        Text(word)
                            .scaledFont(14, weight: .medium)
                            .foregroundStyle(Theme.primaryText)
                            .padding(.horizontal, 12).padding(.vertical, 6)
                            .glassSurface(in: Capsule())
                    }
                }
            }
        }
    }
}
