//
//  TodayCard.swift
//  FluentFrenchIOS
//
//  The daily Today card (redesign pass 2), pinned as the first page of For you:
//  continue your lesson, "Mix it up", what is due for review, and the level
//  ring, with the day's highlight above them. Swipe past it and the feed flows.
//
//  It only draws and reports. What it says comes from `FeedToday`
//  (`FeedPractice.todayItem`) and the level ring from `LevelRingBadge` (full
//  lessons passed, `LevelProgress`); every tap goes to the home screen, which
//  starts the existing lesson, mixed session or review (`AppStore.lessonOutcome`).
//

import SwiftUI

/// What the Today card's buttons ask for.
struct TodayCardActions {
    var continueLesson: () -> Void
    var mixItUp: () -> Void
    var review: () -> Void
    var openLearn: () -> Void
}

private enum Layout {
    static let gutter: CGFloat = 20
    static let titleSize: CGFloat = 34
    static let titleTracking: CGFloat = -0.8
    static let heroRadius: CGFloat = 28
    static let heroPadding: CGFloat = 20
    static let tileRadius: CGFloat = 24
    static let tileMinHeight: CGFloat = 112
    static let ring: CGFloat = 64
    static let ringLine: CGFloat = 7
    static let iconBadge: CGFloat = 40
    static let sectionSpacing: CGFloat = 16
}

/// One full page of the feed: the Today card over the aura.
struct TodayCardPage: View {
    let today: FeedToday
    let ring: LevelRingBadge
    /// Whether the due number may be called "due" yet (`AppStore.showsDueCount`).
    let showsDueCount: Bool
    let insets: FeedChromeInsets
    let actions: TodayCardActions

    var body: some View {
        ZStack(alignment: .top) {
            AuraBackground()
            // The feed pages vertically, so the card is NOT in a scroll view of its
            // own when it fits: a nested vertical scroll would swallow the swipe
            // past Today. Only at large text sizes, where it cannot fit, does it
            // scroll (and the learner swipes past from its end).
            ViewThatFits(in: .vertical) {
                paddedCard
                ScrollView(.vertical) { paddedCard }
                    .scrollIndicators(.hidden)
            }
        }
    }

    private var paddedCard: some View {
        TodayCard(today: today, ring: ring, showsDueCount: showsDueCount, actions: actions)
            .padding(.horizontal, Layout.gutter)
            .padding(.top, insets.top + Space.sm)
            .padding(.bottom, insets.safeBottom + Space.xxl)
    }
}

/// The Today card's content.
struct TodayCard: View {
    let today: FeedToday
    let ring: LevelRingBadge
    let showsDueCount: Bool
    let actions: TodayCardActions

