//
//  SingAlongView.swift
//  OkiriKids
//
//  Karaoke sing-along (docs/okiri-kids-spec.md §5.5): the rhyme's lines with a bouncing highlight on
//  the line being sung (line timings when a recording has them, otherwise the on-device voice line
//  by line with a simple per-line timer). Then one key word drops out of one line
//  (KidsGames.singAlong) and the child taps it back in. Practice only: never a score.
//  Finishing a song for the first time earns its sticker (the app model does that).
//

import Foundation
import SwiftUI

struct SingAlongView: View {
    let model: KidsAppModel
    let step: AdventureStep

    private enum Phase { case singing, dropOut, done }

    private let rhyme: KidsRhyme?
    private let round: SingAlongRound?
    private let optionWords: [String: KidsWord]

    @State private var phase = Phase.singing
    @State private var current: Int?
    @State private var filled = false
    @State private var firstAnswer: Bool?
    @State private var wiggles: [String: Int] = [:]
    @State private var finished = false

    init(model: KidsAppModel, step: AdventureStep) {
        self.model = model
        self.step = step
        let pack = model.fittingPack ?? model.pack
        let rhyme = step.rhymeId.flatMap { id in pack?.rhyme(id: id) ?? model.pack?.rhyme(id: id) }
        self.rhyme = rhyme
        var round: SingAlongRound?
        if let rhyme, let pack {
            round = KidsGames.singAlong(rhyme: rhyme, pack: pack, seed: model.seed(for: step))
        }
        self.round = round
        // The picture behind each tap option: the dropped key word, or the key word with that text.
        var words: [String: KidsWord] = [:]
        if let round, let pack {
            for option in round.options {
                if option == round.missing, let w = pack.word(id: round.keyWordId) {
                    words[option] = w
                } else if let w = pack.words.first(where: { $0.target == option }) {
                    words[option] = w
                }
            }
        }
        optionWords = words
    }

    var body: some View {
        VStack(spacing: 16) {
            if let rhyme {
                Text(rhyme.title)
                    .font(KidsStyle.heading)
                    .foregroundStyle(KidsStyle.accent)
                    .multilineTextAlignment(.center)
                    .padding(.top, 8)
                    .accessibilityAddTraits(.isHeader)
                switch phase {
                case .singing, .done:
                    lyrics(rhyme)
                case .dropOut:
                    if let round { dropOut(round) }
                }
            } else {
                Spacer()
                FoxView(pose: .cheer, size: 180)
                Spacer()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .overlay {
            if finished { CheerOverlay() }
        }
        .animation(.easeInOut(duration: 0.3), value: phase)
        .animation(.easeInOut(duration: 0.3), value: finished)
        .task { await run() }
    }

    // MARK: Karaoke

    private func lyrics(_ rhyme: KidsRhyme) -> some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(spacing: 14) {
                    ForEach(Array(rhyme.lines.enumerated()), id: \.offset) { i, line in
                        lyricLine(line.text, isCurrent: current == i)
                            .id(i)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
            }
            .onChange(of: current) { _, line in
                guard let line else { return }
                withAnimation(.easeInOut(duration: 0.4)) { proxy.scrollTo(line, anchor: .center) }
            }
        }
    }

    private func lyricLine(_ text: String, isCurrent: Bool) -> some View {
        HStack(spacing: 10) {
            Image(systemName: "music.note")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(KidsStyle.accent)
                .opacity(isCurrent ? 1 : 0)
                .symbolEffect(.bounce, value: isCurrent)
                .accessibilityHidden(true)
            Text(text)
                .font(KidsStyle.body)
                .foregroundStyle(isCurrent ? KidsStyle.ink : KidsStyle.softInk)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 14)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(isCurrent ? KidsStyle.sun.opacity(0.55) : Color.clear)
        )
        .scaleEffect(isCurrent ? 1.05 : 1, anchor: .leading)
        .offset(y: isCurrent ? -3 : 0)
        .animation(.spring(response: 0.35, dampingFraction: 0.55), value: isCurrent)
    }

    // MARK: Drop-out round

    private func dropOut(_ round: SingAlongRound) -> some View {
        VStack(spacing: 24) {
            Spacer(minLength: 8)
            gappedLine(round)
                .font(KidsStyle.heading)
                .foregroundStyle(KidsStyle.ink)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 20)
                .accessibilityLabel("A word is missing from the song")
            HearAgainButton(label: "Hear the line again") {
                Task { await singGap(round) }
            }
            HStack(spacing: 16) {
                ForEach(round.options, id: \.self) { option in
                    optionButton(option, round: round)
                }
            }
            .padding(.horizontal, 16)
            Spacer()
        }
    }

    private func gappedLine(_ round: SingAlongRound) -> Text {
        let gap = filled ? Text(round.missing).foregroundStyle(KidsStyle.leaf) : Text(" ____ ").foregroundStyle(KidsStyle.accent)
        return Text("\(Text(round.before))\(gap)\(Text(round.after))")
    }

    private func optionButton(_ option: String, round: SingAlongRound) -> some View {
        let word = optionWords[option]
        return Button {
            tap(option, round: round)
        } label: {
            VStack(spacing: 6) {
                if let word { PictureView(picture: word.picture, size: 64) }
                if !model.playBand.isPreReader || word == nil {
                    Text(option)
                        .font(KidsStyle.small)
                        .foregroundStyle(KidsStyle.ink)
                        .minimumScaleFactor(0.6)
                        .lineLimit(1)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 120)
            .padding(8)
        }
        .buttonStyle(KidsTileStyle(border: filled && option == round.missing ? KidsStyle.leaf : KidsStyle.neutralSlot))
        .wiggle(wiggles[option, default: 0])
        .accessibilityLabel("Answer: \(word?.english ?? option)")
    }

    // MARK: Flow

    private func run() async {
        guard let rhyme else {
            await end(evidence: [])
            return
        }
        await model.pause(0.3)
        await model.perform(rhyme, language: model.playLanguage) { current = $0 }
        if Task.isCancelled { return }
        if let round {
            phase = .dropOut
            await model.pause(0.6)
            await singGap(round)
        } else {
            phase = .done
            await end(evidence: [])
        }
    }

    /// The line with a quiet gap where the word goes.
    private func singGap(_ round: SingAlongRound) async {
        let language = model.playLanguage
        if filled {
            await model.speak(round.before + round.missing + round.after, language: language)
            return
        }
        if !round.before.trimmingCharacters(in: .whitespaces).isEmpty {
            await model.speak(round.before, language: language)
        }
        await model.pause(1.0)
        if !round.after.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            await model.speak(round.after, language: language)
        }
    }

    private func tap(_ option: String, round: SingAlongRound) {
        guard !filled, !finished else { return }
        let correct = round.isCorrect(tapped: option)
        if firstAnswer == nil { firstAnswer = correct }
        let wholeLine = round.before + round.missing + round.after
        if correct {
            filled = true
            Task {
                await model.speak(wholeLine, language: model.playLanguage)
                await end(evidence: [round.evidence(correct: firstAnswer ?? true, day: model.today)])
            }
        } else {
            withAnimation(.linear(duration: 0.5)) { wiggles[option, default: 0] += 1 }
            model.audio.say(wholeLine, language: model.playLanguage)
        }
    }

    private func end(evidence: [KidsEvidence]) async {
        guard !finished else { return }
        finished = true
        await model.finishGame(step, evidence: evidence)
    }
}
