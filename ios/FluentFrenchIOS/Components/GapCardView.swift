//
//  GapCardView.swift
//  FluentFrenchIOS
//
//  A saved word's pieces, shared by the Library (DeckView) and anywhere a word is
//  listed: the expandable card, the FSRS "Memory" detail panel (also the body
//  of the Library word sheet), and the strength dashes. The mastery streak
//  reads `Tuning.gapMasteryStreak` through `WordStrength`, and the due chip is
//  `WordUrgency` — both decided view-free (`ProfileSummary.swift`). Fonts are
//  relative and the card is one accessible element with a value.
//

import Foundation
import SwiftUI

// MARK: - Presentation of the view-free word state

extension WordUrgency {
    /// The chip's colour: muted while waiting, red for a backlog, amber when due.
    var color: Color {
        switch self {
        case .waitingOnEarlierSkills: return Theme.textMuted
        case .overdue: return Theme.error
        case .dueNow: return Theme.warning
        }
    }

    /// The chip's text colour on the dark ground.
    var textColor: Color {
        switch self {
        case .waitingOnEarlierSkills: return Theme.textSecondary
        case .overdue: return Theme.errorText
        case .dueNow: return Theme.warningText
        }
    }
}

extension WordStrength {
    /// Green only at mastery, amber while building, a hairline before any streak.
    var color: Color {
        switch tone {
        case .mastered: return Theme.success
        case .building: return Theme.warning
        case .none: return Theme.border
        }
    }
}

// MARK: - Strength dashes

/// The mastery streak as a row of dashes: one per answer of the streak that earns
/// the badge, lit up to the learner's current streak.
struct WordStrengthDashes: View {
    let strength: WordStrength
    /// The colour of lit dashes; nil uses the strength's own tone.
    var litColor: Color? = nil
    var unlitColor: Color = Color.white.opacity(0.22)

    private enum Layout {
        static let dashWidth: CGFloat = 14
        static let dashHeight: CGFloat = 4
        static let spacing: CGFloat = 3
    }

