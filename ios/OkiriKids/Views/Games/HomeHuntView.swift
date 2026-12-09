//
//  HomeHuntView.swift
//  OkiriKids
//
//  "Find something red!" (KidsGames.homeHunt): the fox says the colour word, the child looks around
//  the room and taps "Found it!". No camera: nothing is photographed or checked. Practice only.
//

import SwiftUI

struct HomeHuntView: View {
    let model: KidsAppModel
    let step: AdventureStep

    private let word: KidsWord?
    private let prompt: HomeHuntPrompt?
    @State private var found = false

    init(model: KidsAppModel, step: AdventureStep) {
        self.model = model
        self.step = step
        let word = model.pack.flatMap { KidsGames.words(of: step, in: $0).first }
        self.word = word
        prompt = word.flatMap { KidsGames.homeHunt(word: $0) }
    }

    var body: some View {
        VStack(spacing: 26) {
            Spacer(minLength: 8)
            FoxView(pose: found ? .thumbsUp : .bird, size: 150)
            if let word {
                PictureView(picture: prompt?.picture ?? word.picture, size: 140)
                    .scaleEffect(found ? 1.15 : 1)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Find something: \(word.english)")
                ReaderText(text: word.target, band: model.playBand, font: KidsStyle.heading)
                HearAgainButton {
                    Task {
                        await model.sayFox(HomeHuntPrompt.foxLineId)
                        await model.sayWord(word)
                    }
                }
            }
            Button {
                foundIt()
            } label: {
                Label("Found it!", systemImage: "sparkles")
                    .font(KidsStyle.heading)
            }
            .buttonStyle(KidsButtonStyle(color: KidsStyle.leaf))
            .disabled(found)
            .accessibilityLabel("Found it!")
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .animation(.spring(response: 0.4, dampingFraction: 0.6), value: found)
        .task {
            guard let word else { return }
            await model.pause(0.2)
            await model.sayWord(word)
        }
    }

    private func foundIt() {
        guard !found else { return }
        found = true
        let evidence = prompt.map { [$0.foundEvidence(day: model.today)] } ?? []
        Task { await model.finishGame(step, evidence: evidence, line: "praise.7") }
    }
}
