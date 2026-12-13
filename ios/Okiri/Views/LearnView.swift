//
//  LearnView.swift
//  Okiri
//
//  Learn (redesign pass 2), opened full screen from the level ring at the top
//  left of the feed: the level and its full lessons (`LevelProgress`), Continue
//  and Mix it up, the practice modules (Speak, Talk, Read, Review, Listen,
//  Watch — all open), the tools, the Library, and the path through the units
//  and their full lessons. It replaces the old Home screen and keeps what Home
//  did: every lesson comes from the one pipeline (`AppStore.lessonOutcome`), a
//  start with nothing to practise shows the selector's own headline (C23), a
//  section's foreground time is credited through the store's capped activity
//  credit (D9), and what the learner saved there is summarised on return.
//
//  No hearts, no daily goals, no locks: every module opens. Decisions live in
//  `LearnHome.swift`; this file only draws them and presents.
//
//  Drawn on the native kit's paper (Theme/NativeKitTheme.swift): the serif
//  title, a hairline level block with a teal ring, the forest "Full lesson" and
//  sand "Mix it up" tiles, the practice modules on tinted paper, outlined tools,
//  and the path's units as hairline paper blocks. The paper navigation bar holds
//  the close glyph and keeps the status bar dark on paper.
//

import Foundation
import SwiftUI

private enum Layout {
    static let gutter: CGFloat = KitMetrics.pageMargin
    static let sectionSpacing: CGFloat = 26
    static let titleSize: CGFloat = 40
    static let sectionTitleSize: CGFloat = 24
    static let cardRadius: CGFloat = 16
    static let heroRadius: CGFloat = 16
    static let ring: CGFloat = 76
    static let ringLine: CGFloat = 6
    static let moduleMinHeight: CGFloat = 150
    static let moduleTitleSize: CGFloat = 22
    static let moduleMark: CGFloat = 34
    static let moduleGlyph: CGFloat = 14
    static let lockedOpacity: Double = 0.55
    static let gridSpacing: CGFloat = 12
    static let rowIcon: CGFloat = 40
    static let rowMinHeight: CGFloat = 51
    static let stepIcon: CGFloat = 30
    static let toastBottom: CGFloat = 28
    static let startTileMinHeight: CGFloat = 150
    static let startTitleSize: CGFloat = 24
    static let chipRadius: CGFloat = 12
    /// The practice grid's tinted paper, picked by position so the grid is stable.
    static let moduleTints: [Color] = [Theme.kitSage, Theme.kitSand, Theme.kitBlush, Theme.kitMint]
}

/// A transient toast: a capture summary, or the selector's headline when a start
/// has nothing to practise (C23).
private struct LearnToast: Equatable {
    let text: String
    let icon: String
    let tint: Color
}

struct LearnView: View {
    /// Closes Learn back to the feed.
    let onClose: () -> Void

    @Environment(AppStore.self) private var store
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// The lesson on screen — always assembled by the pipeline.
    @State private var activeLesson: AssembledLesson? = nil
    @State private var activeSection: HomeSection? = nil
    @State private var activeResource: HomeResource? = nil
    @State private var showLevels = false
    /// Units whose open/closed state the learner flipped (the current one starts open).
    @State private var toggledUnits: Set<String> = []

    // Section time and captures (D9): the clock runs only while the scene is active.
    @State private var activitySession: ActivitySession? = nil
    @State private var sectionBaselineCaptures: Int = 0
    @State private var toast: LearnToast? = nil
    @State private var toastTask: Task<Void, Never>? = nil

    init(onClose: @escaping () -> Void) {
        self.onClose = onClose
    }

