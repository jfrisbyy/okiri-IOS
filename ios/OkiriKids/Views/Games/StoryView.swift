//
//  StoryView.swift
//  OkiriKids
//
//  A short tale read aloud line by line with the line being read highlighted. Readers (7+) can tap a
//  line to see what it means. Practice only; finishing a story the first time earns its sticker
//  (the app model does that). A story step without a tale moves on gently.
//

import SwiftUI

struct StoryView: View {
    let model: KidsAppModel
    let step: AdventureStep

    private let rhyme: KidsRhyme?
    @State private var current: Int?
    @State private var meanings: Set<Int> = []
    @State private var finished = false

    init(model: KidsAppModel, step: AdventureStep) {
        self.model = model
        self.step = step
        rhyme = step.rhymeId.flatMap { model.pack?.rhyme(id: $0) }
    }

    var body: some View {
        Group {
            if let rhyme {
                story(rhyme)
            } else {
                noStory
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .overlay {
            if finished { CheerOverlay(pose: .bird) }
        }
        .animation(.easeInOut(duration: 0.3), value: finished)
        .task { await read() }
    }

    private func story(_ rhyme: KidsRhyme) -> some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(spacing: 14) {
                    Text(rhyme.title)
                        .font(KidsStyle.heading)
                        .foregroundStyle(KidsStyle.accent)
                        .multilineTextAlignment(.center)
                        .accessibilityAddTraits(.isHeader)
                    ForEach(Array(rhyme.lines.enumerated()), id: \.offset) { i, line in
                        storyLine(i, line: line)
                            .id(i)
                    }
                }
                .padding(20)
            }
            .onChange(of: current) { _, line in
                guard let line else { return }
                withAnimation(.easeInOut(duration: 0.4)) { proxy.scrollTo(line, anchor: .center) }
            }
        }
    }

    private func storyLine(_ i: Int, line: KidsLine) -> some View {
        let isCurrent = current == i
        let canShowMeaning = !model.playBand.isPreReader && line.english != nil
        return Button {
            guard canShowMeaning else { return }
            if meanings.contains(i) { meanings.remove(i) } else { meanings.insert(i) }
        } label: {
            VStack(alignment: .leading, spacing: 6) {
                Text(line.text)
                    .font(KidsStyle.body)
                    .foregroundStyle(isCurrent ? KidsStyle.ink : KidsStyle.softInk)
                if meanings.contains(i), let english = line.english {
                    Text(english)
                        .font(KidsStyle.caption)
                        .foregroundStyle(KidsStyle.softInk)
                }
            }
            .multilineTextAlignment(.leading)
            .frame(maxWidth: .infinity, minHeight: KidsStyle.minTap, alignment: .leading)
            .padding(.horizontal, 14)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(isCurrent ? KidsStyle.sun.opacity(0.5) : Color.clear)
            )
            .scaleEffect(isCurrent ? 1.03 : 1, anchor: .leading)
            .animation(.spring(response: 0.35, dampingFraction: 0.7), value: isCurrent)
        }
        .buttonStyle(.plain)
        .accessibilityHint(canShowMeaning ? "Tap to see what it means" : "")
    }

    private var noStory: some View {
        VStack(spacing: 24) {
            Spacer()
            FoxView(pose: .bird, size: 180)
            Button {
                Task { await end(evidence: []) }
            } label: {
                Image(systemName: "arrow.right")
                    .font(.system(size: 30, weight: .bold))
            }
            .buttonStyle(KidsButtonStyle(color: KidsStyle.leaf))
            .accessibilityLabel("Next")
            Spacer()
        }
    }

    private func read() async {
        guard let rhyme else { return }
        await model.pause(0.4)
        await model.perform(rhyme, language: model.playLanguage, slow: model.playBand.isPreReader,
                            lineGap: 0.5) { current = $0 }
        if Task.isCancelled { return }
        // Practice only: the story's key words count as seen.
        let rows = step.wordIds.map {
            KidsGames.evidence(wordId: $0, activity: .story, correct: true, day: model.today)
        }
        await model.pause(0.6)
        await end(evidence: rows)
    }

    private func end(evidence: [KidsEvidence]) async {
        guard !finished else { return }
        finished = true
        await model.finishGame(step, evidence: evidence)
    }
}
