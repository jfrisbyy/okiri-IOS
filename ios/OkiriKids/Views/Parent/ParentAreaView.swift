//
//  ParentAreaView.swift
//  OkiriKids
//
//  The grown-ups area (docs/okiri-kids-spec.md §5.9), only ever shown after ParentGateView:
//  children (add, edit, delete), the family account (parent sign-in, pairing, sync), each child's
//  progress and controls, the parent PIN, about & privacy,
//  content credits, the only links in the app (first-party pages) and "delete all data".
//  This is the only place the app asks for the microphone / speech permission.
//

import Foundation
import SwiftUI
import UIKit

struct ParentAreaView: View {
    let model: KidsAppModel
    let onClose: () -> Void

    @State private var addingChild = false
    @State private var editingPin = false
    @State private var confirmRemovePin = false
    @State private var confirmDeleteAll = false
    @State private var pendingDelete: KidProfile?
    @AppStorage("kids.parent.pinOffered") private var pinOffered = false

    var body: some View {
        NavigationStack {
            List {
                LearnTogetherNowSection(model: model, onClose: onClose)
                childrenSection
                FamilyAccountSection(model: model)
                pinSection
                Section("Subscription") {
                    LabeledContent("Okiri Kids subscription", value: "Coming soon")
                }
                aboutSection
                if let problem = model.loadProblem {
                    Section("Content") {
                        Text(problem)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
                Section {
                    Button("Delete all Okiri Kids data on this device", role: .destructive) {
                        confirmDeleteAll = true
                    }
                } footer: {
                    Text("Removes every child profile, all progress and the PIN from this device.")
                }
            }
            .navigationTitle("Grown-ups")
            .navigationDestination(for: UUID.self) { id in
                ChildDetailView(model: model, childId: id, closeArea: onClose)
            }
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done", action: onClose)
                }
            }
            .sheet(isPresented: $addingChild) {
                ChildEditorView(model: model, profile: nil)
            }
            .sheet(isPresented: $editingPin) {
                ParentPinSheet(model: model)
            }
            .confirmationDialog("Delete this child's profile?", isPresented: deleteChildBinding,
                                titleVisibility: .visible, presenting: pendingDelete) { p in
                Button("Delete \(p.nickname) and their progress", role: .destructive) {
                    model.deleteChild(p.id)
                    pendingDelete = nil
                }
                Button("Cancel", role: .cancel) { pendingDelete = nil }
            } message: { _ in
                Text("Their progress and stickers on this device are removed. This can't be undone.")
            }
            .confirmationDialog("Delete all Okiri Kids data on this device?", isPresented: $confirmDeleteAll,
                                titleVisibility: .visible) {
                Button("Delete everything", role: .destructive) {
                    model.deleteAllData()
                    pinOffered = false
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("Every child profile, all progress and the PIN are removed. This can't be undone.")
            }
            .confirmationDialog("Remove the parent PIN?", isPresented: $confirmRemovePin, titleVisibility: .visible) {
                Button("Remove PIN", role: .destructive) { model.removePin() }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("The grown-up question will still be asked before this area opens.")
            }
        }
    }

    private var deleteChildBinding: Binding<Bool> {
        Binding(get: { pendingDelete != nil }, set: { shown in
            if !shown { pendingDelete = nil }
        })
    }

    // MARK: Sections

    private var childrenSection: some View {
        Section {
            ForEach(model.profiles) { p in
                NavigationLink(value: p.id) {
                    HStack(spacing: 12) {
                        Text(p.avatar).font(.largeTitle)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(p.nickname).font(.headline)
                            Text("Ages \(p.band.parentTitle) · \(languageName(p.language))")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .swipeActions {
                    Button("Delete", role: .destructive) { pendingDelete = p }
                }
            }
            if model.profiles.count < KidsTuning.maxProfiles {
                Button {
                    addingChild = true
                } label: {
                    Label("Add a child", systemImage: "plus.circle")
                }
            }
        } header: {
            Text("Children")
        } footer: {
            Text("Up to \(KidsTuning.maxProfiles) children. Each child's progress is kept separately.")
        }
    }

    private var pinSection: some View {
        Section {
            if model.hasPin {
                Button("Change PIN") { editingPin = true }
                Button("Remove PIN", role: .destructive) { confirmRemovePin = true }
            } else {
                Button("Set a PIN") { editingPin = true }
            }
        } header: {
            Text("Parent PIN")
        } footer: {
            Text("Optional. A 4-digit PIN is asked for after the grown-up question.")
        }
    }

    private var aboutSection: some View {
        Section("About & privacy") {
            NavigationLink("Your family's data") { ParentPrivacyView() }
            NavigationLink("Content credits") { ParentCreditsView() }
            Link(destination: URL(string: "https://okiri.app/kids/privacy")!) {
                Label("Privacy policy", systemImage: "hand.raised")
            }
            Link(destination: URL(string: "https://okiri.app/support")!) {
                Label("Help and contact", systemImage: "questionmark.circle")
            }
        }
    }

    private func languageName(_ code: String) -> String {
        Locale(identifier: "en").localizedString(forLanguageCode: code) ?? code
    }
}

// MARK: - One child

struct ChildDetailView: View {
    let model: KidsAppModel
    let childId: UUID
    var closeArea: () -> Void = {}

    @Environment(\.dismiss) private var dismiss
    @State private var editing = false
    @State private var confirmDelete = false
    @State private var pack: KidsContentPack?
    @State private var bedtimeRhymeId: String?
    @State private var showBedtime = false
    @State private var micNote: String?
    @State private var askingPermission = false

    private var record: KidsProfileRecord? { model.family.record(for: childId) }
    private var controls: KidsControls {
        record?.controls ?? KidsControls.defaults(for: record?.profile.band ?? .early)
    }

    var body: some View {
        Group {
            if let record {
                List {
                    if let summary = model.summary(for: childId) {
                        ParentSummarySections(summary: summary, dailyMinutes: controls.dailyMinutes,
                                              calendar: model.calendar)
                    }
                    LearnTogetherSection(model: model, childId: childId, closeArea: closeArea)
                    timeSection
                    speakingSection(language: record.profile.language)
                    bedtimeSection
                    Section("Profile") {
                        Button("Edit nickname, picture, age or language") { editing = true }
                        Button("Delete \(record.profile.nickname)'s profile", role: .destructive) {
                            confirmDelete = true
                        }
                    }
                }
                .navigationTitle("\(record.profile.avatar) \(record.profile.nickname)")
                .sheet(isPresented: $editing) {
                    ChildEditorView(model: model, profile: record.profile)
                }
                .confirmationDialog("Delete \(record.profile.nickname)'s profile?", isPresented: $confirmDelete,
                                    titleVisibility: .visible) {
                    Button("Delete profile and progress", role: .destructive) {
                        model.deleteChild(childId)
                        dismiss()
                    }
                    Button("Cancel", role: .cancel) {}
                } message: {
                    Text("Their progress and stickers on this device are removed. This can't be undone.")
                }
                .fullScreenCover(isPresented: $showBedtime) {
                    if let id = bedtimeRhymeId {
                        BedtimeView(model: model, rhymeId: id)
                    }
                }
                .task(id: record.profile.language) {
                    loadPack(language: record.profile.language)
                }
            } else {
                Text("This profile was removed.")
                    .foregroundStyle(.secondary)
            }
        }
    }

    // MARK: Controls plumbing (every change goes through model.setControls)

    private func binding<T>(_ keyPath: WritableKeyPath<KidsControls, T>) -> Binding<T> {
        Binding(get: { controls[keyPath: keyPath] }, set: { value in
            var c = controls
            c[keyPath: keyPath] = value
            model.setControls(c, for: childId)
        })
    }

    private var quietHoursOn: Binding<Bool> {
        Binding(get: { controls.quietHours != nil }, set: { on in
            var c = controls
            if on {
                c.quietHours = c.quietHours ?? .standard
            } else {
                c.quietHours = nil
            }
            model.setControls(c, for: childId)
        })
    }

    private func quietTime(start: Bool) -> Binding<Date> {
        Binding(get: {
            let q = controls.quietHours ?? .standard
            let t = start ? q.start : q.end
            return Calendar.current.date(bySettingHour: t.hour, minute: t.minute, second: 0, of: Date()) ?? Date()
        }, set: { date in
            let parts = Calendar.current.dateComponents([.hour, .minute], from: date)
            let t = KidsClockTime(hour: parts.hour ?? 0, minute: parts.minute ?? 0)
            var c = controls
            var q = c.quietHours ?? .standard
            if start {
                q.start = t
            } else {
                q.end = t
            }
            c.quietHours = q
            model.setControls(c, for: childId)
        })
    }

    private var microphoneAllowed: Binding<Bool> {
        Binding(get: { controls.microphoneAllowed }, set: { on in
            if !on {
                var c = controls
                c.microphoneAllowed = false
                model.setControls(c, for: childId)
                micNote = nil
                return
            }
            askingPermission = true
            Task {
                let granted = await model.speech.requestPermission()
                askingPermission = false
                var c = controls
                c.microphoneAllowed = granted
                model.setControls(c, for: childId)
                if granted {
                    micNote = nil
                } else {
                    micNote = "Speech or microphone access is off for Okiri Kids. You can allow it in the Settings app; until then, speaking games use taps."
                }
            }
        })
    }

    // MARK: Sections

    private var timeSection: some View {
        Section {
            Stepper(value: binding(\.dailyMinutes), in: KidsTuning.dailyMinutesRange, step: 5) {
                LabeledContent("Daily play", value: "\(controls.dailyMinutes) min")
            }
            Toggle("Quiet hours", isOn: quietHoursOn)
            if controls.quietHours != nil {
                DatePicker("Quiet from", selection: quietTime(start: true), displayedComponents: .hourAndMinute)
                DatePicker("Until", selection: quietTime(start: false), displayedComponents: .hourAndMinute)
            }
            Toggle("Allow extra play", isOn: binding(\.extraPlayAllowed))
            if controls.extraPlayAllowed {
                Stepper(value: binding(\.extraPlayMinutes), in: 5...30, step: 5) {
                    LabeledContent("Extra play", value: "\(controls.extraPlayMinutes) min")
                }
            }
            if model.activeProfileId == childId, model.session?.canGrantExtraPlay == true {
                Button("Give \(controls.extraPlayMinutes) more minutes now") {
                    model.grantExtraPlay()
                }
            }
        } header: {
            Text("Time & play")
        } footer: {
            Text("When time is up or quiet hours start, the fox goes to sleep gently. Your child never sees a countdown. Extra play is something you give from here, once a day; it never overrides quiet hours.")
        }
    }

    private func speakingSection(language: String) -> some View {
        Section {
            Toggle("Speaking games", isOn: microphoneAllowed)
                .disabled(askingPermission)
            if controls.microphoneAllowed, model.speech.availability(language: language) == .unsupported {
                Text("This device can't recognise \(languageName(language)) speech on the device, so speaking games use taps instead.")
                    .font(.callout)
                    .foregroundStyle(.secondary)
            }
            if let micNote {
                Text(micNote)
                    .font(.callout)
                    .foregroundStyle(.secondary)
                Link("Open Settings", destination: URL(string: UIApplication.openSettingsURLString)!)
            }
        } header: {
            Text("Speaking games")
        } footer: {
            Text("Speech is checked on this device only. Nothing is recorded or sent. Turning this on asks iPhone for microphone and speech permission.")
        }
    }

    private var bedtimeSongs: [KidsRhyme] { Self.bedtimeSongs(in: pack) }

    /// Songs and rhymes that suit 4–6 (the gentlest), for bedtime.
    private static func bedtimeSongs(in pack: KidsContentPack?) -> [KidsRhyme] {
        (pack?.rhymes ?? []).filter { KidsTuning.singAlongKinds.contains($0.kind) && $0.minBand == .early }
    }

    private var bedtimeSection: some View {
        Section {
            Toggle("Bedtime mode for this child", isOn: binding(\.bedtimeModeAllowed))
            if bedtimeSongs.isEmpty {
                Text("No bedtime songs in this language yet.")
                    .foregroundStyle(.secondary)
            } else {
                Picker("Song", selection: $bedtimeRhymeId) {
                    ForEach(bedtimeSongs) { r in
                        Text(r.title).tag(Optional(r.id))
                    }
                }
                Button {
                    showBedtime = true
                } label: {
                    Label("Start bedtime story", systemImage: "moon.stars")
                }
                .disabled(bedtimeRhymeId == nil)
            }
        } header: {
            Text("Bedtime")
        } footer: {
            Text("A dim, slow screen with one song read aloud. No games, no rewards, and no sounds after it ends.")
        }
    }

    private func loadPack(language: String) {
        let loaded: KidsContentPack?
        if model.pack?.language == language {
            loaded = model.pack
        } else {
            loaded = KidsAppModel.bundledPack(language)
        }
        pack = loaded
        let songs = Self.bedtimeSongs(in: loaded)
        if !songs.contains(where: { $0.id == bedtimeRhymeId }) {
            bedtimeRhymeId = songs.first?.id
        }
    }

    private func languageName(_ code: String) -> String {
        Locale(identifier: "en").localizedString(forLanguageCode: code) ?? code
    }
}

// MARK: - Progress (only what the child did or proved: no percentages, no scores)

struct ParentSummarySections: View {
    let summary: ParentSummary
    let dailyMinutes: Int
    let calendar: Calendar

    var body: some View {
        Section {
            LabeledContent("Days played this week", value: "\(summary.daysPlayedThisWeek)")
            LabeledContent("Stickers", value: "\(summary.stickers)")
            ParentMinutesRow(days: summary.minutesPerDay, dailyMinutes: dailyMinutes, calendar: calendar)
                .padding(.vertical, 6)
        } header: {
            Text("This week")
        } footer: {
            Text("Minutes played each day, for the last 7 days.")
        }

        Section {
            if summary.wordsProven.isEmpty {
                Text("No words proven yet. A word counts once it's picked and said or built on two different days.")
                    .font(.callout)
                    .foregroundStyle(.secondary)
            } else {
                ForEach(summary.wordsProven, id: \.id) { w in
                    HStack(spacing: 12) {
                        Text(pictureText(w.picture))
                            .font(.title2)
                            .frame(width: 36)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(w.target).font(.body)
                            if !w.english.isEmpty {
                                Text(w.english)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
            if summary.wordsPractising > 0 {
                Text(summary.wordsPractising == 1
                     ? "1 more word is being practised."
                     : "\(summary.wordsPractising) more words are being practised.")
                    .font(.callout)
                    .foregroundStyle(.secondary)
            }
        } header: {
            Text("Words proven (\(summary.wordsProvenCount))")
        }

        Section("Songs learned") {
            if summary.songsLearned.isEmpty {
                Text("None yet").foregroundStyle(.secondary)
            } else {
                ForEach(summary.songsLearned, id: \.self) { Text($0) }
            }
        }

        Section("Stories finished") {
            if summary.storiesFinished.isEmpty {
                Text("None yet").foregroundStyle(.secondary)
            } else {
                ForEach(summary.storiesFinished, id: \.self) { Text($0) }
            }
        }
    }

    /// Emoji pictures show as-is; bundled art ("asset:…") shows a neutral dot here.
    private func pictureText(_ picture: String) -> String {
        if picture.isEmpty || picture.hasPrefix("asset:") { return "•" }
        return picture
    }
}

/// Seven small bars, oldest day first. A plain picture of time played, not a target to hit.
struct ParentMinutesRow: View {
    let days: [ParentDayMinutes]
    let dailyMinutes: Int
    let calendar: Calendar

    private let barHeight: CGFloat = 64

    var body: some View {
        let top = max(dailyMinutes, days.map(\.minutes).max() ?? 0, 1)
        HStack(alignment: .bottom, spacing: 8) {
            ForEach(days, id: \.day) { d in
                VStack(spacing: 4) {
                    Text("\(d.minutes)")
                        .font(.caption2.monospacedDigit())
                        .foregroundStyle(.secondary)
                    RoundedRectangle(cornerRadius: 4)
                        .fill(d.minutes > 0 ? Color.accentColor : Color.secondary.opacity(0.2))
                        .frame(height: max(3, barHeight * CGFloat(d.minutes) / CGFloat(top)))
                    Text(weekday(d.day))
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("\(weekday(d.day, long: true)): \(d.minutes) minutes")
            }
        }
        .frame(height: barHeight + 40, alignment: .bottom)
    }

    private func weekday(_ key: String, long: Bool = false) -> String {
        guard let date = KidsDay.date(from: key, calendar: calendar) else { return "" }
        if long { return date.formatted(.dateTime.weekday(.wide)) }
        return date.formatted(.dateTime.weekday(.narrow))
    }
}

// MARK: - About & privacy

struct ParentPrivacyView: View {
    var body: some View {
        List {
            Section("What's kept on this device") {
                Text("Each child's nickname, picture, age group and language; which words, songs and stories they've done; stickers; minutes played per day (kept for 90 days); your settings; and your PIN, stored only as a scrambled code.")
            }
            Section("What leaves this device") {
                Text("Nothing, until you choose to set up a family account. If you sign in or pair this device, only each child's nickname, picture, age group and language, your settings for them, and per-day counts (minutes, words proven, songs learned, stories finished) go to Okiri's own servers, so they follow your family to other devices. Never your child's voice, answers, words or stickers, and never to anyone but Okiri.")
            }
            Section("Speech") {
                Text("Speaking games are off until you turn them on here. Speech is checked on this device only. Nothing is recorded, saved or sent, and what was heard is thrown away straight after the check.")
            }
            Section("No ads, no tracking") {
                Text("No ads, no analytics, no tracking and no third-party services. No links, web pages or purchases for children; the few links there are sit here, behind the grown-up question.")
            }
            Section("Deleting") {
                Text("You can delete one child's profile, or everything, at any time from the grown-ups area. Deleting the app also removes it all.")
            }
        }
        .navigationTitle("Your family's data")
    }
}

/// Where every word, rhyme and sentence in the bundled packs came from.
struct ParentCreditsView: View {
    private struct Credit: Identifiable {
        var id: String
        var source: KidsSource
        var items: [String]
    }

    @State private var credits: [Credit] = []

    var body: some View {
        List {
            Section {
                Text("Every word, song and story comes from a source we cite. Songs and rhymes are traditional, public-domain texts copied word for word; web addresses are shown for reference.")
                    .font(.callout)
                    .foregroundStyle(.secondary)
            }
            ForEach(credits) { c in
                Section {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(c.source.title).font(.headline)
                        Text("Licence: \(c.source.licence)").font(.subheadline)
                        if let credit = c.source.credit, !credit.isEmpty {
                            Text(credit).font(.subheadline).foregroundStyle(.secondary)
                        }
                        if let url = c.source.url, !url.isEmpty {
                            Text(url)
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                                .textSelection(.enabled)
                        }
                        Text("Used for: \(c.items.joined(separator: ", "))")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .navigationTitle("Content credits")
        .task { credits = Self.build() }
    }

    private static func build() -> [Credit] {
        var order: [String] = []
        var byKey: [String: Credit] = [:]
        func add(_ source: KidsSource, _ item: String) {
            let key = [source.title, source.licence, source.url ?? "", source.credit ?? ""].joined(separator: "|")
            if byKey[key] == nil {
                order.append(key)
                byKey[key] = Credit(id: key, source: source, items: [])
            }
            if !(byKey[key]?.items.contains(item) ?? true) {
                byKey[key]?.items.append(item)
            }
        }
        for lang in KidsAppModel.availableLanguages {
            guard let pack = KidsAppModel.bundledPack(lang.code) else { continue }
            var wordCounts: [String: (KidsSource, Int)] = [:]
            for w in pack.words {
                let k = w.source.title + "|" + w.source.licence
                wordCounts[k] = (w.source, (wordCounts[k]?.1 ?? 0) + 1)
            }
            for (_, entry) in wordCounts.sorted(by: { $0.key < $1.key }) {
                add(entry.0, "\(lang.name) picture words (\(entry.1))")
            }
            for s in pack.sentences { add(s.source, "\(lang.name) sentences") }
            for r in pack.rhymes { add(r.source, r.title) }
        }
        return order.compactMap { byKey[$0] }
    }
}
