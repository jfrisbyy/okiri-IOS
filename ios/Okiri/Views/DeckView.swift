//
//  DeckView.swift
//  Okiri
//
//  The Library (redesign pass 2 — it replaces My words). The type keeps its old
//  name so every call site (Learn, Profile) opens it unchanged; it is a full-
//  screen section with a close button when a caller passes `onClose`.
//
//  A title row with the count, the review hero (what is due, the one primary
//  action: "Start review", which opens the swipe review), mixed practice, then
//  four segments — Words, Phrases, Concepts and Saved clips — each with its
//  filter chips and two-column gradient tiles that open a detail.
//
//  What each segment holds, the review deck and the counts are decided view-free
//  (`LibraryCatalog`, `SwipeReviewRules` in Services/LibraryModel.swift). Words
//  and phrases are the cards the learner has met (probes never show, A13);
//  practice entry points declare a scope and the selector decides (C23: an empty
//  outcome shows its headline instead of doing nothing). Lessons run through the
//  existing scoped lesson (`LessonPipeline` → `LessonView`).
//

import Foundation
import SwiftUI

private enum Layout {
    static let gutter: CGFloat = 20
    static let topPadding: CGFloat = 8
    static let bottomPadding: CGFloat = 40
    static let sectionSpacing: CGFloat = 22
    static let titleSize: CGFloat = 32
    static let titleTracking: CGFloat = -0.6
    static let heroRadius: CGFloat = 28
    static let heroPadding: CGFloat = 20
    static let heroTitleSize: CGFloat = 30
    static let heroIcon: CGFloat = 48
    static let tileRadius: CGFloat = 22
    static let tileMinHeight: CGFloat = 150
    static let clipTileHeight: CGFloat = 200
    static let tileSpacing: CGFloat = 12
    static let chipHorizontal: CGFloat = 16
    static let listRadius: CGFloat = 22
    static let ringSize: CGFloat = 72
}

/// A saved clip opening in the Watch player at its saved moment.
private struct LibraryWatchRequest: Identifiable {
    let id = UUID()
    let video: YTVideo
    let startAt: Double?
    let window: ClipWindow?
    let bookmarkID: String
    let access: LibraryAccess
}

/// A swipe review about to open, with the deck it was offered.
private struct SwipeReviewRequest: Identifiable {
    let id = UUID()
    let queue: SwipeReviewQueue
}

private let twoColumns = [GridItem(.flexible(), spacing: Layout.tileSpacing),
                          GridItem(.flexible(), spacing: Layout.tileSpacing)]

struct DeckView: View {
    /// Closes the Library when it is presented as a section; nil when it is
    /// embedded somewhere with its own way back.
    let onClose: (() -> Void)?

    init(onClose: (() -> Void)? = nil) {
        self.onClose = onClose
    }

    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var segment: LibrarySegment = .words
    @State private var selectedCategory: GapCategory? = nil
    @State private var showMastered = false
    /// The words show `Tuning.deckPreviewCount` tiles until the learner asks for
    /// the rest; the full list expands here rather than on a pushed screen.
    @State private var showAllGaps = false
    @State private var scopedLesson: AssembledLesson? = nil
    /// The selector's headline when a tapped entry point had nothing to offer.
    @State private var emptyHeadline: String? = nil
    /// The word whose detail sheet is open.
    @State private var detailGap: LibraryWordDetailRequest? = nil
    /// The concept whose detail sheet is open.
    @State private var detailConcept: LibraryConcept? = nil
    /// A concept's "Practice" tapped in its sheet: started once the sheet is gone.
    @State private var pendingConceptPractice: LibraryConcept? = nil
    @State private var swipeReview: SwipeReviewRequest? = nil
    @State private var showReviewSets = false
    @State private var watchRequest: LibraryWatchRequest? = nil
    @State private var sourceRequest: SourcePageRequest? = nil

    /// Declare intent only: the store resolves the scope to candidates and the
    /// selector decides what, in what order, and why.
    private func startScoped(_ scope: SelectionScope) {
        Haptics.select()
        switch LessonPipeline(store: store).outcome(for: scope) {
        case .lesson(let lesson): scopedLesson = lesson
        case .empty(let headline): emptyHeadline = headline
        }
    }

    /// The words or phrases segment's cards (met only), split by mastery.
    private var segmentCards: [GapItem] { store.libraryCards(segment) }
    private var activeCards: [GapItem] { segmentCards.filter { !$0.isMastered } }
    private var masteredCards: [GapItem] { segmentCards.filter { $0.isMastered } }
    private var displayedGaps: [GapItem] { LibraryCatalog.filter(activeCards, category: selectedCategory) }
    private var shownGaps: [GapItem] {
        showAllGaps ? displayedGaps : Array(displayedGaps.prefix(Tuning.deckPreviewCount))
    }

    /// Everything the Library holds, for the title pill.
    private var totalCount: Int {
        store.libraryCards(.words).count + store.libraryCards(.phrases).count + store.savedFeedItems.count
    }

    var body: some View {
        NavigationStack {
            // The title row is pinned ABOVE the scroll view: as a full-screen
            // section the Library has no swipe-back, so its one way out must never
            // scroll off screen (UX-03 re-review).
            VStack(spacing: 0) {
                titleRow
                ScrollView {
                    VStack(alignment: .leading, spacing: Layout.sectionSpacing) {
                        reviewHero
                        Button { showReviewSets = true } label: {
                            Label("Review sets", systemImage: "rectangle.stack")
                        }
                        .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
                        if !store.visibleGaps.isEmpty { practiceRow }
                        segmentPicker
                        segmentContent
                    }
                    .padding(.horizontal, Layout.gutter)
                    .padding(.top, Layout.topPadding)
                    .padding(.bottom, Layout.bottomPadding)
                }
                .scrollIndicators(.hidden)
            }
            .background(AuraBackground())
            .toolbar(.hidden, for: .navigationBar)
            // A new filter or segment starts from the preview again, so switching
            // never drops the learner into the middle of a long list.
            .onChange(of: selectedCategory) { _, _ in showAllGaps = false }
            .onChange(of: segment) { _, _ in
                showAllGaps = false
                selectedCategory = nil
            }
            .sheet(isPresented: $showReviewSets) {
                LibraryReviewSetsView(scope: store.libraryReviewScope)
                    .environment(store)
            }
            .modifier(LibraryPresentations(store: store, scopedLesson: $scopedLesson, detailGap: $detailGap,
                                           detailConcept: $detailConcept, swipeReview: $swipeReview,
                                           watchRequest: $watchRequest, emptyHeadline: $emptyHeadline,
                                           onConceptPractice: { pendingConceptPractice = $0 },
                                           onConceptSheetDismissed: startPendingConceptPractice))
            .modifier(SourcePagePresentation(request: $sourceRequest, store: store))
            .onChange(of: store.personalLibraryAccess) { _, _ in
                sourceRequest = nil
                watchRequest = nil
            }
        }
    }

