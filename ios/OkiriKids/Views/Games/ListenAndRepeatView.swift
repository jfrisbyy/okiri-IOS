//
//  ListenAndRepeatView.swift
//  OkiriKids
//
//  Hear it, say it (docs/okiri-kids-spec.md §5.8). Listening uses on-device recognition ONLY, and
//  only when a grown-up turned the microphone on and the device can recognise the language on
//  device; otherwise the step is played as listen-and-tap rounds. The match is lenient and never
//  shown as a score: it's "Yes!" or "Great try! Listen again…", and every word ends positively.
//

import SwiftUI

struct ListenAndRepeatView: View {
    let model: KidsAppModel
    let step: AdventureStep
    @State private var useMic: Bool

    init(model: KidsAppModel, step: AdventureStep) {
        self.model = model
        self.step = step
        _useMic = State(initialValue: model.canListen)
    }

    var body: some View {
        if useMic {
            SayItGame(model: model, step: step)
        } else {
            ListenAndTapView(model: model, step: step)
        }
    }
}

private struct SayItGame: View {
    let model: KidsAppModel
    let step: AdventureStep

    private let words: [KidsWord]
    @State private var index = 0
    @State private var tries = 0
    @State private var evidence: [KidsEvidence] = []
    @State private var feedback: String?
    @State private var happy = false
    @State private var busy = false
    @State private var finished = false

    init(model: KidsAppModel, step: AdventureStep) {
        self.model = model
        self.step = step
        words = model.pack.map { KidsGames.words(of: step, in: $0) } ?? []
    }

    private var word: KidsWord? { words.indices.contains(index) ? words[index] : nil }

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 8)
            if let word {
                PictureView(picture: word.picture, size: 150)
                    .scaleEffect(happy ? 1.12 : 1)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Picture: \(word.english)")
                ReaderText(text: word.target, band: model.playBand, font: KidsStyle.heading)
                if let feedback {
                    ReaderText(text: feedback, band: model.playBand)
                        .transition(.opacity)
                }
                HStack(spacing: 22) {
                    HearAgainButton {
                        model.sayWordNow(word, slow: true)
                    }
                    micButton(word)
                }
            }
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .overlay {
            if finished { CheerOverlay() }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.6), value: happy)
        .animation(.easeInOut(duration: 0.25), value: feedback)
        .animation(.easeInOut(duration: 0.3), value: finished)
        .task(id: index) {
            guard let word else {
                if words.isEmpty { await end() }
                return
            }
            await model.pause(0.2)
            await model.sayWord(word)
        }
    }

    private func micButton(_ word: KidsWord) -> some View {
        let listening = model.speech.isListening
        return Button {
            listen(word)
        } label: {
            Image(systemName: listening ? "waveform" : "mic.fill")
                .font(.system(size: 40, weight: .bold))
                .foregroundStyle(.white)
                .symbolEffect(.pulse, isActive: listening)
                .frame(width: 110, height: 110)
                .background(Circle().fill(listening ? KidsStyle.leaf : KidsStyle.accent))
                .shadow(color: KidsStyle.accent.opacity(0.4), radius: 8, y: 4)
        }
        .buttonStyle(.plain)
        .disabled(listening || busy || finished)
        .accessibilityLabel("Your turn: say it")
    }

    private func listen(_ word: KidsWord) {
        guard !busy, !finished else { return }
        model.audio.stop()
        feedback = nil
        model.speech.listenOnce(language: model.playLanguage, expected: [word.target] + word.accepted,
                                maxSeconds: 4) { transcript in
            let result = transcript.map { KidsSpeechMatcher.match(transcript: $0, word: word) } ?? .noMatch
            heard(result, word: word)
        }
    }

    private func heard(_ result: KidsSpeechMatch, word: KidsWord) {
        guard self.word?.id == word.id, !finished else { return }
        busy = true
        if result == .match {
            evidence.append(KidsGames.listenAndRepeatEvidence(word: word, result: result, day: model.today))
            feedback = model.foxLine("praise.2")?.text
            happy = true
            Task {
                await model.sayFox("praise.4")
                await next()
            }
            return
        }
        tries += 1
        feedback = model.foxLine("praise.1")?.text
        Task {
            await model.sayFox("praise.1")
            await model.sayWord(word, slow: true)
            if tries >= 2 {
                // Lenient: one row per word, written after the second try; then always move on.
                evidence.append(KidsGames.listenAndRepeatEvidence(word: word, result: result, day: model.today))
                await model.pause(0.4)
                await next()
            } else {
                busy = false
            }
        }
    }

    private func next() async {
        if index + 1 < words.count {
            tries = 0
            feedback = nil
            happy = false
            busy = false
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
