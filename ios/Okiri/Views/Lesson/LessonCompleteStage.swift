//
//  LessonCompleteStage.swift
//  Okiri
//
//  The completion screen (C5 / C26): first-attempt accuracy, the capstone
//  held/slipped tally (C16), XP, best run, the displayed level, the missed items
//  with their answers and "Practice these now", and any skills now ready. The
//  day line ("First lesson today — done", "Day 1 streak started") and the "Next
//  lesson" button continue the day (UX-05); the numbers come from
//  `AppStore.nextLessonOffer`, the words from `HomeCopy` / `LessonCopy`.
//
//  On the kit's paper: the serif headline over a teal score ring, XP / run /
//  solid as rows between hairlines, the day and streak as a sand note with the
//  streak in amber, and the buttons `LessonCompletionActions` decided on —
//  "Next lesson" leads whenever it is offered as the lead.
//
//  Pass 2: no hearts and no daily goal. The level moment leads the screen when
//  there is one (`LessonLevelMoment`): a level-up, a full lesson passed, or what
//  this full lesson still needs to pass — with the level ring after the lesson.
//

import SwiftUI

struct LessonCompleteStage: View {
    let model: LessonViewModel
    let onDone: () -> Void
    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// Drives the streak flame's one bounce when the streak ticked (UX-05).
    @State private var streakBeat = false
    /// Icon gutters grow with the type ratio so nothing spills out of them at
    /// large text sizes (G1). Small chrome only — the body curve reaches ~3.1x
    /// at the largest accessibility sizes.
    @ScaledMetric(relativeTo: .body) private var typeScale: CGFloat = 1
    /// The score ring follows the large-title curve its number uses, clamped so
    /// the ring never outgrows the narrowest phone.
    @ScaledMetric(relativeTo: .largeTitle) private var ringSize: CGFloat = 150
    private var ring: CGFloat { min(ringSize, 220) }

    private enum Layout {
        static let ringLine: CGFloat = 8
        static let tileRadius: CGFloat = 12
        static let rowMinHeight: CGFloat = 48
    }

    var body: some View {
        if let summary = model.summary {
            content(summary)
        } else {
            ProgressView().tint(Theme.kitTeal)
        }
    }

