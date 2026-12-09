//
//  ListenAndTapView.swift
//  OkiriKids
//
//  Hear a word, tap its picture (2–4 pictures; KidsGames.listenAndTapRounds). A wrong tap only
//  wiggles and the word is said again. The first tap of each round is the evidence. Also the tap
//  fallback for listen-and-repeat when the microphone is off or not possible.
//

import SwiftUI

struct ListenAndTapView: View {
    let model: KidsAppModel
    let step: AdventureStep

    @State private var rounds: [ListenAndTapRound]
    @State private var index = 0
    @State private var answered = false
    @State private var solvedId: String?
    @State private var wiggles: [String: Int] = [:]
    @State private var finished = false
    @State private var turns: KidsTurns

    init(model: KidsAppModel, step: AdventureStep) {
        self.model = model
        self.step = step
        var built: [ListenAndTapRound] = []
        if let pack = model.pack {
            built = KidsGames.listenAndTapRounds(step: step, pack: pack, band: model.playBand, seed: model.seed(for: step))
        }
        _rounds = State(initialValue: built)
        _turns = State(initialValue: KidsTurns.forStep(step.kind, together: model.isLearningTogether))
    }

    private var round: ListenAndTapRound? { rounds.indices.contains(index) ? rounds[index] : nil }

    var body: some View {
        VStack(spacing: 28) {
            TurnBanner(model: model, turns: turns)
            Spacer(minLength: 8)
            if let round {
                HearAgainButton { model.sayWordNow(round.target) }
                LazyVGrid(columns: columns(for: round.options.count), spacing: 18) {
                    ForEach(round.options) { word in
                        option(word, round: round)
                    }
                }
                .padding(.horizontal, 20)
            }
            Spacer()
        }
        .overlay {
            if finished { CheerOverlay() }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.7), value: solvedId)
        .animation(.easeInOut(duration: 0.3), value: finished)
        .task(id: index) {
            guard let round else {
                if rounds.isEmpty { await end() }
                return
            }
            await model.pause(0.2)
            if turns.isTwoPlayer { await model.sayFox(turns.lineId) }
            await model.sayWord(round.target)
        }
    }

    private func columns(for count: Int) -> [GridItem] {
        Array(repeating: GridItem(.flexible(), spacing: 18), count: count >= 4 ? 2 : count)
    }

    private func option(_ word: KidsWord, round: ListenAndTapRound) -> some View {
        let isSolved = solvedId == word.id
        return Button {
            tap(word, round: round)
        } label: {
            VStack(spacing: 6) {
                PictureView(picture: word.picture, size: round.options.count >= 4 ? 80 : 100)
                if isSolved && !model.playBand.isPreReader {
                    Text(word.target)
                        .font(KidsStyle.small)
                        .foregroundStyle(KidsStyle.ink)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 150)
            .padding(8)
        }
        .buttonStyle(KidsTileStyle(border: isSolved ? KidsStyle.leaf : KidsStyle.neutralSlot))
        .scaleEffect(isSolved ? 1.08 : 1)
        .wiggle(wiggles[word.id, default: 0])
        .accessibilityLabel("Picture: \(word.english)")
    }

    private func tap(_ word: KidsWord, round: ListenAndTapRound) {
        guard solvedId == nil, !finished else { return }
        if !answered {
            answered = true
            turns.record(round.evidence(tapped: word.id, day: model.today))
        }
        if round.isCorrect(word.id) {
            solvedId = word.id
            Task {
                await model.sayWord(round.target)
                await model.pause(0.4)
                await next()
            }
        } else {
            withAnimation(.linear(duration: 0.5)) { wiggles[word.id, default: 0] += 1 }
            model.sayWordNow(round.target)
        }
    }

    private func next() async {
        if index + 1 < rounds.count {
            solvedId = nil
            answered = false
            turns.passTurn()
            index += 1
        } else {
            await end()
        }
    }

    private func end() async {
        guard !finished else { return }
        finished = true
        await model.finishGame(step, evidence: turns.childEvidence)
    }
}