    var body: some View {
        NavigationStack {
            page
                .background { Theme.kitPaper.ignoresSafeArea() }
                .foregroundStyle(Theme.kitInk)
                .tint(Theme.kitTeal)
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(Theme.kitPaper, for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
                .toolbarColorScheme(.light, for: .navigationBar)
                .toolbar { toolbarContent }
                // Learn is paper: system controls draw for a light ground. Kept inside the
                // stack so the sections and tools Learn presents keep their own look.
                .environment(\.colorScheme, .light)
        }
        .overlay(alignment: .bottom) { toastView }
        .modifier(presentations)
        .onChange(of: activeSection) { _, newValue in
            if let section = newValue { beginActivityTracking(section) } else { finalizeActivity() }
        }
        .onChange(of: scenePhase) { _, phase in
            let now = Date()
            if phase == .active { activitySession?.resume(at: now) } else { activitySession?.pause(at: now) }
        }
    }

    private var page: some View {
        let ring = store.levelRingBadge
        let next = DailyPlanEngine(store: store).whatsNext()
        let path = store.learnPath()
        return ScrollView {
            VStack(alignment: .leading, spacing: Layout.sectionSpacing) {
                header(ring)
                levelCard(ring)
                startRow(next)
                if store.isCapstoneReady { capstoneRow }
                practiceSection(next)
                focusSection(showsDueCount: next.showsDueCount)
                toolsSection
                libraryRow
                pathSection(path)
            }
            .padding(.horizontal, Layout.gutter)
            .padding(.top, Space.xs)
            .padding(.bottom, Space.xxl * 2)
        }
        .scrollIndicators(.hidden)
    }

    /// The way back to the feed: a plain ink glyph in the paper bar.
    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Button("Close", systemImage: "xmark") {
                Haptics.tap()
                onClose()
            }
            .labelStyle(.iconOnly)
            .tint(Theme.kitInk)
            .accessibilityHint("Returns to your feed")
        }
    }

    private var presentations: LearnPresentations {
        LearnPresentations(store: store, activeLesson: $activeLesson, activeSection: $activeSection,
                           activeResource: $activeResource, showLevels: $showLevels)
    }

    // MARK: Header + level

    private func header(_ ring: LevelRingBadge) -> some View {
        HStack(alignment: .center, spacing: Space.md) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Learn")
                    .kitDisplay(Layout.titleSize)
                    .foregroundStyle(Theme.kitInk)
                    .accessibilityAddTraits(.isHeader)
                Text(ring.isFindingLevel ? store.currentTargetLanguage.displayName
                     : "\(store.currentTargetLanguage.displayName) · \(ring.badge) \(LearnPath.bandName(ring.level))")
                    .kitSans(15)
                    .foregroundStyle(Theme.kitSoft)
            }
            Spacer(minLength: 0)
            streakPill
        }
    }

    @ViewBuilder
    private var streakPill: some View {
        let streak = store.currentStreak
        if streak > 0 {
            HStack(spacing: 5) {
                Image(systemName: "flame.fill")
                    .foregroundStyle(Theme.kitAmber)
                Text("\(streak)")
                    .monospacedDigit()
                    .foregroundStyle(Theme.kitInk)
            }
            .kitSans(14, weight: .semibold)
            .padding(.horizontal, Space.md)
            .padding(.vertical, 6)
            .overlay(Capsule().strokeBorder(Theme.kitBorder, lineWidth: KitMetrics.rule))
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(streak) day streak")
        }
    }

    /// The displayed level and its full lessons. Tapping opens the level guide.
    private func levelCard(_ ring: LevelRingBadge) -> some View {
        Button {
            Haptics.select()
            showLevels = true
        } label: {
            HStack(spacing: Space.lg) {
                LessonPaperRing(fraction: ring.fraction, lineWidth: Layout.ringLine, color: Theme.kitTeal) {
                    Text(ring.badge)
                        .kitDisplay(22)
                        .foregroundStyle(Theme.kitInk)
                }
                .frame(width: Layout.ring, height: Layout.ring)
                .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: Space.xs) {
                    Text(ring.line)
                        .kitDisplay(21)
                        .foregroundStyle(Theme.kitInk)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(ring.goalLine)
                        .kitSans(14, weight: .medium)
                        .foregroundStyle(Theme.kitAmberText)
                        .fixedSize(horizontal: false, vertical: true)
                    statsLine
                }
                Spacer(minLength: 0)
                Image(systemName: "chevron.right")
                    .kitSans(13, weight: .semibold)
                    .foregroundStyle(Theme.kitSoft)
                    .accessibilityHidden(true)
            }
            .padding(Space.lg)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.kitMenuPaper, in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous)
                .strokeBorder(Theme.kitRule, lineWidth: KitMetrics.rule))
            .contentShape(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(ring.spoken)
        .accessibilityValue("\(ring.goalLine). \(statsSpoken)")
        .accessibilityHint("Shows the levels and how you move up")
        .accessibilityAddTraits(.isButton)
    }

    /// Mastered this week and retention (no reviews yet → "—", never a full ring
    /// over data that does not exist, D19).
    private var statsLine: some View {
        HStack(spacing: Space.md) {
            Label("\(store.masteredThisWeek) \(HomeCopy.masteredThisWeekUnit)", systemImage: "checkmark.seal")
            Label(store.hasRetentionEvidence ? "\(store.overallRetention)% retention" : "Retention —",
                  systemImage: "brain.head.profile")
        }
        .kitSans(12)
        .foregroundStyle(Theme.kitSoft)
        .lineLimit(1)
        .minimumScaleFactor(0.8)
    }

    private var statsSpoken: String {
        let retention = store.hasRetentionEvidence ? "\(store.overallRetention) percent retention" : "No reviews yet"
        return "\(store.masteredThisWeek) mastered this week. \(retention)"
    }

    /// A section's serif heading.
    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .kitDisplay(Layout.sectionTitleSize)
            .foregroundStyle(Theme.kitInk)
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityAddTraits(.isHeader)
    }

    // MARK: Continue + Mix it up

    private func startRow(_ next: WhatsNext) -> some View {
        HStack(alignment: .top, spacing: Layout.gridSpacing) {
            continueTile(next)
            mixTile
        }
    }

    private func continueTile(_ next: WhatsNext) -> some View {
        let title = HomeCopy.foundationLessonTitle(conceptName: next.nextConceptName, started: next.continuesConcept)
        return Button {
            start(.continueLesson)
        } label: {
            VStack(alignment: .leading, spacing: Space.sm) {
                Image(systemName: "graduationcap")
                    .kitSans(20, weight: .semibold)
                    .foregroundStyle(Theme.kitCream)
                    .accessibilityHidden(true)
                Spacer(minLength: 0)
                Text(next.hasLesson ? "Full lesson" : "Lessons")
                    .kitSans(13, weight: .medium)
                    .foregroundStyle(Theme.kitCream.opacity(0.85))
                Text(title)
                    .kitDisplay(Layout.startTitleSize)
                    .foregroundStyle(Theme.kitCream)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(Space.lg)
            .frame(maxWidth: .infinity, minHeight: Layout.startTileMinHeight, alignment: .topLeading)
            .background(Theme.kitForest, in: RoundedRectangle(cornerRadius: Layout.heroRadius, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: Layout.heroRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(title)
        .accessibilityHint(next.firstLessonPending ? "Starts your first lesson" : "Starts your next full lesson")
        .accessibilityAddTraits(.isButton)
    }

    private var mixTile: some View {
        Button {
            start(.mixItUp)
        } label: {
            VStack(alignment: .leading, spacing: Space.sm) {
                Image(systemName: "shuffle")
                    .kitSans(20, weight: .semibold)
                    .foregroundStyle(Theme.kitTeal)
                    .accessibilityHidden(true)
                Spacer(minLength: 0)
                Text("Practice")
                    .kitSans(13, weight: .medium)
                    .foregroundStyle(Theme.kitSoft)
                Text("Mix it up")
                    .kitDisplay(Layout.startTitleSize)
                    .foregroundStyle(Theme.kitInk)
            }
            .padding(Space.lg)
            .frame(maxWidth: .infinity, minHeight: Layout.startTileMinHeight, alignment: .topLeading)
            .background(Theme.kitSand, in: RoundedRectangle(cornerRadius: Layout.heroRadius, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: Layout.heroRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Mix it up")
        .accessibilityHint("Starts a mixed session over everything you're learning")
        .accessibilityAddTraits(.isButton)
    }

    /// The capstone cadence applies as before (C15).
    private var capstoneRow: some View {
        Button {
            start(.capstone)
        } label: {
            HStack(spacing: Space.md) {
                LessonOutlineMark(systemImage: "flag.checkered", size: Layout.rowIcon, glyph: 16)
                VStack(alignment: .leading, spacing: 2) {
                    Text("Capstone challenge").kitDisplay(20).foregroundStyle(Theme.kitInk)
                    Text("A mixed quiz to test what's stuck").kitSans(13).foregroundStyle(Theme.kitSoft)
                }
                Spacer(minLength: 0)
                Image(systemName: "arrow.right").kitSans(15, weight: .semibold).foregroundStyle(Theme.kitTeal)
                    .accessibilityHidden(true)
            }
            .padding(Space.lg)
            .background(Theme.kitMenuPaper, in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous)
                .strokeBorder(Theme.kitRule, lineWidth: KitMetrics.rule))
            .contentShape(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityElement(children: .combine)
        .accessibilityHint("Starts a mixed quiz that tests what has stuck")
    }

    // MARK: Practice

    private func practiceSection(_ next: WhatsNext) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            sectionTitle("Practice")
            LazyVGrid(columns: [GridItem(.flexible(), spacing: Layout.gridSpacing),
                                GridItem(.flexible(), spacing: Layout.gridSpacing)],
                      spacing: Layout.gridSpacing) {
                ForEach(Array(LearnModule.allCases.enumerated()), id: \.element.id) { index, module in
                    moduleTile(module, next: next, tint: moduleTint(index))
                }
            }
        }
    }

    private func moduleTint(_ index: Int) -> Color {
        Layout.moduleTints[index % Layout.moduleTints.count]
    }

    /// Whether the store's gate closes this module now (its tap then explains why).
    private func isLocked(_ module: LearnModule) -> Bool {
        guard let modality = module.modality else { return false }
        return !store.canOpen(modality)
    }

    private func moduleTile(_ module: LearnModule, next: WhatsNext, tint: Color) -> some View {
        let subtitle = moduleSubtitle(module, next: next)
        let locked = isLocked(module)
        return Button {
            open(module)
        } label: {
            moduleFace(module, subtitle: subtitle, tint: tint, locked: locked)
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityLabel("\(module.title), \(subtitle)")
        .accessibilityIdentifier("learn-module-\(module.id)")
        .accessibilityAddTraits(.isButton)
    }

    private func moduleFace(_ module: LearnModule, subtitle: String, tint: Color, locked: Bool) -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            HStack(alignment: .top) {
                LessonOutlineMark(systemImage: module.systemImage, size: Layout.moduleMark, glyph: Layout.moduleGlyph)
                Spacer(minLength: 0)
                if locked {
                    Image(systemName: "lock.fill")
                        .kitSans(13, weight: .semibold)
                        .foregroundStyle(Theme.kitSoft)
                        .accessibilityHidden(true)
                }
            }
            Spacer(minLength: Space.sm)
            Text(module.title)
                .kitDisplay(Layout.moduleTitleSize)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            Text(subtitle)
                .kitSans(13)
                .foregroundStyle(Theme.kitSoft)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(Space.md)
        .frame(maxWidth: .infinity, minHeight: Layout.moduleMinHeight, alignment: .topLeading)
        .background(tint, in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        .opacity(locked ? Layout.lockedOpacity : 1)
        .contentShape(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
    }

    /// Review shows its live count (UX-15: "due" only once anything was reviewed);
    /// Read below its coverage bar says it holds short pieces (the bridge, D5).
    /// A module the store's gate closes shows the store's own reason.
    private func moduleSubtitle(_ module: LearnModule, next: WhatsNext) -> String {
        if let modality = module.modality, !store.canOpen(modality) {
            return store.unlockCondition(for: modality) ?? ReadinessCopy.lockedLabel
        }
        switch module {
        case .review:
            return HomeCopy.deckCardStat(due: next.reviewsDue, showsDueCount: next.showsDueCount)
        case .read where store.readiness(for: .reading) == .foundation:
            return ReadinessCopy.bridgeStat
        default:
            return module.subtitle
        }
    }

    // MARK: Focus (the old "Recommended for you")

    /// A row is a label for a declared intent ("practise what's due in Grammar");
    /// the lesson is a scoped selection the selector decides on tap. Counts read
    /// `store.dueNow`, the one "due" number (D13).
    private struct Focus: Identifiable {
        let category: GapCategory
        let count: Int
        let practised: Int
        var id: String { category.rawValue }
    }

    private var focusAreas: [Focus] {
        let due = store.dueNow
        let areas = GapCategory.allCases.compactMap { category -> Focus? in
            let inCategory = due.filter { $0.category == category }
            guard !inCategory.isEmpty else { return nil }
            return Focus(category: category, count: inCategory.count,
                         practised: inCategory.filter { !$0.isNew }.count)
        }
        return Array(areas.sorted { $0.count > $1.count }.prefix(3))
    }

    /// Only once a card has been reviewed (UX-15): before that the rows would be
    /// the seeded batch, not a backlog.
    @ViewBuilder
    private func focusSection(showsDueCount: Bool) -> some View {
        let areas = showsDueCount ? focusAreas : []
        if !areas.isEmpty {
            VStack(alignment: .leading, spacing: Space.md) {
                sectionTitle("Focus")
                HStack(spacing: Space.sm) {
                    ForEach(areas) { area in
                        focusChip(area)
                    }
                    Spacer(minLength: 0)
                }
            }
        }
    }

    private func focusChip(_ area: Focus) -> some View {
        let detail = HomeCopy.gapsToReview(area.count, practised: area.practised)
        return Button {
            startScoped(.dueInCategory(area.category))
        } label: {
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 6) {
                    Circle()
                        .fill(area.category.lessonKitTone)
                        .frame(width: 6, height: 6)
                        .accessibilityHidden(true)
                    Text(area.category.label).kitSans(14, weight: .semibold).foregroundStyle(Theme.kitInk)
                }
                Text(detail).kitSans(12).foregroundStyle(Theme.kitSoft)
            }
            .padding(.horizontal, Space.md)
            .padding(.vertical, Space.sm)
            .frame(minHeight: Theme.minimumHitTarget)
            .background(Theme.kitMenuPaper, in: RoundedRectangle(cornerRadius: Layout.chipRadius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: Layout.chipRadius, style: .continuous)
                .strokeBorder(Theme.kitBorder, lineWidth: KitMetrics.rule))
            .contentShape(RoundedRectangle(cornerRadius: Layout.chipRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(area.category.label), \(detail)")
        .accessibilityHint("Starts a lesson on what is due in \(area.category.label)")
        .accessibilityAddTraits(.isButton)
    }

    // MARK: Tools + Library

    private var toolsSection: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            sectionTitle("Tools")
            ScrollView(.horizontal) {
                HStack(spacing: Space.sm) {
                    ForEach([HomeResource.translator, .tenses, .accent, .idioms, .scenarios, .gaps]) { resource in
                        Button {
                            open(resource)
                        } label: {
                            Label(resource.label, systemImage: resource.icon)
                        }
                        .buttonStyle(KitOutlineButtonStyle())
                    }
                }
                .padding(.vertical, 2)
            }
            .scrollIndicators(.hidden)
        }
    }

    private var libraryRow: some View {
        let words = store.visibleGaps.count + store.masteredGaps.count
        let clips = store.savedFeedItems.count
        return VStack(spacing: 0) {
            KitRule()
            Button {
                open(HomeSection.deck)
            } label: {
                HStack(spacing: Space.md) {
                    Image(systemName: "books.vertical")
                        .kitSans(17, weight: .semibold)
                        .foregroundStyle(Theme.kitMoss)
                        .frame(width: Layout.stepIcon)
                        .accessibilityHidden(true)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Library").kitDisplay(20).foregroundStyle(Theme.kitInk)
                        Text("\(HomeCopy.wordCount(words)) · \(clips) saved clip\(clips == 1 ? "" : "s")")
                            .kitSans(13).foregroundStyle(Theme.kitSoft)
                    }
                    Spacer(minLength: 0)
                    Image(systemName: "chevron.right").kitSans(12, weight: .semibold).foregroundStyle(Theme.kitSoft)
                        .accessibilityHidden(true)
                }
                .padding(.vertical, Space.sm)
                .frame(maxWidth: .infinity, minHeight: Layout.rowMinHeight, alignment: .leading)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityElement(children: .combine)
            .accessibilityHint("Opens your words, phrases and saved clips")
            KitRule()
        }
    }

    // MARK: Path

    private func pathSection(_ units: [LearnUnit]) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            sectionTitle("Your path")
            Text("Pass every full lesson of your level to move up. Lessons pick what you need next.")
                .kitSans(14)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
            ForEach(units) { unit in
                LearnUnitCard(unit: unit, isExpanded: isExpanded(unit),
                              onToggle: { toggle(unit) },
                              onStart: { start(.continueLesson) })
            }
        }
    }

    private func isExpanded(_ unit: LearnUnit) -> Bool {
        unit.isCurrent != toggledUnits.contains(unit.id)
    }

    private func toggle(_ unit: LearnUnit) {
        Haptics.tap()
        withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
            if toggledUnits.contains(unit.id) { toggledUnits.remove(unit.id) } else { toggledUnits.insert(unit.id) }
        }
    }

    // MARK: Starts and opens

    /// Every lesson start goes through the one pipeline (`AppStore.lessonOutcome`).
    private func start(_ action: LearnStart) {
        Haptics.select()
        present(store.lessonOutcome(for: action))
    }

    private func startScoped(_ scope: SelectionScope) {
        Haptics.select()
        present(LessonPipeline(store: store).outcome(for: scope))
    }

    /// Present what the pipeline decided: a lesson, or its own empty headline (C23).
    private func present(_ outcome: LessonOutcome) {
        switch outcome {
        case .lesson(let lesson):
            activeLesson = lesson
        case .empty(let headline):
            showToast(headline, icon: "checkmark.circle", tint: Theme.kitTeal)
        }
    }

    private func open(_ module: LearnModule) {
        switch module {
        // Spelled out: LearnModule shares these case names, so `.speak` alone
        // would be an ambiguous call.
        case .speak: open(HomeSection.speak)
        case .talk: open(HomeSection.converse)
        case .read: open(HomeSection.read)
        case .listen: open(HomeSection.listen)
        case .watch: open(HomeSection.watch)
        case .review: start(.review)
        }
    }

    /// Every module is open (pass 2). The gate is still asked, so a surface the
    /// store ever closes again explains itself instead of doing nothing.
    private func open(_ section: HomeSection) {
        if let modality = section.modality, !store.canOpen(modality) {
            showToast(store.unlockCondition(for: modality) ?? ReadinessCopy.lockedLabel,
                      icon: "info.circle", tint: Theme.kitSoft)
            return
        }
        Haptics.select()
        activeSection = section
    }

    private func open(_ resource: HomeResource) {
        if let modality = resource.modality, !store.canOpen(modality) {
            showToast(store.unlockCondition(for: modality) ?? ReadinessCopy.lockedLabel,
                      icon: "info.circle", tint: Theme.kitSoft)
            return
        }
        Haptics.select()
        activeResource = resource
    }

    // MARK: Activity tracking (D9)

    /// Start the session clock for an opened section; `scenePhase` pauses it.
    private func beginActivityTracking(_ section: HomeSection) {
        activitySession = ActivitySession(modality: section.modality, startedAt: Date(),
                                          inForeground: scenePhase == .active)
        // Baseline what the LEARNER saved, not every gap (firstrun-9-1).
        sectionBaselineCaptures = store.capturedGapCount
    }

    /// Credit the section's foreground time (capped by the store) and summarise
    /// what was captured.
    private func finalizeActivity() {
        guard var session = activitySession else { return }
        activitySession = nil
        let now = Date()
        session.pause(at: now)
        if let modality = session.modality {
            store.creditActivity(modality, activeSeconds: session.activeSeconds(at: now), now: now)
        }
        let newGaps = store.capturedGapCount - sectionBaselineCaptures
        if newGaps > 0 {
            Haptics.success()
            showToast(HomeCopy.captured(newGaps), icon: "checkmark.seal.fill", tint: Theme.kitTeal)
        }
    }

    // MARK: Toast

    private func showToast(_ text: String, icon: String, tint: Color) {
        toastTask?.cancel()
        withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.8), reduceMotion: reduceMotion)) {
            toast = LearnToast(text: text, icon: icon, tint: tint)
        }
        toastTask = Task {
            try? await Task.sleep(for: .seconds(Tuning.homeToastSeconds))
            guard !Task.isCancelled else { return }
            withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { toast = nil }
        }
    }

    @ViewBuilder private var toastView: some View {
        if let toast {
            HStack(spacing: Space.sm) {
                Image(systemName: toast.icon).kitSans(16).foregroundStyle(toast.tint)
                    .accessibilityHidden(true)
                Text(toast.text).kitSans(15, weight: .semibold).foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.horizontal, Space.lg)
            .padding(.vertical, Space.md)
            .background(Theme.kitMenuPaper, in: Capsule())
            .overlay(Capsule().strokeBorder(Theme.kitBorder, lineWidth: KitMetrics.rule))
            .shadow(color: Theme.kitInk.opacity(0.08), radius: 10, y: 3)
            .padding(.horizontal, Space.xxl)
            .padding(.bottom, Layout.toastBottom)
            .transition(reduceMotion ? AnyTransition.opacity
                                     : AnyTransition.move(edge: .bottom).combined(with: .opacity))
            .accessibilityElement(children: .combine)
            .accessibilityAddTraits(.updatesFrequently)
        }
    }
}

