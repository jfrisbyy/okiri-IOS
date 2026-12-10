//
//  ScenariosView.swift
//  Okiri
//
//  Quick-reference survival guides for real-life situations in France. Type a
//  situation or tap a quick-pick, get a tailored guide (phrases / Q&A / tips),
//  hear phrases aloud, translate & add custom phrases, and save guides.
//

import Foundation
import SwiftUI

/// Drawing values for Scenarios (design tokens, not engine constants).
private enum ScenariosLayout {
    static let cardRadius: CGFloat = 20
    static let panelRadius: CGFloat = 22
    static let coverHeight: CGFloat = 104
    static let fieldHeight: CGFloat = 52
}

struct ScenariosView: View {
    /// Saved guides are persisted through the store (never straight to
    /// `UserDefaults`) so they are backed up with the rest of the record and a
    /// reconcile cannot overwrite a guide the learner just saved (store-2-3).
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private enum Tab: String, CaseIterable { case phrases = "Phrases", qa = "Q & A", tips = "Tips" }

    @State private var query = ""
    @State private var isGenerating = false
    @State private var guide: ScenarioGuide? = nil
    @State private var currentQuery = ""
    @State private var activeTab: Tab = .phrases
    @State private var saved: [SavedScenario] = []
    @State private var customPhrases: [ScenarioPhrase] = []
    /// Why the last guide request failed (E26): shown with its own title, copy and — when it can help — Retry.
    @State private var failure: TalkServiceFailure? = nil
    /// The phrase whose audio is playing right now — cleared as soon as the
    /// voice falls silent, so the speaker glyph never stays lit over silence.
    @State private var playingId: String? = nil
    @State private var voice = NaturalVoice.shared
    @State private var generateTask: Task<Void, Never>? = nil

    // Mini translator
    @State private var translatorOpen = false
    @State private var translateInput = ""
    @State private var translateResult: ScenarioPhrase? = nil
    @State private var isTranslating = false
    @State private var translateNotice: String? = nil

    /// Guides need the AI service; without a key the surface says so up front
    /// and still serves saved guides.
    private var serviceAvailable: Bool { ScenariosService.hasKey }

    @FocusState private var inputFocused: Bool

    private struct QuickPick: Identifiable {
        let id = UUID(); let label: String; let icon: String; let color: Color
    }
    private let quickPicks: [QuickPick] = [
        .init(label: "Restaurant", icon: "cup.and.saucer.fill", color: Color(hex: "D97706")),
        .init(label: "Shopping", icon: "bag.fill", color: Color(hex: "059669")),
        .init(label: "Train Station", icon: "tram.fill", color: Color(hex: "2563EB")),
        .init(label: "Hotel", icon: "bed.double.fill", color: Color(hex: "7C3AED")),
        .init(label: "Doctor", icon: "stethoscope", color: Color(hex: "DC2626")),
        .init(label: "Phone Call", icon: "phone.fill", color: Color(hex: "0891B2")),
        .init(label: "Directions", icon: "map.fill", color: Color(hex: "EA580C")),
        .init(label: "Meeting People", icon: "person.2.fill", color: Color(hex: "DB2777")),
    ]

    /// The kept guide currently on screen, if the learner saved this one or
    /// opened it from Saved Scenarios. Keyed on the guide, never on the words
    /// typed: a regenerated "Restaurant" guide is a different guide, so it must
    /// read as unsaved rather than offer to delete the older one (talkmedia-5-3).
    @State private var currentSavedId: String? = nil

    private var isCurrentSaved: Bool { ScenarioLibrary.contains(currentSavedId, in: saved) }

    /// Teal as TEXT on the dark ground.
    private var tealText: Color { Theme.readableOnTint(Theme.secondary) }

