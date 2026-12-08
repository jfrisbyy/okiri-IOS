//
//  LearnerProfileViews.swift
//  Okiri
//
//  FE-17 and FE-23 views, thin over the engine:
//   • `FeedProfilingAskCard`: a phased ask as its own card in For you (never over a
//     playing video): a headline pill, the question, its answers as glass capsules
//     (the goals ask as toggles with Done and Skip). Answers go to
//     `FeedModel.answerProfilingAsk`; "Choose a country" opens the news settings.
//   • `LearnerProfileSection` (Feed settings): every answer editable: goals, how much
//     the learner knows (until a placement reads them), the interests they declared,
//     and a row into Kiri's memory.
//   • `KiriMemorySheet`: what Kiri remembers, each fact deletable, "Forget everything",
//     whether Kiri may use its memory and whether it may learn from journals, and
//     "Tell Kiri" quick facts.
//  English UI copy only; the language is named through its config's display name.
//

import Foundation
import SwiftUI

private enum ProfileViewLayout {
    static let railClearance: CGFloat = 76
    static let iconSize: CGFloat = 76
    static let iconGlyph: CGFloat = 32
    static let titleSize: CGFloat = 30
    static let radius: CGFloat = 20
    static let rowMinHeight: CGFloat = 52
}

// MARK: - The ask card

struct FeedProfilingAskCard: View {
    let item: FeedItem
    let ask: ProfilingAsk
    let model: FeedModel
    let insets: FeedChromeInsets

    @State private var answered: ProfilingAnswer? = nil
    @State private var goals: Set<LearnerGoal> = []
    @State private var showNewsSettings = false

    var body: some View {
        ZStack {
            backdrop
            VStack(alignment: .leading, spacing: Space.lg) {
                Spacer(minLength: 0)
                Image(systemName: icon)
                    .font(.system(size: ProfileViewLayout.iconGlyph, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: ProfileViewLayout.iconSize, height: ProfileViewLayout.iconSize)
                    .glassSurface(in: Circle(), tint: Theme.secondary.opacity(0.3))
                    .accessibilityHidden(true)
                GlassPill(tint: Theme.secondary) {
                    Image(systemName: "sparkles")
                    Text(ProfilingCopy.headline)
                }
                .accessibilityElement(children: .combine)
                Text(ProfilingCopy.title(ask, languageName: model.language.displayName))
                    .scaledFont(ProfileViewLayout.titleSize, weight: .heavy)
                    .foregroundStyle(.white)
                    .lineLimit(3)
                    .minimumScaleFactor(0.7)
                    .accessibilityAddTraits(.isHeader)
                Text(ProfilingCopy.detail(ask))
                    .scaledFont(17, weight: .medium)
                    .foregroundStyle(.white.opacity(0.8))
                    .fixedSize(horizontal: false, vertical: true)
                if let answered {
                    Label(answered == .notReally || answered == .skip ? "Got it." : "Thanks. Your feed will follow.",
                          systemImage: "checkmark.circle.fill")
                        .scaledFont(16, weight: .semibold)
                        .foregroundStyle(Theme.successText)
                    Text(ProfilingCopy.skipHint)
                        .scaledFont(14)
                        .foregroundStyle(.white.opacity(0.7))
                } else if ask.id == .goals {
                    goalsPicker
                } else {
                    answers
                }
                Spacer(minLength: 0)
            }
            .padding(.leading, Space.lg)
            .padding(.trailing, ProfileViewLayout.railClearance)
            .padding(.top, insets.top)
            .padding(.bottom, insets.bottom)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .onAppear { answered = model.profilingAnswer(for: item) }
        .sheet(isPresented: $showNewsSettings) {
            ScrollView { NewsPreferencesSection().padding(Space.xl) }
                .background(AuraBackground())
                .presentationDragIndicator(.visible)
        }
    }

    private var icon: String {
        switch ask.id {
        case .moreLikeThis: return "hand.thumbsup.fill"
        case .newsWanted, .newsCountry: return "newspaper.fill"
        case .goals: return "target"
        case .levelBand: return "chart.bar.fill"
        case .followTopic: return "plus.circle.fill"
        }
    }

    private var backdrop: some View {
        ZStack {
            Theme.background
            RadialGradient(colors: [Theme.secondary.opacity(0.5), .clear], center: .center, startRadius: 0, endRadius: 420)
        }
        .accessibilityHidden(true)
    }

    private var answers: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            ForEach(ask.answers, id: \.self) { answer in
                Button {
                    choose(answer)
                } label: {
                    Text(ProfilingCopy.label(answer, ask: ask))
                }
                .buttonStyle(GlassCapsuleButtonStyle(tint: isLeading(answer) ? Theme.primary : nil))
            }
        }
    }