// MARK: - Presentations

/// Every cover and sheet Learn opens, kept out of the body so the compiler checks
/// them on their own. Each section closes itself from its own header (UX-03).
private struct LearnPresentations: ViewModifier {
    let store: AppStore
    @Binding var activeLesson: AssembledLesson?
    @Binding var activeSection: HomeSection?
    @Binding var activeResource: HomeResource?
    @Binding var showLevels: Bool

    func body(content: Content) -> some View {
        content
            .fullScreenCover(item: $activeLesson) { lesson in
                LessonView(gaps: lesson.gaps, assembled: lesson, isCapstone: lesson.isCapstone)
                    .environment(store)
            }
            .fullScreenCover(item: $activeSection) { section in
                sectionView(section)
                    .environment(store)
            }
            .fullScreenCover(item: $activeResource) { resource in
                resourceView(resource)
                    .environment(store)
            }
            .sheet(isPresented: $showLevels) {
                CEFRSheet()
                    .environment(store)
            }
    }

    @ViewBuilder
    private func sectionView(_ section: HomeSection) -> some View {
        let close = { activeSection = nil }
        switch section {
        case .read: ReadView(onClose: close)
        case .deck: DeckView(onClose: close)
        case .speak:   // FE-19: the speech kill switch (HQ v1.1: with its rollout for the language)
            if RemoteConfigStore.shared.isOn(.speech, language: store.activeLanguageCode) { SpeakView(onClose: close) } else { RemoteFeatureOffView(title: "Speaking", onClose: close) }
        case .watch: WatchView(onClose: close)
        case .listen: ListenView(onClose: close)
        case .converse:   // FE-19: the Kiri / AI chat kill switch
            if RemoteConfigStore.shared.isOn(.kiriChat, language: store.activeLanguageCode) { ConverseView(onClose: close) } else { RemoteFeatureOffView(title: "Conversation", onClose: close) }
        }
    }