    var body: some View {
        HStack(spacing: Layout.spacing) {
            ForEach(0..<strength.total, id: \.self) { index in
                Capsule()
                    .fill(index < strength.filled ? (litColor ?? strength.color) : unlitColor)
                    .frame(width: Layout.dashWidth, height: Layout.dashHeight)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Mastery streak")
        .accessibilityValue("\(strength.filled) of \(strength.total)")
    }
}

// MARK: - Expandable card

struct GapCardView: View {
    let gap: GapItem
    @Environment(AppStore.self) private var store
    @State private var expanded = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// The meaning is empty until a pending capture is translated; the card shows
    /// a "Translation pending" pill instead of a blank line (Package G).
    private var isAwaitingTranslation: Bool {
        gap.needsTranslation || gap.englishTranslation.isEmpty
    }

    /// What VoiceOver reads for the card as a whole.
    private var summaryLabel: String {
        isAwaitingTranslation
            ? "\(gap.frenchWord), translation pending"
            : "\(gap.frenchWord), \(gap.englishTranslation)"
    }

    /// The card's due chip, under the SAME rule as every count and every lesson
    /// (`WordUrgency`, firstrun-8-2 / read-9-2).
    private var urgency: WordUrgency? {
        WordUrgency.of(nextReviewAt: gap.nextReviewAt, needsTranslation: gap.needsTranslation,
                       prerequisiteBlocked: store.isPrerequisiteBlocked(gap), now: Date())
    }

    private var strength: WordStrength { WordStrength(gap) }

    /// The card is one VoiceOver element (a button), so the status the eye reads
    /// from the chips — where it came from, whether it is due, how far the
    /// mastery streak has come — is spoken as the element's value.
    private var statusValue: String {
        var parts = [HomeCopy.wordSource(gap.sourceType.label)]
        if let urgency { parts.append(urgency.spoken) }
        parts.append(strength.spoken)
        return parts.joined(separator: ", ")
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button {
                withAnimation(Theme.motion(.easeInOut(duration: 0.2), reduceMotion: reduceMotion)) {
                    expanded.toggle()
                }
            } label: {
                summary
            }
            .buttonStyle(.plain)
            .accessibilityLabel(summaryLabel)
            .accessibilityValue(statusValue)
            .accessibilityHint(expanded ? "Collapses the memory detail" : "Expands the memory detail")
            .accessibilityAction(named: "Listen") { NaturalVoice.shared.speak(gap.frenchWord) }

            if expanded {
                GapDetailPanel(gap: gap)
                    .padding(.top, 10)
            }
        }
        .cardStyle(padding: 14, cornerRadius: Radius.hero)
    }

    private var summary: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 10) {
                Circle().fill(gap.category.color).frame(width: 8, height: 8).accessibilityHidden(true)
                Text(gap.frenchWord).font(.body.weight(.semibold)).foregroundStyle(Theme.primaryText)
                Spacer()
                SpeakButton(text: gap.frenchWord)
                Image(systemName: expanded ? "chevron.up" : "chevron.down").font(.footnote).foregroundStyle(Theme.textSecondary)
                    .accessibilityHidden(true)
            }
            if isAwaitingTranslation {
                Pill(text: "Translation pending", color: Theme.warning)
                    .padding(.leading, 18)
            } else {
                Text(gap.englishTranslation).font(.subheadline).foregroundStyle(Theme.text).padding(.leading, 18)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if !gap.exampleSentence.isEmpty {
                exampleRow
            }
            statusRow
        }
    }

    private var exampleRow: some View {
        HStack(alignment: .top, spacing: 8) {
            Text(gap.exampleSentence)
                .font(.footnote).italic().foregroundStyle(Theme.textSecondary)
                .lineLimit(expanded ? nil : 2)
            Spacer()
            Image(systemName: "quote.closing").font(.caption).foregroundStyle(Theme.textMuted)
                .accessibilityHidden(true)
        }
        .padding(10)
        .background(Theme.backgroundTertiary)
        .clipShape(.rect(cornerRadius: 12))
    }

    private var statusRow: some View {
        HStack {
            HStack(spacing: 4) {
                Image(systemName: gap.sourceType.systemImage).font(.caption2).foregroundStyle(Theme.textMuted)
                    .accessibilityHidden(true)
                Text(gap.sourceType.label).font(.caption2).foregroundStyle(Theme.textMuted)
            }
            if let urgency {
                HStack(spacing: 4) {
                    Circle().fill(urgency.color).frame(width: 5, height: 5).accessibilityHidden(true)
                    Text(urgency.text).font(.caption2.weight(.semibold)).foregroundStyle(urgency.textColor)
                }
                .padding(.horizontal, 8).padding(.vertical, 3)
                .background(urgency.color.opacity(0.16)).clipShape(.capsule)
            }
            Spacer()
            HStack(spacing: 6) {
                WordStrengthDashes(strength: strength)
                Text("\(strength.filled)/\(strength.total)").font(.caption2.weight(.semibold))
                    .foregroundStyle(strength.tone == WordStrengthTone.none ? Theme.textMuted : strength.color)
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Mastery streak")
            .accessibilityValue("\(strength.filled) of \(strength.total)")
        }
    }
}

// MARK: - Memory detail panel

