//
//  RetentionView.swift
//  FluentFrenchIOS
//
//  Full retention breakdown with tabs for At risk / Fading / Fresh / New /
//  Mastered. Buckets come from `store.retention` (probes excluded); "New" lists
//  never-reviewed gaps (B4) — nothing to review, they are taught in lessons;
//  "Mastered" keeps its due-check button (B3). An empty review shows the
//  selector's headline instead of a dead tap (C23). Review itself is the
//  existing scoped lesson (`LessonPipeline` → `LessonView`), which runs
//  story-style; this screen is restyled in place to the dark glass system.
//

import Foundation
import SwiftUI

private enum Layout {
    static let gutter: CGFloat = 20
    static let rowRadius: CGFloat = 18
    static let cardRadius: CGFloat = 22
    static let chipHorizontal: CGFloat = 16
    static let dot: CGFloat = 10
}

struct RetentionView: View {
    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var tab: Tab = .atRisk
    @State private var scopedLesson: AssembledLesson? = nil
    /// The selector's headline when "Review these now" had nothing to offer.
    @State private var emptyHeadline: String? = nil

    enum Tab: String, CaseIterable, Identifiable {
        case atRisk = "At risk", fading = "Fading", fresh = "Fresh", new = "New", mastered = "Mastered"
        var id: String { rawValue }

        /// The selection scope this tab declares when the learner taps "Review these now".
        var bucket: RetentionBucket {
            switch self {
            case .atRisk: return .atRisk
            case .fading: return .fading
            case .fresh: return .fresh
            case .new: return .new
            case .mastered: return .mastered
            }
        }
    }

    private func bucketItems(_ t: Tab, in b: AppStore.RetentionBuckets) -> [GapItem] {
        switch t {
        case .atRisk: return b.atRisk
        case .fading: return b.fading
        case .fresh: return b.fresh
        case .new: return b.new.sorted { $0.nextReviewAt < $1.nextReviewAt }
        case .mastered: return b.mastered
        }
    }

    /// The tab's colour for fills and dots.
    private var tint: Color {
        switch tab {
        case .atRisk: return Theme.error
        case .fading: return Theme.warning
        case .fresh: return Theme.success
        case .new: return Theme.primary
        case .mastered: return Theme.secondary
        }
    }

    /// The tab's colour for text on the dark ground (AA-safe).
    private var tintText: Color {
        switch tab {
        case .atRisk: return Theme.errorText
        case .fading: return Theme.warningText
        case .fresh: return Theme.successText
        case .new: return Theme.primaryText
        case .mastered: return Theme.secondary
        }
    }

    /// Why a tab is empty — honest, per bucket.
    private var emptyCopy: String {
        switch tab {
        case .atRisk: return "Nothing is slipping right now."
        case .fading: return "Nothing is fading right now."
        case .fresh: return "No fresh recalls yet — review something and it lands here."
        case .new: return "No new cards waiting. Lessons and captures add them."
        case .mastered: return "Nothing mastered yet — \(Tuning.gapMasteryStreak) correct in a row earns the badge."
        }
    }

