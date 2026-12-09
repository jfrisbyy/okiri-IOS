import Foundation
import SwiftUI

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

    private struct ArchiveRoute: Identifiable {
        let id = UUID()
        let ownerID: String
        let language: String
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
                VStack(alignment: .leading, spacing: Space.xl) {
                    if currentOwner {
                        profile
                        if let summary = store.personalLearningSummary() {
                            nextPractice(summary.reviewsDue)
                            activity(summary.days)
                            evidence(summary)
                            practiceMix(summary)
                        } else {
                            Text("Learning history is unavailable right now.")
                                .font(.subheadline)
                        }
                        action("Library", systemImage: "books.vertical", detail: "Saved words, phrases and moments") {
                            showLibrary = true
                        }
                        action("Your voice", systemImage: "waveform", detail: "Private speaking journals") {
                            let context = store.speakJournalContext
                            archive = ArchiveRoute(ownerID: context.ownerID, language: context.targetLanguage)
                        }
                        action("Profile settings", systemImage: "gearshape") { showSettings = true }
                    } else {
                        ProgressView("Loading your learning history")
                    }
                }
                .padding(Space.lg)
                .frame(maxWidth: 630)
                .frame(maxWidth: .infinity, alignment: .center)
            }
            .background { Theme.feedPaper.ignoresSafeArea() }
            .foregroundStyle(Theme.feedInk)
            .navigationTitle("My learning")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Theme.feedPaper, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.light, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Close", systemImage: "xmark") { dismiss() }
                        .labelStyle(.iconOnly)
                        .tint(Theme.feedForest)
                        .keyboardShortcut(.cancelAction)
                }
            }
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

    private var profile: some View {
        HStack(spacing: Space.md) {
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
            .frame(width: 60, height: 60)
            .clipShape(Circle())
            .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(identity).font(.title2.bold()).accessibilityAddTraits(.isHeader)
                Text(store.profileSummary.learningLine)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Theme.feedForest)
            }
        }
    }

    private var initials: some View {
        ZStack {
            Theme.feedPeach
            if store.isGuest {
                Image(systemName: "person.fill").font(.title2)
            } else {
                Text(identity.split(whereSeparator: \.isWhitespace).prefix(2).compactMap(\.first)
                    .map(String.init).joined().uppercased())
                    .font(.title3.bold())
            }
        }
        .foregroundStyle(Theme.feedForest)
    }

    private func nextPractice(_ due: Int) -> some View {
        let title = due > 0 ? "Review due material" : store.nextSmartTargetConcept()?.name ?? "Continue learning"
        return Button {
            onStart(due > 0 ? .review : .continueLesson)
        } label: {
            HStack(alignment: .center, spacing: Space.md) {
                VStack(alignment: .leading, spacing: Space.xs) {
                    Text("Next practice").font(.subheadline.weight(.medium))
                    Text(title).font(.title3.bold())
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: Space.sm)
                Image(systemName: "arrow.right.circle.fill")
                    .font(.title2)
                    .accessibilityHidden(true)
            }
            .padding(Space.md)
            .foregroundStyle(Theme.feedPaper)
            .background(Theme.feedForest, in: RoundedRectangle(cornerRadius: 20))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
    }

    private func activity(_ days: [PersonalLearningSummary.Day]) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            heading("Last seven days")
            if days.contains(where: \.hasRecord) {
                let peak = max(1, days.map(\.practiceMinutes).max() ?? 0)
                if typeSize.isAccessibilitySize {
                    ForEach(days) { day in
                        HStack {
                            Text(day.date.formatted(.dateTime.weekday(.abbreviated)))
                            Text(dayDescription(day)).foregroundStyle(Theme.feedForest)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.subheadline)
                        .accessibilityElement(children: .combine)
                    }
                } else {
                    HStack(alignment: .bottom, spacing: Space.xs) {
                        ForEach(days) { day in
                            dayButton(day, peak: peak)
                        }
                    }
                    if let day = days.first(where: { $0.date == selectedDay }) {
                        Text(dayDescription(day))
                            .font(.footnote)
                    } else {
                        let total = days.reduce(0) { $0 + $1.practiceMinutes }
                        Text(days.contains(where: \.hasRecordedMinutes) ? "\(total) practice minutes recorded" : "Lesson activity recorded")
                            .font(.footnote)
                    }
                }
            } else {
                Text("No activity has been recorded in the last seven days.").font(.subheadline)
            }
        }
    }

    private func dayButton(_ day: PersonalLearningSummary.Day, peak: Int) -> some View {
        Button {
            selectedDay = day.date
        } label: {
            VStack(spacing: Space.xs) {
                Capsule()
                    .fill(selectedDay == day.date ? Theme.feedPeach : Theme.feedForest.opacity(day.hasRecord ? 1 : 0.18))
                    .frame(width: 12, height: day.hasRecord ? 8 + 36 * CGFloat(day.practiceMinutes) / CGFloat(peak) : 5)
                Text(day.date.formatted(.dateTime.weekday(.narrow)))
                    .font(.caption.weight(.medium))
            }
            .frame(maxWidth: .infinity, minHeight: 64, alignment: .bottom)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(day.date.formatted(.dateTime.weekday(.wide).month().day()))
        .accessibilityValue(dayDescription(day))
        .accessibilityAddTraits(selectedDay == day.date ? .isSelected : [])
    }

    private func dayDescription(_ day: PersonalLearningSummary.Day) -> String {
        guard day.hasRecord else { return "No activity recorded" }
        var parts: [String] = []
        if day.hasRecordedMinutes { parts.append("\(day.practiceMinutes) practice minutes") }
        if let lessons = day.lessons { parts.append("\(lessons) completed lessons") }
        return parts.joined(separator: ", ")
    }

    private func evidence(_ summary: PersonalLearningSummary) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            heading("Learning evidence")
            AdaptiveLearningTiles {
                metric("Unaided recall", value: summary.recalledSkills, empty: "No evidence yet")
                metric("Reviews due", value: summary.reviewsDue)
                metric("Used in context", value: summary.productiveSkills, empty: "No evidence yet")
            }
            Text("Recall and context count skills with accepted answers in this language.")
                .font(.footnote)
        }
    }

    private func practiceMix(_ summary: PersonalLearningSummary) -> some View {
        let minutes = summary.practiceMix
        let lessons = summary.days.compactMap(\.lessonMinutes)
        return VStack(alignment: .leading, spacing: Space.sm) {
            heading("Practice mix")
            if minutes.isEmpty && lessons.isEmpty {
                Text("No practice minutes recorded this week.").font(.subheadline)
            } else {
                ForEach(LearningModality.allCases) { modality in
                    if let count = minutes[modality] {
                        practiceRow(modality.label, systemImage: modality.icon, minutes: count)
                    }
                }
                if !lessons.isEmpty {
                    practiceRow("Lessons", systemImage: "checkmark.square", minutes: lessons.reduce(0, +))
                }
            }
        }
    }

    private func practiceRow(_ label: String, systemImage: String, minutes: Int) -> some View {
        HStack {
            Label(label, systemImage: systemImage)
            Spacer()
            Text("\(minutes) min").monospacedDigit()
        }
        .font(.subheadline)
        .accessibilityElement(children: .combine)
    }

    private func metric(_ title: String, value: Int?, empty: String = "") -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            Text(value.map(String.init) ?? "—").font(.title2.bold()).monospacedDigit()
                .accessibilityLabel(value.map(String.init) ?? empty)
            Text(title).font(.subheadline.weight(.medium))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Space.sm)
        .background(Theme.feedPeach.opacity(0.42), in: RoundedRectangle(cornerRadius: 14))
        .accessibilityElement(children: .combine)
    }

    private func heading(_ title: String) -> some View {
        Text(title).font(.headline).accessibilityAddTraits(.isHeader)
    }

    private func action(_ title: String, systemImage: String, detail: String? = nil,
                        _ perform: @escaping () -> Void) -> some View {
        Button(action: perform) {
            HStack(spacing: Space.md) {
                Image(systemName: systemImage).frame(width: 26).accessibilityHidden(true)
                VStack(alignment: .leading, spacing: Space.xs) {
                    Text(title).font(.headline)
                    if let detail { Text(detail).font(.subheadline) }
                }
                Spacer(minLength: Space.xs)
                Image(systemName: "chevron.right").font(.footnote).accessibilityHidden(true)
            }
            .padding(Space.md)
            .frame(minHeight: 44)
            .background(Theme.feedForest.opacity(0.08), in: RoundedRectangle(cornerRadius: 16))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
    }
}

private struct AdaptiveLearningTiles<Content: View>: View {
    @Environment(\.dynamicTypeSize) private var typeSize
    @ViewBuilder var content: Content

    var body: some View {
        let layout = typeSize >= .xxLarge
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: Space.sm))
            : AnyLayout(HStackLayout(alignment: .top, spacing: Space.sm))
        layout { content }
    }
}
