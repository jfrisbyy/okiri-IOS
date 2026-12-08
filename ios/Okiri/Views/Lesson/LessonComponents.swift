//
//  LessonComponents.swift
//  Okiri
//
//  Small pieces shared by the lesson stages, in the redesign's story style
//  (docs/redesign-spec.md, "Lessons"): the top bar (story segments, glass close
//  button), the glass card every stage centres on, the orange
//  primary and glass secondary capsules, the "Hear it" capsule, tip chips, the
//  "Got it!" flash, the missed-items list and highlighted example text.
//  Dynamic Type sizes and accessibility labels throughout (C21).
//

import Foundation
import SwiftUI

/// Design values shared by the lesson stages (not engine constants).
enum LessonLayout {
    /// Corner radius of the big glass cards (teaching, question, intro).
    static let cardRadius: CGFloat = 28
    /// Corner radius of answer rows and inner panels.
    static let rowRadius: CGFloat = 22
    /// Corner radius of a panel inside a card (examples, tips).
    static let panelRadius: CGFloat = 18
    /// The screen's side gutter.
    static let gutter: CGFloat = Space.xl
    /// The fill of a panel that sits inside a glass card: a light wash, not a
    /// second layer of glass.
    static let panelFill = Color.white.opacity(0.07)
    /// The French headline on a teaching card.
    static let frenchHero: CGFloat = 34
    /// The French on an example line.
    static let frenchLine: CGFloat = 20
    /// The prompt on a question card.
    static let prompt: CGFloat = 26
    /// A screen title.
    static let title: CGFloat = 32
}

// MARK: - Cards

extension View {
    /// The lesson's big glass card: generous padding inside Liquid Glass. A
    /// `minHeight` lets a card fill the space it is given (a teaching page, the
    /// middle of the practice screen) instead of floating in it.
    func lessonCard(padding: CGFloat = Space.xl, tint: Color? = nil, minHeight: CGFloat? = nil,
                    alignment: Alignment = .topLeading) -> some View {
        self
            .padding(padding)
            .frame(maxWidth: .infinity, minHeight: minHeight, alignment: alignment)
            .glassSurface(in: RoundedRectangle(cornerRadius: LessonLayout.cardRadius, style: .continuous), tint: tint)
    }

    /// A panel inside a glass card: a soft wash with rounded corners.
    func lessonPanel(fill: Color = LessonLayout.panelFill, padding: CGFloat = Space.lg) -> some View {
        self
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(fill, in: RoundedRectangle(cornerRadius: LessonLayout.panelRadius, style: .continuous))
    }
}

/// A small heading inside a card ("Examples", "In context"): sentence case, not
/// tracked capitals.
struct LessonSectionLabel: View {
    let text: String
    var color: Color = Theme.textSecondary

    var body: some View {
        Text(text)
            .scaledFont(14, weight: .semibold)
            .foregroundStyle(color)
            .accessibilityAddTraits(.isHeader)
    }
}

// MARK: - Buttons

/// The one primary action: the orange capsule.
struct LessonPrimaryButton: View {
    let title: String
    var enabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
        }
        .buttonStyle(.okiriPrimary)
        .disabled(!enabled)
    }
}

/// A secondary action: a full-width glass capsule.
struct LessonSecondaryButton: View {
    let title: String
    var systemImage: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if let systemImage {
                    Image(systemName: systemImage).accessibilityHidden(true)
                }
                Text(title)
            }
        }
        .buttonStyle(GlassCapsuleButtonStyle(fullWidth: true))
    }
}

