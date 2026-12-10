//
//  SentenceBlocksView.swift
//  OkiriKids
//
//  Build-a-sentence blocks (7+; KidsGames.sentenceBlocks): tap blocks from the tray to snap them
//  onto the track, tap a placed block to take it back. When the track is full it is checked: the
//  sentence is said out loud when it's right; otherwise the first wrong block wiggles and goes back
//  to the tray with the ones after it. The fox's light bulb puts the first block in place.
//

import SwiftUI

struct SentenceBlocksView: View {
    let model: KidsAppModel
    let step: AdventureStep

    private let sentence: KidsSentence?
    @State private var game: SentenceBlocksGame?
    @State private var wiggleId: Int?
    @State private var wiggles = 0
    @State private var solved = false
    @State private var checking = false

    init(model: KidsAppModel, step: AdventureStep) {
        self.model = model
        self.step = step
        let sentence = step.sentenceId.flatMap { model.pack?.sentence(id: $0) }
        self.sentence = sentence
        _game = State(initialValue: sentence.map { KidsGames.sentenceBlocks($0, seed: model.seed(for: step)) })
    }

    var body: some View {
        VStack(spacing: 22) {
            if let sentence, let game {
                Text(sentence.english)
                    .font(KidsStyle.body)
                    .foregroundStyle(KidsStyle.softInk)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
                    .padding(.top, 12)
                track(game)
                Spacer(minLength: 4)
                tray(game)
                HStack(spacing: 16) {
                    Button {
                        model.audio.say(sentence.target, language: model.playLanguage, audio: sentence.audio)
                    } label: {
                        Image(systemName: "speaker.wave.2.fill")
                            .font(.system(size: 26, weight: .bold))
                    }
                    .buttonStyle(KidsButtonStyle(color: KidsStyle.sky))
                    .accessibilityLabel("Hear the sentence")
                    Button {
                        hint()
                    } label: {
                        Image(systemName: "lightbulb.fill")
                            .font(.system(size: 26, weight: .bold))
                    }
                    .buttonStyle(KidsButtonStyle(color: KidsStyle.sun, foreground: KidsStyle.ink))
                    .disabled(solved)
                    .accessibilityLabel("Hint: the first block")
                }
                .padding(.bottom, 16)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .overlay {
            if solved { CheerOverlay(pose: .thumbsUp) }
        }
        .animation(.spring(response: 0.35, dampingFraction: 0.75), value: game)
        .animation(.easeInOut(duration: 0.3), value: solved)
        .task {
            // No sentence for this step (an older pack): move on gently.
            if sentence == nil { await model.finishGame(step, evidence: []) }
        }
    }

    private func track(_ game: SentenceBlocksGame) -> some View {
        FlowLayout(spacing: 10) {
            ForEach(game.placed) { block in
                Button {
                    remove(block)
                } label: {
                    blockLabel(block.text)
                }
                .buttonStyle(KidsTileStyle(fill: KidsStyle.sun.opacity(0.6), border: solved ? KidsStyle.leaf : KidsStyle.sun))
                .wiggle(wiggleId == block.id ? wiggles : 0)
                .accessibilityLabel("Placed block: \(block.text). Tap to take it back.")
            }
        }
        .frame(maxWidth: .infinity, minHeight: 90)
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: KidsStyle.corner, style: .continuous)
                .strokeBorder(KidsStyle.neutralSlot, style: StrokeStyle(lineWidth: 3, dash: [10, 8]))
        )
        .padding(.horizontal, 16)
    }

    private func tray(_ game: SentenceBlocksGame) -> some View {
        FlowLayout(spacing: 12) {
            ForEach(game.tray) { block in
                Button {
                    place(block)
                } label: {
                    blockLabel(block.text)
                }
                .buttonStyle(KidsTileStyle())
                .accessibilityLabel("Block: \(block.text)")
            }
        }
        .frame(maxWidth: .infinity, minHeight: 90)
        .padding(.horizontal, 16)
    }

    private func blockLabel(_ text: String) -> some View {
        Text(text)
            .font(KidsStyle.body)
            .foregroundStyle(KidsStyle.ink)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
    }

    // MARK: Moves

    private func place(_ block: SentenceBlock) {
        guard !solved, !checking else { return }
        game?.place(blockId: block.id)
        model.audio.say(block.text, language: model.playLanguage)
        check()
    }

    private func remove(_ block: SentenceBlock) {
        guard !solved, !checking else { return }
        game?.remove(blockId: block.id)
    }

    private func hint() {
        guard !solved, !checking else { return }
        game?.hintFirstBlock()
        check()
    }

    private func check() {
        guard let game, let sentence else { return }
        switch game.check() {
        case .incomplete:
            break
        case .correct:
            solved = true
            Task {
                await model.pause(0.4)
                await model.speak(sentence.target, language: model.playLanguage, audio: sentence.audio)
                // Sentences carry no word ids, so building one is practice without evidence rows.
                await model.finishGame(step, evidence: [])
            }
        case .tryAgain(let firstWrong):
            checking = true
            let wrongId = game.placed[firstWrong].id
            wiggleId = wrongId
            withAnimation(.linear(duration: 0.5)) { wiggles += 1 }
            Task {
                await model.sayFox("praise.5")
                // The wrong block and the ones after it go back to the tray.
                let back = self.game?.placed.suffix(from: firstWrong).map(\.id) ?? []
                for id in back.reversed() { self.game?.remove(blockId: id) }
                wiggleId = nil
                checking = false
                await model.speak(sentence.target, language: model.playLanguage, audio: sentence.audio, slow: true)
            }
        }
    }
}
