//
//  AccentView.swift
//  FluentFrenchIOS
//
//  Pronunciation practice — browse sound categories, then step through word
//  cards with phonetics, hints, and a listen button. Scored recording lives in
//  Speak; this page says so honestly and lets the learner save a word to the
//  deck under its pronunciation concept (E25).
//

import SwiftUI

/// Drawing values for Accent (design tokens, not engine constants).
private enum AccentLayout {
    static let cardRadius: CGFloat = 22
    static let heroRadius: CGFloat = 28
    static let tileRadius: CGFloat = 18
    static let tileSize: CGFloat = 60
    static let badgeSize: CGFloat = 64
    static let speakSize: CGFloat = 60
}

/// The pink-to-violet wash of the Accent section.
private let accentGradient = LinearGradient(colors: [Color(hex: "EC4899"), Color(hex: "8B5CF6")],
                                            startPoint: .topLeading, endPoint: .bottomTrailing)

struct AccentView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// 1 at the default text size; the emoji tile grows with the emoji inside it.
    @ScaledMetric private var typeScale: CGFloat = 1
    @State private var selected: PronunciationCategory? = nil

    var body: some View {
        Group {
            if let selected {
                AccentPracticeView(
                    category: selected,
                    onBack: {
                        withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { self.selected = nil }
                    }
                )
            } else {
                catalog
            }
        }
        .background { AuraBackground() }
    }

    private var catalog: some View {
        VStack(spacing: 0) {
            header
            ScrollView {
                VStack(spacing: 14) {
                    ForEach(PronunciationData.categories) { cat in
                        Button {
                            Haptics.select()
                            withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
                                selected = cat
                            }
                        } label: {
                            categoryCard(cat)
                        }
                        .buttonStyle(.plain)
                        .pressable()
                        .accessibilityLabel("\(cat.name), \(cat.detail)")
                        .accessibilityValue("\(cat.difficulty), \(cat.words.count) words")
                        .accessibilityHint("Opens practice for this sound")
                    }
                }
                .padding(.horizontal, 18).padding(.top, 8).padding(.bottom, 44)
            }
            .scrollIndicators(.hidden)
        }
    }

    private var header: some View {
        GlassHeader(
            title: "Accent",
            subtitle: "Master French sounds, one at a time",
            glow: accentGradient,
            onLeading: { dismiss() }
        )
    }

    private func categoryCard(_ cat: PronunciationCategory) -> some View {
        HStack(spacing: 14) {
            Text(cat.emoji).scaledFont(30)
                .frame(width: AccentLayout.tileSize * Theme.chromeScale(typeScale),
                       height: AccentLayout.tileSize * Theme.chromeScale(typeScale))
                .background(LinearGradient(colors: [cat.color, cat.color.opacity(0.5)],
                                           startPoint: .topLeading, endPoint: .bottomTrailing))
                .clipShape(.rect(cornerRadius: AccentLayout.tileRadius, style: .continuous))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 4) {
                Text(cat.name).scaledFont(18, weight: .bold).foregroundStyle(Theme.text)
                Text(cat.detail).scaledFont(13).foregroundStyle(Theme.textSecondary)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                HStack(spacing: 8) {
                    Pill(text: cat.difficulty, color: cat.color)
                    Text("\(cat.words.count) words").scaledFont(12).foregroundStyle(Theme.textSecondary)
                }
                .padding(.top, 2)
            }
            Spacer(minLength: 4)
            Image(systemName: "chevron.right").scaledFont(14, weight: .semibold).foregroundStyle(Theme.textSecondary)
                .accessibilityHidden(true)
        }
        .padding(14)
        .frame(maxWidth: .infinity)
        .background(Theme.card)
        .clipShape(.rect(cornerRadius: AccentLayout.cardRadius, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AccentLayout.cardRadius, style: .continuous).stroke(Theme.border, lineWidth: 0.5))
    }
}

// MARK: - Practice flow

private struct AccentPracticeView: View {
    let category: PronunciationCategory
    let onBack: () -> Void

    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// 1 at the default text size; the round header buttons and the waveform
    /// badge grow with it so their glyphs stay centred.
    @ScaledMetric private var typeScale: CGFloat = 1
    @State private var index: Int = 0
    @State private var mastered: Set<String> = []
    @State private var showTips = false
    /// The word being saved to the deck (E25).
    @State private var captureDraft: CaptureDraft? = nil

    private var word: PronunciationWord { category.words[index] }
    /// The category's colour as TEXT on the dark ground.
    private var categoryText: Color { Theme.readableOnTint(category.color) }
    private var progress: Double { Double(index + 1) / Double(category.words.count) }

    /// The taxonomy concept this sound category is evidence of (nil when none
    /// fits). The map lives on the model, view-free (read-11-7).
    private var conceptId: String? { category.conceptId }

