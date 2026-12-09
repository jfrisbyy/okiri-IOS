//
//  LearnTogetherViews.swift
//  OkiriKids
//
//  Learn-together on the child's screens (docs/okiri-kids-spec.md §5.7; engine: KidsLearnTogether).
//  Every view here draws nothing unless a grown-up started "Play together" in the parent area.
//
//  - LearnTogetherStrip: the small "For the grown-up" line under each game: the step's words from the
//    pack with their English meaning and a tap-to-hear button (the pack's own audio, else the
//    on-device voice). Pack data only; no made-up pronunciation spellings. It also holds the lock
//    that leads, through the gate, to "Stop playing together".
//  - TurnBanner: "Your turn!" / "Grown-up's turn!" in the games that take turns.
//  - LearnTogetherHomeWords: heritage families' "Use these at home today" words on the sleep screen.
//

import SwiftUI

extension StepHost {
    /// The identity a step is hosted with. Turning learn-together on or off restarts the game on
    /// screen in the new mode (from its intro), so a game never switches rules halfway through.
    static func identity(_ step: AdventureStep, together: Bool) -> String {
        together ? step.id + "+together" : step.id
    }
}

// MARK: - The grown-up's hint line

struct LearnTogetherStrip: View {
    let model: KidsAppModel
    let step: AdventureStep

    private var hints: [KidsGrownUpHint] {
        guard let pack = model.pack else { return [] }
        return KidsLearnTogether.hints(for: step, pack: pack)
    }

    var body: some View {
        if model.isLearningTogether {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 8) {
                    Label("For the grown-up", systemImage: "person.2.fill")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(KidsStyle.softInk)
                    Spacer()
                    ParentEntryButton(model: model)
                }
                if !hints.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(hints) { hint in
                                GrownUpHintChip(hint: hint) {
                                    model.audio.say(hint.target, language: model.playLanguage, audio: hint.audio)
                                }
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(
                Rectangle()
                    .fill(KidsStyle.ink.opacity(0.06))
                    .overlay(alignment: .top) {
                        Rectangle().fill(KidsStyle.ink.opacity(0.12)).frame(height: 1)
                    }
                    .ignoresSafeArea(edges: .bottom)
            )
        }
    }
}

/// One hint: the picture, the pack's text, its meaning, and a speaker to hear it.
struct GrownUpHintChip: View {
    let hint: KidsGrownUpHint
    let hear: () -> Void

    var body: some View {
        Button(action: hear) {
            HStack(spacing: 8) {
                if let picture = hint.picture, !picture.isEmpty, !picture.hasPrefix("asset:") {
                    Text(picture)
                        .font(.title3)
                        .accessibilityHidden(true)
                }
                VStack(alignment: .leading, spacing: 1) {
                    Text(hint.target)
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(KidsStyle.ink)
                        .lineLimit(2)
                    Text(hint.english)
                        .font(.caption2)
                        .foregroundStyle(KidsStyle.softInk)
                        .lineLimit(2)
                }
                Image(systemName: "speaker.wave.2.fill")
                    .font(.caption)
                    .foregroundStyle(KidsStyle.accent)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(KidsStyle.card))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(hint.target) means \(hint.english). Tap to hear it.")
    }
}

// MARK: - Whose turn

struct TurnBanner: View {
    let model: KidsAppModel
    let turns: KidsTurns

    private var isChild: Bool { turns.isChildTurn }
    private var text: String { model.foxLine(turns.lineId)?.text ?? "" }
    private var icon: String { isChild ? "star.fill" : "person.fill" }
    private var color: Color { isChild ? KidsStyle.leaf : KidsStyle.sky }

    var body: some View {
        if turns.isTwoPlayer {
            Label(text, systemImage: icon)
                .font(KidsStyle.body)
                .foregroundStyle(KidsStyle.ink)
                .padding(.horizontal, 22)
                .padding(.vertical, 10)
                .background(Capsule().fill(color.opacity(0.85)))
                .padding(.top, 6)
                .frame(maxWidth: .infinity)
                .transition(.scale.combined(with: .opacity))
                .animation(.spring(response: 0.4, dampingFraction: 0.75), value: turns.player)
                .accessibilityLabel(text)
        }
    }
}

// MARK: - Heritage families: "Use these at home today"

struct LearnTogetherHomeWords: View {
    let model: KidsAppModel

    private var words: [KidsWord] {
        guard model.isLearningTogether,
              let record = model.activeRecord, record.controls.speaksLanguageAtHome,
              let adventure = model.session?.adventure, let pack = model.pack else { return [] }
        return KidsLearnTogether.homeWords(adventure: adventure, pack: pack, evidence: record.evidence)
    }

    var body: some View {
        let list = words
        if !list.isEmpty {
            VStack(alignment: .leading, spacing: 8) {
                Label("For the grown-up: use these at home today", systemImage: "house.fill")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(KidsStyle.foxHalo)
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(list) { w in
                            GrownUpHintChip(hint: KidsGrownUpHint(id: w.id, target: w.target, english: w.english,
                                                                  picture: w.picture, audio: w.audio)) {
                                model.sayWordNow(w)
                            }
                        }
                    }
                }
            }
            .padding(12)
            .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color.white.opacity(0.08)))
            .padding(.horizontal, 16)
        }
    }
}
