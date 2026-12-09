//
//  SleepView.swift
//  OkiriKids
//
//  The fox curls up to sleep (docs/okiri-kids-spec.md §5.4, §5.6). A calm, dimmed scene, the sleep
//  line said once, the "days we played this week" row that only fills up, the sticker book, and
//  home. No countdown to tomorrow, no "one more", nothing to buy, never a loss.
//  More play only happens if a grown-up grants extra play in the parent area.
//

import SwiftUI

struct SleepView: View {
    let model: KidsAppModel

    @State private var spoken = false
    @State private var showBook = false

    private var reason: KidsSleepReason { model.session?.sleepReason ?? .adventureDone }

    /// "sleep.done" after the whole adventure; the calm limit line for the daily limit and quiet hours.
    private var lineId: String { reason == .adventureDone ? "sleep.done" : "sleep.limit" }

    private var weekRow: [Bool] {
        KidsRewards.weekRow(model.activeRecord?.rewards ?? KidsRewardsState(), today: model.now(),
                            calendar: model.calendar)
    }

    var body: some View {
        ZStack {
            LinearGradient(colors: [KidsStyle.nightSoft, KidsStyle.night], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            StarsBackdrop()
            VStack(spacing: 22) {
                HStack {
                    HomeButton { model.leaveToPicker() }
                    Spacer()
                    ParentEntryButton(model: model)
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                Spacer()
                FoxView(pose: .sleep, size: 220)
                ReaderText(text: model.foxLine(lineId)?.text ?? "", band: model.playBand, font: KidsStyle.heading,
                           color: KidsStyle.foxHalo)
                    .padding(.horizontal, 24)
                WeekLeaves(filled: weekRow)
                    .padding(.top, 8)
                LearnTogetherHomeWords(model: model)
                Spacer()
                Button {
                    showBook = true
                } label: {
                    Label("Sticker book", systemImage: "book.fill")
                }
                .buttonStyle(KidsButtonStyle(color: KidsStyle.sun, foreground: KidsStyle.ink))
                .accessibilityLabel("Open the sticker book")
                .padding(.bottom, 28)
            }
        }
        .sheet(isPresented: $showBook) {
            StickerBookView(model: model)
        }
        // Said once, after any sticker card has been put away.
        .task(id: model.newSticker == nil) {
            guard model.newSticker == nil, !spoken else { return }
            spoken = true
            await model.pause(0.6)
            await model.sayFox(lineId, slow: true)
        }
    }
}

/// "Days we played this week": little leaves that only fill up. Empty spots are soft and neutral.
private struct WeekLeaves: View {
    let filled: [Bool]

    var body: some View {
        HStack(spacing: 10) {
            ForEach(Array(filled.enumerated()), id: \.offset) { _, isFilled in
                ZStack {
                    Circle()
                        .fill(isFilled ? KidsStyle.leaf.opacity(0.35) : Color.white.opacity(0.08))
                        .frame(width: 40, height: 40)
                    Image(systemName: "leaf.fill")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(isFilled ? KidsStyle.leaf : Color.white.opacity(0.15))
                }
            }
        }
        .padding(12)
        .background(Capsule().fill(Color.white.opacity(0.06)))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Leaves for the days we played this week")
    }
}

/// A few soft, still stars.
private struct StarsBackdrop: View {
    private let spots: [(x: CGFloat, y: CGFloat, size: CGFloat)] = [
        (0.12, 0.10, 10), (0.30, 0.20, 6), (0.55, 0.08, 8), (0.80, 0.16, 12), (0.90, 0.32, 6),
        (0.20, 0.38, 7), (0.70, 0.42, 5), (0.08, 0.60, 6), (0.88, 0.62, 8), (0.45, 0.30, 5),
    ]

    var body: some View {
        GeometryReader { geo in
            ForEach(Array(spots.enumerated()), id: \.offset) { _, s in
                Image(systemName: "sparkle")
                    .font(.system(size: s.size))
                    .foregroundStyle(KidsStyle.sun.opacity(0.5))
                    .position(x: geo.size.width * s.x, y: geo.size.height * s.y)
            }
            Image(systemName: "moon.fill")
                .font(.system(size: 44))
                .foregroundStyle(KidsStyle.sun.opacity(0.8))
                .position(x: geo.size.width * 0.82, y: geo.size.height * 0.07 + 40)
        }
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }
}
