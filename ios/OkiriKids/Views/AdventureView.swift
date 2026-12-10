//
//  AdventureView.swift
//  OkiriKids
//
//  Today's adventure (docs/okiri-kids-spec.md §5.4): a calm path of dots (no numbers, no timer, no
//  score), the fox saying the step's instruction out loud (pre-readers never need to read), then the
//  step's game. When the session sleeps (done, daily limit, quiet hours) the sleep scene takes over.
//  A new sticker shows as a gentle card; a tap puts it in the book.
//
//  Each step is hosted with `.id(step.id)` so every game starts from fresh state.
//

import SwiftUI

struct AdventureView: View {
    let model: KidsAppModel

    var body: some View {
        ZStack {
            content
            if let sticker = model.newSticker {
                StickerCard(sticker: sticker) { model.dismissSticker() }
                    .transition(.opacity.combined(with: .scale(scale: 0.9)))
                    .zIndex(1)
            }
        }
        .kidsBackground()
        .animation(.spring(response: 0.45, dampingFraction: 0.8), value: model.newSticker)
    }

    @ViewBuilder private var content: some View {
        if let session = model.session {
            if session.isAsleep {
                SleepView(model: model)
            } else if let step = session.currentStep {
                VStack(spacing: 0) {
                    AdventureTopBar(model: model, step: step, done: session.stepsDone, total: session.stepsTotal)
                    StepHost(model: model, step: step)
                        .id(StepHost.identity(step, together: model.isLearningTogether))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    LearnTogetherStrip(model: model, step: step)
                }
            } else {
                GettingReadyView(model: model)
            }
        } else {
            GettingReadyView(model: model)
        }
    }
}

// MARK: - Top bar: home, the path, the fox (tap to hear the instruction again)

private struct AdventureTopBar: View {
    let model: KidsAppModel
    let step: AdventureStep
    let done: Int
    let total: Int

    var body: some View {
        HStack(spacing: 12) {
            HomeButton { model.leaveToPicker() }
            PathDots(done: done, total: total)
                .frame(maxWidth: .infinity)
            Button {
                model.sayFoxNow(StepHost.introLineId(step.kind))
            } label: {
                FoxView(pose: StepHost.pose(for: step.kind), size: KidsStyle.minTap, bobbing: false)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Hear the fox again")
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }
}

/// The calm path: finished dots are filled, the current one is a little bigger. No numbers.
struct PathDots: View {
    let done: Int
    let total: Int

    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<max(total, 1), id: \.self) { i in
                if i > 0 {
                    Capsule()
                        .fill(i <= done ? KidsStyle.leaf.opacity(0.6) : KidsStyle.neutralSlot)
                        .frame(height: 4)
                        .frame(maxWidth: 22)
                }
                dot(i)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Your adventure path")
    }

    @ViewBuilder private func dot(_ i: Int) -> some View {
        if i < done {
            Circle().fill(KidsStyle.leaf).frame(width: 16, height: 16)
        } else if i == done {
            Circle()
                .fill(KidsStyle.accent)
                .frame(width: 24, height: 24)
                .overlay(Circle().strokeBorder(Color.white, lineWidth: 3))
                .shadow(color: KidsStyle.accent.opacity(0.4), radius: 4)
        } else {
            Circle().fill(KidsStyle.neutralSlot).frame(width: 14, height: 14)
        }
    }
}

// MARK: - One step: the fox's spoken instruction, then the game

struct StepHost: View {
    let model: KidsAppModel
    let step: AdventureStep
    @State private var introDone = false

    static func introLineId(_ kind: KidsActivityKind) -> String { "intro.\(kind.rawValue)" }

    static func pose(for kind: KidsActivityKind) -> FoxPose {
        switch kind {
        case .listenAndTap: return .idea
        case .memoryMatch: return .think
        case .singAlong: return .cheer
        case .teachTheFox: return .think
        case .sentenceBlocks: return .idea
        case .listenAndRepeat: return .wink
        case .homeHunt: return .bird
        case .story: return .bird
        case .colouring: return .idea
        case .simonSays: return .wave
        case .guidedTalk: return .wink
        }
    }

