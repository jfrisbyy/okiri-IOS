//
//  SimonSaysView.swift
//  OkiriKids
//
//  Simon says (KidsGames.simonSaysRounds): the fox says "Simon says…" (English, scripted), then a pack
//  command or body word as it is ("le nez"). The child does it with their body, then taps "Done!" or
//  the picture (4–6), or taps the picture of what they touched (7–9). Gentle by design: no elimination,
//  no lives, no timer, no failure state. A wrong tap gets a giggle and the next round. Practice only.
//

import SwiftUI

struct SimonSaysView: View {
    let model: KidsAppModel
    let step: AdventureStep

    @State private var rounds: [SimonSaysRound]
    @State private var index = 0
    @State private var evidence: [KidsEvidence] = []
    @State private var busy = false
    @State private var solvedId: String?
    @State private var wiggles: [String: Int] = [:]
    @State private var finished = false

    init(model: KidsAppModel, step: AdventureStep) {
        self.model = model
        self.step = step
        var built: [SimonSaysRound] = []
        if let pack = model.pack {
            built = KidsGames.simonSaysRounds(step: step, pack: pack, band: model.playBand, seed: model.seed(for: step))
        }
        _rounds = State(initialValue: built)
    }

    private var round: SimonSaysRound? { rounds.indices.contains(index) ? rounds[index] : nil }

    var body: some View {
        VStack(spacing: 22) {
            Spacer(minLength: 8)
            if let round {
                FoxView(pose: solvedId == nil ? .wave : .thumbsUp, size: 130)
                HearAgainButton { Task { await sayRound(round) } }
                ReaderText(text: round.say, band: model.playBand, font: KidsStyle.heading)
                    .padding(.horizontal, 24)
                if round.asksWhich {
                    choices(round)
                } else {
                    doIt(round)
                }
            }
            Spacer()
        }
        .frame(maxWidth: .infinity)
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
            busy = true
            await model.pause(0.3)
            await sayRound(round)
            busy = false
        }
    }

    // MARK: 4–6 (and rounds without a choice): do it, then "Done!" or the picture

    private func doIt(_ round: SimonSaysRound) -> some View {
        VStack(spacing: 22) {
            if let word = round.word {
                Button {
                    done(round)
                } label: {
                    PictureView(picture: word.picture, size: 130)
                        .frame(minWidth: 180, minHeight: 180)
                }
                .buttonStyle(KidsTileStyle(border: solvedId == word.id ? KidsStyle.leaf : KidsStyle.neutralSlot))
                .accessibilityLabel("Picture: \(word.english). Tap when you did it.")
            }
            Button {
                done(round)
            } label: {
                Label("Done!", systemImage: "hand.thumbsup.fill")
                    .font(KidsStyle.heading)
            }
            .buttonStyle(KidsButtonStyle(color: KidsStyle.leaf))
            .accessibilityLabel("Done!")
        }
    }

    // MARK: 7–9: tap the picture of what you touched

    private func choices(_ round: SimonSaysRound) -> some View {
        HStack(spacing: 18) {
            ForEach(round.options) { word in
                Button {
                    tap(word, round: round)
                } label: {
                    PictureView(picture: word.picture, size: 100)
                        .frame(maxWidth: .infinity, minHeight: 150)
                        .padding(8)
                }
                .buttonStyle(KidsTileStyle(border: solvedId == word.id ? KidsStyle.leaf : KidsStyle.neutralSlot))
                .scaleEffect(solvedId == word.id ? 1.08 : 1)
                .wiggle(wiggles[word.id, default: 0])
                .accessibilityLabel("Picture: \(word.english)")
            }
        }
        .padding(.horizontal, 20)
    }

    // MARK: Actions

    /// "Simon says…" (English), then the pack text as it is, then "Which one did you touch?" when asked.
    private func sayRound(_ round: SimonSaysRound) async {
        await model.sayFox(SimonSaysRound.foxLineId)
        await model.speak(round.say, language: model.playLanguage, audio: round.audio)
        if round.asksWhich { await model.sayFox(SimonSaysRound.whichLineId) }
    }

    private func done(_ round: SimonSaysRound) {
        guard !busy, !finished, solvedId == nil else { return }
        busy = true
        solvedId = round.word?.id ?? "done"
        evidence += round.evidence(tapped: nil, day: model.today)
        Task {
            await model.sayFox("praise.4")
            await next()
        }
    }

    private func tap(_ word: KidsWord, round: SimonSaysRound) {
        guard !busy, !finished, solvedId == nil else { return }
        busy = true
        evidence += round.evidence(tapped: word.id, day: model.today)
        if round.isCorrect(tapped: word.id) {
            solvedId = word.id
            Task {
                if let target = round.word { await model.sayWord(target) }
                await model.sayFox("praise.4")
                await next()
            }
        } else {
            // Never a failure: a giggle, then the next one.
            withAnimation(.linear(duration: 0.5)) { wiggles[word.id, default: 0] += 1 }
            Task {
                await model.sayFox(SimonSaysRound.giggleLineId)
                await next()
            }
        }
    }

    private func next() async {
        if index + 1 < rounds.count {
            solvedId = nil
            index += 1
        } else {
            await end()
        }
    }

    private func end() async {
        guard !finished else { return }
        finished = true
        await model.finishGame(step, evidence: evidence)
    }
}
