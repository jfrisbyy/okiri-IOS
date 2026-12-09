//
//  MemoryMatchView.swift
//  OkiriKids
//
//  Flip two cards to find a pair (KidsGames.memoryMatchDeck): picture ↔ sound for pre-readers,
//  picture ↔ word for readers. A mismatch turns back gently after a short pause. No counter of
//  tries, no timer.
//

import SwiftUI

struct MemoryMatchView: View {
    let model: KidsAppModel
    let step: AdventureStep

    @State private var game: MemoryMatchGame
    @State private var busy = false
    @State private var finished = false
    @State private var turns: KidsTurns
    private let wordsById: [String: KidsWord]

    init(model: KidsAppModel, step: AdventureStep) {
        self.model = model
        self.step = step
        let words = model.pack.map { KidsGames.words(of: step, in: $0) } ?? []
        wordsById = Dictionary(words.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        _game = State(initialValue: KidsGames.memoryMatchDeck(words: words, band: model.playBand,
                                                             seed: model.seed(for: step)))
        _turns = State(initialValue: KidsTurns.forStep(step.kind, together: model.isLearningTogether))
    }

    private var columns: [GridItem] {
        Array(repeating: GridItem(.flexible(), spacing: 12), count: game.cards.count <= 6 ? 3 : 4)
    }

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(game.cards) { card in
                    cardView(card)
                }
            }
            .padding(20)
        }
        .safeAreaInset(edge: .top) {
            TurnBanner(model: model, turns: turns)
        }
        .overlay {
            if finished { CheerOverlay() }
        }
        .animation(.easeInOut(duration: 0.3), value: finished)
        .task {
            if game.cards.isEmpty {
                await end()
            } else if turns.isTwoPlayer {
                await model.sayFox(turns.lineId)
            }
        }
    }

    private func cardView(_ card: MemoryCard) -> some View {
        let word = wordsById[card.wordId]
        return Button {
            flip(card)
        } label: {
            ZStack {
                if card.isFaceUp || card.isMatched {
                    face(card, word: word)
                } else {
                    Image(systemName: "pawprint.fill")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundStyle(.white.opacity(0.9))
                }
            }
            .frame(maxWidth: .infinity, minHeight: 112)
        }
        .buttonStyle(KidsTileStyle(fill: (card.isFaceUp || card.isMatched) ? KidsStyle.card : KidsStyle.sky,
                                   border: card.isMatched ? KidsStyle.leaf : KidsStyle.neutralSlot))
        .opacity(card.isMatched ? 0.85 : 1)
        .rotation3DEffect(.degrees(card.isFaceUp || card.isMatched ? 0 : 180), axis: (x: 0, y: 1, z: 0))
        .animation(.spring(response: 0.4, dampingFraction: 0.75), value: card.isFaceUp)
        .accessibilityLabel(label(card, word: word))
    }

    @ViewBuilder private func face(_ card: MemoryCard, word: KidsWord?) -> some View {
        switch card.face {
        case .picture:
            PictureView(picture: word?.picture ?? "", size: 60)
        case .word:
            Text(word?.target ?? "")
                .font(KidsStyle.small)
                .foregroundStyle(KidsStyle.ink)
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.6)
                .padding(6)
        case .sound:
            Image(systemName: "speaker.wave.2.fill")
                .font(.system(size: 34, weight: .bold))
                .foregroundStyle(KidsStyle.accent)
        }
    }

    private func label(_ card: MemoryCard, word: KidsWord?) -> String {
        guard card.isFaceUp || card.isMatched else { return "A card, face down" }
        switch card.face {
        case .picture: return "Picture: \(word?.english ?? "")"
        case .word: return "Word card: \(word?.target ?? "")"
        case .sound: return "Sound card. Tap to hear it."
        }
    }

    private func flip(_ card: MemoryCard) {
        guard !finished, !busy else { return }
        let word = wordsById[card.wordId]
        let result = game.flip(cardId: card.id)
        turns.memoryAttempt(result, game: game)
        switch result {
        case .ignored:
            if card.face == .sound, let word { model.sayWordNow(word) }
        case .flipped:
            if card.face != .picture, let word { model.sayWordNow(word) }
        case .matched:
            let complete = game.isComplete
            Task {
                if let word { await model.sayWord(word) }
                if complete {
                    await end()
                } else if turns.isTwoPlayer {
                    await model.sayFox(turns.lineId)
                }
            }
        case .mismatch:
            if card.face != .picture, let word { model.sayWordNow(word) }
            busy = true
            Task {
                await model.pause(1.2)
                withAnimation { game.turnBackMismatched() }
                busy = false
                if turns.isTwoPlayer { model.sayFoxNow(turns.lineId) }
            }
        }
    }

    private func end() async {
        guard !finished else { return }
        finished = true
        await model.finishGame(step, evidence: turns.memoryEvidence(game: game, day: model.today))
    }
}