    var body: some View {
        // `store.retention` walks every gap, so the whole screen — the five tab
        // counts and the visible list — is derived from ONE bucketing per render.
        let buckets = store.retention
        let items = bucketItems(tab, in: buckets)
        return ScrollView {
            VStack(spacing: Space.lg) {
                tabChips(buckets)
                if items.isEmpty {
                    emptyState
                } else {
                    // Lazy: on day one "New" is every seeded Foundation card, and a
                    // plain VStack would build all of them before the screen appears.
                    LazyVStack(spacing: Space.sm) {
                        ForEach(items) { gap in
                            retentionRow(gap)
                        }
                    }
                    .padding(.horizontal, Layout.gutter)
                    tabFooter
                }
            }
            .padding(.vertical, Space.lg)
        }
        .scrollIndicators(.hidden)
        .background(AuraBackground())
        .navigationTitle("Retention").navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(item: $scopedLesson) { lesson in
            LessonView(gaps: lesson.gaps, assembled: lesson)
        }
        .alert("Nothing to review", isPresented: Binding(
            get: { emptyHeadline != nil },
            set: { if !$0 { emptyHeadline = nil } }
        )) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(emptyHeadline ?? "")
        }
    }

    // MARK: Tabs

    private func tabChips(_ buckets: AppStore.RetentionBuckets) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Space.sm) {
                ForEach(Tab.allCases) { t in
                    tabChip(t, count: bucketItems(t, in: buckets).count)
                }
            }
            .padding(.horizontal, Layout.gutter)
            .padding(.vertical, 2)
        }
    }

    @ViewBuilder
    private func tabChipLabel(_ t: Tab, count: Int) -> some View {
        let active = tab == t
        let label = HStack(spacing: 6) {
            Text(t.rawValue).scaledFont(15, weight: .semibold)
            Text("\(count)").scaledFont(13, weight: .bold)
                .foregroundStyle(active ? .white.opacity(0.85) : Theme.textSecondary)
        }
        .foregroundStyle(active ? .white : Theme.text)
        .padding(.horizontal, Layout.chipHorizontal)
        .frame(minHeight: Theme.minimumHitTarget)
        if active {
            label.background(Capsule().fill(Theme.primary))
        } else {
            label.glassSurface(in: Capsule(), interactive: true)
        }
    }

    private func tabChip(_ t: Tab, count: Int) -> some View {
        Button {
            withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { tab = t }
        } label: {
            tabChipLabel(t, count: count)
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(t.rawValue), \(count) word\(count == 1 ? "" : "s")")
        .accessibilityHint("Shows the words in this group")
        .accessibilityAddTraits(tab == t ? [.isSelected, .isButton] : .isButton)
    }

    // MARK: Empty + footer

    private var emptyState: some View {
        VStack(spacing: Space.md) {
            Image(systemName: "checkmark.seal")
                .font(.system(size: 26, weight: .semibold))
                .foregroundStyle(tintText)
                .frame(width: 60, height: 60)
                .glassSurface(in: Circle())
                .accessibilityHidden(true)
            Text(emptyCopy).scaledFont(16).foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, 32).padding(.vertical, 40)
    }

    @ViewBuilder
    private var tabFooter: some View {
        switch tab {
        case .atRisk, .fading:
            reviewNowButton
        case .new:
            // Never-reviewed cards are taught by lessons, not drilled here (B4).
            footnote("New cards are taught in your lessons — the first \(Tuning.foundationSeedBatch) or so come due each day.")
        case .mastered:
            // Mastery is a badge, not retirement (B3): the schedule can
            // still want a check, and only those items are reviewed.
            let dueCount = store.dueMasteredGaps(at: Date()).count
            if dueCount > 0 {
                footnote("\(dueCount) due for a check — mastered words stay on the schedule.")
                reviewNowButton
            } else {
                footnote("None due for a check right now — mastered words stay on the schedule.")
            }
        case .fresh:
            EmptyView()
        }
    }

    private func footnote(_ text: String) -> some View {
        Text(text)
            .scaledFont(14).foregroundStyle(Theme.textSecondary)
            .multilineTextAlignment(.center)
            .fixedSize(horizontal: false, vertical: true)
            .padding(.horizontal, Layout.gutter)
    }

    private var reviewNowButton: some View {
        Button {
            Haptics.select()
            switch LessonPipeline(store: store).outcome(for: .retention(tab.bucket)) {
            case .lesson(let lesson): scopedLesson = lesson
            case .empty(let headline): emptyHeadline = headline
            }
        } label: {
            Label("Review these now", systemImage: "play.fill")
        }
        .buttonStyle(.okiriPrimary)
        .accessibilityHint("Starts a review of the \(tab.rawValue.lowercased()) words")
        .padding(.horizontal, Layout.gutter)
    }

    // MARK: Rows

    private func retentionRow(_ gap: GapItem) -> some View {
        let r = Int((gap.retrievability * 100).rounded())
        let pending = gap.needsTranslation || gap.englishTranslation.isEmpty
        return HStack(spacing: Space.md) {
            Circle().fill(gap.category.color).frame(width: Layout.dot, height: Layout.dot)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(gap.frenchWord).scaledFont(17, weight: .semibold).foregroundStyle(Theme.text)
                // A capture whose meaning has not arrived yet shows the same
                // pending pill as the deck rather than an empty line.
                if pending {
                    Pill(text: "Translation pending", color: Theme.warning)
                } else {
                    Text(gap.englishTranslation).scaledFont(14).foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Spacer()
            if tab == .new {
                Text("new").scaledFont(13, weight: .semibold).foregroundStyle(tintText)
            } else {
                ProgressRing(fraction: gap.retrievability, lineWidth: 4, color: tint) {
                    Text("\(r)").scaledFont(12, weight: .bold).foregroundStyle(Theme.text)
                }
                .frame(width: 40, height: 40)
                .accessibilityHidden(true)
            }
        }
        .padding(.horizontal, Space.lg)
        .padding(.vertical, Space.md)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Layout.rowRadius, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: Layout.rowRadius, style: .continuous)
            .stroke(Theme.border, lineWidth: 0.5))
        .accessibilityElement(children: .combine)
        .accessibilityLabel(pending ? "\(gap.frenchWord), translation pending"
                                    : "\(gap.frenchWord), \(gap.englishTranslation)")
        .accessibilityValue(tab == .new ? "Not reviewed yet" : "\(r) percent recall")
    }
}

// MARK: - Error patterns list

struct ErrorPatternsView: View {
    @Environment(AppStore.self) private var store

