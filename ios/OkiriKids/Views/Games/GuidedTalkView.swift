//
//  GuidedTalkView.swift
//  OkiriKids
//
//  Guided talk (KidsGuidedTalk; docs/okiri-kids-spec.md §3.1). The fox asks a scripted question and
//  shows 2–3 pictures; any tap is a fine answer (no wiggle, nothing recorded). The fox names the pick
//  in the child's language, then asks the child to tap it when it says it (recognition), or, where a
//  grown-up allows the microphone and the device can listen on device, to say it (recall). The next
//  question's pictures lean towards what the child picked. Every line is a bundled fox line; no free
//  text anywhere.
//

import SwiftUI

struct GuidedTalkView: View {
    let model: KidsAppModel
    let step: AdventureStep

    @State private var state: KidsGuidedTalkState
    @State private var wiggles: [String: Int] = [:]
    @State private var solvedId: String?
    @State private var misses = 0
    @State private var busy = false
    @State private var finished = false
    @State private var useMic: Bool

    init(model: KidsAppModel, step: AdventureStep) {
        self.model = model
        self.step = step
        let plan: KidsGuidedTalkPlan
        if let pack = model.pack {
            plan = KidsGuidedTalk.plan(step: step, pack: pack, band: model.playBand, seed: model.seed(for: step))
        } else {
            plan = KidsGuidedTalkPlan(turns: [])
        }
        _state = State(initialValue: KidsGuidedTalkState(plan: plan))
        _useMic = State(initialValue: model.canListen)
    }

