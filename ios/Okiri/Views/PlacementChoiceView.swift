//
//  PlacementChoiceView.swift
//  Okiri
//
//  After the account exists (redesign pass 2, guest-first), a learner who has
//  not placed chooses how Okiri finds their level:
//  - "Take a placement test": the existing adaptive placement (`AssessmentView`,
//    first run), shown in place with a way back to this choice;
//  - "Let Okiri figure it out": the existing declared-beginner placement
//    (`AppStore.placeAsDeclaredBeginner`); the level then adapts from feed and
//    lesson answers.
//  Either one places the learner (`hasCompletedAssessment`), which is what the
//  root reads to open the app (`AppEntry`).
//

import SwiftUI

struct PlacementChoiceView: View {
    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var takingTest = false

    private enum Layout {
        static let gutter: CGFloat = 20
        static let cardRadius: CGFloat = 28
        static let cardMinHeight: CGFloat = 150
        static let iconSize: CGFloat = 48
        static let glyphSize: CGFloat = 96
    }

    var body: some View {
        ZStack {
            if takingTest {
                AssessmentView(isFirstRun: true, onLeave: { takingTest = false })
                    .transition(.opacity)
            } else {
                choices
                    .transition(.opacity)
            }
        }
        .animation(Theme.motion(.easeInOut(duration: 0.25), reduceMotion: reduceMotion), value: takingTest)
    }

    // MARK: - Choices

    private var choices: some View {
        ZStack {
            AuraBackground()
            ScrollView {
                VStack(alignment: .leading, spacing: Space.lg) {
                    header
                    if store.canTakePlacementTest {
                        choiceCard(
                            title: OnboardingCopy.placementTestTitle,
                            detail: OnboardingCopy.placementTestDetail,
                            systemImage: "graduationcap.fill",
                            colors: [Color(hex: "FB923C"), Color(hex: "C2410C")],
                            hint: "Starts a short level check",
                            action: { startTest() }
                        )
                    }
                    choiceCard(
                        title: OnboardingCopy.figureItOutTitle,
                        detail: OnboardingCopy.figureItOutDetail,
                        systemImage: "sparkles",
                        colors: [Color(hex: "14B8A6"), Color(hex: "0F766E")],
                        hint: "Starts from the first words and adapts as you go",
                        action: { figureItOut() }
                    )
                }
                .padding(.horizontal, Layout.gutter)
                .padding(.vertical, Space.xxl)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(OnboardingCopy.placementTitle)
                .scaledFont(32, weight: .heavy)
                .tracking(-0.5)
                .foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            if store.canTakePlacementTest {
                Text(OnboardingCopy.placementSubtitle)
                    .scaledFont(16)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.top, Space.xl)
        .padding(.bottom, Space.sm)
    }

    private func choiceCard(title: String, detail: String, systemImage: String, colors: [Color],
                            hint: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 10) {
                Image(systemName: systemImage)
                    .scaledFont(20, weight: .semibold)
                    .foregroundStyle(.white)
                    .frame(width: Layout.iconSize, height: Layout.iconSize)
                    .glassSurface(in: Circle())
                    .accessibilityHidden(true)
                Spacer(minLength: Space.md)
                Text(title)
                    .scaledFont(22, weight: .bold)
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: false, vertical: true)
                Text(detail)
                    .scaledFont(15)
                    .foregroundStyle(.white.opacity(0.85))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(Space.xl)
            .frame(maxWidth: .infinity, minHeight: Layout.cardMinHeight, alignment: .leading)
            .background(cardBackground(systemImage: systemImage, colors: colors))
            .clipShape(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
        .accessibilityHint(hint)
    }

    private func cardBackground(systemImage: String, colors: [Color]) -> some View {
        ZStack(alignment: .topTrailing) {
            LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
            Image(systemName: systemImage)
                .font(.system(size: Layout.glyphSize, weight: .black))
                .foregroundStyle(.white.opacity(0.12))
                .offset(x: 16, y: -8)
                .accessibilityHidden(true)
        }
    }

    // MARK: - Actions

    private func startTest() {
        Haptics.select()
        takingTest = true
    }

    private func figureItOut() {
        Haptics.success()
        store.placeAsDeclaredBeginner()
    }
}
