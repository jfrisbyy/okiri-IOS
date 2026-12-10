//
//  LessonComponents.swift
//  Okiri
//
//  Small pieces shared by the lesson stages, in the native kit's paper look
//  (Theme/NativeKitTheme.swift): the top bar (a thin amber progress rule and a
//  plain ink close glyph in the paper navigation bar), the hairline paper card,
//  the filled teal primary and outlined secondary buttons, the "Hear it" button,
//  tinted paper notes, outlined skill pills, the "Got it!" flash, the
//  missed-items list and highlighted example text.
//  Dynamic Type sizes and accessibility labels throughout (C21).
//
//  Every type here is used only by the lesson stages in this folder.
//

import Foundation
import SwiftUI

/// Design values shared by the lesson stages (not engine constants).
enum LessonLayout {
    /// Corner radius of a paper card (teaching, intro preview, level moment).
    static let cardRadius: CGFloat = 16
    /// Corner radius of answer rows, fields and notes.
    static let rowRadius: CGFloat = 12
    /// Corner radius of a note inside a card (examples, tips).
    static let panelRadius: CGFloat = 12
    /// The screen's side gutter.
    static let gutter: CGFloat = Space.xl
    /// The default note ground: sand paper.
    static let panelFill = Theme.kitSand
    /// The French headline on a teaching card.
    static let frenchHero: CGFloat = 38
    /// The French on an example line.
    static let frenchLine: CGFloat = 21
    /// The prompt on a question card.
    static let prompt: CGFloat = 28
    /// A screen title.
    static let title: CGFloat = 36
    /// The amber progress rule and its hairline track.
    static let progressRule: CGFloat = 2
    /// A pill's key dot.
    static let pillDot: CGFloat = 6
    /// The teal outline mark beside a title.
    static let markLine: CGFloat = 1
}

// MARK: - Kit tones

extension GapCategory {
    /// The category's muted kit colour (a skill pill's dot, a preview row's key),
    /// one-to-one with `color`: vocabulary amber, grammar teal, pronunciation
    /// olive, phrasing honey, register moss.
    var lessonKitTone: Color {
        switch self {
        case .vocabulary: return Theme.kitAmber
        case .grammar: return Theme.kitTeal
        case .pronunciation: return Theme.kitOlive
        case .phrasing: return Theme.kitHoney
        case .register: return Theme.kitMoss
        }
    }
}

// MARK: - Cards

extension View {
    /// The lesson's paper card: generous padding on menu paper with a hairline
    /// border. A `minHeight` lets a card fill the space it is given (a teaching
    /// page) instead of floating in it. A `tint` replaces the paper with a
    /// tinted kit ground (mint, sand, sage, blush) and drops the border.
    func lessonCard(padding: CGFloat = Space.xl, tint: Color? = nil, minHeight: CGFloat? = nil,
                    alignment: Alignment = .topLeading) -> some View {
        let shape = RoundedRectangle(cornerRadius: LessonLayout.cardRadius, style: .continuous)
        return self
            .padding(padding)
            .frame(maxWidth: .infinity, minHeight: minHeight, alignment: alignment)
            .background(tint ?? Theme.kitMenuPaper, in: shape)
            .overlay(shape.strokeBorder(tint == nil ? Theme.kitRule : Color.clear, lineWidth: KitMetrics.rule))
    }

    /// A note inside or between cards: a tinted paper ground with rounded corners.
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
    var color: Color = Theme.kitSoft

    var body: some View {
        Text(text)
            .kitSans(13, weight: .semibold)
            .foregroundStyle(color)
            .accessibilityAddTraits(.isHeader)
    }
}

/// An outlined kit pill on paper: ink text, an optional key dot in its own
/// colour; `filled` is the one teal pill that marks a capstone.
struct LessonKitPill: View {
    let text: String
    var dot: Color? = nil
    var filled: Bool = false

    var body: some View {
        HStack(spacing: 6) {
            if let dot {
                Circle()
                    .fill(filled ? Theme.kitCream : dot)
                    .frame(width: LessonLayout.pillDot, height: LessonLayout.pillDot)
                    .accessibilityHidden(true)
            }
            Text(text)
                .kitSans(12, weight: .semibold)
                .foregroundStyle(filled ? Theme.kitCream : Theme.kitInk)
                .lineLimit(1)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(filled ? Theme.kitTeal : Theme.kitMenuPaper, in: Capsule())
        .overlay(Capsule().strokeBorder(filled ? Color.clear : Theme.kitBorder, lineWidth: KitMetrics.rule))
    }
}

/// A small glyph in a teal outline circle (the intro's mark, a module's glyph).
struct LessonOutlineMark: View {
    let systemImage: String
    var size: CGFloat = 44
    var glyph: CGFloat = 18