    private var goalsPicker: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            GoalFlowChips(goals: $goals)
            HStack(spacing: Space.sm) {
                Button {
                    choose(.goals)
                } label: {
                    Text(ProfilingCopy.label(.goals, ask: ask))
                }
                .buttonStyle(GlassCapsuleButtonStyle(tint: Theme.primary))
                .disabled(goals.isEmpty)
                Button {
                    choose(.skip)
                } label: {
                    Text(ProfilingCopy.label(.skip, ask: ask))
                }
                .buttonStyle(.okiriGlass)
            }
        }
    }

    private func isLeading(_ answer: ProfilingAnswer) -> Bool {
        answer == .yes || answer == .follow || answer == .settings
    }

    private func choose(_ answer: ProfilingAnswer) {
        Haptics.select()
        guard model.answerProfilingAsk(item, answer: answer, goals: goals) else { return }
        withAnimation(.spring(duration: 0.3)) { answered = answer }
        if answer == .settings { showNewsSettings = true }
    }
}

/// The goals as toggle capsules, two per row.
private struct GoalFlowChips: View {
    @Binding var goals: Set<LearnerGoal>

    var body: some View {
        LazyVGrid(columns: [GridItem(.flexible(), spacing: Space.sm), GridItem(.flexible(), spacing: Space.sm)],
                  alignment: .leading, spacing: Space.sm) {
            ForEach(LearnerGoal.allCases) { goal in
                let on = goals.contains(goal)
                Button {
                    Haptics.select()
                    if on { goals.remove(goal) } else { goals.insert(goal) }
                } label: {
                    Label(goal.label, systemImage: on ? "checkmark" : goal.systemImage)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                }
                .buttonStyle(GlassCapsuleButtonStyle(tint: on ? Theme.primary : nil, fullWidth: true))
                .accessibilityAddTraits(on ? .isSelected : [])
            }
        }
    }
}

// MARK: - Settings: "About you"

struct LearnerProfileSection: View {
    let model: FeedModel

    @Environment(AppStore.self) private var store
    @State private var showMemory = false

    private var profile: LearnerProfile { store.learnerProfile }

    var body: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text("About you")
                .scaledFont(20, weight: .semibold)
                .foregroundStyle(Theme.text)
            VStack(alignment: .leading, spacing: Space.lg) {
                VStack(alignment: .leading, spacing: Space.sm) {
                    Text("Learning \(model.language.displayName) for")
                        .scaledFont(15, weight: .semibold)
                        .foregroundStyle(Theme.text)
                    GoalFlowChips(goals: goalsBinding)
                }
                if !store.hasCompletedAssessment {
                    VStack(alignment: .leading, spacing: Space.sm) {
                        Text("How much you already know")
                            .scaledFont(15, weight: .semibold)
                            .foregroundStyle(Theme.text)
                        Picker("How much you already know", selection: levelBinding) {
                            Text("Not set").tag(LevelSelfReport?.none)
                            ForEach(LevelSelfReport.allCases) { Text($0.label).tag(LevelSelfReport?.some($0)) }
                        }
                        .pickerStyle(.segmented)
                    }
                }
                if !profile.declaredInterests.isEmpty {
                    VStack(alignment: .leading, spacing: Space.sm) {
                        Text("More of")
                            .scaledFont(15, weight: .semibold)
                            .foregroundStyle(Theme.text)
                        ForEach(profile.declaredInterests, id: \.self) { node in
                            HStack {
                                Text(model.tasteTree.label(of: node) ?? "A topic")
                                    .scaledFont(15)
                                    .foregroundStyle(Theme.text)
                                Spacer(minLength: Space.sm)
                                Button {
                                    Haptics.select()
                                    store.removeDeclaredInterest(node)
                                } label: {
                                    Image(systemName: "xmark")
                                }
                                .buttonStyle(.okiriGlass)
                                .accessibilityLabel("Remove \(model.tasteTree.label(of: node) ?? "this topic")")
                            }
                        }
                    }
                }
                Button {
                    Haptics.tap()
                    showMemory = true
                } label: {
                    Label("Kiri's memory (\(profile.activeFacts(at: Date()).count))", systemImage: "brain.head.profile")
                }
                .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
            }
            .padding(Space.lg)
            .glassSurface(in: RoundedRectangle(cornerRadius: ProfileViewLayout.radius, style: .continuous))
            Text("Okiri asks a few light questions in your first week. Change any answer here.")
                .scaledFont(14)
                .foregroundStyle(Theme.textMuted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .sheet(isPresented: $showMemory) {
            KiriMemorySheet(tree: model.tasteTree)
        }
    }

    private var goalsBinding: Binding<Set<LearnerGoal>> {
        Binding(get: { store.learnerProfile.goals }, set: { store.setLearnerGoals($0) })
    }

    private var levelBinding: Binding<LevelSelfReport?> {
        Binding(get: { store.learnerProfile.levelSelfReport }, set: { store.setLevelSelfReport($0) })
    }
}

