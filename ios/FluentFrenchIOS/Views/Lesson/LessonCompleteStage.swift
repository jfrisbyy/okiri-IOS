//
//  LessonCompleteStage.swift
//  FluentFrenchIOS
//
//  The completion screen (C5 / C26): first-attempt accuracy, the capstone
//  held/slipped tally (C16), XP, best run, the displayed level, the missed items
//  with their answers and "Practice these now", and any skills now ready. The
//  day line ("First lesson today — done", "Day 1 streak started") and the "Next
//  lesson" button continue the day (UX-05); the numbers come from
//  `AppStore.nextLessonOffer`, the words from `HomeCopy` / `LessonCopy`.
//
//  Redesign: the score as a `ProgressRing` in a glass card, XP / run / solid as
//  glass stat tiles, the day and streak card in glass, and the buttons
//  `LessonCompletionActions` decided on — "Next lesson" leads whenever it is
//  offered as the lead.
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
        static let ringLine: CGFloat = 12
        static let tileRadius: CGFloat = 22
    }

    var body: some View {
        if let summary = model.summary {
            content(summary)
        } else {
            ProgressView().tint(Theme.primary)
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
            .scaledFont(14)
            .foregroundStyle(Theme.textSecondary)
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
            scoreRing(summary)
            Text(title(for: summary))
                .scaledFont(LessonLayout.title, weight: .bold)
                .tracking(-0.5)
                .foregroundStyle(Theme.text)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
        }
        .frame(maxWidth: .infinity)
        .lessonCard(padding: Space.xl, alignment: .center)
    }

    private func scoreRing(_ summary: LessonSummary) -> some View {
        ProgressRing(fraction: Double(summary.accuracyPercent) / 100, lineWidth: Layout.ringLine,
                     color: Theme.primary) {
            VStack(spacing: 0) {
                Text("\(summary.accuracyPercent)%")
                    .font(.system(.largeTitle, design: .rounded, weight: .heavy))
                    .foregroundStyle(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                Text("\(summary.scoredCorrect)/\(summary.scored)")
                    .scaledFont(15, weight: .semibold)
                    .foregroundStyle(.white.opacity(0.8))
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
    /// three glass tiles.
    private func statTiles(_ summary: LessonSummary) -> some View {
        let bonus = finishingBonus(summary)
        return HStack(alignment: .top, spacing: Space.md) {
            statTile("star.fill", Theme.warningText, value: "+\(summary.xp + bonus)", label: "XP earned",
                     detail: bonus > 0 ? "includes +\(bonus) for finishing" : nil)
            statTile(LessonCopy.runSymbol, Theme.primaryText, value: "\(summary.bestCombo)",
                     label: LessonCopy.bestRunLabel, spoken: LessonCopy.bestRunValue(summary.bestCombo))
            if !model.isCapstone {
                statTile("checkmark.seal.fill", Theme.successText, value: "\(summary.masteredCount)",
                         label: LessonCopy.solidSummaryLabel)
            }
        }
    }

    private func statTile(_ icon: String, _ color: Color, value: String, label: String,
                          detail: String? = nil, spoken: String? = nil) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Image(systemName: icon)
                .scaledFont(17, weight: .semibold)
                .foregroundStyle(color)
                .accessibilityHidden(true)
            Text(value)
                .scaledFont(26, weight: .heavy)
                .foregroundStyle(Theme.text)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
            Text(label)
                .scaledFont(13, weight: .medium)
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
            if let detail {
                Text(detail)
                    .scaledFont(11)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(Space.md)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(label)
        .accessibilityValue([spoken ?? value, detail].compactMap { $0 }.joined(separator: ", "))
    }

    /// Where the day stands, never against a goal: "First lesson today — done" and
    /// "Day 1 streak started".
    private func dayCard(_ offer: NextLessonOffer) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            HStack(spacing: Space.md) {
                Image(systemName: "graduationcap.fill")
                    .foregroundStyle(Theme.secondary)
                    .frame(width: 28 * Theme.chromeScale(typeScale))
                    .accessibilityHidden(true)
                Text(dayLine(offer))
                    .scaledFont(16, weight: .semibold)
                    .foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
            }
            if let streak = LessonCopy.streakLine(offer) {
                HStack(spacing: Space.md) {
                    Image(systemName: "flame.fill")
                        .foregroundStyle(Theme.primary)
                        .frame(width: 28 * Theme.chromeScale(typeScale))
                        .accessibilityHidden(true)
                        .symbolEffect(.bounce, value: streakBeat)
                    Text(streak)
                        .scaledFont(17, weight: .bold)
                        .foregroundStyle(offer.celebrates ? Theme.primaryText : Theme.text)
                        .fixedSize(horizontal: false, vertical: true)
                    Spacer(minLength: 0)
                }
            }
        }
        .padding(Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: LessonLayout.rowRadius, style: .continuous),
                      tint: offer.celebrates ? Theme.primary.opacity(0.35) : nil)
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
        GlassPill(tint: Theme.warning.opacity(0.45)) {
            Image(systemName: "trophy.fill").foregroundStyle(Theme.warningText).accessibilityHidden(true)
            Text("New personal best!")
        }
        .accessibilityElement(children: .combine)
    }

    /// The level and any skill released early, as glass rows. The level is the
    /// displayed one (full lessons passed, pass 2); the level card above already
    /// shows it when there is a level moment.
    private func detailRows(_ summary: LessonSummary) -> some View {
        let level = store.certifiedLevel.rawValue
        let released = summary.releasedConceptIds.compactMap { store.concept($0)?.name }
        return VStack(spacing: Space.sm) {
            if model.levelMoment == nil {
                detailRow("chart.line.uptrend.xyaxis", Theme.secondary, "Level", level)
            }
            if !released.isEmpty {
                detailRow("arrow.right.circle.fill", Theme.secondary, "Moved on early", released.joined(separator: ", "))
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
                .scaledFont(15)
                .foregroundStyle(Theme.textSecondary)
            Spacer()
            Text(value)
                .scaledFont(17, weight: .bold)
                .foregroundStyle(Theme.text)
                .multilineTextAlignment(.trailing)
        }
        .padding(Space.lg)
        .glassSurface(in: RoundedRectangle(cornerRadius: LessonLayout.rowRadius, style: .continuous))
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
                tallyChip("checkmark.circle.fill", Theme.successText, Theme.success, "\(summary.held.count)", "held")
                tallyChip("xmark.circle.fill", Theme.errorText, Theme.error, "\(summary.slipped.count)", "slipped")
            }
            if !unlisted.isEmpty {
                VStack(alignment: .leading, spacing: 6) {
                    LessonSectionLabel(text: "Slipped", color: Theme.errorText)
                    ForEach(unlisted) { gap in
                        HStack(spacing: 8) {
                            Text(gap.frenchWord).scaledFont(16, weight: .semibold).foregroundStyle(Theme.text)
                            Text("— \(gap.englishTranslation)").scaledFont(14).foregroundStyle(Theme.textSecondary)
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
            Image(systemName: icon).scaledFont(20).foregroundStyle(color).accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 0) {
                Text(value).scaledFont(20, weight: .heavy).foregroundStyle(Theme.text)
                Text(label).scaledFont(12).foregroundStyle(Theme.textSecondary)
            }
        }
        .padding(.horizontal, Space.lg)
        .padding(.vertical, Space.md)
        .frame(maxWidth: .infinity)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous),
                      tint: tint.opacity(0.3))
        .accessibilityElement(children: .combine)
    }

    // MARK: Missed and unlocked

    private func missedCard(_ summary: LessonSummary) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text(model.isCapstone ? "What slipped, with the answers" : "Missed items")
                .scaledFont(20, weight: .semibold)
                .foregroundStyle(Theme.text)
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
                    .scaledFont(14)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .lessonCard(padding: Space.lg)
    }

    private var unlockedCard: some View {
        VStack(alignment: .leading, spacing: 6) {
            Label("New skills ready", systemImage: "sparkles")
                .scaledFont(15, weight: .bold)
                .foregroundStyle(Theme.successText)
            ForEach(model.unlockedConcepts, id: \.self) { name in
                Text("• \(name)")
                    .scaledFont(14)
                    .foregroundStyle(Theme.text.opacity(0.85))
            }
        }
        .lessonCard(padding: Space.lg, tint: Theme.success.opacity(0.35))
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Level moment (pass 2)

/// The level moment as a glass card: the level ring after the lesson, the
/// moment's title (a level-up, a full lesson passed, or what passing needs) and
/// its line. A level-up is tinted orange and leads the screen.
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
                    .scaledFont(moment.isLevelUp ? 22 : 18, weight: .bold)
                    .foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
                Text(moment.line)
                    .scaledFont(14)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                Text(moment.badge.line)
                    .scaledFont(13, weight: .semibold)
                    .foregroundStyle(Theme.primaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .padding(Space.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: LessonLayout.rowRadius, style: .continuous),
                      tint: moment.isLevelUp ? Theme.primary.opacity(0.45) : Theme.secondary.opacity(0.3))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(moment.spoken)
        .accessibilityAddTraits(moment.isLevelUp ? .isHeader : [])
    }

    private var ring: some View {
        let side = min(ringSize, Layout.ringMax)
        return ProgressRing(fraction: moment.badge.fraction, lineWidth: Layout.ringLine, color: Theme.primary) {
            Text(moment.badge.badge)
                .scaledFont(17, weight: .heavy)
                .foregroundStyle(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
        }
        .frame(width: side, height: side)
        .accessibilityHidden(true)
    }
}