    var body: some View {
        Image(systemName: systemImage)
            .font(.system(size: glyph, weight: .semibold))
            .foregroundStyle(Theme.kitTeal)
            .frame(width: size, height: size)
            .overlay(Circle().strokeBorder(Theme.kitTeal, lineWidth: LessonLayout.markLine))
            .accessibilityHidden(true)
    }
}

/// A ring drawn for paper: a hairline-coloured track and the fill's arc.
struct LessonPaperRing<Label: View>: View {
    let fraction: Double
    var lineWidth: CGFloat = 6
    var color: Color = Theme.kitTeal
    @ViewBuilder var label: () -> Label

    var body: some View {
        ZStack {
            Circle().stroke(Theme.kitRule, lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: CGFloat(min(max(fraction, 0), 1)))
                .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
            label()
        }
    }
}

// MARK: - Buttons

/// The one primary action: the kit's filled teal bar.
struct LessonPrimaryButton: View {
    let title: String
    var enabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
        }
        .buttonStyle(KitFilledButtonStyle(fullWidth: true))
        .disabled(!enabled)
        .opacity(enabled ? 1 : 0.45)
    }
}

/// A secondary action: a full-width hairline capsule.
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
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(KitOutlineButtonStyle())
    }
}

/// A plain underlined text action for the way out when two buttons already
/// lead ("Done" under "Practice these now" and "Next lesson"), so the exit never
/// looks like a third way forward.
struct LessonTertiaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .underline()
                .kitSans(15, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
                .frame(maxWidth: .infinity)
                .frame(minHeight: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

/// The plain ink close glyph at the top of every stage.
struct LessonCloseButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "xmark")
                .kitSans(17, weight: .semibold)
                .foregroundStyle(Theme.kitInk)
                .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Close lesson")
        .accessibilityHint("Leaves this lesson")
    }
}

/// "Hear it": an outlined teal capsule that reads French aloud, the same audio
/// and the same stop-on-second-tap behaviour as `SpeakButton`.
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
                    .accessibilityHidden(true)
                Text(isPlaying ? "Stop" : title)
            }
        }
        .buttonStyle(KitOutlineButtonStyle(tint: Theme.kitTeal))
        .accessibilityLabel(isPlaying ? "Stop" : "Listen")
        .accessibilityHint(isPlaying ? "Stops the audio" : "Reads the French aloud")
    }
}

/// The paper twin of `SpeakButton`: a teal glyph in a hairline circle, the same
/// audio, the same stop-on-second-tap behaviour and the same labels.
struct LessonSpeakButton: View {
    let text: String
    var size: CGFloat = 28
    /// Where the line is spoken from (as `SpeakButton`'s default: authored content).
    var surface: VoiceSurface = .learningCard
    /// The circle grows with the type ratio so the glyph keeps its proportions.
    @ScaledMetric(relativeTo: .body) private var typeScale: CGFloat = 1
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
            Image(systemName: isPlaying ? "stop.fill" : "speaker.wave.2.fill")
                .scaledFont(size * 0.45, relativeTo: .body)
                .foregroundStyle(Theme.kitTeal)
                .frame(width: size * Theme.chromeScale(typeScale), height: size * Theme.chromeScale(typeScale))
                .background(Theme.kitMenuPaper, in: Circle())
                .overlay(Circle().strokeBorder(Theme.kitBorder, lineWidth: KitMetrics.rule))
                .contentShape(Circle())
                .minimumHitTarget()
        }
        .buttonStyle(.plain)
        .accessibilityLabel(isPlaying ? "Stop" : "Listen")
        .accessibilityHint(isPlaying ? "Stops the audio" : "Reads the French aloud")
    }
}

// MARK: - Top bar

/// Where a stage is: how many steps, which one is current and how full it is
/// (1 once the current step is done).
struct LessonSteps: Equatable {
    var count: Int
    var current: Int
    var fill: Double

    /// The share of the whole lesson behind the learner, 0…1.
    var fraction: Double {
        guard count > 0 else { return 0 }
        let done = Double(min(max(current, 0), count)) + min(max(fill, 0), 1)
        return min(max(done / Double(count), 0), 1)
    }
}

/// The top of every stage: the plain ink close glyph (and whatever the stage
/// puts on the right) in the paper navigation bar, and the thin amber progress
/// rule on its hairline track under it.
struct LessonTopBar<Trailing: View>: View {
    var steps: LessonSteps? = nil
    /// Overrides the rule's "Step n of m" for VoiceOver (practice reads a percent).
    var stepsAccessibilityLabel: String? = nil
    var stepsAccessibilityValue: String? = nil
    let onClose: () -> Void
    @ViewBuilder var trailing: () -> Trailing

    var body: some View {
        VStack(spacing: 0) {
            if let steps, steps.count > 0 {
                rule(steps)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, LessonLayout.gutter)
        .padding(.top, Space.xs)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                LessonCloseButton(action: onClose)
            }
            ToolbarItem(placement: .topBarTrailing) {
                trailing()
            }
        }
    }

    @ViewBuilder
    private func rule(_ steps: LessonSteps) -> some View {
        let bar = LessonProgressRule(fraction: steps.fraction)
            .reducedMotionAnimation(.spring(response: 0.45, dampingFraction: 0.85), value: steps)
            .accessibilityElement()
        if let label = stepsAccessibilityLabel {
            bar
                .accessibilityLabel(label)
                .accessibilityValue(stepsAccessibilityValue ?? "")
        } else {
            bar
                .accessibilityLabel("Step \(min(steps.current + 1, max(steps.count, 1))) of \(steps.count)")
        }
    }
}