    private func startPendingConceptPractice() {
        guard let concept = pendingConceptPractice else { return }
        pendingConceptPractice = nil
        startScoped(.gapIds(store.libraryPracticeIds(conceptId: concept.id), name: concept.name))
    }

    // MARK: Title row

    private var titleRow: some View {
        HStack(alignment: .center, spacing: 10) {
            Text(LibraryCopy.title)
                .tracking(Layout.titleTracking)
                .scaledFont(Layout.titleSize, weight: .bold)
                .foregroundStyle(Theme.text)
                .accessibilityAddTraits(.isHeader)
            GlassPill {
                Text("\(totalCount)")
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(totalCount) saved")
            Spacer(minLength: 0)
            if let onClose {
                GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close") {
                    Haptics.tap()
                    onClose()
                }
                .accessibilityHint("Closes the Library")
            }
        }
        .padding(.horizontal, Layout.gutter)
        .padding(.top, Space.sm)
        .padding(.bottom, Space.sm)
    }

    // MARK: Review hero

    private var reviewHero: some View {
        let queue = store.swipeReviewQueue()
        let upcoming = store.upcoming.count
        return VStack(alignment: .leading, spacing: Space.lg) {
            HStack(alignment: .top, spacing: Space.md) {
                VStack(alignment: .leading, spacing: Space.xs) {
                    Text(LibraryCopy.reviewTitle(queue))
                        .tracking(Layout.titleTracking)
                        .scaledFont(Layout.heroTitleSize, weight: .bold)
                        .foregroundStyle(.white)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(LibraryCopy.reviewLine(queue, upcoming: upcoming))
                        .scaledFont(15)
                        .foregroundStyle(.white.opacity(0.88))
                        .fixedSize(horizontal: false, vertical: true)
                }
                .accessibilityElement(children: .combine)
                Spacer(minLength: 0)
                Image(systemName: "rectangle.stack.fill")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: Layout.heroIcon, height: Layout.heroIcon)
                    .glassSurface(in: Circle())
                    .accessibilityHidden(true)
            }
            if !queue.isEmpty {
                Button {
                    Haptics.select()
                    swipeReview = SwipeReviewRequest(queue: queue)
                } label: {
                    Label(LibraryCopy.startReview, systemImage: "play.fill")
                }
                .buttonStyle(.okiriPrimary)
                .accessibilityHint("Opens the review cards. Swipe right if you knew it, left for again.")
            }
        }
        .padding(Layout.heroPadding)
        .background(Theme.tealGradient)
        .clipShape(RoundedRectangle(cornerRadius: Layout.heroRadius, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: Layout.heroRadius, style: .continuous)
            .stroke(Color.white.opacity(0.14), lineWidth: 1))
    }

    // MARK: Health + mixed practice

    /// The health chip's dot colour for a tone (the label beside it is white).
    private func healthDot(_ tone: GapHealthTone) -> Color {
        switch tone {
        case .neutral: return Theme.accent
        case .healthy: return Theme.successText
        case .attention: return Theme.warningText
        case .atRisk: return Theme.errorText
        }
    }

    private var practiceRow: some View {
        let h = store.gapHealth
        // No recall evidence → no health colour (firstrun-11-7, D19).
        let tone = GapHealthTone.tone(score: h.score, hasRetentionEvidence: store.hasRetentionEvidence)
        return HStack(spacing: Space.md) {
            GlassPill {
                Circle().fill(healthDot(tone)).frame(width: 7, height: 7)
                    .accessibilityHidden(true)
                Text(h.label)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Health: \(h.label)")
            Spacer(minLength: 0)
            Button {
                startScoped(.mixed)
            } label: {
                Label(LibraryCopy.mixedPractice, systemImage: "bolt.fill")
            }
            .buttonStyle(.okiriGlass)
            .accessibilityHint("Starts a mixed practice session across all categories")
        }
    }

    // MARK: Segments

    private func segmentCount(_ s: LibrarySegment) -> Int {
        switch s {
        case .words, .phrases: return store.libraryCards(s).count
        case .concepts: return store.libraryConcepts.count
        case .clips: return store.savedFeedItems.count
        }
    }

    private var segmentPicker: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Space.sm) {
                ForEach(LibrarySegment.allCases) { s in
                    let count = segmentCount(s)
                    LibraryChip(title: s.title, systemImage: s.systemImage, count: count,
                                active: segment == s, reduceMotion: reduceMotion,
                                accessibilityLabel: "\(s.title), \(LibraryCopy.count(count, of: s))",
                                hint: "Shows your \(s.title.lowercased())") {
                        segment = s
                    }
                }
            }
            .padding(.vertical, 2)
        }
        .scrollClipDisabled()
    }

    @ViewBuilder
    private var segmentContent: some View {
        switch segment {
        case .words, .phrases:
            cardsSegment
        case .concepts:
            LibraryConceptsSection(onOpen: { detailConcept = $0 })
        case .clips:
            LibraryClipsSection(onWatch: { video, start, bookmark in
                watchRequest = LibraryWatchRequest(video: video, startAt: start, window: bookmark.videoWindow,
                                                   bookmarkID: bookmark.id, access: store.personalLibraryAccess)
            }, onSource: openSource)
        }
    }

    private func openSource(_ ref: SourceRef) {
        let currentStore = store
        let access = currentStore.personalLibraryAccess
        let context = SourcePageSearchContext(language: store.currentTargetLanguage, level: store.learnerLevel,
                                              nativeCode: store.currentLanguagePair.native.code,
                                              countryCode: PlaybackAvailability.deviceCountry(),
                                              installId: store.telemetry.installId,
                                              isCurrent: { currentStore.personalLibraryAccess == access })
        sourceRequest = SourcePageRequest(ref: ref, opening: nil, origin: .library, searchContext: context)
    }

    // MARK: Words and phrases

    private var cardsSegment: some View {
        VStack(alignment: .leading, spacing: Layout.sectionSpacing) {
            if !activeCards.isEmpty { categoryChips }
            if let selectedCategory { categoryFocus(selectedCategory) }
            wordsSection
            if !masteredCards.isEmpty { masteredSection }
        }
    }

    private var categoryChips: some View {
        let counts = LibraryCatalog.counts(activeCards)
        return ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Space.sm) {
                LibraryChip(title: "All", count: nil, active: selectedCategory == nil, reduceMotion: reduceMotion,
                            accessibilityLabel: "All", hint: "Shows every \(segment == .phrases ? "phrase" : "word")") {
                    selectedCategory = nil
                }
                ForEach(LibraryCatalog.categories(in: activeCards)) { category in
                    categoryChip(category, count: counts[category] ?? 0)
                }
            }
            .padding(.vertical, 2)
        }
        .scrollClipDisabled()
    }

    private func categoryChip(_ category: GapCategory, count: Int) -> some View {
        let active = selectedCategory == category
        return LibraryChip(title: category.label, count: count, active: active, reduceMotion: reduceMotion,
                           accessibilityLabel: "\(category.label), \(count) \(HomeCopy.toLearnLabel.lowercased())",
                           hint: "Filters the cards below by this category") {
            selectedCategory = active ? nil : category
        }
        .accessibilityActions {
            if count > 0 {
                Button("Practice \(category.label)") { startScoped(.category(category)) }
            }
        }
    }

    /// The selected category's counts and its own practice action.
    private func categoryFocus(_ category: GapCategory) -> some View {
        let toLearn = displayedGaps.count
        let mastered = LibraryCatalog.filter(masteredCards, category: category).count
        return HStack(spacing: Space.md) {
            Capsule().fill(category.color).frame(width: 4, height: 28)
                .accessibilityHidden(true)
            Text(HomeCopy.categoryCounts(toLearn: toLearn, mastered: mastered))
                .scaledFont(14, weight: .medium).foregroundStyle(Theme.textSecondary)
                .accessibilityLabel(HomeCopy.categoryCounts(toLearn: toLearn, mastered: mastered, separator: ", "))
            Spacer(minLength: 0)
            if toLearn > 0 {
                Button {
                    startScoped(.category(category))
                } label: {
                    Label("Practice", systemImage: "play.fill")
                }
                .buttonStyle(GlassCapsuleButtonStyle(tint: category.color))
                .accessibilityLabel("Practice \(category.label)")
                .accessibilityHint("Starts a focused lesson on this category")
            }
        }
    }

    private var wordsSection: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            SectionHeader(title: selectedCategory?.label ?? (segment == .phrases ? "Your phrases" : "Your words"),
                          trailing: LibraryCopy.count(displayedGaps.count, of: segment))
            if displayedGaps.isEmpty {
                LibraryEmptyState(segment: segment)
            } else {
                LazyVGrid(columns: twoColumns, spacing: Layout.tileSpacing) {
                    ForEach(shownGaps) { gap in
                        WordTile(gap: gap) {
                            Haptics.tap()
                            openWordDetail(gap)
                        }
                    }
                }
                // The header counts the whole filter, so the rest has to be
                // reachable — the preview is never the only way in. It expands in
                // place rather than pushing a screen (UX-03).
                if displayedGaps.count > Tuning.deckPreviewCount { seeAllButton }
            }
        }
    }

    private var seeAllButton: some View {
        Button {
            Haptics.tap()
            withAnimation(Theme.motion(.easeInOut, reduceMotion: reduceMotion)) { showAllGaps.toggle() }
        } label: {
            Label(showAllGaps ? "Show fewer" : "See all \(displayedGaps.count)",
                  systemImage: showAllGaps ? "chevron.up" : "chevron.down")
        }
        .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
        .accessibilityLabel(showAllGaps ? "Show fewer" : "See all \(LibraryCopy.count(displayedGaps.count, of: segment))")
        .accessibilityHint(showAllGaps
                           ? "Collapses the list back to the first \(Tuning.deckPreviewCount)"
                           : "Shows every card in this filter")
    }

    // MARK: Mastered

    private var masteredSection: some View {
        let mastered = masteredCards
        return VStack(spacing: 0) {
            Button {
                withAnimation(Theme.motion(.easeInOut, reduceMotion: reduceMotion)) { showMastered.toggle() }
            } label: {
                HStack {
                    Image(systemName: "rosette").scaledFont(16).foregroundStyle(Theme.successText)
                        .accessibilityHidden(true)
                    Text("Mastered (\(mastered.count))").scaledFont(16, weight: .semibold).foregroundStyle(Theme.text)
                    Spacer()
                    Image(systemName: showMastered ? "chevron.up" : "chevron.down").foregroundStyle(Theme.textSecondary)
                        .accessibilityHidden(true)
                }
                .padding(Space.lg)
                .frame(minHeight: Theme.minimumHitTarget)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Mastered, \(mastered.count)")
            .accessibilityValue(showMastered ? "Expanded" : "Collapsed")
            .accessibilityHint(showMastered ? "Hides the list" : "Shows the cards you have mastered")
            if showMastered { masteredList(mastered) }
        }
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Layout.listRadius, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: Layout.listRadius, style: .continuous)
            .stroke(Theme.border, lineWidth: 0.5))
    }

    private func openWordDetail(_ gap: GapItem) {
        let access = store.personalLibraryAccess
        let reference = LibraryCardReference(cardID: gap.id, access: access)
        guard store.openLibraryCard(reference, access: access) != nil else { return }
        detailGap = LibraryWordDetailRequest(reference: reference)
    }

    private func masteredList(_ mastered: [GapItem]) -> some View {
        VStack(spacing: 0) {
            ForEach(mastered) { gap in
                Button {
                    Haptics.tap()
                    openWordDetail(gap)
                } label: {
                    masteredRow(gap)
                }
                .buttonStyle(.plain)
                .accessibilityHint("Opens the card's memory detail")
                Divider().overlay(Theme.border)
            }
        }
        .padding(.horizontal, Space.lg).padding(.bottom, Space.sm)
    }

    private func masteredRow(_ gap: GapItem) -> some View {
        HStack {
            Text(gap.frenchWord).scaledFont(15, weight: .semibold).foregroundStyle(Theme.successText)
            Spacer()
            // Same "waiting for its meaning" state as the tiles, so a pending
            // capture never shows a blank.
            if gap.needsTranslation || gap.englishTranslation.isEmpty {
                Pill(text: "Translation pending", color: Theme.warning)
            } else {
                Text(gap.englishTranslation).scaledFont(14).foregroundStyle(Theme.textSecondary)
                    .multilineTextAlignment(.trailing)
            }
        }
        .padding(.vertical, 10)
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Presentations

/// Every sheet, cover and alert the Library raises, kept out of the body so the
/// screen type-checks quickly.
private struct LibraryWordDetailRequest: Identifiable {
    let reference: LibraryCardReference

    var id: String { reference.cardID }
}

private struct LibraryPresentations: ViewModifier {
    let store: AppStore
    @Binding var scopedLesson: AssembledLesson?
    @Binding var detailGap: LibraryWordDetailRequest?
    @Binding var detailConcept: LibraryConcept?
    @Binding var swipeReview: SwipeReviewRequest?
    @Binding var watchRequest: LibraryWatchRequest?
    @Binding var emptyHeadline: String?
    let onConceptPractice: (LibraryConcept) -> Void
    let onConceptSheetDismissed: () -> Void

    func body(content: Content) -> some View {
        content
            .fullScreenCover(item: $scopedLesson) { lesson in
                LessonView(gaps: lesson.gaps, assembled: lesson)
                    .environment(store)
            }
            .fullScreenCover(item: $swipeReview) { request in
                SwipeReviewView(queue: request.queue)
                    .environment(store)
            }
            .fullScreenCover(item: $watchRequest) { request in
                if request.access == store.personalLibraryAccess,
                   store.savedFeedItems.contains(where: { $0.id == request.bookmarkID }) {
                    WatchPlayerView(video: request.video, startAt: request.startAt, window: request.window)
                        .environment(store)
                }
            }
            .sheet(item: $detailGap) { request in
                WordDetailSheet(reference: request.reference)
                    .environment(store)
            }
            .sheet(item: $detailConcept, onDismiss: onConceptSheetDismissed) { concept in
                ConceptDetailSheet(concept: concept, onPractice: onConceptPractice)
                    .environment(store)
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
}

// MARK: - Chips and empty state

/// A filter or segment chip: solid orange when active, glass otherwise.
private struct LibraryChip: View {
    let title: String
    var systemImage: String? = nil
    let count: Int?
    let active: Bool
    let reduceMotion: Bool
    let accessibilityLabel: String
    let hint: String
    let action: () -> Void

    var body: some View {
        Button {
            Haptics.tap()
            withAnimation(Theme.motion(.spring(duration: 0.25), reduceMotion: reduceMotion)) { action() }
        } label: {
            chipLabel
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(accessibilityLabel)
        .accessibilityAddTraits(active ? .isSelected : [])
        .accessibilityHint(hint)
    }

    @ViewBuilder
    private var chipLabel: some View {
        let label = HStack(spacing: 6) {
            if let systemImage {
                Image(systemName: systemImage).scaledFont(13, weight: .semibold)
                    .accessibilityHidden(true)
            }
            Text(title).scaledFont(15, weight: .semibold)
            if let count {
                Text("\(count)").scaledFont(13, weight: .bold)
                    .foregroundStyle(active ? .white.opacity(0.85) : Theme.textSecondary)
            }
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
}

private struct LibraryEmptyState: View {
    let segment: LibrarySegment

    var body: some View {
        VStack(spacing: Space.md) {
            Image(systemName: segment.systemImage)
                .font(.system(size: 28, weight: .semibold))
                .foregroundStyle(Theme.textSecondary)
                .frame(width: 64, height: 64)
                .glassSurface(in: Circle())
                .accessibilityHidden(true)
            Text(segment.emptyTitle).scaledFont(18, weight: .semibold).foregroundStyle(Theme.text)
            Text(segment.emptyLine)
                .scaledFont(15).foregroundStyle(Theme.textSecondary).multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity).padding(.vertical, 36)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Concepts segment

/// Every authored concept with its mastery state and full-lesson pass, filtered
/// by chips, as gradient tiles that open the concept's detail.
private struct LibraryConceptsSection: View {
    let onOpen: (LibraryConcept) -> Void
    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var filter: LibraryConceptFilter = .all

    var body: some View {
        let all = store.libraryConcepts
        let shown = LibraryCatalog.filter(all, by: filter)
        return VStack(alignment: .leading, spacing: Space.md) {
            chips(all)
            SectionHeader(title: filter == .all ? "Grammar skills" : filter.title,
                          trailing: LibraryCopy.count(shown.count, of: .concepts))
            if shown.isEmpty {
                LibraryEmptyState(segment: .concepts)
            } else {
                LazyVGrid(columns: twoColumns, spacing: Layout.tileSpacing) {
                    ForEach(shown) { concept in
                        ConceptTile(concept: concept) {
                            Haptics.tap()
                            onOpen(concept)
                        }
                    }
                }
            }
        }
    }

    private func chips(_ all: [LibraryConcept]) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Space.sm) {
                ForEach(LibraryConceptFilter.chips(for: all)) { f in
                    let count = LibraryCatalog.filter(all, by: f).count
                    LibraryChip(title: f.title, count: count, active: filter == f, reduceMotion: reduceMotion,
                                accessibilityLabel: "\(f.title), \(LibraryCopy.count(count, of: .concepts))",
                                hint: "Filters the skills below") {
                        filter = f
                    }
                }
            }
            .padding(.vertical, 2)
        }
        .scrollClipDisabled()
    }
}

/// One concept as a gradient cover: level, name, status and a mastery bar.
private struct ConceptTile: View {
    let concept: LibraryConcept
    let onOpen: () -> Void

    var body: some View {
        Button(action: onOpen) {
            content
                .padding(14)
                .frame(maxWidth: .infinity, minHeight: Layout.tileMinHeight, alignment: .topLeading)
                .background(cover)
                .clipShape(RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
                .contentShape(RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(concept.spoken)
        .accessibilityValue("\(Int((concept.mastery * 100).rounded())) percent mastery")
        .accessibilityHint("Opens the skill")
        .accessibilityAddTraits(.isButton)
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 6) {
                Text(concept.level.rawValue)
                    .scaledFont(11, weight: .heavy)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .glassSurface(in: Capsule())
                Spacer(minLength: 0)
                if concept.passedFullLesson {
                    Image(systemName: "checkmark.seal.fill")
                        .scaledFont(15, weight: .semibold)
                        .foregroundStyle(Theme.successText)
                }
            }
            Spacer(minLength: 10)
            Text(concept.name)
                .scaledFont(18, weight: .bold)
                .foregroundStyle(.white)
                .lineLimit(3)
                .minimumScaleFactor(0.7)
            HStack(spacing: 4) {
                if concept.status == .slipping {
                    Image(systemName: "arrow.clockwise")
                        .accessibilityHidden(true)
                }
                Text(concept.statusLine)
            }
            .scaledFont(12, weight: .semibold)
            .foregroundStyle(concept.status == .slipping ? Theme.warningText : .white.opacity(0.8))
            .lineLimit(2)
            masteryBar
                .padding(.top, 2)
        }
    }

    private var masteryBar: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(Color.white.opacity(0.22))
                Capsule().fill(Color.white)
                    .frame(width: geo.size.width * CGFloat(min(max(concept.mastery, 0), 1)))
            }
        }
        .frame(height: 5)
    }

    private var cover: some View {
        ZStack {
            LinearGradient(colors: [concept.category.color.opacity(0.9), concept.category.color.opacity(0.45), Theme.card],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            LinearGradient(colors: [.clear, .black.opacity(0.45)], startPoint: .center, endPoint: .bottom)
        }
    }
}

// MARK: - Concept detail sheet

/// One concept in full: its level and category, mastery, whether its full lesson
/// was passed, the summary, and the authored rule, examples and common mistake.
private struct ConceptDetailSheet: View {
    let concept: LibraryConcept
    let onPractice: (LibraryConcept) -> Void
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    private var teaching: FoundationTeachingContent? { FoundationContentLoader.teaching(for: concept.id) }
    private var canPractice: Bool { !store.libraryPracticeIds(conceptId: concept.id).isEmpty }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.xl) {
                topRow
                header
                statusCard
                if let teaching { teachingCard(teaching) }
            }
            .padding(.horizontal, Layout.gutter)
            .padding(.top, Layout.gutter)
            .padding(.bottom, Layout.bottomPadding)
        }
        .scrollIndicators(.hidden)
        .safeAreaInset(edge: .bottom) {
            if canPractice { practiceButton }
        }
        .background(AuraBackground())
        .presentationDragIndicator(.visible)
    }

    private var topRow: some View {
        HStack(spacing: Space.sm) {
            Pill(text: concept.level.rawValue, color: Theme.primary, filled: true)
            Pill(text: concept.category.label, color: concept.category.color)
            Spacer(minLength: 0)
            GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close", size: 40) { dismiss() }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(concept.name)
                .tracking(Layout.titleTracking)
                .scaledFont(30, weight: .bold)
                .foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            if !concept.summary.isEmpty {
                Text(concept.summary)
                    .scaledFont(17)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private var statusCard: some View {
        HStack(spacing: Space.lg) {
            ProgressRing(fraction: concept.mastery, lineWidth: 7, color: concept.category.color) {
                Text("\(Int((concept.mastery * 100).rounded()))%")
                    .scaledFont(15, weight: .heavy)
                    .foregroundStyle(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
            }
            .frame(width: Layout.ringSize, height: Layout.ringSize)
            .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(concept.status.label)
                    .scaledFont(18, weight: .bold)
                    .foregroundStyle(Theme.text)
                Label(concept.passedFullLesson ? LibraryCopy.fullLessonPassed : "Full lesson not passed yet",
                      systemImage: concept.passedFullLesson ? "checkmark.seal.fill" : "circle.dashed")
                    .scaledFont(14, weight: .medium)
                    .foregroundStyle(concept.passedFullLesson ? Theme.successText : Theme.textSecondary)
                if concept.metCards > 0 {
                    Text("\(concept.metCards) card\(concept.metCards == 1 ? "" : "s") in your Library")
                        .scaledFont(13)
                        .foregroundStyle(Theme.textMuted)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(Space.lg)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(concept.spoken)
        .accessibilityValue("\(Int((concept.mastery * 100).rounded())) percent mastery")
    }

    private func teachingCard(_ teaching: FoundationTeachingContent) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text("The rule").scaledFont(13, weight: .semibold).foregroundStyle(Theme.textSecondary)
            Text(teaching.rule)
                .scaledFont(17, weight: .medium)
                .foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
            ForEach(Array(teaching.examples.enumerated()), id: \.offset) { _, example in
                exampleRow(example)
            }
            if let mistake = teaching.commonMistake, !mistake.isEmpty {
                Text("A common mistake").scaledFont(13, weight: .semibold).foregroundStyle(Theme.textSecondary)
                    .padding(.top, Space.xs)
                Text(mistake)
                    .scaledFont(15)
                    .foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Space.lg)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
    }

    private func exampleRow(_ example: FoundationExampleContent) -> some View {
        HStack(alignment: .top, spacing: Space.md) {
            VStack(alignment: .leading, spacing: 2) {
                Text(example.fr)
                    .scaledFont(16, weight: .semibold).italic()
                    .foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
                Text(example.en)
                    .scaledFont(14)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
            SpeakButton(text: example.fr, size: 30)
        }
        .accessibilityElement(children: .combine)
    }

    private var practiceButton: some View {
        Button {
            onPractice(concept)
            dismiss()
        } label: {
            Label("Practice this skill", systemImage: "play.fill")
        }
        .buttonStyle(.okiriPrimary)
        .accessibilityHint("Starts a focused lesson on this skill")
        .padding(.horizontal, Layout.gutter)
        .padding(.vertical, Space.md)
        .background {
            LinearGradient(colors: [Theme.background.opacity(0), Theme.background],
                           startPoint: .top, endPoint: .center)
                .ignoresSafeArea(edges: .bottom)
        }
    }
}

// MARK: - Saved clips segment

/// Cards saved from the feed (`store.savedFeedItems`), filtered by kind. A clip
/// opens in the Watch player at its saved moment; an article opens its original.
private struct LibraryClipsSection: View {
    let onWatch: (YTVideo, Double?, SavedFeedItem) -> Void
    let onSource: (SourceRef) -> Void
    @Environment(AppStore.self) private var store
    @Environment(\.openURL) private var openURL
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var filter: LibraryClipFilter = .all
    @State private var showReturnError = false
    @State private var showOpenError = false
    @State private var openingItem: SavedFeedItem?
    @State private var openingAttempt = 0

    var body: some View {
        let access = store.personalLibraryAccess
        let shown = LibraryCatalog.clips(store.savedFeedItems, filter: filter)
        let pending = (try? store.pendingLibraryMediaReturns(access: access)) ?? []
        return VStack(alignment: .leading, spacing: Space.md) {
            if openingItem != nil && !showOpenError {
                ProgressView("Checking saved item")
            }
            if !pending.isEmpty { pendingReturns(pending, access: access) }
            if !store.savedFeedItems.isEmpty { chips }
            SectionHeader(title: filter == .all ? LibrarySegment.clips.title : filter.title,
                          trailing: LibraryCopy.count(shown.count, of: .clips))
            if shown.isEmpty {
                LibraryEmptyState(segment: .clips)
            } else {
                LazyVGrid(columns: twoColumns, spacing: Layout.tileSpacing) {
                    ForEach(shown) { item in
                        let source = LibraryMediaReturnSource.bookmark(id: item.id, access: access)
                        ClipTile(item: item, onOpen: { beginOpening(item) }, onRemove: { remove(item) },
                                 onReturn: returnAction(source),
                                 onSource: item.sourcePageRef.map { ref in { onSource(ref) } })
                    }
                }
            }
        }
        .task(id: openingAttempt) {
            if let item = openingItem { await open(item) }
        }
        .onChange(of: access) { _, _ in openingItem = nil }
        .alert("Couldn’t update the return request", isPresented: $showReturnError) {
            Button("OK", role: .cancel) {}
        }
        .alert("Couldn’t open the saved item", isPresented: $showOpenError, presenting: openingItem) { item in
            Button("Try again") { beginOpening(item) }
            Button("Close", role: .cancel) { openingItem = nil }
        } message: { _ in
            Text("Its source may be unavailable or the item may have been withdrawn.")
        }
    }

    private func pendingReturns(_ requests: [LibraryPendingMediaReturn], access: LibraryAccess) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            SectionHeader(title: "For You requests")
            ForEach(requests) { request in
                HStack {
                    Text(request.title)
                        .scaledFont(14, weight: .medium)
                    Spacer()
                    Button("Undo") {
                        do {
                            showReturnError = try !store.undoLibraryMediaReturn(requestID: request.id, access: access)
                        } catch {
                            showReturnError = true
                        }
                    }
                    .buttonStyle(.okiriGlass)
                    .accessibilityLabel("Undo return request for \(request.title)")
                }
            }
        }
    }

    /// The return action, only where this source may ask for one (no closure-valued ternary in a view).
    private func returnAction(_ source: LibraryMediaReturnSource) -> (() -> Void)? {
        guard store.canRequestLibraryMediaReturn(source) else { return nil }
        return { requestReturn(source) }
    }

    private func requestReturn(_ source: LibraryMediaReturnSource) {
        do {
            showReturnError = try store.requestLibraryMediaReturn(source) == nil
        } catch {
            showReturnError = true
        }
    }

    private var chips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Space.sm) {
                ForEach(LibraryClipFilter.allCases) { f in
                    let count = LibraryCatalog.clips(store.savedFeedItems, filter: f).count
                    LibraryChip(title: f.title, count: count, active: filter == f, reduceMotion: reduceMotion,
                                accessibilityLabel: "\(f.title), \(count)", hint: "Filters your saved clips") {
                        filter = f
                    }
                }
            }
            .padding(.vertical, 2)
        }
        .scrollClipDisabled()
    }

    private func beginOpening(_ item: SavedFeedItem) {
        openingItem = item
        openingAttempt += 1
    }

    private func open(_ item: SavedFeedItem) async {
        let currentStore = store
        let access = currentStore.personalLibraryAccess
        let destination = SavedClipDestination.of(item)
        if item.checksSourceEntryOnOpen == true, let ref = item.sourcePageRef {
            let entry: SourcePageEntryCheck
            switch destination {
            case .video(let video, _):
                entry = .episode(id: video.videoId, moment: item.videoWindow)
            case .link:
                entry = .article(id: item.id)
            case .unavailable:
                return
            }
            let query = SourcePageQuery(ref: ref, languageCode: store.activeLanguageCode, level: store.learnerLevel,
                                        nativeCode: store.currentLanguagePair.native.code,
                                        countryCode: PlaybackAvailability.deviceCountry())
            let available = await LiveSourcePageSources(routeIsCurrent: { currentStore.personalLibraryAccess == access })
                .entryAvailable(entry, on: query, installId: store.telemetry.installId)
            guard !Task.isCancelled, access == store.personalLibraryAccess, openingItem == item else { return }
            guard available else {
                showOpenError = true
                return
            }
        }
        guard !Task.isCancelled, access == store.personalLibraryAccess,
              store.savedFeedItems.contains(item), openingItem == item else { return }
        switch destination {
        case .video(let video, let startAt):
            guard PlaybackAvailability.isVideoId(video.videoId), !store.feedTaste.isUnplayable(videoId: video.videoId) else {
                showOpenError = true
                return
            }
            Haptics.tap()
            onWatch(video, startAt, item)
        case .link(let url):
            Haptics.tap()
            openURL(url)
        case .unavailable:
            break
        }
        openingItem = nil
    }

    private func remove(_ item: SavedFeedItem) {
        Haptics.tap()
        store.removeSavedClip(id: item.id)
    }
}

/// A saved card as a cover: its thumbnail (or a gradient), the kind's symbol,
/// the title and the creator.
private struct ClipTile: View {
    let item: SavedFeedItem
    let onOpen: () -> Void
    let onRemove: () -> Void
    let onReturn: (() -> Void)?
    let onSource: (() -> Void)?

    private var destination: SavedClipDestination { SavedClipDestination.of(item) }

    var body: some View {
        Button(action: onOpen) {
            ZStack(alignment: .bottomLeading) {
                thumbnail
                LinearGradient(colors: [.clear, .black.opacity(0.75)], startPoint: .center, endPoint: .bottom)
                caption
            }
            .frame(maxWidth: .infinity)
            .frame(height: Layout.clipTileHeight)
            .clipShape(RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .pressable()
        .disabled(!destination.isOpenable)
        .contextMenu {
            if let onReturn {
                Button(action: onReturn) {
                    Label("Show again later", systemImage: "arrow.uturn.forward")
                }
            }
            if let onSource {
                Button(action: onSource) { Label("View source", systemImage: "person.crop.circle") }
            }
            Button(role: .destructive, action: onRemove) {
                Label("Remove from saved", systemImage: "bookmark.slash")
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(item.creator.isEmpty ? item.title : "\(item.title), \(item.creator)")
        .accessibilityHint(hint)
        .accessibilityAddTraits(.isButton)
        .accessibilityAction(named: "Remove from saved", onRemove)
        .accessibilityActions {
            if let onReturn { Button("Show again later", action: onReturn) }
            if let onSource { Button("View source", action: onSource) }
        }
    }

    private var hint: String {
        switch destination {
        case .video: return "Plays the video"
        case .link: return "Opens the original"
        case .unavailable: return "Nothing to open"
        }
    }

    private var caption: some View {
        VStack(alignment: .leading, spacing: 4) {
            Image(systemName: item.tileSymbol)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 30, height: 30)
                .glassSurface(in: Circle())
            Text(item.title)
                .scaledFont(14, weight: .semibold)
                .foregroundStyle(.white)
                .lineLimit(3)
                .multilineTextAlignment(.leading)
            if item.kind.isVideo, item.kind == .short || item.videoWindow != nil || item.checksSourceEntryOnOpen == true {
                Text(item.videoWindow == nil ? "Original" : "Clip")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.white.opacity(0.86))
            }
            if !item.creator.isEmpty {
                Text(item.creator)
                    .scaledFont(12)
                    .foregroundStyle(.white.opacity(0.75))
                    .lineLimit(1)
            }
        }
        .padding(12)
    }

    @ViewBuilder
    private var thumbnail: some View {
        let cover = LinearGradient(colors: [Theme.primary.opacity(0.75), Theme.secondary.opacity(0.6)],
                                   startPoint: .topLeading, endPoint: .bottomTrailing)
        if let thumb = item.thumbnailUrl, !thumb.isEmpty, let url = URL(string: thumb) {
            AsyncImage(url: url) { image in
                image.resizable().aspectRatio(contentMode: .fill)
            } placeholder: {
                cover
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .clipped()
        } else {
            cover
        }
    }
}

// MARK: - Word tile

/// A saved word as a gradient cover: the word, its meaning, "from <source>" and
/// the strength dashes. Tapping opens the word's memory detail.
private struct WordTile: View {
    let gap: GapItem
    let onOpen: () -> Void
    @Environment(AppStore.self) private var store

    private var isAwaitingTranslation: Bool {
        gap.needsTranslation || gap.englishTranslation.isEmpty
    }

    private var urgency: WordUrgency? {
        WordUrgency.of(nextReviewAt: gap.nextReviewAt, needsTranslation: gap.needsTranslation,
                       prerequisiteBlocked: store.isPrerequisiteBlocked(gap), now: Date())
    }

    private var strength: WordStrength { WordStrength(gap) }

    private var summaryLabel: String {
        isAwaitingTranslation ? "\(gap.frenchWord), translation pending"
                              : "\(gap.frenchWord), \(gap.englishTranslation)"
    }

    private var statusValue: String {
        var parts = [HomeCopy.wordSource(gap.sourceType.label)]
        if let urgency { parts.append(urgency.spoken) }
        parts.append(strength.spoken)
        return parts.joined(separator: ", ")
    }

    var body: some View {
        Button(action: onOpen) {
            content
                .padding(14)
                .frame(maxWidth: .infinity, minHeight: Layout.tileMinHeight, alignment: .topLeading)
                .background(cover)
                .clipShape(RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
                .contentShape(RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(summaryLabel)
        .accessibilityValue(statusValue)
        .accessibilityHint("Opens the word's memory detail")
        .accessibilityAddTraits(.isButton)
        .accessibilityAction(named: "Listen") { NaturalVoice.shared.speak(gap.frenchWord) }
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 6) {
                Text(gap.category.label)
                    .scaledFont(11, weight: .bold)
                    .foregroundStyle(.white.opacity(0.85))
                Spacer(minLength: 0)
                if let urgency {
                    Circle().fill(urgency.isOverdue ? Theme.errorText : Color.white)
                        .frame(width: 7, height: 7)
                }
            }
            Spacer(minLength: 10)
            Text(gap.frenchWord)
                .scaledFont(20, weight: .bold)
                .foregroundStyle(.white)
                .lineLimit(2)
                .minimumScaleFactor(0.7)
            if isAwaitingTranslation {
                Text("Translation pending").scaledFont(13, weight: .semibold).foregroundStyle(Theme.warningText)
            } else {
                Text(gap.englishTranslation).scaledFont(13).foregroundStyle(.white.opacity(0.85))
                    .lineLimit(2)
            }
            Text(HomeCopy.wordSource(gap.sourceType.label))
                .scaledFont(12).foregroundStyle(.white.opacity(0.7))
            WordStrengthDashes(strength: strength, litColor: .white, unlitColor: .white.opacity(0.28))
                .padding(.top, 2)
        }
    }

    private var cover: some View {
        ZStack {
            LinearGradient(colors: [gap.category.color.opacity(0.95), gap.category.color.opacity(0.5), Theme.card],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            // Darkens the foot so white text reads on every category colour.
            LinearGradient(colors: [.clear, .black.opacity(0.45)], startPoint: .center, endPoint: .bottom)
        }
    }
}

// MARK: - Word detail sheet

/// One saved word in full: the word large with its audio, the meaning, where it
/// came from, the example, the strength dashes and the memory detail.
private struct WordDetailSheet: View {
    let reference: LibraryCardReference
    @Environment(AppStore.self) private var store

    var body: some View {
        if let word = store.openLibraryCard(reference, access: store.personalLibraryAccess) {
            WordDetail(word: word, reference: reference)
        } else {
            ContentUnavailableView("Card unavailable", systemImage: "rectangle.slash")
        }
    }
}

private struct WordDetail: View {
    let word: GapItem
    let reference: LibraryCardReference
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var showReturnError = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.xl) {
                topRow
                headword
                if let examples = word.reviewedSense?.examples, !examples.isEmpty {
                    reviewedExamples(examples)
                } else if word.contextualSelection == nil, !word.exampleSentence.isEmpty {
                    example
                }
                if let selection = word.contextualSelection { sourceRevisions(selection) }
                let returnSource = LibraryMediaReturnSource.card(reference)
                if store.canRequestLibraryMediaReturn(returnSource) {
                    Button {
                        do {
                            showReturnError = try store.requestLibraryMediaReturn(returnSource) == nil
                        } catch {
                            showReturnError = true
                        }
                    } label: {
                        Label("Request video in For You", systemImage: "arrow.uturn.forward")
                    }
                    .buttonStyle(.okiriGlass)
                }
                strengthRow
                GapDetailPanel(gap: word)
            }
            .padding(.horizontal, Layout.gutter)
            .padding(.top, Layout.gutter)
            .padding(.bottom, Layout.bottomPadding)
        }
        .scrollIndicators(.hidden)
        .background(AuraBackground())
        .presentationDragIndicator(.visible)
        .alert("Couldn’t update the return request", isPresented: $showReturnError) {
            Button("OK", role: .cancel) {}
        }
    }

    private var topRow: some View {
        HStack {
            Pill(text: word.category.label, color: word.category.color)
            Spacer(minLength: 0)
            GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close", size: 40) { dismiss() }
        }
    }

    private var headword: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            HStack(alignment: .center, spacing: Space.md) {
                Text(word.frenchWord)
                    .tracking(Layout.titleTracking)
                    .scaledFont(34, weight: .bold)
                    .foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityAddTraits(.isHeader)
                Spacer(minLength: 0)
                if word.contextualSelection == nil {
                    SpeakButton(text: word.frenchWord, size: 44, surface: .packWord)
                }
            }
            if word.needsTranslation || word.englishTranslation.isEmpty {
                Pill(text: "Translation pending", color: Theme.warning)
            } else {
                Text(word.englishTranslation).scaledFont(19, weight: .medium).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            sourceLine
        }
    }

    private var sourceLine: some View {
        let urgency = WordUrgency.of(nextReviewAt: word.nextReviewAt, needsTranslation: word.needsTranslation,
                                     prerequisiteBlocked: store.isPrerequisiteBlocked(word), now: Date())
        return HStack(spacing: Space.sm) {
            Label(HomeCopy.wordSource(word.sourceType.label), systemImage: word.sourceType.systemImage)
                .scaledFont(13, weight: .medium).foregroundStyle(Theme.textMuted)
            if let urgency {
                Text(urgency.text).scaledFont(12, weight: .semibold).foregroundStyle(urgency.textColor)
                    .padding(.horizontal, 8).padding(.vertical, 3)
                    .background(urgency.color.opacity(0.16)).clipShape(.capsule)
                    .accessibilityLabel(urgency.spoken)
            }
        }
    }

    private var example: some View {
        HStack(alignment: .top, spacing: Space.md) {
            Text(word.exampleSentence)
                .scaledFont(17).italic()
                .foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
            SpeakButton(text: word.exampleSentence, size: 32, surface: .packWord)
        }
        .padding(Space.lg)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
    }

    private var strengthRow: some View {
        let strength = WordStrength(word)
        return HStack(spacing: Space.md) {
            Text("Strength").scaledFont(15, weight: .semibold).foregroundStyle(Theme.text)
            WordStrengthDashes(strength: strength)
            Spacer(minLength: 0)
            Text("\(strength.filled) of \(strength.total) in a row")
                .scaledFont(13).foregroundStyle(Theme.textSecondary)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Strength")
        .accessibilityValue(strength.spoken)
    }

    private func sourceRevisions(_ selection: ContextualCaptureSelection) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            let revisions = Set(selection.spans.map(\.revision)).sorted()
            if !revisions.isEmpty {
                Text(revisions.count == 1 ? "Source revision \(revisions[0])"
                    : "Source revisions \(revisions.joined(separator: ", "))")
                    .scaledFont(13)
                    .foregroundStyle(Theme.textMuted)
            }
        }
    }

    private func reviewedExamples(_ examples: [ReviewedSense.Example]) -> some View {
        DisclosureGroup("Reviewed examples") {
            VStack(alignment: .leading, spacing: Space.md) {
                ForEach(examples, id: \.id) { example in
                    VStack(alignment: .leading, spacing: Space.xs) {
                        Text(example.text).foregroundStyle(Theme.text)
                        if !example.translation.isEmpty {
                            Text(example.translation).foregroundStyle(Theme.textSecondary)
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, Space.sm)
        }
    }
}
