import Foundation
import SwiftUI

/// The learner's own page ("Personal learning" in the native kit): who they are, the next practice,
/// the last seven days, learning evidence, the practice mix, and the library and voice archive.
struct MyLearningView: View {
    let onStart: (LearnStart) -> Void

    @Environment(AppStore.self) private var store
    @Environment(AuthManager.self) private var auth
    @Environment(\.dismiss) private var dismiss
    @Environment(\.dynamicTypeSize) private var typeSize
    @State private var showLibrary = false
    @State private var showSettings = false
    @State private var archive: ArchiveRoute?
    @State private var selectedDay: Date?
    /// The width of the page's content column, measured, for the kit's proportional figures.
    @State private var contentWidth: CGFloat = 0

    private struct ArchiveRoute: Identifiable {
        let id = UUID()
        let ownerID: String
        let language: String
    }

    private struct MixEntry: Identifiable {
        let id: String
        let label: String
        let minutes: Int
    }

    private enum Layout {
        static let maxContentWidth: CGFloat = 630
        static let identityMinHeight: CGFloat = 84
        static let identitySpacing: CGFloat = 12
        static let avatar: CGFloat = 46
        static let contextButton: CGFloat = 34
        static let contextGlyph: CGFloat = 14
        static let nextRadius: CGFloat = 7
        static let nextMinHeight: CGFloat = 112
        static let nextFigureShare: CGFloat = 0.28
        static let nextFigureFallback: CGFloat = 96
        static let nextArrowDisc: CGFloat = 23
        static let nextArrowGlyph: CGFloat = 10
        static let nextArrowInset: CGFloat = 8
        static let sectionTop: CGFloat = 17
        static let sectionBottom: CGFloat = 9
        static let weekSpacing: CGFloat = 10
        static let weekInset: CGFloat = 6
        static let weekBottom: CGFloat = 7
        static let barArea: CGFloat = 45
        static let barMaxWidth: CGFloat = 30
        static let barBase: CGFloat = 4
        static let barRange: CGFloat = 41
        static let barEmpty: CGFloat = 3
        static let barRadius: CGFloat = 2
        static let metricShares: [CGFloat] = [1.2, 1, 1]
        static let metricInset: CGFloat = 14
        static let metricPadding: CGFloat = 9
        static let mixHeight: CGFloat = 6
        static let mixRadius: CGFloat = 4
        static let mixGap: CGFloat = 2
        static let mixRowSpacing: CGFloat = 6
        static let mixColumnSpacing: CGFloat = 18
        static let rowMinHeight: CGFloat = 51
        static let rowSpacing: CGFloat = 11
        static let rowGlyphBox: CGFloat = 24
        static let mixPalette: [Color] = [Theme.kitMoss, Theme.kitAmber, Theme.kitHoney,
                                          Theme.kitOlive, Theme.kitTeal, Theme.kitSoft]
    }

    private var identity: String {
        guard !store.isGuest else { return "Guest learner" }
        let name = auth.user?.name?.trimmingCharacters(in: .whitespacesAndNewlines)
        return name.flatMap { $0.isEmpty ? nil : $0 } ?? "Learner"
    }