    var body: some View {
        VStack(spacing: 0) {
            header
            ScrollView {
                VStack(spacing: 18) {
                    if isGenerating {
                        loadingCard
                    } else if let guide {
                        resultView(guide)
                    } else {
                        searchView
                    }
                }
                .padding(.horizontal, 18).padding(.top, 8).padding(.bottom, 48)
            }
            .scrollIndicators(.hidden)
            .scrollDismissesKeyboard(.interactively)
        }
        .background { AuraBackground() }
        .onAppear { saved = ScenarioStore.load() }
        .onChange(of: voice.isBusy) { _, busy in
            if !busy { playingId = nil }
        }
        .onDisappear {
            NaturalVoice.shared.stop()
            generateTask?.cancel()
        }
    }

    /// The build has no AI key: an explicit state instead of a dead search box (E26).
    private var unavailableCard: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "bolt.slash.fill").font(.system(.subheadline)).foregroundStyle(Theme.warning).accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 3) {
                Text("New guides aren't available in this build").font(.system(.subheadline, weight: .bold)).foregroundStyle(Theme.text)
                Text("Building a guide needs the AI service, which isn't included here. Guides you saved earlier still open below.")
                    .font(.system(.footnote)).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(14).frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.warningLight).clipShape(.rect(cornerRadius: ScenariosLayout.cardRadius, style: .continuous))
    }

    private var header: some View {
        GlassHeader(
            title: "Scenarios",
            subtitle: "Quick help for real-life situations",
            glow: Theme.tealGradient,
            onLeading: { dismiss() }
        )
    }

    // MARK: - Search view

    private var searchView: some View {
        VStack(alignment: .leading, spacing: 22) {
            if !serviceAvailable { unavailableCard }
            else if store.guestAccess().asksToSignIn, failure == nil { GuestSignInCard(feature: .scenes) }

            HStack(spacing: 10) {
                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass").font(.system(.body)).foregroundStyle(Theme.textMuted).accessibilityHidden(true)
                    TextField("Describe your situation…", text: $query)
                        .font(.system(.callout)).foregroundStyle(Theme.text)
                        .focused($inputFocused)
                        .submitLabel(.search)
                        .onSubmit { generate(query) }
                        .disabled(!serviceAvailable)
                }
                .padding(.horizontal, 16).frame(minHeight: ScenariosLayout.fieldHeight)
                .glassSurface(in: Capsule())

                Button {
                    generate(query)
                } label: {
                    Image(systemName: "sparkles").font(.system(.headline, weight: .semibold)).foregroundStyle(.white)
                        .frame(width: ScenariosLayout.fieldHeight, height: ScenariosLayout.fieldHeight)
                        .background(Theme.primary, in: Circle())
                        .contentShape(Circle())
                }
                .buttonStyle(.plain)
                .disabled(!serviceAvailable || query.trimmingCharacters(in: .whitespaces).isEmpty)
                .opacity(!serviceAvailable || query.trimmingCharacters(in: .whitespaces).isEmpty ? 0.5 : 1)
                .accessibilityLabel("Build a guide")
            }
            .opacity(serviceAvailable ? 1 : 0.6)

            VStack(alignment: .leading, spacing: 12) {
                SectionHeader(title: "Quick scenarios")
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: 12)], spacing: 12) {
                    ForEach(quickPicks) { pick in
                        Button {
                            Haptics.select()
                            query = pick.label
                            generate(pick.label)
                        } label: {
                            CoverCard(title: pick.label, systemImage: pick.icon,
                                      colors: [pick.color, pick.color.opacity(0.55)])
                                .frame(height: ScenariosLayout.coverHeight)
                        }
                        .buttonStyle(.plain)
                        .pressable()
                        .disabled(!serviceAvailable)
                        .opacity(serviceAvailable ? 1 : 0.6)
                        .accessibilityHint("Builds a survival guide for this situation")
                    }
                }
            }

            if failure == .noKey, store.guestAccess().asksToSignIn {
                GuestSignInCard(feature: .scenes)
            } else if let failure {
                VStack(spacing: 10) {
                    Text(failure.title).font(.system(.subheadline, weight: .bold)).foregroundStyle(Theme.text)
                    Text(failure.message).font(.system(.subheadline)).foregroundStyle(Theme.textSecondary).multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)
                    if failure.isRetryable {
                        Button { generate(currentQuery.isEmpty ? query : currentQuery) } label: {
                            Text("Retry")
                        }
                        .buttonStyle(PrimaryCapsuleButtonStyle(fullWidth: false))
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(18)
                .glassSurface(in: RoundedRectangle(cornerRadius: ScenariosLayout.panelRadius, style: .continuous), tint: Theme.error.opacity(0.5))
            }

            if !saved.isEmpty {
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("Saved scenarios").scaledFont(20, weight: .semibold).foregroundStyle(Theme.text)
                            .accessibilityAddTraits(.isHeader)
                        Spacer()
                        GlassPill { Text("\(saved.count)") }
                    }
                    ForEach(saved) { item in
                        Button { openSaved(item) } label: {
                            HStack(spacing: 12) {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(item.guide.title).font(.system(.subheadline, weight: .semibold)).foregroundStyle(Theme.text).lineLimit(1)
                                    Text(item.guide.titleFrench).font(.system(.caption)).foregroundStyle(Theme.textSecondary).lineLimit(1)
                                }
                                Spacer()
                                Button {
                                    deleteSaved(item)
                                } label: {
                                    Image(systemName: "trash").font(.system(.footnote)).foregroundStyle(Theme.textMuted)
                                        .frame(width: 44, height: 44)
                                }
                                .buttonStyle(.plain)
                                .accessibilityLabel("Delete saved guide \(item.guide.title)")
                                Image(systemName: "chevron.right").font(.system(.footnote)).foregroundStyle(Theme.textMuted)
                                    .accessibilityHidden(true)
                            }
                            .padding(.leading, 16).padding(.trailing, 8).padding(.vertical, 6)
                            .glassSurface(in: RoundedRectangle(cornerRadius: ScenariosLayout.cardRadius, style: .continuous))
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("\(item.guide.title), \(item.guide.titleFrench)")
                        .accessibilityHint("Opens this saved guide")
                        .accessibilityAction(named: Text("Delete")) { deleteSaved(item) }
                    }
                }
            }
        }
    }

    private var loadingCard: some View {
        VStack(spacing: 12) {
            ProgressView().tint(Theme.secondary).scaleEffect(1.4).accessibilityHidden(true)
            Text("Building your guide…").font(.system(.body, weight: .semibold)).foregroundStyle(Theme.text).padding(.top, 6)
            Text("Preparing phrases, tips & answers").font(.system(.footnote)).foregroundStyle(Theme.textSecondary)
        }
        .accessibilityElement(children: .combine)
        .frame(maxWidth: .infinity).padding(.vertical, 48)
        .glassSurface(in: RoundedRectangle(cornerRadius: Radius.hero, style: .continuous))
        .padding(.top, 40)
    }

    // MARK: - Result view

    @ViewBuilder
    private func resultView(_ guide: ScenarioGuide) -> some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(guide.title).scaledFont(28, weight: .bold).foregroundStyle(Theme.text)
                    Text(guide.titleFrench).scaledSerifDisplay(18, weight: .medium).foregroundStyle(tealText)
                }
                Spacer()
                Button {
                    toggleSave(guide)
                } label: {
                    Image(systemName: isCurrentSaved ? "bookmark.fill" : "bookmark")
                        .font(.system(.body)).foregroundStyle(.white)
                        .frame(width: 44, height: 44)
                        .glassSurface(in: Circle(), tint: isCurrentSaved ? Theme.secondary : nil, interactive: true)
                        .contentShape(Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(isCurrentSaved ? "Remove from saved guides" : "Save this guide")
            }

            Text(guide.summary).font(.system(.subheadline)).foregroundStyle(Theme.textSecondary).lineSpacing(3)

            tabBar

            switch activeTab {
            case .phrases: phrasesTab(guide)
            case .qa: qaTab(guide)
            case .tips: tipsTab(guide)
            }

            // The translator uses the same key as guide generation; without it the
            // block would only ever show the not-configured notice, so hide it.
            if serviceAvailable { translatorBlock }

            Button {
                Haptics.tap()
                withAnimation(Theme.motion(.spring(response: 0.35, dampingFraction: 0.85), reduceMotion: reduceMotion)) { resetToSearch() }
            } label: {
                Label("New Scenario", systemImage: "magnifyingglass")
            }
            .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
        }
    }

    private var tabBar: some View {
        HStack(spacing: 4) {
            ForEach(Tab.allCases, id: \.self) { tab in
                let active = activeTab == tab
                Button {
                    Haptics.tap()
                    withAnimation(Theme.motion(.spring(response: 0.3, dampingFraction: 0.85), reduceMotion: reduceMotion)) { activeTab = tab }
                } label: {
                    Text(tab.rawValue).font(.system(.footnote, weight: .semibold))
                        .foregroundStyle(active ? .white : Theme.textSecondary)
                        .frame(maxWidth: .infinity).padding(.vertical, 10)
                        .frame(minHeight: Theme.minimumHitTarget)
                        .background(active ? Theme.secondary : .clear, in: Capsule())
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(active ? [.isSelected] : [])
            }
        }
        .padding(4)
        .glassSurface(in: Capsule())
    }

    private func phrasesTab(_ guide: ScenarioGuide) -> some View {
        VStack(spacing: 8) {
            ForEach(Array(guide.keyPhrases.enumerated()), id: \.element.id) { i, phrase in
                phraseCard(phrase, index: i + 1, accent: Theme.secondary, bg: Theme.card)
            }
            if !customPhrases.isEmpty {
                dividerLabel("Your Phrases", icon: "plus", color: Theme.primary)
                ForEach(customPhrases) { phrase in
                    phraseCard(phrase, index: nil, accent: Theme.primary, bg: Theme.primaryLight)
                }
            }
            if !guide.nativeExpressions.isEmpty {
                dividerLabel("Sound Like a Native", icon: "sparkles", color: Theme.warning)
                ForEach(guide.nativeExpressions) { expr in
                    phraseCard(expr, index: nil, accent: Theme.warning, bg: Theme.warningLight)
                }
            }
        }
    }

    private func phraseCard(_ phrase: ScenarioPhrase, index: Int?, accent: Color, bg: Color) -> some View {
        let pid = "phrase-\(phrase.id)"
        return Button {
            play(phrase.french, id: pid)
        } label: {
            HStack(alignment: .top, spacing: 12) {
                ZStack {
                    Circle().fill(accent.opacity(0.24)).frame(width: 30, height: 30)
                    if let index { Text("\(index)").font(.system(.caption, weight: .bold)).foregroundStyle(Theme.readableOnTint(accent)) }
                    else { Image(systemName: "sparkle").font(.system(.caption2)).foregroundStyle(Theme.readableOnTint(accent)) }
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text(phrase.french).scaledFont(17, weight: .semibold).foregroundStyle(Theme.text)
                    Text(phrase.english).font(.system(.footnote)).foregroundStyle(Theme.textSecondary)
                    if !phrase.context.isEmpty {
                        HStack(alignment: .top, spacing: 6) {
                            Circle().fill(accent).frame(width: 4, height: 4).padding(.top, 6)
                            Text(phrase.context).font(.system(.caption)).italic().foregroundStyle(Theme.textSecondary)
                        }
                    }
                }
                Spacer(minLength: 0)
                Image(systemName: "speaker.wave.2.fill").font(.system(.footnote))
                    .foregroundStyle(playingId == pid ? .white : Theme.textSecondary)
                    .frame(width: 32, height: 32)
                    .background(playingId == pid ? accent : Color.white.opacity(0.08))
                    .clipShape(.circle)
                    .accessibilityHidden(true)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(bg)
            .clipShape(.rect(cornerRadius: ScenariosLayout.cardRadius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: ScenariosLayout.cardRadius, style: .continuous).stroke(accent.opacity(0.3), lineWidth: 0.5))
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityLabel("\(phrase.french). \(phrase.english)\(phrase.context.isEmpty ? "" : ". \(phrase.context)")")
        .accessibilityHint(playingId == pid ? "Plays this phrase again" : "Hears this phrase spoken")
    }

    private func qaTab(_ guide: ScenarioGuide) -> some View {
        VStack(spacing: 10) {
            Text("Tap any phrase to hear it spoken").font(.system(.caption)).foregroundStyle(Theme.textSecondary)
                .frame(maxWidth: .infinity, alignment: .leading)
            ForEach(Array(guide.questionsAndAnswers.enumerated()), id: \.element.id) { i, qa in
                VStack(spacing: 0) {
                    qaSection(badge: "They ask", badgeColor: Theme.error, french: qa.question, english: qa.questionEnglish, id: "qaq-\(qa.id)")
                    Rectangle().fill(Theme.border).frame(height: 0.5)
                    qaSection(badge: "You say", badgeColor: Theme.success, french: qa.answer, english: qa.answerEnglish, id: "qaa-\(qa.id)")
                }
                .background(Theme.card)
                .clipShape(.rect(cornerRadius: ScenariosLayout.cardRadius, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: ScenariosLayout.cardRadius, style: .continuous).stroke(Theme.border, lineWidth: 0.5))
            }
        }
    }

    private func qaSection(badge: String, badgeColor: Color, french: String, english: String, id: String) -> some View {
        Button {
            play(french, id: id)
        } label: {
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(badge).font(.system(.caption2, weight: .bold)).foregroundStyle(Theme.readableOnTint(badgeColor))
                        .padding(.horizontal, 8).padding(.vertical, 3)
                        .background(badgeColor.opacity(0.16)).clipShape(.capsule)
                    Spacer()
                    Image(systemName: "speaker.wave.2.fill").font(.system(.caption2))
                        .foregroundStyle(playingId == id ? Theme.readableOnTint(badgeColor) : Theme.textMuted)
                        .accessibilityHidden(true)
                }
                Text(french).scaledFont(17, weight: .semibold).foregroundStyle(Theme.text)
                Text(english).font(.system(.footnote)).foregroundStyle(Theme.textSecondary)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(badge): \(french). \(english)")
        .accessibilityHint(playingId == id ? "Plays this line again" : "Hears this line spoken")
    }

    private func tipsTab(_ guide: ScenarioGuide) -> some View {
        VStack(spacing: 10) {
            ForEach(guide.tips) { tip in
                let style = tipStyle(tip.category)
                VStack(alignment: .leading, spacing: 8) {
                    Text(style.label).font(.system(.caption2, weight: .bold)).foregroundStyle(Theme.readableOnTint(style.color))
                        .padding(.horizontal, 8).padding(.vertical, 3)
                        .background(style.color.opacity(0.16)).clipShape(.capsule)
                    Text(tip.tip).font(.system(.subheadline)).foregroundStyle(Theme.text).lineSpacing(2)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(14)
                .background(Theme.card)
                .clipShape(.rect(cornerRadius: ScenariosLayout.cardRadius, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: ScenariosLayout.cardRadius, style: .continuous).stroke(Theme.border, lineWidth: 0.5))
            }
        }
    }

    private func tipStyle(_ category: String) -> (label: String, color: Color) {
        switch category {
        case "native": return ("Language", Color(hex: "2563EB"))
        case "cultural": return ("Culture", Color(hex: "EA580C"))
        case "practical": return ("Practical", Theme.success)
        default: return (category.capitalized, Theme.textMuted)
        }
    }

    private func dividerLabel(_ text: String, icon: String, color: Color) -> some View {
        HStack(spacing: 10) {
            Rectangle().fill(color.opacity(0.3)).frame(height: 1)
            HStack(spacing: 5) {
                Image(systemName: icon).font(.system(.caption2)).foregroundStyle(Theme.readableOnTint(color))
                Text(text).font(.system(.caption2, weight: .semibold)).foregroundStyle(Theme.readableOnTint(color))
            }
            .padding(.horizontal, 10).padding(.vertical, 4)
            .background(color.opacity(0.12)).clipShape(.capsule)
            Rectangle().fill(color.opacity(0.3)).frame(height: 1)
        }
        .padding(.vertical, 6)
    }

    // MARK: - Mini translator

    @ViewBuilder
    private var translatorBlock: some View {
        if translatorOpen {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Label("Quick Translator", systemImage: "character.bubble").font(.system(.subheadline, weight: .semibold)).foregroundStyle(tealText)
                    Spacer()
                    Button {
                        withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { translatorOpen = false; translateInput = ""; translateResult = nil; translateNotice = nil }
                    } label: {
                        Image(systemName: "xmark").font(.system(.footnote)).foregroundStyle(Theme.textMuted)
                            .frame(width: 44, height: 44)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Close translator")
                }
                if let translateNotice {
                    Text(translateNotice).font(.system(.footnote)).foregroundStyle(Theme.errorText)
                        .fixedSize(horizontal: false, vertical: true)
                }
                HStack(spacing: 10) {
                    TextField("Type in English…", text: $translateInput)
                        .font(.system(.callout)).foregroundStyle(Theme.text)
                        .padding(.horizontal, 14).frame(minHeight: 46)
                        .background(Theme.backgroundTertiary, in: Capsule())
                        .overlay(Capsule().stroke(Theme.border, lineWidth: 0.5))
                        .submitLabel(.go)
                        .onSubmit { Task { await runTranslate() } }
                    Button {
                        Task { await runTranslate() }
                    } label: {
                        ZStack {
                            if isTranslating { ProgressView().tint(.white) }
                            else { Image(systemName: "character.bubble").font(.system(.callout)).foregroundStyle(.white) }
                        }
                        .frame(width: 46, height: 46).background(Theme.secondary, in: Circle())
                    }
                    .buttonStyle(.plain)
                    .disabled(translateInput.trimmingCharacters(in: .whitespaces).isEmpty || isTranslating)
                    .opacity(translateInput.trimmingCharacters(in: .whitespaces).isEmpty ? 0.5 : 1)
                    .accessibilityLabel(isTranslating ? "Translating" : "Translate to French")
                }
                if let translateResult {
                    HStack(alignment: .top, spacing: 10) {
                        Button {
                            play(translateResult.french, id: "translate-result")
                        } label: {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(translateResult.french).font(.system(.callout, weight: .semibold)).foregroundStyle(Theme.text)
                                Text(translateResult.english).font(.system(.footnote)).foregroundStyle(Theme.textSecondary)
                                HStack(spacing: 4) {
                                    Image(systemName: "speaker.wave.2.fill").font(.system(.caption2))
                                    Text("Tap to hear").font(.system(.caption2))
                                }
                                .foregroundStyle(playingId == "translate-result" ? tealText : Theme.textMuted)
                                .padding(.top, 2)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .buttonStyle(.plain)
                        Button {
                            addTranslatedPhrase()
                        } label: {
                            Label("Add", systemImage: "plus").font(.system(.footnote, weight: .semibold)).foregroundStyle(.white)
                                .padding(.horizontal, 12).padding(.vertical, 8)
                                .background(Theme.primary).clipShape(.capsule)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(12)
                    .background(Theme.secondaryLight)
                    .clipShape(.rect(cornerRadius: 16, style: .continuous))
                }
            }
            .padding(16)
            .background(Theme.card)
            .clipShape(.rect(cornerRadius: ScenariosLayout.panelRadius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: ScenariosLayout.panelRadius, style: .continuous).stroke(Theme.secondary.opacity(0.35), lineWidth: 1))
        } else {
            Button {
                Haptics.tap()
                withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { translatorOpen = true }
            } label: {
                Label("Translate & Add Phrase", systemImage: "character.bubble")
            }
            .buttonStyle(GlassCapsuleButtonStyle(tint: Theme.secondary, fullWidth: true))
        }
    }

    // MARK: - Actions

    /// Build a guide. Bounded by `Tuning.scenarioGuideTimeout`; every failure
    /// resolves to a learner-facing state (no key / offline / service / bad reply).
    private func generate(_ q: String) {
        let clean = q.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty, !isGenerating else { return }
        guard serviceAvailable else { failure = .noKey; return }
        Haptics.select()
        inputFocused = false
        currentQuery = clean
        // A new guide is being built: it is not the kept one, even for a
        // situation the learner already saved (talkmedia-5-3).
        currentSavedId = nil
        failure = nil
        customPhrases = []
        translatorOpen = false
        translateInput = ""
        translateResult = nil
        translateNotice = nil
        withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { isGenerating = true; guide = nil }
        generateTask?.cancel()
        generateTask = Task {
            let result = await ScenariosService.generate(for: clean)
            guard !Task.isCancelled else { return }
            withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
                isGenerating = false
                switch result {
                case .success(let built):
                    guide = built
                    activeTab = .phrases
                    Haptics.success()
                case .failure(let why):
                    failure = why
                }
            }
        }
    }

    private func runTranslate() async {
        let text = translateInput.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty, !isTranslating else { return }
        isTranslating = true
        translateNotice = nil
        // Typed API: a failure is a `TranslationFailure`, never a string that could be
        // mistaken for French, spoken aloud, or added to a saved guide.
        let outcome = await TranslationService.translation(of: text, from: .english, to: .french)
        withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) {
            isTranslating = false
            switch outcome {
            case .translated(let raw):
                let french = raw.trimmingCharacters(in: .whitespacesAndNewlines)
                if french.isEmpty || PhraseKey.same(french, text) {
                    translateResult = nil
                    translateNotice = TranslationFailure.serviceError.message
                } else {
                    translateResult = ScenarioPhrase(french: french, english: text, context: ScenarioPhrase.translatorContext)
                }
            case .unavailable(let failure):
                translateResult = nil
                translateNotice = failure == .notConfigured && store.guestAccess().asksToSignIn
                    ? GuestAccessCopy.hint(.translation) : failure.message
            }
        }
    }

    private func addTranslatedPhrase() {
        guard let translateResult else { return }
        Haptics.success()
        customPhrases.append(translateResult)
        // The guide on screen is already kept: write the phrase through to the
        // saved copy so reopening it from Saved Scenarios still has it.
        if let id = currentSavedId, ScenarioLibrary.contains(id, in: saved) {
            saved = ScenarioLibrary.appendPhrase(translateResult, toGuideWith: id, in: saved)
            persistSaved()
        }
        withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) {
            translateInput = ""
            self.translateResult = nil
        }
    }

    /// Tap-to-hear: every tap replays from the start. There is no stop branch —
    /// the previous utterance is cut off by `speak` itself — so a phrase is
    /// always one tap away from being heard again.
    private func play(_ text: String, id: String) {
        guard !text.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        Haptics.tap()
        playingId = id
        NaturalVoice.shared.speak(text)
    }

    private func toggleSave(_ guide: ScenarioGuide) {
        if let id = currentSavedId, ScenarioLibrary.contains(id, in: saved) {
            saved = ScenarioLibrary.remove(id, from: saved)
            currentSavedId = nil
            Haptics.tap()
        } else {
            let result = ScenarioLibrary.save(guide, query: currentQuery, customPhrases: customPhrases, into: saved)
            saved = result.saved
            currentSavedId = result.id
            Haptics.success()
        }
        persistSaved()
    }

    private func deleteSaved(_ item: SavedScenario) {
        Haptics.tap()
        saved = ScenarioLibrary.remove(item.id, from: saved)
        if currentSavedId == item.id { currentSavedId = nil }
        persistSaved()
    }

    /// Hand the encoded guides to the store: it writes the blob, marks the record
    /// dirty and queues the backup (store-2-3).
    private func persistSaved() {
        // Only ever write a blob we actually produced: handing the store nil here
        // would clear the key and lose every saved guide.
        guard let data = ScenarioStore.encoded(saved) else { return }
        store.setSavedScenarios(data)
    }

    private func openSaved(_ item: SavedScenario) {
        Haptics.select()
        withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
            guide = item.guide
            currentQuery = item.query
            currentSavedId = item.id
            activeTab = .phrases
            customPhrases = []
        }
    }

    private func resetToSearch() {
        guide = nil
        query = ""
        currentQuery = ""
        currentSavedId = nil
        customPhrases = []
        translatorOpen = false
        translateInput = ""
        translateResult = nil
        translateNotice = nil
        failure = nil
    }
}