    /// What saving a practice word stores: the word, its meaning, the plain-English
    /// sound hint as the pronunciation and the IPA (labelled) in the explanation —
    /// a pronunciation gap at A1.
    ///
    /// The lesson prints `pronunciation` under the French word, and every other
    /// card there carries a sound-it-out spelling — the gloss service is told never
    /// to send IPA — so a card from this page must not be the one that shows a
    /// beginner "/ʒɑ̃.bɔ̃/" with no way to read it (read-4-5).
    private func draft(for w: PronunciationWord) -> CaptureDraft {
        CaptureDraft(
            frenchWord: w.word,
            englishTranslation: w.translation,
            explanation: "IPA \(w.ipa). \(w.audioHint)",
            pronunciation: w.audioHint,
            sourceType: .reading,
            sourceTab: "accent",
            sourceLevel: .A1,
            category: .pronunciation,
            conceptId: conceptId
        )
    }

    var body: some View {
        VStack(spacing: 0) {
            header
            ScrollView {
                VStack(spacing: 18) {
                    wordCard
                    if showTips { tipsCard }
                    recordCard
                }
                .padding(.horizontal, 16).padding(.top, 18).padding(.bottom, 40)
            }
            .scrollIndicators(.hidden)
            navBar
        }
        .sheet(item: $captureDraft) { draft in
            CaptureSheet(draft: draft, accent: category.color)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                GlassCircleButton(systemImage: "chevron.left", accessibilityLabel: "Back to sound categories") {
                    Haptics.tap(); onBack()
                }
                Spacer()
                GlassCircleButton(systemImage: "lightbulb.fill",
                                  accessibilityLabel: showTips ? "Hide tips" : "Show tips",
                                  tint: showTips ? category.color : nil) {
                    Haptics.tap()
                    withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { showTips.toggle() }
                }
                .accessibilityHint("Tips for making this sound")
            }
            Text(category.name).scaledFont(30, weight: .bold).foregroundStyle(Theme.text)
                .accessibilityAddTraits(.isHeader)
            progressRow
        }
        .padding(.horizontal, 20).padding(.top, 6).padding(.bottom, 12)
        .background(alignment: .top) {
            LinearGradient(colors: [category.color.opacity(0.45), .clear], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea(edges: .top)
                .allowsHitTesting(false)
                .accessibilityHidden(true)
        }
    }