    var body: some View {
        Group {
            if introDone {
                game
                    .transition(.opacity)
            } else {
                intro
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: introDone)
        // Waits for a sticker card to be put away before the fox speaks.
        .task(id: model.newSticker == nil) {
            guard model.newSticker == nil, !introDone else { return }
            await model.pause(0.3)
            await model.sayFox(Self.introLineId(step.kind))
            if !Task.isCancelled { introDone = true }
        }
    }

    private var intro: some View {
        VStack(spacing: 28) {
            Spacer()
            FoxView(pose: Self.pose(for: step.kind), size: 200)
            ReaderText(text: model.foxLine(Self.introLineId(step.kind))?.text ?? "", band: model.playBand,
                       font: KidsStyle.heading)
                .padding(.horizontal, 24)
            Button {
                model.audio.stop()
                introDone = true
            } label: {
                Image(systemName: "play.fill")
                    .font(.system(size: 30, weight: .bold))
            }
            .buttonStyle(KidsButtonStyle(color: KidsStyle.leaf))
            .accessibilityLabel("Start")
            Spacer()
        }
        .frame(maxWidth: .infinity)
    }

    @ViewBuilder private var game: some View {
        switch step.kind {
        case .listenAndTap: ListenAndTapView(model: model, step: step)
        case .memoryMatch: MemoryMatchView(model: model, step: step)
        case .singAlong: SingAlongView(model: model, step: step)
        case .teachTheFox: TeachTheFoxView(model: model, step: step)
        case .sentenceBlocks: SentenceBlocksView(model: model, step: step)
        case .listenAndRepeat: ListenAndRepeatView(model: model, step: step)
        case .homeHunt: HomeHuntView(model: model, step: step)
        case .story: StoryView(model: model, step: step)
        case .colouring: ColouringView(model: model, step: step)
        case .simonSays: SimonSaysView(model: model, step: step)
        case .guidedTalk: GuidedTalkView(model: model, step: step)
        }
    }
}

// MARK: - Nothing to play yet (content missing or still loading)

private struct GettingReadyView: View {
    let model: KidsAppModel

    var body: some View {
        VStack(spacing: 24) {
            HStack {
                HomeButton { model.leaveToPicker() }
                Spacer()
            }
            .padding(16)
            Spacer()
            FoxView(pose: .think, size: 180)
            Text("The fox is getting ready…")
                .font(KidsStyle.heading)
                .foregroundStyle(KidsStyle.ink)
                .multilineTextAlignment(.center)
            Spacer()
        }
    }
}

// MARK: - A new sticker

private struct StickerCard: View {
    let sticker: KidsSticker
    let dismiss: () -> Void

    private var reasonText: String {
        switch sticker.reason {
        case .adventure: return "for today's adventure"
        case .song: return "for learning a song"
        case .story: return "for finishing a story"
        }
    }

    var body: some View {
        ZStack {
            Color.black.opacity(0.25)
                .ignoresSafeArea()
                .onTapGesture(perform: dismiss)
            Button(action: dismiss) {
                VStack(spacing: 16) {
                    FoxView(pose: .cheer, size: 110)
                    PictureView(picture: sticker.art, size: 120)
                    Text("A new sticker!")
                        .font(KidsStyle.heading)
                        .foregroundStyle(KidsStyle.ink)
                    Text(reasonText)
                        .font(KidsStyle.small)
                        .foregroundStyle(KidsStyle.softInk)
                    Image(systemName: "hand.tap.fill")
                        .font(.system(size: 28))
                        .foregroundStyle(KidsStyle.accent)
                        .padding(.top, 4)
                }
                .padding(32)
                .frame(maxWidth: 360)
                .background(
                    RoundedRectangle(cornerRadius: 36, style: .continuous).fill(KidsStyle.card)
                        .shadow(color: KidsStyle.ink.opacity(0.2), radius: 20, y: 8)
                )
            }
            .buttonStyle(.plain)
            .padding(24)
            .accessibilityLabel("A new sticker \(reasonText). Tap to put it in your book.")
        }
    }
}