// MARK: - Kiri's memory

struct KiriMemorySheet: View {
    let tree: FeedTopicTree

    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var confirmForget = false
    @State private var quickFact: KiriQuickFact? = nil

    private var facts: [KiriFact] { store.learnerProfile.activeFacts(at: Date()) }
    private var settings: KiriMemorySettings { store.learnerProfiles.memorySettings }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.xxl) {
                HStack {
                    Text("Kiri's memory")
                        .scaledFont(30, weight: .bold)
                        .foregroundStyle(Theme.text)
                    Spacer(minLength: 0)
                    GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close", size: 40) { dismiss() }
                }
                Text("A few things Kiri remembers about you, to shape your feed and its messages. You can delete any of them. Deleting your account deletes them all.")
                    .scaledFont(15)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                factsList
                tellKiri
                switches
            }
            .padding(.horizontal, Space.xl)
            .padding(.vertical, Space.xl)
        }
        .scrollIndicators(.hidden)
        .background(AuraBackground())
        .presentationDragIndicator(.visible)
        .confirmationDialog("Forget everything Kiri remembers?", isPresented: $confirmForget, titleVisibility: .visible) {
            Button("Forget everything", role: .destructive) {
                Haptics.tap()
                store.forgetAllKiriFacts()
            }
            Button("Cancel", role: .cancel) {}
        }
        .confirmationDialog("For how long?", isPresented: quickFactShown, titleVisibility: .visible) {
            ForEach(KiriQuickFact.durations) { option in
                Button(option.label) {
                    if let quickFact { _ = store.rememberKiriFact(quickFact.proposal(days: option.days), tree: tree) }
                    quickFact = nil
                }
            }
            Button("Cancel", role: .cancel) { quickFact = nil }
        }
    }

    private var quickFactShown: Binding<Bool> {
        Binding(get: { quickFact != nil }, set: { if !$0 { quickFact = nil } })
    }

    @ViewBuilder
    private var factsList: some View {
        VStack(alignment: .leading, spacing: 0) {
            if facts.isEmpty {
                Text("Nothing yet.")
                    .scaledFont(15)
                    .foregroundStyle(Theme.textMuted)
                    .frame(minHeight: ProfileViewLayout.rowMinHeight)
                    .padding(.horizontal, Space.lg)
            } else {
                ForEach(facts) { fact in
                    HStack(spacing: Space.md) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(fact.label)
                                .scaledFont(16, weight: .semibold)
                                .foregroundStyle(Theme.text)
                            Text("Until \(fact.expiry.formatted(date: .abbreviated, time: .omitted))")
                                .scaledFont(13)
                                .foregroundStyle(Theme.textMuted)
                        }
                        Spacer(minLength: Space.sm)
                        Button {
                            Haptics.select()
                            store.forgetKiriFact(fact.id)
                        } label: {
                            Image(systemName: "trash")
                        }
                        .buttonStyle(.okiriGlass)
                        .accessibilityLabel("Forget \(fact.label)")
                    }
                    .frame(minHeight: ProfileViewLayout.rowMinHeight)
                    .padding(.horizontal, Space.lg)
                    if fact.id != facts.last?.id { Divider().overlay(Theme.border).padding(.leading, Space.lg) }
                }
            }
        }
        .padding(.vertical, Space.sm)
        .glassSurface(in: RoundedRectangle(cornerRadius: ProfileViewLayout.radius, style: .continuous))
        if !facts.isEmpty {
            Button("Forget everything", role: .destructive) { confirmForget = true }
                .buttonStyle(.okiriGlass)
        }
    }

    private var tellKiri: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text("Tell Kiri")
                .scaledFont(20, weight: .semibold)
                .foregroundStyle(Theme.text)
            ForEach(KiriQuickFact.allCases) { fact in
                Button {
                    Haptics.tap()
                    quickFact = fact
                } label: {
                    Label(fact.label, systemImage: fact.goal.systemImage)
                }
                .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
                .disabled(!settings.usesMemory)
            }
        }
    }

    private var switches: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Toggle("Kiri may use what it remembers", isOn: Binding(
                get: { settings.usesMemory }, set: { store.setKiriMemory(usesMemory: $0) }))
            Toggle("Kiri may remember things from my journals", isOn: Binding(
                get: { settings.remembersJournals }, set: { store.setKiriMemory(remembersJournals: $0) }))
            Text("Kiri's messages are written with AI services only after you allow them in Privacy. Journals are never used unless you turn this on.")
                .scaledFont(13)
                .foregroundStyle(Theme.textMuted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .scaledFont(15, weight: .semibold)
        .foregroundStyle(Theme.text)
        .tint(Theme.primary)
        .padding(Space.lg)
        .glassSurface(in: RoundedRectangle(cornerRadius: ProfileViewLayout.radius, style: .continuous))
    }
}