    private var progressRow: some View {
        HStack(spacing: 10) {
            Text("\(index + 1) / \(category.words.count)").scaledFont(13, weight: .semibold).foregroundStyle(Theme.textSecondary)
                .accessibilityLabel("Word \(index + 1) of \(category.words.count)")
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.white.opacity(0.16)).frame(height: 5)
                    Capsule().fill(category.color).frame(width: geo.size.width * progress, height: 5)
                }
            }
            .frame(height: 5)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Progress through this sound")
            .accessibilityValue("\(Int((progress * 100).rounded())) percent")
            GlassPill {
                Image(systemName: "checkmark").accessibilityHidden(true)
                Text("\(mastered.count)")
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(mastered.count) practiced")
        }
    }

    private var wordCard: some View {
        VStack(spacing: 10) {
            if mastered.contains(word.id) {
                HStack(spacing: 6) {
                    Image(systemName: "checkmark.seal.fill").scaledFont(13).accessibilityHidden(true)
                    Text("Practiced").scaledFont(12, weight: .semibold)
                }
                .foregroundStyle(Theme.successText)
                .accessibilityElement(children: .combine)
            }
            Text(word.word).scaledSerifDisplay(48, weight: .bold).foregroundStyle(Theme.text)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            Text(word.ipa).scaledFont(20, weight: .medium, design: .monospaced).foregroundStyle(categoryText)
                .accessibilityLabel("Phonetic spelling")
                .accessibilityValue(word.ipa)
            Text(word.translation).scaledFont(18).foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            SpeakButton(text: word.word, size: AccentLayout.speakSize).padding(.top, 6)
            HStack(alignment: .top, spacing: 8) {
                Image(systemName: "info.circle.fill").scaledFont(13).foregroundStyle(categoryText)
                    .accessibilityHidden(true)
                Text(word.audioHint).scaledFont(14).foregroundStyle(Theme.textSecondary)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .accessibilityElement(children: .combine)
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(category.color.opacity(0.14))
            .clipShape(.rect(cornerRadius: 16, style: .continuous))
            .padding(.top, 8)
        }
        .padding(.horizontal, 20).padding(.vertical, 26)
        .frame(maxWidth: .infinity)
        .glassSurface(in: RoundedRectangle(cornerRadius: AccentLayout.heroRadius, style: .continuous))
        .id(word.id)
        // Reduce Motion: cards cross-fade instead of sliding in from the side.
        .transition(reduceMotion
                    ? AnyTransition.opacity
                    : .asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity),
                                  removal: .move(edge: .leading).combined(with: .opacity)))
    }

    private var tipsCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: "lightbulb.fill").scaledFont(13).foregroundStyle(categoryText)
                    .accessibilityHidden(true)
                Text("Tips").scaledFont(17, weight: .bold).foregroundStyle(Theme.text)
                    .accessibilityAddTraits(.isHeader)
            }
            ForEach(Array(category.tips.enumerated()), id: \.offset) { _, tip in
                HStack(alignment: .top, spacing: 8) {
                    Circle().fill(category.color).frame(width: 5, height: 5).padding(.top, 7)
                        .accessibilityHidden(true)
                    Text(tip).scaledFont(15).foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.card)
        .clipShape(.rect(cornerRadius: AccentLayout.cardRadius, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AccentLayout.cardRadius, style: .continuous).stroke(Theme.border, lineWidth: 0.5))
        .transition(reduceMotion ? AnyTransition.opacity : .opacity.combined(with: .move(edge: .top)))
    }

    /// What the deck button says: already saved, the same word in English (no card
    /// to make), or an invitation to save.
    private func saveTitle(saved: Bool, selfGlossed: Bool) -> String {
        if saved { return HomeCopy.inMyWords }
        return selfGlossed ? "Same word in English" : HomeCopy.saveToMyWords
    }

    private func saveSymbol(saved: Bool, selfGlossed: Bool) -> String {
        if saved { return "checkmark.circle.fill" }
        return selfGlossed ? "equal.circle.fill" : "plus.circle.fill"
    }

    private var recordCard: some View {
        let saved = store.hasGap(forWord: word.word)
        // "important", "Paris" and "restaurant" are spelled the same in English:
        // the store refuses a card whose meaning is its own headword, so the page
        // says so here instead of opening a sheet that cannot save (read-8-2).
        let selfGlossed = !saved && draft(for: word).isSelfGlossed
        let saveTint: Color? = saved ? Theme.success : (selfGlossed ? nil : category.color)
        return VStack(spacing: 12) {
            Image(systemName: "waveform").scaledFont(26).foregroundStyle(categoryText)
                .frame(width: AccentLayout.badgeSize * Theme.chromeScale(typeScale),
                       height: AccentLayout.badgeSize * Theme.chromeScale(typeScale))
                .background(category.color.opacity(0.2)).clipShape(.circle)
                .accessibilityHidden(true)
            Text("Say it out loud").font(.headline).foregroundStyle(Theme.text)
                .multilineTextAlignment(.center)
            Text("Listen, repeat, and mark it when it feels right. Scored pronunciation practice lives in Speak.")
                .font(.subheadline).foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            Button { Haptics.success(); markMastered() } label: {
                Text("Mark as practiced")
            }
            .buttonStyle(.okiriPrimary)
            .accessibilityHint("Marks this word as practiced and moves to the next one")
            .padding(.top, 4)
            Button {
                guard !saved, !selfGlossed else { return }
                Haptics.tap()
                captureDraft = draft(for: word)
            } label: {
                Label(saveTitle(saved: saved, selfGlossed: selfGlossed),
                      systemImage: saveSymbol(saved: saved, selfGlossed: selfGlossed))
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(saved ? Theme.successText : (selfGlossed ? Theme.textSecondary : .white))
                    .frame(maxWidth: .infinity).frame(minHeight: Theme.minimumHitTarget)
                    .padding(.vertical, 2)
                    .glassSurface(in: Capsule(), tint: saveTint)
            }
            .buttonStyle(.plain)
            .disabled(saved || selfGlossed)
            .accessibilityLabel(saved ? HomeCopy.itemAlreadyInMyWords(word.word)
                                : (selfGlossed ? "\(word.word) is the same word in English"
                                   : HomeCopy.saveItemToMyWords(word.word)))
            .accessibilityHint(saved ? ""
                               : (selfGlossed ? "Practice the sound here; there is nothing to review as a card"
                                  : HomeCopy.addsToMyWords("word")))
        }
        .padding(20)
        .frame(maxWidth: .infinity)
        .background(Theme.card)
        .clipShape(.rect(cornerRadius: AccentLayout.cardRadius, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: AccentLayout.cardRadius, style: .continuous).stroke(Theme.border, lineWidth: 0.5))
    }

    private var navBar: some View {
        HStack(spacing: 12) {
            navButton(icon: "chevron.left", label: "Previous", enabled: index > 0) {
                withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) { index -= 1 }
            }
            navButton(icon: "chevron.right", label: "Next", enabled: index < category.words.count - 1, trailing: true) {
                withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) { index += 1 }
            }
        }
        .padding(.horizontal, 16).padding(.top, 10).padding(.bottom, 16)
    }

    private func navButton(icon: String, label: String, enabled: Bool, trailing: Bool = false, action: @escaping () -> Void) -> some View {
        Button { Haptics.tap(); action() } label: {
            HStack(spacing: 6) {
                if !trailing { Image(systemName: icon).scaledFont(13, weight: .bold).accessibilityHidden(true) }
                Text(label).scaledFont(15, weight: .semibold)
                if trailing { Image(systemName: icon).scaledFont(13, weight: .bold).accessibilityHidden(true) }
            }
        }
        .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
        .disabled(!enabled)
    }

    private func markMastered() {
        mastered.insert(word.id)
        if index < category.words.count - 1 {
            withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) { index += 1 }
        }
    }
}