    @ViewBuilder
    private func resourceView(_ resource: HomeResource) -> some View {
        switch resource {
        case .translator: TranslatorView()
        case .tenses: TensesView()
        case .accent: AccentView()
        case .idioms: IdiomsView()
        case .gaps: GapsView()
        case .scenarios: ScenariosView()
        }
    }
}

// MARK: - Unit card

/// One unit of the path: its title and progress, and — open — its concepts in
/// teaching order with their state. The next one carries the lesson start.
private struct LearnUnitCard: View {
    let unit: LearnUnit
    let isExpanded: Bool
    let onToggle: () -> Void
    let onStart: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            headerButton
            if isExpanded {
                VStack(alignment: .leading, spacing: 0) {
                    ForEach(unit.steps) { step in
                        LearnStepRow(step: step, onStart: onStart)
                    }
                }
                .padding(.horizontal, Space.lg)
                .padding(.bottom, Space.md)
            }
        }
        .background(Theme.kitMenuPaper, in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous)
            .strokeBorder(unit.isCurrent ? Theme.kitSelectedStroke : Theme.kitRule, lineWidth: KitMetrics.rule))
    }

    private var headerButton: some View {
        Button(action: onToggle) {
            HStack(spacing: Space.md) {
                LessonPaperRing(fraction: unit.total > 0 ? Double(unit.passed) / Double(unit.total) : 0,
                                lineWidth: 3, color: Theme.kitTeal) {
                    Text(unit.level.rawValue)
                        .kitSans(12, weight: .semibold)
                        .foregroundStyle(Theme.kitInk)
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)
                }
                .frame(width: Layout.rowIcon, height: Layout.rowIcon)
                .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 2) {
                    Text(unit.title)
                        .kitDisplay(20)
                        .foregroundStyle(Theme.kitInk)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(unit.isCurrent ? "Your level · \(unit.progressLine)" : unit.progressLine)
                        .kitSans(13)
                        .foregroundStyle(unit.isCurrent ? Theme.kitAmberText : Theme.kitSoft)
                }
                Spacer(minLength: 0)
                Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                    .kitSans(13, weight: .semibold)
                    .foregroundStyle(Theme.kitSoft)
                    .accessibilityHidden(true)
            }
            .padding(Space.lg)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityValue(isExpanded ? "Expanded" : "Collapsed")
        .accessibilityHint(isExpanded ? "Hides this unit's lessons" : "Shows this unit's lessons")
    }
}