    private var pool: [KidsWord] { (model.fittingPack ?? model.pack)?.words ?? [] }

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 8)
            if let turn = state.turn {
                foxSpeaks(turn)
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 18), count: turn.options.count), spacing: 18) {
                    ForEach(turn.options) { word in
                        option(word, turn: turn)
                    }
                }
                .padding(.horizontal, 20)
                if state.phase == .checking {
                    HStack(spacing: 18) {
                        HearAgainButton { model.sayWordNow(turn.word) }
                        if useMic { micButton(turn) }
                    }
                }
            }
            Spacer()
        }
        .overlay {
            if finished { CheerOverlay() }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.7), value: state.phase)
        .animation(.easeInOut(duration: 0.3), value: finished)
        .task(id: state.index) {
            guard let turn = state.turn else {
                if state.isDone { await end() }
                return
            }
            await model.pause(0.2)
            await model.sayFox(turn.questionLineId)
        }
    }

    // MARK: Pieces

    private func foxSpeaks(_ turn: KidsTalkTurn) -> some View {
        HStack(alignment: .center, spacing: 10) {
            FoxView(pose: state.phase == .checking ? .idea : .wink, size: 130)
            VStack(spacing: 6) {
                ReaderText(text: lineText(for: turn), band: model.playBand, font: KidsStyle.small)
                if state.phase == .checking || state.phase == .naming {
                    PictureView(picture: turn.word.picture, size: 56)
                        .opacity(state.phase == .naming ? 1 : 0)
                }
            }
            .frame(maxWidth: .infinity)
        }
        .padding(.horizontal, 16)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(lineText(for: turn))
    }

    private func lineText(for turn: KidsTalkTurn) -> String {
        switch state.phase {
        case .asking: return model.foxLine(turn.questionLineId)?.text ?? ""
        case .naming: return (model.foxLine("talk.chose")?.text ?? "") + " " + turn.word.target
        case .checking: return model.foxLine(useMic ? "talk.sayIt" : "talk.tapIt")?.text ?? ""
        case .done: return model.foxLine("talk.bye")?.text ?? ""
        }
    }

    private func option(_ word: KidsWord, turn: KidsTalkTurn) -> some View {
        let isPicked = state.pickedId == word.id && state.phase != .checking
        let isSolved = solvedId == word.id
        return Button {
            tap(word, turn: turn)
        } label: {
            VStack(spacing: 6) {
                PictureView(picture: word.picture, size: turn.options.count >= 3 ? 84 : 100)
                if (isPicked || isSolved) && !model.playBand.isPreReader {
                    Text(word.target)
                        .font(KidsStyle.small)
                        .foregroundStyle(KidsStyle.ink)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 150)
            .padding(8)
        }
        .buttonStyle(KidsTileStyle(border: isSolved ? KidsStyle.leaf : (isPicked ? KidsStyle.accent : KidsStyle.neutralSlot)))
        .scaleEffect(isPicked || isSolved ? 1.08 : 1)
        .wiggle(wiggles[word.id, default: 0])
        .disabled(busy || state.phase == .naming)
        .accessibilityLabel("Picture: \(word.english)")
    }

    private func micButton(_ turn: KidsTalkTurn) -> some View {
        let listening = model.speech.isListening
        return Button {
            listen(turn)
        } label: {
            Image(systemName: listening ? "waveform" : "mic.fill")
                .font(.system(size: 30, weight: .bold))
                .symbolEffect(.pulse, isActive: listening)
        }
        .buttonStyle(KidsButtonStyle(color: KidsStyle.accent))
        .disabled(busy || listening || solvedId != nil)
        .accessibilityLabel("Say it to the fox")
    }

    // MARK: Flow

    private func tap(_ word: KidsWord, turn: KidsTalkTurn) {
        guard !busy, !finished else { return }
        switch state.phase {
        case .asking:
            state.pick(word.id)
            busy = true
            Task {
                await model.sayFox("talk.chose")
                await model.sayWord(word)
                await model.pause(0.3)
                state.startCheck()
                await model.sayFox(useMic ? "talk.sayIt" : "talk.tapIt")
                if !useMic { await model.sayWord(turn.word) }
                busy = false
            }
        case .checking:
            guard solvedId == nil else { return }
            if state.tapInCheck(word.id, day: model.today) {
                solvedId = word.id
                busy = true
                Task {
                    await model.sayWord(turn.word)
                    await model.sayFox("praise.4")
                    await advance()
                }
            } else {
                withAnimation(.linear(duration: 0.5)) { wiggles[word.id, default: 0] += 1 }
                model.sayWordNow(turn.word, slow: true)
            }
        case .naming, .done:
            return
        }
    }

    private func listen(_ turn: KidsTalkTurn) {
        guard state.phase == .checking, solvedId == nil else { return }
        model.audio.stop()
        model.speech.listenOnce(language: model.playLanguage, expected: [turn.word.target] + turn.word.accepted,
                                maxSeconds: 4) { transcript in
            let result = transcript.map { turn.answer(transcripts: [$0]) } ?? .noMatch
            heard(result, turn: turn)
        }
    }

    private func heard(_ result: KidsSpeechMatch, turn: KidsTalkTurn) {
        guard state.phase == .checking, solvedId == nil else { return }
        if state.heardInCheck(result, misses: misses, day: model.today) {
            solvedId = turn.word.id
            busy = true
            Task {
                await model.sayFox("praise.3")
                await advance()
            }
            return
        }
        misses += 1
        // After two misses the child taps instead; nobody is stuck on their voice.
        let switchToTaps = misses >= 2
        if switchToTaps { useMic = false }
        Task {
            await model.sayFox("praise.5")
            await model.sayWord(turn.word, slow: true)
            if switchToTaps {
                await model.pause(0.3)
                await model.sayFox("talk.tapIt")
                await model.sayWord(turn.word)
            }
        }
    }

    private func advance() async {
        guard model.currentStep?.id == step.id else { return }
        await model.pause(0.3)
        solvedId = nil
        misses = 0
        useMic = model.canListen
        state.advance(pool: pool, seed: model.seed(for: step))
        busy = false
    }

    private func end() async {
        guard !finished else { return }
        finished = true
        await model.finishGame(step, evidence: state.evidence, line: "talk.bye")
    }
}
