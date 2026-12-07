//
//  LessonIntroStage.swift
//  FluentFrenchIOS
//
//  The lesson's first screen (what you'll practice, why, your best so far, what
//  passing it means) and the cancellable "crafting your lesson" wait (C9). Story
//  style since the redesign: the title anchored high, the word preview as the
//  glass card in the middle, the orange "Start" capsule at the bottom.
//

import SwiftUI

struct LessonIntroStage: View {
    let model: LessonViewModel
    let onClose: () -> Void
    @Environment(AppStore.self) private var store

    private enum Layout {
        /// Words listed in the preview card before "+ N more".
        static let previewCount = 5
        /// The glass badge beside the title.
        static let badge: CGFloat = 56
    }

    var body: some View {
        VStack(spacing: 0) {
            LessonTopBar(onClose: onClose)
            ScrollView {
                VStack(alignment: .leading, spacing: Space.lg) {
                    titleBlock
                    headlineChip
                    categoryPills
                    wordPreview
                    passNote
                    bestCard
                }
                .padding(.horizontal, LessonLayout.gutter)
                .padding(.top, Space.lg)
                .padding(.bottom, Space.lg)
            }
            .scrollIndicators(.hidden)

            LessonPrimaryButton(title: startTitle) {
                guard !model.gaps.isEmpty else { onClose(); return }
                Haptics.select()
                model.begin(store: store)
            }
            .padding(.horizontal, LessonLayout.gutter)
            .padding(.bottom, Space.lg)
            .padding(.top, Space.sm)
        }
    }

    private var subtitle: String {
        LessonCopy.introSubtitle(itemCount: model.gaps.filter { !$0.isProbe }.count, isCapstone: model.isCapstone)
    }

    private var startTitle: String {
        if model.gaps.isEmpty { return "Nothing to practice" }
        return model.isCapstone ? "Begin capstone" : "Start"
    }

    // MARK: Pieces

    private var titleBlock: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Image(systemName: model.isCapstone ? "flag.checkered" : "graduationcap.fill")
                .scaledFont(24, weight: .semibold)
                .foregroundStyle(Theme.primaryText)
                .frame(width: Layout.badge, height: Layout.badge)
                .glassSurface(in: Circle(), tint: Theme.primary.opacity(0.35))
                .accessibilityHidden(true)
            Text(model.isCapstone ? "Capstone check" : "Ready to practice?")
                .scaledFont(LessonLayout.title, weight: .bold)
                .tracking(-0.5)
                .foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            Text(subtitle)
                .scaledFont(16)
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    @ViewBuilder
    private var headlineChip: some View {
        if !model.lesson.headline.isEmpty {
            HStack(alignment: .top, spacing: Space.sm) {
                Image(systemName: "sparkles")
                    .scaledFont(15, weight: .bold)
                    .foregroundStyle(Theme.secondary)
                    .accessibilityHidden(true)
                Text(model.lesson.headline)
                    .scaledFont(15, weight: .semibold)
                    .foregroundStyle(Theme.text)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
            }
            .padding(Space.md)
            .frame(maxWidth: .infinity, alignment: .leading)
            .glassSurface(in: RoundedRectangle(cornerRadius: LessonLayout.rowRadius, style: .continuous),
                          tint: Theme.secondary.opacity(0.4))
        }
    }

    private var categoryPills: some View {
        let categories = Array(Set(model.gaps.map { $0.category })).sorted { $0.label < $1.label }
        return FlowLayout(spacing: 8, lineSpacing: 8) {
            ForEach(categories, id: \.self) { category in
                Pill(text: category.label, color: category.color, filled: true)
            }
        }
    }

    private var previewGaps: [GapItem] { model.gaps.filter { !$0.isProbe } }

    private var wordPreview: some View {
        let shown = previewGaps
        return VStack(alignment: .leading, spacing: Space.md) {
            LessonSectionLabel(text: "In this lesson")
            ForEach(shown.prefix(Layout.previewCount)) { gap in
                previewRow(gap)
            }
            if shown.count > Layout.previewCount {
                Text("+ \(shown.count - Layout.previewCount) more")
                    .scaledFont(14, weight: .medium)
                    .foregroundStyle(Theme.textSecondary)
            }
        }
        .lessonCard()
    }