/// One concept on the path. Only the next one starts a lesson: the selector
/// teaches in its own order, so a row never promises a lesson it would not give.
private struct LearnStepRow: View {
    let step: LearnStep
    let onStart: () -> Void

    var body: some View {
        HStack(alignment: .top, spacing: Space.md) {
            Image(systemName: symbol)
                .kitSans(17, weight: .semibold)
                .foregroundStyle(tint)
                .frame(width: Layout.stepIcon)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(step.name)
                    .kitSans(15, weight: step.state == .next ? .semibold : .regular)
                    .foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
                if !step.summary.isEmpty {
                    Text(step.summary)
                        .kitSans(13)
                        .foregroundStyle(Theme.kitSoft)
                        .lineLimit(2)
                }
                if let label = step.state.label {
                    Text(label)
                        .kitSans(12, weight: .semibold)
                        .foregroundStyle(tint)
                }
            }
            .accessibilityElement(children: .combine)
            Spacer(minLength: 0)
            if step.state == .next {
                Button("Start", action: onStart)
                    .buttonStyle(KitFilledButtonStyle())
                    .accessibilityLabel("Start \(step.name)")
                    .accessibilityHint("Starts this full lesson")
            }
        }
        .padding(.vertical, Space.sm)
    }

    private var symbol: String {
        switch step.state {
        case .passed: return "checkmark.circle.fill"
        case .next: return "play.circle.fill"
        case .started: return "circle.lefthalf.filled"
        case .upcoming: return "circle"
        }
    }

    private var tint: Color {
        switch step.state {
        case .passed: return Theme.kitTeal
        case .next: return Theme.kitAmberText
        case .started: return Theme.kitMoss
        case .upcoming: return Theme.kitSoft
        }
    }
}
