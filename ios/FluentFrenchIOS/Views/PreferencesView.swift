//
//  PreferencesView.swift
//  FluentFrenchIOS
//
//  Which activities the learner is up for. Reused for the one-time ask (when
//  Reading opens, `AppStore.shouldAskPreferences`) and for later editing from
//  Profile. It never asks the learner to choose topics or content.
//
//  Redesign pass 2 removed daily goals and minute targets, so this screen no
//  longer asks for a daily time budget or a days-per-week goal. Whatever an
//  older build stored for those is kept untouched on save (it still decodes and
//  syncs); only the activities are edited here. A picked activity the store
//  cannot open yet says why, in the store's own words (D2).
//

import SwiftUI

struct PreferencesView: View {
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    /// True when the app asks for preferences on its own — once, when Reading
    /// opens (UX-06) — rather than from Profile: hides the close button, so saving
    /// is the only way on, and leads with the store's intro line.
    let isOnboarding: Bool

    @State private var modalities: Set<LearningModality> = []
    /// Icon tiles grow with the learner's text size so the glyphs inside them
    /// never outgrow their backgrounds; clamped at `Theme.maxChromeScale`.
    @ScaledMetric(relativeTo: .body) private var tileScale: CGFloat = 1
    private var tile: CGFloat { Theme.chromeScale(tileScale) }

    private enum Layout {
        static let rowRadius: CGFloat = 24
        static let iconTile: CGFloat = 44
        static let iconRadius: CGFloat = 14
    }

    var body: some View {
        ZStack {
            AuraBackground()
            ScrollView {
                VStack(alignment: .leading, spacing: Space.xl) {
                    headerBlock
                    activitiesSection
                    Spacer(minLength: Space.sm)
                }
                .padding(Space.xl)
            }
            .safeAreaInset(edge: .bottom) { saveBar }
        }
        .onAppear(perform: hydrate)
    }

    private var headerBlock: some View {
        VStack(alignment: .leading, spacing: 10) {
            if !isOnboarding {
                HStack {
                    Spacer()
                    GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close") { dismiss() }
                        .accessibilityHint("Closes preferences without saving")
                }
            }
            // Asked once, when Reading opens (UX-06, `AppStore.shouldAskPreferences`);
            // the store picks the intro that is true for how Reading opened.
            if isOnboarding {
                Text(store.preferencesAskIntro)
                    .scaledFont(15, weight: .semibold).foregroundStyle(Theme.primaryText)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.top, Space.lg)
            }
            Text(isOnboarding ? "What are you up for?" : "Your activities")
                .scaledFont(32, weight: .heavy).tracking(-0.5).foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            Text("Pick the kinds of practice you enjoy. You always choose what to read, watch or say, and everything stays open whatever you pick.")
                .scaledFont(16).foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    // MARK: - Activities

    private var activitiesSection: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text("Activities")
                .scaledFont(20, weight: .semibold).foregroundStyle(Theme.text)
                .accessibilityAddTraits(.isHeader)
            VStack(spacing: 10) {
                ForEach(LearningModality.allCases) { m in
                    activityRow(m)
                }
            }
        }
    }

    /// What the store says about a picked activity that is not open yet (D2).
    /// `ReadinessCopy` (via the store) is the ONE place that wording lives, so
    /// Preferences never writes its own guess at the rule. Nil when it is open.
    private func lockNote(_ m: LearningModality) -> String? {
        store.unlockCondition(for: m)
    }

    private func activityRow(_ m: LearningModality) -> some View {
        let selected = modalities.contains(m)
        let note = lockNote(m)
        // Only a surface the store cannot open carries the padlock.
        let locked = !store.canOpen(m)
        let shape = RoundedRectangle(cornerRadius: Layout.rowRadius, style: .continuous)
        return Button {
            Haptics.tap()
            if selected { modalities.remove(m) } else { modalities.insert(m) }
        } label: {
            HStack(spacing: 14) {
                Image(systemName: m.icon).scaledFont(18).foregroundStyle(.white)
                    .frame(width: Layout.iconTile * tile, height: Layout.iconTile * tile)
                    .background(RoundedRectangle(cornerRadius: Layout.iconRadius, style: .continuous)
                        .fill(selected ? Theme.primary : Color.white.opacity(0.1)))
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 6) {
                        Text(m.label).scaledFont(17, weight: .semibold).foregroundStyle(Theme.text)
                        if locked {
                            Image(systemName: "lock.fill").scaledFont(11).foregroundStyle(Theme.textMuted)
                                .accessibilityHidden(true)
                        }
                    }
                    Text(m.subtitle).scaledFont(13).foregroundStyle(Theme.textSecondary)
                    if selected, let note {
                        Text(note).scaledFont(12).foregroundStyle(locked ? Theme.warningText : Theme.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                Spacer()
                Image(systemName: selected ? "checkmark.circle.fill" : "circle")
                    .scaledFont(22).foregroundStyle(selected ? Theme.primary : Theme.textMuted)
                    .accessibilityHidden(true)
            }
            .padding(Space.lg)
            .glassSurface(in: shape, tint: selected ? Theme.primary.opacity(0.35) : nil, interactive: true)
            .overlay(shape.stroke(selected ? Theme.primary : .clear, lineWidth: 1.5))
            .contentShape(shape)
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityLabel("\(m.label), \(m.subtitle)\(note.map { ". " + $0 } ?? "")")
        .accessibilityValue(selected ? "Selected" : "Not selected")
        .accessibilityAddTraits(selected ? .isSelected : [])
    }

    // MARK: - Save

    private var saveBar: some View {
        let enabled = !modalities.isEmpty
        return Button {
            guard enabled else { return }
            Haptics.success()
            store.setPreferences(edited)
            dismiss()
        } label: {
            Text(enabled ? (isOnboarding ? "Start learning" : "Save") : "Pick at least one activity")
        }
        .buttonStyle(.okiriPrimary)
        .disabled(!enabled)
        .padding(.horizontal, Space.xl)
        .padding(.vertical, Space.md)
    }

    /// The stored preferences with only the activities replaced: the time budget
    /// and days-per-week goal an older build stored are kept as they were.
    private var edited: UserPreferences {
        var prefs = store.preferences ?? .default
        prefs.modalities = modalities
        return prefs
    }

    private func hydrate() {
        modalities = (store.preferences ?? .default).modalities
    }
}