    var body: some View {
        VStack(alignment: .leading, spacing: Layout.sectionSpacing) {
            header
            if let highlight = today.highlight { highlightRow(highlight) }
            lessonHero
            practiceRow
            levelTile
            swipeHint
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: Header

    private var header: some View {
        HStack(alignment: .firstTextBaseline, spacing: Space.md) {
            Text("Today")
                .tracking(Layout.titleTracking)
                .scaledFont(Layout.titleSize, weight: .bold)
                .foregroundStyle(Theme.text)
                .accessibilityAddTraits(.isHeader)
            Spacer(minLength: 0)
            if today.streak > 0 {
                GlassPill(tint: Theme.primary) {
                    Image(systemName: "flame.fill")
                    Text("\(today.streak)")
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("\(today.streak) day streak")
            }
        }
    }

    private func highlightRow(_ highlight: FeedTodayHighlight) -> some View {
        HStack(spacing: Space.sm) {
            Image(systemName: highlight.systemImage)
                .foregroundStyle(Theme.accent)
                .accessibilityHidden(true)
            Text(highlight.line)
                .foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .scaledFont(15, weight: .semibold)
        .padding(.horizontal, Space.lg)
        .padding(.vertical, Space.md)
        .glassSurface(in: Capsule())
        .accessibilityElement(children: .combine)
    }

    // MARK: Lesson hero

    @ViewBuilder
    private var lessonHero: some View {
        if let title = today.nextLessonTitle, today.hasNextLesson {
            VStack(alignment: .leading, spacing: Space.lg) {
                HStack(alignment: .top, spacing: Space.md) {
                    VStack(alignment: .leading, spacing: Space.xs) {
                        Text("Your next lesson")
                            .scaledFont(14, weight: .semibold)
                            .foregroundStyle(.white.opacity(0.85))
                        Text(title)
                            .tracking(-0.4)
                            .scaledFont(26, weight: .bold)
                            .foregroundStyle(.white)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .accessibilityElement(children: .combine)
                    Spacer(minLength: 0)
                    Image(systemName: "graduationcap.fill")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(width: Layout.iconBadge, height: Layout.iconBadge)
                        .glassSurface(in: Circle())
                        .accessibilityHidden(true)
                }
                Button {
                    Haptics.select()
                    actions.continueLesson()
                } label: {
                    Label("Continue lesson", systemImage: "play.fill")
                }
                .buttonStyle(PrimaryCapsuleButtonStyle(fill: Theme.primaryDark))
                .accessibilityHint("Starts your next full lesson")
            }
            .padding(Layout.heroPadding)
            .background(Theme.primaryGradient)
            .clipShape(RoundedRectangle(cornerRadius: Layout.heroRadius, style: .continuous))
        } else {
            VStack(alignment: .leading, spacing: Space.xs) {
                Text("No new lesson right now")
                    .scaledFont(20, weight: .bold)
                    .foregroundStyle(Theme.text)
                Text("Mix it up or review below, or open Learn for the full path.")
                    .scaledFont(15)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(Layout.heroPadding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.heroRadius, style: .continuous))
            .accessibilityElement(children: .combine)
        }
    }

    // MARK: Mix it up + review

    @ViewBuilder
    private var practiceRow: some View {
        if today.canMixItUp || today.hasReviews {
            HStack(spacing: Space.md) {
                if today.canMixItUp {
                    practiceTile(title: "Mix it up", detail: "A bit of everything you're learning",
                                 systemImage: "shuffle", tint: nil,
                                 hint: "Starts a mixed session", action: actions.mixItUp)
                }
                if today.hasReviews {
                    practiceTile(title: HomeCopy.deckHeroTitle(due: today.reviewsDue, showsDueCount: showsDueCount),
                                 detail: "Swipe through what's due",
                                 systemImage: "square.stack.3d.up.fill", tint: Theme.secondary,
                                 hint: "Starts your review", action: actions.review)
                }
            }
        }
    }

    private func practiceTile(title: String, detail: String, systemImage: String, tint: Color?,
                              hint: String, action: @escaping () -> Void) -> some View {
        Button {
            Haptics.select()
            action()
        } label: {
            VStack(alignment: .leading, spacing: Space.sm) {
                Image(systemName: systemImage)
                    .scaledFont(18, weight: .semibold)
                    .foregroundStyle(.white)
                    .accessibilityHidden(true)
                Spacer(minLength: 0)
                Text(title)
                    .scaledFont(17, weight: .bold)
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: false, vertical: true)
                Text(detail)
                    .scaledFont(13)
                    .foregroundStyle(.white.opacity(0.8))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(Space.lg)
            .frame(maxWidth: .infinity, minHeight: Layout.tileMinHeight, alignment: .topLeading)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous),
                          tint: tint, interactive: true)
            .contentShape(RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityHint(hint)
    }

    // MARK: Level

    private var levelTile: some View {
        Button {
            Haptics.tap()
            actions.openLearn()
        } label: {
            HStack(spacing: Space.lg) {
                ProgressRing(fraction: ring.fraction, lineWidth: Layout.ringLine, color: Theme.primary) {
                    Text(ring.badge)
                        .scaledFont(17, weight: .heavy)
                        .foregroundStyle(Theme.text)
                }
                .frame(width: Layout.ring, height: Layout.ring)
                .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 2) {
                    Text(ring.line)
                        .scaledFont(16, weight: .bold)
                        .foregroundStyle(Theme.text)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(ring.goalLine)
                        .scaledFont(14)
                        .foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 0)
                Image(systemName: "chevron.right")
                    .scaledFont(14, weight: .semibold)
                    .foregroundStyle(Theme.textMuted)
                    .accessibilityHidden(true)
            }
            .padding(Space.lg)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: Layout.tileRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(ring.spoken)
        .accessibilityValue(ring.goalLine)
        .accessibilityHint("Opens Learn: your path, full lessons and practice")
        .accessibilityAddTraits(.isButton)
    }

    private var swipeHint: some View {
        HStack(spacing: Space.xs) {
            Image(systemName: "chevron.up")
            Text("Swipe up for your feed")
        }
        .scaledFont(13, weight: .semibold)
        .foregroundStyle(Theme.textMuted)
        .frame(maxWidth: .infinity)
        .padding(.top, Space.sm)
        .accessibilityHidden(true)
    }
}