/// A plain text action for the way out when two filled buttons already lead
/// ("Done" under "Practice these now" and "Next lesson"), so the exit never
/// looks like a third way forward.
struct LessonTertiaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .scaledFont(15, weight: .semibold)
                .foregroundStyle(Theme.textSecondary)
                .frame(maxWidth: .infinity)
                .frame(minHeight: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

/// The glass close button at the top of every stage.
struct LessonCloseButton: View {
    let action: () -> Void

    var body: some View {
        GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close lesson", action: action)
            .accessibilityHint("Leaves this lesson")
    }
}

/// "Hear it": a glass capsule that reads French aloud, the same audio and the
/// same stop-on-second-tap behaviour as `SpeakButton`.
struct LessonHearItButton: View {
    let text: String
    var title: String = "Hear it"
    /// Where the line is spoken from (task #41): a lesson line, voiced once and shared.
    var surface: VoiceSurface = .lessonLine
    /// Identifies this button's own utterance among all the speak buttons on screen.
    @State private var identity = UUID()

    private var isPlaying: Bool { NaturalVoice.shared.owner == identity && NaturalVoice.shared.isBusy }

    var body: some View {
        Button {
            if isPlaying {
                NaturalVoice.shared.stop()
            } else {
                NaturalVoice.shared.speak(text, surface: surface, owner: identity)
            }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: isPlaying ? "stop.fill" : "speaker.wave.2.fill")
                    .foregroundStyle(Theme.primaryText)
                    .accessibilityHidden(true)
                Text(isPlaying ? "Stop" : title)
            }
        }
        .buttonStyle(.okiriGlass)
        .accessibilityLabel(isPlaying ? "Stop" : "Listen")
        .accessibilityHint(isPlaying ? "Stops the audio" : "Reads the French aloud")
    }
}

// MARK: - Top bar

/// Where a story-style stage is: how many segments, which one is current and how
/// full it is (1 once the current step is done).
struct LessonSteps: Equatable {
    var count: Int
    var current: Int
    var fill: Double
}

/// The top of every stage: story segments across, then the glass close button
/// and whatever the stage puts on the right.
struct LessonTopBar<Trailing: View>: View {
    var steps: LessonSteps? = nil
    /// Overrides the segments' "Step n of m" for VoiceOver (practice reads a percent).
    var stepsAccessibilityLabel: String? = nil
    var stepsAccessibilityValue: String? = nil
    let onClose: () -> Void
    @ViewBuilder var trailing: () -> Trailing

    var body: some View {
        VStack(spacing: Space.md) {
            if let steps, steps.count > 0 {
                segments(steps)
            }
            HStack(spacing: Space.sm) {
                LessonCloseButton(action: onClose)
                Spacer(minLength: Space.sm)
                trailing()
            }
        }
        .padding(.horizontal, LessonLayout.gutter)
        .padding(.top, Space.sm)
    }

    @ViewBuilder
    private func segments(_ steps: LessonSteps) -> some View {
        let bar = StorySegmentsBar(count: steps.count, current: steps.current, progress: steps.fill)
            .reducedMotionAnimation(.spring(response: 0.45, dampingFraction: 0.85), value: steps)
        if let label = stepsAccessibilityLabel {
            bar
                .accessibilityLabel(label)
                .accessibilityValue(stepsAccessibilityValue ?? "")
        } else {
            bar
        }
    }
}

extension LessonTopBar where Trailing == EmptyView {
    init(steps: LessonSteps? = nil, onClose: @escaping () -> Void) {
        self.init(steps: steps, onClose: onClose, trailing: { EmptyView() })
    }
}

// MARK: - Practice chrome

/// A live number in the practice bar ("4 in a row", "30 XP") as a glass pill.
struct LessonStatChip: View {
    let icon: String
    let color: Color
    let value: String
    let label: String
    var pop: Bool = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        GlassPill {
            Image(systemName: icon).foregroundStyle(color).accessibilityHidden(true)
            Text(value).monospacedDigit()
            Text(label)
                .scaledFont(12, weight: .medium)
                .foregroundStyle(Color.white.opacity(0.72))
        }
        .scaleEffect(pop && !reduceMotion ? 1.18 : 1)
        .reducedMotionAnimation(.spring(response: 0.3, dampingFraction: 0.5), value: pop)
        .accessibilityElement(children: .combine)
    }
}