    var body: some View {
        ScrollView {
            VStack(spacing: Space.md) {
                if store.errorPatterns.isEmpty {
                    Text("No mistake patterns yet.").scaledFont(16).foregroundStyle(Theme.textSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.vertical, 40)
                } else {
                    ForEach(store.errorPatterns) { pattern in
                        NavigationLink { ErrorPatternDetailView(pattern: pattern) } label: {
                            ErrorPatternCard(pattern: pattern)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(Layout.gutter)
        }
        .scrollIndicators(.hidden)
        .background(AuraBackground())
        .navigationTitle("Error patterns").navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Error pattern detail

struct ErrorPatternDetailView: View {
    @Environment(AppStore.self) private var store
    let pattern: AppStore.ErrorPattern
    @State private var scopedLesson: AssembledLesson? = nil
    @State private var emptyHeadline: String? = nil

    /// What the record shows — counts only, never a diagnosis it cannot defend (firstrun-10-4).
    private var summary: String {
        HomeCopy.errorPatternSummary(patternId: pattern.id, label: pattern.conceptLabel, count: pattern.count)
    }

    /// The concept's authored common mistake, when it has one (firstrun-10-4).
    private var commonMistake: String? {
        HomeCopy.errorPatternCommonMistake(patternId: pattern.id) { FoundationContentLoader.teaching(for: $0) }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.xl) {
                headline
                seenCard
                mistakesList
            }
            .padding(Layout.gutter)
        }
        .scrollIndicators(.hidden)
        .background(AuraBackground())
        .navigationTitle("Pattern").navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) { practiceButton }
        .fullScreenCover(item: $scopedLesson) { lesson in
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

    private var headline: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Pill(text: pattern.category.label, color: pattern.category.color)
            Text(pattern.headline)
                .tracking(-0.4)
                .scaledFont(26, weight: .bold).foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
        }
    }

    private var seenCard: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text("What we've seen").scaledFont(13, weight: .semibold).foregroundStyle(Theme.textSecondary)
            Text(summary).scaledFont(16).foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
            if let commonMistake {
                Text("A common mistake with this skill").scaledFont(13, weight: .semibold)
                    .foregroundStyle(Theme.textSecondary)
                    .padding(.top, Space.sm)
                Text(commonMistake).scaledFont(16).foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Space.lg)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        .accessibilityElement(children: .combine)
    }

    private var mistakesList: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            SectionHeader(title: "Your mistakes")
            ForEach(pattern.records) { record in
                mistakeRow(record)
            }
        }
    }

    private func mistakeRow(_ record: ErrorRecord) -> some View {
        let spoken: String = record.frenchWord.isEmpty
            ? "You wrote \(record.userAnswer). The answer is \(record.correctAnswer)."
            : "\(record.frenchWord). You wrote \(record.userAnswer). The answer is \(record.correctAnswer)."
        return HStack(spacing: Space.md) {
            VStack(alignment: .leading, spacing: 3) {
                // Without the word itself a row is unreadable: two
                // meanings with nothing to attach them to.
                if !record.frenchWord.isEmpty {
                    Text(record.frenchWord).scaledFont(16, weight: .bold).foregroundStyle(Theme.text)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Text(record.userAnswer).scaledFont(15).strikethrough().foregroundStyle(Theme.errorText)
                    .fixedSize(horizontal: false, vertical: true)
                Text(record.correctAnswer).scaledFont(15, weight: .semibold).foregroundStyle(Theme.successText)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer()
            Text(relativeDate(record.occurredAt)).scaledFont(12).foregroundStyle(Theme.textSecondary)
        }
        .padding(Space.md)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Layout.rowRadius, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: Layout.rowRadius, style: .continuous)
            .stroke(Theme.border, lineWidth: 0.5))
        // Struck-through red vs green is the only visual cue for
        // which answer was wrong, so VoiceOver gets it in words.
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(spoken)
        .accessibilityValue(relativeDate(record.occurredAt))
    }

    private var practiceButton: some View {
        Button {
            Haptics.select()
            switch LessonPipeline(store: store).outcome(for: .errorPattern(id: pattern.id)) {
            case .lesson(let lesson): scopedLesson = lesson
            case .empty(let headline): emptyHeadline = headline
            }
        } label: {
            Label("Practice this pattern", systemImage: "play.fill")
        }
        .buttonStyle(.okiriPrimary)
        .padding(.horizontal, Layout.gutter)
        .padding(.vertical, Space.md)
        .background {
            LinearGradient(colors: [Theme.background.opacity(0), Theme.background],
                           startPoint: .top, endPoint: .center)
                .ignoresSafeArea(edges: .bottom)
        }
    }

    private func relativeDate(_ date: Date) -> String {
        let days = store.calendar.dateComponents([.day], from: store.calendar.startOfDay(for: date),
                                                 to: store.calendar.startOfDay(for: Date())).day ?? 0
        if days <= 0 { return "today" }
        if days == 1 { return "yesterday" }
        return "\(days)d ago"
    }
}