    private func previewRow(_ gap: GapItem) -> some View {
        HStack(alignment: .center, spacing: Space.md) {
            Capsule()
                .fill(gap.category.color)
                .frame(width: 4)
                .frame(minHeight: 28)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(gap.frenchWord)
                    .scaledFont(LessonLayout.frenchLine, weight: .bold)
                    .foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
                // The meaning only for items this lesson may TEACH. A check-in
                // or an interleaved review is asked on its meaning minutes
                // later, so printing it here hands over the answer — the same
                // rule the word cards and the concept blocks follow.
                if model.mayShowMeaning(for: gap) {
                    Text(gap.englishTranslation)
                        .scaledFont(14)
                        .foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Spacer(minLength: 0)
        }
        .fixedSize(horizontal: false, vertical: true)
        .accessibilityElement(children: .combine)
    }

    /// Pass 2: no hearts. Where the hearts rule was, the note says what passing
    /// this lesson means for the level (`LessonLevelMoment.introNote`).
    private var passNoteText: String {
        let target = model.session.targetConceptId
        return LessonLevelMoment.introNote(isCapstone: model.isCapstone,
                                           targetName: store.concept(target)?.name,
                                           alreadyPassed: target.map { store.hasPassedFullLesson($0) } ?? false)
    }

    private var passNote: some View {
        HStack(spacing: Space.md) {
            Image(systemName: model.isCapstone ? "flag.checkered" : "arrow.up.circle.fill")
                .scaledFont(17)
                .foregroundStyle(model.isCapstone ? Theme.secondary : Theme.primaryText)
                .accessibilityHidden(true)
            Text(passNoteText)
                .scaledFont(14)
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .padding(Space.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: LessonLayout.rowRadius, style: .continuous))
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private var bestCard: some View {
        if let best = store.personalBest(for: model.bestKind) {
            HStack(spacing: Space.md) {
                Image(systemName: "trophy.fill")
                    .scaledFont(20)
                    .foregroundStyle(Theme.warningText)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 1) {
                    Text("Beat your best")
                        .scaledFont(15, weight: .bold)
                        .foregroundStyle(Theme.text)
                    Text(LessonCopy.personalBestLine(accuracyPercent: Int((best.accuracy * 100).rounded()), bestRun: best.streak))
                        .scaledFont(13)
                        .foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 0)
            }
            .padding(Space.lg)
            .frame(maxWidth: .infinity, alignment: .leading)
            .glassSurface(in: RoundedRectangle(cornerRadius: LessonLayout.rowRadius, style: .continuous),
                          tint: Theme.warning.opacity(0.3))
            .accessibilityElement(children: .combine)
        }
    }
}

// MARK: - Generating (C9)

struct LessonGeneratingStage: View {
    let model: LessonViewModel
    let onClose: () -> Void
    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private enum Layout {
        /// The glass disc holding the sparkles.
        static let disc: CGFloat = 92
    }

    var body: some View {
        VStack(spacing: 0) {
            LessonTopBar(onClose: onClose)
            Spacer(minLength: Space.lg)
            card
                .padding(.horizontal, LessonLayout.gutter)
            Spacer(minLength: Space.lg)
            LessonSecondaryButton(title: "Start with the built-in questions", systemImage: "forward.fill") {
                Haptics.select()
                model.skipGeneration(store: store)
            }
            .padding(.horizontal, LessonLayout.gutter)
            .padding(.bottom, Space.lg)
        }
    }

    private var card: some View {
        VStack(spacing: Space.lg) {
            Image(systemName: "sparkles")
                .scaledFont(34, weight: .semibold)
                .foregroundStyle(.white)
                .symbolEffect(.variableColor.iterative, options: .repeating, isActive: !reduceMotion)
                .frame(width: Layout.disc, height: Layout.disc)
                .glassSurface(in: Circle(), tint: Theme.primary.opacity(0.5))
                .accessibilityHidden(true)
            Text("Crafting your lesson…")
                .scaledFont(28, weight: .bold)
                .foregroundStyle(Theme.text)
                .multilineTextAlignment(.center)
            Text("Writing fresh questions for your \(model.gaps.count) item\(model.gaps.count == 1 ? "" : "s") at level \(store.learnerLevel.rawValue). This takes a few seconds at most.")
                .scaledFont(16)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            ProgressView()
                .tint(Theme.primary)
                .accessibilityLabel("Generating questions")
        }
        .frame(maxWidth: .infinity)
        .lessonCard(padding: Space.xxl)
    }
}
