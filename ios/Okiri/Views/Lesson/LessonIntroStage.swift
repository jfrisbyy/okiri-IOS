//
//  LessonIntroStage.swift
//  Okiri
//
//  The lesson's first screen (what you'll practice, why, your best so far, what
//  passing it means) and the cancellable "crafting your lesson" wait (C9). On
//  the kit's paper: a teal outline mark, the serif title, the word preview as
//  serif lines between hairlines, and the filled teal "Start" at the bottom.
//

import SwiftUI

struct LessonIntroStage: View {
    let model: LessonViewModel
    let onClose: () -> Void
    @Environment(AppStore.self) private var store

    private enum Layout {
        /// Words listed in the preview card before "+ N more".
        static let previewCount = 5
        /// The teal outline mark over the title, and its glyph.
        static let badge: CGFloat = 48
        static let badgeGlyph: CGFloat = 20
        /// The teal bar at the leading edge of a preview line.
        static let previewBar: CGFloat = 2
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
            LessonOutlineMark(systemImage: model.isCapstone ? "flag.checkered" : "graduationcap",
                              size: Layout.badge, glyph: Layout.badgeGlyph)
            Text(model.isCapstone ? "Capstone check" : "Ready to practice?")
                .kitDisplay(LessonLayout.title)
                .foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            Text(subtitle)
                .kitSans(16)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    /// The lesson's own headline ("Reviewing: …") as a mint note.
    @ViewBuilder
    private var headlineChip: some View {
        if !model.lesson.headline.isEmpty {
            HStack(alignment: .top, spacing: Space.sm) {
                Image(systemName: "sparkles")
                    .kitSans(15, weight: .semibold)
                    .foregroundStyle(Theme.kitTeal)
                    .accessibilityHidden(true)
                Text(model.lesson.headline)
                    .kitSans(15, weight: .medium)
                    .foregroundStyle(Theme.kitInk)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
            }
            .lessonPanel(fill: Theme.kitMint, padding: Space.md)
        }
    }

    private var categoryPills: some View {
        let categories = Array(Set(model.gaps.map { $0.category })).sorted { $0.label < $1.label }
        return FlowLayout(spacing: 8, lineSpacing: 8) {
            ForEach(categories, id: \.self) { category in
                LessonKitPill(text: category.label, dot: category.lessonKitTone)
            }
        }
    }

    private var previewGaps: [GapItem] { model.gaps.filter { !$0.isProbe } }

    private var wordPreview: some View {
        let shown = previewGaps
        return VStack(alignment: .leading, spacing: 0) {
            LessonSectionLabel(text: "In this lesson")
                .padding(.bottom, Space.sm)
            ForEach(shown.prefix(Layout.previewCount)) { gap in
                VStack(spacing: 0) {
                    KitRule()
                    previewRow(gap)
                        .padding(.vertical, Space.md)
                }
            }
            KitRule()
            if shown.count > Layout.previewCount {
                Text("+ \(shown.count - Layout.previewCount) more")
                    .kitSans(14, weight: .medium)
                    .foregroundStyle(Theme.kitSoft)
                    .padding(.top, Space.sm)
            }
        }
    }

    private func previewRow(_ gap: GapItem) -> some View {
        HStack(alignment: .center, spacing: Space.md) {
            Rectangle()
                .fill(Theme.kitTeal)
                .frame(width: Layout.previewBar)
                .frame(minHeight: 28)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(gap.frenchWord)
                    .kitDisplay(LessonLayout.frenchLine)
                    .foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
                // The meaning only for items this lesson may TEACH. A check-in
                // or an interleaved review is asked on its meaning minutes
                // later, so printing it here hands over the answer — the same
                // rule the word cards and the concept blocks follow.
                if model.mayShowMeaning(for: gap) {
                    Text(gap.englishTranslation)
                        .kitSans(14)
                        .foregroundStyle(Theme.kitSoft)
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

    /// The reassurance note, on sand.
    private var passNote: some View {
        HStack(spacing: Space.md) {
            Image(systemName: model.isCapstone ? "flag.checkered" : "arrow.up.circle")
                .kitSans(17)
                .foregroundStyle(Theme.kitAmberText)
                .accessibilityHidden(true)
            Text(passNoteText)
                .kitSans(14)
                .foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .lessonPanel(fill: Theme.kitSand, padding: Space.md)
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private var bestCard: some View {
        if let best = store.personalBest(for: model.bestKind) {
            HStack(spacing: Space.md) {
                Image(systemName: "trophy")
                    .kitSans(20)
                    .foregroundStyle(Theme.kitAmber)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 1) {
                    Text("Beat your best")
                        .kitDisplay(18)
                        .foregroundStyle(Theme.kitInk)
                    Text(LessonCopy.personalBestLine(accuracyPercent: Int((best.accuracy * 100).rounded()), bestRun: best.streak))
                        .kitSans(13)
                        .foregroundStyle(Theme.kitSoft)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 0)
            }
            .lessonCard(padding: Space.lg)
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
        /// The teal outline circle holding the sparkles, and its glyph.
        static let disc: CGFloat = 84
        static let discGlyph: CGFloat = 30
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
                .font(.system(size: Layout.discGlyph, weight: .semibold))
                .foregroundStyle(Theme.kitTeal)
                .symbolEffect(.variableColor.iterative, options: .repeating, isActive: !reduceMotion)
                .frame(width: Layout.disc, height: Layout.disc)
                .overlay(Circle().strokeBorder(Theme.kitTeal, lineWidth: LessonLayout.markLine))
                .accessibilityHidden(true)
            Text("Crafting your lesson…")
                .kitDisplay(30)
                .foregroundStyle(Theme.kitInk)
                .multilineTextAlignment(.center)
            Text("Writing fresh questions for your \(model.gaps.count) item\(model.gaps.count == 1 ? "" : "s") at level \(store.learnerLevel.rawValue). This takes a few seconds at most.")
                .kitSans(16)
                .foregroundStyle(Theme.kitSoft)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            ProgressView()
                .tint(Theme.kitTeal)
                .accessibilityLabel("Generating questions")
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Space.xl)
    }
}