/// The word's detail: why it is waiting (if it is), its translation and
/// explanation, the FSRS memory card and where it was met. The expanded half of
/// `GapCardView` and the body of the Library word sheet.
struct GapDetailPanel: View {
    let gap: GapItem
    @Environment(AppStore.self) private var store

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            // The memory panel below reads "overdue" from the raw schedule;
            // for a blocked item that date is not a promise the app keeps,
            // so the card says why before it shows the numbers (firstrun-8-2).
            if store.isPrerequisiteBlocked(gap) {
                infoBox(label: "Waiting on earlier skills",
                        text: "This belongs to a skill that builds on ones you're still learning. Your lessons bring it back once those are solid.")
            }
            if !gap.exampleTranslation.isEmpty {
                infoBox(label: "Translation", text: gap.exampleTranslation)
            }
            if !gap.explanation.isEmpty {
                infoBox(label: "Explanation", text: gap.explanation)
            }
            memoryCard
            if let ctx = gap.originalContext {
                if ctx.isLearnerAuthored {
                    // The learner's own line. Never presented as French
                    // encountered in the wild — it is the thing the
                    // headword corrects, so it is shown as the contrast.
                    infoBox(label: "You said", text: learnerContextText(ctx), tint: Theme.backgroundTertiary)
                } else {
                    infoBox(label: "Seen in the wild", text: "“\(ctx.sentence)”", tint: Theme.accentLight)
                }
            }
        }
    }

    /// The learner's own line next to the version that replaced it, so the card
    /// never quotes the slip on its own.
    private func learnerContextText(_ ctx: OriginalContext) -> String {
        let said = ctx.sentence.trimmingCharacters(in: .whitespacesAndNewlines)
        let fixed = gap.frenchWord.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !said.isEmpty else { return "“\(fixed)”" }
        guard said.caseInsensitiveCompare(fixed) != .orderedSame else { return "“\(said)”" }
        return "“\(said)” → “\(fixed)”"
    }

    private func infoBox(label: String, text: String, tint: Color = Theme.backgroundTertiary) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label).font(.caption.weight(.semibold)).foregroundStyle(Theme.textSecondary)
            Text(text).font(.subheadline).foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(tint)
        .clipShape(.rect(cornerRadius: 14))
        .accessibilityElement(children: .combine)
    }

    private var memoryCard: some View {
        let r = Int((gap.retrievability * 100).rounded())
        let stability = gap.fsrs?.stability ?? 1
        return VStack(alignment: .leading, spacing: 8) {
            Text("Memory").font(.caption.weight(.semibold)).foregroundStyle(Theme.secondary)
                .accessibilityAddTraits(.isHeader)
            if gap.isNew {
                // No review evidence yet: quoting a recall percentage here would
                // be inventing one.
                Text("Not practiced yet — your memory of this word is measured after the first review.")
                    .font(.footnote).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            } else {
                HStack(alignment: .top, spacing: 16) {
                    memoryStat("\(r)%", "recall now", spoken: "\(r) percent")
                    memoryStat(String(format: "%.1fd", stability), "memory strength",
                               spoken: String(format: "%.1f days", stability))
                    memoryStat(relativeDue(gap.nextReviewAt), "next review",
                               spoken: relativeDueSpoken(gap.nextReviewAt))
                }
                ForgettingCurve(stability: stability, retrievability: gap.retrievability)
                    .frame(height: 42)
                    .accessibilityHidden(true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(Theme.secondaryLight)
        .clipShape(.rect(cornerRadius: 14))
    }

    /// One memory number with its plain-English label. `spoken` replaces the
    /// on-screen shorthand ("7.4d") with something VoiceOver can read.
    private func memoryStat(_ value: String, _ label: String, spoken: String? = nil) -> some View {
        VStack(alignment: .leading, spacing: 1) {
            Text(value).font(.subheadline.weight(.bold)).foregroundStyle(Theme.text)
                .minimumScaleFactor(0.8)
            Text(label).font(.caption2).foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(label)
        .accessibilityValue(spoken ?? value)
    }

    private func relativeDue(_ date: Date) -> String {
        let days = date.timeIntervalSinceNow / 86_400
        if days < -0.5 { return "overdue" }
        if days < 0.5 { return "today" }
        if days < 1.5 { return "tomorrow" }
        return "in \(Int(days.rounded()))d"
    }

    /// The same answer spelled out, so VoiceOver says "in 4 days", not "in 4 d".
    private func relativeDueSpoken(_ date: Date) -> String {
        let days = date.timeIntervalSinceNow / 86_400
        if days < -0.5 { return "overdue" }
        if days < 0.5 { return "today" }
        if days < 1.5 { return "tomorrow" }
        return "in \(Int(days.rounded())) days"
    }
}

/// Tiny power forgetting-curve sparkline.
struct ForgettingCurve: View {
    let stability: Double
    let retrievability: Double

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width, h = geo.size.height
            Path { path in
                let steps = 40
                for i in 0...steps {
                    let t = Double(i) / Double(steps)
                    let days = t * max(2, stability * 3)
                    let base = 1 + FSRS.factor * (days / max(0.1, stability))
                    let r = pow(base, FSRS.decay)
                    let x = w * t
                    let y = h * (1 - r)
                    if i == 0 { path.move(to: CGPoint(x: x, y: y)) }
                    else { path.addLine(to: CGPoint(x: x, y: y)) }
                }
            }
            .stroke(Theme.secondary, style: StrokeStyle(lineWidth: 2, lineCap: .round))
        }
    }
}
