//
//  TeachTheFoxView.swift
//  OkiriKids
//
//  The fox "forgets" a word (KidsGames.teachTheFox). The fox shows the picture; the child taps a
//  sound/word card to hear it, then teaches the fox. Where a grown-up turned the microphone on and
//  the device can recognise the language on device, the child can also say it. A miss is only ever
//  "Great try! Listen again…" and the word said slowly.
//

import SwiftUI

struct TeachTheFoxView: View {
    let model: KidsAppModel
    let step: AdventureStep

    @State private var round: TeachTheFoxRound?
    @State private var selectedId: String?
    @State private var evidence: KidsEvidence?
    @State private var wiggles: [String: Int] = [:]
    @State private var taught = false
    @State private var micTries = 0
    @State private var useMic: Bool
    @State private var turns: KidsTurns

    init(model: KidsAppModel, step: AdventureStep) {
        self.model = model
        self.step = step
        var built: TeachTheFoxRound?
        if let pack = model.pack, let word = KidsGames.words(of: step, in: pack).first {
            let pool = (model.fittingPack ?? pack).words
            built = KidsGames.teachTheFox(word: word, pool: pool, band: model.playBand, seed: model.seed(for: step))
        }
        _round = State(initialValue: built)
        _useMic = State(initialValue: model.canListen)
        _turns = State(initialValue: KidsTurns.forStep(step.kind, together: model.isLearningTogether))
    }

    var body: some View {
        VStack(spacing: 22) {
            TurnBanner(model: model, turns: turns)
            Spacer(minLength: 8)
            if let round {
                foxAsks(round)
                HStack(spacing: 14) {
                    ForEach(round.options) { option in
                        card(option, round: round)
                    }
                }
                .padding(.horizontal, 16)
                HStack(spacing: 18) {
                    Button {
                        teach(round)
                    } label: {
                        Label("Teach!", systemImage: "graduationcap.fill")
                    }
                    .buttonStyle(KidsButtonStyle(color: selectedId == nil ? KidsStyle.neutralSlot : KidsStyle.leaf))
                    .disabled(selectedId == nil || taught)
                    .accessibilityLabel("Teach the fox")
                    if useMic && turns.isChildTurn {
                        micButton(round)
                    }
                }
            }
            Spacer()
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.7), value: taught)
        .animation(.easeInOut(duration: 0.2), value: selectedId)
        .task {
            // Nothing to teach (the pack lost the word): move on gently.
            if round == nil {
                await model.finishGame(step, evidence: [])
            } else if turns.isTwoPlayer {
                await model.sayFox(turns.lineId)
            }
        }
    }

    private func foxAsks(_ round: TeachTheFoxRound) -> some View {
        HStack(alignment: .top, spacing: 8) {
            FoxView(pose: taught ? .thumbsUp : .think, size: 150)
            VStack(spacing: 4) {
                PictureView(picture: round.word.picture, size: 90)
                if taught {
                    ReaderText(text: round.word.target, band: model.playBand, font: KidsStyle.small)
                } else {
                    Image(systemName: "questionmark")
                        .font(.system(size: 26, weight: .heavy))
                        .foregroundStyle(KidsStyle.accent)
                        .accessibilityHidden(true)
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 30, style: .continuous).fill(KidsStyle.card)
                    .shadow(color: KidsStyle.ink.opacity(0.08), radius: 6, y: 3)
            )
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("The fox forgot this: \(round.word.english)")
        }
    }

    private func card(_ option: KidsWord, round: TeachTheFoxRound) -> some View {
        let isSelected = selectedId == option.id
        return Button {
            guard !taught else { return }
            selectedId = option.id
            model.sayWordNow(option)
        } label: {
            VStack(spacing: 8) {
                Image(systemName: "speaker.wave.2.fill")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(KidsStyle.sky)
                if !model.playBand.isPreReader {
                    Text(option.target)
                        .font(KidsStyle.small)
                        .foregroundStyle(KidsStyle.ink)
                        .multilineTextAlignment(.center)
                        .minimumScaleFactor(0.6)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 110)
            .padding(8)
        }
        .buttonStyle(KidsTileStyle(border: isSelected ? KidsStyle.accent : KidsStyle.neutralSlot))
        .scaleEffect(isSelected ? 1.06 : 1)
        .wiggle(wiggles[option.id, default: 0])
        .accessibilityLabel("Word card. Tap to hear it.")
    }

    private func micButton(_ round: TeachTheFoxRound) -> some View {
        let listening = model.speech.isListening
        return Button {
            listen(round)
        } label: {
            Image(systemName: listening ? "waveform" : "mic.fill")
                .font(.system(size: 30, weight: .bold))
                .symbolEffect(.pulse, isActive: listening)
        }
        .buttonStyle(KidsButtonStyle(color: KidsStyle.accent))
        .disabled(taught || listening)
        .accessibilityLabel("Say it to the fox")
    }

    // MARK: Answers

    private func teach(_ round: TeachTheFoxRound) {
        guard let picked = selectedId, !taught else { return }
        if evidence == nil { evidence = round.evidence(tapped: picked, day: model.today) }
        if round.isCorrect(tapped: picked) {
            succeed(round)
        } else {
            withAnimation(.linear(duration: 0.5)) { wiggles[picked, default: 0] += 1 }
            selectedId = nil
            Task {
                await model.sayFox("praise.1")
                await model.sayWord(round.word, slow: true)
            }
        }
    }

    private func listen(_ round: TeachTheFoxRound) {
        guard !taught else { return }
        model.audio.stop()
        let word = round.word
        model.speech.listenOnce(language: model.playLanguage, expected: [word.target] + word.accepted,
                                maxSeconds: 4) { transcript in
            let result = transcript.map { round.answer(transcripts: [$0]) } ?? .noMatch
            heard(result, round: round)
        }
    }

    private func heard(_ result: KidsSpeechMatch, round: TeachTheFoxRound) {
        guard !taught else { return }
        if result == .match {
            if evidence == nil { evidence = round.evidence(spoken: result, day: model.today) }
            succeed(round)
            return
        }
        micTries += 1
        // Lenient: a child's voice is hard to recognise; only the second miss is written down.
        if micTries >= 2, evidence == nil { evidence = round.evidence(spoken: result, day: model.today) }
        Task {
            await model.sayFox("praise.1")
            await model.sayWord(round.word, slow: true)
        }
    }

    private func succeed(_ round: TeachTheFoxRound) {
        taught = true
        selectedId = round.word.id
        // Only the child's answer is kept; on the grown-up's turn `record` keeps nothing.
        if let evidence { turns.record(evidence) }
        if turns.isTwoPlayer && turns.isChildTurn {
            Task {
                await model.sayWord(round.word)
                await model.sayFox("praise.6")
                handOverToGrownUp()
            }
            return
        }
        let rows = turns.childEvidence
        Task {
            await model.sayWord(round.word)
            await model.finishGame(step, evidence: rows, line: "praise.6")
        }
    }

    /// Learn-together: after the child taught the fox, the grown-up has a go (nothing is recorded).
    private func handOverToGrownUp() {
        guard model.currentStep?.id == step.id else { return }
        turns.passTurn()
        evidence = nil
        micTries = 0
        selectedId = nil
        taught = false
        model.sayFoxNow(turns.lineId)
    }
}