    private var currentOwner: Bool {
        guard !auth.isLoading, !auth.isSigningOut else { return false }
        guard let user = auth.user else { return true }
        return user.id.lowercased() == store.lastSignedInUserId?.lowercased()
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                content
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .onGeometryChange(for: CGFloat.self) { $0.size.width } action: { contentWidth = $0 }
                    .padding(.horizontal, KitMetrics.pageMargin)
                    .padding(.bottom, Space.lg)
                    .frame(maxWidth: Layout.maxContentWidth)
                    .frame(maxWidth: .infinity, alignment: .center)
            }
            .background { Theme.kitPaper.ignoresSafeArea() }
            .foregroundStyle(Theme.kitInk)
            .navigationTitle("My learning")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Theme.kitPaper, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.light, for: .navigationBar)
            .toolbar { toolbarContent }
        }
        .onChange(of: store.learnerActivation) {
            selectedDay = nil
            showLibrary = false
            showSettings = false
            archive = nil
        }
        .fullScreenCover(isPresented: $showLibrary) {
            DeckView(onClose: { showLibrary = false }).environment(store)
        }
        .sheet(isPresented: $showSettings) {
            ProfileView().environment(store)
        }
        .sheet(item: $archive) { route in
            SpeakArchiveView(ownerID: route.ownerID, language: route.language).environment(store)
        }
    }

    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .topBarLeading) {
            Button("Close", systemImage: "chevron.left") { dismiss() }
                .labelStyle(.iconOnly)
                .tint(Theme.kitInk)
                .keyboardShortcut(.cancelAction)
        }
        ToolbarItem(placement: .topBarTrailing) {
            Button("Profile settings", systemImage: "line.3.horizontal") { showSettings = true }
                .labelStyle(.iconOnly)
                .tint(Theme.kitInk)
        }
    }

    @ViewBuilder
    private var content: some View {
        VStack(alignment: .leading, spacing: 0) {
            if currentOwner {
                profile
                if let summary = store.personalLearningSummary() {
                    nextPractice(summary.reviewsDue)
                    activity(summary.days)
                    evidence(summary)
                    practiceMix(summary)
                } else {
                    Text("Learning history is unavailable right now.")
                        .kitSans(15)
                        .padding(.vertical, Layout.sectionTop)
                }
                rows
            } else {
                ProgressView("Loading your learning history")
                    .tint(Theme.kitSoft)
                    .frame(maxWidth: .infinity)
                    .padding(.top, Space.xl)
            }
        }
    }

    private func openArchive() {
        let context = store.speakJournalContext
        archive = ArchiveRoute(ownerID: context.ownerID, language: context.targetLanguage)
    }

    // MARK: Identity

    private var profile: some View {
        HStack(spacing: Layout.identitySpacing) {
            avatar
            VStack(alignment: .leading, spacing: 3) {
                Text(identity)
                    .kitSans(27, weight: .semibold, tight: true)
                    .accessibilityAddTraits(.isHeader)
                Text(store.profileSummary.learningLine)
                    .kitSans(12)
                    .foregroundStyle(Theme.kitSoft)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            voiceButton
        }
        .frame(minHeight: Layout.identityMinHeight)
    }

    private var avatar: some View {
        Group {
            if let raw = auth.user?.avatarURL, let url = URL(string: raw), url.scheme == "https" {
                AsyncImage(url: url) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    initials
                }
            } else {
                initials
            }
        }
        .frame(width: Layout.avatar, height: Layout.avatar)
        .clipShape(Circle())
        .accessibilityHidden(true)
    }

    private var initials: some View {
        ZStack {
            Theme.kitForest
            if store.isGuest {
                Image(systemName: "person.fill").font(.title3)
            } else {
                Text(identity.split(whereSeparator: \.isWhitespace).prefix(2).compactMap(\.first)
                    .map(String.init).joined().uppercased())
                    .kitSans(18, weight: .semibold)
            }
        }
        .foregroundStyle(Theme.kitCream)
    }

    private var voiceButton: some View {
        Button {
            openArchive()
        } label: {
            Image(systemName: "waveform")
                .font(.system(size: Layout.contextGlyph))
                .foregroundStyle(Theme.kitSoft)
                .frame(width: Layout.contextButton, height: Layout.contextButton)
                .overlay { Circle().stroke(Theme.kitRule, lineWidth: KitMetrics.rule) }
                .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Your voice")
        .accessibilityHint("Private speaking journals")
    }

    // MARK: Next practice

    private var nextFigureWidth: CGFloat {
        contentWidth > 0 ? contentWidth * Layout.nextFigureShare : Layout.nextFigureFallback
    }

    private func nextPractice(_ due: Int) -> some View {
        let title = due > 0 ? "Review due material" : store.nextSmartTargetConcept()?.name ?? "Continue learning"
        let support = due > 0 ? "\(due) review\(due == 1 ? "" : "s") ready for you." : "Pick up where you left off."
        return Button {
            onStart(due > 0 ? .review : .continueLesson)
        } label: {
            nextText(title: title, support: support)
                .padding(.top, 12)
                .padding(.leading, 15)
                .padding(.bottom, 13)
                .padding(.trailing, 9 + nextFigureWidth)
                .frame(maxWidth: .infinity, minHeight: Layout.nextMinHeight, alignment: .leading)
                .overlay(alignment: .trailing) { nextFigure }
                .background(Theme.kitForest)
                .clipShape(RoundedRectangle(cornerRadius: Layout.nextRadius))
                .contentShape(RoundedRectangle(cornerRadius: Layout.nextRadius))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
    }

    private func nextText(title: String, support: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Next practice")
                .kitSans(11, weight: .medium)
                .foregroundStyle(Theme.kitPaper.opacity(0.85))
            Text(title)
                .kitDisplay(27)
                .foregroundStyle(Theme.kitCream)
                .lineLimit(3)
                .fixedSize(horizontal: false, vertical: true)
            Text(support)
                .kitSans(12)
                .foregroundStyle(Theme.kitPaper.opacity(0.88))
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var nextFigure: some View {
        Color.clear
            .frame(width: nextFigureWidth)
            .overlay { EditorialCoverArt() }
            .clipped()
            .overlay(alignment: .bottomTrailing) {
                Image(systemName: "arrow.right")
                    .font(.system(size: Layout.nextArrowGlyph, weight: .bold))
                    .foregroundStyle(Theme.kitForest)
                    .frame(width: Layout.nextArrowDisc, height: Layout.nextArrowDisc)
                    .background(Theme.kitCream, in: Circle())
                    .padding(Layout.nextArrowInset)
            }
            .accessibilityHidden(true)
    }

    // MARK: Section header

    private func sectionHeader(_ title: String, total: Int? = nil) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 10) {
            Text(title)
                .kitSans(17, weight: .semibold, tight: true)
                .accessibilityAddTraits(.isHeader)
            Spacer(minLength: 0)
            if let total {
                HStack(alignment: .firstTextBaseline, spacing: 0) {
                    Text("\(total)").kitSans(17, tight: true)
                    Text(" min recorded").kitSans(10).foregroundStyle(Theme.kitSoft)
                }
                .accessibilityElement(children: .combine)
            }
        }
        .padding(.top, Layout.sectionTop)
        .padding(.bottom, Layout.sectionBottom)
    }

    // MARK: Last seven days

    private func activity(_ days: [PersonalLearningSummary.Day]) -> some View {
        let total = days.reduce(0) { $0 + $1.practiceMinutes }
        let hasMinutes = days.contains(where: \.hasRecordedMinutes)
        return VStack(alignment: .leading, spacing: 0) {
            sectionHeader("Last seven days", total: hasMinutes ? total : nil)
            if days.contains(where: \.hasRecord) {
                if typeSize.isAccessibilitySize {
                    accessibleDays(days)
                } else {
                    week(days)
                    KitRule()
                    weekDescription(days, total: total, hasMinutes: hasMinutes)
                }
            } else {
                Text("No activity has been recorded in the last seven days.")
                    .kitSans(15)
            }
        }
    }

    private func accessibleDays(_ days: [PersonalLearningSummary.Day]) -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            ForEach(days) { day in
                HStack {
                    Text(day.date.formatted(.dateTime.weekday(.abbreviated)))
                    Text(dayDescription(day)).foregroundStyle(Theme.kitSoft)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.subheadline)
                .accessibilityElement(children: .combine)
            }
        }
    }

    private func week(_ days: [PersonalLearningSummary.Day]) -> some View {
        let peak = max(1, days.map(\.practiceMinutes).max() ?? 0)
        let today = days.last?.date
        return HStack(alignment: .bottom, spacing: Layout.weekSpacing) {
            ForEach(days) { day in
                dayButton(day, peak: peak, isToday: day.date == today)
            }
        }
        .padding(.horizontal, Layout.weekInset)
        .padding(.bottom, Layout.weekBottom)
    }

    private func weekDescription(_ days: [PersonalLearningSummary.Day], total: Int, hasMinutes: Bool) -> some View {
        Group {
            if let day = days.first(where: { $0.date == selectedDay }) {
                Text(dayDescription(day))
            } else {
                Text(hasMinutes ? "\(total) practice minutes recorded" : "Lesson activity recorded")
            }
        }
        .kitSans(11)
        .foregroundStyle(Theme.kitSoft)
        .padding(.top, 4)
    }

    private func dayButton(_ day: PersonalLearningSummary.Day, peak: Int, isToday: Bool) -> some View {
        let selected = selectedDay == day.date
        return Button {
            selectedDay = day.date
        } label: {
            VStack(spacing: 5) {
                barArea(day, peak: peak, isToday: isToday, selected: selected)
                Text(day.date.formatted(.dateTime.weekday(.narrow)))
                    .kitSans(10)
                    .foregroundStyle(Theme.kitSoft)
            }
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(day.date.formatted(.dateTime.weekday(.wide).month().day()))
        .accessibilityValue(dayDescription(day))
        .accessibilityAddTraits(selected ? .isSelected : [])
    }

    private func barArea(_ day: PersonalLearningSummary.Day, peak: Int, isToday: Bool, selected: Bool) -> some View {
        ZStack(alignment: .bottom) {
            Color.clear
            RoundedRectangle(cornerRadius: Layout.barRadius)
                .fill(barColor(day, isToday: isToday))
                .frame(maxWidth: Layout.barMaxWidth)
                .frame(height: barHeight(day, peak: peak))
        }
        .frame(maxWidth: .infinity)
        .frame(height: Layout.barArea)
        .overlay {
            if selected {
                RoundedRectangle(cornerRadius: 3)
                    .stroke(Theme.kitMoss, style: StrokeStyle(lineWidth: 1, dash: [3, 2]))
            }
        }
    }

    private func barHeight(_ day: PersonalLearningSummary.Day, peak: Int) -> CGFloat {
        guard day.practiceMinutes > 0 else { return Layout.barEmpty }
        return Layout.barBase + Layout.barRange * CGFloat(day.practiceMinutes) / CGFloat(peak)
    }

    private func barColor(_ day: PersonalLearningSummary.Day, isToday: Bool) -> Color {
        guard day.hasRecord else { return Theme.kitRule }
        guard day.practiceMinutes > 0 else { return Theme.kitOlive }
        return isToday ? Theme.kitAmber : Theme.kitMoss
    }

    private func dayDescription(_ day: PersonalLearningSummary.Day) -> String {
        guard day.hasRecord else { return "No activity recorded" }
        var parts: [String] = []
        if day.hasRecordedMinutes { parts.append("\(day.practiceMinutes) practice minutes") }
        if let lessons = day.lessons { parts.append("\(lessons) completed lessons") }
        return parts.joined(separator: ", ")
    }

    // MARK: Learning evidence

    private func evidence(_ summary: PersonalLearningSummary) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            sectionHeader("Learning evidence")
            KitRule()
            metrics(summary)
                .padding(.vertical, Layout.metricPadding)
            KitRule()
            Text("Recall and context count skills with accepted answers in this language.")
                .kitSans(12)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 7)
        }
    }

    @ViewBuilder
    private func metrics(_ summary: PersonalLearningSummary) -> some View {
        if typeSize >= .xxLarge {
            VStack(alignment: .leading, spacing: Layout.metricPadding) {
                metric("Unaided recall", value: summary.recalledSkills, empty: "No evidence yet")
                metric("Reviews due", value: summary.reviewsDue)
                metric("Used in context", value: summary.productiveSkills, empty: "No evidence yet")
            }
        } else {
            HStack(alignment: .top, spacing: 0) {
                metric("Unaided recall", value: summary.recalledSkills, empty: "No evidence yet")
                    .frame(width: metricWidth(0), alignment: .leading)
                dividedMetric(metric("Reviews due", value: summary.reviewsDue), column: 1)
                dividedMetric(metric("Used in context", value: summary.productiveSkills, empty: "No evidence yet"),
                              column: 2)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private func dividedMetric(_ view: some View, column: Int) -> some View {
        view
            .padding(.leading, Layout.metricInset)
            .frame(width: metricWidth(column), alignment: .leading)
            .overlay(alignment: .leading) {
                Rectangle().fill(Theme.kitRule).frame(width: KitMetrics.rule).accessibilityHidden(true)
            }
    }

    /// A metric column's width in the kit's 1.2 : 1 : 1 proportion, once the page has been measured.
    private func metricWidth(_ column: Int) -> CGFloat? {
        guard contentWidth > 0 else { return nil }
        let shares = Layout.metricShares
        return contentWidth * shares[column] / shares.reduce(0, +)
    }

    private func metric(_ title: String, value: Int?, empty: String = "") -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(value.map(String.init) ?? "—")
                .kitDisplay(29)
                .accessibilityLabel(value.map(String.init) ?? empty)
            Text(title)
                .kitSans(11)
                .foregroundStyle(Theme.kitSoft)
        }
        .accessibilityElement(children: .combine)
    }

    // MARK: Practice mix

    private func mixEntries(_ summary: PersonalLearningSummary) -> [MixEntry] {
        let minutes = summary.practiceMix
        var entries: [MixEntry] = LearningModality.allCases.compactMap { modality in
            guard let count = minutes[modality] else { return nil }
            return MixEntry(id: modality.rawValue, label: modality.label, minutes: count)
        }
        let lessons = summary.days.compactMap(\.lessonMinutes)
        if !lessons.isEmpty {
            entries.append(MixEntry(id: "lessons", label: "Lessons", minutes: lessons.reduce(0, +)))
        }
        return entries
    }

    private func mixColor(_ index: Int) -> Color {
        Layout.mixPalette[index % Layout.mixPalette.count]
    }

    private func practiceMix(_ summary: PersonalLearningSummary) -> some View {
        let entries = mixEntries(summary)
        return VStack(alignment: .leading, spacing: 0) {
            sectionHeader("Practice mix")
            if entries.isEmpty {
                Text("No practice minutes recorded this week.").kitSans(15)
            } else {
                mixLine(entries)
                mixKeys(entries)
                    .padding(.top, 10)
            }
        }
        .padding(.bottom, 16)
    }

    private func mixLine(_ entries: [MixEntry]) -> some View {
        let total = max(1, entries.reduce(0) { $0 + $1.minutes })
        let gaps = Layout.mixGap * CGFloat(max(0, entries.count - 1))
        return GeometryReader { geo in
            HStack(spacing: Layout.mixGap) {
                ForEach(Array(entries.enumerated()), id: \.element.id) { index, entry in
                    Rectangle()
                        .fill(mixColor(index))
                        .frame(width: max(0, geo.size.width - gaps) * CGFloat(entry.minutes) / CGFloat(total))
                }
            }
        }
        .frame(height: Layout.mixHeight)
        .background(Theme.kitRule)
        .clipShape(RoundedRectangle(cornerRadius: Layout.mixRadius))
        .accessibilityHidden(true)
    }

    private func mixKeys(_ entries: [MixEntry]) -> some View {
        let count = typeSize.isAccessibilitySize ? 1 : 2
        let columns = Array(repeating: GridItem(.flexible(), spacing: Layout.mixColumnSpacing), count: count)
        return LazyVGrid(columns: columns, alignment: .leading, spacing: Layout.mixRowSpacing) {
            ForEach(Array(entries.enumerated()), id: \.element.id) { index, entry in
                mixKey(entry, color: mixColor(index))
            }
        }
    }

    private func mixKey(_ entry: MixEntry, color: Color) -> some View {
        HStack(spacing: 6) {
            Circle().fill(color).frame(width: 6, height: 6)
            Text(entry.label).kitSans(12)
            Spacer(minLength: 4)
            Text("\(entry.minutes)m")
                .kitSans(11)
                .foregroundStyle(Theme.kitSoft)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(entry.label), \(entry.minutes) minutes")
    }

    // MARK: Rows

    private var rows: some View {
        VStack(alignment: .leading, spacing: 0) {
            action("Library", systemImage: "books.vertical", detail: "Saved words, phrases and moments") {
                showLibrary = true
            }
            action("Your voice", systemImage: "waveform", detail: "Private speaking journals") {
                openArchive()
            }
        }
    }

    private func action(_ title: String, systemImage: String, detail: String,
                        _ perform: @escaping () -> Void) -> some View {
        VStack(spacing: 0) {
            KitRule()
            Button(action: perform) {
                HStack(spacing: Layout.rowSpacing) {
                    Image(systemName: systemImage)
                        .foregroundStyle(Theme.kitMoss)
                        .frame(width: Layout.rowGlyphBox)
                        .accessibilityHidden(true)
                    VStack(alignment: .leading, spacing: 1) {
                        Text(title).kitSans(15, weight: .semibold, tight: true)
                        Text(detail).kitSans(11).foregroundStyle(Theme.kitSoft)
                    }
                    Spacer(minLength: Space.xs)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 11))
                        .foregroundStyle(Theme.kitSoft)
                        .accessibilityHidden(true)
                }
                .padding(.vertical, 7)
                .frame(maxWidth: .infinity, minHeight: Layout.rowMinHeight, alignment: .leading)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityElement(children: .combine)
        }
    }
}