extension LessonTopBar where Trailing == EmptyView {
    init(steps: LessonSteps? = nil, onClose: @escaping () -> Void) {
        self.init(steps: steps, onClose: onClose, trailing: { EmptyView() })
    }
}

/// A thin amber rule over a hairline track.
struct LessonProgressRule: View {
    let fraction: Double

    var body: some View {
        Rectangle()
            .fill(Theme.kitRule)
            .frame(height: LessonLayout.progressRule)
            .overlay(alignment: .leading) {
                Rectangle()
                    .fill(Theme.kitAmber)
                    .scaleEffect(x: CGFloat(min(max(fraction, 0), 1)), y: 1, anchor: .leading)
            }
    }
}

// MARK: - Practice chrome

/// A live number in the practice bar ("4 in a row", "30 XP") as an outlined pill.
struct LessonStatChip: View {
    let icon: String
    let color: Color
    let value: String
    let label: String
    var pop: Bool = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        HStack(spacing: 5) {
            Image(systemName: icon).foregroundStyle(color).accessibilityHidden(true)
            Text(value)
                .monospacedDigit()
                .foregroundStyle(Theme.kitInk)
            Text(label)
                .kitSans(12)
                .foregroundStyle(Theme.kitSoft)
        }
        .kitSans(13, weight: .semibold)
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .overlay(Capsule().strokeBorder(Theme.kitBorder, lineWidth: KitMetrics.rule))
        .scaleEffect(pop && !reduceMotion ? 1.18 : 1)
        .reducedMotionAnimation(.spring(response: 0.3, dampingFraction: 0.5), value: pop)
        .accessibilityElement(children: .combine)
    }
}

/// The "Got it!" flash: a mint paper capsule rising over the stage.
struct LessonFlashOverlay: View {
    let title: String
    let subtitle: String
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        VStack {
            Spacer()
            HStack(spacing: 10) {
                Image(systemName: "checkmark.seal.fill")
                    .kitSans(22, weight: .bold)
                    .foregroundStyle(Theme.kitTeal)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 1) {
                    Text(title).kitDisplay(19).foregroundStyle(Theme.kitInk)
                    Text(subtitle).kitSans(14, weight: .medium).foregroundStyle(Theme.kitSoft)
                }
            }
            .padding(.horizontal, 20).padding(.vertical, 14)
            .background(Theme.kitMint, in: Capsule())
            .overlay(Capsule().strokeBorder(Theme.kitSelectedStroke, lineWidth: KitMetrics.rule))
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
                .kitSans(12)
                .foregroundStyle(Theme.kitAmber)
                .accessibilityHidden(true)
            Text(text)
                .kitSans(14)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

/// A tip note: an icon and one short line on a tinted paper ground (a word's
/// note, a skill's common mistake, a hint).
struct LessonTipChip: View {
    var systemImage: String = "lightbulb.fill"
    var title: String? = nil
    let text: String
    var tint: Color = Theme.kitSand
    var titleColor: Color = Theme.kitAmberText

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: systemImage)
                .kitSans(15, weight: .semibold)
                .foregroundStyle(titleColor)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                if let title {
                    Text(title).kitSans(13, weight: .semibold).foregroundStyle(titleColor)
                }
                Text(text)
                    .kitSans(15)
                    .foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .lessonPanel(fill: tint, padding: Space.md)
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
            + Text(sentence[range]).fontWeight(.bold).foregroundStyle(Theme.kitTeal)
            + Text(sentence[range.upperBound...])
    }

    var body: some View {
        highlighted
            .italic()
            .kitDisplay(size)
            .foregroundStyle(Theme.kitInk)
            .fixedSize(horizontal: false, vertical: true)
    }
}

// MARK: - Missed items (C26)

struct LessonMissedList: View {
    let items: [LessonMissedItem]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(items) { item in
                VStack(spacing: 0) {
                    KitRule()
                    row(item)
                        .padding(.vertical, Space.sm)
                }
            }
            KitRule()
        }
    }

    private func row(_ item: LessonMissedItem) -> some View {
        HStack(alignment: .center, spacing: Space.md) {
            Image(systemName: "xmark.circle")
                .kitSans(17)
                .foregroundStyle(Theme.kitAmberText)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(item.gap.frenchWord)
                    .kitDisplay(20)
                    .foregroundStyle(Theme.kitInk)
                // `item.answer` is the recap line the session built for the
                // format that was missed (the meaning, plus the completed
                // sentence for a fill-blank or an arrange) — never "True".
                if !item.answer.isEmpty {
                    Text(item.answer)
                        .kitSans(14)
                        .foregroundStyle(Theme.kitSoft)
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
                LessonSpeakButton(text: spoken, size: 30)
            }
        }
    }
}