/// The "Got it!" flash: a green-tinted glass capsule rising over the stage.
struct LessonFlashOverlay: View {
    let title: String
    let subtitle: String
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        VStack {
            Spacer()
            HStack(spacing: 10) {
                Image(systemName: "checkmark.seal.fill")
                    .scaledFont(22, weight: .bold)
                    .foregroundStyle(Theme.successText)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 1) {
                    Text(title).scaledFont(17, weight: .bold).foregroundStyle(.white)
                    Text(subtitle).scaledFont(14, weight: .medium).foregroundStyle(.white.opacity(0.9))
                }
            }
            .padding(.horizontal, 20).padding(.vertical, 14)
            .glassSurface(in: Capsule(), tint: Theme.success)
            Spacer().frame(height: 160)
        }
        .transition(flashTransition)
        .allowsHitTesting(false)
        .accessibilityElement(children: .combine)
    }

    /// Reduce Motion drops the scale pop; the flash still fades in and out.
    private var flashTransition: AnyTransition {
        if reduceMotion { return .opacity }
        return .scale(scale: 0.6).combined(with: .opacity)
    }
}

/// The "why you're seeing this" line under a prompt or on a skill card.
struct LessonReasonLine: View {
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 6) {
            Image(systemName: "lightbulb.fill")
                .scaledFont(12)
                .foregroundStyle(Theme.warningText)
                .accessibilityHidden(true)
            Text(text)
                .scaledFont(14, weight: .medium)
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

/// A tip chip: an icon and one short line on a tinted wash (a word's note, a
/// skill's common mistake).
struct LessonTipChip: View {
    var systemImage: String = "lightbulb.fill"
    var title: String? = nil
    let text: String
    var tint: Color = Theme.warning
    var titleColor: Color = Theme.warningText

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: systemImage)
                .scaledFont(15, weight: .semibold)
                .foregroundStyle(titleColor)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                if let title {
                    Text(title).scaledFont(13, weight: .bold).foregroundStyle(titleColor)
                }
                Text(text)
                    .scaledFont(15)
                    .foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .lessonPanel(fill: tint.opacity(0.16), padding: Space.md)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Text

/// An example sentence with the gap's blank form emphasised — the same
/// word-boundary rule the fill-blank prompt uses (C2).
struct LessonHighlightedText: View {
    let sentence: String
    let gap: GapItem
    var size: CGFloat = 17

    private var highlighted: Text {
        guard let range = AnswerGrader.highlightRange(in: sentence, for: gap) else { return Text(sentence) }
        return Text(sentence[..<range.lowerBound])
            + Text(sentence[range]).fontWeight(.heavy).foregroundStyle(Theme.primaryText)
            + Text(sentence[range.upperBound...])
    }

    var body: some View {
        highlighted
            .italic()
            .scaledFont(size, weight: .medium)
            .foregroundStyle(Theme.text)
            .fixedSize(horizontal: false, vertical: true)
    }
}

// MARK: - Missed items (C26)

struct LessonMissedList: View {
    let items: [LessonMissedItem]

    var body: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            ForEach(items) { item in
                HStack(alignment: .center, spacing: Space.md) {
                    Image(systemName: "xmark.circle.fill")
                        .scaledFont(17)
                        .foregroundStyle(Theme.errorText)
                        .accessibilityHidden(true)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(item.gap.frenchWord)
                            .scaledFont(17, weight: .bold)
                            .foregroundStyle(Theme.text)
                        // `item.answer` is the recap line the session built for the
                        // format that was missed (the meaning, plus the completed
                        // sentence for a fill-blank or an arrange) — never "True".
                        if !item.answer.isEmpty {
                            Text(item.answer)
                                .scaledFont(14)
                                .foregroundStyle(Theme.textSecondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    // Combined on the text only: combining the whole row would
                    // swallow the Listen button and make it untappable.
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel(item.answer.isEmpty ? item.gap.frenchWord : "\(item.gap.frenchWord): \(item.answer)")
                    Spacer(minLength: 0)
                    // A cloze item ("___ télévision") has nothing to read aloud.
                    if let spoken = LessonSpeech.speakableFrench(item.gap.frenchWord) {
                        SpeakButton(text: spoken, size: 30)
                    }
                }
                .lessonPanel(padding: Space.md)
            }
        }
    }
}