    private func content(_ summary: LessonSummary) -> some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(spacing: Space.lg) {
                    if let moment = model.levelMoment, moment.isLevelUp {
                        LessonLevelCard(moment: moment)
                    }
                    scoreCard(summary)
                    if let moment = model.levelMoment, !moment.isLevelUp {
                        LessonLevelCard(moment: moment)
                    }
                    if model.isCapstone {
                        capstoneTally(summary)
                    }
                    statTiles(summary)
                    if let offer = model.nextLessonOffer {
                        dayCard(offer)
                    }
                    if model.isNewBest {
                        newBestBadge
                    }
                    detailRows(summary)
                    if !summary.missed.isEmpty {
                        missedCard(summary)
                    }
                    if !model.unlockedConcepts.isEmpty {
                        unlockedCard
                    }
                }
                .padding(.horizontal, LessonLayout.gutter)
                .padding(.top, Space.xl)
                .padding(.bottom, Space.lg)
            }
            .scrollIndicators(.hidden)
            buttons
                .padding(.horizontal, LessonLayout.gutter)
                .padding(.top, Space.sm)
                .padding(.bottom, Space.lg)
        }
    }

    /// The buttons `LessonCompletionActions` decided on: "Next lesson" leads while
    /// the selector has something to teach (UX-05). "Done" is the way out, drawn in
    /// the style `LessonCompletionActions.doneStyle` picked. A "Next lesson" that
    /// came back empty is replaced by a line saying so.
    @ViewBuilder
    private var buttons: some View {
        let actions = model.completionActions
        VStack(spacing: Space.sm) {
            if actions.practiceNoticeByButtons, let notice = model.followUpNotice {
                note(notice)
            }
            if let line = actions.nextLessonNote {
                note(line)
            }
            switch actions.lead {
            case .practiceMissed:
                LessonPrimaryButton(title: LessonCopy.practiceMissedButton, action: practiceMissed)
                if actions.offersNextLesson {
                    LessonSecondaryButton(title: LessonCopy.nextLessonButton, action: startNextLesson)
                }
            case .nextLesson:
                LessonPrimaryButton(title: LessonCopy.nextLessonButton, action: startNextLesson)
            case .done:
                EmptyView()
            }
            switch actions.doneStyle {
            case .primary: LessonPrimaryButton(title: LessonCopy.doneButton, action: onDone)
            case .secondary: LessonSecondaryButton(title: LessonCopy.doneButton, action: onDone)
            case .plain: LessonTertiaryButton(title: LessonCopy.doneButton, action: onDone)
            }
        }
    }

    private func note(_ text: String) -> some View {
        Text(text)
            .kitSans(14)
            .foregroundStyle(Theme.kitSoft)
            .multilineTextAlignment(.center)
            .fixedSize(horizontal: false, vertical: true)
    }

    private func startNextLesson() {
        Haptics.select()
        model.startNextLesson(store: store)
    }

    private func practiceMissed() {
        Haptics.select()
        model.practiceMissed(store: store)
    }

    // MARK: Score

    private func scoreCard(_ summary: LessonSummary) -> some View {
        VStack(spacing: Space.lg) {
            Text(title(for: summary))
                .kitDisplay(LessonLayout.title)
                .foregroundStyle(Theme.kitInk)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            scoreRing(summary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Space.md)
    }

    private func scoreRing(_ summary: LessonSummary) -> some View {
        LessonPaperRing(fraction: Double(summary.accuracyPercent) / 100, lineWidth: Layout.ringLine,
                        color: Theme.kitTeal) {
            VStack(spacing: 0) {
                Text("\(summary.accuracyPercent)%")
                    .font(.system(.largeTitle, design: .serif, weight: .regular))
                    .foregroundStyle(Theme.kitInk)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                Text("\(summary.scoredCorrect)/\(summary.scored)")
                    .kitSans(15, weight: .semibold)
                    .foregroundStyle(Theme.kitSoft)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
            }
            .padding(.horizontal, Layout.ringLine + Space.sm)
        }
        .frame(width: ring, height: ring)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("First-try accuracy")
        .accessibilityValue("\(summary.accuracyPercent) percent, \(summary.scoredCorrect) of \(summary.scored)")
    }

    private func title(for summary: LessonSummary) -> String {
        if model.isCapstone { return "Capstone complete" }
        if summary.scored == 0 { return "Nothing to practice" }
        if summary.accuracyPercent >= Tuning.lessonPraiseAccuracy { return "Excellent!" }
        if summary.accuracyPercent >= Tuning.lessonEncourageAccuracy { return "Solid work" }
        return "Keep going"
    }

    // MARK: Stats

    /// Completion XP is awarded by the store (`completeLesson`) only for a lesson
    /// that counts as completed (`LessonSummary.isCompleted`); the lesson's own
    /// tally covers the answers.
    private func finishingBonus(_ summary: LessonSummary) -> Int {
        summary.answered > 0 && summary.isCompleted
            ? Tuning.xpPerLessonComplete + (model.isCapstone ? Tuning.xpCapstoneBonus : 0) : 0
    }

    /// XP, the best run and (outside a capstone) the items that went solid, as
    /// rows between hairlines.
    private func statTiles(_ summary: LessonSummary) -> some View {
        let bonus = finishingBonus(summary)
        return VStack(spacing: 0) {
            KitRule()
            statTile("star.fill", Theme.kitAmber, value: "+\(summary.xp + bonus)", label: "XP earned",
                     detail: bonus > 0 ? "includes +\(bonus) for finishing" : nil)
            KitRule()
            statTile(LessonCopy.runSymbol, Theme.kitAmber, value: "\(summary.bestCombo)",
                     label: LessonCopy.bestRunLabel, spoken: LessonCopy.bestRunValue(summary.bestCombo))
            KitRule()
            if !model.isCapstone {
                statTile("checkmark.seal", Theme.kitTeal, value: "\(summary.masteredCount)",
                         label: LessonCopy.solidSummaryLabel)
                KitRule()
            }
        }
    }

    private func statTile(_ icon: String, _ color: Color, value: String, label: String,
                          detail: String? = nil, spoken: String? = nil) -> some View {
        HStack(alignment: .center, spacing: Space.md) {
            Image(systemName: icon)
                .kitSans(16, weight: .semibold)
                .foregroundStyle(color)
                .frame(width: 24 * Theme.chromeScale(typeScale))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 1) {
                Text(label)
                    .kitSans(15)
                    .foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
                if let detail {
                    Text(detail)
                        .kitSans(12)
                        .foregroundStyle(Theme.kitSoft)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Spacer(minLength: Space.sm)
            Text(value)
                .kitDisplay(26)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
        }
        .padding(.vertical, Space.sm)
        .frame(maxWidth: .infinity, minHeight: Layout.rowMinHeight, alignment: .leading)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(label)
        .accessibilityValue([spoken ?? value, detail].compactMap { $0 }.joined(separator: ", "))
    }

    /// Where the day stands, never against a goal: "First lesson today — done" and
    /// "Day 1 streak started".
    private func dayCard(_ offer: NextLessonOffer) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            HStack(spacing: Space.md) {
                Image(systemName: "graduationcap")
                    .foregroundStyle(Theme.kitTeal)
                    .frame(width: 28 * Theme.chromeScale(typeScale))
                    .accessibilityHidden(true)
                Text(dayLine(offer))
                    .kitSans(16, weight: .semibold)
                    .foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
            }
            if let streak = LessonCopy.streakLine(offer) {
                HStack(spacing: Space.md) {
                    Image(systemName: "flame.fill")
                        .foregroundStyle(Theme.kitAmber)
                        .frame(width: 28 * Theme.chromeScale(typeScale))
                        .accessibilityHidden(true)
                        .symbolEffect(.bounce, value: streakBeat)
                    Text(streak)
                        .kitDisplay(19)
                        .foregroundStyle(offer.celebrates ? Theme.kitAmberText : Theme.kitInk)
                        .fixedSize(horizontal: false, vertical: true)
                    Spacer(minLength: 0)
                }
            }
        }
        .lessonPanel(fill: Theme.kitSand)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel([dayLine(offer), LessonCopy.streakLine(offer)].compactMap { $0 }.joined(separator: ", "))
        .onAppear {
            // The haptic fired when the lesson was booked; the bounce is the visual
            // half of the same beat, and Reduce Motion skips it.
            if offer.celebrates && !reduceMotion { streakBeat.toggle() }
        }
    }

    /// Pass 2: no daily goal, so the line counts today's lessons and nothing more.
    private func dayLine(_ offer: NextLessonOffer) -> String {
        HomeCopy.lessonDayLine(lessonsToday: offer.lessonsToday, counted: offer.counted)
    }

    private var newBestBadge: some View {
        HStack(spacing: 6) {
            Image(systemName: "trophy.fill").foregroundStyle(Theme.kitAmber).accessibilityHidden(true)
            Text("New personal best!").foregroundStyle(Theme.kitAmberText)
        }
        .kitSans(14, weight: .semibold)
        .padding(.horizontal, Space.md)
        .padding(.vertical, Space.sm)
        .overlay(Capsule().strokeBorder(Theme.kitAmber.opacity(0.5), lineWidth: KitMetrics.rule))
        .accessibilityElement(children: .combine)
    }

    /// The level and any skill released early, as rows between hairlines. The level is the
    /// displayed one (full lessons passed, pass 2); the level card above already
    /// shows it when there is a level moment.
    private func detailRows(_ summary: LessonSummary) -> some View {
        let level = store.certifiedLevel.rawValue
        let released = summary.releasedConceptIds.compactMap { store.concept($0)?.name }
        return VStack(spacing: 0) {
            if model.levelMoment == nil {
                detailRow("chart.line.uptrend.xyaxis", Theme.kitTeal, "Level", level)
                KitRule()
            }
            if !released.isEmpty {
                detailRow("arrow.right.circle", Theme.kitTeal, "Moved on early", released.joined(separator: ", "))
                KitRule()
            }
        }
    }

    private func detailRow(_ icon: String, _ color: Color, _ label: String, _ value: String) -> some View {
        HStack(spacing: Space.md) {
            Image(systemName: icon)
                .foregroundStyle(color)
                .frame(width: 28 * Theme.chromeScale(typeScale))
                .accessibilityHidden(true)
            Text(label)
                .kitSans(15)
                .foregroundStyle(Theme.kitSoft)
            Spacer()
            Text(value)
                .kitDisplay(19)
                .foregroundStyle(Theme.kitInk)
                .multilineTextAlignment(.trailing)
        }
        .padding(.vertical, Space.sm)
        .frame(minHeight: Layout.rowMinHeight)
        .accessibilityElement(children: .combine)
    }

    // MARK: Capstone

    private func capstoneTally(_ summary: LessonSummary) -> some View {
        // The missed card below already lists every slipped item WITH its answer, so
        // naming them here too prints the same French words twice in one scroll. Only
        // a slip that card cannot show (one with no missed entry) is listed here.
        let listed = Set(summary.missed.map(\.gap.id))
        var seen = Set<String>()
        let unlisted = summary.slipped.filter { !listed.contains($0.id) && seen.insert($0.id).inserted }
        return VStack(spacing: Space.md) {
            HStack(spacing: Space.md) {
                tallyChip("checkmark.circle.fill", Theme.kitTeal, Theme.kitMint, "\(summary.held.count)", "held")
                tallyChip("xmark.circle.fill", Theme.kitAmberText, Theme.kitBlush, "\(summary.slipped.count)", "slipped")
            }
            if !unlisted.isEmpty {
                VStack(alignment: .leading, spacing: 6) {
                    LessonSectionLabel(text: "Slipped", color: Theme.kitAmberText)
                    ForEach(unlisted) { gap in
                        HStack(spacing: 8) {
                            Text(gap.frenchWord).kitDisplay(18).foregroundStyle(Theme.kitInk)
                            Text("— \(gap.englishTranslation)").kitSans(14).foregroundStyle(Theme.kitSoft)
                            Spacer(minLength: 0)
                        }
                        .accessibilityElement(children: .combine)
                    }
                }
                .lessonCard(padding: Space.lg)
            }
        }
    }

    private func tallyChip(_ icon: String, _ color: Color, _ tint: Color, _ value: String, _ label: String) -> some View {
        HStack(spacing: Space.sm) {
            Image(systemName: icon).kitSans(20).foregroundStyle(color).accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 0) {
                Text(value).kitDisplay(22).foregroundStyle(Theme.kitInk)
                Text(label).kitSans(12).foregroundStyle(Theme.kitSoft)
            }
        }
        .padding(.horizontal, Space.lg)
        .padding(.vertical, Space.md)
        .frame(maxWidth: .infinity)
        .background(tint, in: RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
        .accessibilityElement(children: .combine)
    }

    // MARK: Missed and unlocked

    private func missedCard(_ summary: LessonSummary) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text(model.isCapstone ? "What slipped, with the answers" : "Missed items")
                .kitDisplay(24)
                .foregroundStyle(Theme.kitInk)
                .accessibilityAddTraits(.isHeader)
            LessonMissedList(items: summary.missed)
            // When the same action leads the bottom bar, the card does not offer
            // it a second time.
            if model.completionActions.practiceInMissedCard {
                LessonSecondaryButton(title: LessonCopy.practiceMissedButton, systemImage: "arrow.clockwise",
                                      action: practiceMissed)
            }
            // A notice the bottom buttons already show is not printed twice.
            if !model.completionActions.practiceNoticeByButtons, let notice = model.followUpNotice {
                Text(notice)
                    .kitSans(14)
                    .foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var unlockedCard: some View {
        VStack(alignment: .leading, spacing: 6) {
            Label("New skills ready", systemImage: "sparkles")
                .kitSans(15, weight: .semibold)
                .foregroundStyle(Theme.kitTeal)
            ForEach(model.unlockedConcepts, id: \.self) { name in
                Text("• \(name)")
                    .kitSans(14)
                    .foregroundStyle(Theme.kitInk)
            }
        }
        .lessonCard(padding: Space.lg, tint: Theme.kitMint)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Level moment (pass 2)

/// The level moment as a paper card: the teal level ring after the lesson, the
/// moment's title (a level-up, a full lesson passed, or what passing needs) and
/// its line. A level-up sits on sand with its title in amber and leads the screen.
struct LessonLevelCard: View {
    let moment: LessonLevelMoment
    @ScaledMetric(relativeTo: .title) private var ringSize: CGFloat = 64

    private enum Layout {
        static let ringLine: CGFloat = 6
        static let ringMax: CGFloat = 96
    }

    var body: some View {
        HStack(alignment: .center, spacing: Space.lg) {
            ring
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(moment.title)
                    .kitDisplay(moment.isLevelUp ? 24 : 20)
                    .foregroundStyle(moment.isLevelUp ? Theme.kitAmberText : Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
                Text(moment.line)
                    .kitSans(14)
                    .foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
                Text(moment.badge.line)
                    .kitSans(13, weight: .semibold)
                    .foregroundStyle(Theme.kitTeal)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .lessonCard(padding: Space.lg, tint: moment.isLevelUp ? Theme.kitSand : nil)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(moment.spoken)
        .accessibilityAddTraits(moment.isLevelUp ? .isHeader : [])
    }

    private var ring: some View {
        let side = min(ringSize, Layout.ringMax)
        return LessonPaperRing(fraction: moment.badge.fraction, lineWidth: Layout.ringLine, color: Theme.kitTeal) {
            Text(moment.badge.badge)
                .kitDisplay(19)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
        }
        .frame(width: side, height: side)
        .accessibilityHidden(true)
    }
}
